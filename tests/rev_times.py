#!/usr/bin/env python3
"""Measure the time xml2llvmir.py takes on each XML under tests/xml/, one
file at a time, and write tests/rev-times.csv (TESTS.md, chapter 7).

usage (from the top folder of the repository):
    python3 tests/rev_times.py [-o OUT.csv] [--jobs N]

Columns: xml_file (relative to tests/), xml_lines, xml_bytes, ll_lines (the
lines of the .ll written), seconds (wall time of one run of xml2llvmir.py,
output to a temporary file; the Python start-up is included).
"""
import argparse
import csv
import os
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor

TESTS = os.path.dirname(os.path.abspath(__file__))
TOP = os.environ.get("IRML_HOME") or os.path.dirname(TESTS)
REVERSE = os.path.join(TOP, "xml2llvmir.py")


def count_lines(path: str) -> int:
    with open(path, "rb") as f:
        return sum(1 for _ in f)


def one(xml: str) -> list:
    rel = os.path.relpath(xml, TESTS)
    fd, out = tempfile.mkstemp(suffix=".ll")
    os.close(fd)
    try:
        t = time.monotonic()
        subprocess.run([sys.executable, REVERSE, xml, "-o", out], capture_output=True)
        seconds = round(time.monotonic() - t, 3)
        ll_lines = count_lines(out)
    finally:
        os.unlink(out)
    return [rel, count_lines(xml), os.path.getsize(xml), ll_lines, seconds]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("-o", "--out", default=os.path.join(TESTS, "rev-times.csv"))
    ap.add_argument("--jobs", type=int, default=1,
                    help="parallel conversions (default 1: timing is more even)")
    args = ap.parse_args()
    files = []
    for sub in ("clang", "cxx", "direct"):
        folder = os.path.join(TESTS, "xml", sub)
        files += sorted(os.path.join(folder, f) for f in os.listdir(folder) if f.endswith(".xml"))
    with ThreadPoolExecutor(args.jobs) as ex:
        rows = list(ex.map(one, files))
    with open(args.out, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["xml_file", "xml_lines", "xml_bytes", "ll_lines", "seconds"])
        w.writerows(rows)
    secs = sorted(r[4] for r in rows)
    print(f"{len(rows)} files, total {sum(secs):.1f} s, median {secs[len(secs) // 2]:.3f} s, "
          f"max {secs[-1]:.3f} s -> {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
