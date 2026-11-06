"""Validate LLVM-IRML XML files against LLVM-IRML.xsd.

usage: validate.py LLVM-IRML.xsd file.xml ...
Exit status 1 if a file is not valid.
"""
import sys, glob
from lxml import etree
from collections import Counter
from irml_strip import strip_comments
# The <comment> elements (section 3.1) are removed before validation (chapter 22).
schema = etree.XMLSchema(etree.parse(sys.argv[1]))
files = sys.argv[2:]
bad = 0; errs = Counter(); ex = {}
for f in files:
    doc = strip_comments(etree.parse(f))
    if not schema.validate(doc):
        bad += 1
        for e in schema.error_log:
            k = e.message[:160]
            errs[k] += 1; ex.setdefault(k, f"{f}:{e.line}")
print(f"{len(files)-bad}/{len(files)} valid")
for k, n in errs.most_common(25):
    print(n, k, "|", ex[k])
sys.exit(1 if bad else 0)
