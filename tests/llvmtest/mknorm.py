#!/usr/bin/env python3
"""Make the normalized copy of llvm/test: every .ll that llvm-as accepts,
passed through llvm-as | llvm-dis, so that it is in the form the LLVM 18.1
IR printer writes.

usage: mknorm.py --test-dir DIR --out NORM_DIR [--list FILE] [--jobs N]
                 [--llvm-as PATH] [--llvm-dis PATH]

Every *.ll under DIR (or the paths in --list, relative to DIR) is given to
llvm-as; the files it accepts are written to NORM_DIR with the same
relative paths.  Then run run_suite.py with --test-dir NORM_DIR.
"""
import argparse, os, subprocess
from concurrent.futures import ThreadPoolExecutor


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--test-dir", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--list", help="only these files (paths relative to DIR)")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    ap.add_argument("--llvm-as", default=os.environ.get("IRML_LLVM_AS") or "llvm-as")
    ap.add_argument("--llvm-dis", default=os.environ.get("IRML_LLVM_DIS") or "llvm-dis")
    args = ap.parse_args()
    if args.list:
        files = [l.strip() for l in open(args.list) if l.strip()]
    else:
        files = sorted(os.path.relpath(os.path.join(d, f), args.test_dir)
                       for d, _, fs in os.walk(args.test_dir)
                       for f in fs if f.endswith(".ll"))

    def one(rel: str) -> "bool | None":
        """True written, False llvm-dis failed, None llvm-as rejected."""
        a = subprocess.run([args.llvm_as, os.path.join(args.test_dir, rel), "-o", "-"],
                           capture_output=True, timeout=300)
        if a.returncode:
            return None
        dst = os.path.join(args.out, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        d = subprocess.run([args.llvm_dis, "-", "-o", dst], input=a.stdout,
                           capture_output=True, timeout=300)
        return d.returncode == 0

    with ThreadPoolExecutor(args.jobs) as ex:
        res = list(ex.map(one, files))
    ok, valid = sum(r is True for r in res), sum(r is not None for r in res)
    print(f"{ok} of {valid} valid file(s) written to {args.out} "
          f"({len(files)} file(s) given, {len(files) - valid} rejected by llvm-as)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
