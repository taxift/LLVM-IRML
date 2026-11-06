#!/usr/bin/env python3
"""Negative tests for LLVM-IRML.sch: each mutation of a valid document must
make the named rule fail (and the original must pass).

usage: neg_tests.py FILE.xml
Exit status 1 if a mutation was not detected; a mutation that cannot be
made on FILE.xml (SKIP) is not a failure."""
import copy, sys
from lxml import etree, isoschematron

SVRL = "{http://purl.oclc.org/dsdl/svrl}"
from irml_strip import strip_comments
import os
_sch = etree.parse(os.path.join(os.path.dirname(os.path.abspath(__file__)), "LLVM-IRML.sch"))
phases = {p: isoschematron.Schematron(_sch, phase=p, store_report=True)
          for p in ("structure", "comments")}

IR = sys.argv[1]   # an XML converted from a .ll with branches, globals, ...

def messages(doc):
    """Failed assertions: the "structure" phase on the document without
    <comment> elements, the "comments" phase on the document as it is."""
    out = []
    for phase, d in (("structure", strip_comments(doc)), ("comments", doc)):
        sch = phases[phase]
        sch.validate(d)
        r = sch.validation_report
        out += [" ".join(e.findtext(f"{SVRL}text").split())
                for e in r.findall(f".//{SVRL}failed-assert")]
    return out

base = etree.parse(IR)
assert messages(base) == [], messages(base)

def first(doc, xp):
    return doc.xpath(xp)[0]

def m_no_metadata(d):
    i = first(d, "//body/*[metadata][1]"); i.remove(i.find("metadata"))
def m_fattrs_not_last(d):
    f = first(d, "//define[1]"); fa = f.find("Function_Attrs"); f.remove(fa); f.insert(1, fa)
def m_bad_dest(d):
    first(d, "//br/dest").text = "%nowhere"
def m_flag_on_fadd(d):
    i = first(d, "//body/*[1]"); fl = etree.SubElement(i, "flag"); etree.SubElement(fl, "nuw")
    i.getparent().replace(i, i); i.tag = "fadd"
def m_adjacent_sections(d):
    g = first(d, "//globals"); g.addnext(copy.deepcopy(g)); g.getnext().find("global/name").text = "@zz_copy"
def m_undefined_md(d):
    data = first(d, "//body/*[1]/metadata")
    x = etree.SubElement(data, "data"); etree.SubElement(x, "name").text = "!dbg"
    etree.SubElement(x, "value").text = "!99999"
def m_undefined_struct(d):
    v = first(d, "//alloca[1]")
    s = etree.SubElement(v, "structure"); etree.SubElement(s, "type").text = "%struct.nope"
def m_storage(d):
    first(d, "//metadata_def").set("storage", "temporary")
def m_constexpr_output(d):
    ce = first(d, "//value/getelementptr | //input/getelementptr | //ptr/getelementptr")
    o = etree.Element("output"); o.text = "%x"; ce.insert(0, o)
def m_attrs_on_load(d):
    i = first(d, "//load"); i.find("metadata").addprevious(etree.Element("attrs"))
def m_dup_global(d):
    g = first(d, "//global"); c = copy.deepcopy(g); g.addnext(c)
def m_alias_no_aliasee(d):
    g = first(d, "//global"); g.find("kind").text = "alias"
def m_empty_flag(d):
    i = first(d, "//body/add | //body/sub | //body/mul"); i.insert(1, etree.Element("flag"))
def m_unlabeled_block(d):
    b = first(d, "//define/block[2]/label"); b.remove(b.find("name"))
def m_cmpxchg(d):
    c = first(d, "//cmpxchg"); c.remove(c.find("failure"))

def m_delimiter(d):
    n = first(d, "//define[1]/func_name"); n.text = n.text + ", @x"

def m_declare_block(d):
    first(d, "//declare").find("metadata").addnext(etree.Element("block"))
def m_define_noblock(d):
    f = first(d, "//define[1]")
    for b in f.findall("block"): f.remove(b)
def m_store_noptr(d):
    o = first(d, "//store/output"); o.remove(o.find("ptr"))
def m_br_both(d):
    b = first(d, "//br[iftrue]"); etree.SubElement(b, "dest").text = b.findtext("iftrue")
def m_bad_incoming(d):
    first(d, "//phi//incoming/label").text = "%nowhere"
def m_bad_summary(d):
    box = etree.SubElement(d.getroot(), "summary")
    etree.SubElement(box, "line").text = "attributes #9 = { nounwind }"
def m_comment_child(d):
    c = etree.SubElement(first(d, "//body"), "comment"); c.text = " x"
    etree.SubElement(c, "b")
def m_comment_attr(d):
    c = etree.SubElement(first(d, "//body"), "comment"); c.text = " x"; c.set("kind", "y")
def m_comment_line(d):
    c = etree.SubElement(first(d, "//body"), "comment"); c.text = " x"; c.set("line", "source_filename")
def m_comment_in_summary(d):
    box = etree.SubElement(d.getroot(), "summary")
    etree.SubElement(box, "line").text = "^0 = flags: 8"
    etree.SubElement(box, "comment").text = " x"
def m_summary_no_entry(d):
    box = etree.SubElement(d.getroot(), "summary")
    etree.SubElement(box, "line").text = "; only a comment"

def m_no_initializer(d):
    g = first(d, "/LLVM-IRML/globals/global[kind='global' or kind='constant']"
                 "[not(external) and not(extern_weak)][var/value]")
    v = g.find("var/value"); v.getparent().remove(v)
def m_undefined_shape(d):
    # An undefined instruction (10.15) may hold only <output>, <input>/<inputN>,
    # <align> and <metadata>: a load renamed to an unknown opcode keeps <var>.
    first(d, "//body/load").tag = "frob"
def m_two_definitions(d):
    # <metadata_def> holds exactly one definition element (14.2); the schema
    # admits any element there (a specialized node has any identifier).
    etree.SubElement(first(d, "//metadata_def"), "mdtuple")
def m_named_no_nodes(d):
    # The value of named metadata is always !{...} (14.1).
    n = first(d, "//named_metadata"); n.remove(n.find("nodes"))

cases = [
    (m_no_metadata, "9.4: every instruction has one <metadata>"),
    (m_fattrs_not_last, "6.1: <Function_Attrs> is the last child"),
    (m_bad_dest, "names no block of"),
    (m_flag_on_fadd, "9.2: nuw/nsw appear only on"),
    (m_adjacent_sections, "chapter 3: consecutive items of one kind form one section"),
    (m_undefined_md, "9.4: metadata !99999 is not defined"),
    (m_undefined_struct, "5.5: %struct.nope is not defined"),
    (m_storage, "14.2: the only storage keyword"),
    (m_constexpr_output, "9.5: a constant expression"),
    (m_attrs_on_load, "9.3: only call, invoke and callbr have <attrs>"),
    (m_dup_global, "22.1: global names are unique"),
    (m_alias_no_aliasee, "chapter 11: an alias has <aliasee>"),
    (m_no_initializer, "chapter 11: a global variable whose linkage is neither external nor extern_weak has an initializer"),
    (m_empty_flag, "9.2: <flag> is output only when an optimization flag is written"),
    (m_unlabeled_block, "chapter 8: only the entry block may have an empty <label/>"),
    (m_cmpxchg, "10.13: <cmpxchg> has both <success> and <failure>"),
    (m_declare_block, "chapter 12: <declare>"),
    (m_define_noblock, "has at least one <block>"),
    (m_store_noptr, "10.5: the <output> of <store>"),
    (m_br_both, "10.8: <br> has either <dest>"),
    (m_bad_incoming, "names no block of"),
    (m_bad_summary, "chapter 17: a <line> of <summary> is a module summary entry"),
    (m_summary_no_entry, "chapter 17: <summary> holds at least one module summary entry"),
    (m_comment_child, "3.1: <comment> holds only text"),
    (m_comment_attr, "3.1: the only attribute of <comment> is line"),
    (m_comment_line, "3.1: line is only on the comments of the header lines"),
    (m_delimiter, "3.2: the content of <func_name> holds a delimiter"),
    (m_comment_in_summary, "chapter 17: comments in the module summary are <line>s"),
    (m_undefined_shape, "10.15: an undefined instruction <frob> has only"),
    (m_two_definitions, "has one <name> and one definition element"),
    (m_named_no_nodes, "14.1: <named_metadata>"),
]
ok = 0
any_fail = False
for fn, expect in cases:
    d = copy.deepcopy(base)
    try:
        fn(d)
    except IndexError:
        print(f"SKIP {fn.__name__}: no such element in {IR}")
        continue
    msgs = messages(d)
    hit = any(expect in m for m in msgs)
    ok += hit
    any_fail = any_fail or not hit
    print(("PASS" if hit else "FAIL"), fn.__name__, "|", expect if hit else msgs[:3])
print(f"{ok}/{len(cases)} mutations detected")
# Exit status 1 if a mutation was not detected (SKIP is not counted as a failure).
sys.exit(1 if any_fail else 0)
