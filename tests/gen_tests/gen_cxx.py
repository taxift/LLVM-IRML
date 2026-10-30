#!/usr/bin/env python3
"""Generate tests/ll/cxx/ from the C++ sources in tests/gen_tests/.

usage: gen_cxx.py [--clang PATH] [--jobs N]

Every NAME.cpp in src_c++/, src_variants/ and src_features/ is compiled
in its own folder with one
fixed command (CMD below, with $1 = NAME), which writes NAME.ll there; the
.ll is then moved to tests/ll/cxx/. The sources in STD20 use C++20 features
and get `-std=c++20` appended. The command for each .ll is kept in
tests/ll/cxx/NAME.ll.cmd (run it in the folder of the source), and the
vectorizer remarks it prints on standard error in NAME.ll.remarks.

The command needs Clang 18.1.3 and the libc++ 18.1.3 headers (-stdlib=libc++).
A failure to compile stops the script with exit code 1.
"""
import argparse
import glob
import os
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
SRC_DIRS = [os.path.join(HERE, d) for d in ("src_c++", "src_variants", "src_features")]
OUT = os.path.join(os.path.dirname(HERE), "ll", "cxx")

# The command for this set; "$1" is replaced by the source name.
CMD = ("{clang} -march=skylake-avx512 -O3 -mprefer-vector-width=256 -fno-math-errno "
       "-fvectorize -mllvm -force-vector-interleave=1 -S -emit-llvm "
       "-Rpass-analysis=loop-vectorize -Rpass=loop-vectorize -stdlib=libc++ "
       # As gen.py: the folder written into the debug info (the DIFile of the
       # remarks' locations) is `.`, not the folder of the checkout.
       "-fdebug-compilation-dir=. $1.cpp")

# Sources that need C++20 (coroutines, concepts, <=>, consteval, ranges, span).
STD20 = {"cpp_coro", "cpp_feat", "l07_coroutines", "l11_constexpr_consteval",
         "l15_concepts_requires", "l16_three_way_comparison", "s07_ranges_views",
         "s08_span_ops", "t12_concepts"}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--clang", default=os.environ.get("IRML_CLANG") or "clang-18")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    args = ap.parse_args()
    os.makedirs(OUT, exist_ok=True)
    sources = sorted(f for d in SRC_DIRS for f in glob.glob(os.path.join(d, "*.cpp")))
    names = [os.path.basename(f).removesuffix(".cpp") for f in sources]
    if len(set(names)) != len(names):
        print("error: two sources have the same name", file=sys.stderr)
        return 1

    def one(path: str):
        folder, name = os.path.dirname(path), os.path.basename(path).removesuffix(".cpp")
        cmd = CMD.format(clang=args.clang).replace("$1", name)
        if name in STD20:
            cmd += " -std=c++20"
        p = subprocess.run(cmd, shell=True, cwd=folder, capture_output=True, text=True)
        if p.returncode:
            return name, p.returncode, p.stderr
        shutil.move(os.path.join(folder, name + ".ll"), os.path.join(OUT, name + ".ll"))
        with open(os.path.join(OUT, name + ".ll.cmd"), "w") as fh:
            fh.write(f"cd tests/gen_tests/{os.path.basename(folder)} && {cmd}\n")
        with open(os.path.join(OUT, name + ".ll.remarks"), "w") as fh:
            fh.write(p.stderr)
        return name, 0, ""

    with ThreadPoolExecutor(args.jobs) as ex:
        results = list(ex.map(one, sources))
    failed = [r for r in results if r[1]]
    for name, rc, err in failed:
        print(f"FAIL {name} (exit code {rc})\n{err[-2000:]}", file=sys.stderr)
    print(f"{len(results) - len(failed)}/{len(results)} compiled")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
