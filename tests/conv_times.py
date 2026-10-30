#!/usr/bin/env python3
"""Measure the time llvmir2xml.py takes on each .ll under tests/ll/, one file
at a time, and write tests/conv-times.csv (TESTS.md, chapter 6).

usage (from the top folder of the repository):
    python3 tests/conv_times.py [-o OUT.csv] [--jobs N]

Columns: ll_file (relative to tests/), source (the source file the .ll was
compiled from, as the .cmd file names it, with "$IRML_..." left as is; empty
for ll/direct/), source_lines (empty when the source is not found),
ll_lines, ll_bytes, seconds (wall time of one run of llvmir2xml.py
--allow-unparse, output to /dev/null; the Python start-up is included).

The source of a .ll is the argument of its .cmd file whose extension is one
of SOURCE_EXTS; a relative path is taken from the folder of the `cd` at the
start of the command.  Environment variables ($IRML_GO_ROOT and the like,
gen.py) are resolved to count the lines of the source when they are set, or
when gen.py's default location exists.
"""
import argparse
import csv
import os
import shlex
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

TESTS = os.path.dirname(os.path.abspath(__file__))
TOP = os.environ.get("IRML_HOME") or os.path.dirname(TESTS)
CONVERTER = os.path.join(TOP, "llvmir2xml.py")
SOURCE_EXTS = (".c", ".cpp", ".cc", ".cxx", ".m", ".mm", ".cl", ".cu")
# The location names of gen.py and their defaults (name, environment
# variable, default); kept in step with gen.py's LOCATIONS.
sys.path.insert(0, os.path.join(TESTS, "gen_tests"))
try:
    from gen import LOCATIONS  # (name, option, env, default)
except Exception:  # gen.py needs no clang to import, but be safe
    LOCATIONS = []


def source_of(cmd_path: str) -> tuple[str, str]:
    """(source as written, source resolved to a path or '') of a .cmd file."""
    text = open(cmd_path, encoding="utf-8").read().strip()
    # "(cd X && clang ...) > out.ll" or "cd X && clang ..." or "clang ...".
    text = text.removeprefix("(").partition(") >")[0]
    folder = ""  # relative to the top folder, or "$IRML_..."
    if text.startswith("cd "):
        cd, _, text = text.partition("&&")
        folder = shlex.split(cd.removeprefix("cd "))[0]
    srcs = [w for w in shlex.split(text) if w.endswith(SOURCE_EXTS)]
    if not srcs:
        return "", ""
    shown = folder + "/" + srcs[0] if folder else srcs[0]
    resolved = shown
    for _name, _opt, env, default in LOCATIONS:
        var = "$" + env
        if resolved.startswith(var):
            resolved = (os.environ.get(env) or default) + resolved.removeprefix(var)
    if not resolved.startswith("/"):
        resolved = os.path.join(TOP, resolved)
    return shown, resolved


def count_lines(path: str) -> int:
    with open(path, "rb") as f:
        return sum(1 for _ in f)


def one(ll: str) -> list:
    rel = os.path.relpath(ll, TESTS)
    shown, resolved = ("", "")
    if os.path.exists(ll + ".cmd"):
        shown, resolved = source_of(ll + ".cmd")
    src_lines = count_lines(resolved) if resolved and os.path.exists(resolved) else ""
    t = time.monotonic()
    subprocess.run([sys.executable, CONVERTER, "--allow-unparse", ll, "-o", os.devnull],
                   capture_output=True)
    seconds = round(time.monotonic() - t, 3)
    return [rel, shown, src_lines, count_lines(ll), os.path.getsize(ll), seconds]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("-o", "--out", default=os.path.join(TESTS, "conv-times.csv"))
    ap.add_argument("--jobs", type=int, default=1,
                    help="parallel conversions (default 1: timing is more even)")
    args = ap.parse_args()
    files = []
    for sub in ("clang", "cxx", "direct"):
        folder = os.path.join(TESTS, "ll", sub)
        files += sorted(os.path.join(folder, f) for f in os.listdir(folder) if f.endswith(".ll"))
    with ThreadPoolExecutor(args.jobs) as ex:
        rows = list(ex.map(one, files))
    with open(args.out, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["ll_file", "source", "source_lines", "ll_lines", "ll_bytes", "seconds"])
        w.writerows(rows)
    secs = sorted(r[5] for r in rows)
    print(f"{len(rows)} files, total {sum(secs):.1f} s, median {secs[len(secs) // 2]:.3f} s, "
          f"max {secs[-1]:.3f} s -> {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
