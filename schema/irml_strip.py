"""Remove the <comment> elements (IR comments, section 3.1) from an LLVM-IRML
document, keeping any text around them, for checks that look only at the
structure (the XML Schema and the structural Schematron patterns, chapter 18)."""
from lxml import etree


def strip_comments(doc):
    """Return a copy of `doc` (an ElementTree) without <comment> elements."""
    doc = etree.ElementTree(etree.fromstring(etree.tostring(doc)))
    for node in list(doc.getroot().iter("comment")):
        parent = node.getparent()
        if node.tail:
            prev = node.getprevious()
            if prev is not None:
                prev.tail = (prev.tail or "") + node.tail
            else:
                parent.text = (parent.text or "") + node.tail
        parent.remove(node)
    return doc
