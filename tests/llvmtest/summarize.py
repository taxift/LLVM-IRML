#!/usr/bin/env python3
"""Summarize a run_suite.py run.

usage: summarize.py RESULTS_DIR

Prints the number of files and of valid IR, the converter's exit codes for
valid and for invalid IR, the round-trip results, the exit code against
the round-trip result for valid IR, and the number of tracebacks and
timeouts.
"""
import json, os, sys
from collections import Counter

rs = [json.loads(l) for l in open(os.path.join(sys.argv[1], "results.jsonl"))]
valid = [r for r in rs if r["as_ok"]]
print("files", len(rs), "llvm-as ok", len(valid))
print("valid: fwd", Counter(r["fwd_rc"] for r in valid))
print("valid: roundtrip", Counter(r.get("rt") for r in valid))
print("valid: (fwd, roundtrip)", Counter((r["fwd_rc"], r.get("rt")) for r in valid))
print("invalid: fwd", Counter(r["fwd_rc"] for r in rs if not r["as_ok"]))
print("traceback", sum(r["traceback"] for r in rs),
      "timeout", sum(r["fwd_rc"] == "timeout" for r in rs))
