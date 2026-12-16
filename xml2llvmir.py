#!/usr/bin/env python3
"""
xml2llvmir.py -- Convert LLVM-IRML XML (as written by llvmir2xml.py) back into
textual LLVM IR (.ll).

The output is meant to be *semantically* equal to the IR the XML was made
from, not textually equal: spacing is normalized, and top-level entities
come out in the order of the XML (where globals and declarations are
grouped into sections).  IR comments (<comment>) are written back where
their element is; `; Function Attrs:` lines and blank lines are not.

Usage
-----
    python3 xml2llvmir.py input.xml                 # writes input.ll
    python3 xml2llvmir.py input.xml -o output.ll
    python3 xml2llvmir.py input.xml -o -            # to stdout
    ... | python3 xml2llvmir.py -                   # from stdin, to stdout

Exit status: 0 on success, 1 on an XML that is not well-formed or that
the converter does not understand, 2 on any other error (see
EXIT_OTHER_ERROR), 3 if the XML holds element-level <unparsed> fragments
(they cannot be put back, so the output may be incomplete).
"""

from __future__ import annotations

import argparse
import os
import sys

from lxml import etree

# The characters that separate tokens: space, tab, line feed and carriage
# return (LLLexer::LexToken of LLVM 18.1 skips exactly these; specification
# section 3.2).  str.isspace(), and str.split() and str.strip() without an
# argument, also take the Unicode white space (U+00A0, U+3000, ...) and the
# ASCII control characters \x0b \x0c \x1c-\x1f, and str.isalnum(),
# str.isalpha(), str.isdigit() and str.isdecimal() also take letters and
# digits outside ASCII, which LLVM does not.  The functions below are used
# instead of them.
WS = " \t\n\r"


def is_ws(s: str) -> bool:
    """True if `s` is not empty and holds only the characters of WS."""
    return s != "" and not s.strip(WS)


def ws_split(s: str) -> list[str]:
    """`s` cut at the runs of the characters of WS (as str.split() cuts at
    white space)."""
    if s.isascii() and s.isprintable():      # only " " can separate
        return s.split()
    return [x for x in s.replace("\t", " ").replace("\n", " ")
            .replace("\r", " ").split(" ") if x]


def is_alnum(s: str) -> bool:
    return s.isascii() and s.isalnum()


def is_alpha(s: str) -> bool:
    return s.isascii() and s.isalpha()


def is_digit(s: str) -> bool:
    return s.isascii() and s.isdigit()


# ---------------------------------------------------------------------------
# keyword sets (mirrors llvmir2xml.py)
# ---------------------------------------------------------------------------

CORE_TAGS = ("var", "array", "vector", "structure", "packed_structure")

CONSTEXPR_OPS = {
    "getelementptr", "trunc", "bitcast", "addrspacecast", "inttoptr",
    "ptrtoint", "icmp", "fcmp", "add", "sub", "mul", "shl", "xor",
    "extractelement", "insertelement", "shufflevector",
}

BINARY_OPS = {
    "add", "fadd", "sub", "fsub", "mul", "fmul", "udiv", "sdiv", "fdiv",
    "urem", "srem", "frem", "shl", "lshr", "ashr", "and", "or", "xor",
}
CAST_OPS = {
    "trunc", "zext", "sext", "fptrunc", "fpext", "fptoui", "fptosi",
    "uitofp", "sitofp", "ptrtoint", "inttoptr", "bitcast", "addrspacecast",
    "ptrtoaddr",
}
CALL_PREFIXES = ("tail", "musttail", "notail")
INSTR_FLAGS = {
    "nuw", "nsw", "exact", "inbounds", "inrange", "volatile", "atomic",
    "weak", "fast", "nnan", "ninf", "nsz", "arcp", "contract", "afn",
    "reassoc", "disjoint", "nneg", "samesign", "nusw", "inalloca",
    "swifterror",
}
FLAG_TAGS = INSTR_FLAGS | set(CALL_PREFIXES) | {"flag"}
ATOMIC_ORDERINGS = {"unordered", "monotonic", "acquire", "release",
                    "acq_rel", "seq_cst"}
ATOMIC_TAGS = ATOMIC_ORDERINGS | {"syncscope", "success", "failure"}

# Function modifiers the 18.1.3 parser reads before the return type
# (parseFunctionHeader: linkage, preemption, visibility, DLL storage, cconv).
PRE_MODIFIERS = {
    "private", "internal", "available_externally", "linkonce", "weak",
    "common", "appending", "extern_weak", "linkonce_odr", "weak_odr",
    "external", "dso_local", "dso_preemptable", "default", "hidden",
    "protected", "dllimport", "dllexport", "callingconv",
}
# ... and right after the argument list, before the function attributes.
ADDR_MODIFIERS = {"unnamed_addr", "local_unnamed_addr", "addrspace"}
# ... and after the function attributes, in this order.
TRAIL_MODIFIERS = ("section", "partition", "comdat", "align", "gc",
                   "prefix", "prologue", "personality")

# Parameter attributes printed as `name N` (others as `name(value)`).
SPACE_VALUED_PARAM_ATTRS = {"align"}

# Attributes an attribute group prints as `name=value` (18.1.3
# Attribute::getAsString with InAttrGrp; LLParser reads `align=` and
# `alignstack=` there).
EQ_VALUED_GROUP_ATTRS = {"align", "alignstack"}

# Metadata node kinds whose `<value>` children are positional operands
# (emit_metadata_value writes positional operands as `<value>` too).
POSITIONAL_MD_NODES = {"DIExpression", "DIArgList"}


class ReverseError(Exception):
    pass


def kids(node) -> list:
    """Element children, without comments and <unparsed>."""
    return [c for c in node if isinstance(c.tag, str) and c.tag != "unparsed"]


def text(node) -> str:
    return (node.text or "") if node is not None else ""


def child(node, tag):
    """The first child element named `tag` (a comment's tag is not a string,
    so it never matches; the list of kids is not built)."""
    for c in node:
        if c.tag == tag:
            return c
    return None


def first_by_tag(items: list) -> dict:
    """tag -> the first of `items` with that tag."""
    d: dict = {}
    for c in items:
        if c.tag not in d:
            d[c.tag] = c
    return d


# ---------------------------------------------------------------------------
# types
# ---------------------------------------------------------------------------

def type_slot(items: list, i: int) -> tuple[str, int]:
    """Read the type slot at items[i] (`<type>`, `<to>`, ...).

    A scalar is the text (`ptr` with an `<addrspace>` sibling right after it
    stands for `ptr addrspace(N)`); otherwise the slot holds one core-type
    element.
    """
    node = items[i]
    inner = kids(node) if len(node) else None
    if inner:
        t = core_type(inner[0])
    else:
        t = (node.text or "").strip(WS)
    i += 1
    if t == "ptr" and i < len(items) and items[i].tag == "addrspace":
        t = f"ptr addrspace({text(items[i]).strip(WS)})"
        i += 1
    return t, i


def slot_type_of(node) -> str:
    """The type in a holder like <to> or <result_type>."""
    items = kids(node)
    if not items:
        return text(node).strip(WS)
    if items[0].tag == "type":
        return type_slot(items, 0)[0]
    return core_type(items[0])


def _array(lens: list[str], elem: str) -> str:
    t = elem
    for n in reversed(lens):
        t = f"[{n} x {t}]"
    return t


def _lens(node) -> list:
    li = child(node, "len_info")
    return [c for c in kids(li)] if li is not None else []


def _elem_after(items: list, tag_before: str) -> str:
    """The element type following `<len_info>` / `<len>`."""
    for i, c in enumerate(items):
        if c.tag == "type":
            return type_slot(items, i)[0]
    raise ReverseError(f"no element type after <{tag_before}>")


def core_type(node, skip_count: bool = False) -> str:
    """The type text described by one core-type element."""
    items = kids(node)
    tag = node.tag
    if tag == "var":
        return type_slot(items, 0)[0]
    if tag == "array":
        lens = [text(l).strip(WS) for l in _lens(node)]
        if skip_count and _lens(node) and _lens(node)[0].get("type"):
            lens = lens[1:]
        return _array(lens, _elem_after(items, "len_info"))
    if tag == "vector":
        ln = child(node, "len")
        n = text(ln).strip(WS)
        prefix = "vscale x " if ln is not None and ln.get("vscale") == "true" else ""
        return f"<{prefix}{n} x {_elem_after(items, 'len')}>"
    if tag in ("structure", "packed_structure"):
        if items and items[0].tag == "type" and text(items[0]).strip(WS).startswith("%"):
            return text(items[0]).strip(WS)
        members = [core_type(c) for c in items if c.tag in CORE_TAGS]
        if tag == "packed_structure":
            return "<{ " + ", ".join(members) + " }>" if members else "<{}>"
        return "{ " + ", ".join(members) + " }" if members else "{}"
    if tag == "target_ext":
        parts = [f'"{text(child(node, "name"))}"']
        tp = child(node, "type_params")
        if tp is not None:
            parts += [core_type(c) for c in kids(tp)]
        ip = child(node, "int_params")
        if ip is not None:
            ints = kids(ip)
            parts += [text(c).strip(WS) for c in ints] if ints else [text(ip).strip(WS)]
        return "target(" + ", ".join(parts) + ")"
    if tag == "function":
        ret, i = type_slot(items, 0)
        return f"{ret} ({arg_types(child(node, 'args'))})"
    raise ReverseError(f"not a core-type element: <{tag}>")


def arg_types(args) -> str:
    out = []
    for a in kids(args) if args is not None else []:
        if a.tag == "vararg":
            out.append("...")
        else:
            out.append(type_slot(kids(a), 0)[0])
    return ", ".join(out)


# ---------------------------------------------------------------------------
# values
# ---------------------------------------------------------------------------

def value(node, slot_type: str | None = None) -> str:
    """The value held by a value slot (`<value>`, `<input>`, `<ptr>`, ...)."""
    if not len(node):
        return (node.text or "").strip(WS)       # a leaf (nearly every value)
    items = kids(node)
    if not items:
        return text(node).strip(WS)
    if (slot_type or "").strip(WS) == "metadata":
        return metadata_operand(node)
    first = items[0]
    if first.tag in CONSTEXPR_OPS:
        return constexpr(first)
    if first.tag == "blockaddress":
        return (f"blockaddress({text(child(first, 'func_name')).strip(WS)}, "
                f"{text(child(first, 'block_ref')).strip(WS)})")
    if first.tag == "dso_local_equivalent":
        return f"dso_local_equivalent {text(child(first, 'func_name')).strip(WS)}"
    if first.tag == "no_cfi":
        return f"no_cfi {text(child(first, 'name')).strip(WS)}"
    if first.tag == "splat":
        core = kids(first)[0]
        return f"splat ({core_type(core)} {initializer(core)})"
    if first.tag in CORE_TAGS:
        init = initializer(first)
        if init is None:
            raise ReverseError(f"aggregate value without contents in <{node.tag}>")
        return init
    raise ReverseError(f"unknown value element <{first.tag}> in <{node.tag}>")


def metadata_operand(node) -> str:
    """A value of type `metadata` (fill_metadata_value)."""
    items = kids(node)
    if not items:
        return text(node).strip(WS)
    first = items[0]
    if first.tag == "DIArgList":
        args = [typed_value(a) for a in kids(first)]
        return "!DIArgList(" + ", ".join(args) + ")"
    if first.tag == "DIExpression":
        return md_specialized(first)
    if first.tag in CORE_TAGS:
        return f"{core_type(first)} {initializer(first)}"
    raise ReverseError(f"unknown metadata operand <{first.tag}>")


def initializer(node) -> str | None:
    """The constant held inside a core-type element (a global's initializer,
    an aggregate operand), without its type; None if it holds none."""
    items = kids(node)
    v = child(node, "value")
    if v is not None:
        return value(v)
    vi = child(node, "value_info")
    tag = node.tag
    if tag == "var":
        return None
    if tag == "array":
        if vi is None:
            return None
        return "[" + value_info(vi) + "]"
    if tag == "vector":
        if vi is None:
            return None
        return "<" + value_info(vi) + ">"
    if tag in ("structure", "packed_structure"):
        named = bool(items and items[0].tag == "type"
                     and text(items[0]).strip(WS).startswith("%"))
        members = [c for c in items if c.tag in CORE_TAGS]
        if not members:
            return None
        parts = []
        for m in members:
            init = initializer(m)
            if init is None:
                if named:
                    raise ReverseError("struct initializer element without value")
                return None
            parts.append(f"{core_type(m)} {init}")
        body = ", ".join(parts)
        return "<{ " + body + " }>" if tag == "packed_structure" else "{ " + body + " }"
    return None


def value_info(vi) -> str:
    """The entries of a `<value_info>` as `T v, T v, ...`."""
    items = kids(vi)
    if any(c.tag == "len_info" for c in items):
        out = []
        i = 0
        while i < len(items):
            c = items[i]
            if c.tag != "len_info":
                raise ReverseError(f"unexpected <{c.tag}> in <value_info>")
            lens = [text(l).strip(WS) for l in kids(c)]
            elem, i = type_slot(items, i + 1)
            t = _array(lens, elem)
            nxt = items[i]
            if nxt.tag == "value_info":
                v = "[" + value_info(nxt) + "]"
            elif nxt.tag == "value":
                v = value(nxt)
            else:
                raise ReverseError(f"unexpected <{nxt.tag}> in <value_info>")
            out.append(f"{t} {v}")
            i += 1
        return ", ".join(out)
    out = []
    for c in items:
        init = initializer(c)
        if init is None:
            raise ReverseError(f"<value_info> entry <{c.tag}> without a value")
        out.append(f"{core_type(c)} {init}")
    return ", ".join(out)


def typed_value(node) -> str:
    """`<tag><type/>[<addrspace/>]<value/>[attrs]</tag>` -> `T attrs v`."""
    items = kids(node)
    t = None
    i = 0
    if items and items[0].tag == "type":
        t, i = type_slot(items, 0)
    v = ""
    attrs = []
    for c in items[i:]:
        if c.tag == "value":
            v = value(c, t)
        else:
            attrs.append(param_attr(c))
    if not attrs:
        # The common shape `T v` (no attribute): joined without the list.
        return f"{t} {v}" if t and v else (t or v)
    return " ".join(x for x in [t or "", " ".join(attrs), v] if x)


TYPE_ATTRS = {"byval", "byref", "elementtype", "inalloca", "preallocated",
              "sret"}


def structured_attr(node) -> str | None:
    """An attribute whose argument is decomposed (sections 6.3, 6.4), as the IR
    printer writes it, or None for any other element."""
    tag = node.tag
    if tag in TYPE_ATTRS and child(node, "type") is not None:
        t, _ = type_slot(kids(node), 0)
        return f"{tag}({t})"
    if tag == "memory" and child(node, "default") is not None:
        d = text(child(node, "default")).strip(WS)
        locs = [(l, text(child(node, l)).strip(WS))
                for l in ("argmem", "inaccessiblemem")]
        parts = []
        if d != "none" or all(m == d for _, m in locs):
            parts.append(d)
        parts += [f"{l}: {m}" for l, m in locs if m != d]
        return "memory(" + ", ".join(parts) + ")"
    if tag == "nofpclass" and len(kids(node)):
        return "nofpclass(" + " ".join(c.tag for c in kids(node)) + ")"
    if tag == "allocsize" and child(node, "elem_size") is not None:
        n = child(node, "num_elems")
        args = text(child(node, "elem_size")).strip(WS)
        if n is not None:
            args += "," + text(n).strip(WS)
        return f"allocsize({args})"
    if tag == "vscale_range" and child(node, "min") is not None:
        return (f"vscale_range({text(child(node, 'min')).strip(WS)},"
                f"{text(child(node, 'max')).strip(WS)})")
    if tag == "allockind" and len(kids(node)):
        return 'allockind("' + ",".join(c.tag for c in kids(node)) + '")'
    return None


def param_attr(node) -> str:
    sa = structured_attr(node)
    if sa is not None:
        return sa
    if node.tag == "string_attr":
        k = text(child(node, "key"))
        val = child(node, "value")
        return f'"{k}"' if val is None else f'"{k}"="{text(val)}"'
    t = text(node).strip(WS)
    if not t:
        return node.tag
    if node.tag in SPACE_VALUED_PARAM_ATTRS:
        return f"{node.tag} {t}"
    return f"{node.tag}({t})"


def param_attrs(nodes) -> str:
    return " ".join(param_attr(c) for c in nodes)


# ---------------------------------------------------------------------------
# instructions and constant expressions
# ---------------------------------------------------------------------------

def flag_words(node) -> tuple[list[str], list[str]]:
    """(call prefixes, flags after the opcode) in the order written."""
    pre, post = [], []
    for c in kids(node):
        if c.tag == "flag":
            post.extend(x.tag for x in kids(c))
        elif c.tag in CALL_PREFIXES:
            pre.append(c.tag)
        elif c.tag in INSTR_FLAGS:
            post.append(c.tag)
    return pre, post


def body_items(node) -> list:
    """Children that carry the operands (no output/flags/atomics/attrs/md)."""
    return [c for c in kids(node)
            if c.tag not in FLAG_TAGS and c.tag not in ATOMIC_TAGS
            and c.tag not in ("output", "attrs", "metadata")]


def pointer(node) -> tuple[str, str]:
    """A _pointer_node: returns (`ptr [addrspace(N)] attrs v`, align)."""
    asp = child(node, "addrspace")
    vt = child(node, "type")
    if vt is not None:
        t = slot_type_of_items(kids(node))      # a vector of pointers
    else:
        t = f"ptr addrspace({text(asp).strip(WS)})" if asp is not None else "ptr"
    v = ""
    attrs = []
    align = ""
    for c in kids(node):
        if c.tag in ("addrspace", "type"):
            continue
        if c.tag == "ptr":
            v = value(c, t)
        elif c.tag == "align":
            align = text(c).strip(WS)
        else:
            attrs.append(param_attr(c))
    return " ".join(x for x in [t, " ".join(attrs), v] if x), align


def slot_type_of_items(items) -> str:
    for i, c in enumerate(items):
        if c.tag == "type":
            return type_slot(items, i)[0]
    raise ReverseError("no <type>")


def operands_binary(items) -> str:
    t, i = type_slot(items, 0)
    vals = [value(c, t) for c in items[i:] if c.tag.startswith("input")]
    return f"{t} " + ", ".join(vals)


def operands_cast(items) -> tuple[str, str]:
    t, i = type_slot(items, 0)
    v = value(child_list(items, "input"), t)
    to = slot_type_of(child_list(items, "to"))
    return f"{t} {v}", to


def child_list(items, tag):
    for c in items:
        if c.tag == tag:
            return c
    raise ReverseError(f"missing <{tag}>")


def operands_gep(items) -> str:
    core = items[0]
    t = core_type(core)
    p, _ = pointer(child_list(items, "input"))
    idx = []
    for ix in kids(child_list(items, "indices")):
        inner = kids(ix)
        prefix = ""
        if inner and inner[0].tag == "inrange":
            prefix = "inrange "
            ix = _without_first(ix)
        idx.append(prefix + typed_value(ix))
    return ", ".join([t, p] + idx)


def _without_first(node):
    copy = etree.Element(node.tag)
    for c in kids(node)[1:]:
        copy.append(etree.fromstring(etree.tostring(c)))
    return copy


def operands_aggregate(items) -> str:
    t, i = type_slot(items, 0)
    out = [f"{t} {value(child_list(items, 'input'), t)}"]
    for c in items[i:]:
        if c.tag == "input":
            continue
        if c.tag.startswith("operand"):
            out.append(typed_value(c))
        elif c.tag == "index":
            out.append(text(c).strip(WS))
    return ", ".join(out)


def operands_cmp(items) -> str:
    cond = text(child_list(items, "cond")).strip(WS)
    rest = [c for c in items if c.tag != "cond"]
    return f"{cond} " + operands_binary(rest)


def constexpr(node) -> str:
    op = node.tag
    _, flags = flag_words(node)
    items = body_items(node)
    head = " ".join([op] + flags)
    if op == "getelementptr":
        return f"{head} ({operands_gep(items)})"
    if op in ("icmp", "fcmp"):
        cond = text(child_list(items, "cond")).strip(WS)
        rest = [c for c in items if c.tag != "cond"]
        t, i = type_slot(rest, 0)
        vals = [value(c, t) for c in rest[i:] if c.tag.startswith("input")]
        return f"{head} {cond} (" + ", ".join(f"{t} {v}" for v in vals) + ")"
    if op in BINARY_OPS:
        t, i = type_slot(items, 0)
        vals = [value(c, t) for c in items[i:] if c.tag.startswith("input")]
        return f"{head} (" + ", ".join(f"{t} {v}" for v in vals) + ")"
    if op in CAST_OPS:
        src, to = operands_cast(items)
        return f"{head} ({src} to {to})"
    if op in ("extractelement", "insertelement", "shufflevector"):
        return f"{head} ({operands_aggregate(items)})"
    raise ReverseError(f"unknown constant expression <{op}>")


def metadata_attachments(node, sep: str = ", ") -> str:
    md = child(node, "metadata")
    if md is None or not len(md):
        return ""
    out = []
    for d in kids(md):
        out.append(f"{text(child(d, 'name')).strip(WS)} {text(child(d, 'value')).strip(WS)}")
    return sep.join(out)


def attr_refs(node) -> str:
    a = child(node, "attrs")
    if a is None or not len(a):
        return ""
    return " ".join(text(x).strip(WS) for x in kids(a))


def call_like(node, items) -> str:
    out = []
    ret, i = type_slot(items, 0)
    # An <addrspace> right after the return type (consumed by type_slot) is
    # part of `ptr addrspace(N)`; the callee's address space is the modifier
    # after <args> (10.7).
    mods = {c.tag: text(c).strip(WS) for c in items[i:]
            if c.tag in ("callingconv", "addrspace")}
    if "callingconv" in mods:
        out.append(mods["callingconv"])
    d = first_by_tag(items)          # the children looked up below, once
    ra = d.get("ret_attrs")
    if ra is not None:
        out.append(param_attrs(kids(ra)))
    if "addrspace" in mods:
        out.append(f"addrspace({mods['addrspace']})")
    out.append(ret)
    ft = d.get("func_type")
    if ft is not None:
        out.append(f"({arg_types(child(ft, 'args'))})")
    asm = d.get("inline_asm")
    if asm is not None:
        words = [c.tag for c in kids(asm) if c.tag not in ("asm_string", "constraints")]
        callee = " ".join(["asm"] + words + [f'"{text(child(asm, "asm_string"))}",',
                                              f'"{text(child(asm, "constraints"))}"'])
    else:
        callee = value(d.get("func_name"))
    args = []
    for a in kids(d.get("args")):
        args.append("..." if a.tag == "vararg" else typed_value(a))
    s = " ".join(x for x in out if x) + f" {callee}(" + ", ".join(args) + ")"
    refs = attr_refs(node)
    if refs:
        s += " " + refs
    b = d.get("bundles")
    if b is not None:
        bs = []
        for bundle in kids(b):
            bargs = [typed_value(a) for a in kids(child(bundle, "args"))]
            bs.append(f'"{text(child(bundle, "tag"))}"(' + ", ".join(bargs) + ")")
        s += " [ " + ", ".join(bs) + " ]"
    n = d.get("normal")
    if n is not None:
        s += f" to label {text(n).strip(WS)} unwind label {text(d.get("unwind")).strip(WS)}"
    ft = d.get("fallthrough")
    if ft is not None:
        ind = [f"label {text(x).strip(WS)}" for x in kids(d.get("indirects"))]
        s += f" to label {text(ft).strip(WS)} [" + ", ".join(ind) + "]"
    return s


def unwind_text(node) -> str:
    u = child(node, "unwind")
    if u is None:
        return ""
    if child(u, "caller") is not None:
        return "unwind to caller"
    return f"unwind label {text(u).strip(WS)}"


def instruction(node) -> str:
    op = node.tag
    # One pass over the children: the prefixes and flags (flag_words), the
    # <output>, the operands (body_items), the atomic words (syncscope,
    # the <metadata> and the <attrs>.
    pre: list[str] = []
    flags: list[str] = []
    out = None
    items: list = []
    atom: list[str] = []
    md = attrs_el = None
    for c in node:
        tag = c.tag
        if tag == "output":
            out = c
        elif tag == "metadata":
            md = c
        elif tag == "attrs":
            attrs_el = c
        elif tag == "flag":
            flags.extend(x.tag for x in kids(c))
        elif tag in INSTR_FLAGS:
            flags.append(tag)
        elif tag in CALL_PREFIXES:
            pre.append(tag)
        elif tag == "syncscope":
            atom.append(f'syncscope("{text(c)}")')
        elif tag in ATOMIC_ORDERINGS:
            atom.append(tag)
        elif tag in ("success", "failure"):
            atom.append(kids(c)[0].tag)
        elif isinstance(tag, str) and tag != "unparsed":
            items.append(c)
    # <output> is the result name, except in store where it is the pointer.
    lhs = ""
    if out is not None and op != "store":
        o = (out.text or "").strip(WS)
        if o:
            lhs = f"{o} = "
    head = " ".join(pre + [op] + flags) if pre or flags else op
    atomics = " ".join(atom)
    tail_md = ""
    if md is not None and len(md):
        tail_md = ", ".join(f"{text(child(d, 'name')).strip(WS)} {text(child(d, 'value')).strip(WS)}"
                            for d in kids(md))
    refs = " ".join(text(x).strip(WS) for x in kids(attrs_el)) \
        if attrs_el is not None and len(attrs_el) else ""

    if op in BINARY_OPS:
        s = f"{head} {operands_binary(items)}"
    elif op in CAST_OPS:
        src, to = operands_cast(items)
        s = f"{head} {src} to {to}"
    elif op == "alloca":
        core = items[0]
        t = core_type(core, skip_count=True)
        parts = [t]
        lens = _lens(core) if core.tag == "array" else []
        if lens and lens[0].get("type"):
            ty = lens[0].get('type')
            parts.append(f"{ty} {value(lens[0], ty)}")
        for c in items[1:]:
            if c.tag == "align":
                parts.append(f"align {text(c).strip(WS)}")
            elif c.tag == "addrspace":
                parts.append(f"addrspace({text(c).strip(WS)})")
        s = f"{head} " + ", ".join(parts)
    elif op == "load":
        t = core_type(items[0])
        p, align = pointer(child_list(items, "input"))
        s = f"{head} {t}, {p}"
        if atomics:
            s += f" {atomics}"
        if align:
            s += f", align {align}"
    elif op == "store":
        t = core_type(items[0])
        v = value(child_list(items, "input"), t)
        p, align = pointer(child(node, "output"))
        s = f"{head} {t} {v}, {p}"
        if atomics:
            s += f" {atomics}"
        if align:
            s += f", align {align}"
    elif op == "getelementptr":
        s = f"{head} {operands_gep(items)}"
    elif op in ("call", "invoke", "callbr"):
        s = f"{head} {call_like(node, items)}"
        refs = ""  # printed inside call_like
    elif op == "ret":
        t, i = type_slot(items, 0)
        inp = child(node, "input")
        s = f"{head} {t}" + (f" {value(inp, t)}" if inp is not None else "")
    elif op == "br":
        d = child(node, "dest")
        if d is not None:
            s = f"{head} label {text(d).strip(WS)}"
        else:
            t, i = type_slot(items, 0)
            s = (f"{head} {t} {value(child(node, 'input'), t)}, "
                 f"label {text(child(node, 'iftrue')).strip(WS)}, "
                 f"label {text(child(node, 'iffalse')).strip(WS)}")
    elif op == "switch":
        t, i = type_slot(items, 0)
        cases = []
        for c in kids(child(node, "cases")):
            ct, j = type_slot(kids(c), 0)
            cases.append(f"{ct} {value(child(c, 'value'), ct)}, label {text(child(c, 'dest')).strip(WS)}")
        s = (f"{head} {t} {value(child(node, 'input'), t)}, label "
             f"{text(child(node, 'default')).strip(WS)} [" + " ".join(cases) + "]")
    elif op in ("icmp", "fcmp"):
        s = f"{head} {operands_cmp(items)}"
    elif op == "phi":
        t, i = type_slot(items, 0)
        incs = []
        for inc in kids(child(node, "incomings")):
            incs.append(f"[ {value(child(inc, 'value'), t)}, {text(child(inc, 'label')).strip(WS)} ]")
        s = f"{head} {t} " + ", ".join(incs)
    elif op == "select":
        t, i = type_slot(items, 0)
        s = (f"{head} {t} {value(child(node, 'input'), t)}, "
             f"{typed_value(child(node, 'iftrue'))}, {typed_value(child(node, 'iffalse'))}")
    elif op == "fneg":
        t, i = type_slot(items, 0)
        s = f"{head} {t} {value(child(node, 'input'), t)}"
    elif op in ("extractvalue", "insertvalue", "extractelement",
                "insertelement", "shufflevector"):
        s = f"{head} {operands_aggregate(items)}"
    elif op == "atomicrmw":
        p, _ = pointer(child_list(items, "input"))
        s = f"{head} {text(child(node, 'operation')).strip(WS)} {p}, {typed_value(child(node, 'value'))}"
        if atomics:
            s += f" {atomics}"
        a = child(node, "align")
        if a is not None:
            s += f", align {text(a).strip(WS)}"
    elif op == "cmpxchg":
        p, _ = pointer(child_list(items, "input"))
        s = (f"{head} {p}, {typed_value(child(node, 'cmp'))}, "
             f"{typed_value(child(node, 'new'))}")
        if atomics:
            s += f" {atomics}"
        a = child(node, "align")
        if a is not None:
            s += f", align {text(a).strip(WS)}"
    elif op == "landingpad":
        t, i = type_slot(items, 0)
        clauses = []
        for c in kids(child(node, "clauses")):
            kind = text(child(c, "kind")).strip(WS)
            ck = kids(c)
            if any(x.tag == "type" for x in ck):
                j = [x.tag for x in ck].index("type")
                ct, _ = type_slot(ck, j)
                clauses.append(f"{kind} {ct} {value(child(c, 'value'), ct)}")
            else:
                clauses.append(kind)
        s = f"{head} {t} " + " ".join(clauses)
    elif op == "indirectbr":
        t, i = type_slot(items, 0)
        dests = [f"label {text(d).strip(WS)}" for d in kids(child(node, "dests"))]
        s = f"{head} {t} {value(child(node, 'input'), t)}, [" + ", ".join(dests) + "]"
    elif op == "va_arg":
        t, i = type_slot(items, 0)
        s = (f"{head} {t} {value(child(node, 'input'), t)}, "
             f"{slot_type_of(child(node, 'result_type'))}")
    elif op == "unreachable":
        s = head
    elif op == "catchswitch":
        hs = [f"label {text(h).strip(WS)}" for h in kids(child(node, "handlers"))]
        s = (f"{head} within {text(child(node, 'within')).strip(WS)} [" + ", ".join(hs)
             + "] " + unwind_text(node))
    elif op in ("catchpad", "cleanuppad"):
        args = [typed_value(a) for a in kids(child(node, "args"))]
        s = f"{head} within {text(child(node, 'within')).strip(WS)} [" + ", ".join(args) + "]"
    elif op == "catchret":
        s = (f"{head} from {text(child(node, 'from')).strip(WS)} to label "
             f"{text(child(node, 'dest')).strip(WS)}")
    elif op == "cleanupret":
        s = f"{head} from {text(child(node, 'from')).strip(WS)} {unwind_text(node)}"
    elif op.startswith("dbg_"):
        args = [metadata_operand(v) for v in kids(node)]
        return f"#{op}(" + ", ".join(args) + ")"
    else:
        # _emit_generic: typed inputs, then `align N`.
        parts = []
        for c in items:
            if c.tag.startswith("input"):
                parts.append(typed_value(c))
            elif c.tag == "align":
                parts.append(f"align {text(c).strip(WS)}")
        s = f"{head} " + ", ".join(parts) if parts else head
        if atomics:
            s += f" {atomics}"
    if refs:
        s += f" {refs}"
    if tail_md:
        s += f", {tail_md}"
    return lhs + s


# ---------------------------------------------------------------------------
# module level
# ---------------------------------------------------------------------------

def signature(node, is_define: bool) -> str:
    items = kids(node)
    t, i = type_slot(items, 0)
    pre, addr, fnattrs, trail = [], [], [], []
    for c in items:
        tag = c.tag
        if tag in ("type", "ret_attrs", "func_name", "args", "attrs",
                   "metadata", "block", "uselistorders", "Function_Attrs"):
            continue
        if tag == "addrspace" and items.index(c) < i:
            continue  # part of the return type `ptr addrspace(N)`
        if tag in PRE_MODIFIERS:
            pre.append(text(c).strip(WS) if tag == "callingconv" else tag)
        elif tag in ADDR_MODIFIERS:
            addr.append(f"addrspace({text(c).strip(WS)})" if tag == "addrspace" else tag)
        elif tag in TRAIL_MODIFIERS:
            trail.append(modifier_text(c))
        else:
            v = text(c).strip(WS)
            fnattrs.append(f"{tag}({v})" if v else tag)
    ra = child(node, "ret_attrs")
    args = []
    for a in kids(child(node, "args")):
        if a.tag == "vararg":
            args.append("...")
            continue
        ak = kids(a)
        at, j = type_slot(ak, 0)
        val = ""
        attrs = []
        for c in ak[j:]:
            if c.tag == "value":
                val = text(c).strip(WS)
            else:
                attrs.append(param_attr(c))
        args.append(" ".join(x for x in [at, " ".join(attrs), val] if x))
    md = metadata_attachments(node, " ")
    parts = []
    if not is_define and md:
        parts.append(md)
    parts += pre
    if ra is not None:
        parts.append(param_attrs(kids(ra)))
    parts.append(t)
    parts.append(f"{text(child(node, 'func_name')).strip(WS)}(" + ", ".join(args) + ")")
    parts += addr + fnattrs
    refs = attr_refs(node)
    if refs:
        parts.append(refs)
    parts += trail
    if is_define and md:
        parts.append(md)
    return " ".join(p for p in parts if p)


def modifier_text(c) -> str:
    tag = c.tag
    v = text(c).strip(WS)
    if tag in ("section", "partition", "gc"):
        return f'{tag} "{text(c)}"'
    if tag == "comdat":
        return f"comdat({v})" if v else "comdat"
    if tag == "align":
        return f"align {v}"
    if tag in ("prefix", "prologue", "personality"):
        ck = kids(c)
        t, i = type_slot(ck, 0)
        return f"{tag} {t} {value(child(c, 'value'), t)}"
    raise ReverseError(f"unknown modifier <{tag}>")


# IR comments are <comment> elements (section 3.1).  Before converting, each is
# replaced by an XML comment node holding only an index into _CTEXT, where
# its text is kept (the text may contain `--`, which an XML comment node
# cannot hold).  A comment of a header line keeps the ` <line> ;`
# prefix form here, which the header code below splits again.
_CTEXT: list[str] = []


def ctext(c) -> str:
    """The IR comment text of a placeholder comment node."""
    return _CTEXT[int(c.text)]


def _comments_to_placeholders(root) -> None:
    _CTEXT.clear()
    # XML comments (<!-- -->) are not part of LLVM-IRML: they are dropped,
    # so that every comment node left is a placeholder.
    for node in list(root.iter(etree.Comment)):
        parent = node.getparent()
        if parent is None:
            continue
        if node.tail:
            prev = node.getprevious()
            if prev is not None:
                prev.tail = (prev.tail or "") + node.tail
            else:
                parent.text = (parent.text or "") + node.tail
        parent.remove(node)
    for node in list(root.iter("comment")):
        text = node.text or ""
        line = node.get("line")
        if line is not None:
            text = f" {line} ;{text}"
        _CTEXT.append(text)
        ph = etree.Comment(str(len(_CTEXT) - 1))
        ph.tail = node.tail
        node.getparent().replace(node, ph)


def lead_comments(node) -> list[str]:
    """Texts of the comments (placeholders) before the first element child of `node`
    (comment-only lines inside a multi-line instruction)."""
    if not len(node) or not isinstance(node[0], etree._Comment):
        return []                  # the first child is an element: none
    out = []
    for c in node:
        if isinstance(c, etree._Comment):
            out.append(ctext(c))
        elif isinstance(c.tag, str):
            break
    return out


def trail_comments(node) -> list[str]:
    """Texts of the comments (placeholders) after the last element child of `node` (the
    comments written at the end of its line).  For an element holding only
    text (<module_asm>), all its comments."""
    if not len(node) or not isinstance(node[-1], etree._Comment):
        return []                  # the last child is an element: none
    out = []
    for c in node.iterchildren(reversed=True):
        if isinstance(c, etree._Comment):
            out.append(ctext(c))
        elif isinstance(c.tag, str):
            break
    return list(reversed(out))


def comments_after(anchor) -> list[str]:
    """Texts of the comments (placeholders) right after `anchor`."""
    out = []
    sib = anchor.getnext()
    while sib is not None and isinstance(sib, etree._Comment):
        out.append(ctext(sib))
        sib = sib.getnext()
    return out


def emit(lines: list[str], code: str, trailing: list[str],
         indent: str = "", lead: list[str] | None = None) -> None:
    """Append `code` with its line-end comment.  Several line-end comments
    (from a multi-line instruction) continue on comment lines below."""
    for t in lead or []:
        lines.append(f"{indent};{t}")
    if trailing:
        lines.append(f"{indent}{code} ;{trailing[0]}")
        for t in trailing[1:]:
            lines.append(f"{indent};{t}")
    else:
        lines.append(f"{indent}{code}")


def close_cmts_nodes(anchor) -> list:
    out = []
    sib = anchor.getnext()
    while sib is not None and isinstance(sib, etree._Comment):
        out.append(sib)
        sib = sib.getnext()
    return out


def cmt(node, lines: list[str], indent: str = "") -> bool:
    """If `node` is a comment placeholder (a comment-only IR line placed before the
    next element), append it as an IR comment line and return True."""
    if isinstance(node, etree._Comment):
        lines.append(f"{indent};{ctext(node)}")
        return True
    return not isinstance(node.tag, str)


def block_lines(block) -> list[str]:
    out: list[str] = []
    label = child(block, "label")
    name = child(label, "name") if label is not None else None
    if name is not None:
        emit(out, f"{text(name).strip(WS)}:", comments_after(label))
    for ins in child(block, "body"):
        if cmt(ins, out, "  ") or ins.tag == "unparsed":
            continue
        emit(out, instruction(ins), trail_comments(ins), "  ",
             lead_comments(ins))
    return out


def uselistorder(node) -> str:
    idx = ", ".join(text(i).strip(WS) for i in kids(child(node, "indices")))
    if node.tag == "uselistorder_bb":
        return (f"uselistorder_bb {text(child(node, 'func_name')).strip(WS)}, "
                f"{text(child(node, 'block_ref')).strip(WS)}, {{ {idx} }}")
    t, _ = type_slot(kids(node), 0)
    return (f"uselistorder {t} "
            f"{value(child(node, 'value'), t)}, {{ {idx} }}")


def global_line(node) -> str:
    items = kids(node)
    name = text(child(node, "name")).strip(WS)
    kind = text(child(node, "kind")).strip(WS)
    flags = []
    extras = []
    body = ""
    for c in items:
        tag = c.tag
        if tag in ("name", "kind", "attrs", "metadata"):
            continue
        if tag in CORE_TAGS or tag == "function":
            if kind in ("alias", "ifunc"):
                body = core_type(c)
            else:
                t = core_type(c)
                init = initializer(c)
                body = t if init is None else f"{t} {init}"
            continue
        if tag in ("aliasee", "resolver"):
            ck = kids(c)
            if ck and ck[0].tag == "type":
                t, i = type_slot(ck, 0)
                body += f", {t} {value(child(c, 'value'), t)}"
            else:
                body += f", {value(child(c, 'value'))}"
            continue
        if tag == "align":
            extras.append(f"align {text(c).strip(WS)}")
        elif tag in ("section", "partition", "code_model"):
            extras.append(f'{tag} "{text(c)}"')
        elif tag in ("no_sanitize_address", "no_sanitize_hwaddress",
                     "sanitize_memtag", "sanitize_address_dyninit"):
            extras.append(tag)
        elif tag == "comdat":
            v = text(c).strip(WS)
            extras.append(f"comdat({v})" if v else "comdat")
        else:
            v = text(c).strip(WS)
            flags.append(f"{tag}({v})" if v else tag)
    s = f"{name} = " + " ".join(x for x in flags + [kind, body] if x)
    if extras:
        s += ", " + ", ".join(extras)
    md = metadata_attachments(node)
    if md:
        s += ", " + md
    refs = attr_refs(node)
    if refs:
        s += " " + refs
    return s


def attribute_group(node) -> str:
    out = []
    for c in kids(node):
        if c.tag == "id":
            continue
        if c.tag == "string_attr" or structured_attr(c) is not None:
            out.append(param_attr(c))
            continue
        v = text(c).strip(WS)
        if not v:
            out.append(c.tag)
        elif c.tag in EQ_VALUED_GROUP_ATTRS:
            out.append(f"{c.tag}={v}")
        else:
            out.append(f"{c.tag}({v})")
    return f"attributes {text(child(node, 'id')).strip(WS)} = {{ " + " ".join(out) + " }"


def md_specialized(node) -> str:
    positional = node.tag in POSITIONAL_MD_NODES
    fields = []
    for c in node:                 # (kids, without building the list)
        tag = c.tag
        if not isinstance(tag, str) or tag == "unparsed":
            continue
        v = (c.text or "").strip(WS)
        if tag == "value" and positional:
            fields.append(v)
        else:
            fields.append(f"{tag}: {v}")
    return f"!{node.tag}(" + ", ".join(fields) + ")"


def mdtuple_elem(node) -> str:
    """`<elem>`: `<type>`+`<value>`, `<DIExpression>`, or text."""
    items = kids(node)
    if not items:
        return text(node).strip(WS)
    if items[0].tag == "type":
        return typed_value(node)
    if items[0].tag == "DIExpression":
        return md_specialized(items[0])
    raise ReverseError(f"unknown <elem> content <{items[0].tag}>")


def metadata_line(node) -> str:
    if node.tag == "named_metadata":
        name = text(child(node, "name")).strip(WS)
        nodes = child(node, "nodes")
        if nodes is None:
            # The value of named metadata is always !{...} (spec 14.1).
            raise ReverseError(f"<named_metadata> {name} without <nodes>")
        return f"{name} = !{{" + ", ".join(text(n).strip(WS) for n in kids(nodes)) + "}"
    storage = node.get("storage")
    # One pass: the first <name> and the first other element (the value).
    name_el = r = None
    for c in node:
        tag = c.tag
        if tag == "name":
            if name_el is None:
                name_el = c
        elif r is None and isinstance(tag, str) and tag != "unparsed":
            r = c
    name = text(name_el).strip(WS)
    if r is None:
        raise ReverseError(f"empty metadata definition {name}")
    if r.tag == "mdtuple":
        rhs = "!{" + ", ".join(mdtuple_elem(e) for e in kids(r)) + "}"
    elif r.tag == "value":
        rhs = text(r).strip(WS)
    else:
        rhs = md_specialized(r)
    return f"{name} = " + (f"{storage} " if storage else "") + rhs


def convert(root) -> tuple[str, int]:
    """Return (.ll text, number of element-level <unparsed> fragments)."""
    _comments_to_placeholders(root)
    lines: list[str] = []
    lost = 0
    # Comment-only lines before header lines are kept right before <header>,
    # each starting with ` <attribute> ;` of the line that followed (3.1).
    before_header: dict[str, list[str]] = {}
    header_el = root.find("header")
    if header_el is not None:
        sib = header_el.getprevious()
        found = []
        while sib is not None and isinstance(sib, etree._Comment):
            found.append(sib)
            sib = sib.getprevious()
        for c in reversed(found):
            attr, sep, rest = ctext(c).removeprefix(" ").partition(" ;")
            if sep and (attr == "source_filename" or (
                    attr.startswith("target_") and len(attr) > 7
                    and not any(is_ws(c) for c in attr))):
                before_header.setdefault(attr, []).append(rest)
                c.getparent().remove(c)
    for node in root:
        if cmt(node, lines):
            continue
        tag = node.tag
        if tag == "header":
            header = node
            if header.get("ModuleID") is not None:
                lines.append(f"; ModuleID = '{header.get('ModuleID')}'")
            head: list[str] = []
            if header.get("source_filename") is not None:
                head.append(f'source_filename = "{header.get("source_filename")}"')
            for key, val in header.attrib.items():
                if key.startswith("target_"):
                    head.append(f'target {key.removeprefix("target_")} = "{val}"')
            # Each comment in <header> starts with ` <attribute> ;`, naming
            # the line it was at the end of (3.1).
            by_attr: dict[str, list[str]] = {}
            for t in trail_comments(header):
                attr, sep, rest = t.removeprefix(" ").partition(" ;")
                by_attr.setdefault(attr if sep else "", []).append(rest if sep else t)
            names = (["source_filename"] if header.get("source_filename") is not None else []) + \
                [k for k in header.attrib if k.startswith("target_")]
            for h, name in zip(head, names):
                emit(lines, h, by_attr.pop(name, []),
                     lead=before_header.pop(name, []))
            for rest in list(by_attr.values()) + list(before_header.values()):
                for t in rest:
                    lines.append(f";{t}")
            lines.append("")
            continue
        if tag == "module_asms":
            for a in node:
                if cmt(a, lines):
                    continue
                emit(lines, f'module asm "{text(a)}"', trail_comments(a))
        elif tag == "comdats":
            for c in node:
                if cmt(c, lines):
                    continue
                emit(lines, f"{text(child(c, 'name')).strip(WS)} = comdat "
                     f"{text(child(c, 'selection')).strip(WS)}", trail_comments(c))
        elif tag in ("ident_struct", "ident_packed_struct"):
            name = text(child(node, "name")).strip(WS)
            if child(node, "opaque") is not None:
                emit(lines, f"{name} = type opaque", trail_comments(node))
            else:
                members = [core_type(c) for c in kids(child(node, "members"))]
                if tag == "ident_packed_struct":
                    body = "<{ " + ", ".join(members) + " }>" if members else "<{}>"
                else:
                    body = "{ " + ", ".join(members) + " }" if members else "{}"
                emit(lines, f"{name} = type {body}", trail_comments(node))
        elif tag == "define":
            lines.append("")
            # The header line's comments follow <metadata>; comments after
            # <Function_Attrs> are on the closing `}` line; the others are
            # comment-only lines in the body.
            md = child(node, "metadata")
            head_cmts = comments_after(md) if md is not None else []
            emit(lines, "define " + signature(node, True) + " {", head_cmts)
            fa = child(node, "Function_Attrs")
            close_cmts = comments_after(fa) if fa is not None else []
            skip = len(head_cmts)
            in_body = False
            for b in node:
                if isinstance(b, etree._Comment):
                    if not in_body:
                        continue
                    if skip:
                        skip -= 1
                        continue
                    if fa is not None and b in close_cmts_nodes(fa):
                        continue
                    cmt(b, lines, "  ")
                    continue
                if not isinstance(b.tag, str):
                    continue
                if b.tag == "metadata":
                    in_body = True
                elif b.tag == "block":
                    lines.extend(block_lines(b))
                elif b.tag == "uselistorders":
                    for u in b:
                        if cmt(u, lines, "  "):
                            continue
                        emit(lines, uselistorder(u), trail_comments(u), "  ")
            emit(lines, "}", close_cmts)
            lines.append("")
        elif tag == "globals":
            for g in node:
                if cmt(g, lines):
                    continue
                emit(lines, global_line(g), trail_comments(g))
        elif tag == "declarations":
            for d in node:
                if cmt(d, lines):
                    continue
                emit(lines, "declare " + signature(d, False), trail_comments(d))
        elif tag == "attribute_groups":
            for g in node:
                if cmt(g, lines):
                    continue
                emit(lines, attribute_group(g), trail_comments(g))
        elif tag == "metadata_defs":
            for m in node:
                if cmt(m, lines):
                    continue
                emit(lines, metadata_line(m), trail_comments(m))
        elif tag == "uselistorders":
            for u in node:
                if cmt(u, lines):
                    continue
                emit(lines, uselistorder(u), trail_comments(u))
        elif tag in ("unparsed", "summary"):
            # Module-level unparsed lines (section 18.1) and module summary entries
            # (chapter 17) are kept verbatim.
            for l in node:
                if cmt(l, lines):
                    continue
                lines.append(text(l))
        else:
            raise ReverseError(f"unknown top-level element <{tag}>")
    for u in root.iter("unparsed"):
        if u.getparent() is not root:
            lost += 1
    return "\n".join(lines) + "\n", lost


# Exit codes: 0 converted; 1 the XML is not well-formed or not LLVM-IRML
# that the converter understands; 2 any other error: the command line is
# wrong (argparse itself exits with 2), the input cannot be read, the
# output cannot be written, or the converter itself failed; 3 element-level
# <unparsed> fragments could not be restored (IMPL-xml2llvmir.md 1.3; the same
# numbering as llvmir2xml.py).
EXIT_OK, EXIT_INPUT_ERROR, EXIT_OTHER_ERROR, EXIT_UNRESTORED = 0, 1, 2, 3


def output_path(input_path, output, ext):
    """The file to write, or None for stdout: `-o PATH` as given, `-o -` or
    an input read from stdin (`-`) -> stdout, otherwise the input path with
    its extension replaced by `ext` (`a/b.xml` -> `a/b.ll`).  The derived
    path must not be the input itself (the same rule as llvmir2xml.py)."""
    if output == "-" or (output is None and input_path == "-"):
        return None
    if output is not None:
        return output
    derived = os.path.splitext(input_path)[0] + ext
    if os.path.exists(derived) and os.path.samefile(derived, input_path):
        raise ValueError(f"the default output path is the input itself: "
                         f"{derived} (use -o)")
    return derived


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description="Convert LLVM-IRML XML back to .ll.")
    ap.add_argument("input", help="path to an LLVM-IRML XML file, or - for stdin")
    ap.add_argument("-o", "--output",
                    help="output path (default: the input path with its "
                         "extension replaced by .ll; - for stdout)")
    args = ap.parse_args(argv)
    try:
        try:
            tree = etree.parse(sys.stdin.buffer if args.input == "-" else args.input)
            ll, lost = convert(tree.getroot())
        except (ReverseError, etree.XMLSyntaxError, IndexError,
                AttributeError, TypeError) as exc:
            print(f"error: {exc}", file=sys.stderr)
            return EXIT_INPUT_ERROR
        output = output_path(args.input, args.output, ".ll")
        if output is None:
            sys.stdout.write(ll)
        else:
            with open(output, "w", encoding="utf-8") as fh:
                fh.write(ll)
    except Exception as exc:   # noqa: BLE001 -- reported as exit code 2
        print(f"error: {type(exc).__name__}: {exc}", file=sys.stderr)
        return EXIT_OTHER_ERROR
    if lost:
        print(f"warning: {lost} element-level <unparsed> fragment(s) could "
              f"not be restored", file=sys.stderr)
        return EXIT_UNRESTORED
    return EXIT_OK


if __name__ == "__main__":
    raise SystemExit(main())
