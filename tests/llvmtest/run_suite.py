#!/usr/bin/env python3
"""Run the converters over the .ll files of LLVM's own tests (llvm/test).

usage: run_suite.py OUT_DIR --test-dir DIR [--list FILE] [--jobs N]
                    [--llvm-as PATH] [--llvm-dis PATH]

For each .ll file (every *.ll under --test-dir, or the paths in --list):

1. llvm-as: is the file valid LLVM 18.1 IR?
2. llvmir2xml.py --strict: the exit code (0, 1, 2, 3; 14.5 節 of the spec).
3. For valid IR that converted (exit code 0 or 1): xml2llvmir.py, then both
   the original and the restored .ll go through llvm-as | llvm-dis and are
   compared ("same", "differ", "back-invalid", "rev-error").

The file is given to the converter as a whole; `; RUN:` lines are only
comments to it.  One JSON object per file is appended to
OUT_DIR/results.jsonl and the XML is kept in OUT_DIR/xml/ (for
check_schema.py).  A run that stops can be started again with the same
arguments: files already in results.jsonl are skipped.
"""
import argparse, difflib, json, os, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
# The converters are looked up two folders above this one (the folder of
# tests/), or in $IRML_HOME if it is set.
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(os.path.dirname(HERE))
FWD = os.path.join(ROOT, "llvmir2xml.py")
REV = os.path.join(ROOT, "xml2llvmir.py")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("out_dir", help="folder for results.jsonl and xml/")
    ap.add_argument("--test-dir", required=True,
                    help="llvm/test of LLVM 18.1.3 (or a folder made by mknorm.py)")
    ap.add_argument("--list", help="file with one .ll path per line "
                    "(default: every *.ll under --test-dir)")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    ap.add_argument("--llvm-as", default=os.environ.get("IRML_LLVM_AS") or "llvm-as")
    ap.add_argument("--llvm-dis", default=os.environ.get("IRML_LLVM_DIS") or "llvm-dis")
    args = ap.parse_args()
    test_dir = os.path.abspath(args.test_dir)

    if args.list:
        files = [os.path.abspath(l.strip()) for l in open(args.list) if l.strip()]
    else:
        files = sorted(os.path.join(d, f) for d, _, fs in os.walk(test_dir)
                       for f in fs if f.endswith(".ll"))
    os.makedirs(os.path.join(args.out_dir, "xml"), exist_ok=True)
    out_path = os.path.join(args.out_dir, "results.jsonl")
    done = set()
    if os.path.exists(out_path):
        done = {json.loads(l)["file"] for l in open(out_path)}

    def rel(f: str) -> str:
        return os.path.relpath(f, test_dir)

    def norm(data: bytes):
        a = subprocess.run([args.llvm_as, "-", "-o", "-"], input=data,
                           capture_output=True, timeout=300)
        if a.returncode:
            return None, a.stderr.decode(errors="replace")
        d = subprocess.run([args.llvm_dis, "-", "-o", "-"], input=a.stdout,
                           capture_output=True, timeout=300)
        return d.stdout.decode(errors="replace"), ""

    def one(f: str) -> dict:
        r = {"file": rel(f)}
        a = subprocess.run([args.llvm_as, f, "-o", os.devnull], capture_output=True,
                           text=True, errors="replace", timeout=300)
        r["as_ok"] = a.returncode == 0
        x = os.path.join(args.out_dir, "xml", r["file"].replace(os.sep, "__").removesuffix(".ll") + ".xml")
        try:
            p = subprocess.run([sys.executable, FWD, "--strict", f, "-o", x],
                               capture_output=True, text=True, errors="replace",
                               timeout=600)
            r["fwd_rc"] = p.returncode
            r["traceback"] = "Traceback" in p.stderr
            r["fwd_err"] = p.stderr[-2000:]
        except subprocess.TimeoutExpired:
            r["fwd_rc"] = "timeout"; r["traceback"] = False; r["fwd_err"] = ""
        if r["fwd_rc"] not in (0, 1) and os.path.exists(x):
            os.unlink(x)
        if r["as_ok"] and r["fwd_rc"] in (0, 1):
            with tempfile.TemporaryDirectory() as td:
                b = os.path.join(td, "b.ll")
                q = subprocess.run([sys.executable, REV, x, "-o", b],
                                   capture_output=True, text=True,
                                   errors="replace", timeout=600)
                if q.returncode in (2, 3) or not os.path.exists(b):
                    r["rt"] = "rev-error"; r["rt_err"] = q.stderr[-1000:]
                else:
                    A, _ = norm(open(f, "rb").read())
                    B, eb = norm(open(b, "rb").read())
                    if B is None:
                        r["rt"] = "back-invalid"; r["rt_err"] = eb[-1000:]
                    elif A == B:
                        r["rt"] = "same"
                    else:
                        r["rt"] = "differ"
                        r["rt_err"] = "\n".join(list(difflib.unified_diff(
                            A.splitlines(), B.splitlines(), lineterm="", n=0))[:20])
        return r

    todo = [f for f in files if rel(f) not in done]
    with open(out_path, "a") as out, ThreadPoolExecutor(args.jobs) as ex:
        for r in ex.map(one, todo):
            out.write(json.dumps(r) + "\n"); out.flush()
    print(f"{len(todo)} file(s) run, {len(done)} already done; results in {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
