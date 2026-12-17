"""Run the converters in this process instead of starting `python3
llvmir2xml.py` / `python3 xml2llvmir.py` for every file (TESTS.md section 7.3).

The two converters are loaded once per process (from the folder above
tests/, or from $IRML_HOME), and `fwd(argv)` / `rev(argv)` call their
`main` with the command-line arguments, returning (exit code, stderr text)
exactly as the command would.  A `multiprocessing.Pool` (re-exported here
as `Pool`) whose workers call `load` in their initializer gives the
parallelism the command lines had.

Only one call runs at a time in a process: the converters keep state in
module variables between the calls of one conversion, and stderr is
redirected while `main` runs.
"""
import contextlib
import importlib.util
import io
import os
import sys
from multiprocessing import Pool   # noqa: F401 -- re-exported

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(HERE)

_fwd = _rev = None


def _load(name: str, filename: str):
    path = os.path.join(ROOT, filename)
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def load() -> None:
    """Load both converters (done on the first call of fwd / rev too)."""
    global _fwd, _rev
    if _fwd is None:
        _fwd = _load("irml_llvmir2xml", "llvmir2xml.py")
        _rev = _load("irml_xml2llvmir", "xml2llvmir.py")


def _call(main, argv: list[str]) -> tuple[int, str]:
    err = io.StringIO()
    with contextlib.redirect_stderr(err):
        try:
            rc = main(list(argv))
        except SystemExit as exc:          # argparse errors
            rc = exc.code if isinstance(exc.code, int) else 2
    return rc, err.getvalue()


def fwd(argv: list[str]) -> tuple[int, str]:
    """`python3 llvmir2xml.py ARGV...` in this process: (exit code, stderr)."""
    load()
    return _call(_fwd.main, argv)


def rev(argv: list[str]) -> tuple[int, str]:
    """`python3 xml2llvmir.py ARGV...` in this process: (exit code, stderr)."""
    load()
    return _call(_rev.main, argv)
