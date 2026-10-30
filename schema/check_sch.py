#!/usr/bin/env python3
"""Check LLVM-IRML XML files against LLVM-IRML.sch (ISO Schematron).

usage: check_sch.py LLVM-IRML.sch file.xml ...
The "structure" phase is checked on each document with its <comment>
elements removed, the "comments" phase on the document as it is (18.1 節).
Prints failed assertions (errors) and reports (warnings) per file; exit
status 1 if any assertion failed.
"""
import sys
from collections import Counter
from lxml import etree, isoschematron
from irml_strip import strip_comments

SVRL = "{http://purl.oclc.org/dsdl/svrl}"
sch_doc = etree.parse(sys.argv[1])
phases = {p: isoschematron.Schematron(sch_doc, phase=p, store_report=True)
          for p in ("structure", "comments")}
files = sys.argv[2:]
failed_files = 0
counts = Counter()
examples = {}
for f in files:
    raw = etree.parse(f)
    errors, warnings = [], []
    for phase, doc in (("structure", strip_comments(raw)), ("comments", raw)):
        sch = phases[phase]
        sch.validate(doc)
        report = sch.validation_report
        errors += report.findall(f".//{SVRL}failed-assert")
        warnings += report.findall(f".//{SVRL}successful-report")
    if errors:
        failed_files += 1
    for kind, items in (("error", errors), ("warning", warnings)):
        for e in items:
            text = " ".join(e.findtext(f"{SVRL}text").split())
            key = (kind, text[:140])
            counts[key] += 1
            examples.setdefault(key, f"{f} {e.get('location')}")
print(f"{len(files) - failed_files}/{len(files)} files without errors")
for (kind, text), n in counts.most_common(40):
    print(f"{n:6d} {kind}: {text}\n         e.g. {examples[(kind, text)][:200]}")
sys.exit(1 if failed_files else 0)
