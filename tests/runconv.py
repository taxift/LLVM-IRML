"""Convert every .ll in tests/ll/<set>/ to tests/xml/<set>/.

The exit code of the plain conversion is recorded; an input that exits
with 3 (<unparsed>, no XML written) is converted again with
--allow-unparse so that its XML is kept too.

Usage: runconv.py [set ...]   (sets: clang, direct, cxx; default: clang)
Results are written to tests/conv_results.json.
"""
import glob, os, sys, json
from collections import Counter
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
# The converter (llvmir2xml.py) is looked up in the folder above this one,
# or in $IRML_HOME if it is set, and runs in this process (irml_inproc).
import irml_inproc  # noqa: E402
os.chdir(HERE)
sets = sys.argv[1:] or ["clang"]
def run(f):
    sub = os.path.basename(os.path.dirname(f))
    out = os.path.join("xml", sub, os.path.basename(f).removesuffix(".ll") + ".xml")
    rc, err = irml_inproc.fwd([f, "-o", out])
    if rc == 3:
        # <unparsed>: the XML is written only with --allow-unparse.
        irml_inproc.fwd([f, "--allow-unparse", "-o", out])
    elif rc != 0 and os.path.exists(out):
        os.unlink(out)   # an error: no XML (a file left from an earlier run)
    return f, rc, err
files = []
for s in sets:
    os.makedirs(os.path.join("xml", s), exist_ok=True)
    files += sorted(glob.glob(os.path.join("ll", s, "*.ll")))
if __name__ == "__main__":
    with irml_inproc.Pool(os.cpu_count() or 1, initializer=irml_inproc.load) as pool:
        res = list(pool.imap(run, files, chunksize=4))
    json.dump(res, open("conv_results.json", "w"))
    for s in sets:
        print(s, Counter(r[1] for r in res if r[0].startswith(os.path.join("ll", s) + os.sep)))
