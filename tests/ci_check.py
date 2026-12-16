#!/usr/bin/env python3
"""Run the tests and check that every result is the expected one.

usage: ci_check.py [--llvm-test DIR] [--only STEP ...] [--work DIR]
                   [--llvm-test-list FILE] [--write-expected]

Each step runs one of the test scripts and compares what it reports with
tests/expected/ (TESTS.md chapter 7).  A step is PASS only when every result is
the expected one.  For each step the script prints "PASS step" or, after the
results that differ from the expected ones (up to 50), "FAIL step".  At the
end it lists every step with PASS or FAIL, then prints PASS and exits with 0
only when every step it ran is PASS; otherwise it prints "FAIL: " and the
names of the failed steps, and exits with 1.

Steps on the files in tests/ (always run, unless --only is given):

  tools       llvm-as and llvm-dis are LLVM 18.1.3, and xmllint is found
  conv        runconv.py: the exit code of each .ll in ll/clang, ll/direct
              and ll/cxx; each XML of ll/direct is the same as the one in
              tests/xml/direct/; each XML of ll/clang and ll/cxx has the
              recorded digest (tests/expected/digests.json) when its .ll
              has the recorded digest
  roundtrip   roundtrip.py: the result of each .ll
  comments    check_comments.py: the result of each .ll (the comments of the
              IR, which llvm-as drops and roundtrip does not see)
  semantics   check_semantics.py: the result of each .ll (the XML of the
              normalized .ll says what LLVM reads from it; irdump is built
              with tests/irdump/build.sh when it is not there)
  xsd         validate.py: every XML is valid
  xmllint     xmllint --schema: every XML without <comment> is valid
  schematron  check_sch.py: the errors and warnings
  neg-tests   neg_tests.py: every mutation is detected
  exit-codes  llvmir2xml.py and xml2llvmir.py end with each of the exit
              codes of IMPL-llvmir2xml.md 1.3 and IMPL-xml2llvmir.md 1.3 in
              the case that calls for it
  spacing     spacing.py on ll/cxx, with spaces and with tabs: the counts
              of each mode

Steps on llvm/test of LLVM 18.1.3 (only with --llvm-test DIR).  The
normalized files are checked: every .ll that llvm-as accepts, passed
through llvm-as | llvm-dis (the form the IR printer writes, TESTS.md chapter 5);
then the files as they are in llvm/test (llvm-orig):

  llvm-norm    mknorm.py, then run_suite.py on the normalized files: the
               exit code and the round-trip result of each file
  llvm-schema  check_schema.py: the files with errors
  llvm-spacing spacing.py on every 34th normalized file, with spaces and
               with tabs: the counts
  llvm-orig    run_suite.py and check_schema.py on every .ll of llvm/test as
               it is (hand-written IR; TESTS.md section 5.5): the exit code and
               the round-trip result of each file, and the files whose XML
               has schema errors.  Besides the comparison with the expected
               results: for a file llvm-as accepts, exit code 0 means no
               schema error and the round trip "same", and exit code 2
               never occurs; no Traceback.

--llvm-test-list FILE checks only the files of llvm/test listed in FILE
(paths relative to DIR), for a quick try; llvm-spacing is then skipped.

--write-expected writes the results of the steps that ran to tests/expected/
instead of checking them.  Use it only after confirming that the new
results are correct.
"""
import argparse
import glob
import gzip
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time

HERE = os.path.dirname(os.path.abspath(__file__))       # tests/
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(HERE)
SCHEMA = os.path.join(ROOT, "schema")
EXPECTED = os.path.join(HERE, "expected")
SETS = ("clang", "direct", "cxx")
# The sets made by gen_tests/gen.py and gen_tests/gen_cxx.py.  Their .ll and XML
# are not kept in the repository; tests/expected/digests.json records the
# SHA-256 digest of each .ll and of the XML it is converted to.
GENERATED = ("clang", "cxx")
LLVM_AS = os.environ.get("IRML_LLVM_AS") or "llvm-as"
LLVM_DIS = os.environ.get("IRML_LLVM_DIS") or "llvm-dis"
PY = sys.executable

BASIC = ["tools", "conv", "roundtrip", "comments", "semantics", "xsd", "xmllint", "schematron",
         "neg-tests", "exit-codes", "spacing"]
LLVM = ["llvm-norm", "llvm-schema", "llvm-spacing", "llvm-orig"]
SPACING_STEP = 34          # llvm-spacing uses every 34th normalized file
NEG_FILE = "xml/clang/c_basic_O2_fprofile-generate.xml"
# exit-codes: (converter, arguments, expected exit code, what the case is).
# "MISSING" is a path that does not exist.  The converters' exit codes are
# IMPL-llvmir2xml.md section 1.3 (llvmir2xml.py) and IMPL-xml2llvmir.md
# section 1.3 (xml2llvmir.py); the spec (18.4, 18.5) only says when no XML
# is written.
EXIT_CASES = [
    # `-o -` keeps the XML on stdout, where the check below looks for it (by
    # default the XML goes to a file next to the input; DEFAULT_OUTPUT_CASES).
    ("llvmir2xml.py", ["ll/direct/t_comments_all.ll", "-o", "-"], 0, "converted"),
    ("llvmir2xml.py", ["ll/direct/t_typed_ptr.ll"], 1, "wrong input IR"),
    ("llvmir2xml.py", ["ll/direct/t_no_initializer.ll"], 1, "wrong input IR"),
    ("llvmir2xml.py", ["ll/direct/t_named_md_value.ll"], 1, "wrong input IR"),
    ("llvmir2xml.py", ["ll/direct/t_delimiter.ll"], 2, "delimiter in an element (section 3.2)"),
    ("llvmir2xml.py", ["ll/direct/t_delimiter.ll", "--allow-unparse"], 2,
     "delimiter in an element, even with --allow-unparse"),
    ("llvmir2xml.py", ["MISSING"], 2, "input file not found"),
    ("llvmir2xml.py", ["--no-such-option", "ll/direct/t_comments_all.ll"], 2, "unknown option"),
    ("llvmir2xml.py", ["ll/direct/t_b15.ll"], 3, "<unparsed> reported, no XML"),
    ("llvmir2xml.py", ["ll/direct/t_b15.ll", "--allow-unparse", "-o", "-"], 0, "<unparsed> written"),
    ("xml2llvmir.py", ["xml/direct/t_comments_all.xml", "-o", "-"], 0, "restored"),
    ("xml2llvmir.py", ["ll/direct/t_comments_all.ll"], 1, "not an XML file"),
    ("xml2llvmir.py", ["MISSING"], 2, "input file not found"),
    ("xml2llvmir.py", ["--no-such-option", "xml/direct/t_comments_all.xml"], 2, "unknown option"),
    ("xml2llvmir.py", ["xml/direct/t_b15.xml", "-o", "-"], 3, "<unparsed> fragments not restored"),
]
# Without -o the output goes to the input path with its extension replaced
# (IMPL-llvmir2xml.md 1.2, IMPL-xml2llvmir.md 1.2): (tool, input copied into
# the work folder, expected output name).
DEFAULT_OUTPUT_CASES = [
    ("llvmir2xml.py", "ll/direct/t_comments_all.ll", "t_comments_all.xml"),
    ("xml2llvmir.py", "xml/direct/t_comments_all.xml", "t_comments_all.ll"),
]


def run(cmd, cwd=HERE):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, errors="replace")
    return p.returncode, p.stdout, p.stderr


def load(name):
    path = os.path.join(EXPECTED, name)
    if name.endswith(".gz"):
        with gzip.open(path, "rt", encoding="utf-8") as fh:
            return json.load(fh)
    with open(path, encoding="utf-8") as fh:
        return json.load(fh)


def save(name, data):
    os.makedirs(EXPECTED, exist_ok=True)
    path = os.path.join(EXPECTED, name)
    text = json.dumps(data, ensure_ascii=False, indent=1, sort_keys=True) + "\n"
    if name.endswith(".gz"):
        with gzip.GzipFile(path, "wb", mtime=0) as fh:
            fh.write(text.encode("utf-8"))
    else:
        with open(path, "w", encoding="utf-8") as fh:
            fh.write(text)


def compare(expected, got, what):
    """Differences between two dicts as a list of lines."""
    out = []
    for k in sorted(set(expected) | set(got)):
        e, g = expected.get(k, "(none)"), got.get(k, "(none)")
        if e != g:
            out.append(f"{what} {k}: expected {e}, got {g}")
    return out


def xml_files():
    return sorted(glob.glob(os.path.join("xml", "*", "*.xml"), root_dir=HERE))


def ll_files():
    return sorted(f for s in SETS
                  for f in glob.glob(os.path.join("ll", s, "*.ll"), root_dir=HERE))


def generated(rel):
    """True for a file of ll/ or xml/ that belongs to a set of GENERATED."""
    return rel.replace(os.sep, "/").split("/")[1] in GENERATED


def xml_of(ll):
    """The XML that runconv.py writes for a .ll (ll/SET/NAME.ll -> xml/SET/NAME.xml)."""
    rel = ll.replace(os.sep, "/")
    return "xml/" + rel.removeprefix("ll/").removesuffix(".ll") + ".xml"


def digest(rel):
    with open(os.path.join(HERE, rel), "rb") as fh:
        return hashlib.sha256(fh.read()).hexdigest()


class Checker:
    def __init__(self, args):
        self.args = args
        self.write = args.write_expected
        self.results = []                       # (step, ok, lines)
        self.work = args.work or tempfile.mkdtemp(prefix="irml-ci-")
        os.makedirs(self.work, exist_ok=True)
        self.new = {}                           # for --write-expected
        self.notes = []                         # lines printed after a step, PASS or FAIL

    # -- steps on tests/ ---------------------------------------------------

    def tools(self):
        bad = []
        for tool in (LLVM_AS, LLVM_DIS):
            try:
                rc, out, err = run([tool, "--version"])
            except FileNotFoundError:
                bad.append(f"{tool}: not found"); continue
            if not re.search(r"LLVM version 18\.1\.3\b", out + err):
                bad.append(f"{tool}: not LLVM 18.1.3: {(out + err).strip()[:120]}")
        if shutil.which("xmllint") is None:
            bad.append("xmllint: not found")
        return bad

    def conv(self):
        # XML kept in the repository (ll/direct): compared with the files.
        before = {f: digest(f) for f in xml_files() if not generated(f)}
        for f in xml_files():
            if generated(f):                    # of an earlier run
                os.remove(os.path.join(HERE, f))
        rc, out, err = run([PY, "runconv.py", *SETS])
        if rc:
            return [f"runconv.py exited with {rc}: {err.strip()[-300:]}"]
        with open(os.path.join(HERE, "conv_results.json")) as fh:
            got = {f: code for f, code, _ in json.load(fh)}
        after = {f.replace(os.sep, "/"): digest(f) for f in xml_files()}
        kept = {f: d for f, d in after.items() if not generated(f)}
        changed = {f: "changed" if f in kept else "removed"
                   for f in before if before[f] != kept.get(f)}
        changed.update({f: "added" for f in kept if f not in before})
        # XML of the generated sets (ll/clang, ll/cxx): compared with the
        # recorded digests, for each .ll that is the recorded one.
        ll_now = {f.replace(os.sep, "/"): digest(f) for f in ll_files() if generated(f)}
        xml_now = {f: d for f, d in after.items() if generated(f)}
        if self.write:
            self.new["tests.json:conv"] = got
            self.new["digests.json:ll"] = ll_now
            self.new["digests.json:xml"] = xml_now
            return []
        rec = load("digests.json")
        bad = []
        missing = sorted(set(rec["ll"]) - set(ll_now))
        if missing:
            bad.append(f"{len(missing)} of the {len(rec['ll'])} recorded .ll of ll/clang and "
                       f"ll/cxx are missing (first: {missing[0]}): make them with "
                       f"gen_tests/gen.py and gen_tests/gen_cxx.py (TESTS.md section 3.1)")
        bad += compare(load("tests.json")["conv"], got, "exit code of")
        bad += [f"{f} {how} by runconv.py (differs from tests/xml/)"
                for f, how in sorted(changed.items())]
        compared = other = 0
        for ll, d in sorted(ll_now.items()):
            if rec["ll"].get(ll) != d:
                other += 1                      # not the recorded input (or a new one)
                continue
            compared += 1
            x = xml_of(ll)
            if rec["xml"].get(x) != xml_now.get(x):
                bad.append(f"{x} differs from the recorded XML (tests/expected/digests.json)")
        self.notes.append(f"XML of ll/clang and ll/cxx: {compared} compared with the "
                          f"recorded digests")
        if other:
            self.notes.append(f"{other} .ll of ll/clang and ll/cxx differ from the recorded "
                              f"ones (TESTS.md section 4.2); their XML is not compared")
        return bad

    def roundtrip(self):
        rc, out, err = run([PY, "roundtrip.py", *ll_files(),
                            "--llvm-as", LLVM_AS, "--llvm-dis", LLVM_DIS])
        if rc:
            return [f"roundtrip.py exited with {rc}: {err.strip()[-300:]}"]
        with open(os.path.join(HERE, "rt_results.json")) as fh:
            got = {f: r for f, r, _ in json.load(fh)}
        if self.write:
            self.new["tests.json:roundtrip"] = got
            return []
        return compare(load("tests.json")["roundtrip"], got, "round trip of")

    def comments(self):
        rc, out, err = run([PY, "check_comments.py", *ll_files()])
        if rc:
            return [f"check_comments.py exited with {rc}: {err.strip()[-300:]}"]
        with open(os.path.join(HERE, "comments_results.json")) as fh:
            got = {f: r for f, r, _ in json.load(fh)}
        if self.write:
            self.new["tests.json:comments"] = got
            return []
        return compare(load("tests.json")["comments"], got, "comments of")

    def semantics(self):
        if not os.path.exists(os.environ.get("IRML_IRDUMP")
                              or os.path.join(HERE, "irdump", "irdump")):
            rc, out, err = run(["sh", os.path.join(HERE, "irdump", "build.sh")])
            if rc:
                return [f"irdump/build.sh exited with {rc}: {err.strip()[-300:]}"]
        rc, out, err = run([PY, "check_semantics.py", *ll_files()])
        if rc:
            return [f"check_semantics.py exited with {rc}: {err.strip()[-300:]}"]
        with open(os.path.join(HERE, "semantics_results.json")) as fh:
            got = json.load(fh)
        if self.write:
            self.new["tests.json:semantics"] = got
            return []
        return compare(load("tests.json")["semantics"], got, "semantics of")

    def xsd(self):
        files = xml_files()
        rc, out, err = run([PY, os.path.join(SCHEMA, "validate.py"),
                            os.path.join(SCHEMA, "LLVM-IRML.xsd"), *files])
        want = f"{len(files)}/{len(files)} valid"
        if rc == 0 and out.splitlines()[:1] == [want]:
            return []
        return [f"validate.py exited with {rc}; expected '{want}'",
                *out.splitlines()[:20], *err.splitlines()[-5:]]

    def xmllint(self):
        sys.path.insert(0, SCHEMA)
        from irml_strip import strip_comments
        from lxml import etree
        files = xml_files()
        bad = []
        with tempfile.TemporaryDirectory() as td:
            stripped = []
            for i, f in enumerate(files):
                out = os.path.join(td, f"{i}.xml")
                strip_comments(etree.parse(os.path.join(HERE, f))).write(out)
                stripped.append((out, f))
            for k in range(0, len(stripped), 200):
                chunk = stripped[k:k + 200]
                rc, out, err = run(["xmllint", "--noout", "--schema",
                                    os.path.join(SCHEMA, "LLVM-IRML.xsd"),
                                    *[s for s, _ in chunk]])
                if rc:
                    names = dict(chunk)
                    for line in err.splitlines():
                        m = re.match(r"(\S+?)(:\d+:.*| fails to validate)$", line)
                        if m and m.group(1) in names and "validates" not in line:
                            bad.append(names[m.group(1)] + m.group(2))
                    if not bad:
                        bad.append(f"xmllint exited with {rc}: {err.strip()[-300:]}")
        return bad[:50]

    def exit_codes(self):
        """Every case of EXIT_CASES ends with its exit code; llvmir2xml.py
        writes the XML (to stdout, `-o -`) only when it ends with 0, and never
        writes it when it ends with 1, 2 or 3.  Without -o, each converter
        writes to the input path with its extension replaced
        (DEFAULT_OUTPUT_CASES)."""
        bad = []
        missing = os.path.join(self.work, "no-such-file")
        for tool, args, want, what in EXIT_CASES:
            argv = [missing if a == "MISSING" else a for a in args]
            rc, out, err = run([PY, os.path.join(ROOT, tool), *argv])
            if rc != want:
                bad.append(f"{tool} {' '.join(args)}: exit code {rc}, expected {want} ({what})")
            if tool == "llvmir2xml.py" and (rc == 0) != out.startswith("<?xml"):
                bad.append(f"{tool} {' '.join(args)}: XML {'written' if out else 'not written'} "
                           f"with exit code {rc}")
        folder = os.path.join(self.work, "default-output")
        shutil.rmtree(folder, ignore_errors=True)
        os.makedirs(folder)
        for tool, src, want_name in DEFAULT_OUTPUT_CASES:
            copied = os.path.join(folder, os.path.basename(src))
            shutil.copyfile(os.path.join(HERE, src), copied)
            rc, out, err = run([PY, os.path.join(ROOT, tool), copied])
            want = os.path.join(folder, want_name)
            if rc != 0 or out or not os.path.exists(want):
                bad.append(f"{tool} {os.path.basename(src)} (no -o): exit code {rc}, "
                           f"stdout {'not empty' if out else 'empty'}, "
                           f"{want_name} {'written' if os.path.exists(want) else 'not written'}")
        return bad

    @staticmethod
    def sch_lines(out):
        """The 'N error: ...' and 'N warning: ...' lines of check_sch.py."""
        return sorted(l.strip() for l in out.splitlines()
                      if re.match(r"\s*\d+ (error|warning): ", l))

    def schematron(self):
        exp = None if self.write else load("tests.json")["schematron"]
        files = xml_files()
        with_errors = sorted(exp["files_with_errors"]) if exp else []
        if self.write:
            # Find the files with errors (the same check as check_sch.py).
            sys.path.insert(0, SCHEMA)
            from irml_strip import strip_comments
            from lxml import etree, isoschematron
            sch = etree.parse(os.path.join(SCHEMA, "LLVM-IRML.sch"))
            phases = {p: isoschematron.Schematron(sch, phase=p)
                      for p in ("structure", "comments")}
            for f in files:
                raw = etree.parse(os.path.join(HERE, f))
                if not (phases["structure"].validate(strip_comments(raw))
                        and phases["comments"].validate(raw)):
                    with_errors.append(f)
        clean = [f for f in files if f not in with_errors]
        got = {}
        rc, out, err = run([PY, os.path.join(SCHEMA, "check_sch.py"),
                            os.path.join(SCHEMA, "LLVM-IRML.sch"), *clean])
        got["others"] = {"exit": rc, "first": out.splitlines()[:1],
                         "messages": self.sch_lines(out)}
        for f in with_errors:
            rc, out, err = run([PY, os.path.join(SCHEMA, "check_sch.py"),
                                os.path.join(SCHEMA, "LLVM-IRML.sch"), f])
            got[f] = {"exit": rc, "first": out.splitlines()[:1],
                      "messages": self.sch_lines(out)}
        if self.write:
            self.new["tests.json:schematron"] = {"files_with_errors": with_errors,
                                                 "results": got}
            return []
        want = exp["results"]
        want["others"]["first"] = [f"{len(clean)}/{len(clean)} files without errors"]
        return [f"check_sch.py on {k}: expected {want.get(k)}, got {got.get(k)}"
                for k in sorted(set(want) | set(got)) if want.get(k) != got.get(k)]

    def neg_tests(self):
        rc, out, err = run([PY, os.path.join(SCHEMA, "neg_tests.py"), NEG_FILE])
        lines = out.splitlines()
        last = lines[-1] if lines else ""
        if self.write:
            self.new["tests.json:neg_tests"] = {"file": NEG_FILE, "summary": last}
            return []
        want = load("tests.json")["neg_tests"]["summary"]
        if rc == 0 and last == want and not any(l.startswith(("FAIL", "SKIP")) for l in lines):
            return []
        return [f"neg_tests.py exited with {rc}; expected '{want}', got '{last}'",
                *[l for l in lines if l.startswith(("FAIL", "SKIP"))],
                *err.splitlines()[-5:]]

    @staticmethod
    def spacing_counts(out, prefix=""):
        got = {}
        for line in out.splitlines():
            m = re.match(r"(keep|ins|del|del2) (\{.*\})$", line)
            if m:
                got[prefix + m.group(1)] = json.loads(m.group(2).replace("'", '"'))
        return got

    def run_spacing(self, lst):
        """spacing.py on the files of `lst`, with spaces and with tabs
        (--tab); the counts of each mode ("tab:" before the tab modes),
        the exit code (0 only if both are 0) and the output."""
        got, rcs, outs = {}, [], []
        for extra, prefix in (([], ""), (["--tab"], "tab:")):
            rc, out, err = run([PY, os.path.join(HERE, "llvmtest", "spacing.py"), lst,
                                "--llvm-as", LLVM_AS, *extra])
            got.update(self.spacing_counts(out, prefix))
            rcs.append(rc)
            outs.append(out)
        return got, max(rcs), "\n".join(outs)

    def spacing(self):
        lst = os.path.join(self.work, "spacing_cxx.txt")
        with open(lst, "w") as fh:
            fh.write("".join(os.path.join(HERE, f) + "\n"
                             for f in ll_files() if f.startswith("ll/cxx/")))
        got, rc, out = self.run_spacing(lst)
        if self.write:
            self.new["tests.json:spacing"] = got
            return []
        want = load("tests.json")["spacing"]
        bad = compare(want, got, "spacing.py mode")
        if rc:
            bad.append(f"spacing.py exited with {rc}")
            bad += [l for l in out.splitlines() if re.match(r"\w+ (diff|err) ", l)][:20]
        return bad

    # -- steps on llvm/test --------------------------------------------------

    def llvm_list(self):
        if not self.args.llvm_test_list:
            return None
        with open(self.args.llvm_test_list) as fh:
            return [l.strip() for l in fh if l.strip()]

    def suite(self, name, test_dir, subset, extra=()):
        out_dir = os.path.join(self.work, name)
        # run_suite.py skips the files already in results.jsonl (so that a
        # run that stopped can be resumed); a check must convert every file
        # with the converter as it is now, so the results of an earlier run
        # in the same --work folder are removed first.
        if os.path.isdir(out_dir):
            shutil.rmtree(out_dir)
        cmd = [PY, os.path.join(HERE, "llvmtest", "run_suite.py"), out_dir,
               "--test-dir", test_dir, "--llvm-as", LLVM_AS, "--llvm-dis", LLVM_DIS,
               *extra]
        # llvm-as 18.1.3 is fixed: whether it accepts a file is taken from
        # the recorded results when they exist (run_suite.py --as-ok).
        expected = os.path.join(EXPECTED, "llvm_test.json.gz")
        if os.path.exists(expected) and name in load("llvm_test.json.gz"):
            cmd += ["--as-ok", expected, name]
        if subset is not None:
            lst = os.path.join(self.work, name + "_list.txt")
            with open(lst, "w") as fh:
                fh.write("".join(os.path.join(test_dir, f) + "\n" for f in subset))
            cmd += ["--list", lst]
        rc, out, err = run(cmd)
        if rc:
            return None, [f"run_suite.py exited with {rc}: {err.strip()[-300:]}"]
        got, bad = {}, []
        with open(os.path.join(out_dir, "results.jsonl")) as fh:
            for line in fh:
                r = json.loads(line)
                got[r["file"]] = [r["as_ok"], r["fwd_rc"], r.get("rt")]
                if r["traceback"]:
                    bad.append(f"{r['file']}: Traceback in llvmir2xml.py")
        return got, bad

    def expected_llvm(self, key, subset):
        want = load("llvm_test.json.gz")[key]
        if subset is not None:
            keep = set(subset)
            want = {k: v for k, v in want.items() if k in keep}
        return want

    def make_norm(self, subset):
        """mknorm.py into <work>/norm-ll, unless --keep-norm and it is there
        from an earlier run (it depends only on llvm/test and llvm-as, not
        on the converter).  Returns the problems."""
        norm_ll = os.path.join(self.work, "norm-ll")
        stamp = os.path.join(norm_ll, "mknorm.done")
        if self.args.keep_norm and os.path.exists(stamp):
            with open(stamp) as fh:
                print(f"   norm-ll kept from an earlier run ({fh.read().strip()})")
            return []
        if os.path.isdir(norm_ll):
            shutil.rmtree(norm_ll)
        cmd = [PY, os.path.join(HERE, "llvmtest", "mknorm.py"), "--test-dir",
               self.args.llvm_test, "--out", norm_ll,
               "--llvm-as", LLVM_AS, "--llvm-dis", LLVM_DIS]
        if subset is not None:
            lst = os.path.join(self.work, "norm_list.txt")
            with open(lst, "w") as fh:
                fh.write("".join(f + "\n" for f in subset))
            cmd += ["--list", lst]
        rc, out, err = run(cmd)
        m = re.match(r"(\d+) of (\d+) valid file", out)
        if rc or not m or m.group(1) != m.group(2):
            return [f"mknorm.py exited with {rc}: {out.strip()} {err.strip()[-300:]}"]
        with open(stamp, "w") as fh:
            fh.write(out.strip().splitlines()[0] + "\n")
        return []

    def llvm_norm(self):
        subset = self.llvm_list()
        norm_ll = os.path.join(self.work, "norm-ll")
        bad = self.make_norm(subset)
        if bad:
            return bad
        written = sorted(os.path.relpath(os.path.join(d, f), norm_ll)
                         for d, _, fs in os.walk(norm_ll) for f in fs if f.endswith(".ll"))
        got, bad = self.suite("norm", norm_ll, written if subset is not None else None)
        if got is None:
            return bad
        if self.write:
            self.new["llvm_test.json.gz:norm"] = got
            return bad
        return bad + compare(self.expected_llvm("norm", subset), got,
                             "normalized llvm/test")[:50]

    def llvm_schema(self):
        subset = self.llvm_list()
        bad, new = [], {}
        for name in ("norm",):
            out_dir = os.path.join(self.work, name)
            rc, out, err = run([PY, os.path.join(HERE, "llvmtest", "check_schema.py"),
                                out_dir])
            if rc:
                bad.append(f"check_schema.py {name} exited with {rc}: {err.strip()[-300:]}")
                continue
            for kind in ("xsd", "sch"):
                with open(os.path.join(out_dir, f"{kind}_bad.json")) as fh:
                    new[f"{name}_{kind}_bad"] = sorted(r["file"] for r in json.load(fh))
        if self.write:
            for k, v in new.items():
                self.new[f"llvm_test.json.gz:{k}"] = v
            return bad
        exp = load("llvm_test.json.gz")
        for k, v in new.items():
            want = exp[k]
            if subset is not None:
                keep = set(subset)
                want = [f for f in want if f in keep]
            for f in sorted(set(want) - set(v)):
                bad.append(f"{k}: {f} expected, but has no error")
            for f in sorted(set(v) - set(want)):
                bad.append(f"{k}: {f} has an error, not expected")
        return bad[:50]

    def llvm_orig(self):
        """The .ll files of llvm/test as they are (TESTS.md section 5.5)."""
        subset = self.llvm_list()
        got, bad = self.suite("orig", self.args.llvm_test, subset)
        if got is None:
            return bad
        out_dir = os.path.join(self.work, "orig")
        rc, out, err = run([PY, os.path.join(HERE, "llvmtest", "check_schema.py"), out_dir])
        if rc:
            return bad + [f"check_schema.py orig exited with {rc}: {err.strip()[-300:]}"]
        schema_bad = {}
        for kind in ("xsd", "sch"):
            with open(os.path.join(out_dir, f"{kind}_bad.json")) as fh:
                schema_bad[kind] = sorted(r["file"] for r in json.load(fh))
        # The criteria that hold whatever the expected results are.
        for f, (as_ok, rc, rt) in sorted(got.items()):
            if as_ok and rc == 0 and rt != "same":
                bad.append(f"{f}: valid IR converted, but the round trip is {rt}")
            if as_ok and rc == 2:
                bad.append(f"{f}: valid IR, but exit code 2")
            if as_ok and rc == 0 and (f in schema_bad["xsd"] or f in schema_bad["sch"]):
                bad.append(f"{f}: valid IR converted, but the XML has a schema error")
        if self.write:
            self.new["llvm_test.json.gz:orig"] = got
            for kind in ("xsd", "sch"):
                self.new[f"llvm_test.json.gz:orig_{kind}_bad"] = schema_bad[kind]
            return bad
        bad += compare(self.expected_llvm("orig", subset), got, "llvm/test")[:50]
        exp = load("llvm_test.json.gz")
        for kind in ("xsd", "sch"):
            want = exp[f"orig_{kind}_bad"]
            if subset is not None:
                keep = set(subset)
                want = [f for f in want if f in keep]
            for f in sorted(set(want) - set(schema_bad[kind])):
                bad.append(f"orig_{kind}_bad: {f} expected, but has no error")
            for f in sorted(set(schema_bad[kind]) - set(want)):
                bad.append(f"orig_{kind}_bad: {f} has an error, not expected")
        return bad[:60]

    def llvm_spacing(self):
        norm_ll = os.path.join(self.work, "norm-ll")
        files = sorted(os.path.relpath(os.path.join(d, f), norm_ll)
                       for d, _, fs in os.walk(norm_ll) for f in fs if f.endswith(".ll"))
        files = files[::SPACING_STEP]
        lst = os.path.join(self.work, "spacing_llvm.txt")
        with open(lst, "w") as fh:
            fh.write("".join(os.path.join(norm_ll, f) + "\n" for f in files))
        got, rc, out = self.run_spacing(lst)
        got["files"] = len(files)
        if self.write:
            self.new["llvm_test.json.gz:spacing"] = got
            return []
        bad = compare(load("llvm_test.json.gz")["spacing"], got, "spacing.py")
        if rc:
            bad.append(f"spacing.py exited with {rc}")
            bad += [l for l in out.splitlines() if re.match(r"\w+ (diff|err) ", l)][:20]
        return bad

    # -- driver --------------------------------------------------------------

    def step(self, name):
        fn = getattr(self, name.replace("-", "_"))
        print(f"== {name}", flush=True)
        started = time.monotonic()
        try:
            bad = fn()
        except Exception as exc:                # noqa: BLE001
            bad = [f"{type(exc).__name__}: {exc}"]
        seconds = time.monotonic() - started
        ok = not bad
        self.results.append((name, ok, seconds))
        for line in bad[:50]:
            print("   " + line)
        if len(bad) > 50:
            print(f"   ... and {len(bad) - 50} more")
        for line in self.notes:
            print("   note: " + line)
        self.notes = []
        print(f"{self.label(ok)} {name} ({seconds:.0f} s)", flush=True)
        if not ok and os.environ.get("GITHUB_ACTIONS") == "true":
            # An annotation on the run's summary page of GitHub Actions.
            print(f"::error title=FAIL {name}::{len(bad)} result(s) differ; "
                  f"first: {bad[0][:300].replace('%', '%25')}", flush=True)
        return ok

    def label(self, ok):
        """PASS / FAIL; with --write-expected, nothing is compared (WROTE)."""
        return ("WROTE" if self.write else "PASS") if ok else "FAIL"

    def write_expected(self):
        files = {}
        for key, value in self.new.items():
            name, part = key.split(":")
            if name not in files:
                path = os.path.join(EXPECTED, name)
                files[name] = load(name) if os.path.exists(path) else {}
            files[name][part] = value
        for name, data in files.items():
            save(name, data)
            print(f"written: tests/expected/{name} ({', '.join(sorted(data))})")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--llvm-test", metavar="DIR",
                    help="llvm/test of LLVM 18.1.3; adds the llvm-* steps")
    ap.add_argument("--llvm-test-list", metavar="FILE",
                    help="check only these files of llvm/test (paths relative to DIR)")
    ap.add_argument("--only", nargs="+", metavar="STEP", choices=BASIC + LLVM,
                    help="run only these steps")
    ap.add_argument("--work", metavar="DIR",
                    help="folder for the llvm/test results (default: a new temporary folder); "
                         "results of an earlier run there are removed, not reused")
    ap.add_argument("--write-expected", action="store_true",
                    help="write the results to tests/expected/ instead of checking them")
    ap.add_argument("--keep-norm", action="store_true",
                    help="reuse the normalized llvm/test (<work>/norm-ll) of an earlier "
                         "run with the same --work (it does not depend on the converter)")
    args = ap.parse_args()
    if args.llvm_test:
        args.llvm_test = os.path.abspath(args.llvm_test)
    steps = args.only or (BASIC + (LLVM if args.llvm_test else []))
    if any(s in LLVM for s in steps) and not args.llvm_test:
        ap.error("the llvm-* steps need --llvm-test DIR")
    if args.llvm_test_list and "llvm-spacing" in steps:
        steps = [s for s in steps if s != "llvm-spacing"]
        print("llvm-spacing is skipped with --llvm-test-list")
    ck = Checker(args)
    for s in steps:
        ck.step(s)
    print()
    for name, ok, seconds in ck.results:
        print(f"{ck.label(ok)}  {name}  ({seconds:.0f} s)")
    if args.write_expected:
        ck.write_expected()
        return 0 if all(ok for _, ok, _ in ck.results) else 1
    failed = [name for name, ok, _ in ck.results if not ok]
    print("PASS" if not failed else "FAIL: " + ", ".join(failed))
    passed = not failed
    return 0 if passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
