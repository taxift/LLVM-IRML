#!/usr/bin/env python3
"""Run the converters over the .ll files of LLVM's own tests (llvm/test).

usage: run_suite.py OUT_DIR --test-dir DIR [--list FILE] [--jobs N]
                    [--llvm-as PATH] [--llvm-dis PATH]
                    [--as-ok FILE KEY]

For each .ll file (every *.ll under --test-dir, or the paths in --list):

1. llvm-as: is the file valid LLVM 18.1 IR?  With --as-ok FILE KEY the
   answer recorded in FILE (tests/expected/llvm_test.json.gz, entry KEY:
   "norm" or "orig") is used instead of running llvm-as, for the files
   it lists; llvm-as 18.1.3 is fixed, so the answer does not change.
2. llvmir2xml.py: the exit code (0, 1, 2, 3; section 14.5 of the spec).
3. For valid IR that converted (exit code 0): xml2llvmir.py, then both
   the original and the restored .ll go through llvm-as | llvm-dis and are
   compared ("same", "differ", "back-invalid", "rev-error").  Both are
   normalized here, from standard input, even when a normalized form of
   the original exists already: llvm-as | llvm-dis is not idempotent in
   the `; preds = ...` comments (use-list order), and llvm-as given a
   file name, as mknorm.py gives it, numbers the summary entries of local
   symbols differently from llvm-as reading standard input (their GUIDs
   hold the module path).

The converters run in this process (irml_inproc.py), not as commands, so
each file costs the conversion itself rather than two Python start-ups;
the llvm tools are run as commands.  The file is given to the converter as
a whole; `; RUN:` lines are only comments to it.  One JSON object per file
is appended to OUT_DIR/results.jsonl and the XML is kept in OUT_DIR/xml/
(for check_schema.py).  A run that stops can be started again with the
same arguments: files already in results.jsonl are skipped.
"""
import argparse, difflib, gzip, json, os, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))          # tests/
import irml_inproc                                  # noqa: E402

ARGS = None            # set in the worker processes (initializer)
AS_OK = None           # rel path -> bool, from --as-ok


def _init(args, as_ok):
    global ARGS, AS_OK
    ARGS, AS_OK = args, as_ok
    irml_inproc.load()


def _norm(data: bytes):
    a = subprocess.run([ARGS.llvm_as, "-", "-o", "-"], input=data,
                       capture_output=True, timeout=300)
    if a.returncode:
        return None, a.stderr.decode(errors="replace")
    d = subprocess.run([ARGS.llvm_dis, "-", "-o", "-"], input=a.stdout,
                       capture_output=True, timeout=300)
    return d.stdout.decode(errors="replace"), ""


def one(f: str) -> dict:
    test_dir = ARGS.test_dir
    rel = os.path.relpath(f, test_dir)
    r = {"file": rel}
    if AS_OK is not None and rel in AS_OK:
        r["as_ok"] = AS_OK[rel]
    else:
        a = subprocess.run([ARGS.llvm_as, f, "-o", os.devnull], capture_output=True,
                           text=True, errors="replace", timeout=300)
        r["as_ok"] = a.returncode == 0
    x = os.path.join(ARGS.out_dir, "xml", rel.replace(os.sep, "__").removesuffix(".ll") + ".xml")
    try:
        rc, err = irml_inproc.fwd([f, "-o", x])
        r["fwd_rc"] = rc
        r["traceback"] = False
        r["fwd_err"] = err[-2000:]
    except Exception as exc:           # noqa: BLE001 -- the converter crashed
        r["fwd_rc"] = 2
        r["traceback"] = True
        r["fwd_err"] = f"{type(exc).__name__}: {exc}"[-2000:]
    if r["fwd_rc"] != 0 and os.path.exists(x):
        os.unlink(x)
    if r["as_ok"] and r["fwd_rc"] == 0:
        with tempfile.TemporaryDirectory() as td:
            b = os.path.join(td, "b.ll")
            try:
                qrc, qerr = irml_inproc.rev([x, "-o", b])
            except Exception as exc:       # noqa: BLE001
                qrc, qerr = 2, f"{type(exc).__name__}: {exc}"
            if qrc in (1, 2) or not os.path.exists(b):
                r["rt"] = "rev-error"; r["rt_err"] = qerr[-1000:]
            else:
                A, _ = _norm(open(f, "rb").read())
                B, eb = _norm(open(b, "rb").read())
                if B is None:
                    r["rt"] = "back-invalid"; r["rt_err"] = eb[-1000:]
                elif A == B:
                    r["rt"] = "same"
                else:
                    r["rt"] = "differ"
                    r["rt_err"] = "\n".join(list(difflib.unified_diff(
                        A.splitlines(), B.splitlines(), lineterm="", n=0))[:20])
    return r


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
    ap.add_argument("--as-ok", nargs=2, metavar=("FILE", "KEY"),
                    help="use the llvm-as results recorded in FILE (json or json.gz) "
                         "under KEY instead of running llvm-as")
    args = ap.parse_args()
    args.test_dir = os.path.abspath(args.test_dir)
    args.out_dir = os.path.abspath(args.out_dir)

    if args.list:
        files = [os.path.abspath(l.strip()) for l in open(args.list) if l.strip()]
    else:
        files = sorted(os.path.join(d, f) for d, _, fs in os.walk(args.test_dir)
                       for f in fs if f.endswith(".ll"))
    as_ok = None
    if args.as_ok:
        path, key = args.as_ok
        opener = gzip.open if path.endswith(".gz") else open
        with opener(path, "rt", encoding="utf-8") as fh:
            as_ok = {f: v[0] for f, v in json.load(fh)[key].items()}
    os.makedirs(os.path.join(args.out_dir, "xml"), exist_ok=True)
    out_path = os.path.join(args.out_dir, "results.jsonl")
    done = set()
    if os.path.exists(out_path):
        done = {json.loads(l)["file"] for l in open(out_path)}
    todo = [f for f in files if os.path.relpath(f, args.test_dir) not in done]
    with open(out_path, "a") as out, \
            irml_inproc.Pool(args.jobs, initializer=_init, initargs=(args, as_ok)) as pool:
        for r in pool.imap(one, todo, chunksize=8):
            out.write(json.dumps(r) + "\n"); out.flush()
    print(f"{len(todo)} file(s) run, {len(done)} already done; results in {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
