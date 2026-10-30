#!/usr/bin/env python3
"""Run the tests and check that every result is the expected one.

usage: ci_check.py [--llvm-test DIR] [--only STEP ...] [--work DIR]
                   [--llvm-test-list FILE] [--write-expected]

Each step runs one of the test scripts and compares what it reports with
tests/expected/ (TESTS.md 7 章).  A step is PASS only when every result is
the expected one.  For each step the script prints "PASS step" or, after the
results that differ from the expected ones (up to 50), "FAIL step".  At the
end it lists every step with PASS or FAIL, then prints PASS and exits with 0
only when every step it ran is PASS; otherwise it prints "FAIL: " and the
names of the failed steps, and exits with 1.

Steps on the files in tests/ (always run, unless --only is given):

  tools       llvm-as and llvm-dis are LLVM 18.1.3, and xmllint is found
  conv        runconv.py: the exit code of each .ll in ll/clang, ll/direct
              and ll/cxx, and each XML is the same as the one in tests/xml/
  roundtrip   roundtrip.py: the result of each .ll
  xsd         validate.py: every XML is valid
  xmllint     xmllint --schema: every XML without <comment> is valid
  schematron  check_sch.py: the errors and warnings
  neg-tests   neg_tests.py: every mutation is detected
  spacing     spacing.py on ll/cxx, with spaces and with tabs: the counts
              of each mode

Steps on llvm/test of LLVM 18.1.3 (only with --llvm-test DIR).  Only the
normalized files are checked: every .ll that llvm-as accepts, passed
through llvm-as | llvm-dis (the form the IR printer writes, TESTS.md 5 章):

  llvm-norm    mknorm.py, then run_suite.py on the normalized files: the
               exit code and the round-trip result of each file
  llvm-schema  check_schema.py: the files with errors
  llvm-spacing spacing.py on every 34th normalized file, with spaces and
               with tabs: the counts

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
LLVM_AS = os.environ.get("IRML_LLVM_AS") or "llvm-as"
LLVM_DIS = os.environ.get("IRML_LLVM_DIS") or "llvm-dis"
PY = sys.executable

BASIC = ["tools", "conv", "roundtrip", "xsd", "xmllint", "schematron",
         "neg-tests", "spacing"]
LLVM = ["llvm-norm", "llvm-schema", "llvm-spacing"]
SPACING_STEP = 34          # llvm-spacing uses every 34th normalized file
NEG_FILE = "xml/clang/c_basic_O2_fprofile-generate.xml"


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
        before = {f: digest(f) for f in xml_files()}
        rc, out, err = run([PY, "runconv.py", *SETS])
        if rc:
            return [f"runconv.py exited with {rc}: {err.strip()[-300:]}"]
        with open(os.path.join(HERE, "conv_results.json")) as fh:
            got = {f: code for f, code, _ in json.load(fh)}
        after = {f: digest(f) for f in xml_files()}
        changed = {f: "changed" if f in after else "removed"
                   for f in before if before[f] != after.get(f)}
        changed.update({f: "added" for f in after if f not in before})
        if self.write:
            self.new["tests.json:conv"] = got
            return []
        bad = compare(load("tests.json")["conv"], got, "exit code of")
        bad += [f"{f} {how} by runconv.py (differs from tests/xml/)"
                for f, how in sorted(changed.items())]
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

    def suite(self, name, test_dir, subset):
        out_dir = os.path.join(self.work, name)
        # run_suite.py skips the files already in results.jsonl (so that a
        # run that stopped can be resumed); a check must convert every file
        # with the converter as it is now, so the results of an earlier run
        # in the same --work folder are removed first.
        if os.path.isdir(out_dir):
            shutil.rmtree(out_dir)
        cmd = [PY, os.path.join(HERE, "llvmtest", "run_suite.py"), out_dir,
               "--test-dir", test_dir, "--llvm-as", LLVM_AS, "--llvm-dis", LLVM_DIS]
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

    def llvm_norm(self):
        subset = self.llvm_list()
        norm_ll = os.path.join(self.work, "norm-ll")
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
