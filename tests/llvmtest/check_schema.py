#!/usr/bin/env python3
"""Check the XML of a run_suite.py run with the XML Schema and the
Schematron schema (chapter 18 of the spec).

usage: check_schema.py RESULTS_DIR [--jobs N]

Writes RESULTS_DIR/xsd_bad.json and RESULTS_DIR/sch_bad.json (one entry
per failing file, with whether the input was valid IR) and prints the
number of files checked and failing.  For valid IR both should be 0.
"""
import argparse, json, os, sys
from multiprocessing import Pool

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("IRML_HOME") or os.path.dirname(os.path.dirname(HERE))
SCHEMA = os.path.join(ROOT, "schema")
sys.path.insert(0, SCHEMA)
from irml_strip import strip_comments          # noqa: E402
from lxml import etree, isoschematron          # noqa: E402

SVRL = "{http://purl.oclc.org/dsdl/svrl}"
_phases = _xsd = None


def _init():
    global _phases, _xsd
    sch = etree.parse(os.path.join(SCHEMA, "LLVM-IRML.sch"))
    _phases = {p: isoschematron.Schematron(sch, phase=p, store_report=True)
               for p in ("structure", "comments")}
    _xsd = etree.XMLSchema(etree.parse(os.path.join(SCHEMA, "LLVM-IRML.xsd")))


def _one(path):
    try:
        raw = etree.parse(path)
    except Exception as exc:                    # noqa: BLE001
        return path, ["parse: " + str(exc)[:200]], []
    stripped = strip_comments(raw)
    xsd = [] if _xsd.validate(stripped) else \
        [_xsd.error_log.filter_from_errors()[0].message[:200]]
    errs = []
    for phase, doc in (("structure", stripped), ("comments", raw)):
        s = _phases[phase]
        s.validate(doc)
        errs += [" ".join(e.findtext(f"{SVRL}text").split())
                 for e in s.validation_report.findall(f".//{SVRL}failed-assert")]
    return path, errs, xsd


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("results_dir")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    args = ap.parse_args()
    res = {}
    for l in open(os.path.join(args.results_dir, "results.jsonl")):
        r = json.loads(l)
        res[r["file"].replace(os.sep, "__").removesuffix(".ll") + ".xml"] = r
    xml_dir = os.path.join(args.results_dir, "xml")
    paths = sorted(os.path.join(xml_dir, f) for f in os.listdir(xml_dir)
                   if f in res)
    sch, xsd = [], []
    with Pool(args.jobs, initializer=_init) as pool:
        for path, errs, xe in pool.imap_unordered(_one, paths, chunksize=20):
            r = res[os.path.basename(path)]
            base = {"file": r["file"], "as_ok": r["as_ok"], "fwd_rc": r["fwd_rc"],
                    "rt": r.get("rt")}
            if errs:
                sch.append(dict(base, errs=errs))
            if xe:
                xsd.append(dict(base, err=xe[0]))
    json.dump(sch, open(os.path.join(args.results_dir, "sch_bad.json"), "w"))
    json.dump(xsd, open(os.path.join(args.results_dir, "xsd_bad.json"), "w"))
    print(f"{len(paths)} file(s) checked; Schematron errors in {len(sch)} "
          f"({sum(r['as_ok'] for r in sch)} valid IR), XML Schema errors in "
          f"{len(xsd)} ({sum(r['as_ok'] for r in xsd)} valid IR)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
