"""Convert every .ll in tests/ll/<set>/ to tests/xml/<set>/.

The exit code of the plain conversion is recorded; an input that exits
with 3 (<unparsed>, no XML written) is converted again with
--allow-unparse so that its XML is kept too.

Usage: runconv.py [set ...]   (sets: clang, direct, cxx; default: clang)
Results are written to tests/conv_results.json.
"""
import glob, os, subprocess, sys, json
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__))
# The converters (llvmir2xml.py, xml2llvmir.py) are looked up in the folder
# above this one, or in $IRML_HOME if it is set.
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(HERE)
os.chdir(HERE)
sets = sys.argv[1:] or ["clang"]
def run(f):
    sub = os.path.basename(os.path.dirname(f))
    out = os.path.join("xml", sub, os.path.basename(f).removesuffix(".ll") + ".xml")
    p = subprocess.run([sys.executable, os.path.join(ROOT, "llvmir2xml.py"), f, "-o", out], capture_output=True, text=True)
    if p.returncode == 3:
        # <unparsed>: the XML is written only with --allow-unparse.
        subprocess.run([sys.executable, os.path.join(ROOT, "llvmir2xml.py"), f, "--allow-unparse", "-o", out], capture_output=True, text=True)
    elif p.returncode != 0 and os.path.exists(out):
        os.unlink(out)   # an error: no XML (a file left from an earlier run)
    return f, p.returncode, p.stderr
files = []
for s in sets:
    os.makedirs(os.path.join("xml", s), exist_ok=True)
    files += sorted(glob.glob(os.path.join("ll", s, "*.ll")))
with ThreadPoolExecutor(os.cpu_count() or 1) as ex:
    res = list(ex.map(run, files))
json.dump(res, open("conv_results.json", "w"))
for s in sets:
    print(s, Counter(r[1] for r in res if r[0].startswith(os.path.join("ll", s) + os.sep)))
