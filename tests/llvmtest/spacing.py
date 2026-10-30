#!/usr/bin/env python3
"""Check that the spacing between tokens does not change the XML (section 14.6).

usage: spacing.py FILE_LIST [--mode MODE ...] [--tab] [--jobs N] [--llvm-as PATH]

For each .ll in FILE_LIST (one path per line), a variant is made with the spaces between tokens changed, outside strings and
comments:

  ins    a space on both sides of `, ( ) [ ] { } < > =`
  del    no space on either side of `, ( ) [ ] { } < > =`
  del2   as del, and no space between a word and a following `% @ ! # "`
  keep   no change (useful only with --tab)

With --tab, every space left outside strings and comments, the indentation
included, is then replaced by a tab (LLLexer.cpp skips a tab like a space);
--mode then defaults to keep, ins, del and del2.

A variant that llvm-as does not accept is skipped.  The file itself is
converted first; if that does not exit with 0 (a form outside
the spec, or wrong IR), its variants are not compared ("orig-err").
Otherwise llvmir2xml.py must convert each variant with exit code 0
to the same XML: the spacing between tokens is a form the spec handles
(section 14.6).  The two XML documents are compared with their comments and the
white space between elements removed; white space inside a text, such as a
tab in place of a space, is compared.  Each variant is "same", "diff" (the
XML differs), "err" (the variant gave an exit code other than 0), "skip" or
"orig-err".  Lists the variants that are "diff" or "err"; exit status 1 if
there is one.
"""
import argparse, os, re, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.dirname(HERE))         # tests/
sys.path.insert(0, os.path.join(ROOT, "schema"))
import irml_inproc                                # noqa: E402
from irml_strip import strip_comments           # noqa: E402
from lxml import etree                          # noqa: E402

ARGS = None            # the options, in the worker processes
ORIG = None            # file -> (exit code, XML key) of the file itself


def _init(args, orig):
    global ARGS, ORIG
    ARGS, ORIG = args, orig
    irml_inproc.load()


def original(f):
    """The exit code and the XML of the file itself."""
    with tempfile.TemporaryDirectory() as td:
        x = os.path.join(td, "o.xml")
        rc, _ = irml_inproc.fwd([f, "-o", x])
        return f, rc, (xml_key(x) if rc == 0 else None)


def one(job):
    f, mode = job
    rc, key = ORIG[f]
    if rc != 0:
        # The file itself is not converted without a report (a form
        # outside the spec, or wrong IR): the variant is not compared.
        return mode, f, "orig-err", ""
    with tempfile.TemporaryDirectory() as td:
        v = os.path.join(td, "v.ll")
        with open(v, "w") as fh:
            fh.write(variant(open(f).read(), mode, ARGS.tab))
        if subprocess.run([ARGS.llvm_as, v, "-o", os.devnull],
                          capture_output=True).returncode:
            return mode, f, "skip", ""
        rc, err = irml_inproc.fwd([v, "-o", os.path.join(td, "v.xml")])
        if rc != 0:
            return mode, f, "err", err[-300:]
        same = xml_key(os.path.join(td, "v.xml")) == key
        return mode, f, "same" if same else "diff", ""

# A string, a quoted name, a metadata string: kept as they are.  A string
# may go on to the next lines (LLLexer.cpp reads a string up to the next
# `"`, newlines included).
STRING_START_RE = re.compile(r'(?:c|!|%|@|\$)?"')


def _segments(text: str):
    """Split `text` into lines of (kind, text) segments: "code", "string"
    (with its prefix) and "comment" (from `;` to the end of the line), with
    the strings that go on to the next lines kept as strings."""
    lines, in_string = [], False
    for line in text.split("\n"):
        segs, i = [], 0
        if in_string:
            j = line.find('"')
            if j < 0:
                lines.append([("string", line)])
                continue
            segs.append(("string", line[:j + 1]))
            i, in_string = j + 1, False
        code_start = i
        while i < len(line):
            c = line[i]
            if c == ";":
                break
            m = STRING_START_RE.match(line, i) if c in 'c!%@$"' else None
            if m and (c == '"' or i == code_start or not re.match(r"[-\w.$]", line[i - 1])):
                segs.append(("code", line[code_start:i]))
                j = line.find('"', m.end())
                if j < 0:
                    segs.append(("string", line[i:]))
                    in_string, i = True, len(line)
                else:
                    segs.append(("string", line[i:j + 1]))
                    i = j + 1
                code_start = i
                continue
            i += 1
        if not in_string:
            segs.append(("code", line[code_start:i]))
            if i < len(line):
                segs.append(("comment", line[i:]))
        lines.append(segs)
    return lines


def variant(text: str, mode: str, tab: bool = False) -> str:
    out = []
    for segs in _segments(text):
        parts = []
        for k, (kind, p) in enumerate(segs):
            if kind == "code":
                if mode in ("del", "del2"):
                    p = re.sub(r"\s*([,()\[\]{}<>=])\s*", r"\1", p)
                    if mode == "del2":
                        p = re.sub(r"([A-Za-z0-9_])\s+([%@!#])", r"\1\2", p)
                        if k + 1 < len(segs) and segs[k + 1][0] == "string" and \
                                segs[k + 1][1].startswith('"'):
                            # a word before a string: `asm "nop"` -> `asm"nop"`
                            p = re.sub(r"([A-Za-z0-9_])\s+$", r"\1", p)
                elif mode == "ins":
                    p = re.sub(r"(?<!!)([,()\[\]{}<>=])", r" \1 ", p)
                if tab:
                    p = p.replace(" ", "\t")
            parts.append(p)
        out.append("".join(parts))
    return "\n".join(out)


def xml_key(path: str) -> bytes:
    """The XML without <comment> and without the white space between
    elements."""
    doc = strip_comments(etree.parse(path))
    for e in doc.iter():
        if e.text is not None and not e.text.strip():
            e.text = None
        if e.tail is not None and not e.tail.strip():
            e.tail = None
    return etree.tostring(doc, method="c14n")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("file_list")
    ap.add_argument("--mode", action="append", choices=("ins", "del", "del2", "keep"))
    ap.add_argument("--tab", action="store_true",
                    help="then replace every space outside strings and comments by a tab")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    ap.add_argument("--llvm-as", default=os.environ.get("IRML_LLVM_AS") or "llvm-as")
    args = ap.parse_args()
    modes = args.mode or (["keep", "ins", "del", "del2"] if args.tab
                          else ["ins", "del", "del2"])
    files = [l.strip() for l in open(args.file_list) if l.strip()]

    # The converter runs in the worker processes (irml_inproc), not as a
    # command for every file.
    with irml_inproc.Pool(args.jobs, initializer=_init, initargs=(args, None)) as pool:
        orig = {f: (rc, key) for f, rc, key in pool.imap(original, files, chunksize=4)}

    jobs = [(f, m) for m in modes for f in files]
    counts = {m: {"same": 0, "diff": 0, "err": 0, "skip": 0, "orig-err": 0}
              for m in modes}
    bad = []
    with irml_inproc.Pool(args.jobs, initializer=_init, initargs=(args, orig)) as pool:
        for mode, f, result, err in pool.imap(one, jobs, chunksize=4):
            counts[mode][result] += 1
            if result in ("diff", "err"):
                bad.append((mode, f, result, err))
    for m in modes:
        print(m, counts[m])
    for mode, f, result, err in bad:
        print(f"{mode} {result} {f} {err.strip()[:200]}")
    return 1 if bad else 0


if __name__ == "__main__":
    raise SystemExit(main())
