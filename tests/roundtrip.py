#!/usr/bin/env python3
"""Round-trip check: .ll -> XML (llvmir2xml.py) -> .ll (xml2llvmir.py).

The restored .ll is compared with the original after both are normalized by
llvm-as | llvm-dis (18.1.3).  LLVM-IRML keeps the order of every top-level
line (3 章), so the original is compared as it is.
"""
import os, re, subprocess, sys, json, tempfile
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
# The converters (llvmir2xml.py, xml2llvmir.py) are looked up in the folder
# above this one, or in $IRML_HOME if it is set.
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(HERE)
FWD = os.path.join(ROOT, "llvmir2xml.py")
REV = os.path.join(ROOT, "xml2llvmir.py")
# llvm-as / llvm-dis of LLVM 18.1. Each is taken from the command-line option,
# else from the environment variable, else from the default.
LLVM_AS = os.environ.get("IRML_LLVM_AS") or "llvm-as"
LLVM_DIS = os.environ.get("IRML_LLVM_DIS") or "llvm-dis"

SECTION_OF = [
    (re.compile(r'^module\s+asm\b'), "module_asms"),
    (re.compile(r'^\$\S+\s*=\s*comdat\b|^\$"'), "comdats"),
    (re.compile(r'^@'), "globals"),
    (re.compile(r'^declare\b'), "declarations"),
    (re.compile(r'^attributes\s+#'), "attribute_groups"),
    (re.compile(r'^!'), "metadata_defs"),
    (re.compile(r'^uselistorder'), "uselistorders"),
]


def regroup(text):
    sys.path.insert(0, ROOT)
    import llvmir2xml as L
    head, order, sections = [], [], {}
    lines = text.splitlines()
    i = 0
    while i < len(lines):
        raw = lines[i]; i += 1
        code = L.strip_comment(raw)[0].strip()
        if not code:
            continue
        if code.startswith(("source_filename", "target ")):
            head.append(code); continue
        if code.startswith("^"):
            sections.setdefault("summary", []).append(code)
            continue
        if code.startswith("define"):
            block = [raw]
            while i < len(lines):
                block.append(lines[i]); i += 1
                if L.strip_comment(lines[i - 1])[0].strip() == "}":
                    break
            order.append(("item", "\n".join(block))); continue
        if L.TYPE_DEF_RE.match(code):
            order.append(("item", code)); continue
        for rx, name in SECTION_OF:
            if rx.match(code):
                if name not in sections:
                    sections[name] = []
                    order.append(("section", name))
                sections[name].append(code)
                break
        else:
            order.append(("item", code))
    out = head[:]
    for kind, v in order:
        if kind == "item":
            out.append(v)
        else:
            out.extend(sections[v])
    out.extend(sections.get("summary", []))
    return "\n".join(out) + "\n"


def norm(text):
    a = subprocess.run([LLVM_AS, "-", "-o", "-"], input=text.encode(), capture_output=True)
    if a.returncode:
        return None, a.stderr.decode()
    d = subprocess.run([LLVM_DIS, "-", "-o", "-"], input=a.stdout, capture_output=True)
    return d.stdout.decode(), d.stderr.decode()


def check(path):
    orig = open(path).read()
    with tempfile.TemporaryDirectory() as td:
        x = os.path.join(td, "a.xml"); b = os.path.join(td, "b.ll")
        p = subprocess.run([sys.executable, FWD, "--allow-unparse", path, "-o", x], capture_output=True, text=True)
        if p.returncode != 0:
            return path, "fwd-error", p.stderr[-300:]
        p = subprocess.run([sys.executable, REV, x, "-o", b], capture_output=True, text=True)
        if p.returncode in (1, 2) or not os.path.exists(b):
            return path, "rev-error", p.stderr[-300:]
        back = open(b).read()
    A, ea = norm(orig)
    if A is None:
        return path, "orig-invalid", ea[-300:]
    B, eb = norm(back)
    if B is None:
        return path, "back-invalid", eb[-400:]
    if A == B:
        return path, "same", ""
    import difflib
    d = "\n".join(list(difflib.unified_diff(A.splitlines(), B.splitlines(), lineterm="", n=0))[:12])
    return path, "differ", d


if __name__ == "__main__":
    import argparse
    ap = argparse.ArgumentParser(description="Round-trip check of .ll files.")
    ap.add_argument("files", nargs="+", metavar="FILE.ll")
    ap.add_argument("--llvm-as", metavar="PATH",
                    help="llvm-as to use (environment variable IRML_LLVM_AS; default llvm-as)")
    ap.add_argument("--llvm-dis", metavar="PATH",
                    help="llvm-dis to use (environment variable IRML_LLVM_DIS; default llvm-dis)")
    args = ap.parse_args()
    LLVM_AS = args.llvm_as or LLVM_AS
    LLVM_DIS = args.llvm_dis or LLVM_DIS
    files = args.files
    with ThreadPoolExecutor(os.cpu_count() or 1) as ex:
        res = list(ex.map(check, files))
    from collections import Counter
    print(Counter(r[1] for r in res))
    json.dump(res, open(os.path.join(HERE, "rt_results.json"), "w"))
    for r in res:
        if r[1] != "same":
            print("==", r[0], r[1]); print(r[2][:800])
