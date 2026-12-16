#!/usr/bin/env python3
"""Check that the LLVM-IRML XML of each .ll says what LLVM reads from the .ll.

usage: check_semantics.py [--keep DIR] FILE.ll ...

The round-trip check (roundtrip.py) passes when llvmir2xml.py and
xml2llvmir.py together bring back the same IR.  It cannot see an error that
the two make in the same direction (for example, the two operands of `sub`
put in each other's element and read back the same way).  This script checks
the XML on its own, without xml2llvmir.py and without any code of
llvmir2xml.py:

  1. The .ll is normalized (llvm-as | llvm-dis), so that it is written as the
     IR printer of LLVM 18.1 writes it (specification section 1.1).
  2. llvmir2xml.py converts the normalized .ll to XML.
  3. irdump (tests/irdump, built with the LLVM 18.1 libraries) reads the same
     normalized .ll and writes what LLVM holds for it: every operand by its
     role (LLVM API: pointer operand, value operand, true value, ...), every
     flag, type, attribute, alignment, and so on.
  4. This script reads the XML by the rules of the specification and builds
     the same description; the two must be equal.

The XML is read strictly: in each element the children must be the ones the
specification gives, in the order it gives; anything left over is an error.
So the check also finds an XML that is not laid out as the specification says.

Not compared, because LLVM does not keep them when it reads a .ll (they are
not part of the meaning of the IR): comments (see check_comments.py),
`; ModuleID`, `; Function Attrs:`, the lines of the module summary, and
uselistorder lines.

The result of a file is "same", "differs" (with the places that differ),
"xml-error" (the XML is not laid out as the specification says),
"fwd-error" (llvmir2xml.py does not convert the normalized file) or
"as-error" (llvm-as does not accept the file).  The results are written to
semantics_results.json.  Exits with 0.
"""
import collections
import json
import os
import subprocess
import sys
import tempfile

from lxml import etree

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import irml_inproc  # noqa: E402

LLVM_AS = os.environ.get("IRML_LLVM_AS") or "llvm-as"
LLVM_DIS = os.environ.get("IRML_LLVM_DIS") or "llvm-dis"
IRDUMP = os.environ.get("IRML_IRDUMP") or os.path.join(HERE, "irdump", "irdump")

CORE = ("var", "array", "vector", "structure", "packed_structure")
BINARY = ("add", "fadd", "sub", "fsub", "mul", "fmul", "udiv", "sdiv", "fdiv",
          "urem", "srem", "frem", "shl", "lshr", "ashr", "and", "or", "xor")
CASTS = ("trunc", "zext", "sext", "fptrunc", "fpext", "fptoui", "fptosi",
         "uitofp", "sitofp", "ptrtoint", "inttoptr", "bitcast", "addrspacecast")
# The constant expressions of LLVM 18.1 (section 9.5).
CONST_EXPR = ("getelementptr", "trunc", "bitcast", "addrspacecast", "inttoptr",
              "ptrtoint", "icmp", "fcmp", "add", "sub", "mul", "shl", "xor",
              "extractelement", "insertelement", "shufflevector")
ORDERINGS = ("unordered", "monotonic", "acquire", "release", "acq_rel", "seq_cst")
LINKAGES = ("private", "internal", "available_externally", "linkonce", "weak",
            "common", "appending", "extern_weak", "linkonce_odr", "weak_odr",
            "external")
FMF = ("fast", "reassoc", "nnan", "ninf", "nsz", "arcp", "contract", "afn")
TYPE_ATTRS = ("byval", "byref", "elementtype", "inalloca", "preallocated", "sret")
SANITIZERS = ("no_sanitize_address", "no_sanitize_hwaddress", "sanitize_memtag",
              "sanitize_address_dyninit")


class Bad(Exception):
    """The XML is not laid out as the specification says."""


# ------------------------------------------------------------ XML helpers

def kids(e):
    return [c for c in e if isinstance(c.tag, str)]


def leaf(e):
    """The text of an element that has no child element."""
    if kids(e):
        raise Bad(f"<{e.tag}> must hold text only, but holds <{kids(e)[0].tag}>")
    return e.text or ""


def empty(e):
    if kids(e) or (e.text or "").strip():
        raise Bad(f"<{e.tag}> must be empty")
    return e.tag


def strip_comments(root):
    """Remove every <comment> (section 3.1; they are checked by
    check_comments.py).  The text after a comment is kept."""
    for c in list(root.iter("comment")):
        parent = c.getparent()
        tail = c.tail or ""
        prev = c.getprevious()
        if prev is not None:
            prev.tail = (prev.tail or "") + tail
        else:
            parent.text = (parent.text or "") + tail
        parent.remove(c)


class Cur:
    """Reads the children of an element in order."""

    def __init__(self, e):
        self.e = e
        self.k = kids(e)
        self.i = 0

    def peek(self):
        return self.k[self.i] if self.i < len(self.k) else None

    def at(self, *tags):
        c = self.peek()
        return c is not None and c.tag in tags

    def opt(self, *tags):
        if self.at(*tags):
            self.i += 1
            return self.k[self.i - 1]
        return None

    def req(self, *tags):
        c = self.opt(*tags)
        if c is None:
            found = self.peek()
            raise Bad(f"in <{self.e.tag}>: expected <{'|'.join(tags)}>, found "
                      + (f"<{found.tag}>" if found is not None else "the end"))
        return c

    def flag(self, tag):
        c = self.opt(tag)
        if c is not None:
            empty(c)
        return c is not None

    def end(self):
        c = self.peek()
        if c is not None:
            raise Bad(f"in <{self.e.tag}>: <{c.tag}> is not expected here")


# ------------------------------------------------------------------ types

def type_and_as(cur):
    """<type> and the <addrspace> that may follow it (sections 7.3, 7.10)."""
    s = type_content(cur.req("type"))
    a = cur.opt("addrspace")
    if a is not None:
        if s != "ptr":
            raise Bad(f"<addrspace> after the type {s}")
        s = f"ptr addrspace({leaf(a)})"
    return s


def type_content(t):
    k = kids(t)
    if not k:
        return leaf(t)
    if len(k) != 1:
        raise Bad("<type> holds more than one element")
    c = k[0]
    if c.tag in ("array", "vector", "structure", "packed_structure"):
        ty, v = core(c)
        if v is not None:
            raise Bad("a value inside a <type>")
        return ty
    if c.tag == "target_ext":
        return target_ext(c)
    if c.tag == "function":
        return function_type(c)
    raise Bad(f"<{c.tag}> inside <type>")


def target_ext(e):
    cur = Cur(e)
    parts = ['"' + leaf(cur.req("name")) + '"']
    tp = cur.opt("type_params")
    if tp is not None:
        for c in kids(tp):
            ty, v = core(c)
            parts.append(ty)
    ip = cur.opt("int_params")
    if ip is not None:
        parts += [leaf(c) for c in kids(ip)]
    cur.end()
    return "target(" + ", ".join(parts) + ")"


def func_params(args):
    """The <args> of a function type: the types and whether it is variadic."""
    out, vararg = [], False
    cur = Cur(args)
    while cur.at("arg"):
        a = Cur(cur.req("arg"))
        out.append(type_and_as(a))
        a.end()
    if cur.at("vararg"):
        empty(cur.req("vararg"))
        vararg = True
    cur.end()
    return out, vararg


def function_type(e):
    cur = Cur(e)
    ret = type_and_as(cur)
    params, vararg = func_params(cur.req("args"))
    cur.end()
    return f"{ret} ({', '.join(params + (['...'] if vararg else []))})"


def nest(dims, elem):
    for d in reversed(dims):
        elem = f"[{d} x {elem}]"
    return elem


def struct_type(members, packed):
    body = "{ " + ", ".join(members) + " }" if members else "{}"
    return "<" + body + ">" if packed else body


def core(e):
    """A core type element (chapter 7): (the type, the value put inside it or
    None).  The value is an initializer or an aggregate constant (7.6, 11)."""
    cur = Cur(e)
    if e.tag == "var":
        ty = type_and_as(cur)
        v = cur.opt("value")
        cur.end()
        return ty, (value(v, ty) if v is not None else None)
    if e.tag == "array":
        dims = []
        for ln in kids(cur.req("len_info")):
            if ln.tag != "len" or ln.attrib:
                raise Bad("<len_info> holds something other than a plain <len>")
            dims.append(leaf(ln))
        if not dims:
            raise Bad("<len_info> is empty")
        elem = type_and_as(cur)
        ty = nest(dims, elem)
        val = None
        if cur.at("value_info"):
            val = value_info(cur.req("value_info"), dims[1:], elem)
        elif cur.at("value"):
            val = value(cur.req("value"), ty)
        cur.end()
        return ty, val
    if e.tag == "vector":
        ln = cur.req("len")
        scal = ln.get("vscale")
        if [a for a in ln.attrib if a != "vscale"] or scal not in (None, "true"):
            raise Bad("attributes of <len> in <vector>")
        elem = type_and_as(cur)
        ty = f"<{'vscale x ' if scal else ''}{leaf(ln)} x {elem}>"
        val = None
        if cur.at("value_info"):
            val = value_info(cur.req("value_info"), [], elem)
        elif cur.at("value"):
            val = value(cur.req("value"), ty)
        cur.end()
        return ty, val
    if e.tag in ("structure", "packed_structure"):
        packed = e.tag == "packed_structure"
        if cur.at("type"):                      # a named type (5.5)
            ty = leaf(cur.req("type"))
            named = True
        else:
            named = False
        members = []
        while cur.at(*CORE):
            members.append(core(cur.req(*CORE)))
        v = cur.opt("value")
        cur.end()
        if not named:
            ty = struct_type([m[0] for m in members], packed)
        with_value = [m for m in members if m[1] is not None]
        if with_value:
            if len(with_value) != len(members) or v is not None:
                raise Bad(f"<{e.tag}>: values of only a part of the members")
            return ty, {"agg": [{"t": t, "v": x} for t, x in members]}
        if named and members:
            raise Bad(f"<{e.tag}>: members without values after a type name")
        return ty, (value(v, ty) if v is not None else None)
    raise Bad(f"<{e.tag}> is not a core type element")


def value_info(e, rest, elem):
    """<value_info> (11.1): the elements of an array or vector constant.
    `rest` are the dimensions of each element, `elem` the innermost type."""
    cur = Cur(e)
    out = []
    if rest:
        ety = nest(rest, elem)
        while cur.peek() is not None:
            dims = [leaf(ln) for ln in kids(cur.req("len_info"))]
            t = type_and_as(cur)
            if dims != rest or t != elem:
                raise Bad("<value_info>: the type of an element is not the "
                          "element type of the array")
            if cur.at("value_info"):
                v = value_info(cur.req("value_info"), rest[1:], elem)
            else:
                v = value(cur.req("value"), ety)
            out.append({"t": ety, "v": v})
    else:
        while cur.peek() is not None:
            t, v = core(cur.req(*CORE))
            if v is None:
                raise Bad("<value_info>: an element without a value")
            out.append({"t": t, "v": v})
    return {"agg": out}


# ----------------------------------------------------------------- values

def value(e, ty=None):
    """The content of an element that holds a value (section 9.5)."""
    k = kids(e)
    if not k:
        return leaf(e)
    if len(k) != 1:
        raise Bad(f"<{e.tag}> holds more than one element as a value")
    c = k[0]
    if c.tag in CORE:
        t, v = core(c)
        if v is None:
            raise Bad(f"<{c.tag}> as a value has no value inside")
        if ty is not None and t != ty:
            raise Bad(f"an aggregate constant of type {t} where the type is {ty}")
        return v
    if c.tag in CONST_EXPR:
        return instruction(c, const=True)
    if c.tag == "blockaddress":
        cur = Cur(c)
        r = [leaf(cur.req("func_name")), leaf(cur.req("block_ref"))]
        cur.end()
        return {"blockaddress": r}
    if c.tag == "dso_local_equivalent":
        cur = Cur(c)
        r = leaf(cur.req("func_name"))
        cur.end()
        return {"dso_local_equivalent": r}
    if c.tag == "no_cfi":
        cur = Cur(c)
        r = leaf(cur.req("name"))
        cur.end()
        return {"no_cfi": r}
    raise Bad(f"<{c.tag}> as a value")


def di_expression(e):
    vals = []
    for c in kids(e):
        if c.tag != "value":
            raise Bad("<DIExpression> holds something other than <value>")
        vals.append(leaf(c))
    return "!DIExpression(" + ", ".join(vals) + ")"


def md_value(e):
    """The <value> of an operand of type metadata (section 9.5)."""
    k = kids(e)
    if not k:
        return leaf(e)
    if len(k) != 1:
        raise Bad("a metadata value holds more than one element")
    c = k[0]
    if c.tag in CORE:
        t, v = core(c)
        if v is None:
            raise Bad("a metadata value without a value")
        return {"mdv": {"t": t, "v": v}}
    if c.tag == "DIExpression":
        return di_expression(c)
    if c.tag == "DIArgList":
        args = []
        for a in kids(c):
            if a.tag != "arg":
                raise Bad("<DIArgList> holds something other than <arg>")
            cur = Cur(a)
            args.append(typed(cur))
            cur.end()
        return {"arglist": args}
    raise Bad(f"<{c.tag}> as a metadata value")


def typed(cur, vtag="value"):
    """<type> [<addrspace>] and the value element after it."""
    t = type_and_as(cur)
    v = cur.req(vtag)
    return {"t": t, "v": md_value(v) if t == "metadata" else value(v, t)}


def typed_in(e):
    cur = Cur(e)
    r = typed(cur)
    cur.end()
    return r


def pointer(e, with_align=False):
    """A pointer operand (10.4): [<addrspace>] or [<type>], <ptr>, [<align>]."""
    cur = Cur(e)
    ty = "ptr"
    if cur.at("addrspace"):
        ty = f"ptr addrspace({leaf(cur.req('addrspace'))})"
    elif cur.at("type"):
        ty = type_and_as(cur)
    r = {"t": ty, "v": value(cur.req("ptr"), ty)}
    align = None
    if with_align:
        a = cur.opt("align")
        align = int(leaf(a)) if a is not None else None
    cur.end()
    return r, align


# ------------------------------------------------------------- attributes

def attribute(e):
    t = e.tag
    if t == "string_attr":
        cur = Cur(e)
        k = leaf(cur.req("key"))
        v = cur.opt("value")
        cur.end()
        return {"k": k, "sv": leaf(v) if v is not None else ""}
    if t == "memory":
        cur = Cur(e)
        mem = [leaf(cur.req("default")), leaf(cur.req("argmem")),
               leaf(cur.req("inaccessiblemem"))]
        cur.end()
        return {"n": t, "mem": mem}
    if t == "nofpclass":
        return {"n": t, "s": "nofpclass(" + " ".join(empty(c) for c in kids(e)) + ")"}
    if t == "allockind":
        return {"n": t, "s": 'allockind("' + ",".join(empty(c) for c in kids(e)) + '")'}
    if t == "allocsize":
        cur = Cur(e)
        a = int(leaf(cur.req("elem_size")))
        b = cur.opt("num_elems")
        cur.end()
        return {"n": t, "pair": [a, int(leaf(b)) if b is not None else None]}
    if t == "vscale_range":
        cur = Cur(e)
        r = [int(leaf(cur.req("min"))), int(leaf(cur.req("max")))]
        cur.end()
        return {"n": t, "pair": r}
    if t in TYPE_ATTRS:
        cur = Cur(e)
        ty = type_and_as(cur)
        cur.end()
        return {"n": t, "ty": ty}
    if t == "uwtable":
        return {"n": t, "uw": leaf(e) or "async"}
    text = leaf(e)
    if text == "":
        return {"n": t}
    return {"n": t, "i": int(text)}


def attr_list(elems):
    return [attribute(c) for c in elems]


def metadata(e):
    out = []
    for d in kids(e):
        if d.tag != "data":
            raise Bad("<metadata> holds something other than <data>")
        cur = Cur(d)
        out.append([leaf(cur.req("name")), leaf(cur.req("value"))])
        cur.end()
    return out


class Module:
    """What is needed across the XML: the attribute groups."""

    def __init__(self, root):
        self.groups = {}
        for g in root.iter("attribute_group"):
            cur = Cur(g)
            gid = leaf(cur.req("id"))
            if gid in self.groups:
                raise Bad(f"attribute group {gid} is defined twice")
            self.groups[gid] = attr_list(cur.k[1:])

    def attrs(self, e):
        """<attrs>: the attributes of the groups it refers to (9.3)."""
        out = []
        for a in kids(e):
            if a.tag != "attribute":
                raise Bad("<attrs> holds something other than <attribute>")
            gid = leaf(a)
            if gid not in self.groups:
                raise Bad(f"attribute group {gid} is not defined")
            out += self.groups[gid]
        return out


MOD = None


# ------------------------------------------------------------ instructions

def ordering(cur, required=True):
    c = cur.opt(*ORDERINGS)
    if c is None:
        if required:
            raise Bad(f"in <{cur.e.tag}>: an atomic ordering is expected")
        return ""
    return empty(c)


def flags_of(cur):
    f = cur.opt("flag")
    if f is None:
        return []
    out = [empty(c) for c in kids(f)]
    if not out:
        raise Bad("<flag> is empty")
    return out


def call_args(e):
    out, vararg = [], False
    cur = Cur(e)
    while cur.at("arg"):
        a = Cur(cur.req("arg"))
        r = typed(a)
        r["attrs"] = attr_list(a.k[a.i:])
        out.append(r)
    if cur.at("vararg"):
        empty(cur.req("vararg"))
        vararg = True
    cur.end()
    return out, vararg


def plain_args(e):
    out = []
    for a in kids(e):
        if a.tag != "arg":
            raise Bad(f"<{e.tag}> holds something other than <arg>")
        out.append(typed_in(a))
    return out


def shuffle_mask(tv):
    """The mask of shufflevector as numbers (-1 for undef and poison)."""
    t, v = tv["t"], tv["v"]
    scal = t.startswith("<vscale x ")
    n = int(t[len("<vscale x ") if scal else 1:].split(" x ")[0])
    if v == "zeroinitializer":
        return [0] * n, scal
    if v in ("undef", "poison"):
        return [-1] * n, scal
    if not isinstance(v, dict) or "agg" not in v:
        raise Bad("the mask of shufflevector is not a vector constant")
    return [-1 if x["v"] in ("undef", "poison") else int(x["v"]) for x in v["agg"]], scal


def instruction(e, const=False):
    op = e.tag
    cur = Cur(e)
    r = {"ce": op} if const else {"op": op}
    if not const:
        r["out"] = None
        if op != "store":
            o = cur.opt("output")
            if o is not None:
                r["out"] = leaf(o)
    tail = ""
    for t in ("tail", "musttail", "notail"):
        if cur.flag(t):
            tail = t
    atomic = cur.flag("atomic")
    weak = cur.flag("weak")
    volatile = cur.flag("volatile")
    r["flags"] = flags_of(cur)
    if (atomic and op not in ("load", "store")) or (weak and op != "cmpxchg") \
            or (volatile and op not in ("load", "store", "atomicrmw", "cmpxchg")) \
            or (tail and op != "call"):
        raise Bad(f"<{op}>: a flag that this instruction cannot have")

    if op in BINARY:
        r["ty"] = type_and_as(cur)
        r["a"] = value(cur.req("input1"), r["ty"])
        r["b"] = value(cur.req("input2"), r["ty"])
    elif op == "fneg":
        r["a"] = typed(cur, "input")
    elif op in CASTS:
        r["a"] = typed(cur, "input")
        to = Cur(cur.req("to"))
        r["to"] = type_and_as(to)
        to.end()
    elif op in ("icmp", "fcmp"):
        r["pred"] = leaf(cur.req("cond"))
        r["ty"] = type_and_as(cur)
        r["a"] = value(cur.req("input1"), r["ty"])
        r["b"] = value(cur.req("input2"), r["ty"])
    elif op == "getelementptr":
        r["srcty"], v = core(cur.req(*CORE))
        if v is not None:
            raise Bad("a value inside the type of getelementptr")
        r["ptr"], _ = pointer(cur.req("input"))
        r["idx"], r["inrange"] = [], None
        for n, ix in enumerate(kids(cur.req("indices"))):
            if ix.tag != "index":
                raise Bad("<indices> holds something other than <index>")
            ic = Cur(ix)
            if ic.flag("inrange"):
                if not const or r["inrange"] is not None:
                    raise Bad("<inrange/> is not expected here")
                r["inrange"] = n
            r["idx"].append(typed(ic))
            ic.end()
    elif op == "select":
        r["c"] = typed(cur, "input")
        r["t"] = typed_in(cur.req("iftrue"))
        r["f"] = typed_in(cur.req("iffalse"))
    elif op == "extractelement":
        r["vec"] = typed(cur, "input")
        r["idx"] = typed_in(cur.req("operand1"))
    elif op == "insertelement":
        r["vec"] = typed(cur, "input")
        r["elt"] = typed_in(cur.req("operand1"))
        r["idx"] = typed_in(cur.req("operand2"))
    elif op == "shufflevector":
        r["a"] = typed(cur, "input")
        r["b"] = typed_in(cur.req("operand1"))
        r["mask"], r["scalable"] = shuffle_mask(typed_in(cur.req("operand2")))
    elif const:
        raise Bad(f"<{op}> as a constant expression")
    elif op == "alloca":
        r["inalloca"] = cur.flag("inalloca")
        r["swifterror"] = cur.flag("swifterror")
        c = cur.req(*CORE)
        r["count"] = {"t": "i32", "v": "1"}
        first = kids(kids(c)[0])[0] if c.tag == "array" and kids(c) \
            and kids(c)[0].tag == "len_info" and kids(kids(c)[0]) else None
        if first is not None and first.get("type") is not None:
            # The number of elements (10.3): the first <len>, with its type.
            cnt = value(first, first.get("type"))
            dyn = first.get("dynamic")
            literal = isinstance(cnt, str) and cnt.isdigit()
            if [a for a in first.attrib if a not in ("type", "dynamic")] \
                    or dyn not in (None, "true") or (dyn is None) != literal:
                raise Bad("alloca: the attributes of the <len> of the number of elements")
            r["count"] = {"t": first.get("type"), "v": cnt}
            ac = Cur(c)
            rest = [leaf(x) for x in kids(ac.req("len_info"))[1:]]
            for x in kids(kids(c)[0])[1:]:
                if x.attrib:
                    raise Bad("alloca: attributes on a <len> that is not the first")
            elem = type_and_as(ac)
            ac.end()
            r["aty"] = nest(rest, elem)
        else:
            r["aty"], v = core(c)
            if v is not None:
                raise Bad("a value inside the type of alloca")
        r["align"] = int(leaf(cur.req("align")))
        a = cur.opt("addrspace")
        r["as"] = int(leaf(a)) if a is not None else 0
    elif op == "load":
        r["ty"], v = core(cur.req(*CORE))
        if v is not None:
            raise Bad("a value inside the type of load")
        r["ptr"], r["align"] = pointer(cur.req("input"), True)
        s = cur.opt("syncscope")
        r["syncscope"] = leaf(s) if s is not None else ""
        r["ordering"] = ordering(cur, atomic)
        r["volatile"] = volatile
        if not atomic and (r["ordering"] or r["syncscope"]):
            raise Bad("load: an ordering without <atomic/>")
    elif op == "store":
        ty, v = core(cur.req(*CORE))
        if v is not None:
            raise Bad("a value inside the type of store")
        r["val"] = {"t": ty, "v": value(cur.req("input"), ty)}
        r["ptr"], r["align"] = pointer(cur.req("output"), True)
        s = cur.opt("syncscope")
        r["syncscope"] = leaf(s) if s is not None else ""
        r["ordering"] = ordering(cur, atomic)
        r["volatile"] = volatile
        if not atomic and (r["ordering"] or r["syncscope"]):
            raise Bad("store: an ordering without <atomic/>")
    elif op in ("call", "invoke", "callbr"):
        if op == "call":
            r["tail"] = tail
        r["retty"] = type_and_as(cur)
        ra = cur.opt("ret_attrs")
        r["retattrs"] = attr_list(kids(ra)) if ra is not None else []
        ft = cur.opt("func_type")
        if cur.at("inline_asm"):
            ia = Cur(cur.req("inline_asm"))
            asm = {k: ia.flag(k) for k in ("sideeffect", "alignstack", "inteldialect", "unwind")}
            asm["asm_string"] = leaf(ia.req("asm_string"))
            asm["constraints"] = leaf(ia.req("constraints"))
            ia.end()
            r["callee"] = {"asm": asm}
        else:
            r["callee"] = value(cur.req("func_name"))
        r["args"], r["args_vararg"] = call_args(cur.req("args"))
        if ft is not None:
            fc = Cur(ft)
            r["fn_params"], r["fn_vararg"] = func_params(fc.req("args"))
            fc.end()
            if not r["fn_vararg"]:
                raise Bad("<func_type> for a function type that is not variadic")
        else:
            r["fn_params"], r["fn_vararg"] = [a["t"] for a in r["args"]], False
        r["bundles"] = []
        b = cur.opt("bundles")
        if b is not None:
            for x in kids(b):
                bc = Cur(x)
                r["bundles"].append({"tag": leaf(bc.req("tag")),
                                     "args": plain_args(bc.req("args"))})
                bc.end()
            if not r["bundles"]:
                raise Bad("<bundles> is empty")
        if op == "invoke":
            r["normal"] = leaf(cur.req("normal"))
            r["unwind"] = leaf(cur.req("unwind"))
        elif op == "callbr":
            r["fallthrough"] = leaf(cur.req("fallthrough"))
            r["indirects"] = [leaf(x) for x in kids(cur.req("indirects"))]
        c = cur.opt("callingconv")
        r["cc"] = leaf(c) if c is not None else ""
        a = cur.opt("addrspace")
        r["callee_as"] = int(leaf(a)) if a is not None else None
        r["fnattrs"] = MOD.attrs(cur.req("attrs"))
    elif op == "ret":
        ty = type_and_as(cur)
        if cur.at("input"):
            r["val"] = {"t": ty, "v": value(cur.req("input"), ty)}
        elif ty != "void":
            raise Bad("ret: a type without a value")
        else:
            r["val"] = None
    elif op == "br":
        if cur.at("dest"):
            r["dest"] = leaf(cur.req("dest"))
        else:
            r["cond"] = typed(cur, "input")
            r["iftrue"] = leaf(cur.req("iftrue"))
            r["iffalse"] = leaf(cur.req("iffalse"))
    elif op == "switch":
        r["cond"] = typed(cur, "input")
        r["default"] = leaf(cur.req("default"))
        r["cases"] = []
        for c in kids(cur.req("cases")):
            cc = Cur(c)
            tv = typed(cc)
            r["cases"].append([tv, leaf(cc.req("dest"))])
            cc.end()
    elif op == "indirectbr":
        r["addr"] = typed(cur, "input")
        r["dests"] = [leaf(x) for x in kids(cur.req("dests"))]
    elif op == "phi":
        r["ty"] = type_and_as(cur)
        r["incomings"] = []
        for c in kids(cur.req("incomings")):
            ic = Cur(c)
            v = value(ic.req("value"), r["ty"])
            r["incomings"].append([v, leaf(ic.req("label"))])
            ic.end()
    elif op in ("extractvalue", "insertvalue"):
        r["agg"] = typed(cur, "input")
        if op == "insertvalue":
            r["val"] = typed_in(cur.req("operand1"))
        r["indices"] = []
        while cur.at("index"):
            r["indices"].append(int(leaf(cur.req("index"))))
        if not r["indices"]:
            raise Bad(f"{op}: no <index>")
    elif op == "atomicrmw":
        r["operation"] = leaf(cur.req("operation"))
        r["ptr"], _ = pointer(cur.req("input"))
        r["val"] = typed_in(cur.req("value"))
        s = cur.opt("syncscope")
        r["syncscope"] = leaf(s) if s is not None else ""
        r["ordering"] = ordering(cur)
        r["align"] = int(leaf(cur.req("align")))
        r["volatile"] = volatile
    elif op == "cmpxchg":
        r["ptr"], _ = pointer(cur.req("input"))
        r["cmp"] = typed_in(cur.req("cmp"))
        r["new"] = typed_in(cur.req("new"))
        s = cur.opt("syncscope")
        r["syncscope"] = leaf(s) if s is not None else ""
        for k in ("success", "failure"):
            oc = Cur(cur.req(k))
            r[k] = ordering(oc)
            oc.end()
        r["align"] = int(leaf(cur.req("align")))
        r["weak"] = weak
        r["volatile"] = volatile
    elif op == "fence":
        s = cur.opt("syncscope")
        r["syncscope"] = leaf(s) if s is not None else ""
        r["ordering"] = ordering(cur)
    elif op == "landingpad":
        r["ty"] = type_and_as(cur)
        r["cleanup"] = False
        r["clauses"] = []
        cl = cur.opt("clauses")
        for c in (kids(cl) if cl is not None else []):
            cc = Cur(c)
            kind = leaf(cc.req("kind"))
            if kind == "cleanup":
                if r["cleanup"] or r["clauses"]:
                    raise Bad("landingpad: cleanup is not the first clause")
                r["cleanup"] = True
            elif kind in ("catch", "filter"):
                r["clauses"].append([kind, typed(cc)])
            else:
                raise Bad(f"landingpad: the clause {kind}")
            cc.end()
    elif op == "catchswitch":
        r["within"] = leaf(cur.req("within"))
        r["handlers"] = [leaf(x) for x in kids(cur.req("handlers"))]
        r["unwind"] = unwind(cur.req("unwind"))
    elif op in ("catchpad", "cleanuppad"):
        r["within"] = leaf(cur.req("within"))
        r["args"] = plain_args(cur.req("args"))
    elif op == "catchret":
        r["from"] = leaf(cur.req("from"))
        r["dest"] = leaf(cur.req("dest"))
    elif op == "cleanupret":
        r["from"] = leaf(cur.req("from"))
        r["unwind"] = unwind(cur.req("unwind"))
    elif op == "va_arg":
        r["a"] = typed(cur, "input")
        rc = Cur(cur.req("result_type"))
        r["ty"] = type_and_as(rc)
        rc.end()
    elif op in ("freeze", "resume"):
        r["a"] = typed_in(cur.req("input"))
    elif op == "unreachable":
        pass
    else:
        raise Bad(f"<{op}> is not an instruction of LLVM 18.1")
    if not const:
        r["md"] = metadata(cur.req("metadata"))
    cur.end()
    return r


def unwind(e):
    k = kids(e)
    if k:
        if len(k) != 1 or empty(k[0]) != "caller":
            raise Bad("<unwind> holds something other than <caller/>")
        return None
    return leaf(e)


# ------------------------------------------------- functions and globals

def gv_modifiers(cur, r, variable):
    """The modifiers written before the type, in the order the IR printer
    writes them: linkage, dso, visibility, DLL storage class, thread_local,
    unnamed_addr, addrspace, externally_initialized."""
    c = cur.opt(*LINKAGES)
    r["linkage"] = empty(c) if c is not None else None
    c = cur.opt("dso_local", "dso_preemptable")
    r["dso"] = empty(c) if c is not None else ""
    c = cur.opt("hidden", "protected")
    r["vis"] = empty(c) if c is not None else ""
    c = cur.opt("dllimport", "dllexport")
    r["dll"] = empty(c) if c is not None else ""
    if variable:
        c = cur.opt("thread_local")
        r["tls"] = leaf(c) if c is not None else None
        c = cur.opt("unnamed_addr", "local_unnamed_addr")
        r["unnamed_addr"] = empty(c) if c is not None else ""
        c = cur.opt("addrspace")
        r["as"] = int(leaf(c)) if c is not None else None
        r["externally_initialized"] = cur.flag("externally_initialized")


def comdat(c):
    if c is None:
        return None
    return leaf(c)                       # "" for `comdat` alone


def function(e):
    cur = Cur(e)
    r = {"decl": e.tag == "declare"}
    r["retty"] = type_and_as(cur)
    ra = cur.opt("ret_attrs")
    r["retattrs"] = attr_list(kids(ra)) if ra is not None else []
    r["name"] = leaf(cur.req("func_name"))
    r["params"], r["vararg"] = [], False
    ac = Cur(cur.req("args"))
    while ac.at("arg"):
        a = Cur(ac.req("arg"))
        p = {"t": type_and_as(a)}
        v = a.opt("value")
        p["name"] = leaf(v) if v is not None else None
        if (v is None) != r["decl"]:
            raise Bad("the name of a parameter: define has one, declare has none")
        p["attrs"] = attr_list(a.k[a.i:])
        r["params"].append(p)
    if ac.at("vararg"):
        empty(ac.req("vararg"))
        r["vararg"] = True
    ac.end()
    # Before the return type: linkage, dso, visibility, DLL storage class,
    # calling convention.  After the parameters: unnamed_addr, addrspace,
    # section, partition, comdat, align, gc, prefix, prologue, personality
    # (the order of the IR printer, section 6.3).
    gv_modifiers(cur, r, False)
    c = cur.opt("callingconv")
    r["cc"] = leaf(c) if c is not None else ""
    c = cur.opt("unnamed_addr", "local_unnamed_addr")
    r["unnamed_addr"] = empty(c) if c is not None else ""
    c = cur.opt("addrspace")
    r["as"] = int(leaf(c)) if c is not None else None
    for k in ("section", "partition"):
        c = cur.opt(k)
        r[k] = leaf(c) if c is not None else None
    r["comdat"] = comdat(cur.opt("comdat"))
    c = cur.opt("align")
    r["align"] = int(leaf(c)) if c is not None else None
    c = cur.opt("gc")
    r["gc"] = leaf(c) if c is not None else None
    for k in ("prefix", "prologue", "personality"):
        c = cur.opt(k)
        r[k] = typed_in(c) if c is not None else None
    r["fnattrs"] = MOD.attrs(cur.req("attrs"))
    r["md"] = metadata(cur.req("metadata"))
    r["blocks"] = []
    while cur.at("block"):
        bc = Cur(cur.req("block"))
        lc = Cur(bc.req("label"))
        n = lc.opt("name")
        lc.end()
        if n is None and r["blocks"]:
            raise Bad("a block without a label that is not the first block")
        body = bc.req("body")
        bc.end()
        r["blocks"].append({"label": "%" + leaf(n) if n is not None else None,
                            "insts": [instruction(i) for i in kids(body)]})
    if r["decl"] == bool(r["blocks"]):
        raise Bad("define must have blocks, declare must have none")
    c = cur.req("Function_Attrs")
    if kids(c) or [a for a in c.attrib if a != "description"]:
        raise Bad("<Function_Attrs>")
    cur.end()
    return r


def global_value(e):
    cur = Cur(e)
    r = {"name": leaf(cur.req("name")), "kind": leaf(cur.req("kind"))}
    if r["kind"] in ("global", "constant"):
        r["ty"], r["init"] = core(cur.req(*CORE))
        for k in ("section", "partition", "code_model"):
            c = cur.opt(k)
            r[k] = leaf(c) if c is not None else None
        r["sanitizers"] = [k for k in SANITIZERS if cur.flag(k)]
        r["comdat"] = comdat(cur.opt("comdat"))
        c = cur.opt("align")
        r["align"] = int(leaf(c)) if c is not None else None
        gv_modifiers(cur, r, True)
        r["attrs"] = MOD.attrs(cur.req("attrs"))
        r["md"] = metadata(cur.req("metadata"))
    elif r["kind"] in ("alias", "ifunc"):
        if cur.at("function"):
            r["ty"] = function_type(cur.req("function"))
        else:
            r["ty"], v = core(cur.req(*CORE))
            if v is not None:
                raise Bad("a value inside the type of an alias")
        tc = Cur(cur.req("aliasee" if r["kind"] == "alias" else "resolver"))
        t = type_and_as(tc) if tc.at("type") else None
        r["target"] = {"t": t, "v": value(tc.req("value"), t)}
        tc.end()
        c = cur.opt("partition")
        r["partition"] = leaf(c) if c is not None else None
        gv_modifiers(cur, r, True)
        if r.pop("externally_initialized") or r.pop("as") is not None:
            raise Bad("an alias with addrspace or externally_initialized")
        if kids(cur.req("attrs")) or kids(cur.req("metadata")):
            raise Bad("an alias with attributes or metadata")
    else:
        raise Bad(f"<kind>{r['kind']}</kind>")
    cur.end()
    return r


def metadata_def(e):
    cur = Cur(e)
    st = e.get("storage")
    if [a for a in e.attrib if a != "storage"] or st not in (None, "distinct"):
        raise Bad("<metadata_def>: attributes")
    r = {"name": leaf(cur.req("name")), "distinct": st == "distinct"}
    c = cur.peek()
    if c is None:
        raise Bad("<metadata_def> has no body")
    cur.i += 1
    cur.end()
    if c.tag == "mdtuple":
        r["tuple"] = []
        for el in kids(c):
            if el.tag != "elem":
                raise Bad("<mdtuple> holds something other than <elem>")
            k = kids(el)
            if not k:
                r["tuple"].append(leaf(el))
            elif k[0].tag == "DIExpression" and len(k) == 1:
                r["tuple"].append(di_expression(k[0]))
            else:
                r["tuple"].append(typed_in(el))
    elif c.tag == "value":
        raise Bad("a numbered metadata that is a single value is not LLVM 18.1")
    else:
        # A specialized node: the fields as text, key: value (14.2).
        fields = []
        for f in kids(c):
            fields.append(leaf(f) if c.tag in ("DIExpression", "DIArgList")
                          else f"{f.tag}: {leaf(f)}")
        r["body"] = f"!{c.tag}(" + ", ".join(fields) + ")"
    return r


def read_xml(path):
    """The description of a module from its LLVM-IRML XML."""
    global MOD
    root = etree.parse(path).getroot()
    strip_comments(root)
    if root.tag != "LLVM-IRML":
        raise Bad("the root element is not <LLVM-IRML>")
    if next(root.iter("unparsed"), None) is not None:
        raise Bad("the XML holds an <unparsed>")
    MOD = Module(root)
    out = {"module_asm": [], "types": [], "comdats": [], "globals": [],
           "aliases": [], "ifuncs": [], "functions": [], "named_metadata": [],
           "nodes": {}}
    cur = Cur(root)
    h = cur.req("header")
    empty(h)
    known = ("ModuleID", "source_filename", "target_datalayout", "target_triple")
    if [a for a in h.attrib if a not in known]:
        raise Bad("<header>: an attribute that LLVM 18.1 does not have")
    out["source_filename"] = h.get("source_filename", "")
    out["datalayout"] = h.get("target_datalayout", "")
    out["triple"] = h.get("target_triple", "")
    for c in cur.k[1:]:
        if c.tag == "module_asms":
            out["module_asm"] += [leaf(x) for x in kids(c)]
        elif c.tag == "comdats":
            for x in kids(c):
                xc = Cur(x)
                out["comdats"].append([leaf(xc.req("name")), leaf(xc.req("selection"))])
                xc.end()
        elif c.tag in ("ident_struct", "ident_packed_struct"):
            xc = Cur(c)
            t = {"name": leaf(xc.req("name")), "opaque": False,
                 "packed": c.tag == "ident_packed_struct", "members": []}
            if xc.flag("opaque"):
                t["opaque"] = True
                if t["packed"]:
                    raise Bad("an opaque packed struct")
            else:
                for m in kids(xc.req("members")):
                    ty, v = core(m)
                    if v is not None:
                        raise Bad("a value inside a type definition")
                    t["members"].append(ty)
            xc.end()
            out["types"].append(t)
        elif c.tag == "define":
            out["functions"].append(function(c))
        elif c.tag == "declarations":
            for x in kids(c):
                if x.tag != "declare":
                    raise Bad("<declarations> holds something other than <declare>")
                out["functions"].append(function(x))
        elif c.tag == "globals":
            for x in kids(c):
                if x.tag != "global":
                    raise Bad("<globals> holds something other than <global>")
                g = global_value(x)
                out[{"alias": "aliases", "ifunc": "ifuncs"}.get(g["kind"], "globals")].append(g)
        elif c.tag == "attribute_groups":
            pass                          # read by Module
        elif c.tag == "metadata_defs":
            for x in kids(c):
                if x.tag == "named_metadata":
                    xc = Cur(x)
                    nm = {"name": leaf(xc.req("name")),
                          "nodes": [leaf(n) for n in kids(xc.req("nodes"))]}
                    xc.end()
                    out["named_metadata"].append(nm)
                elif x.tag == "metadata_def":
                    d = metadata_def(x)
                    if d["name"] in out["nodes"]:
                        raise Bad(f"metadata {d['name']} is defined twice")
                    out["nodes"][d["name"]] = d
                else:
                    raise Bad(f"<{x.tag}> inside <metadata_defs>")
        elif c.tag == "summary":
            pass                          # not a part of the module (17)
        elif c.tag == "uselistorders":
            raise Bad("a uselistorder in a normalized .ll")
        else:
            raise Bad(f"<{c.tag}> under <LLVM-IRML>")
    return out


# ------------------------------------------------- what LLVM holds (irdump)

def sortkey(x):
    return json.dumps(x, sort_keys=True)


def llvm_name(prefix, name):
    """A name as the IR printer writes it (quoted when it needs quotes)."""
    ok = name and not name[0].isdigit() and all(
        ch.isalnum() or ch in "-._" for ch in name) and name.isascii()
    if ok:
        return prefix + name
    esc = "".join(ch if 32 <= ord(ch) < 127 and ch not in '"\\' else
                  "".join(f"\\{b:02X}" for b in ch.encode()) for ch in name)
    return f'{prefix}"{esc}"'


def fix_inst(i, prog_as):
    """Put a record of irdump in the form the XML gives: the points where the
    IR printer leaves something out (so the XML has nothing for it)."""
    if i["op"] in ("call", "invoke", "callbr"):
        if i["op"] == "call":
            i["args_vararg"] = i["tail"] == "musttail" and i.pop("in_vararg_fn")
            i.pop("in_vararg_fn", None)
        else:
            i["args_vararg"] = False
        cas = i["callee_as"]
        i["callee_as"] = cas if (cas != 0 or prog_as != 0) and i["op"] != "callbr" else None
        i["fnattrs"].sort(key=sortkey)
    return i


def fix_gv(g):
    c = g.get("comdat")
    if c is not None:
        g["comdat"] = "" if c == g["plain_name"] else llvm_name("$", c)
    g.pop("plain_name", None)
    return g


def read_llvm(path):
    p = subprocess.run([IRDUMP, path], capture_output=True, text=True)
    if p.returncode:
        raise RuntimeError("irdump: " + p.stderr.strip()[:300])
    m = json.loads(p.stdout)
    prog_as = m.pop("prog_as")
    m["comdats"] = sorted([llvm_name("$", n), k] for n, k in m["comdats"])
    m["types"].sort(key=lambda t: t["name"])
    for g in m["globals"]:
        fix_gv(g)
        g["attrs"].sort(key=sortkey)
        if g["as"] == 0:
            g["as"] = None
        # The IR printer writes `external` only for a variable without an
        # initializer; otherwise an external linkage has no keyword.
        if g["linkage"] == "external" and g["init"] is not None:
            g["linkage"] = None
    for g in m["aliases"] + m["ifuncs"]:
        g.pop("as")
        if g["linkage"] == "external":
            g["linkage"] = None
        if isinstance(g["target"]["v"], dict) and "ce" in g["target"]["v"]:
            g["target"]["t"] = None       # a constant expression has no type written
    for f in m["functions"]:
        fix_gv(f)
        f.pop("tls")
        if f["linkage"] == "external":
            f["linkage"] = None
        if f["as"] == 0 and prog_as == 0:
            f["as"] = None
        f["fnattrs"].sort(key=sortkey)
        if f["decl"]:
            for p in f["params"]:
                p["name"] = None
        for b in f["blocks"]:
            for i in b["insts"]:
                fix_inst(i, prog_as)
    return m


def fix_xml(m):
    m["comdats"].sort()
    m["types"].sort(key=lambda t: t["name"])
    for g in m["globals"]:
        g["attrs"].sort(key=sortkey)
    for f in m["functions"]:
        f["fnattrs"].sort(key=sortkey)
        for b in f["blocks"]:
            for i in b["insts"]:
                if "fnattrs" in i:
                    i["fnattrs"].sort(key=sortkey)
    return m


# ---------------------------------------------------------------- compare

def diff(a, b, path, out, limit=8):
    """The places where `a` (LLVM) and `b` (XML) differ."""
    if len(out) >= limit:
        return
    if isinstance(a, dict) and isinstance(b, dict):
        for k in sorted(set(a) | set(b)):
            if k not in a:
                out.append(f"{path}/{k}: only in the XML: {json.dumps(b[k])[:120]}")
            elif k not in b:
                out.append(f"{path}/{k}: only in LLVM: {json.dumps(a[k])[:120]}")
            else:
                diff(a[k], b[k], f"{path}/{k}", out, limit)
    elif isinstance(a, list) and isinstance(b, list):
        if len(a) != len(b):
            out.append(f"{path}: {len(a)} in LLVM, {len(b)} in the XML")
            return
        for n, (x, y) in enumerate(zip(a, b)):
            label = n
            if isinstance(x, dict):
                label = x.get("name") or x.get("out") or x.get("op") or n
            diff(x, y, f"{path}[{label}]", out, limit)
    elif a != b or type(a) is not type(b):
        out.append(f"{path}: LLVM {json.dumps(a)[:120]}  XML {json.dumps(b)[:120]}")


def check(args):
    f, keep = args
    with tempfile.TemporaryDirectory() as tmp:
        base = os.path.basename(f).removesuffix(".ll")
        norm = os.path.join(keep or tmp, base + ".norm.ll")
        xml = os.path.join(keep or tmp, base + ".norm.xml")
        with open(f, "rb") as fh:
            a = subprocess.run([LLVM_AS, "-o", "-"], stdin=fh, capture_output=True)
        if a.returncode:
            return f, "as-error", [a.stderr.decode(errors="replace").strip()[:200]]
        d = subprocess.run([LLVM_DIS, "-o", norm], input=a.stdout, capture_output=True)
        if d.returncode:
            return f, "as-error", [d.stderr.decode(errors="replace").strip()[:200]]
        rc, err = irml_inproc.fwd([norm, "-o", xml])
        if rc:
            return f, "fwd-error", [(err or "").strip()[:200]]
        try:
            x = fix_xml(read_xml(xml))
        except Bad as e:
            return f, "xml-error", [str(e)]
        # The lines of the module summary are not a part of the module
        # (section 17), and LLVM 18.1 cannot read back some that it writes
        # (typeidCompatibleVTable), so irdump reads the file without them.
        bare = os.path.join(tmp, base + ".bare.ll")
        with open(norm, encoding="utf-8") as fh, open(bare, "w", encoding="utf-8") as oh:
            oh.writelines(ln for ln in fh if not ln.startswith("^"))
        try:
            m = read_llvm(bare)
        except RuntimeError as e:
            return f, "llvm-error", [str(e)]
        out = []
        diff(m, x, "", out)
        return f, ("differs" if out else "same"), out


def main():
    argv = sys.argv[1:]
    keep = None
    if argv[:1] == ["--keep"]:
        keep = argv[1]
        os.makedirs(keep, exist_ok=True)
        argv = argv[2:]
    if not argv:
        sys.exit(__doc__)
    if not os.path.exists(IRDUMP):
        sys.exit(f"{IRDUMP} is not built: run tests/irdump/build.sh")
    with irml_inproc.Pool(os.cpu_count() or 1, initializer=irml_inproc.load) as pool:
        results = pool.map(check, [(f, keep) for f in argv])
    counts = collections.Counter(r[1] for r in results)
    print(len(results), "files:", ", ".join(f"{k} {v}" for k, v in sorted(counts.items())))
    for f, res, detail in results:
        if res != "same":
            print(f"{res}: {f}")
            for d in detail:
                print("    " + d)
    with open(os.path.join(HERE, "semantics_results.json"), "w") as fh:
        json.dump({os.path.relpath(f, HERE): r for f, r, _ in results}, fh,
                  indent=1, sort_keys=True)
        fh.write("\n")


if __name__ == "__main__":
    main()
