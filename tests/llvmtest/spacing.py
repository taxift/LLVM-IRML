#!/usr/bin/env python3
"""Check that the spacing between tokens does not change the XML (14.6 節).

usage: spacing.py FILE_LIST [--mode MODE ...] [--jobs N] [--llvm-as PATH]

For each .ll in FILE_LIST (one path per line; use .ll files in the form the
IR printer writes, such as tests/ll/clang/ or the output of mknorm.py), a
variant is made with the spaces between tokens changed, outside strings and
comments:

  ins    a space on both sides of `, ( ) [ ] { } < > =`
  del    no space on either side of `, ( ) [ ] { } < > =`
  del2   as del, and no space between a word and a following `% @ ! # "`

A variant that llvm-as does not accept is skipped.  Otherwise llvmir2xml.py
--strict converts both the file and the variant, and the two XML documents
are compared with their comments and all white space removed.  Each file
is "same", "diff" (the XML differs), or "err" (the variant gave an exit
code other than 0).  Lists the files that are not "same".
"""
import argparse, os, re, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
sys.path.insert(0, os.path.join(ROOT, "schema"))
import llvmir2xml as L                            # noqa: E402
from irml_strip import strip_comments           # noqa: E402
from lxml import etree                          # noqa: E402

# A string, a quoted name, a metadata string: kept as they are.
STRING_RE = re.compile(r'((?:c|!|%|@|\$)?"[^"]*")')


def variant(text: str, mode: str) -> str:
    out = []
    for line in text.split("\n"):
        code, _ = L.strip_comment(line)
        rest = line.removeprefix(code)
        parts = STRING_RE.split(code)
        for i in range(0, len(parts), 2):
            p = parts[i]
            if mode in ("del", "del2"):
                p = re.sub(r"\s*([,()\[\]{}<>=])\s*", r"\1", p)
                if mode == "del2":
                    p = re.sub(r"([A-Za-z0-9_])\s+([%@!#])", r"\1\2", p)
                    if i + 1 < len(parts) and parts[i + 1].startswith('"'):
                        # a word before a string: `asm "nop"` -> `asm"nop"`
                        p = re.sub(r"([A-Za-z0-9_])\s+$", r"\1", p)
            else:
                p = re.sub(r"(?<!!)([,()\[\]{}<>=])", r" \1 ", p)
            parts[i] = p
        out.append("".join(parts) + rest)
    return "\n".join(out)


def xml_key(path: str) -> bytes:
    doc = strip_comments(etree.parse(path))
    return re.sub(rb"\s+", b"", etree.tostring(doc, method="c14n"))


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("file_list")
    ap.add_argument("--mode", action="append", choices=("ins", "del", "del2"))
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    ap.add_argument("--llvm-as", default=os.environ.get("IRML_LLVM_AS") or "llvm-as")
    args = ap.parse_args()
    modes = args.mode or ["ins", "del", "del2"]
    files = [l.strip() for l in open(args.file_list) if l.strip()]
    fwd = os.path.join(ROOT, "llvmir2xml.py")

    def one(job):
        f, mode = job
        with tempfile.TemporaryDirectory() as td:
            v = os.path.join(td, "v.ll")
            with open(v, "w") as fh:
                fh.write(variant(open(f).read(), mode))
            if subprocess.run([args.llvm_as, v, "-o", os.devnull],
                              capture_output=True).returncode:
                return mode, f, "skip", ""
            p = subprocess.run([sys.executable, fwd, "--strict", v, "-o",
                                os.path.join(td, "v.xml")],
                               capture_output=True, text=True)
            if p.returncode != 0:
                return mode, f, "err", p.stderr[-300:]
            subprocess.run([sys.executable, fwd, f, "-o", os.path.join(td, "o.xml")],
                           capture_output=True)
            same = xml_key(os.path.join(td, "v.xml")) == xml_key(os.path.join(td, "o.xml"))
            return mode, f, "same" if same else "diff", ""

    jobs = [(f, m) for m in modes for f in files]
    counts = {m: {"same": 0, "diff": 0, "err": 0, "skip": 0} for m in modes}
    bad = []
    with ThreadPoolExecutor(args.jobs) as ex:
        for mode, f, result, err in ex.map(one, jobs):
            counts[mode][result] += 1
            if result in ("diff", "err"):
                bad.append((mode, f, result, err))
    for m in modes:
        print(m, counts[m])
    for mode, f, result, err in bad:
        print(f"{mode} {result} {f} {err.strip()[:200]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
