#!/usr/bin/env python3
"""Make the normalized copy of llvm/test: every .ll that llvm-as accepts,
passed through llvm-as | llvm-dis, so that it is in the form the LLVM 18.1
IR printer writes.

usage: mknorm.py RESULTS_DIR --test-dir DIR --out NORM_DIR [--jobs N]
                 [--llvm-as PATH] [--llvm-dis PATH]

RESULTS_DIR is the folder of a run_suite.py run over DIR; the files it
recorded as valid IR (as_ok) are written to NORM_DIR with the same relative
paths.  Then run run_suite.py again with --test-dir NORM_DIR.
"""
import argparse, json, os, subprocess
from concurrent.futures import ThreadPoolExecutor


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("results_dir")
    ap.add_argument("--test-dir", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    ap.add_argument("--llvm-as", default=os.environ.get("IRML_LLVM_AS") or "llvm-as")
    ap.add_argument("--llvm-dis", default=os.environ.get("IRML_LLVM_DIS") or "llvm-dis")
    args = ap.parse_args()
    rs = [json.loads(l) for l in open(os.path.join(args.results_dir, "results.jsonl"))]
    files = [r["file"] for r in rs if r["as_ok"]]

    def one(rel: str) -> bool:
        dst = os.path.join(args.out, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        a = subprocess.run([args.llvm_as, os.path.join(args.test_dir, rel), "-o", "-"],
                           capture_output=True, timeout=300)
        if a.returncode:
            return False
        d = subprocess.run([args.llvm_dis, "-", "-o", dst], input=a.stdout,
                           capture_output=True, timeout=300)
        return d.returncode == 0

    with ThreadPoolExecutor(args.jobs) as ex:
        ok = sum(ex.map(one, files))
    print(f"{ok} of {len(files)} file(s) written to {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
