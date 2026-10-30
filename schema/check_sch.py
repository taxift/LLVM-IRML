#!/usr/bin/env python3
"""Check LLVM-IRML XML files against LLVM-IRML.sch (ISO Schematron).

usage: check_sch.py LLVM-IRML.sch file.xml ...
The "structure" phase is checked on each document with its <comment>
elements removed, the "comments" phase on the document as it is (section 18.1).
Prints failed assertions (errors) and reports (warnings) per file; exit
status 1 if any assertion failed.  The files are checked in parallel, one
worker process per logical core (the Schematron is compiled once per
worker).
"""
import os
import sys
from collections import Counter
from multiprocessing import Pool

from lxml import etree, isoschematron
from irml_strip import strip_comments

SVRL = "{http://purl.oclc.org/dsdl/svrl}"
_phases = None


def _init(sch_path: str) -> None:
    global _phases
    sch_doc = etree.parse(sch_path)
    _phases = {p: isoschematron.Schematron(sch_doc, phase=p, store_report=True)
               for p in ("structure", "comments")}


def one(f: str):
    """(file, [(kind, text, location), ...]) for the errors and warnings."""
    raw = etree.parse(f)
    found = []
    for phase, doc in (("structure", strip_comments(raw)), ("comments", raw)):
        sch = _phases[phase]
        sch.validate(doc)
        report = sch.validation_report
        for kind, tag in (("error", "failed-assert"), ("warning", "successful-report")):
            for e in report.findall(f".//{SVRL}{tag}"):
                found.append((kind, " ".join(e.findtext(f"{SVRL}text").split()),
                              e.get("location")))
    return f, found


def main() -> int:
    sch_path, files = sys.argv[1], sys.argv[2:]
    failed_files = 0
    counts = Counter()
    examples = {}
    with Pool(os.cpu_count() or 1, initializer=_init, initargs=(sch_path,)) as pool:
        for f, found in pool.imap(one, files, chunksize=4):
            if any(kind == "error" for kind, _, _ in found):
                failed_files += 1
            for kind, text, location in found:
                key = (kind, text[:140])
                counts[key] += 1
                examples.setdefault(key, f"{f} {location}")
    print(f"{len(files) - failed_files}/{len(files)} files without errors")
    for (kind, text), n in counts.most_common(40):
        print(f"{n:6d} {kind}: {text}\n         e.g. {examples[(kind, text)][:200]}")
    return 1 if failed_files else 0


if __name__ == "__main__":
    sys.exit(main())
