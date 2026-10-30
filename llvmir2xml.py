#!/usr/bin/env python3
"""
llvmir2xml.py -- Convert textual LLVM IR (.ll) into LLVM-IRML XML using lxml.

Pure Python: no llvmlite, no LLVM toolchain, no third-party deps except lxml.

Usage
-----
    python3 llvmir2xml.py input.ll -o output.xml
    cat input.ll | python3 llvmir2xml.py -

As a library
------------
    from llvmir2xml import irml_parse_module, xml_to_string
    root = irml_parse_module(open("input.ll").read())
    print(xml_to_string(root))

Schema conventions
------------------
* The opcode is the element name; operands are child elements, not attributes.
* <type> always holds the type token written immediately after the opcode
  (result type for load/call, value type for store, source type for casts).
* Valueless keywords become empty elements: <noundef/>, <nsw/>, <dso_local/>.
* Named types are resolved: %class.bm2 = type { [512 x double] } contributes
  <class><bm2/><type><double/></type></class>, and an `alloca %class.bm2`
  reports <len>512</len>.
* Basic-block boundaries appear as <label> markers inside <body>, so a
  single-block function's body is a flat instruction list.
"""

from __future__ import annotations

import argparse
import re
import sys

from lxml import etree

# ---------------------------------------------------------------------------
# lexical helpers
# ---------------------------------------------------------------------------

OPEN_BRACKETS = "([{<"
CLOSE_BRACKETS = ")]}>"

PRIMITIVE_TYPE_RE = re.compile(
    r"(?:void|i\d+|half|bfloat|float|double|fp128|x86_fp80|x86_mmx|x86_amx|"
    r"ppc_fp128|label|metadata|token|ptr|opaque)\b"
)

LOCAL_RE = r'(?:%[-a-zA-Z0-9_.$]+|%"[^"]*")'
GLOBAL_RE = r'(?:@[-a-zA-Z0-9_.$]+|@"[^"]*")'
META_RE = r'(?:![-a-zA-Z0-9_.$]+|!"[^"]*")'
# The same three, compiled once for the places that match them most often.
LOCAL_PAT = re.compile(LOCAL_RE)
GLOBAL_DEF_RE = re.compile(rf"\s*({GLOBAL_RE})\s*=")
IDENT_RE = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
LOWER_WORD_RE = re.compile(r"([a-z_][a-z_0-9]*)")
TARGET_TYPE_RE = re.compile(r"target\s*\(")
EMPTY_ARRAY_RE = re.compile(r"\[\s*\]")
EMPTY_STRUCT_RE = re.compile(r"<?\{\s*\}>?")
SPLAT_RE = re.compile(r"splat\s*\((.*)\)$", re.S)
CONSTEXPR_OP_RE = re.compile(r"([a-z]+)(?![-A-Za-z0-9_.$])")
MD_STORAGE_WORD_RE = re.compile(r"([A-Za-z_][A-Za-z0-9_]*)\s*(?=!)")
MD_NODE_START_RE = re.compile(r"!([A-Za-z_][A-Za-z0-9_]*)\s*\(")

CALL_PREFIXES = {"tail", "musttail", "notail"}

INSTR_FLAGS = {
    "nuw", "nsw", "exact", "inbounds", "inrange", "volatile", "atomic",
    "weak", "fast", "nnan", "ninf", "nsz", "arcp", "contract", "afn",
    "reassoc", "disjoint", "nneg", "samesign", "nusw", "inalloca",
    "swifterror",
}

LINKAGE_KEYWORDS = {
    "private", "internal", "available_externally", "linkonce", "weak",
    "common", "appending", "extern_weak", "linkonce_odr", "weak_odr",
    "external", "dso_local", "dso_preemptable", "default", "hidden",
    "protected", "dllimport", "dllexport", "thread_local", "unnamed_addr",
    "local_unnamed_addr", "externally_initialized",
}

CCONV_KEYWORDS = {
    # generic
    "ccc", "fastcc", "coldcc", "anyregcc", "preserve_mostcc",
    "preserve_allcc", "preserve_nonecc", "cxx_fast_tlscc", "tailcc",
    "swiftcc", "swifttailcc", "cfguard_checkcc", "ghccc", "graalcc",
    # x86
    "x86_stdcallcc", "x86_fastcallcc", "x86_thiscallcc", "x86_vectorcallcc",
    "x86_regcallcc", "x86_intrcc", "x86_64_sysvcc", "win64cc",
    "intel_ocl_bicc",
    # ARM / AArch64
    "arm_apcscc", "arm_aapcscc", "arm_aapcs_vfpcc", "aarch64_vector_pcs",
    "aarch64_sve_vector_pcs", "aarch64_sme_preservemost_from_x0",
    "aarch64_sme_preservemost_from_x2",
    # GPU / accelerators
    "ptx_kernel", "ptx_device", "spir_kernel", "spir_func",
    "amdgpu_kernel", "amdgpu_vs", "amdgpu_ls", "amdgpu_hs", "amdgpu_es",
    "amdgpu_gs", "amdgpu_ps", "amdgpu_cs", "amdgpu_gfx", "amdgpu_cs_chain",
    "amdgpu_cs_chain_preserve",
    # HHVM (printed by the 18.1.3 AsmWriter)
    "hhvmcc", "hhvm_ccc",
    # other targets
    "msp430_intrcc", "avr_intrcc", "avr_signalcc",
    "m68k_rtdcc",
}

PARAM_ATTR_KEYWORDS = {
    "zeroext", "signext", "inreg", "byval", "byref", "preallocated",
    "inalloca", "sret", "elementtype", "align", "noalias", "nocapture",
    "nofree", "nest", "returned", "nonnull", "dereferenceable",
    "dereferenceable_or_null", "swiftself", "swiftasync", "swifterror",
    "immarg", "noundef", "nofpclass", "alignstack", "allocalign",
    "allocptr", "readnone", "readonly", "writeonly", "writable",
    "dead_on_unwind",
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

TERMINATORS = {
    "ret", "br", "switch", "indirectbr", "invoke", "callbr", "resume",
    "catchswitch", "catchret", "cleanupret", "unreachable",
}

MEMORY_OPS = {"alloca", "load", "store", "fence", "cmpxchg", "atomicrmw",
              "getelementptr"}

OTHER_OPS = {
    "icmp", "fcmp", "phi", "select", "call", "va_arg", "landingpad",
    "catchpad", "cleanuppad", "extractelement", "insertelement",
    "shufflevector", "extractvalue", "insertvalue", "freeze", "fneg",
}

KNOWN_OPCODES = (BINARY_OPS | CAST_OPS | TERMINATORS | MEMORY_OPS
                 | OTHER_OPS | CALL_PREFIXES)

ATOMIC_ORDERINGS = {"unordered", "monotonic", "acquire", "release",
                    "acq_rel", "seq_cst"}

# Instructions whose grammar reaches LLParser::parseFnAttributeValuePairs,
# i.e. the only instructions that can carry `#N` attribute-group references.
# These get an <attrs> container even when it is empty; no other instruction
# gets one.
ATTRS_CARRIERS = {"call", "invoke", "callbr"}


def skip_string(s: str, i: int) -> int:
    # LLLexer::ReadString: a string ends at the first '"'; a backslash
    # does not escape it (escapes are \\ and \XX, decoded afterwards).
    i += 1
    while i < len(s):
        if s[i] == '"':
            return i + 1
        i += 1
    return i


def strip_comment(line: str) -> tuple[str, str]:
    """Split a line into (code, comment) honouring string literals."""
    if ";" not in line:
        return line, ""
    if '"' not in line:
        i = line.index(";")
        return line[:i], line[i + 1:]
    i = 0
    while i < len(line):
        c = line[i]
        if c == '"':
            i = skip_string(line, i)
            continue
        if c == ";":
            return line[:i], line[i + 1:]
        i += 1
    return line, ""


def match_bracket(s: str, i: int) -> int:
    opener = s[i]
    closer = CLOSE_BRACKETS[OPEN_BRACKETS.index(opener)]
    depth = 0
    while i < len(s):
        c = s[i]
        if c == '"':
            i = skip_string(s, i)
            continue
        if c == opener:
            depth += 1
        elif c == closer:
            depth -= 1
            if depth == 0:
                return i + 1
        i += 1
    return i


def split_top_level(s: str, sep: str = ",") -> list[str]:
    parts: list[str] = []
    buf: list[str] = []
    depth = 0
    i = 0
    while i < len(s):
        c = s[i]
        if c == '"':
            j = skip_string(s, i)
            buf.append(s[i:j])
            i = j
            continue
        if c in OPEN_BRACKETS:
            depth += 1
        elif c in CLOSE_BRACKETS:
            depth -= 1
        if c == sep and depth == 0:
            parts.append("".join(buf).strip())
            buf = []
        else:
            buf.append(c)
        i += 1
    tail = "".join(buf).strip()
    if tail or parts:
        parts.append(tail)
    return parts


def top_level_paren_spans(s: str) -> list[tuple[int, int]]:
    """(start, end) of every `( ... )` group not nested in `[ ]` or `{ }`.

    Operand bundles `[ "tag"(...) ]` and aggregate constants contain their
    own parentheses; those must not be mistaken for a call's argument list.
    """
    spans = []
    i = 0
    while i < len(s):
        c = s[i]
        if c == '"':
            i = skip_string(s, i)
            continue
        if c in "[{":
            i = match_bracket(s, i)
            continue
        if c == "(":
            j = match_bracket(s, i)
            spans.append((i, j))
            i = j
            continue
        i += 1
    return spans


def bracket_delta(code: str) -> int:
    depth = 0
    i = 0
    while i < len(code):
        c = code[i]
        if c == '"':
            i = skip_string(code, i)
            continue
        if c in "([{":
            depth += 1
        elif c in ")]}":
            depth -= 1
        i += 1
    return depth


def _is_name_char(c: str) -> bool:
    """A character that can be part of a keyword or name (isLabelChar)."""
    return c.isalnum() or c in "-$._"


def find_top_level_word(s: str, word: str) -> int:
    """Index of the last `word` standing alone outside brackets and strings,
    or -1."""
    found = -1
    depth = 0
    i = 0
    n = len(word)
    while i < len(s):
        c = s[i]
        if c == '"':
            i = skip_string(s, i)
            continue
        if c in OPEN_BRACKETS:
            depth += 1
        elif c in CLOSE_BRACKETS:
            depth -= 1
        elif (depth == 0 and s.startswith(word, i)
              # A whole token: the lexer ends a word at a character that
              # cannot be in it, so `)to i64` holds the word `to` too.
              and (i == 0 or not (_is_name_char(s[i - 1])
                                  or s[i - 1] in '%@!#^"'))
              and (i + n == len(s) or not _is_name_char(s[i + n]))):
            found = i
        i += 1
    return found


def read_type(s: str, i: int = 0) -> tuple[str | None, int]:
    """Read one LLVM type starting at s[i]. Returns (type_text, next_index)."""
    n = len(s)
    while i < n and s[i].isspace():
        i += 1
    if i >= n:
        return None, i
    start = i
    c = s[i]

    if c in "{[<":
        i = match_bracket(s, i)
    elif c == "%":
        m = LOCAL_PAT.match(s, i)
        if not m:
            return None, start
        i = m.end()
    elif TARGET_TYPE_RE.match(s, i):
        # Target extension type: `target("name", <types>, <ints>)`
        i = match_bracket(s, s.index("(", i))
    else:
        m = PRIMITIVE_TYPE_RE.match(s, i)
        if not m:
            return None, start
        i = m.end()

    while True:
        j = i
        while j < n and s[j].isspace():
            j += 1
        if j < n and s[j] == "*":
            i = j + 1
            continue
        if s.startswith("addrspace", j):
            k = j + len("addrspace")
            while k < n and s[k].isspace():
                k += 1
            if k < n and s[k] == "(":
                close = match_bracket(s, k)
                k = close
                while k < n and s[k].isspace():
                    k += 1
                if k < n and s[k] == "*":
                    # Typed pointer: `i32 addrspace(1)*`
                    i = k + 1
                    continue
                if s[start:i].strip() == "ptr":
                    # Opaque pointer (LLVM 17+): `ptr addrspace(1)`
                    i = close
                    continue
        if j < n and s[j] == "(":
            k = match_bracket(s, j)
            m = k
            while m < n and s[m].isspace():
                m += 1
            if m < n and (s[m] == "*" or s.startswith("addrspace", m)):
                i = k
                continue
        break
    return s[start:i].strip(), i


STRING_ATTR = "string_attr"
STRING_ATTR_RE = re.compile(
    r'^"([^"]*)"(?:\s*=\s*"([^"]*)")?')


def strip_param_attributes(text: str) -> tuple[list[tuple[str, object]], str]:
    """Peel leading parameter attributes off `noundef align 8 %p`.

    String attributes (`"foo"`, `"k"="v"`) are returned as
    (STRING_ATTR, (key, value-or-None)); 18.1 prints them after the other
    attributes of an argument or return value.
    """
    attrs: list[tuple[str, object]] = []
    text = text.strip()
    while True:
        m = STRING_ATTR_RE.match(text)
        if m:
            attrs.append((STRING_ATTR, (m.group(1), m.group(2))))
            text = text[m.end():].lstrip()
            continue
        m = LOWER_WORD_RE.match(text)
        if not m or m.group(1) not in PARAM_ATTR_KEYWORDS:
            break
        word = m.group(1)
        rest = text[m.end():]
        lead = len(rest) - len(rest.lstrip())
        if rest.lstrip().startswith("("):
            j = match_bracket(rest, lead)
            attrs.append((word, rest[lead + 1:j - 1].strip()))
            text = rest[j:].lstrip()
            continue
        m2 = re.match(r"^\s+(\d+)", rest)
        if word in ("align", "alignstack", "dereferenceable",
                    "dereferenceable_or_null") and m2:
            attrs.append((word, m2.group(1)))
            text = rest[m2.end():].lstrip()
            continue
        attrs.append((word, ""))
        text = rest.lstrip()
    return attrs, text


# ---------------------------------------------------------------------------
# named-type resolution
# ---------------------------------------------------------------------------

# An element count is an unsigned integer literal: decimal, or hexadecimal
# written `u0x...` (LangRef "Integer constants"; parseArrayVectorType).  It is
# kept as written (14.6 節).
LEN_LITERAL = r"(?:\d+|u0x[0-9A-Fa-f]+)"
ARRAY_RE = re.compile(r"^[\[<]\s*(" + LEN_LITERAL + r")\s*x\s*(.*?)\s*[\]>]$", re.S)
ARRAY_ONLY_RE = re.compile(r"^\[\s*(" + LEN_LITERAL + r")\s*x\s*(.*?)\s*\]$", re.S)
VECTOR_RE = re.compile(
    r"^<\s*(?P<vscale>vscale\s+x\s+)?(?P<len>" + LEN_LITERAL
    + r")\s*x\s*(?P<elem>.*?)\s*>$", re.S)


# An integer literal: decimal, or hexadecimal `u0x...` / `s0x...`
# (LangRef "Integer constants").
INT_LITERAL_RE = re.compile(r"[-+]?\d+|[us]0x[0-9A-Fa-f]+")


class WrittenInt(int):
    """An element count: its value for arithmetic, its text as written."""

    def __new__(cls, text: str):
        value = int(text.removeprefix("u0x"), 16) if text.startswith("u0x") else int(text)
        obj = super().__new__(cls, value)
        obj.text = text
        return obj

    def __str__(self) -> str:
        return self.text


def struct_fields(type_text: str) -> list[str] | None:
    """Field list of a struct type, or None if this is not a struct."""
    t = (type_text or "").strip()
    if t.startswith("<{") and t.endswith("}>"):
        t = t.removeprefix("<").removesuffix(">").strip()
    if not (t.startswith("{") and t.endswith("}")):
        return None
    return [f for f in split_top_level(t.removeprefix("{").removesuffix("}")) if f]


class IRMLError(Exception):
    """Input that this converter rejects outright (conversion is aborted)."""


class TypeTable:
    """Resolves named struct types down to (scalar element type, count)."""

    def __init__(self) -> None:
        self.defs: dict[str, str] = {}

    def add(self, name: str, definition: str) -> None:
        self.defs[name.strip()] = definition.strip()

    def is_packed(self, name: str) -> bool:
        """True if `name` is defined as a packed struct `<{ ... }>`."""
        body = self.defs.get((name or "").strip())
        return body is not None and body.startswith("<{")

    def peel(self, type_text: str | None) -> tuple[list[int], str]:
        """Strip array dimensions down to the core type.

        Only array dimensions are stripped.  Named types are kept as written
        (they are rendered as `<structure>%name</structure>`), and structs are
        never entered, whatever their number of fields: `[2 x %class.bm1]`
        yields ([2], "%class.bm1").
        """
        t = (type_text or "").strip()
        dims: list[int] = []
        for _ in range(64):
            m = ARRAY_ONLY_RE.match(t)
            if m:
                dims.append(WrittenInt(m.group(1)))
                t = m.group(2).strip()
                continue
            break
        return dims, t

    def dimension_steps(self, type_text: str | None
                        ) -> tuple[list[tuple[int, str]], str]:
        """Peel dimensions, keeping the element type left at each step.

        `[10 x [6 x double]]` -> ([(10, "[6 x double]"), (6, "double")],
        "double").  Nothing is multiplied together.
        """
        t = (type_text or "").strip()
        steps: list[tuple[int, str]] = []
        for _ in range(64):
            # Only array dimensions `[N x T]` are peeled.  Vectors, structs
            # and named types are element types, as in peel() (7.1).
            m = ARRAY_ONLY_RE.match(t)
            if m:
                inner = m.group(2).strip()
                steps.append((WrittenInt(m.group(1)), inner))
                t = inner
                continue
            break
        return steps, t




# ---------------------------------------------------------------------------
# XML helpers
# ---------------------------------------------------------------------------

TAG_SAFE_RE = re.compile(r"[^A-Za-z0-9_.\-]")


def sanitize_tag(name: str) -> str:
    tag = TAG_SAFE_RE.sub("_", name.strip())
    if not tag or not (tag[0].isascii() and (tag[0].isalpha() or tag[0] == "_")):
        tag = "_" + tag
    return tag


def el(parent: etree._Element, tag: str, text=None) -> etree._Element:
    node = etree.SubElement(parent, sanitize_tag(tag))
    if text is not None and str(text) != "":
        node.text = str(text)
    return node


# ---------------------------------------------------------------------------
# attributes whose argument is decomposed (6.3 節、6.4 節、13 章)
# ---------------------------------------------------------------------------

# Attributes that take one type (`byval(<ty>)`; Attributes.td TypeAttr,
# LLParser::parseRequiredTypeAttr).
TYPE_ATTRS = {"byval", "byref", "elementtype", "inalloca", "preallocated",
              "sret"}
MEMORY_LOCATIONS = ("argmem", "inaccessiblemem")
MOD_REF_KINDS = ("none", "read", "write", "readwrite")
# The FPClassTest names the printer uses with their bits
# (FloatingPointMode.h), in its order (FloatingPointMode.cpp NoFPClassName).
FP_CLASS_NAMES = [
    ("all", 0x3FF), ("nan", 0x3), ("snan", 0x1), ("qnan", 0x2),
    ("inf", 0x204), ("ninf", 0x4), ("pinf", 0x200), ("zero", 0x60),
    ("nzero", 0x20), ("pzero", 0x40), ("sub", 0x90), ("nsub", 0x10),
    ("psub", 0x80), ("norm", 0x108), ("nnorm", 0x8), ("pnorm", 0x100)]
# allockind words in the printer's order (Attribute::getAsString).
ALLOC_KINDS = ("alloc", "realloc", "free", "uninitialized", "zeroed",
               "aligned")
STRUCTURED_ATTRS = TYPE_ATTRS | {"memory", "nofpclass", "allocsize",
                                 "vscale_range", "allockind"}
_TABLE: "TypeTable | None" = None


def _uint(text: str, what: str) -> str:
    t = text.strip()
    if not re.fullmatch(r"\d+", t):
        raise IRMLError(f"{what}: expected an unsigned integer, got {t!r}")
    return str(int(t))


def attr_element(name: str, content: str | None,
                 table: "TypeTable | None" = None) -> etree._Element:
    """An attribute as an element.  The argument of the attributes in
    STRUCTURED_ATTRS is decomposed, written as the IR printer writes it
    (one representation for one meaning); any other argument is the text
    of the element (`uwtable(sync)` -> `<uwtable>sync</uwtable>`)."""
    node = etree.Element(sanitize_tag(name))
    c = (content or "").strip()
    if name not in STRUCTURED_ATTRS or not c:
        node.text = c or None
        return node
    if name in TYPE_ATTRS:
        # 7.10 節: the type in a <type> inside the element.  A function type
        # (`elementtype(void ())`) is a <function>, as for an alias (11 章).
        tbl = table or _TABLE or TypeTable()
        ret, pos = read_type(c)
        rest = c[pos:].strip() if ret else ""
        if rest.startswith("(") and match_bracket(rest, 0) == len(rest):
            render_value_type(etree.SubElement(node, "type"), c, tbl)
        else:
            describe_type(node, c, tbl)
    elif name == "memory":
        # LLParser::parseMemoryAttr; LangRef "memory(...)".  All three
        # locations are written out.
        modes = {"default": "none", "argmem": "none", "inaccessiblemem": "none"}
        seen_loc = False
        for item in split_top_level(c):
            item = item.strip()
            m = re.fullmatch(r"(?:(argmem|inaccessiblemem)\s*:\s*)?(\w+)", item)
            if not m or m.group(2) not in MOD_REF_KINDS:
                raise IRMLError(f"invalid memory attribute: memory({c})")
            if m.group(1):
                modes[m.group(1)] = m.group(2)
                seen_loc = True
            else:
                if seen_loc:
                    raise IRMLError("memory: the default access kind must "
                                    f"be specified first: memory({c})")
                modes = dict.fromkeys(modes, m.group(2))
        for key in ("default",) + MEMORY_LOCATIONS:
            el(node, key, modes[key])
    elif name == "nofpclass":
        # LLParser::parseNoFPClassAttr; printed by operator<<(FPClassTest).
        words = c.split()
        if len(words) == 1 and words[0].isdigit():
            mask = int(words[0])
            if mask == 0 or mask & ~0x3FF:
                raise IRMLError(f"invalid mask value for nofpclass: {c}")
        else:
            mask = 0
            names = dict(FP_CLASS_NAMES)
            for w in words:
                if w not in names:
                    raise IRMLError(f"unknown nofpclass test: {w}")
                mask |= names[w]
        for fname, bits in FP_CLASS_NAMES:
            if mask & bits == bits:
                etree.SubElement(node, fname)
                mask &= ~bits
    elif name == "allocsize":
        parts = split_top_level(c)
        if not 1 <= len(parts) <= 2:
            raise IRMLError(f"invalid allocsize: allocsize({c})")
        el(node, "elem_size", _uint(parts[0], "allocsize"))
        if len(parts) == 2:
            el(node, "num_elems", _uint(parts[1], "allocsize"))
    elif name == "vscale_range":
        parts = split_top_level(c)
        if not 1 <= len(parts) <= 2:
            raise IRMLError(f"invalid vscale_range: vscale_range({c})")
        lo = _uint(parts[0], "vscale_range")
        el(node, "min", lo)
        # vscale_range(N) is vscale_range(N,N); 0 means no upper bound.
        el(node, "max", _uint(parts[1], "vscale_range") if len(parts) == 2 else lo)
    elif name == "allockind":
        m = re.fullmatch(r'"([^"]*)"', c)
        if not m:
            raise IRMLError(f"expected allockind value: allockind({c})")
        kinds = m.group(1).split(",")
        for k in kinds:
            if k not in ALLOC_KINDS:
                raise IRMLError(f"unknown allockind {k}")
        for k in ALLOC_KINDS:
            if k in kinds:
                etree.SubElement(node, k)
    if name not in TYPE_ATTRS:
        # The argument as written is represented by the children (possibly
        # in another form), for the residual check.
        node.set(IMPLIED_ATTR, c)
    return node


def emit_param_attrs(parent: etree._Element,
                     attrs: list[tuple[str, object]]) -> None:
    for name, value in attrs:
        if name == STRING_ATTR:
            emit_string_attr(parent, *value)
        else:
            parent.append(attr_element(name, value or None))


# Function attributes of older LLVM that the 18.1 IR parser accepts and
# upgrades to memory(...) (upgradeMemoryAttr).
LEGACY_FN_ATTRS = {"readnone", "readonly", "writeonly", "argmemonly",
                   "inaccessiblememonly", "inaccessiblemem_or_argmemonly"}


def inline_fn_attrs(text: str) -> tuple[list[str], str]:
    """Function attributes written after a call's argument list (LangRef
    `[fn attrs]`): attribute group references `#N`, valueless function
    attributes (`nounwind`), attributes with an argument list
    (`memory(none)`) and string attributes (`"a"="b"`), in any order.

    Returns the `#N` references and the rest of `text`; the other
    attributes are skipped, to be reported by the residual check
    (10.7 節).  Stops at the first thing that is none of these (an operand
    bundle `[`, `to label`, ...)."""
    groups: list[str] = []
    i = 0
    while True:
        i = _skip_ws(text, i)
        if i >= len(text):
            break
        m = re.compile(r"#\d+").match(text, i)
        if m:
            groups.append(m.group(0))
            i = m.end()
            continue
        # Function attributes written directly (not as `#N`) are not printed
        # by the 18.1 IR printer, which always writes `#N` (printInstruction).
        # No element: they are skipped here and the residual check reports
        # them in <unparsed> (6.3 節、10.7 節、14 章).
        if text[i] == '"':
            m = ATTR_STRING_RE.match(text, i)
            if not m:
                break
            i = m.end()
            continue
        m = WORD_AT_RE.match(text, i)
        if not m or m.group(0) not in (FN_ATTR_KEYWORDS | LEGACY_FN_ATTRS):
            break
        j = m.end()
        k = _skip_ws(text, j)
        if k < len(text) and text[k] == "(":
            i = match_bracket(text, k)
        else:
            i = j
    return groups, text[i:].strip()


def emit_string_attr(parent: etree._Element, key: str,
                     value: str | None) -> etree._Element:
    """`"key"="value"` -> `<string_attr><key>key</key><value>value</value>
    </string_attr>`; `"key"` alone has no `<value>` (13 章)."""
    attr = etree.SubElement(parent, "string_attr")
    etree.SubElement(attr, "key").text = key or None
    if value is not None:
        etree.SubElement(attr, "value").text = value or None
    return attr


def emit_metadata(parent: etree._Element,
                  items: list[tuple[str, str]]) -> etree._Element:
    node = etree.SubElement(parent, "metadata")
    for name, value in items:
        data = etree.SubElement(node, "data")
        el(data, "name", name)
        el(data, "value", value)
    return node


def emit_attrs(parent: etree._Element, groups: list[str]) -> etree._Element:
    node = etree.SubElement(parent, "attrs")
    for g in groups:
        el(node, "attribute", g)
    return node


def emit_len_info(node: etree._Element, type_text: str | None,
                  table: TypeTable,
                  leading: int | None = None) -> etree._Element:
    """Emit `<len_info>` holding one `<len>` per dimension.

    The element type is emitted by the caller as a sibling of `<len_info>`,
    never inside it.
    """
    steps, _ = table.dimension_steps(type_text)
    counts = [n for n, _ in steps]
    if leading is not None:
        counts.insert(0, leading)
    if not counts:
        counts = [1]
    len_info = etree.SubElement(node, "len_info")
    for count in counts:
        el(len_info, "len", count)
    return len_info


PTR_ADDRSPACE_RE = re.compile(r"^ptr\s+addrspace\s*\(\s*(\d+)\s*\)$")


TARGET_EXT_RE = re.compile(r"^target\s*\((?P<inner>.*)\)$", re.S)


def emit_target_ext(parent: etree._Element, text: str,
                    table: "TypeTable | None") -> etree._Element:
    """A target extension type `target("name", T..., N...)` as
    `<target_ext><name/>[<type_params/>][<int_params/>]</target_ext>`.

    Type parameters are core-type elements; each integer parameter is an
    `<int>` in `<int_params>`.  A parameter that is neither a whole type nor
    an unsigned integer, or a type parameter after an integer one, is
    rejected as LLVM 18.1 rejects it (14.5).
    """
    inner = TARGET_EXT_RE.match(text).group("inner")
    parts = split_top_level(inner)
    name = parts[0].strip() if parts else ""
    if not (len(name) >= 2 and name.startswith('"') and name.endswith('"')
            and skip_string(name, 0) == len(name)):
        raise IRMLError(f"target extension type without a quoted name: {text}")
    node = etree.SubElement(parent, "target_ext")
    el(node, "name", name.removeprefix('"').removesuffix('"'))
    types: list[str] = []
    ints: list[str] = []
    for p in (q.strip() for q in parts[1:]):
        if re.fullmatch(r"\d+", p):
            ints.append(p)
            continue
        if ints:
            raise IRMLError(
                f"type parameter after an integer parameter in {text}")
        t, end = read_type(p)
        if t is None or p[end:].strip():
            raise IRMLError(
                f"target extension type parameter is not a type: {p} in {text}")
        types.append(p)
    if types:
        holder = etree.SubElement(node, "type_params")
        for t in types:
            render_type(holder, t, table or TypeTable())
    if ints:
        holder = etree.SubElement(node, "int_params")
        for n in ints:
            el(holder, "int", n)
    return node


def emit_scalar_type(parent: etree._Element, text: str | None,
                     tag: str = "type",
                     table: "TypeTable | None" = None) -> etree._Element:
    """A scalar type as text: `<type>i32</type>`.

    A pointer in a non-default address space is split into the pointer type
    and `<addrspace>` next to it: `ptr addrspace(1)` ->
    `<type>ptr</type><addrspace>1</addrspace>`.  A target extension type is
    described by `<target_ext>` inside the `<type>` (7.3).
    """
    t = (text or "").strip()
    m = PTR_ADDRSPACE_RE.match(t)
    if m:
        node = el(parent, tag, "ptr")
        el(parent, "addrspace", m.group(1))
        return node
    if TARGET_EXT_RE.match(t):
        node = etree.SubElement(parent, tag)
        emit_target_ext(node, t, table)
        return node
    return el(parent, tag, t or None)


def is_aggregate_type(text: str | None) -> bool:
    """True for an array, vector, literal struct or named (struct) type."""
    t = (text or "").strip()
    return bool(ARRAY_ONLY_RE.match(t) or VECTOR_RE.match(t)
                or struct_fields(t) is not None
                or LOCAL_PAT.fullmatch(t))


def describe_type(parent: etree._Element, type_text: str | None,
                  table: "TypeTable", tag: str = "type") -> etree._Element:
    """A type in a `<type>` slot (rule of 7.2, applied everywhere).

    A scalar is the text itself (`<type>i32</type>`, with `<addrspace>`
    beside it for `ptr addrspace(N)`); any other type is described by its
    core-type element inside `<type>`.
    """
    t = (type_text or "").strip()
    if not is_aggregate_type(t):
        return emit_scalar_type(parent, t, tag, table)
    holder = etree.SubElement(parent, tag)
    render_type(holder, t, table)
    return holder


def _element_type(parent: etree._Element, core: str | None,
                  fallback: str | None, table: "TypeTable") -> etree._Element:
    """The element type that follows a `<len_info>`, always as `<type>`.

    A scalar is the text itself (`<type>double</type>`); any other element
    type is described by its core-type element inside `<type>`, e.g.
    `<type><vector>..</vector></type>` or
    `<type><structure><type>%struct.P</type></structure></type>`.
    """
    if not is_aggregate_type(core):
        return emit_scalar_type(parent, core or fallback, table=table)
    holder = etree.SubElement(parent, "type")
    _render_core(holder, core, fallback, table, wrap_scalar=False)
    return holder


def _render_core(parent: etree._Element, core: str, fallback: str | None,
                 table: TypeTable, wrap_scalar: bool) -> etree._Element:
    """Emit the core-type element: <var>, <vector> or <structure>.

    `wrap_scalar` is true only when this description is the whole type, so a
    scalar there becomes `<var><type>..</type></var>`.  Nested inside an
    `<array>` or `<structure>`, a scalar is a bare `<type>` instead.
    """
    vector = VECTOR_RE.match(core)
    fields = struct_fields(core)

    if vector:
        node = etree.SubElement(parent, "vector")
        length = el(node, "len", vector.group("len"))
        if vector.group("vscale"):
            # <vscale x 4 x i32>: the element count is 4 x vscale, fixed only
            # at run time, so the literal 4 is marked like a dynamic length.
            length.set("vscale", "true")
        _, element = table.peel(vector.group("elem"))
        emit_scalar_type(node, element or vector.group("elem"), table=table)
        return node
    if (core or "").startswith("%"):
        # A named type is kept as written, as <structure><type>%name</type>
        # </structure>; its body is in <ident_struct>.  Being an element (not
        # text), it leaves room for a global's initializer beside it.
        tag = "packed_structure" if table.is_packed(core) else "structure"
        node = etree.SubElement(parent, tag)
        el(node, "type", core)
        return node
    if fields is not None:
        # A packed struct `<{ ... }>` has a different layout from `{ ... }`
        # (no padding, 1-byte alignment), so it gets its own core element,
        # just as a vector does.
        packed = (core or "").strip().startswith("<{")
        node = etree.SubElement(parent,
                                "packed_structure" if packed else "structure")
        for field in fields:
            render_type(node, field, table)
        return node
    if wrap_scalar:
        node = etree.SubElement(parent, "var")
        emit_scalar_type(node, core or fallback, table=table)
        return node
    return emit_scalar_type(parent, core or fallback, table=table)


def render_type(parent: etree._Element, type_text: str | None,
                table: TypeTable, leading: str | int | None = None,
                leading_type: str | None = None,
                initializer: str | None = None,
                top: bool = True,
                implied: list[str] | None = None) -> etree._Element:
    """Describe a type as exactly one core-type element.

    * scalar   -> `<var><type>double</type></var>`
    * array    -> `<array><len_info><len>..</len>..</len_info>CORE</array>`
    * vector   -> `<vector><len>4</len><type>float</type></vector>`
    * struct   -> `<structure>` with one core-type element per field

    `<var>` marks a type that is a bare scalar, including a struct member;
    only the element type inside `<array>` is written as a plain `<type>`.

    `<var>` appears only when the whole type is a scalar.  A scalar nested
    inside `<array>` or `<structure>` is written as a bare `<type>`.

    `leading` is an extra outermost dimension (the element-count operand of
    `alloca`); it may be a constant or an expression and is written as `<len>`
    either way.  A length that is not an integer literal is marked with
    `dynamic="true"`.  `initializer` is placed inside the returned element.
    """
    dims, core = table.peel(type_text)
    lens: list[str | int] = list(dims)
    if leading is not None:
        lens.insert(0, leading)

    if lens:
        node = etree.SubElement(parent, "array")
        len_info = etree.SubElement(node, "len_info")
        for index, length in enumerate(lens):
            node_len = el(len_info, "len", length)
            if index == 0 and leading is not None and leading_type:
                # The element-count operand of alloca carries its own type.
                node_len.set("type", leading_type)
            if not INT_LITERAL_RE.fullmatch(str(length).strip()):
                node_len.set("dynamic", "true")
                if index == 0 and leading is not None:
                    # The element-count operand of alloca is a value like
                    # any other operand (9.5 節): a constant expression is
                    # its element, e.g. <len dynamic="true"><ptrtoint>..</len>.
                    node_len.text = None
                    fill_value(node_len, leading_type, str(length), table)
        _element_type(node, core, type_text, table)
    else:
        node = _render_core(parent, core, type_text, table, wrap_scalar=top)

    if initializer is not None:
        _attach_initializer(node, initializer, table, implied,
                            None if lens else core)
    return node


CORE_TAGS = ("var", "array", "vector", "structure", "packed_structure")


def _struct_literal_items(text: str) -> list[str] | None:
    """Elements of a struct constant `{ T v, ... }` / `<{ T v, ... }>`."""
    t = text.strip()
    if t.startswith("<{") and t.endswith("}>"):
        inner = t.removeprefix("<{").removesuffix("}>")
    elif t.startswith("{") and t.endswith("}"):
        inner = t.removeprefix("{").removesuffix("}")
    else:
        return None
    return [item for item in split_top_level(inner) if item.strip()]


def _same_type(a: str | None, b: str | None) -> bool:
    """Compare two type texts, ignoring whitespace."""
    return re.sub(r"\s+", "", a or "") == re.sub(r"\s+", "", b or "")


def _check_struct_initializer(fields: list[str], packed: bool, init: str,
                              items: list[str], what: str) -> None:
    """The checks the 18.1.3 parser makes on a struct constant.

    Element count, packed'ness and every element type must match the struct
    type; otherwise the input is not valid IR and conversion is aborted.
    """
    if len(items) != len(fields):
        raise IRMLError(
            f"initializer for {what} has {len(items)} elements but the type "
            f"has {len(fields)}: {init}")
    if init.strip().startswith("<{") != packed:
        raise IRMLError(
            f"packed'ness of initializer and type {what} do not match: {init}")
    for index, (field, item) in enumerate(zip(fields, items)):
        itype, _ = read_type(item)
        if not _same_type(itype, field):
            raise IRMLError(
                f"element {index} of the initializer for {what} has type "
                f"{itype} but the member type is {field}: {init}")


def empty_aggregate(value: str) -> str:
    """An empty aggregate constant as LLVM 18.1 prints it (7.6 節): `[]`
    (an array of no elements) is printed `undef`, `{}` and `<{}>` (a struct
    of no members) `zeroinitializer`; the XML is that of the printed form."""
    v = value.strip()
    if EMPTY_ARRAY_RE.fullmatch(v):
        return "undef"
    if EMPTY_STRUCT_RE.fullmatch(v):
        return "zeroinitializer"
    return value


def _attach_initializer(node: etree._Element, init: str, table: TypeTable,
                        implied: list[str] | None,
                        type_text: str | None = None) -> None:
    """Put a global's initializer inside its core-type element.

    * `[ ... ]` on an array        -> `<value_info>` (11.1)
    * `{ ... }` on a struct        -> one value inside each member element
    * anything else                -> `<value>` as written

    A struct initializer is first checked against the struct type, as the
    18.1.3 parser does (element count, packed'ness, element types).

    For a named type (`<structure><type>%P</type>`) there are no member
    elements, so they are built from the initializer's own typed elements.
    For a literal struct the member elements already exist (from the type);
    since each element type has been checked to equal the member type, the
    copy written in the initializer is recorded in `implied` so the residual
    check does not report it.
    """
    init = empty_aggregate(init).strip()
    if not init:
        return
    items = (_struct_literal_items(init)
             if node.tag in ("structure", "packed_structure") else None)
    if items is not None:
        members = [child for child in node if child.tag in CORE_TAGS]
        named = node.find("type")
        if named is not None and not members:
            name = (named.text or "").strip()
            body = table.defs.get(name)
            fields = struct_fields(body) if body else None
            if fields is None:
                raise IRMLError(
                    f"struct initializer for {name}, whose definition is "
                    f"missing or opaque: {init}")
            _check_struct_initializer(fields, table.is_packed(name), init,
                                      items, name)
            for item in items:
                itype, ipos = read_type(item)
                render_type(node, itype, table,
                            initializer=item[ipos:].strip(), implied=implied)
            return
        fields = struct_fields(type_text) if type_text else None
        if fields is not None:
            _check_struct_initializer(
                fields, (type_text or "").strip().startswith("<{"), init,
                items, type_text.strip())
            for member, field, item in zip(members, fields, items):
                itype, ipos = read_type(item)
                if implied is not None and itype:
                    if "*" not in itype:
                        implied.append(itype)
                _attach_initializer(member, item[ipos:].strip(), table,
                                    implied, field)
            return
    if init.startswith("[") and init.endswith("]"):
        emit_value_info(node, init, table, implied)
        return
    if (node.tag == "vector" and init.startswith("<")
            and not init.startswith("<{") and init.endswith(">")):
        # A vector constant `<T a, T b, ...>`: one core-type element per
        # element, holding its value, as the innermost level of an array.
        value_info = etree.SubElement(node, "value_info")
        for item in split_top_level(init.removeprefix("<").removesuffix(">")):
            if item.strip():
                itype, ipos = read_type(item)
                render_type(value_info, itype, table,
                            initializer=item[ipos:].strip(), implied=implied)
        return
    fill_value(etree.SubElement(node, "value"), None, init, table)


# ---------------------------------------------------------------------------
# values: aggregate constants and constant expressions in a value slot
# ---------------------------------------------------------------------------

# Constant expressions the 18.1.3 parser accepts (LLParser::parseValID);
# every other opcode is rejected there as "no longer supported".
CONSTEXPR_OPS = {
    "getelementptr", "trunc", "bitcast", "addrspacecast", "inttoptr",
    "ptrtoint", "icmp", "fcmp", "add", "sub", "mul", "shl", "xor",
    "extractelement", "insertelement", "shufflevector",
}

# Attribute holding text that the source writes twice but the output shows
# once (the second operand type of a binary/compare constant expression).
# It feeds the residual check and is removed before serialization.
IMPLIED_ATTR = "irml-implied"


def _constexpr_parts(text: str) -> tuple[str, list[str], str] | None:
    """`op [words] ( inner )` -> (op, words, inner), or None."""
    t = text.strip()
    m = CONSTEXPR_OP_RE.match(t)
    if not m or m.group(1) not in CONSTEXPR_OPS:
        return None
    k = t.find("(", m.end())
    if k < 0:
        return None
    words = t[m.end():k].split()
    if not all(re.fullmatch(r"[a-z_]+", w) for w in words):
        return None
    end = match_bracket(t, k)
    if t[end:].strip():
        return None
    return m.group(1), words, t[k + 1:end - 1]


def _drop_second_type(inner: str, text: str) -> tuple[str, str]:
    """`T a, T b` -> (`T a, b`, `T`).

    The 18.1.3 parser requires both operands of a binary or compare constant
    expression to have the same type, so the second is the first written
    again; anything else is not valid IR.
    """
    parts = [p for p in split_top_level(inner) if p.strip()]
    if len(parts) != 2:
        return inner, ""
    t1, _ = read_type(parts[0])
    t2, p2 = read_type(parts[1])
    if not _same_type(t1, t2):
        raise IRMLError(
            f"operands of constant expression must have the same type: {text}")
    return f"{parts[0]}, {parts[1][p2:].strip()}", t2 or ""


def emit_constexpr(parent: etree._Element, text: str,
                   table: TypeTable) -> etree._Element | None:
    """A constant expression as the element of the same-named instruction.

    The children are those of the instruction (10 章), without `<output>`:
    `getelementptr inbounds (i8, ptr @g, i64 1)` ->
    `<getelementptr><flag><inbounds/></flag><var>..</var><input>..</input><indices>..`.
    Returns None if `text` is not a constant expression.
    """
    parsed = _constexpr_parts(text)
    if parsed is None:
        return None
    op, words, inner = parsed
    implied = ""
    if op in ("icmp", "fcmp"):
        flags = []
        rest, implied = _drop_second_type(inner, text)
        rest = " ".join(words) + " " + rest
    elif op in ("add", "sub", "mul", "shl", "xor"):
        flags = words
        rest, implied = _drop_second_type(inner, text)
    else:
        flags = words
        rest = inner

    ins = Instruction()
    ins.opcode = op
    ins.source = text.strip()
    ins.flags = flags
    ins.rest = rest.strip()
    node = etree.SubElement(parent, op)
    handler = _HANDLERS.get(op) or (
        _emit_binary if op in BINARY_OPS else _emit_cast)
    handler(node, ins, table)
    for out in node.findall("output"):
        node.remove(out)
    for offset, flag_node in enumerate(build_flag_nodes(flags, op)):
        node.insert(offset, flag_node)
    if implied:
        node.set(IMPLIED_ATTR, implied)
    return node


BLOCKADDRESS_RE = re.compile(
    rf"^blockaddress\s*\(\s*({GLOBAL_RE})\s*,\s*({LOCAL_RE})\s*\)$")
GLOBAL_REF_RE = re.compile(
    rf"^(dso_local_equivalent|no_cfi)\s+({GLOBAL_RE})$")


def emit_special_constant(node: etree._Element, v: str,
                          table: TypeTable) -> bool:
    """Constants with their own keyword (18.1.3 parseValID):

    * `blockaddress(@f, %bb)` -> `<blockaddress><func_name>@f</func_name>
                                 <block_ref>%bb</block_ref></blockaddress>`
    * `dso_local_equivalent @f` -> `<dso_local_equivalent><func_name>@f`
    * `no_cfi @f`             -> `<no_cfi><name>@f</name></no_cfi>`
    * `splat (T v)`           -> `<splat>` holding the core-type element of
                                 `T` with `v` inside (preparatory: 18.1.3
                                 parses `splat` but never prints it)
    Returns False if `v` is none of these.
    """
    m = BLOCKADDRESS_RE.match(v)
    if m:
        holder = etree.SubElement(node, "blockaddress")
        el(holder, "func_name", m.group(1))
        el(holder, "block_ref", m.group(2))
        return True
    m = GLOBAL_REF_RE.match(v)
    if m:
        holder = etree.SubElement(node, m.group(1))
        el(holder, "func_name" if m.group(1) == "dso_local_equivalent"
           else "name", m.group(2))
        return True
    m = SPLAT_RE.match(v)
    if m:
        inner = m.group(1).strip()
        itype, ipos = read_type(inner)
        if itype and inner[ipos:].strip():
            holder = etree.SubElement(node, "splat")
            render_type(holder, itype, table,
                        initializer=inner[ipos:].strip())
            return True
    return False


def fill_metadata_value(node: etree._Element, v: str,
                        table: TypeTable) -> None:
    """A metadata operand passed as a value (type `metadata`), as printed by
    the 18.1.3 AsmWriter (WriteAsOperandInternal for Metadata):

    * `T v` (a value)         -> the core-type element of `T` holding `v`
    * `!DIExpression(...)`    -> `<DIExpression>` with one `<value>` per
                                 argument, as in a `!N = ...` definition
    * `!DIArgList(T a, ...)`  -> `<DIArgList>` with one `<arg>` per argument
    * anything else (`!3`, `!"s"`, `!{...}`) -> the text as written
    """
    v = v.strip()
    if v.startswith("!DIArgList(") and v.endswith(")"):
        holder = etree.SubElement(node, "DIArgList")
        for arg in split_top_level(v.removeprefix("!DIArgList(").removesuffix(")")):
            if arg.strip():
                emit_typed_value(holder, "arg", arg, table)
        return
    if v.startswith("!DIExpression(") and v.endswith(")"):
        emit_metadata_value(node, v, table)
        return
    if not v.startswith("!"):
        vtype, vpos = read_type(v)
        if vtype and v[vpos:].strip():
            render_type(node, vtype, table, initializer=v[vpos:].strip())
            return
    node.text = v


def fill_value(node: etree._Element, type_text: str | None, value: str,
               table: TypeTable) -> None:
    """Put a value into a value slot (`<value>`, `<input>`, ...).

    * value of type `metadata`     -> fill_metadata_value
    * constant expression          -> its element (emit_constexpr)
    * blockaddress, dso_local_equivalent, no_cfi, splat
                                   -> emit_special_constant
    * `{..}` `<{..}>` `[..]` `<..>` -> the core-type element of `type_text`
                                      holding the value, as for a global's
                                      initializer (11 章)
    * anything else                -> the text as written
    """
    v = empty_aggregate(value or "").strip()
    if not v:
        return
    if (type_text or "").strip() == "metadata":
        fill_metadata_value(node, v, table)
        return
    if emit_constexpr(node, v, table) is not None:
        return
    if emit_special_constant(node, v, table):
        return
    if (type_text and is_aggregate_type(type_text)
            and v[0] in "{[<" and v[-1] in "}]>"):
        # Member types written again inside the constant (`{ i8 } { i8 2 }`
        # as a member) are represented once; record them for the residual
        # check, as for a global's initializer.
        implied: list[str] = []
        render_type(node, type_text, table, initializer=v, implied=implied)
        if implied:
            node.set(IMPLIED_ATTR, "\n".join(implied))
        return
    node.text = v


def emit_value(parent: etree._Element, tag: str, type_text: str | None,
               value: str, table: TypeTable) -> etree._Element:
    node = etree.SubElement(parent, sanitize_tag(tag))
    fill_value(node, type_text, value, table)
    return node

def _is_nested_array(items: list[str], table: TypeTable) -> bool:
    """True when the elements of an aggregate literal are themselves arrays."""
    for item in items:
        if not item:
            continue
        itype, _ = read_type(item)
        if table.dimension_steps(itype)[0]:
            return True
    return False


def _fill_value_info(node: etree._Element, text: str, table: "TypeTable",
                     implied: list[str] | None = None) -> None:
    """Fill a `<value_info>` from an array constant `[ ... ]`.

    * Innermost level (the entries are not arrays): one core-type element per
      entry, holding its value as a global's initializer does, e.g.
      `<var><type>i32</type><value>1</value></var>` or a decomposed
      `<structure>`.
    * Outer levels: per entry, `<len_info>` and `<type>` (7.2), then a nested
      `<value_info>` for the entry's own `[ ... ]`.  An entry written as one
      value instead (`zeroinitializer`, `c"..."`) gets `<value>` there.
    """
    text = text.strip()
    elements = [e for e in split_top_level(text.removeprefix("[").removesuffix("]"))
                if e.strip()]
    if not _is_nested_array(elements, table):
        for element in elements:
            etype, epos = read_type(element)
            render_type(node, etype, table,
                        initializer=element[epos:].strip(), implied=implied)
        return

    for element in elements:
        etype, epos = read_type(element)
        emit_len_info(node, etype, table)
        _, escalar = table.dimension_steps(etype)
        _element_type(node, escalar or etype, etype, table)
        rest = element[epos:].strip()
        if rest.startswith("[") and rest.endswith("]"):
            _fill_value_info(etree.SubElement(node, "value_info"), rest, table,
                             implied)
        else:
            el(node, "value", rest)


def emit_value_info(parent: etree._Element, text: str,
                    table: "TypeTable",
                    implied: list[str] | None = None) -> etree._Element:
    """Break an array initializer into per-dimension `<value_info>` levels.

    Each dimension is unwrapped by iteration, so `[3 x [2 x i32]]` and
    `[3 x [2 x [4 x i32]]]` are handled by the same code path.
    """
    node = etree.SubElement(parent, "value_info")
    _fill_value_info(node, text, table, implied)
    return node


def emit_typed_value(parent: etree._Element, tag: str, text: str,
                     table: TypeTable) -> etree._Element:
    """Emit `<tag><type>..</type><value>..</value><flags/></tag>`."""
    node = etree.SubElement(parent, sanitize_tag(tag))
    type_, pos = read_type(text)
    attrs, value = strip_param_attributes(text[pos:])
    if type_:
        describe_type(node, type_, table)
    emit_value(node, "value", type_, value or text.strip(), table)
    emit_param_attrs(node, attrs)
    return node


# ---------------------------------------------------------------------------
# instruction parsing
# ---------------------------------------------------------------------------

RESULT_RE = re.compile(rf"^\s*({LOCAL_RE}|\d+)\s*=\s*(.*)$", re.S)
ALIGN_RE = re.compile(r"^align\s+(\d+)$")
METADATA_TAIL_RE = re.compile(
    rf",\s*(!(?:[-a-zA-Z0-9_.$]|\\[0-9A-Fa-f]{{2}})+)\s*({META_RE}|!?\{{[^{{}}]*\}}|![A-Za-z]+\((?:[^()]|\([^()]*\))*\))\s*$"
)
MD_ATTACH_NAME_RE = re.compile(
    r",\s*(!(?:[-a-zA-Z0-9_.$]|\\[0-9A-Fa-f]{2})+)\s*$")


def metadata_tail(body: str) -> "tuple[int, str, str] | None":
    """The last metadata attachment `, !name value` of an instruction, as
    (start, name, value).  The value is a reference (`!7`, `!"s"`) or a node
    written in place (`!{...}`, `!DILocation(...)`), which may nest."""
    m = METADATA_TAIL_RE.search(body)
    if m:
        return m.start(), m.group(1), m.group(2)
    masked = _mask_strings(body).rstrip()
    if not masked or masked[-1] not in "})":
        return None
    close = masked[-1]
    open_ = "{" if close == "}" else "("
    depth, k = 0, len(masked) - 1
    while k >= 0:
        if masked[k] == close:
            depth += 1
        elif masked[k] == open_:
            depth -= 1
            if depth == 0:
                break
        k -= 1
    if k < 0:
        return None
    v = re.search(r"!(?:[A-Za-z][A-Za-z0-9]*)?$", masked[:k])
    if not v:
        return None
    n = MD_ATTACH_NAME_RE.search(masked[:v.start()])
    if not n:
        return None
    return n.start(), body[n.start(1):n.end(1)], body[v.start():len(masked)]


ATTR_GROUP_TAIL_RE = re.compile(r"((?:\s*#\d+)+)\s*$")


# ---------------------------------------------------------------------------
# residual check: surface source text the converter did not consume
# ---------------------------------------------------------------------------

COVERAGE_TOKEN_RE = re.compile(
    r'"[^"]*"|[%@!#$][-A-Za-z0-9_.$]+|[-A-Za-z0-9_.$]+'
)
WORD_CHAR_RE = re.compile(r"[-A-Za-z0-9_.$]")

# Purely structural words: they are carried by the shape of the XML rather
# than by any text, so a leftover made only of these is not reported.
STRUCTURAL_TOKENS = frozenset({
    "x",            # the array/vector separator in `[64 x double]`
    "to",           # `invoke ... to label`, `callbr ... to label`
    "label",        # stripped from <dest>/<iftrue>/<normal>/...
    "type",         # `%s = type { ... }`
    "attributes",   # `attributes #0 = { ... }`
    "...",          # varargs, carried by <vararg/>
})
STRUCTURAL_WORD_RE = re.compile(
    r"^(?:x|to|label|type|attributes|\.\.\.)(?![-A-Za-z0-9_.$])\s*")
TRAILING_STRUCTURAL_RE = re.compile(
    r"(?<![-A-Za-z0-9_.$])(?:x|to|label|type|attributes|\.\.\.)\s*$")
SEPARATORS = ",=:*"


def coverage_tokens(text: str | None) -> list[str]:
    return COVERAGE_TOKEN_RE.findall(text or "")


def _is_word_char(c: str) -> bool:
    return bool(WORD_CHAR_RE.match(c))


def _consume(source: str, consumed: list[bool], piece: str,
             in_string: "list[bool] | None" = None,
             starts: "dict | None" = None) -> bool:
    """Mark the leftmost unconsumed occurrence of `piece` as consumed.

    An occurrence must sit on token boundaries, so `i32` never matches
    inside `@foo_i32_bar`.  With `in_string`, an occurrence inside a string
    literal is skipped.

    `starts` (one dict for one `consumed`) remembers where the search for
    each piece goes on.  An occurrence that was passed over stays unusable,
    since `source` does not change and `consumed` only grows, so the result
    is the same as searching from the start; without it a long line with
    many equal pieces (`i8, i8, ...`) takes quadratic time.
    """
    if not piece:
        return False
    key = (piece, in_string is not None)
    n = len(piece)
    i = source.find(piece, starts.get(key, 0) if starts is not None else 0)
    while i != -1:
        j = i + n
        if in_string is not None and any(in_string[i:j]):
            i = source.find(piece, i + 1)
            continue
        # Not the tail of a name either (`4` inside `%4`).
        left_ok = i == 0 or not ((_is_word_char(source[i - 1])
                                  or source[i - 1] in "%@^$")
                                 and _is_word_char(piece[0]))
        right_ok = j == len(source) or not (_is_word_char(source[j])
                                            and _is_word_char(piece[-1]))
        if left_ok and right_ok and not any(consumed[i:j]):
            for k in range(i, j):
                consumed[k] = True
            if starts is not None:
                starts[key] = i + 1
            return True
        i = source.find(piece, i + 1)
    if starts is not None:
        starts[key] = len(source)
    return False


# Attributes whose "true" stands for a source keyword rather than a value.
BOOLEAN_ATTRS = {"vscale", "dynamic"}

# Elements (and the XML attributes of elements) that hold the contents of a
# quoted source string, which may be empty; the quotes belong to them.
QUOTED_TEXT_TAGS = {"asm_string", "constraints", "module_asm"}
# Children of these elements hold quoted strings too (<string_attr><key>).
QUOTED_CHILD_PARENTS = {"string_attr"}


def _emitted_pieces(node: etree._Element) -> list[str]:
    """Everything the converter wrote for this node: tags, text, values."""
    pieces: list[str] = []
    for element in node.iter():
        if (not isinstance(element.tag, str) or element.tag == "unparsed"
                or element.tag == "comment" or element.tag == "Function_Attrs"):
            # <Function_Attrs> holds the `; Function Attrs:` comment, which
            # is not part of the code and must not mask code words.
            # <comment> carries IR comments, which the residual check never
            # sees (it works on the code part of each line).
            continue
        pieces.append(element.tag)
        parent = element.getparent()
        if element.tag == "vararg":
            # `...` in an argument list.
            pieces.append("...")
        if element.tag == "target_ext":
            # `target("name", ...)`: the keyword is implied by the element.
            pieces.append("target")
        if (element.tag == "name" and parent is not None
                and parent.tag == "target_ext"):
            pieces.append(f'"{element.text or ""}"')
        elif element.tag in QUOTED_TEXT_TAGS or (
                parent is not None and parent.tag in QUOTED_CHILD_PARENTS):
            pieces.append(f'"{element.text or ""}"')
        elif element.text and element.text.strip():
            pieces.append(element.text.strip())
        for key, value in element.attrib.items():
            if key == IMPLIED_ATTR:
                # Source text carried by the element itself; several pieces
                # are separated by newlines.
                pieces.extend(value.split("\n"))
            elif key in BOOLEAN_ATTRS and value == "true":
                # A boolean attribute stands for the source keyword it is
                # named after, e.g. vscale="true" for `vscale`.
                pieces.append(key)
            elif value:
                pieces.append(value)
    return pieces


def _clean_span(text: str) -> tuple[int, int]:
    """Trim delimiters left over from consumed neighbours.

    Returns the bounds of what remains, a verbatim slice of `text` (empty
    when nothing meaningful is left).  Leading/trailing separators, empty
    `()`/`[]` groups, unmatched brackets and bare structural words are the
    edges of constructs that *were* consumed; only edges are cut.
    """
    lo, hi = 0, len(text)

    def strip(chars: str | None = None) -> None:
        nonlocal lo, hi
        t = text[lo:hi]
        u = t.lstrip(chars)
        lo += len(t) - len(u)
        hi = lo + len(u.rstrip(chars))

    strip()
    while True:
        before = (lo, hi)
        strip()
        strip(SEPARATORS)
        strip()
        t = text[lo:hi]
        m = re.match(r"^([\(\[\{<])\s*([\)\]\}>])", t)
        if m and OPEN_BRACKETS.index(m.group(1)) == \
                CLOSE_BRACKETS.index(m.group(2)):
            lo += m.end()
        t = text[lo:hi]
        if t and t[0] in CLOSE_BRACKETS:
            lo += 1
        t = text[lo:hi]
        if t and t[-1] in OPEN_BRACKETS:
            hi -= 1
        t = text[lo:hi]
        if t and t[0] in OPEN_BRACKETS:
            close = CLOSE_BRACKETS[OPEN_BRACKETS.index(t[0])]
            if t.count(t[0]) > t.count(close):
                lo += 1
        t = text[lo:hi]
        if t and t[-1] in CLOSE_BRACKETS:
            open_ = OPEN_BRACKETS[CLOSE_BRACKETS.index(t[-1])]
            if t.count(t[-1]) > t.count(open_):
                hi -= 1
        m = STRUCTURAL_WORD_RE.match(text[lo:hi])
        if m:
            lo += m.end()
        m = TRAILING_STRUCTURAL_RE.search(text[lo:hi])
        if m:
            hi = lo + m.start()
        if (lo, hi) == before:
            break
    t = text[lo:hi]
    meaningful = [w for w in coverage_tokens(t) if w not in STRUCTURAL_TOKENS]
    return (lo, hi) if meaningful else (lo, lo)


def _fully_covered(pieces: list[str], source: str,
                   table: "TypeTable | None", implied: "list[str] | None") -> bool:
    """Whether the slow check below can find nothing left over: every
    meaningful token of `source` (coverage_tokens minus STRUCTURAL_TOKENS)
    is accounted for by a token of the emitted pieces, of `implied`, or by
    a named type of `table`.  A token in quotes is also covered by the same
    token without them, and the reverse, as in the slow check.  Only
    sufficient: when it says False, the slow check decides.  This is the
    fast path for the common case (a statement fully converted), which
    skips the character-by-character consumption."""
    available: dict[str, int] = {}
    for piece in pieces:
        for token in coverage_tokens(piece):
            available[token] = available.get(token, 0) + 1
    for piece in implied or []:
        for token in coverage_tokens(piece):
            available[token] = available.get(token, 0) + 1
    names = table.defs if table is not None else {}
    for token in coverage_tokens(source):
        if token in STRUCTURAL_TOKENS or token in names:
            continue
        # The slow check consumes a piece at the start of a token, so it
        # takes `DIExpression` out of `!DIExpression` (the `!` and `#`
        # prefixes are not name characters to it; `%` `@` `^` `$` are).
        unquoted = token.removeprefix('"').removesuffix('"')
        unprefixed = token.removeprefix("!").removeprefix("#")
        for candidate in (token, f'"{token}"', unquoted, unprefixed):
            if available.get(candidate, 0) > 0:
                available[candidate] -= 1
                break
        else:
            return False
    return True


def unconsumed_spans(node: etree._Element, source: str,
                     table: "TypeTable | None" = None,
                     implied: "list[str] | None" = None) -> list[tuple[int, int]]:
    """The bounds of the contiguous slices of `source` that no emitted
    value accounts for (14.3 節), trimmed by `_clean_span`."""
    pieces = _emitted_pieces(node)
    if _fully_covered(pieces, source, table, implied):
        return []
    consumed = [False] * len(source)
    starts: dict = {}


    if table is not None:
        # A named type may be expanded in place (7.1); its name is recorded
        # by the matching <ident_struct>, so every occurrence counts.
        for name in sorted(table.defs, key=len, reverse=True):
            while _consume(source, consumed, name, starts=starts):
                pass

    for piece in implied or []:
        # Text written twice in the source but represented once in the
        # output (e.g. a member type repeated in a struct initializer).
        if not _consume(source, consumed, piece, starts=starts):
            # Part of it (a named type inside `[1 x %T]`) may already be
            # consumed above; consume the remaining tokens one by one.
            for token in coverage_tokens(piece):
                _consume(source, consumed, token, starts=starts)

    # An element name (`value`, `key`) stands for no source text, so it must
    # not use up a word inside a string literal (`"value"`).
    masked = _mask_strings(source)
    in_string = [a != b for a, b in zip(source, masked)]
    tags = {e.tag for e in node.iter() if isinstance(e.tag, str)}
    texts = {(e.text or "").strip() for e in node.iter()
             if isinstance(e.tag, str)}
    for piece in sorted(pieces, key=len, reverse=True):
        if piece in tags and piece not in texts:
            _consume(source, consumed, piece, in_string, starts)
            continue
        # A string's content (a bundle tag, a section name) is matched with
        # its quotes first, so the quotes are not left over.
        if _consume(source, consumed, f'"{piece}"', starts=starts):
            continue
        if _consume(source, consumed, piece, starts=starts):
            continue
        for token in coverage_tokens(piece):
            if not _consume(source, consumed, token, starts=starts):
                _consume(source, consumed,
                         token.removeprefix('"').removesuffix('"'), starts=starts)

    spans: list[tuple[int, int]] = []
    i = 0
    while i < len(source):
        if consumed[i]:
            i += 1
            continue
        j = i
        while j < len(source) and not consumed[j]:
            j += 1
        lo, hi = _clean_span(source[i:j])
        if hi > lo:
            spans.append((i + lo, i + hi))
        i = j
    return spans


def _mask_strings(code: str) -> str:
    """`code` with the inside of every string literal replaced by spaces."""
    if '"' not in code:
        return code
    out, i = [], 0
    while i < len(code):
        if code[i] == '"':
            j = skip_string(code, i)
            out.append('"' + " " * max(j - i - 2, 0) + ('"' if j - i >= 2 else ""))
            i = j
            continue
        out.append(code[i])
        i += 1
    return "".join(out)[:len(code)]


TYPED_POINTER_RE = re.compile(
    r'(?:%"[^"]*"|[%@]?[-A-Za-z0-9_.$]+|[)\]}>])'
    r'(?:\s*addrspace\s*\(\s*\d+\s*\))?\s*\*+')


def typed_pointer_spans(source: str) -> list[tuple[int, int]]:
    """Typed pointers (`i8*`, `%T addrspace(1)*`) in a line.  LLVM 18.1 has
    only the opaque `ptr` (LangRef "Pointer Type"), so this converter rejects
    them (14.5 節).  A `*` occurs in LLVM 18.1 IR only there, outside string
    literals and comments."""
    if "*" not in source:
        return []
    code, _ = strip_comment(source)
    masked = _mask_strings(code)
    if "*" not in masked:
        return []
    spans = []
    for m in TYPED_POINTER_RE.finditer(masked):
        start = m.start()
        if masked[start] in CLOSE_BRACKETS:
            # `<4 x i32>*`, `{ i32 }*`, `[2 x i8]*`, `void (i32)*`: the
            # whole bracketed type.
            close = masked[start]
            open_ = OPEN_BRACKETS[CLOSE_BRACKETS.index(close)]
            depth, k = 0, start
            while k >= 0:
                if masked[k] == close:
                    depth += 1
                elif masked[k] == open_:
                    depth -= 1
                    if depth == 0:
                        break
                k -= 1
            if k >= 0:
                start = k
                if close == ")":
                    # A function type: its return type comes before `(`.
                    r = re.search(r'(?:%"[^"]*"|[%@]?[-A-Za-z0-9_.$]+|[)\]}>])\s*$',
                                  masked[:k])
                    if r:
                        start = r.start()
                if close in ">}" and start > 0 and masked[start - 1] == "<":
                    start -= 1          # a packed struct `<{ ... }>`
        if spans and start < spans[-1][1]:
            spans[-1] = (min(spans[-1][0], start), m.end())
        else:
            spans.append((start, m.end()))
    return spans


# The logical lines being converted (logical_lines' result), and for each
# line that normalize_line changed, the line before the change with the
# position maps between the two (`_segment_maps`).  `_CTX` holds the indices
# of the lines of the statement being converted, in order.  Set by
# irml_parse_module and emit_function_body.
_LINES: list[str] = []
_WRITTEN: dict[int, tuple[str, list[int], list[int]]] = {}
_CTX: list[int] = []


def written_slices(source: str, spans: list[tuple[int, int]]) -> list[str]:
    """The slices `spans` of `source`, as written in the input.

    `source` is the code of the statement (the code of the lines in `_CTX`
    without their comments, stripped and joined with a space, or a part of
    that).  A slice is mapped back through the maps of `_WRITTEN` to the
    text before the spacing and name rewrites (14.6 節), so `<unparsed>`
    keeps the text as written (14.2 節).  When `source` cannot be found in
    the statement, the slice is returned as it is.
    """
    out = [source[a:b] for a, b in spans]
    if not spans or not any(k in _WRITTEN for k in _CTX):
        return out
    norm: list[str] = []
    orig: list[str] = []
    lo_map: list[int] = []
    hi_map: list[int] = []
    olen = 0
    for k in _CTX:
        if k >= len(_LINES):
            return out
        line = _LINES[k]
        code, _ = strip_comment(line)
        s = len(code) - len(code.lstrip())
        e = len(code.rstrip())
        if e < s:
            s = e = 0
        if k in _WRITTEN:
            o, lo, hi = _WRITTEN[k]
        else:
            o, lo, hi = line, None, None
        base = hi[s] if hi else s
        end = lo[e] if lo else e
        if end < base:
            return out
        if norm:
            norm.append(" ")
            orig.append(" ")
            olen += 1
            lo_map.append(olen)
            hi_map.append(olen)
        else:
            lo_map.append(0)
            hi_map.append(0)
        # Boundaries 1..len of this piece (boundary 0 is the one above).
        for x in range(s + 1, e + 1):
            lo_map.append(olen + min(max((lo[x] if lo else x), base), end) - base)
            hi_map.append(olen + min(max((hi[x] if hi else x), base), end) - base)
        norm.append(line[s:e])
        orig.append(o[base:end])
        olen += end - base
    joined = "".join(norm)
    whole = "".join(orig)
    at = joined.find(source)
    if at < 0:
        return out
    result = []
    for (a, b), text in zip(spans, out):
        x, y = hi_map[at + a], lo_map[at + b]
        result.append(whole[x:y] if x < y else text)
    return result


def _append_unparsed(node: etree._Element, fragments: list[str]) -> None:
    for fragment in fragments:
        el(node, "unparsed", fragment)
    if fragments:
        # <Function_Attrs> stays the last child of a function element.
        tail = node.find("Function_Attrs")
        if tail is not None:
            node.remove(tail)
            node.append(tail)


def report_unparsed(node: etree._Element, source: str,
                    table: "TypeTable | None" = None,
                    implied: "list[str] | None" = None) -> list[str]:
    """Append one `<unparsed>` per slice of `source` left unconsumed.

    Each `<unparsed>` holds source text verbatim, so `//unparsed` finding
    nothing means every part of every line reached the output.  The text is
    that of the lines as written, before the spacing and name rewrites of
    14.6 節 (`written_slices`).
    """
    fragments = written_slices(source, unconsumed_spans(node, source, table,
                                                        implied))
    _append_unparsed(node, fragments)
    return fragments


def report_unparsed_header(node: etree._Element, source: str,
                           table: "TypeTable | None" = None) -> list[str]:
    """Check a `define` header, ignoring everything inside its body.

    Body content (<block> and the trailing <uselistorders>) is detached while
    the header is checked, so its text cannot mask header leftovers, and is
    then put back in its original order just before <Function_Attrs>.
    """
    # The body runs from the first <block> (with the comment-only lines
    # just before it) to the end; comments between blocks move with it, so
    # each stays right before the block it precedes (3.1 節).
    children = [c for c in node if c.tag != "Function_Attrs"]
    first = next((k for k, c in enumerate(children)
                  if c.tag in ("block", "uselistorders")), len(children))
    while first > 0 and children[first - 1].tag == "comment":
        first -= 1
    body = children[first:]
    for child in body:
        node.remove(child)
    fragments = written_slices(source, unconsumed_spans(node, source, table))
    anchor = node.find("Function_Attrs")
    for child in body:
        if anchor is not None:
            anchor.addprevious(child)
        else:
            node.append(child)
    _append_unparsed(node, fragments)
    return fragments


class Instruction:
    __slots__ = ("source", "result", "opcode", "flags", "rest",
                 "attrs", "metadata", "ordering", "syncscope")

    def __init__(self) -> None:
        self.source = ""
        self.result: str | None = None
        self.opcode = ""
        self.flags: list[str] = []
        self.rest = ""
        self.attrs: list[str] = []
        self.metadata: list[tuple[str, str]] = []
        self.ordering: list[str] = []
        self.syncscope: str | None = None


def parse_instruction(text: str) -> Instruction:
    ins = Instruction()
    ins.source = text.strip()
    body = text.strip()

    m = RESULT_RE.match(body)
    if m:
        ins.result = m.group(1)
        body = m.group(2).strip()

    while True:
        tail = metadata_tail(body)
        if tail is None:
            break
        start, name, value = tail
        ins.metadata.insert(0, (name, value))
        body = body[:start].strip()

    m = ATTR_GROUP_TAIL_RE.search(body)
    if m and not body.strip().endswith(","):
        ins.attrs = m.group(1).split()
        body = body[: m.start()].strip().removesuffix(",").strip()

    while True:
        head = body.split(None, 1)
        if head and head[0] in CALL_PREFIXES:
            ins.flags.append(head[0])
            body = head[1] if len(head) > 1 else ""
        else:
            break

    # The opcode is a word; LLVM 18.1 also reads it when no space follows,
    # as in `fmul<4 x float> ...` or `ret{ i32 } ...` (14.6 節).
    m = IDENT_RE.match(body)
    if m and m.end() < len(body) and not body[m.end()].isspace() \
            and body[m.end()] not in "<{[(,\"":
        m = None
    if m:
        ins.opcode = m.group(0)
        rest = body[m.end():].strip()
    else:
        parts = body.split(None, 1)
        ins.opcode = parts[0] if parts else ""
        rest = parts[1] if len(parts) > 1 else ""

    while True:
        head = rest.split(None, 1)
        if head and head[0] in INSTR_FLAGS:
            ins.flags.append(head[0])
            rest = head[1] if len(head) > 1 else ""
        else:
            break

    if ins.opcode in ("load", "store", "atomicrmw", "cmpxchg", "fence"):
        m = re.search(r'syncscope\(\s*"([^"]*)"\s*\)', rest)
        if m:
            ins.syncscope = m.group(1)
            rest = rest[: m.start()] + " " + rest[m.end():]
        # An ordering is a keyword of its own, never part of a name
        # (`%release`) or a string.
        order_re = re.compile(r'(?<![-\w.$%@!"])('
                              + "|".join(sorted(ATOMIC_ORDERINGS)) + r')(?![-\w.$])')
        masked = _mask_strings(rest)
        spans = [(m.start(), m.end()) for m in order_re.finditer(masked)]
        if spans:
            ins.ordering = [rest[a:b] for a, b in spans]
            for a, b in reversed(spans):
                rest = rest[:a] + " " + rest[b:]
        rest = re.sub(r"\s+", " ", rest).strip()

    ins.rest = rest.strip()
    return ins


# Optimization flags (9.2 節): what the IR printer writes in
# WriteOptimizationInfo (AsmWriter.cpp, 18.1.3; 19.1.0 and 20.1.0 for the
# preparatory nusw / trunc nuw nsw / samesign).  They go into one <flag>, in
# the printer's order; everything else (volatile, atomic, weak, inalloca,
# swifterror, ...) stays an empty element of its own.
FAST_MATH_FLAGS = ("reassoc", "nnan", "ninf", "nsz", "arcp", "contract", "afn")
OPTIMIZATION_FLAGS = set(FAST_MATH_FLAGS) | {
    "fast", "nuw", "nsw", "exact", "disjoint", "inbounds", "nusw", "nneg",
    "samesign"}


def optimization_flag_order(flags: list[str], opcode: str) -> list[str]:
    """The optimization flags of `flags` as the printer writes them:
    fast-math flags first (`fast` when all seven are set, otherwise in the
    order reassoc nnan ninf nsz arcp contract afn; FastMathFlags::print),
    then for getelementptr `inbounds` (which implies `nusw`) or `nusw`, then
    `nuw`; for other instructions nuw nsw exact disjoint nneg samesign."""
    present = set(f for f in flags if f in OPTIMIZATION_FLAGS)
    out: list[str] = []
    if "fast" in present or all(f in present for f in FAST_MATH_FLAGS):
        out.append("fast")
    else:
        out += [f for f in FAST_MATH_FLAGS if f in present]
    if opcode == "getelementptr":
        if "inbounds" in present:
            out.append("inbounds")
        elif "nusw" in present:
            out.append("nusw")
        if "nuw" in present:
            out.append("nuw")
    else:
        out += [f for f in ("nuw", "nsw", "exact", "disjoint", "inbounds",
                            "nusw", "nneg", "samesign") if f in present]
    return out


def build_flag_nodes(flags: list[str], opcode: str) -> list[etree._Element]:
    """The flag elements of an instruction, in the printer's order (9.2 節):
    call prefixes (`tail`, ...), which the printer writes before the opcode,
    then `atomic` `weak` `volatile`, then one `<flag>` holding the
    optimization flags (only when there is one), then the other flags
    (`inalloca`, `swifterror`, ...) in the order written."""
    nodes: list[etree._Element] = []
    seen: set[str] = set()
    for flag in flags:
        if flag in CALL_PREFIXES and flag not in seen:
            nodes.append(etree.Element(flag))
            seen.add(flag)
    # `atomic`, `weak` and `volatile` are printed right after the opcode,
    # before the optimization flags (printInstruction).
    for flag in flags:
        if flag in ("atomic", "weak", "volatile") and flag not in seen:
            nodes.append(etree.Element(flag))
            seen.add(flag)
    ordered = optimization_flag_order(flags, opcode)
    if ordered:
        container = etree.Element("flag")
        for name in ordered:
            etree.SubElement(container, name)
        # Flags written but represented by another one (the seven fast-math
        # flags by <fast/>, `nusw` by <inbounds/>), for the residual check.
        dropped = [f for f in flags if f in OPTIMIZATION_FLAGS
                   and f not in ordered]
        if dropped:
            container.set(IMPLIED_ATTR, "\n".join(dropped))
        nodes.append(container)
    for flag in flags:
        if flag in CALL_PREFIXES or flag in OPTIMIZATION_FLAGS or flag in seen:
            continue
        nodes.append(etree.Element(sanitize_tag(flag)))
        seen.add(flag)
    return nodes


def emit_instruction(body_el: etree._Element, ins: Instruction,
                     table: TypeTable) -> etree._Element:
    node = etree.SubElement(body_el, sanitize_tag(ins.opcode or "unknown"))
    handler = _HANDLERS.get(ins.opcode)
    if handler is None:
        if ins.opcode in BINARY_OPS:
            handler = _emit_binary
        elif ins.opcode in CAST_OPS:
            handler = _emit_cast
        else:
            handler = _emit_generic
    try:
        handler(node, ins, table)
    except (IndexError, ValueError, KeyError, AttributeError, TypeError):
        # A form the handler does not expect (it is not one LLVM 18.1
        # prints): keep only the result; the residual check then reports the
        # rest of the instruction as <unparsed> (14 章).
        for child in list(node):
            node.remove(child)
        if ins.result:
            el(node, "output", ins.result)
        etree.SubElement(node, "metadata")
        report_unparsed(node, ins.source, table)
        return node

    # Flags sit where they are written in the .ll: right after the opcode,
    # i.e. after <output> (which stands for the `%x =` prefix), in source
    # order.
    insert_at = 1 if len(node) and node[0].tag == "output" else 0
    for offset, flag_node in enumerate(
            build_flag_nodes(ins.flags, ins.opcode)):
        node.insert(insert_at + offset, flag_node)
    # 18.1.3 prints `syncscope("...")`, then the ordering(s), then
    # `, align N` (writeAtomic / writeAtomicCmpXchg in printInstruction), so
    # they are placed before a direct <align> child, in that order.
    atomic: list[etree._Element] = []
    if ins.syncscope is not None:
        scope = etree.Element("syncscope")
        scope.text = ins.syncscope
        atomic.append(scope)
    orders = [etree.Element(sanitize_tag(order)) for order in ins.ordering]
    if ins.opcode == "cmpxchg" and len(orders) == 2:
        # cmpxchg has a success ordering and then a failure ordering
        # (parseCmpXchg: SuccessOrdering, FailureOrdering).
        for role, order in zip(("success", "failure"), orders):
            holder = etree.Element(role)
            holder.append(order)
            atomic.append(holder)
    else:
        atomic.extend(orders)
    align = node.find("align")
    for item in atomic:
        if align is not None:
            align.addprevious(item)
        else:
            node.append(item)
    if ins.opcode in ATTRS_CARRIERS:
        # Only calls take attribute groups (9.3 節); `#N` written on another
        # instruction gets no element and the residual check reports it.
        emit_attrs(node, ins.attrs)
    emit_metadata(node, ins.metadata)
    report_unparsed(node, ins.source, table)
    return node


# -- individual opcode handlers ---------------------------------------------

def _emit_generic(node, ins, table) -> None:
    if ins.result:
        el(node, "output", ins.result)
    parts = [p for p in split_top_level(ins.rest) if p]
    # `align N` is not an operand: the operands are numbered without it
    # (10.15 節).
    operands = [p for p in parts if not ALIGN_RE.match(p)]
    index = 1
    for part in parts:
        m = ALIGN_RE.match(part)
        if m:
            el(node, "align", m.group(1))
            continue
        emit_typed_value(node, f"input{index}" if len(operands) > 1 else "input",
                         part, table)
        index += 1


def _emit_binary(node, ins, table) -> None:
    el(node, "output", ins.result)
    type_, pos = read_type(ins.rest)
    describe_type(node, type_, table)
    for i, operand in enumerate(split_top_level(ins.rest[pos:]), start=1):
        emit_value(node, f"input{i}", type_, operand, table)


def _emit_cast(node, ins, table) -> None:
    el(node, "output", ins.result)
    # The `to` of this cast is the last one outside any brackets; a `to`
    # nested in a constant-expression operand (`inttoptr (i64 add (i64
    # ptrtoint (ptr @g to i64), i64 8) to ptr)`) belongs to that operand.
    at = find_top_level_word(ins.rest, "to")
    source, dest = ((ins.rest[:at], ins.rest[at + 2:]) if at >= 0
                    else (ins.rest, None))
    type_, pos = read_type(source)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, source[pos:].strip(), table)
    if dest:
        # The destination type, described inside <to> as in a <type> slot.
        describe_type(etree.SubElement(node, "to"), dest.strip(), table)


def _emit_alloca(node, ins, table) -> None:
    """alloca [inalloca] [swifterror] <ty>[, <ty> <n>][, align N][, addrspace(N)]

    The flags are picked up as instruction flags.  The element-count operand
    becomes the outermost <len> with its type as an attribute; a trailing
    address space becomes <addrspace>, as for call-like instructions.
    """
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    type_, pos = read_type(parts[0]) if parts else (None, 0)

    count = None
    count_type = None
    align = None
    addrspace = None
    for part in parts[1:]:
        m = ALIGN_RE.match(part)
        if m:
            align = m.group(1)
            continue
        m = re.match(r"^addrspace\s*\(\s*([^)]*?)\s*\)$", part)
        if m:
            addrspace = m.group(1)
            continue
        ctype, cpos = read_type(part)
        count = part[cpos:].strip()
        count_type = ctype

    render_type(node, type_, table, leading=count or None,
                leading_type=count_type)
    if align:
        el(node, "align", align)
    if addrspace is not None:
        el(node, "addrspace", addrspace)


ADDRSPACE_RE = re.compile(r"addrspace\s*\((.*?)\)")


def _pointer_node(node, tag, text, table) -> etree._Element:
    """`<tag>[<addrspace>N</addrspace>]<ptr>%p</ptr><align>8</align></tag>`;
    a vector of pointers gets `<type><vector>..</vector></type>` instead of
    `<addrspace>`.

    The pointer's type is otherwise implied (`ptr`), but an address space is
    part of that type and must be kept; it is written first, in source order.
    """
    sub = etree.SubElement(node, tag)
    type_, pos = read_type(text)
    if VECTOR_RE.match((type_ or "").strip()):
        # A vector of pointers (`getelementptr i32, <4 x ptr> %p, i64 3`):
        # the type is not implied, so it is written in <type> (7.10).
        describe_type(sub, type_, table)
    else:
        m = ADDRSPACE_RE.search(type_ or "")
        if m:
            el(sub, "addrspace", m.group(1).strip())
    attrs, value = strip_param_attributes(text[pos:])
    emit_value(sub, "ptr", type_, value, table)
    emit_param_attrs(sub, attrs)
    return sub


def _emit_load(node, ins, table) -> None:
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    type_, _ = read_type(parts[0]) if parts else (None, 0)
    # The loaded type is described with a core-type element, as for
    # alloca and getelementptr.
    render_type(node, type_, table)
    align = None
    pointer = None
    for part in parts[1:]:
        m = ALIGN_RE.match(part)
        if m:
            align = m.group(1)
            continue
        pointer = part
    sub = _pointer_node(node, "input", pointer or "", table)
    if align:
        el(sub, "align", align)


def _emit_store(node, ins, table) -> None:
    parts = split_top_level(ins.rest)
    value = parts[0] if parts else ""
    type_, pos = read_type(value)
    # The stored type is described with a core-type element, as for
    # alloca and getelementptr; the stored value stays in <input>.
    render_type(node, type_, table)
    emit_value(node, "input", type_, value[pos:].strip(), table)
    align = None
    pointer = None
    for part in parts[1:]:
        m = ALIGN_RE.match(part)
        if m:
            align = m.group(1)
            continue
        pointer = part
    sub = _pointer_node(node, "output", pointer or "", table)
    if align:
        el(sub, "align", align)


def _emit_gep(node, ins, table) -> None:
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    type_, _ = read_type(parts[0]) if parts else (None, 0)
    render_type(node, type_, table)
    if len(parts) > 1:
        _pointer_node(node, "input", parts[1], table)
    indices = etree.SubElement(node, "indices")
    for part in parts[2:]:
        m = re.match(r"^\s*inrange\s+", part)
        index = emit_typed_value(indices, "index",
                                 part[m.end():] if m else part, table)
        if m:
            # `inrange` (constant expressions only), before the index.
            index.insert(0, etree.Element("inrange"))


def _call_head_starts(t: str) -> bool:
    """True if `[ret attrs] [addrspace(N)] <type> <callee...>` starts `t`."""
    _, rest = strip_param_attributes(t)
    m = re.match(r"addrspace\s*\(\s*[^)]*?\s*\)\s*", rest)
    if m:
        rest = rest[m.end():]
    ret_type, pos = read_type(rest)
    return bool(ret_type) and rest[pos:].strip() != ""


def _split_callee(rest: str):
    """Split a call-like instruction after its opcode.

    18.1 prints: [cconv] [ret attrs] [addrspace(N)] <ty> [fnty] callee(args) tail
    Returns (return_type, function_type, callee, arg_text, tail,
             ret_attrs, modifiers) where modifiers is a list of
    (name, value) for the calling convention and addrspace, in source order.
    """
    spans = top_level_paren_spans(rest)
    if not spans:
        return "", "", rest.strip(), "", "", [], []
    start, end = spans[-1]
    for s_, e in spans:
        head = rest[:s_].rstrip()
        if (re.search(rf"(?:{GLOBAL_RE}|{LOCAL_RE})$", head)
                or head.endswith(")")
                or re.search(r'(?:^|\s)asm(?:\s+[a-z]+)*\s*"[^"]*"'
                             r'\s*,\s*"[^"]*"$', head)):
            # The callee is a name, a constant expression or inline asm.
            start, end = s_, e
            break
    head = rest[:start].strip()
    args = rest[start + 1:end - 1]
    tail = rest[end:].strip()

    modifiers: list[tuple[str, str | None]] = []

    # Calling convention: a keyword, `ccN` or `cc N`.
    conv, head = read_calling_conv(head)
    if conv is not None:
        printed = printed_calling_conv(conv)
        if printed is not None:
            modifiers.append(("callingconv", printed))
        if printed != conv:
            modifiers.append((IMPLIED_ATTR, conv))
    head = head.strip()

    # An unknown leading word (e.g. a calling convention missing from the
    # table) would otherwise end up inside <func_name>.  Skip such words only
    # when what follows reads as [ret attrs] [addrspace] <type> <callee>; the
    # skipped words stay unconsumed and are reported by the residual check.
    if not _call_head_starts(head):
        t = head
        for _ in range(8):
            m = WORD_AT_RE.match(t)
            if not m:
                break
            t = t[m.end():].lstrip()
            if _call_head_starts(t):
                head = t
                break

    # Return attributes, then the call's address space.
    ret_attrs, head = strip_param_attributes(head)
    m = re.match(r"addrspace\s*\(\s*([^)]*?)\s*\)\s*", head)
    if m:
        modifiers.append(("addrspace", m.group(1)))
        head = head[m.end():]

    ret_type, pos = read_type(head)
    remainder = head[pos:].strip()
    fn_type = ""
    if remainder.startswith("("):
        j = match_bracket(remainder, 0)
        fn_type = remainder[:j]
        remainder = remainder[j:].strip()
    return (ret_type or "", fn_type, remainder or head.strip(), args, tail,
            ret_attrs, modifiers)


def emit_func_type(node: etree._Element, fn_type: str,
                   table: TypeTable) -> etree._Element:
    """`(ptr, ...)` -> `<func_type><args><arg><type>ptr</type></arg>
    <vararg/></args></func_type>`, laid out like the arguments of an alias's
    `<function>` and of `<define>`.  The return type is the call's `<type>`.
    """
    holder = etree.SubElement(node, "func_type")
    args = etree.SubElement(holder, "args")
    inner = fn_type.strip()
    if inner.startswith("(") and inner.endswith(")"):
        inner = inner.removeprefix("(").removesuffix(")")
    for param in split_top_level(inner):
        param = param.strip()
        if param == "...":
            etree.SubElement(args, "vararg")
        elif param:
            describe_type(etree.SubElement(args, "arg"), param, table)
    return holder


# Keywords printed between `asm` and the asm string by the 18.1.3 AsmWriter
# (writeAsOperandInternal), in this order.
INLINE_ASM_FLAGS = ("sideeffect", "alignstack", "inteldialect", "unwind")
INLINE_ASM_RE = re.compile(
    r'^asm((?:\s+[a-z]+)*)\s+"([^"]*)"\s*,\s*"([^"]*)"\s*$',
    re.S)


def emit_inline_asm(node: etree._Element, callee: str) -> bool:
    """`asm sideeffect "nop", ""` in place of `<func_name>`:

    `<inline_asm><sideeffect/><asm_string>nop</asm_string>
    <constraints></constraints></inline_asm>`.  The two strings are kept as
    written between their quotes.  Returns False if `callee` is not inline
    assembly.
    """
    m = INLINE_ASM_RE.match(callee.strip())
    if not m:
        return False
    holder = etree.SubElement(node, "inline_asm")
    # The `asm` keyword is carried by <inline_asm> itself.
    holder.set(IMPLIED_ATTR, "asm")
    for word in m.group(1).split():
        # Unknown words are left out and reported by the residual check.
        if word in INLINE_ASM_FLAGS:
            etree.SubElement(holder, word)
    el(holder, "asm_string", m.group(2))
    el(holder, "constraints", m.group(3))
    return True


def _emit_bundles(node: etree._Element, text: str, table: TypeTable) -> None:
    """`"tag"(ty val, ...)` entries -> <bundles><bundle><tag/><args/>."""
    bundles = etree.SubElement(node, "bundles")
    for entry in split_top_level(text):
        if not entry:
            continue
        m = re.match(r'^"([^"]*)"\s*\((.*)\)\s*$', entry, re.S)
        if not m:
            # Left for the residual check to report verbatim.
            continue
        bundle = etree.SubElement(bundles, "bundle")
        el(bundle, "tag", m.group(1))
        args = etree.SubElement(bundle, "args")
        for arg in split_top_level(m.group(2)):
            if arg:
                emit_typed_value(args, "arg", arg, table)


def _emit_call(node, ins, table) -> None:
    """call / invoke / callbr, laid out like <define>:

    <output> <type> [<ret_attrs>] [<func_type>] <func_name> <args>
    [<bundles>] [<normal> <unwind> | <fallthrough> <indirects>]
    [modifiers: calling convention, <addrspace>] (then <attrs> <metadata>)
    """
    if ins.result:
        el(node, "output", ins.result)
    (ret_type, fn_type, callee, args, tail,
     ret_attrs, modifiers) = _split_callee(ins.rest)
    describe_type(node, ret_type, table)
    if ret_attrs:
        emit_param_attrs(etree.SubElement(node, "ret_attrs"), ret_attrs)
    if fn_type:
        emit_func_type(node, fn_type, table)
    if not emit_inline_asm(node, callee):
        emit_value(node, "func_name", None, callee, table)
    args_el = etree.SubElement(node, "args")
    for part in split_top_level(args):
        if part.strip() == "...":
            # `musttail call` in a varargs function: 18.1 prints `...` after
            # the arguments (for readability only), as in a signature.
            etree.SubElement(args_el, "vararg")
        elif part:
            emit_typed_value(args_el, "arg", part, table)
    if tail:
        _emit_call_tail(node, ins, tail, table)
    # Modifiers come after everything call-specific and right before the
    # <attrs>/<metadata> that emit_instruction appends, as in <define>.
    for name, value in modifiers:
        if name == IMPLIED_ATTR:
            _add_implied(node, value)   # `ccc`: not written (6.3 節)
            continue
        el(node, name, value)


def _emit_call_tail(node, ins, tail: str, table) -> None:
    """Attribute groups, operand bundles and the invoke/callbr targets."""
    # Function attribute groups are written after the argument list and
    # before `to label`, so they are not at the end of the line and the
    # generic trailing `#N` extraction cannot see them.
    groups, tail = inline_fn_attrs(tail)
    ins.attrs.extend(groups)
    if not tail:
        return

    # Operand bundles follow the function attributes:
    #   [ "tag"(ty val, ...), "tag"(), ... ]
    if tail.startswith("["):
        end = match_bracket(tail, 0)
        _emit_bundles(node, tail[1:end - 1], table)
        tail = tail[end:].strip()
        if not tail:
            return

    # invoke: to label %normal unwind label %unwind
    m = re.match(rf"^to\s+label\s*({LOCAL_RE})\s+unwind\s+label\s*({LOCAL_RE})", tail)
    if m:
        el(node, "normal", m.group(1))
        el(node, "unwind", m.group(2))
        return

    # callbr: to label %fallthrough [label %a, label %b, ...]
    m = re.match(rf"^to\s+label\s*({LOCAL_RE})\s*\[(.*)\]\s*$", tail, re.S)
    if m:
        el(node, "fallthrough", m.group(1))
        indirects = etree.SubElement(node, "indirects")
        for part in split_top_level(m.group(2)):
            if part:
                el(indirects, "indirect", part.replace("label", "", 1).strip())
        return


def _emit_ret(node, ins, table) -> None:
    if not ins.rest or ins.rest.strip() == "void":
        el(node, "type", "void")
        return
    type_, pos = read_type(ins.rest)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, ins.rest[pos:].strip(), table)


def _emit_br(node, ins, table) -> None:
    parts = split_top_level(ins.rest)
    if len(parts) == 1:
        el(node, "dest", parts[0].replace("label", "", 1).strip())
        return
    type_, pos = read_type(parts[0])
    describe_type(node, type_, table)
    emit_value(node, "input", type_, parts[0][pos:].strip(), table)
    el(node, "iftrue", parts[1].replace("label", "", 1).strip())
    el(node, "iffalse", parts[2].replace("label", "", 1).strip())


def _emit_switch(node, ins, table) -> None:
    # The table is the first `[` outside strings (a quoted label may hold
    # `[`, `]` or spaces).
    masked = _mask_strings(ins.rest)
    k = masked.find("[")
    head = ins.rest if k < 0 else ins.rest[:k]
    tabletext = "" if k < 0 else ins.rest[k + 1:masked.rfind("]")]
    parts = split_top_level(head)
    type_, pos = read_type(parts[0])
    describe_type(node, type_, table)
    emit_value(node, "input", type_, parts[0][pos:].strip(), table)
    if len(parts) > 1:
        el(node, "default", parts[1].replace("label", "", 1).strip())
    cases = etree.SubElement(node, "cases")
    for chunk in re.findall(rf"\s*(.+?,\s*label\s+{LOCAL_RE})", tabletext):
        bits = split_top_level(chunk.strip())
        if len(bits) < 2:
            continue
        case = etree.SubElement(cases, "case")
        ctype, cpos = read_type(bits[0])
        describe_type(case, ctype, table)
        emit_value(case, "value", ctype, bits[0][cpos:].strip(), table)
        el(case, "dest", bits[1].replace("label", "", 1).strip())


def _emit_cmp(node, ins, table) -> None:
    el(node, "output", ins.result)
    bits = ins.rest.split(None, 1)
    el(node, "cond", bits[0])
    remainder = bits[1] if len(bits) > 1 else ""
    type_, pos = read_type(remainder)
    describe_type(node, type_, table)
    for i, operand in enumerate(split_top_level(remainder[pos:]), start=1):
        emit_value(node, f"input{i}", type_, operand, table)


def _emit_phi(node, ins, table) -> None:
    el(node, "output", ins.result)
    type_, pos = read_type(ins.rest)
    describe_type(node, type_, table)
    incomings = etree.SubElement(node, "incomings")
    for chunk in split_top_level(ins.rest[pos:]):
        chunk = chunk.strip()
        if not (chunk.startswith("[") and chunk.endswith("]")):
            continue
        # `[ value, %bb ]`; the value may contain brackets of its own
        # (`[ getelementptr inbounds ([5 x i64], ptr @g, i64 0, i64 4), %b ]`).
        bits = split_top_level(chunk.removeprefix("[").removesuffix("]"))
        inc = etree.SubElement(incomings, "incoming")
        emit_value(inc, "value", type_, bits[0], table)
        if len(bits) > 1:
            el(inc, "label", bits[1])


def _emit_select(node, ins, table) -> None:
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    type_, pos = read_type(parts[0])
    describe_type(node, type_, table)
    emit_value(node, "input", type_, parts[0][pos:].strip(), table)
    if len(parts) > 2:
        emit_typed_value(node, "iftrue", parts[1], table)
        emit_typed_value(node, "iffalse", parts[2], table)


def _emit_fneg(node, ins, table) -> None:
    el(node, "output", ins.result)
    type_, pos = read_type(ins.rest)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, ins.rest[pos:].strip(), table)


def _emit_aggregate(node, ins, table) -> None:
    """extractvalue / insertvalue / extractelement / insertelement."""
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    type_, pos = read_type(parts[0])
    describe_type(node, type_, table)
    emit_value(node, "input", type_, parts[0][pos:].strip(), table)
    for i, part in enumerate(parts[1:], start=1):
        ptype, ppos = read_type(part)
        if ptype:
            emit_typed_value(node, f"operand{i}", part, table)
        else:
            el(node, "index", part)


def _emit_atomicrmw(node, ins, table) -> None:
    el(node, "output", ins.result)
    rest = ins.rest
    bits = rest.split(None, 1)
    if bits and not bits[0].startswith(("%", "@")) and \
            read_type(bits[0])[0] is None:
        el(node, "operation", bits[0])
        rest = bits[1] if len(bits) > 1 else ""
    parts = split_top_level(rest)
    if parts:
        _pointer_node(node, "input", parts[0], table)
    for part in parts[1:]:
        m = ALIGN_RE.match(part)
        if m:
            el(node, "align", m.group(1))
            continue
        emit_typed_value(node, "value", part, table)


def _emit_cmpxchg(node, ins, table) -> None:
    """cmpxchg [weak] [volatile] <ptr>, <ty> <cmp>, <ty> <new> ... [, align N]

    The 18.1.3 parser reads the three operands as Ptr, Cmp and New
    (parseCmpXchg); the pointer is laid out as for atomicrmw and load.
    """
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    operands = []
    align = None
    for part in parts:
        m = ALIGN_RE.match(part)
        if m:
            align = m.group(1)
        elif part.strip():
            operands.append(part)
    for index, part in enumerate(operands):
        if index == 0:
            _pointer_node(node, "input", part, table)
        elif index <= 2:
            emit_typed_value(node, ("cmp", "new")[index - 1], part, table)
        # Further operands are left out and reported by the residual check.
    if align:
        el(node, "align", align)


def _emit_landingpad(node, ins, table) -> None:
    el(node, "output", ins.result)
    type_, pos = read_type(ins.rest)
    describe_type(node, type_, table)
    clauses = etree.SubElement(node, "clauses")
    # `cleanup`, `catch <ty> <val>`, `filter <ty> <val>` in order.  The value
    # of a filter is an array constant (`[2 x ptr] [ptr @a, ptr @b]`), so
    # each clause is read with read_type/_read_constant, not split at commas.
    t = ins.rest[pos:]
    i = 0
    while True:
        m = re.compile(r"\s*(cleanup|catch|filter)\b").match(t, i)
        if not m:
            break
        clause = etree.SubElement(clauses, "clause")
        el(clause, "kind", m.group(1))
        i = m.end()
        if m.group(1) == "cleanup":
            continue
        ptype, ppos = read_type(t, i)
        value, end = _read_constant(t, ppos)
        describe_type(clause, ptype, table)
        emit_value(clause, "value", ptype, value.strip(), table)
        i = end


def _emit_indirectbr(node, ins, table) -> None:
    """indirectbr <ty> <address>, [label %a, label %b, ...]

    18.1 prints the address operand, then the possible destinations between
    `[` and `]`, each as a typed `label` operand.
    """
    parts = split_top_level(ins.rest)
    if parts:
        atype, pos = read_type(parts[0])
        describe_type(node, atype, table)
        emit_value(node, "input", atype, parts[0][pos:].strip(), table)
    dests = etree.SubElement(node, "dests")
    if len(parts) > 1:
        lst = parts[1].strip()
        if lst.startswith("[") and lst.endswith("]"):
            for dest in split_top_level(lst.removeprefix("[").removesuffix("]")):
                if dest.strip():
                    dtype, dpos = read_type(dest)
                    el(dests, "dest", dest[dpos:].strip())


def _emit_va_arg(node, ins, table) -> None:
    """va_arg <ty> <op>, <result type>

    The trailing type is the instruction's own (result) type, not an operand:
    18.1 prints it with `TypePrinter.print(I.getType(), Out)`.
    """
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    if parts:
        vtype, pos = read_type(parts[0])
        describe_type(node, vtype, table)
        emit_value(node, "input", vtype, parts[0][pos:].strip(), table)
    if len(parts) > 1:
        # The result type, described inside <result_type> as in <to>.
        describe_type(etree.SubElement(node, "result_type"),
                      parts[1].strip(), table)


def _emit_unreachable(node, ins, table) -> None:
    return


def _strip_label(text: str) -> str:
    """`label %bb` -> `%bb`."""
    return re.sub(r"^\s*label\s+", "", text).strip()


def _emit_unwind(node, text: str) -> None:
    """`unwind label %bb` -> `<unwind>%bb</unwind>`;
    `unwind to caller` -> `<unwind><caller/></unwind>`.

    After `unwind`, the 18.1.3 parser reads either `to caller` (no unwind
    destination) or a typed basic block (parseCleanupRet / parseCatchSwitch).
    """
    m = re.match(r"^\s*unwind\s+(.*)$", text, re.S)
    if not m:
        return
    rest = m.group(1).strip()
    if re.fullmatch(r"to\s+caller", rest):
        etree.SubElement(etree.SubElement(node, "unwind"), "caller")
        return
    m = re.fullmatch(rf"label\s+({LOCAL_RE}|%\d+)", rest)
    if m:
        el(node, "unwind", m.group(1))
        return
    # Neither form: the 18.1.3 parser rejects this (after `to` it requires
    # `caller`; otherwise a typed basic block), so the input is not valid IR.
    raise IRMLError(
        f"expected 'to caller' or 'label %bb' after 'unwind' in "
        f"{node.tag}: unwind {rest}")


def _emit_within(node, text: str) -> str:
    """`within <parent> ...` -> `<within>parent</within>`; returns the rest."""
    m = re.match(rf"^\s*within(?:\s+|(?=%))(none|{LOCAL_RE}|%\d+)\s*(.*)$", text, re.S)
    if not m:
        return text
    el(node, "within", m.group(1))
    return m.group(2)


def _emit_catchswitch(node, ins, table) -> None:
    """catchswitch within <parent> [label %h, ...] unwind (label %bb|to caller)"""
    el(node, "output", ins.result)
    rest = _emit_within(node, ins.rest).strip()
    if rest.startswith("["):
        end = match_bracket(rest, 0)
        handlers = etree.SubElement(node, "handlers")
        for part in split_top_level(rest[1:end - 1]):
            if part.strip():
                el(handlers, "handler", _strip_label(part))
        rest = rest[end:]
    _emit_unwind(node, rest)


def _emit_funclet_pad(node, ins, table) -> None:
    """catchpad / cleanuppad within <parent> [typed args]"""
    el(node, "output", ins.result)
    rest = _emit_within(node, ins.rest).strip()
    args = etree.SubElement(node, "args")
    if rest.startswith("["):
        end = match_bracket(rest, 0)
        for part in split_top_level(rest[1:end - 1]):
            if part.strip():
                emit_typed_value(args, "arg", part, table)


def _emit_catchret(node, ins, table) -> None:
    """catchret from <pad> to label %bb"""
    m = re.match(rf"^\s*from\s*({LOCAL_RE})\s+to\s+(.*)$", ins.rest, re.S)
    if m:
        el(node, "from", m.group(1))
        el(node, "dest", _strip_label(m.group(2)))


def _emit_cleanupret(node, ins, table) -> None:
    """cleanupret from <pad> unwind (label %bb|to caller)"""
    m = re.match(rf"^\s*from\s*({LOCAL_RE})\s+(unwind\b.*)$", ins.rest, re.S)
    if m:
        el(node, "from", m.group(1))
        _emit_unwind(node, m.group(2))


_HANDLERS = {
    "alloca": _emit_alloca,
    "load": _emit_load,
    "store": _emit_store,
    "getelementptr": _emit_gep,
    "call": _emit_call,
    "invoke": _emit_call,
    "callbr": _emit_call,
    "ret": _emit_ret,
    "br": _emit_br,
    "switch": _emit_switch,
    "icmp": _emit_cmp,
    "fcmp": _emit_cmp,
    "phi": _emit_phi,
    "select": _emit_select,
    "fneg": _emit_fneg,
    "extractvalue": _emit_aggregate,
    "insertvalue": _emit_aggregate,
    "extractelement": _emit_aggregate,
    "insertelement": _emit_aggregate,
    "shufflevector": _emit_aggregate,
    "atomicrmw": _emit_atomicrmw,
    "cmpxchg": _emit_cmpxchg,
    "landingpad": _emit_landingpad,
    "unreachable": _emit_unreachable,
    "va_arg": _emit_va_arg,
    "indirectbr": _emit_indirectbr,
    "catchswitch": _emit_catchswitch,
    "catchpad": _emit_funclet_pad,
    "cleanuppad": _emit_funclet_pad,
    "catchret": _emit_catchret,
    "cleanupret": _emit_cleanupret,
}


# ---------------------------------------------------------------------------
# function / module level
# ---------------------------------------------------------------------------

LABEL_RE = re.compile(r'^([-a-zA-Z0-9_.$]+|"[^"]*"):\s*$')
MODULE_ID_RE = re.compile(r"^\s*ModuleID\s*=\s*'([^']*)'")
FUNC_ATTRS_RE = re.compile(r"^\s*Function Attrs:\s*(.*)$")
# `source_filename = "..."` / `target <name> = "..."` (4 章).  The value is a
# single string constant; LLVM strings contain no `"` (it is written \22).
HEADER_LINE_RE = re.compile(
    r'^(?:(source_filename)|target\s+([A-Za-z_][A-Za-z0-9_]*))\s*=\s*("[^"]*")$')


def _unquote(text: str) -> str:
    text = text.strip()
    if len(text) >= 2 and text.startswith('"') and text.endswith('"'):
        return text.removeprefix('"').removesuffix('"')
    return text


# Valueless function attributes that may be written inline on a
# `define`/`declare` line (clang normally uses `#N` groups instead).
FN_ATTR_KEYWORDS = {
    "alwaysinline", "builtin", "cold", "convergent",
    "disable_sanitizer_instrumentation", "fn_ret_thunk_extern", "hot",
    "inlinehint", "jumptable", "minsize", "mustprogress", "naked",
    "nobuiltin", "nocallback", "nocf_check", "noduplicate", "nofree",
    "noimplicitfloat", "noinline", "nomerge", "nonlazybind", "noprofile",
    "norecurse", "noredzone", "noreturn", "nosanitize_bounds",
    "nosanitize_coverage", "nosync", "nounwind", "null_pointer_is_valid",
    "optforfuzzing", "optnone", "optsize", "presplitcoroutine",
    "returns_twice", "safestack", "sanitize_address", "sanitize_hwaddress",
    "sanitize_memory", "sanitize_memtag", "sanitize_thread",
    "shadowcallstack", "skipprofile", "speculatable",
    "speculative_load_hardening", "ssp", "sspreq", "sspstrong", "strictfp",
    "uwtable", "willreturn", "coro_only_destroy_when_complete", "optdebug",
    "preallocated",
    # these also take an argument list: memory(...), uwtable(sync), ...
    "memory", "allocsize", "allockind", "alignstack", "vscale_range",
}

# Attribute words that may follow a global's initializer without a comma.
GLOBAL_INLINE_ATTR_WORDS = (FN_ATTR_KEYWORDS | PARAM_ATTR_KEYWORDS
                            | LEGACY_FN_ATTRS | {"align", "alignstack"})
MODIFIER_KEYWORDS = LINKAGE_KEYWORDS | CCONV_KEYWORDS | FN_ATTR_KEYWORDS

# Keywords after the argument list that carry a quoted string.
STRING_VALUED = {"section", "partition", "gc"}
# Keywords after the argument list that carry a typed constant.
CONSTANT_VALUED = {"prefix", "prologue", "personality"}

WORD_AT_RE = re.compile(r"[A-Za-z_][-A-Za-z0-9_.]*")
TOKEN_AT_RE = re.compile(r"[^\s,{}()\[\]]+")


def _skip_ws(t: str, i: int) -> int:
    while i < len(t) and t[i].isspace():
        i += 1
    return i


def _read_constant(t: str, i: int) -> tuple[str, int]:
    """Read one constant value (after its type) starting at t[i]."""
    i = _skip_ws(t, i)
    if i >= len(t):
        return "", i
    if t[i] in "{[<(":
        j = match_bracket(t, i)
        return t[i:j], j
    if t.startswith('c"', i):
        j = skip_string(t, i + 1)
        return t[i:j], j
    if t[i] == '"':
        j = skip_string(t, i)
        return t[i:j], j
    m = re.compile(r'[@%](?:[-a-zA-Z0-9_.$]+|"[^"]*")').match(t, i)
    if m:
        # A name ends at the first character that cannot be in it
        # (`@f!dbg !5` is `@f` and `!dbg`).
        return t[i:m.end()], m.end()
    m = TOKEN_AT_RE.match(t, i)
    if not m:
        return "", i
    j = m.end()
    word = m.group(0)
    if word in ("dso_local_equivalent", "no_cfi"):
        # `dso_local_equivalent @f`, `no_cfi @f` (parseValID): the name too.
        n = TOKEN_AT_RE.match(t, _skip_ws(t, j))
        return (t[i:n.end()], n.end()) if n else (t[i:j], j)
    # A constant expression such as `bitcast (ptr @f to ptr)`, with any
    # keywords between the opcode and `(`: `getelementptr inbounds (...)`,
    # `icmp eq (...)`, `add nuw (...)`.
    k = _skip_ws(t, j)
    if word in CONSTEXPR_OPCODES or word == "splat":
        while True:
            w = re.compile(r"[a-z_][a-z0-9_]*").match(t, k)
            if not w:
                break
            k = _skip_ws(t, w.end())
    if k < len(t) and t[k] == "(" and re.fullmatch(r"[a-z_]+", word):
        j = match_bracket(t, k)
    return t[i:j], j


def _skip_token(t: str, i: int) -> int:
    """Advance past one token without interpreting it."""
    if t[i] == '"':
        return skip_string(t, i)
    if t[i] in OPEN_BRACKETS:
        return match_bracket(t, i)
    m = TOKEN_AT_RE.match(t, i)
    return m.end() if m else i + 1


CC_NUMBER_RE = re.compile(r"cc\d+")
# Calling convention numbers the 18.1.3 IR printer writes by name
# (AsmWriter.cpp PrintCallingConv, numbers from CallingConv.h); any other
# number is written `ccN`, and C (0) is not written at all (6.3 節).
PRINTED_CALLING_CONVS = {
    8: "fastcc",
    9: "coldcc",
    10: "ghccc",
    13: "anyregcc",
    14: "preserve_mostcc",
    15: "preserve_allcc",
    16: "swiftcc",
    17: "cxx_fast_tlscc",
    18: "tailcc",
    19: "cfguard_checkcc",
    20: "swifttailcc",
    64: "x86_stdcallcc",
    65: "x86_fastcallcc",
    66: "arm_apcscc",
    67: "arm_aapcscc",
    68: "arm_aapcs_vfpcc",
    69: "msp430_intrcc",
    70: "x86_thiscallcc",
    71: "ptx_kernel",
    72: "ptx_device",
    75: "spir_func",
    76: "spir_kernel",
    77: "intel_ocl_bicc",
    78: "x86_64_sysvcc",
    79: "win64cc",
    80: "x86_vectorcallcc",
    81: "hhvmcc",
    82: "hhvm_ccc",
    83: "x86_intrcc",
    84: "avr_intrcc",
    85: "avr_signalcc",
    87: "amdgpu_vs",
    88: "amdgpu_gs",
    89: "amdgpu_ps",
    90: "amdgpu_cs",
    91: "amdgpu_kernel",
    92: "x86_regcallcc",
    93: "amdgpu_hs",
    95: "amdgpu_ls",
    96: "amdgpu_es",
    97: "aarch64_vector_pcs",
    98: "aarch64_sve_vector_pcs",
    100: "amdgpu_gfx",
    102: "aarch64_sme_preservemost_from_x0",
    103: "aarch64_sme_preservemost_from_x2",
    104: "amdgpu_cs_chain",
    105: "amdgpu_cs_chain_preserve",
    106: "m68k_rtdcc",
    107: "graalcc",
}
CALLING_CONV_NUMBERS = {v: k for k, v in PRINTED_CALLING_CONVS.items()}
CALLING_CONV_NUMBERS["ccc"] = 0


def printed_calling_conv(written: str) -> str | None:
    """A calling convention as the IR printer writes it: `cc 10` and `cc10`
    are `ghccc`, `cc 11` is `cc11`; the C convention (`ccc`, `cc 0`) is
    not written (None)."""
    w = written.strip()
    m = re.fullmatch(r"cc\s*(\d+)", w)
    if m:
        n = int(m.group(1))
    elif w in CALLING_CONV_NUMBERS:
        n = CALLING_CONV_NUMBERS[w]
    else:
        return w
    if n == 0:
        return None
    return PRINTED_CALLING_CONVS.get(n, f"cc{n}")


def _add_implied(node: etree._Element, text: str) -> None:
    old = node.get(IMPLIED_ATTR)
    node.set(IMPLIED_ATTR, text if old is None else old + "\n" + text)


def read_calling_conv(text: str) -> tuple[str | None, str]:
    """Read one calling convention at the start of `text`.

    Accepts a named convention (`fastcc`), `ccN` as printed by 18.1 for
    conventions without a name, and `cc N` which the 18.1 parser also
    accepts.  Returns (as_written, rest) or (None, text).
    """
    t = text.lstrip()
    m = WORD_AT_RE.match(t)
    if not m:
        return None, text
    word = m.group(0)
    if word == "cc":
        n = re.match(r"\s*\d+", t[m.end():])
        if n:
            end = m.end() + n.end()
            return t[:end].strip(), t[end:]
        return None, text
    if word in CCONV_KEYWORDS or CC_NUMBER_RE.fullmatch(word):
        return word, t[m.end():]
    return None, text


def _signature_starts(t: str) -> bool:
    """True if `[ret attrs] <type> @name` begins at the start of `t`."""
    _, rest = strip_param_attributes(t)
    ret_type, pos = read_type(rest)
    if not ret_type:
        return False
    return re.match(rf"\s*{GLOBAL_RE}", rest[pos:]) is not None


def _reaches_signature(t: str, limit: int = 8) -> bool:
    """True if skipping a few leading words makes `_signature_starts` hold."""
    for _ in range(limit):
        if _signature_starts(t):
            return True
        m = WORD_AT_RE.match(t)
        if not m:
            return False
        t = t[m.end():].lstrip()
    return False


def emit_signature(node: etree._Element, header: str,
                   table: TypeTable) -> None:
    """Fill `<define>`/`<declare>` from everything after the keyword.

    Grammar (LangRef):
        [linkage] [visibility] [dll] [cconv] [ret attrs] <type> @name(args)
        [unnamed_addr] [addrspace(N)] [fn attrs] [section ".."]
        [partition ".."] [comdat[($c)]] [align N] [gc ".."]
        [prefix C] [prologue C] [personality C] (!k !N)*

    Output order: <type>, <ret_attrs>, <func_name>, <args>, then every
    modifier in the order written (leading ones first), then <attrs> and
    <metadata>.  A token that fits none of the rules is left unconsumed so
    the residual check reports it verbatim.
    """
    text = header.strip()

    # `declare` prints its metadata attachments right after the keyword,
    # before the linkage: `declare !dbg !5 void @f(i32)`.
    lead_metadata: list[tuple[str, str]] = []
    while True:
        m = re.match(rf"\s*({META_RE})\s*({META_RE})", text)
        if not m:
            break
        lead_metadata.append((m.group(1), m.group(2)))
        text = text[m.end():].strip()
    modifiers: list[etree._Element] = []

    def modifier(name: str, value: str | None = None) -> etree._Element:
        m_el = etree.Element(sanitize_tag(name))
        if value:
            m_el.text = value
        modifiers.append(m_el)
        return m_el

    # --- before the return type: linkage, visibility, cconv -------------
    while True:
        i = _skip_ws(text, 0)
        m = WORD_AT_RE.match(text, i)
        if not m:
            break
        conv, after = read_calling_conv(text)
        if conv is not None:
            printed = printed_calling_conv(conv)
            if printed != conv:
                # Written in another form (`cc 10`), or not at all (`ccc`).
                _add_implied(node, conv)
            if printed is not None:
                modifier("callingconv", printed)
            text = after.strip()
            continue
        word = m.group(0)
        if word in LINKAGE_KEYWORDS:
            modifier(word)
            text = text[m.end():].strip()
            continue
        if _signature_starts(text):
            # The return attributes / return type begin here.
            break
        rest = text[m.end():].strip()
        if _reaches_signature(rest):
            # An unknown modifier (e.g. a calling convention newer than this
            # table).  Leave just this word unconsumed so the residual check
            # reports it, and keep parsing the rest of the header.
            text = rest
            continue
        break

    # --- return attributes, return type, name, arguments ----------------
    ret_attrs, text = strip_param_attributes(text)
    ret_type, pos = read_type(text)
    describe_type(node, ret_type, table)
    if ret_attrs:
        emit_param_attrs(etree.SubElement(node, "ret_attrs"), ret_attrs)
    text = text[pos:].strip()

    m = re.match(rf"^({GLOBAL_RE})\s*", text)
    if m:
        el(node, "func_name", m.group(1))
        text = text[m.end():]

    args_el = etree.SubElement(node, "args")
    if text.startswith("("):
        j = match_bracket(text, 0)
        for part in split_top_level(text[1:j - 1]):
            if not part:
                continue
            if part == "...":
                etree.SubElement(args_el, "vararg")
                continue
            arg = etree.SubElement(args_el, "arg")
            ptype, ppos = read_type(part)
            describe_type(arg, ptype, table)
            attrs, value = strip_param_attributes(part[ppos:])
            if value:
                el(arg, "value", value)
            emit_param_attrs(arg, attrs)
        text = text[j:]

    # --- after the argument list ----------------------------------------
    attr_groups: list[str] = []
    metadata: list[tuple[str, str]] = list(lead_metadata)
    i = 0
    while True:
        i = _skip_ws(text, i)
        if i >= len(text) or text[i] == "{":
            break

        m = re.compile(r"#\d+").match(text, i)
        if m:
            attr_groups.append(m.group(0))
            i = m.end()
            continue

        if text[i] == "!":
            m = re.compile(rf"({META_RE})\s*({META_RE})").match(text, i)
            if m and not text.startswith(("(", "{"), m.end()):
                metadata.append((m.group(1), m.group(2)))
                i = m.end()
                continue
            # A node written in place: `!prof !{...}`, `!dbg !DILocation(...)`
            # (as on an instruction, 9.4).
            m = re.compile(rf"({META_RE})\s*(!(?:[A-Za-z][A-Za-z0-9]*)?)(?=[({{])").match(text, i)
            if m:
                end = match_bracket(text, m.end())
                metadata.append((m.group(1), text[m.start(2):end]))
                i = end
                continue
            i = _skip_token(text, i)
            continue

        if text[i] == '"':
            # A string attribute written directly (`"frame-pointer"="all"`)
            # is not printed by the 18.1 IR printer (it writes `#N`): no
            # element; the residual check reports it (6.3 節、14 章).
            m = ATTR_STRING_RE.match(text, i)
            if m:
                i = m.end()
                continue

        m = WORD_AT_RE.match(text, i)
        if not m:
            i = _skip_token(text, i)
            continue
        word = m.group(0)
        j = m.end()

        if word in STRING_VALUED:
            k = _skip_ws(text, j)
            if k < len(text) and text[k] == '"':
                end = skip_string(text, k)
                modifier(word, text[k + 1:end - 1])
                i = end
                continue

        if word in CONSTANT_VALUED:
            ctype, cpos = read_type(text, j)
            if ctype:
                value, end = _read_constant(text, cpos)
                if value:
                    holder = modifier(word)
                    describe_type(holder, ctype, table)
                    emit_value(holder, "value", ctype, value.strip(), table)
                    i = end
                    continue

        if word == "comdat":
            k = _skip_ws(text, j)
            if k < len(text) and text[k] == "(":
                end = match_bracket(text, k)
                modifier("comdat", text[k + 1:end - 1].strip())
                i = end
            else:
                modifier("comdat")
                i = j
            continue

        if word == "align" and not text.startswith("(", j):
            n = re.compile(r"\s+(\d+)").match(text, j)
            if n:
                modifier(word, n.group(1))
                i = n.end()
                continue

        k = _skip_ws(text, j)
        if word == "addrspace" and text.startswith("(", k):
            end = match_bracket(text, k)
            modifier("addrspace", text[k + 1:end - 1].strip())
            i = end
            continue

        conv, after = read_calling_conv(text[i:])
        if conv is not None:
            printed = printed_calling_conv(conv)
            if printed != conv:
                # Written in another form (`cc 10`), or not at all (`ccc`).
                _add_implied(node, conv)
            if printed is not None:
                modifier("callingconv", printed)
            i = len(text) - len(after)
            continue

        if word in FN_ATTR_KEYWORDS or word in LEGACY_FN_ATTRS:
            # A function attribute written directly (`nounwind`,
            # `memory(read)`): the 18.1 IR printer writes `#N` instead
            # (printFunction), so no element; the residual check reports it
            # (6.3 節、14 章).
            k = _skip_ws(text, j)
            i = match_bracket(text, k) if text.startswith("(", k) else j
            continue

        if word in MODIFIER_KEYWORDS:
            modifier(word)
            i = j
            continue

        # Unknown: leave it for the residual check.
        i = _skip_token(text, i)

    for m_el in modifiers:
        node.append(m_el)
    emit_attrs(node, attr_groups)
    emit_metadata(node, metadata)


DEBUG_RECORD_RE = re.compile(r"^#(dbg_[A-Za-z0-9_]+)\s*\(")


def emit_debug_record(body_el: etree._Element, code: str,
                      table: TypeTable) -> etree._Element:
    """`#dbg_value(a, b, c, d)` -> `<dbg_value><value>a</value>...</dbg_value>`.

    Arguments are kept positionally, as written.  No role is assigned to a
    position: the record kinds and their argument order are not part of the
    LLVM 18.1 IR this converter targets, so no meaning is asserted here.
    """
    m = DEBUG_RECORD_RE.match(code)
    node = etree.SubElement(body_el, sanitize_tag(m.group(1)))
    open_at = code.index("(", m.start(1))
    close = match_bracket(code, open_at)
    for arg in split_top_level(code[open_at + 1:close - 1]):
        if arg:
            fill_metadata_value(etree.SubElement(node, "value"), arg, table)
    report_unparsed(node, code, table)
    return node


USELISTORDER_RE = re.compile(r"^(uselistorder(?:_bb)?)(?:\s+|(?=[@%]))(.*)$", re.S)


def emit_uselistorder(parent: etree._Element, code: str,
                      table: TypeTable) -> etree._Element:
    """`uselistorder <ty> <v>, { i, ... }` / `uselistorder_bb @f, %bb, { ... }`

    18.1 prints these after a function's blocks (only `uselistorder`) and at
    module level after all functions (both forms), when use-list order is
    preserved.
    """
    m = USELISTORDER_RE.match(code.strip())
    kind, rest = m.group(1), m.group(2)
    node = etree.SubElement(parent, kind)
    parts = split_top_level(rest)
    shuffle = parts[-1].strip() if parts else ""
    operands = parts[:-1]
    if kind == "uselistorder_bb":
        # The target is the block; the function only says which one it is.
        if len(operands) >= 1:
            el(node, "func_name", operands[0].strip())
        if len(operands) >= 2:
            el(node, "block_ref", operands[1].strip())
    elif operands:
        vtype, pos = read_type(operands[0])
        # The type follows 7.10 節 like any other <type>.
        describe_type(node, vtype, table)
        # The value follows 9.5 節 (a constant expression is its element).
        emit_value(node, "value", vtype, operands[0][pos:].strip(), table)
    indices = etree.SubElement(node, "indices")
    if shuffle.startswith("{") and shuffle.endswith("}"):
        for index in split_top_level(shuffle.removeprefix("{").removesuffix("}")):
            if index.strip():
                el(indices, "index", index.strip())
    report_unparsed(node, code, table)
    return node


def comment_element(item) -> etree._Element:
    """An IR comment as a <comment> element (3.1 節).

    `item` is the text after `;`, kept exactly as written, or a pair
    (text, line) for a comment of a header line, where `line` is the
    attribute name of that line (`source_filename`, `target_triple`, ...)
    and becomes the `line` attribute.
    """
    node = etree.Element("comment")
    if isinstance(item, tuple):
        text, line = item
        node.set("line", line)
    else:
        text = item
    node.text = text
    return node


def attach_comments(node: etree._Element, texts: list[str],
                    after: etree._Element | None = None) -> None:
    """Put the comments written at the end of a line, in order, after the
    last element the line maps to: by default at the end of `node` (just
    before its closing tag), or right after `after` when the line maps only
    to the children of `node` up to `after`."""
    if after is not None:
        for text in reversed(texts):
            after.addnext(comment_element(text))
    else:
        for text in texts:
            node.append(comment_element(text))


def header_comments(attribute: str, texts: list[str]) -> list[tuple]:
    """Comments of the lines mapped to <header> attributes.

    <header> holds several lines, so each <comment> gets the attribute name
    of its line as its `line` attribute (3.1 節).  Line-end comments go
    inside <header>; comment-only lines before a header line go right
    before <header>, with the attribute of that following line.
    """
    return [(text, attribute) for text in texts]


def lead_comments(node: etree._Element, texts: list[str]) -> None:
    """Comment-only lines inside a multi-line instruction: before the first
    child of `node`."""
    for text in reversed(texts):
        node.insert(0, comment_element(text))


def place_comments(node: etree._Element, before: list[str],
                   inside: list[str],
                   after: etree._Element | None = None) -> None:
    """Comments of the line(s) that `node` maps:

    * `before`: comment-only lines preceding the line, placed right before
      `node` (as its preceding siblings)
    * `inside`: comments written at the end of the line itself, placed after
      the last element the line maps to (attach_comments)
    """
    for text in before:
        node.addprevious(comment_element(text))
    attach_comments(node, inside, after)


VALUE_OPCODES = {
    "fneg", "add", "fadd", "sub", "fsub", "mul", "fmul", "udiv", "sdiv",
    "fdiv", "urem", "srem", "frem", "shl", "lshr", "ashr", "and", "or",
    "xor", "extractelement", "insertelement", "shufflevector",
    "extractvalue", "insertvalue", "alloca", "load", "cmpxchg",
    "atomicrmw", "getelementptr", "trunc", "zext", "sext", "fptrunc",
    "fpext", "fptoui", "fptosi", "uitofp", "sitofp", "ptrtoint", "inttoptr",
    "bitcast", "addrspacecast", "icmp", "fcmp", "phi", "select", "freeze",
    "va_arg", "landingpad", "catchpad", "cleanuppad", "catchswitch",
}


def _yields_value(ins: "Instruction") -> bool:
    """True if the instruction has a result even when no `%x =` is written:
    every instruction of VALUE_OPCODES, and a call/invoke/callbr whose
    return type is not void."""
    if ins.opcode in VALUE_OPCODES:
        return True
    if ins.opcode in ("call", "invoke", "callbr"):
        head = re.split(r"[@%]", ins.rest, maxsplit=1)[0]
        return not re.search(_KW_BEFORE + r"void" + _KW_AFTER, head)
    return False


TERMINATOR_OPCODES = {"ret", "br", "switch", "indirectbr", "invoke", "callbr",
                      "resume", "catchswitch", "catchret", "cleanupret",
                      "unreachable"}


def emit_function_body(define_el: etree._Element, body_lines: list[str],
                       table: TypeTable,
                       line_index: "list[int] | None" = None) -> list[str]:
    """Emit `<block><label/><body>...</body></block>` directly under define.

    IR comments that the mapping does not otherwise capture become XML
    comments on the element of their line (for a comment-only line, of the
    next line).  Comments left over after the last line (they belong to the
    closing `}`) are returned to the caller.

    `line_index` gives the index of each of `body_lines` among the logical
    lines (`_LINES`), so that `<unparsed>` keeps the text as written
    (`written_slices`).
    """
    state: dict = {"body": None, "terminated": False, "uselistorder": False}
    # LLVM numbers unnamed values in order: unnamed arguments first, then
    # the entry block if it has no label, then unnamed instructions and
    # blocks.  A block that starts right after a terminator without a label
    # line takes the next number (implicit label, 8 章).
    args_el = define_el.find("args")
    counter = {"next": 0}
    # An unnamed argument gets its number as its name, as LLVM 18.1 prints
    # it (`define void @f(ptr %0)`), so the XML is that of the printed form.
    for a in (args_el if args_el is not None else []):
        if a.tag == "arg":
            v = a.find("value")
            if v is None:
                el(a, "value", f"%{counter['next']}").set(IMPLIED_ATTR, "")
                counter["next"] += 1
            else:
                note = re.fullmatch(r"%(\d+)", (v.text or "").strip())
                if note:
                    counter["next"] = int(note.group(1)) + 1
    pending_code: list[str] = []
    pending_index: list[int] = []      # the logical line of each of them
    pending_before: list[str] = []     # comment-only lines before it
    pending_comments: list[str] = []   # comments at the end of its lines
    pending_mid: list[str] = []        # comment-only lines inside it
    carry: list[str] = []              # comment-only lines not yet placed

    def note_number(name: str | None) -> None:
        if name is not None and re.fullmatch(r"%?\d+", name):
            counter["next"] = int(name.removeprefix("%")) + 1

    def open_block(name: str | None, comment: str) -> None:
        state["terminated"] = False
        note_number(name)
        block = etree.SubElement(define_el, "block")
        label = etree.SubElement(block, "label")
        if name:
            el(label, "name", name)
        state["body"] = etree.SubElement(block, "body")

    def starts_instruction(code: str) -> bool:
        if RESULT_RE.match(code):
            return True
        if DEBUG_RECORD_RE.match(code):
            # A debug record (#dbg_value(...) etc.) is its own entry, never a
            # continuation of the previous instruction.
            return True
        # The opcode may be followed directly by a comma, as in
        # `unreachable, !dbg !5` (a metadata attachment on an instruction
        # without operands).
        m = re.match(r"[A-Za-z_][A-Za-z0-9_]*", code)
        return bool(m) and m.group(0) in KNOWN_OPCODES

    def flush() -> None:
        nonlocal pending_code, pending_comments, pending_before
        nonlocal pending_mid, pending_index
        code = " ".join(x for x in pending_code if x).strip()
        comments, before, mid = pending_comments, pending_before, pending_mid
        _CTX[:] = pending_index if line_index is not None else []
        pending_code, pending_index = [], []
        pending_comments, pending_before, pending_mid = [], [], []
        if not code:
            return
        if state["uselistorder"]:
            # LLParser::parseFunctionBody (18.1.3) reads the blocks, then
            # only uselistorder directives up to `}` (14.5 節).
            raise IRMLError("expected uselistorder directive: " + code)
        if state["body"] is None:
            # An unlabeled entry block still takes a number.
            counter["next"] += 1
            open_block(None, "")
        elif state["terminated"]:
            # No label line after a terminator: the block's label is the
            # next number (LangRef: implicit numbered label).
            open_block(str(counter["next"]), "")
        if DEBUG_RECORD_RE.match(code):
            node = emit_debug_record(state["body"], code, table)
        else:
            ins = parse_instruction(code)
            if ins.result is None and _yields_value(ins):
                # A value-producing instruction written without `%x =` takes
                # the next number, which LLVM 18.1 prints as `%N =`.
                ins.result = f"%{counter['next']}"
            note_number(ins.result)
            node = emit_instruction(state["body"], ins, table)
            if ins.opcode in TERMINATOR_OPCODES:
                state["terminated"] = True
        place_comments(node, before, comments)
        lead_comments(node, mid)

    for pos, raw_line in enumerate(body_lines):
        index = line_index[pos] if line_index is not None else -1
        code, comment = strip_comment(raw_line)
        # strip_comment cuts the line at a `;` outside string literals.
        has_comment = len(code) < len(raw_line)
        code = code.strip()

        if not code:
            # A comment is only a comment: an old-style `; <label>:N`
            # comment does not start a block (the block is found from the
            # terminator before it, with its implicit number).
            if has_comment:
                # A comment-only line: it goes with the next line.
                carry.append(comment)
            continue

        trailing = [comment] if has_comment else []

        if USELISTORDER_RE.match(code):
            # Printed after all blocks; never a continuation of an
            # instruction.  Collected in <uselistorders> under <define>.
            flush()
            state["uselistorder"] = True
            _CTX[:] = [index] if line_index is not None else []
            holder = define_el.find("uselistorders")
            if holder is None:
                holder = etree.SubElement(define_el, "uselistorders")
            node = emit_uselistorder(holder, code, table)
            place_comments(node, carry, trailing)
            carry = []
            continue

        m = LABEL_RE.match(code)
        if m:
            flush()
            if state["uselistorder"]:
                raise IRMLError("expected uselistorder directive: " + code)
            if state["body"] is not None and not state["terminated"]:
                # LLParser::parseBasicBlock (18.1.3) reads instructions up
                # to a terminator; LangRef: every basic block ends with a
                # terminator instruction (14.5 節).
                raise IRMLError("expected instruction opcode (a block without "
                                "a terminator before label " + m.group(1) + ")")
            open_block(m.group(1), comment)
            # A comment on the label line (`; preds = ...` included) is kept
            # as a <comment> right after <label> (3.1 節).
            block = define_el.findall("block")[-1]
            # The label line maps to <label>; <body> comes from later lines.
            place_comments(block, carry, trailing, after=block.find("label"))
            carry = []
            continue

        depth = sum(bracket_delta(x) for x in pending_code)
        if pending_code and (depth != 0 or not starts_instruction(code)):
            # A continuation line of the instruction being collected.
            pending_code.append(code)
            pending_index.append(index)
            # Comment-only lines in the middle of an instruction cannot be
            # placed before a line of their own, so they go before the first
            # child of the instruction's element.
            pending_mid.extend(carry)
            pending_comments.extend(trailing)
            carry = []
            continue

        flush()
        pending_code.append(code)
        pending_index.append(index)
        pending_before, pending_comments = carry, trailing
        carry = []

    flush()
    if state["body"] is None:
        # LLParser::parseFunctionBody (18.1.3): "function body requires at
        # least one basic block" (14.5 節).
        raise IRMLError("function body requires at least one basic block")
    if not state["terminated"]:
        raise IRMLError("expected instruction opcode (the last block has no "
                        "terminator)")
    return carry


def split_key_value(text: str) -> tuple[str | None, str]:
    """Split `key: value` at the first top-level colon."""
    depth = 0
    i = 0
    while i < len(text):
        c = text[i]
        if c == '"':
            i = skip_string(text, i)
            continue
        if c in OPEN_BRACKETS:
            depth += 1
        elif c in CLOSE_BRACKETS:
            depth -= 1
        elif c == ":" and depth == 0:
            return text[:i].strip(), text[i + 1:].strip()
        i += 1
    return None, text.strip()


def emit_mdtuple_elem(mdtuple: etree._Element, entry: str,
                      table: "TypeTable") -> etree._Element:
    """One element of `!{ ... }` as `<elem>`:

    * `T v` (a typed value)   -> `<elem><type>T</type><value>v</value></elem>`,
                                 the type as in a type slot (7.10) and the
                                 value as in a value slot (9.5)
    * `!DIExpression(...)`    -> `<elem><DIExpression>..</DIExpression></elem>`
    * `!N`, `!"s"`, `null`    -> the text as written
    """
    node = etree.SubElement(mdtuple, "elem")
    e = entry.strip()
    if e.startswith("!DIExpression(") and e.endswith(")"):
        emit_metadata_value(node, e, table)
        return node
    if not e.startswith("!") and e != "null":
        etype, epos = read_type(e)
        if etype and e[epos:].strip():
            describe_type(node, etype, table)
            emit_value(node, "value", etype, e[epos:].strip(), table)
            return node
    node.text = e
    return node


def emit_metadata_value(node: etree._Element, value: str,
                        table: "TypeTable | None" = None) -> None:
    """Describe the right-hand side of a `!N = ...` definition.

    * `!{ ... }`          -> `<mdtuple>` with one `<elem>` per element
                             (emit_mdtuple_elem)
    * `!7` / `!"text"`    -> `<value>` directly on the definition
    * `!DILocation(...)`  -> `<DILocation>` with `<key>value</key>` per named
                             field and `<value>` per positional one
    """
    value = value.strip()

    if value.startswith("!{") and value.endswith("}"):
        mdtuple = etree.SubElement(node, "mdtuple")
        for entry in split_top_level(value.removeprefix("!{").removesuffix("}")):
            if entry:
                emit_mdtuple_elem(mdtuple, entry, table or TypeTable())
        return

    m = MD_NODE_START_RE.match(value)
    if m:
        end = match_bracket(value, value.index("(", m.start(1)))
        inner = value[value.index("(", m.start(1)) + 1:end - 1]
        node_el = etree.SubElement(node, sanitize_tag(m.group(1)))
        for field in split_top_level(inner):
            if not field:
                continue
            key, val = split_key_value(field)
            if key:
                el(node_el, key, val)
            else:
                el(node_el, "value", val)
        return

    el(node, "value", value)


def emit_type_definition(root: etree._Element, name: str, definition: str,
                         table: TypeTable) -> None:
    """Emit `<ident_struct>` for a `%name = type ...` line.

    The definition is kept as written: single-field structs are *not* peeled
    here, because this is the one place that defines the type's shape.  Every
    field of the `{ ... }` becomes a child of `<member>`, described by the
    core-type rules of chapter 7.
    """
    body = definition.strip()
    fields = None if body == "opaque" else struct_fields(body)
    if body != "opaque" and fields is None:
        # The official 18.1.3 printer only writes struct types as type
        # definitions, and the 18.1.3 LangRef describes `%name = type ...`
        # only for structs; anything else is outside this specification.
        raise IRMLError(
            f"named type {name.strip()} is not a struct type: "
            f"{name.strip()} = type {body}")

    packed = body.startswith("<{") and body.endswith("}>")
    node = etree.SubElement(root,
                            "ident_packed_struct" if packed else "ident_struct")
    el(node, "name", name.strip())
    if body == "opaque":
        etree.SubElement(node, "opaque")
        return

    members = etree.SubElement(node, "members")
    for field in fields:
        render_type(members, field, table)


def render_value_type(parent: etree._Element, type_text: str,
                      table: TypeTable) -> etree._Element:
    """The value type of an `alias` or `ifunc`, as one core-type element.

    Like the type operand of getelementptr, but named types are not expanded
    through <ident_struct>: `%struct.P` is kept as written in
    `<structure>%struct.P</structure>`, also inside arrays and literal
    structs.  A function type becomes
    `<function><type>ret</type><args>...</args></function>`.
    """
    t = type_text.strip()
    ret, pos = read_type(t)
    rest = t[pos:].strip() if ret else ""
    if rest.startswith("(") and match_bracket(rest, 0) == len(rest):
        fn = etree.SubElement(parent, "function")
        describe_type(fn, ret, table)
        args = etree.SubElement(fn, "args")
        for param in split_top_level(rest.removeprefix("(").removesuffix(")")):
            param = param.strip()
            if param == "...":
                etree.SubElement(args, "vararg")
            elif param:
                describe_type(etree.SubElement(args, "arg"), param, table)
        return fn

    return render_type(parent, t, table)


# Sanitizer flags printed by printGlobal in the 18.1.3 AsmWriter.
GLOBAL_SANITIZER_KEYWORDS = {
    "no_sanitize_address", "no_sanitize_hwaddress",
    "sanitize_memtag", "sanitize_address_dyninit",
}


GLOBAL_INLINE_ATTR_TAIL_RE = re.compile(
    r'\s([a-z_]+)(?:\s+\d+|\s*\([^()]*\))?$')
GLOBAL_STRING_ATTR_TAIL_RE = re.compile(r'\s"[^"]*"(?:\s*=\s*"[^"]*")?\s*$')


def emit_global(parent: etree._Element, line: str,
                table: TypeTable) -> list[str]:
    implied: list[str] = []
    node = etree.SubElement(parent, "global")
    m = GLOBAL_DEF_RE.match(line)
    if m:
        name, rhs = m.group(1), line[m.end():]
    else:
        name, _, rhs = line.partition("=")
    el(node, "name", name.strip())
    rhs = rhs.strip()

    # Modifiers before the `global`/`constant` keyword, as (name, value):
    #   dso_local           -> ("dso_local", None)   -> <dso_local/>
    #   thread_local(initialexec)
    #                       -> ("thread_local", "initialexec")
    #   addrspace(1)        -> ("addrspace", "1")    -> <addrspace>1</addrspace>
    flags: list[tuple[str, str | None]] = []
    kind = "global"
    while True:
        rhs = rhs.strip()
        m = WORD_AT_RE.match(rhs)
        if not m:
            break
        word = m.group(0)
        after = rhs[m.end():]
        if word in ("global", "constant", "alias", "ifunc"):
            kind = word
            rhs = after
            break
        if word == "addrspace" or word in LINKAGE_KEYWORDS:
            # `addrspace(1)`, `thread_local(initialexec)`; also written with
            # a space before `(`
            if after.lstrip().startswith("(") and (
                    word == "addrspace" or word == "thread_local"):
                after = after.lstrip()
                end = match_bracket(after, 0)
                flags.append((word, after[1:end - 1].strip()))
                rhs = after[end:]
            else:
                flags.append((word, None))
                rhs = after
            continue
        if re.search(_KW_BEFORE + r"(?:global|constant|alias|ifunc)" + _KW_AFTER,
                     _mask_strings(after)):
            # An unknown word before the `global`/`constant` keyword
            # (`fastcc`): no element; the residual check reports it (14 章).
            rhs = after
            continue
        break
    rhs = rhs.strip()
    el(node, "kind", kind)

    attr_groups: list[str] = []
    rhs = ATTR_GROUP_TAIL_RE.sub(
        lambda m: attr_groups.extend(m.group(1).split()) or "", rhs).strip()
    rhs = rhs.removesuffix(",").strip()
    # String attributes written directly on a global
    # (`@g = global i32 7 "k"="v"`) are taken off the end before the
    # initializer is read.  The 18.1 IR printer writes `#N` instead
    # (printGlobal), so they get no element and the residual check reports
    # them in <unparsed> (11 章).
    string_attrs: list[tuple[str, str | None]] = []
    while True:
        m = GLOBAL_STRING_ATTR_TAIL_RE.search(rhs)
        if not m or re.search(r"(?:section|partition|code_model|gc)\s*$",
                              rhs[:m.start()]):
            break
        a = ATTR_STRING_RE.match(m.group(0).strip())
        string_attrs.insert(0, (a.group(1), a.group(2)))
        rhs = rhs[:m.start()].rstrip().removesuffix(",").strip()
        tail = ATTR_GROUP_TAIL_RE.search(rhs)
        if tail:
            # `#N` written before the string attributes.
            attr_groups[:0] = tail.group(1).split()
            rhs = rhs[:tail.start()].rstrip().removesuffix(",").strip()

    parts = split_top_level(rhs)
    rest_parts = parts[1:]
    if kind in ("alias", "ifunc"):
        # @a = alias <value type>, <aliasee>     (printAlias)
        # @i = ifunc <value type>, <resolver>    (printIFunc)
        # The value type is kept as written, directly under <global>.  The
        # aliasee / resolver is printed with its type unless it is a
        # constant expression.
        if parts:
            render_value_type(node, parts[0], table)
        if len(parts) > 1:
            target = parts[1].strip()
            holder = etree.SubElement(
                node, "aliasee" if kind == "alias" else "resolver")
            ttype, tpos = read_type(target)
            if ttype and target[tpos:].strip():
                describe_type(holder, ttype, table)
                emit_value(holder, "value", ttype, target[tpos:].strip(), table)
            else:
                emit_value(holder, "value", None, target, table)
        rest_parts = parts[2:]
    elif parts:
        type_, pos = read_type(parts[0])
        init = parts[0][pos:].strip()
        if any(f in ("external", "extern_weak") for f, _ in flags):
            # A declaration has no initializer (LLParser::parseGlobal reads
            # one only for a definition linkage); words after the type are
            # attributes of the global, left for the residual check.
            init = ""
        else:
            # Attribute words written after the initializer without a comma
            # (`@a = global i32 0 align 4`) are attributes of the global
            # (parseFnAttributeValuePairs), not part of the initializer.
            while True:
                m = GLOBAL_INLINE_ATTR_TAIL_RE.search(init)
                if not m or m.group(1) not in GLOBAL_INLINE_ATTR_WORDS:
                    break
                init = init[:m.start()].rstrip()
        render_type(node, type_, table, initializer=init, implied=implied)
    # Items after the initializer, in the order 18.1 prints them:
    #   section, partition, code_model, sanitizer flags, comdat, align,
    #   metadata attachments (then `#N`, taken off above).
    metadata: list[tuple[str, str]] = []
    for extra in rest_parts:
        extra = extra.strip()
        if not extra:
            continue
        m = ALIGN_RE.match(extra)
        if m:
            el(node, "align", m.group(1))
            continue
        m = re.match(r'^(section|partition|code_model)\s*(".*")$', extra, re.S)
        if m:
            el(node, m.group(1), _unquote(m.group(2)))
            continue
        if extra in GLOBAL_SANITIZER_KEYWORDS:
            el(node, extra)
            continue
        m = re.match(r"^comdat(?:\s*\(\s*([^)]*?)\s*\))?$", extra)
        if m:
            el(node, "comdat", m.group(1))
            continue
        m = re.match(rf"^({META_RE})\s*({META_RE}|!(?:[A-Za-z][A-Za-z0-9]*)?[{{(].*[}})])$",
                     extra, re.S)
        if m:
            metadata.append((m.group(1), m.group(2)))
            continue
        # Anything else is left out and reported by the residual check.
    for flag, value in flags:
        el(node, flag, value)
    emit_attrs(node, attr_groups)
    emit_metadata(node, metadata)
    return implied


ATTR_STRING_RE = re.compile(
    r'"([^"]*)"(?:\s*=\s*"([^"]*)")?')


# Valueless words of an attribute group that have an element (13 章); the
# XML Schema lists the same words (gen_xsd.py).
GROUP_ATTR_KEYWORDS = FN_ATTR_KEYWORDS | {"allocsize", "allockind", "uwtable"} \
    | PARAM_ATTR_KEYWORDS


def emit_attribute_group(node: etree._Element, body: str) -> None:
    """The attributes of `attributes #N = { ... }`, one element each, in the
    order written.

    Same rules as the function modifiers of 6.3:
      keyword            -> `<noinline/>`
      keyword(args)      -> `<memory>argmem: readwrite</memory>`
      keyword=value      -> `<alignstack>16</alignstack>` (18.1 prints
                            alignstack in a group this way)
    A string attribute:
      "key"="value"      -> `<string_attr><key>key</key><value>value</value>
                            </string_attr>`
      "key"              -> `<string_attr><key>key</key></string_attr>`
    Key and value are kept as written between their quotes.  Anything else
    is left out and reported by the residual check.
    """
    t = body.strip()
    i = 0
    while i < len(t):
        i = _skip_ws(t, i)
        if i >= len(t):
            break
        if t[i] == '"':
            m = ATTR_STRING_RE.match(t, i)
            if m:
                emit_string_attr(node, m.group(1), m.group(2))
                i = m.end()
                continue
        m = WORD_AT_RE.match(t, i)
        if m:
            word = m.group(0)
            j = m.end()
            k = _skip_ws(t, j)
            if t.startswith("(", k):
                # `memory(none)`, also written `memory ( none )`
                end = match_bracket(t, k)
                node.append(attr_element(word, t[k + 1:end - 1]))
                i = end
                continue
            v = re.compile(r"\s*=\s*([^\s\"(){}]+)").match(t, j)
            if v:
                # name=value, e.g. alignstack=16 as printed in a group
                el(node, word, v.group(1))
                i = v.end()
                continue
            if word in GROUP_ATTR_KEYWORDS:
                el(node, word)
            # A word LLVM 18.1 does not print as an attribute (argmemonly,
            # say, which its parser upgrades to memory(...)) is left out and
            # reported as <unparsed> (14.6 節).
            i = j
            continue
        i = _skip_token(t, i)


MODULE_ASM_RE = re.compile(r'^module\s+asm\s*"([^"]*)"\s*$')
# The five selection kinds printed by Comdat::print in the 18.1.3 AsmWriter.
COMDAT_SELECTION_KINDS = ("any", "exactmatch", "largest", "nodeduplicate",
                          "samesize")
COMDAT_DEF_RE = re.compile(
    r'^(\$[-a-zA-Z0-9_.$]+|\$"[^"]*")\s*=\s*comdat\s+('
    + "|".join(COMDAT_SELECTION_KINDS) + r')\s*$')


# A module summary entry printed by printModuleSummaryIndex (18.1.3):
# ^N = module: (...) / gv: (...) / typeid: (...) / typeidCompatibleVTable:
# (...) / flags: N / blockcount: N.
SUMMARY_ENTRY_RE = re.compile(r"^\^\d+\s*=")


# `%name = type ...`; the name may be quoted (`%"class.std::type_info"`),
# as LLLexer accepts and PrintLLVMName prints for names that need it.
TYPE_DEF_RE = re.compile(rf"^({LOCAL_RE})\s*=\s*type(?=[\s<{{\[])\s*(.*)$")


XML_INVALID_RE = re.compile("[\x00-\x08\x0b\x0c\x0e-\x1f]")


def escape_xml_invalid(text: str) -> str:
    """Write characters that XML 1.0 cannot hold as LLVM's `\\XX` escape.

    LLVM 18.1 reads a raw control character inside a quoted name or string
    as itself, and its IR printer writes it as `\\XX`; the escaped form is
    therefore the same IR (14.6 節)."""
    return XML_INVALID_RE.sub(lambda m: "\\%02X" % ord(m.group(0)), text)


def _scan(line: str, in_string: bool) -> tuple[str, str | None, bool]:
    """Split one physical line into (code, comment or None) and report whether
    it ends inside a string literal (a string may span lines)."""
    if '"' not in line:
        if in_string:
            return line, None, True
        i = line.find(";")
        return (line, None, False) if i < 0 else (line[:i], line[i + 1:], False)
    i = 0
    while i < len(line):
        c = line[i]
        if in_string:
            if c == '"':
                in_string = False
        elif c == '"':
            in_string = True
        elif c == ";":
            return line[:i], line[i + 1:], False
        i += 1
    return line, None, in_string


def _escape_in_strings(line: str, in_str: bool = False) -> "tuple[str, bool]":
    """Inside string literals, write a control character (a tab, say) as
    LLVM 18.1 prints it: `\\XX` (printEscapedString).  `in_str` is whether
    the line begins inside a string that began on an earlier line; a `;`
    outside strings begins a comment, which is kept as it is.  Returns the
    line and whether it ends inside a string."""
    if '"' not in line and not in_str:
        return line, False
    out = []
    for i, c in enumerate(line):
        if c == '"':
            in_str = not in_str
            out.append(c)
        elif not in_str and c == ";":
            out.append(line[i:])
            break
        elif in_str and (ord(c) < 0x20 or ord(c) == 0x7F):
            out.append("\\%02X" % ord(c))
        else:
            out.append(c)
    return "".join(out), in_str


def _depth(code: str) -> int:
    depth, i = 0, 0
    while i < len(code):
        c = code[i]
        if c == '"':
            i = skip_string(code, i)
            continue
        if c in OPEN_BRACKETS:
            depth += 1
        elif c in CLOSE_BRACKETS:
            depth -= 1
        i += 1
    return depth


def _brace_depth(code: str, pair: str = "{}") -> int:
    if pair[0] not in code and pair[1] not in code:
        return 0
    depth, i = 0, 0
    while i < len(code):
        c = code[i]
        if c == '"':
            i = skip_string(code, i)
            continue
        if c == pair[0]:
            depth += 1
        elif c == pair[1]:
            depth -= 1
        i += 1
    return depth


def _top_level_has(code: str, ch: str) -> bool:
    depth, i = 0, 0
    while i < len(code):
        c = code[i]
        if c == '"':
            i = skip_string(code, i)
            continue
        if c in OPEN_BRACKETS:
            depth += 1
        elif c in CLOSE_BRACKETS:
            depth -= 1
        elif c == ch and depth == 0:
            return True
        i += 1
    return False


# Where a top-level local assignment starts.  White space is optional on
# both sides of `=` and before the name (`%y = fadd ... %x%z=fsub ...`):
# LLLexer.cpp ends a name at the first character that is not a name
# character, and `%` begins a new token (14.6 節).
ASSIGN_SPLIT_RE = re.compile(rf"\s*(?=(?:{LOCAL_RE}|%\d+)\s*=)")
CODE_AND_LABEL_RE = re.compile(
    r'^(.*\S)\s+([-a-zA-Z0-9_.$]+|"[^"]*"):\s*$', re.S)
LABEL_AND_CODE_RE = re.compile(
    r'^(\s*)([-a-zA-Z0-9_.$]+|"[^"]*"):(\s+)(\S.*)$', re.S)


def _split_assignments(code: str) -> list[str]:
    """Split `%a = ...   %b = ...` (two instructions on one line) at each
    top-level local assignment after the first, with or without white space
    around `=` (`%a=... %b=...`)."""
    cuts = []
    for m in ASSIGN_SPLIT_RE.finditer(code):
        if m.start() > 0 and _depth(code[:m.start()]) == 0 and \
                not _in_string(code, m.start()):
            cuts.append(m.end())
    parts, last = [], 0
    for c in cuts:
        parts.append(code[last:c].rstrip())
        last = c
    parts.append(code[last:])
    return [p for p in parts if p.strip()]


# Opcodes that also begin a constant expression (`getelementptr (...)`,
# `icmp eq (...)`): not a new instruction when a `(` follows their keywords.
CONSTEXPR_OPCODES = {"getelementptr", "trunc", "zext", "sext", "fptrunc",
                     "fpext", "fptoui", "fptosi", "uitofp", "sitofp",
                     "bitcast", "addrspacecast", "inttoptr", "ptrtoint",
                     "icmp", "fcmp", "add", "sub", "mul", "shl", "lshr",
                     "ashr", "and", "or", "xor", "udiv", "sdiv", "urem",
                     "srem", "fadd", "fsub", "fmul", "fdiv", "frem", "fneg",
                     "select", "extractelement", "insertelement",
                     "shufflevector", "extractvalue", "insertvalue"}
# An opcode word that may begin an instruction: after white space or a
# punctuation character that ends the previous instruction (`... @g()ret
# void`; LLLexer.cpp ends a token at `)`), and not followed by a name
# character.
_STMT_START_RE = re.compile(
    r'(?<![-\w.$%@!#^"])(?:(?:tail|musttail|notail)\s+call|'
    + "|".join(sorted(KNOWN_OPCODES - CALL_PREFIXES, key=len, reverse=True))
    + r')(?![-\w.$])')


def _split_unassigned(code: str) -> list[str]:
    """Split a line holding a second instruction that has no `%x =`
    (`store i32 %v, ptr %p, align 4 ret void`) before that instruction's
    opcode (14.6 節).  An opcode word is taken as a new instruction only at
    the top level, outside strings, after something other than `atomicrmw`
    (whose operation names are opcode words too) or a call prefix, and,
    for an opcode that also begins a constant expression, when no `(`
    follows its keywords."""
    masked = _mask_strings(code)
    cuts = []
    for m in _STMT_START_RE.finditer(masked):
        if not masked[:m.start()].strip():
            continue
        before = masked[:m.start()].rstrip()
        # The word before it, also when glued to `=` (`%x=tail call`).
        prev = re.search(r"([A-Za-z_][A-Za-z0-9_]*)$", before)
        if before.endswith("=") or (prev and prev.group(1) in (
                "atomicrmw", "volatile", "tail", "musttail", "notail")):
            continue
        if _depth(masked[:m.start()]) != 0:
            continue
        word = m.group(0).split()[-1]
        if word in CONSTEXPR_OPCODES and re.match(
                r"(?:\s+[a-z_]+)*\s*\(", masked[m.end():]):
            continue
        cuts.append(m.start())
    if not cuts:
        return [code]
    indent = code[:len(code) - len(code.lstrip())]
    parts, last = [], 0
    for c in cuts:
        parts.append(code[last:c].rstrip())
        last = c
    parts.append(code[last:])
    return [parts[0]] + [indent + p for p in parts[1:] if p.strip()]


METADATA_DEF_SPLIT_RE = re.compile(r'(?<=\S)\s*(?=![-a-zA-Z0-9_.$]+\s*=\s*\S)')


GLOBAL_DEF_SPLIT_RE = re.compile(rf'(?<=\S)\s*(?={GLOBAL_RE}\s*=)')


def _split_global_defs(code: str) -> list[str]:
    """Split a module-level line at each top-level `@name =` after the first,
    with or without white space around `=` (`... align 1@"b" = internal
    global ptr @a`, `... align 1@b=internal global ptr @a`)."""
    masked = _mask_strings(code)
    cuts = [(m.start(), m.end()) for m in GLOBAL_DEF_SPLIT_RE.finditer(masked)
            if masked[:m.start()].strip() and _depth(masked[:m.end()]) == 0]
    if not cuts:
        return [code]
    parts, last = [], 0
    for a, b in cuts:
        parts.append(code[last:a].rstrip())
        last = b
    parts.append(code[last:])
    return [x for x in parts if x.strip()]


def _split_metadata_defs(code: str) -> list[str]:
    """Split a module-level line at each top-level `!name =` after the first
    (several metadata definitions written on one line)."""
    if code.lstrip().startswith("@"):
        return _split_global_defs(code)
    if not code.lstrip().startswith("!"):
        return [code]
    cuts = []
    for m in METADATA_DEF_SPLIT_RE.finditer(code):
        if _depth(code[:m.end()]) == 0 and not _in_string(code, m.end()) \
                and code[:m.start()].strip():
            cuts.append((m.start(), m.end()))
    if not cuts:
        return [code]
    parts, last = [], 0
    for a, b in cuts:
        parts.append(code[last:a].rstrip())
        last = b
    parts.append(code[last:])
    return [x for x in parts if x.strip()]


def _in_string(code: str, pos: int) -> bool:
    i = 0
    while i < pos:
        if code[i] == '"':
            j = skip_string(code, i)
            if j > pos:
                return True
            i = j
            continue
        i += 1
    return False


def _body_brace(code: str) -> int | None:
    """Index of the `{` that opens a function body in a `define` statement:
    the last `{` at bracket depth 0 after `@name(...)`, or None."""
    m = re.search(rf"{GLOBAL_RE}|@\d+", code)
    if not m:
        return None
    j = code.find("(", m.end())
    if j < 0:
        return None
    i = match_bracket(code, j)
    depth, found = 0, None
    while i < len(code):
        c = code[i]
        if c == '"':
            i = skip_string(code, i)
            continue
        if c in OPEN_BRACKETS:
            if c == "{" and depth == 0:
                found = i
            depth += 1
        elif c in CLOSE_BRACKETS:
            depth -= 1
        i += 1
    return found


def _closing_brace(text: str) -> int | None:
    """Index of the `}` that closes the body opened just before `text`."""
    depth, i = 0, 0
    while i < len(text):
        c = text[i]
        if c == '"':
            i = skip_string(text, i)
            continue
        if c in OPEN_BRACKETS:
            depth += 1
        elif c in CLOSE_BRACKETS:
            if depth == 0 and c == "}":
                return i
            depth -= 1
        i += 1
    return None


def _split_body_text(text: str) -> list[str]:
    """Cut code of a function body written on one line into statements:
    labels (`entry:`) and instructions (`%x = ...`)."""
    out: list[str] = []
    for piece in _split_assignments(text.strip()):
        rest = piece.strip()
        while rest:
            m = LABEL_AND_CODE_RE.match(rest)
            if m and not rest.startswith(("%", "@", "!", "#")):
                out.append(m.group(2) + ":")
                rest = m.group(4).strip()
                continue
            m = re.match(r'^([-a-zA-Z0-9_.$]+|"[^"]*"):\s*$', rest)
            if m:
                out.append(rest)
                break
            m = CODE_AND_LABEL_RE.match(rest)
            if m and _depth(m.group(1)) == 0:
                out.append("  " + m.group(1))
                out.append(m.group(2) + ":")
                break
            out.append("  " + rest)
            break
    # A second instruction without `%x =` (`call void @f() ret void`).
    return [x for line in out for x in (
        [line] if line.endswith(":") else _split_unassigned(line))]


NAME_CHAR_RE = re.compile(rb"[-a-zA-Z0-9._]")
BARE_NAME_RE = re.compile(r"[-a-zA-Z$._][-a-zA-Z$._0-9]*")


def _unescape_lexed(body: str) -> bytes:
    r"""LLLexer's UnEscapeLexed: `\\` is a backslash, `\XX` a byte."""
    raw = body.encode("utf-8", "surrogateescape")
    out, i = bytearray(), 0
    while i < len(raw):
        if raw[i] == 0x5C:
            if raw[i + 1:i + 2] == b"\\":
                out.append(0x5C)
                i += 2
                continue
            h = raw[i + 1:i + 3]
            if len(h) == 2 and all(c in b"0123456789abcdefABCDEF" for c in h):
                out.append(int(h, 16))
                i += 3
                continue
        out.append(raw[i])
        i += 1
    return bytes(out)


def printed_name(prefix: str, name: bytes) -> str:
    r"""A name as LLVM 18.1 prints it [AsmWriter printLLVMNameWithoutPrefix]:
    without quotes when it does not start with a digit and has only
    letters, digits, `-`, `.` and `_`; otherwise quoted, with every byte
    that is not printable, and `\` and `"`, written as `\XX`
    (printEscapedString)."""
    if name and not name[:1].isdigit() and all(
            NAME_CHAR_RE.fullmatch(name[k:k + 1]) for k in range(len(name))):
        return prefix + name.decode("ascii")
    body = "".join(
        chr(c) if 0x20 <= c < 0x7F and c not in (0x5C, 0x22) else "\\%02X" % c
        for c in name)
    return f'{prefix}"{body}"'


# Tokens the IR printer separates with a space but the lexer reads apart
# without one (14.6 節): `<16x i16>` (a number ends at the first non-digit,
# LexDigitOrNegative) and `i16-1` (an integer type ends at the first
# non-digit, LexIdentifier) and `nsz<4 x double>` (a keyword ends at the
# first character that is not alphanumeric or `_`, LexIdentifier).
_NOT_AFTER = r'(?<![-\w.$%@!#^"])'
GLUED_X_RE = re.compile(_NOT_AFTER + r'(\d+)x(?=\s)')
GLUED_INT_RE = re.compile(_NOT_AFTER + r'(i\d+)(-\d)(?![-\w.$]*:)')
GLUED_KW_RE = re.compile(_NOT_AFTER + r'([A-Za-z_][A-Za-z0-9_]*)(?=[<\[{%@!])')
# `<` `{` and `}` `>` of a packed struct are separate tokens (LLLexer), so
# `< { i32 } >` is `<{ i32 }>`, which the IR printer writes (14.6 節).
SPACED_PACKED_RE = re.compile(r'<(\s+)\{|\}(\s+)>')
# A keyword glued to a following string (`asm"nop"`, `section"x"`); `c"..."`
# is one token (a string constant) and is not split.
GLUED_STR_RE = re.compile(_NOT_AFTER + r'((?!c")[A-Za-z_][A-Za-z0-9_]*)(?=")')
# A keyword whose argument list the IR printer writes right after it
# (`syncscope("x")`, `addrspace(1)`, `memory(none)`, `!DIExpression()`),
# written with a space before `(`; the lexer reads `(` as a separate token
# either way (14.6 節).  Words the printer writes with a space before `(`
# (function types `void (i32)`, constant expressions `bitcast (...)`) are
# not in the list.
_GLUED_PAREN_WORDS = sorted(
    {"syncscope", "addrspace", "blockaddress", "comdat", "target",
     "alignstack", "uwtable", "dereferenceable", "dereferenceable_or_null"}
    | STRUCTURED_ATTRS, key=len, reverse=True)
SPACED_PAREN_RE = re.compile(
    r'(?:' + _NOT_AFTER + r'(?:' + "|".join(_GLUED_PAREN_WORDS) + r')'
    r'|(?<![-\w.$])![A-Z][A-Za-z0-9]*)(\s+)\(')


def normalize_spacing(line: str) -> str:
    code, _ = strip_comment(line)
    masked = _mask_strings(code)
    if not (GLUED_X_RE.search(masked) or GLUED_INT_RE.search(masked)
            or GLUED_KW_RE.search(masked) or SPACED_PACKED_RE.search(masked)
            or SPACED_PAREN_RE.search(masked) or GLUED_STR_RE.search(masked)):
        return line
    # (position, text to insert, number of characters to delete)
    edits = [(m.end(1), " ", 0) for m in GLUED_X_RE.finditer(masked)]
    edits += [(m.end(1), " ", 0) for m in GLUED_INT_RE.finditer(masked)]
    edits += [(m.end(1), " ", 0) for m in GLUED_KW_RE.finditer(masked)]
    edits += [(m.end(1), " ", 0) for m in GLUED_STR_RE.finditer(masked)]
    for m in SPACED_PAREN_RE.finditer(masked):
        edits.append((m.start(1), "", len(m.group(1))))
    for m in SPACED_PACKED_RE.finditer(masked):
        g = 1 if m.group(1) is not None else 2
        edits.append((m.start(g), "", len(m.group(g))))
    new = code
    for pos, ins, drop in sorted(edits, reverse=True):
        new = new[:pos] + ins + new[pos + drop:]
    return new + line.removeprefix(code)


def _spacing_segments(line: str) -> "list[tuple[str, int, int]] | None":
    """normalize_spacing(line) as segments (text, start, end): each piece
    of the result with the slice of `line` it stands for.  None when the
    edits overlap (then no map is kept; `written_slices`)."""
    code, _ = strip_comment(line)
    masked = _mask_strings(code)
    edits = [(m.end(1), " ", 0) for m in GLUED_X_RE.finditer(masked)]
    edits += [(m.end(1), " ", 0) for m in GLUED_INT_RE.finditer(masked)]
    edits += [(m.end(1), " ", 0) for m in GLUED_KW_RE.finditer(masked)]
    edits += [(m.end(1), " ", 0) for m in GLUED_STR_RE.finditer(masked)]
    for m in SPACED_PAREN_RE.finditer(masked):
        edits.append((m.start(1), "", len(m.group(1))))
    for m in SPACED_PACKED_RE.finditer(masked):
        g = 1 if m.group(1) is not None else 2
        edits.append((m.start(g), "", len(m.group(g))))
    segs: list[tuple[str, int, int]] = []
    cur = 0
    for pos, ins, drop in sorted(edits):
        if pos < cur:
            return None
        segs.append((code[cur:pos], cur, pos))
        segs.append((ins, pos, pos + drop))
        cur = pos + drop
    segs.append((line[cur:], cur, len(line)))
    return segs


def _segment_maps(line: str, segs: "list[tuple[str, int, int]]"
                  ) -> tuple[str, list[int], list[int]]:
    """The text the segments make, and for each position in it (0 to its
    length) the least and the greatest position in `line` it stands for."""
    new = "".join(t for t, _, _ in segs)
    lo = [len(line)] * (len(new) + 1)
    hi = [0] * (len(new) + 1)
    n0 = 0
    for text, a, b in segs:
        if text == line[a:b]:
            pairs = [(n0 + t, a + t, a + t) for t in range(len(text) + 1)]
        else:
            pairs = [(n0, a, b if not text else a)]
            pairs += [(n0 + t, a, b) for t in range(1, len(text))]
            if text:
                pairs.append((n0 + len(text), b, b))
        for x, l, h in pairs:
            lo[x] = min(lo[x], l)
            hi[x] = max(hi[x], h)
        n0 += len(text)
    return new, lo, hi


def normalize_line(line: str) -> str:
    """normalize_names(normalize_spacing(line)).  When that changes the
    line, the line before the change and the position maps between the two
    are kept in `_WRITTEN` under the next index (the index of this line in
    the result of logical_lines), for `written_slices`."""
    new = normalize_names(normalize_spacing(line))
    if new != line:
        k = _NORMALIZED_COUNT[0]
        maps = None
        segs = _spacing_segments(line)
        if segs is not None:
            mid, lo1, hi1 = _segment_maps(line, segs)
            segs2 = _name_segments(mid) or [(mid, 0, len(mid))]
            fin, lo2, hi2 = _segment_maps(mid, segs2)
            if fin == new:
                maps = ([lo1[v] for v in lo2], [hi1[v] for v in hi2])
        if maps is not None:
            _WRITTEN[k] = (line, maps[0], maps[1])
    _NORMALIZED_COUNT[0] += 1
    return new


_NORMALIZED_COUNT = [0]


def normalize_names(line: str) -> str:
    segs = _name_segments(line)
    return line if segs is None else "".join(t for t, _, _ in segs)


def _name_segments(line: str) -> "list[tuple[str, int, int]] | None":
    """Write `%`/`@`/`$` names and block labels as LLVM 18.1 prints them
    (14.6): `%"foo"` becomes `%foo`, `%a$b` becomes `%"a$b"`.  Strings that
    are not names (`c"..."`, `!"..."`, attribute strings) are left alone.

    Returns the result as segments (text, start, end) of `line`
    (`_segment_maps`), or None when the code of the line has no `"` and no
    `$` (then nothing can need rewriting)."""
    code, comment = strip_comment(line)
    if '"' not in code and "$" not in code:
        return None
    out: list[tuple[str, int, int]] = []
    i, n = 0, len(code)
    label_pos = len(code) - len(code.lstrip())
    m = re.match(r"\s*([-a-zA-Z$._0-9]+):(?=\s|$)", code)
    if m and "$" in m.group(1):
        # A label with `$`, written without quotes (`$N:`).
        out.append((code[:m.start(1)], 0, m.start(1)))
        out.append((printed_name("", m.group(1).encode()), m.start(1), m.end(1)))
        i = m.end(1)
    while i < n:
        c = code[i]
        if c == '"':
            j = skip_string(code, i)
            prev = code[i - 1] if i else ""
            is_name = prev != "" and prev in "%@$" and (
                i < 2 or not (code[i - 2].isalnum() or code[i - 2] in "_.-"))
            is_label = (i == label_pos and j < n and code[j] == ":"
                        and code[j + 1:j + 2] in ("", " ", "\t"))
            body = code[i + 1:j - 1] if j - i >= 2 and code[j - 1] == '"' else None
            if body is not None and body and (is_name or is_label):
                printed = printed_name("", _unescape_lexed(body))
                if is_name:
                    # `prev` (the `%`, `@` or `$` before the string) is the
                    # last piece; the name replaces both.
                    _, a, _ = out[-1]
                    out[-1] = (prev + printed, a, j)
                else:
                    out.append((printed, i, j))
            else:
                out.append((code[i:j], i, j))
            i = j
            continue
        if c in "%@$" and (i == 0 or not (code[i - 1].isalnum()
                                          or code[i - 1] in "_.-$")):
            m = BARE_NAME_RE.match(code, i + 1)
            if m and "$" in m.group(0) and not m.group(0)[:1].isdigit():
                out.append((printed_name(c, m.group(0).encode()), i, m.end()))
                i = m.end()
                continue
        out.append((c, i, i + 1))
        i += 1
    out.append((line.removeprefix(code), len(code), len(line)))
    return out


# A keyword as a whole token: the lexer ends a keyword at a character that
# cannot be in it (LexIdentifier), so it may be written next to `=`, `,`,
# `(`, `[`, ... without a space (`@g=global i32 0`), but not inside a name
# (`@global`, `%x.global`) or another word.
_KW_BEFORE = r'(?<![-\w.$%@!#^"])'
_KW_AFTER = r'(?![-\w.$])'


# A line that is only a `@` `%` `$` `!` `^` name (quoted or not; a metadata
# name may hold `\` escapes, LLLexer.cpp LexExclaim).
TOP_LEVEL_NAME_ONLY_RE = re.compile(r'[%@$!^](?:"[^"]*"|[-A-Za-z$._0-9\\]+)')


# The start of a module-level statement: a keyword that begins one, or a
# `%` `@` `$` `!` `^` name followed by `=` (LLParser.cpp 18.1.3:
# parseTopLevelEntities, parseTargetDefinitions).
STATEMENT_START_RE = re.compile(
    r'\s*(?:(?:declare|define|module|attributes|uselistorder_bb|uselistorder|'
    r'target|source_filename)(?![-\w.$])|'
    r'[%@$!^](?:"[^"]*"|[-A-Za-z$._0-9\\]+)\s*=)')


def _global_needs_more(a: str) -> bool:
    """Whether `a` is a global variable definition that has its `global` or
    `constant` keyword but stops before its initializer: after the keyword
    there is no type yet, or only a type and the linkage is not `external`
    or `extern_weak`.  LLParser::parseGlobal (18.1.3) reads an initializer
    unless the linkage is one of those two (isValidDeclarationLinkage)."""
    if not re.match(rf"{GLOBAL_RE}\s*=", a):
        return False
    masked = _mask_strings(a)
    m = re.search(_KW_BEFORE + r"(?:global|constant)" + _KW_AFTER, masked)
    if not m:
        return False
    rest = a[m.end():]
    if not rest.strip():
        # The type is always required.
        return True
    if re.search(_KW_BEFORE + r"(?:external|extern_weak)" + _KW_AFTER,
                 masked[:m.start()]):
        return False
    try:
        _, pos = read_type(rest)
    except Exception:
        return False
    return not rest[pos:].strip()


def logical_lines(text: str) -> list[str]:
    """Re-cut the physical lines of a .ll into one line per statement.

    LLVM 18.1 reads a newline as white space, so a statement may span lines
    and a line may hold several statements; its IR printer writes one
    statement per line (switch and landingpad aside).  Lines the printer
    could have written are returned unchanged.  Otherwise (14.6 節):

    * a string literal that spans lines is joined with its newlines kept;
    * outside function bodies, a statement continues while its brackets are
      open, while it ends with `,` or `=` or a word that takes a value
      (`section`, `align`, ...), while a `declare` has no `@` name yet, a
      global has no `global`/`constant`/`alias`/`ifunc` keyword yet or stops
      before its initializer (`_global_needs_more`), while the line is a
      name alone, or when the next line starts with `,` `[` `(` `<` `{`, a
      function attribute word or `#N`; the pieces are joined with a space;
    * in a function body, a label followed by code on the same line, and a
      second `%x = ...` on the same line, start lines of their own;
    * `define ... { ... }` on one line is cut into header, body and `}`.

    Comments at the end of joined lines (all but the last) become
    comment-only lines before the statement.
    """
    # Only `\n` ends a line for the LLVM lexer (a `\r` before it is white
    # space); str.splitlines would also cut at U+0085, U+2028, ... which may
    # occur raw inside a string literal.
    src = escape_xml_invalid(text)
    physical = re.split(r"\r?\n", src)
    if physical and physical[-1] == "":
        physical.pop()
    phys, in_str = [], False
    for x in physical:
        y, in_str = _escape_in_strings(x, in_str)
        phys.append(y)
    out: list[str] = []
    _PHYSICAL.clear()
    in_body = False
    i = 0
    n = len(phys)
    while i < n:
        line = phys[i]
        code, comment, in_str = _scan(line, False)
        i += 1
        if not code.strip():
            out.append(line)
            _PHYSICAL[len(out) - 1] = line
            continue
        parts = [code]
        comments: list[str] = [comment] if comment is not None else []
        joined = False

        def continues(acc: str, in_str: bool) -> bool:
            if in_str:
                return True
            if in_body:
                # An instruction whose brackets are still open (a constant
                # spanning lines, or a switch table): a line `}` inside it
                # must not be taken for the end of the function.
                # Also an instruction whose line ends with `,` or whose next
                # line starts with `(` or `,` (an operand continues).
                if (_brace_depth(acc) > 0 or _brace_depth(acc, "()") > 0
                        or acc.rstrip().endswith(",")):
                    return True
                # An operand bundle list `[` left open (a switch table is
                # joined later, keeping its comments in place).
                if _brace_depth(acc, "[]") > 0 and not re.match(
                        rf"\s*(?:{LOCAL_RE}\s*=\s*)?switch\b", acc):
                    return True
                if i < n:
                    nxt, _, _ = _scan(phys[i], False)
                    return nxt.lstrip().startswith(("(", ","))
                return False
            a = acc.strip()
            if a.startswith("define"):
                # The header runs up to the `{` that opens the body.
                return _body_brace(a) is None
            if _depth(a) > 0:
                return True
            if a.endswith((",", "=")):
                return True
            # A keyword whose value is on the next line (`section` /
            # `"llvm.metadata"`), or a global whose `global`/`constant`
            # keyword is on the next line.
            if re.search(_KW_BEFORE + r"(?:section|partition|code_model|gc|align|"
                         r"prefix|prologue|personality)$", _mask_strings(a)):
                return True
            if re.match(rf"{GLOBAL_RE}\s*=", a) and not re.search(
                    _KW_BEFORE + r"(?:global|constant|alias|ifunc)" + _KW_AFTER,
                    _mask_strings(a)):
                return True
            if a.startswith("declare") and not _top_level_has(a, "@"):
                return True
            if i < n:
                # No module-level statement starts with these: the next line
                # continues this one (`@g = global [4 x i8]` / `[i8 1, ...]`).
                nxt, _, _ = _scan(phys[i], False)
                if nxt.lstrip().startswith((",", "[", "(", "<", "{")):
                    return True
                # Function attributes on the next line (`declare void @f()`
                # / `    memory(read)`): no module-level statement starts with
                # an attribute word or `#N`.
                w = re.match(r"\s*([A-Za-z_][A-Za-z0-9_]*|#\d)", nxt)
                if w and (w.group(1) in FN_ATTR_KEYWORDS
                          or w.group(1) in LEGACY_FN_ATTRS
                          or w.group(1).startswith("#")):
                    return True
            # A global whose initializer (or type) is on the next line
            # (`@g = global i32` / `0, align 4`), unless the next line starts
            # a statement of its own (then the global is left as it is,
            # without an initializer, which irml_parse_module reports as
            # wrong IR, 11 章; `@v = dllimport global i32` / `define ...`).
            if _global_needs_more(a):
                # The next line with code, past comment-only lines.
                j = i
                while j < n and not _scan(phys[j], False)[0].strip():
                    j += 1
                if j < n and not STATEMENT_START_RE.match(
                        _scan(phys[j], False)[0]):
                    return True
            # A name alone (`@q` / `= global i32 3`): no statement is a name
            # without what follows it.
            if TOP_LEVEL_NAME_ONLY_RE.fullmatch(a):
                return True
            return False

        while i < n and continues("".join(parts), in_str):
            nxt = phys[i]
            i += 1
            if in_str:
                c2, cm2, in_str = _scan(nxt, True)
                # The line break inside the string is the byte 0x0A, which
                # LLVM 18.1 prints as \0A.
                parts.append("\\0A" + c2)
            else:
                c2, cm2, in_str = _scan(nxt, False)
                parts.append(" " + c2.strip())
            if cm2 is not None:
                comments.append(cm2)
            joined = True

        code = "".join(parts)
        if joined:
            for c in comments[:-1]:
                out.append(";" + c)
            tail = comments[-1] if comments else None
        else:
            tail = comment
        stmts = [code] if not joined else [code.strip()]

        stripped = code.strip()
        opens_body = False
        if not in_body and stripped.startswith("define"):
            k = _body_brace(stripped)
            if k is not None:
                opens_body = True
                rest = stripped[k + 1:].strip()
                if rest:
                    # Code after the `{` of the header: the start of the
                    # body, or the whole body and `}` (a one-line function).
                    close = _closing_brace(rest)
                    if close is not None:
                        stmts = [stripped[:k + 1]] + \
                            _split_body_text(rest[:close]) + ["}"]
                        opens_body = False
                    else:
                        stmts = [stripped[:k + 1]] + _split_body_text(rest)
                    joined = True
        elif not in_body:
            # Several metadata definitions on one line: `!9 = !{null}!10 = ...`.
            pieces = _split_metadata_defs(code.strip() if joined else code)
            if len(pieces) > 1:
                stmts, joined = pieces, True
        elif in_body and stripped != "}" and stripped.endswith("}") and \
                _brace_depth(stripped) < 0:
            # The `}` that ends the function written after the last
            # instruction (`ret void}`).
            stmts = _split_body_text(stripped.removesuffix("}")) + ["}"]
            joined = True
            stripped = "}"
        elif in_body:
            # An instruction followed by the next block's label on one line.
            m = CODE_AND_LABEL_RE.match(code)
            if m and _depth(m.group(1)) == 0 and \
                    not _in_string(code, m.start(2)):
                code = m.group(1)
                stmts = [code, m.group(2) + ":"]
                joined = True
                tail_label = True
            else:
                tail_label = False
            m = None if tail_label else LABEL_AND_CODE_RE.match(code)
            if m and not code.lstrip().startswith(("%", "@", "!", "#")):
                stmts = [m.group(1) + m.group(2) + ":", m.group(1) + m.group(4)]
                joined = True
            pieces = []
            for st in stmts:
                for piece in _split_assignments(st):
                    pieces.extend(_split_unassigned(piece))
            if len(pieces) != len(stmts):
                stmts, joined = pieces, True

        if not joined:
            out.append(line)
            _PHYSICAL[len(out) - 1] = line
        else:
            for k, st in enumerate(stmts):
                last = k == len(stmts) - 1
                out.append(st + (";" + tail if last and tail is not None else ""))

        if opens_body:
            in_body = True
        elif in_body and stripped == "}":
            in_body = False
    _WRITTEN.clear()
    _NORMALIZED_COUNT[0] = 0
    return [normalize_line(x) for x in out]


# For each logical line that is one physical line of the input, unchanged by
# logical_lines (no joining or splitting), that physical line as written,
# before the spacing and name normalizations (normalize_spacing,
# normalize_names).  Module-level <unparsed> and <summary> keep the line as
# written (14.1 節、13.5 節).  Filled by logical_lines.
_PHYSICAL: dict[int, str] = {}


def irml_parse_module(text: str) -> etree._Element:
    """Parse textual LLVM IR and return the root <LLVM-IRML> element."""
    root = etree.Element("LLVM-IRML")
    header = etree.SubElement(root, "header")

    global _TABLE
    table = TypeTable()
    _TABLE = table
    lines = logical_lines(text)
    _LINES[:] = lines

    # First pass: collect type definitions so sizes can be resolved.
    for line in lines:
        code, _ = strip_comment(line)
        code = code.strip()
        spans = typed_pointer_spans(code)
        if spans:
            # LLVM 18.1 has only the opaque `ptr` (14.5 節).
            a, b = spans[0]
            raise IRMLError(f"typed pointer {code[a:b]} is not LLVM 18.1 IR "
                            f"(use ptr): {code}")
        m = TYPE_DEF_RE.match(code)
        if m:
            table.add(m.group(1), m.group(2))

    # A section container holds a run of consecutive items of the same kind.
    # An item is added to the last top-level element if that is a section of
    # its kind; otherwise a new section is started.  So every line keeps its
    # place relative to every other line of the .ll (3 章): a `declare`
    # between two `define`s gets its own <declarations> between them.
    def section(name: str) -> etree._Element:
        if len(root) and root[-1].tag == name:
            return root[-1]
        return etree.SubElement(root, name)

    pending_func_attrs: str | None = None
    header_done = False          # a top-level entity has been read (4 章)
    summary: list = []
    # IR comments not mapped elsewhere (`; ModuleID` and `; Function Attrs:`
    # are) are kept as <comment> elements (3.1 節) before the first child
    # of the element their line maps to; a comment-only line goes with the
    # next line.  `carry` holds comment-only lines not yet placed.
    carry: list[str] = []
    # The raw comment-only lines in `carry`, for the module summary, which
    # keeps them verbatim as <line>s (13.5 節); and whether the last code
    # line was a summary entry (then comment-only lines at the end of the
    # file go into <summary> too).
    carry_raw: list[str] = []
    last_was_summary = False

    i = 0
    while i < len(lines):
        raw = lines[i]
        # The line as written, for the elements that keep it (14.1 節).
        written = _PHYSICAL.get(i, raw)
        _CTX[:] = [i]
        code, comment = strip_comment(raw)
        has_comment = len(code) < len(raw)
        code = code.strip()
        i += 1
        trailing = [comment] if has_comment else []
        if code:
            before_raw, carry_raw = carry_raw, []
            last_was_summary = bool(SUMMARY_ENTRY_RE.match(code))

        if not code:
            m = MODULE_ID_RE.match(comment)
            if m:
                header.set("ModuleID", m.group(1))
                continue
            m = FUNC_ATTRS_RE.match(comment)
            if m:
                pending_func_attrs = m.group(1).strip()
                continue
            if has_comment:
                carry.append(comment)
                carry_raw.append(written)
            continue

        # Header lines (4 章): `source_filename = "..."` and
        # `target <name> = "..."`.  A line of another form falls through and
        # is kept as a module-level <unparsed> line (14.1 節).  These lines
        # are read only at the start of the module: LLParser::Run (18.1.3)
        # reads them with parseTargetDefinitions before the other top-level
        # entities, and parseTopLevelEntities reports a later one as
        # "expected top-level entity"; such a line is wrong IR (14.5 節).
        m = HEADER_LINE_RE.match(code.strip())
        if m and header_done:
            raise IRMLError(f"expected top-level entity (a header line after "
                            f"the other statements): {code}")
        if m:
            attr = "source_filename" if m.group(1) else "target_" + m.group(2)
            header.set(attr, _unquote(m.group(3)))
            place_comments(header, header_comments(attr, carry),
                           header_comments(attr, trailing))
            carry = []
            continue
        header_done = True

        if SUMMARY_ENTRY_RE.match(code):
            # A module summary entry (^N = ...): not part of the IR module
            # itself (ModuleSummaryIndex), so it is not mapped to elements.
            # The whole line, its trailing IR comment (`; guid = ...`)
            # included, is kept verbatim as a <line> of <summary>, the last
            # child of the root (13.5 節).  The comment-only lines right
            # before it are kept verbatim as <line>s of <summary> too.
            summary.extend(before_raw)
            summary.append(written)
            carry = []
            continue

        m = MODULE_ASM_RE.match(code)
        if m:
            # module asm "...": one line of the module-level inline asm,
            # which 18.1 prints split at newlines (printModule).
            node = el(section("module_asms"), "module_asm", m.group(1))
            node.set(IMPLIED_ATTR, "module\nasm")
            report_unparsed(node, code)
            place_comments(node, carry, trailing)
            carry = []
            continue

        m = COMDAT_DEF_RE.match(code)
        if m:
            # $name = comdat <selection kind>   (Comdat::print)
            node = etree.SubElement(section("comdats"), "comdat")
            el(node, "name", m.group(1))
            el(node, "selection", m.group(2))
            report_unparsed(node, code)
            place_comments(node, carry, trailing)
            carry = []
            continue

        m = TYPE_DEF_RE.match(code)
        if m:
            emit_type_definition(root, m.group(1), m.group(2), table)
            report_unparsed(root[-1], code, table)
            place_comments(root[-1], carry, trailing)
            carry = []
            continue

        if code.startswith("define"):
            head = code
            head_ctx = [i - 1]
            head_before, head_comments = carry, trailing
            carry = []
            while not head.rstrip().endswith("{") and i < len(lines):
                hcode, hcomment = strip_comment(lines[i])
                if len(hcode) < len(lines[i]):
                    head_comments.append(hcomment)
                head += " " + hcode.strip()
                head_ctx.append(i)
                i += 1
            body: list[str] = []
            body_index: list[int] = []
            close_comments: list[str] = []
            closed = False
            while i < len(lines):
                line = lines[i]
                ccode, ccomment = strip_comment(line)
                if ccode.strip() == "}":
                    if len(ccode) < len(line):
                        close_comments.append(ccomment)
                    i += 1
                    closed = True
                    break
                body.append(line)
                body_index.append(i)
                i += 1
            if not closed:
                # LLParser::parseFunctionBody (18.1.3): "found end of file
                # when expecting more instructions" (14.5 節).
                raise IRMLError("found end of file when expecting more "
                                "instructions: " + head)
            define = etree.SubElement(root, "define")
            emit_signature(define, head.removeprefix("define").rstrip().removesuffix("{"),
                           table)
            # Comment-only lines just before `}` stay at the end of the
            # function body (after the last block).
            close_before = emit_function_body(define, body, table, body_index)
            # The `; Function Attrs:` comment belongs to this function; it is
            # written last so the signature and body stay at the front.
            attrs_node = etree.SubElement(define, "Function_Attrs")
            if pending_func_attrs is not None:
                attrs_node.set("description", pending_func_attrs)
                pending_func_attrs = None
            # Only the header is checked; the body is covered per instruction.
            _CTX[:] = head_ctx
            report_unparsed_header(define, head.rstrip().removesuffix("{"), table)
            tail = define.find("Function_Attrs")
            for text in close_before:
                tail.addprevious(comment_element(text))
            # The header line maps to the children up to <metadata>; the
            # closing `}` line to the end of <define>.
            place_comments(define, head_before, head_comments,
                           after=define.find("metadata"))
            attach_comments(define, close_comments)
            continue

        if code.startswith("declare"):
            node = etree.SubElement(section("declarations"), "declare")
            emit_signature(node, code.removeprefix("declare"), table)
            attrs_node = etree.SubElement(node, "Function_Attrs")
            if pending_func_attrs is not None:
                attrs_node.set("description", pending_func_attrs)
                pending_func_attrs = None
            report_unparsed(node, code, table)
            place_comments(node, carry, trailing)
            carry = []
            continue

        if USELISTORDER_RE.match(code):
            node = emit_uselistorder(section("uselistorders"), code, table)
            place_comments(node, carry, trailing)
            carry = []
            continue

        m = re.match(r"^attributes\s*(#\d+)\s*=\s*\{(.*)\}\s*$", code)
        if m:
            node = etree.SubElement(section("attribute_groups"),
                                    "attribute_group")
            el(node, "id", m.group(1))
            emit_attribute_group(node, m.group(2))
            report_unparsed(node, code)
            place_comments(node, carry, trailing)
            carry = []
            continue

        if code.startswith("!"):
            key, _, value = code.partition("=")
            named = not re.match(r"^!\d+$", key.strip())
            node = etree.SubElement(
                section("metadata_defs"),
                "named_metadata" if named else "metadata_def")
            el(node, "name", key.strip())
            value = value.strip()

            if named:
                if value.startswith("!{") and value.endswith("}"):
                    # `!llvm.module.flags = !{!0, !1}` -> one <node> per entry.
                    nodes = etree.SubElement(node, "nodes")
                    for entry in split_top_level(
                            value.removeprefix("!{").removesuffix("}")):
                        if entry:
                            el(nodes, "node", entry)
                else:
                    el(node, "value", value)
                report_unparsed(node, code)
                place_comments(node, carry, trailing)
                carry = []
                continue

            # Storage keywords written before the `!` go in the `storage`
            # attribute, matching LLVM's StorageType { Uniqued, Distinct,
            # Temporary }.  Absence of the attribute means uniqued.
            storage: list[str] = []
            while True:
                m = MD_STORAGE_WORD_RE.match(value)
                if not m:
                    break
                storage.append(m.group(1))
                value = value[m.end():].strip()
            if storage:
                node.set("storage", " ".join(storage))
            emit_metadata_value(node, value, table)
            report_unparsed(node, code, table)
            place_comments(node, carry, trailing)
            carry = []
            continue

        if code.startswith("@"):
            globals_el = section("globals")
            implied = emit_global(globals_el, code, table)
            report_unparsed(globals_el[-1], code, table, implied)
            place_comments(globals_el[-1], carry, trailing)
            carry = []
            continue

        # The line as written, its comment included, is kept as it is.
        node = el(section("unparsed"), "line", written)
        place_comments(node, carry, [])
        carry = []

    # Module summary entries: one <summary>, the last child of the root,
    # holding a <line> per line in input order (13.5 節): the entries and the
    # comment-only lines before them, and the comment-only lines at the end
    # of the file when the last code line is an entry.
    if last_was_summary:
        summary.extend(carry_raw)
        carry = []
    if summary:
        box = etree.SubElement(root, "summary")
        for line in summary:
            el(box, "line", line)

    # Comment-only lines at the end of the file have no next line: they go
    # at the end of the root, after <summary> if there is one.
    for text in carry:
        root.append(comment_element(text))

    # Residual-check bookkeeping only; not part of LLVM-IRML.
    for element in root.iter():
        if isinstance(element.tag, str) and IMPLIED_ATTR in element.attrib:
            del element.attrib[IMPLIED_ATTR]
    missing = missing_initializers(root)
    if missing:
        names = ", ".join(n.findtext("name") or "" for n in missing)
        raise IRMLError(f"global variable without an initializer: {names}")
    normalize_metadata_spacing(root)
    check_delimiters(root)
    return root


class IRMLInternalError(Exception):
    """The converter was about to output XML that breaks a rule of the
    spec that it must keep (3.2 節); reported with exit code 2 (14.5 節)."""


# White space, `,`, `;` and `|` separate tokens in IR and appear in the
# content of an element only in the exceptions of 3.2 節 (the same rule as
# the pattern "delimiters" of LLVM-IRML.sch).
DELIMITERS = frozenset(" \t\n\r,;|")


UNQUOTED_STRING_TAGS = frozenset({"asm_string", "constraints", "module_asm",
                                  "section", "partition", "gc", "code_model",
                                  "syncscope"})


METADATA_ANCESTORS = frozenset({"metadata_def", "named_metadata", "summary"})


FREE_TAGS = frozenset({"unparsed", "comment"})


def delimiter_allowed(e: etree._Element, text: str) -> bool:
    """Whether `text`, the content of the element `e` with no child
    element, may hold a delimiter (the exceptions of 3.2 節)."""
    return content_kind(e, text) is not None


def content_kind(e: etree._Element, text: str) -> "str | None":
    """Which exception of 3.2 節 the content `text` of the element `e`
    (with no child element) falls in: "quoted" (a quoted string or name),
    "string" (an element holding a string without its quotes),
    "metadata" (metadata contents), "free" (<unparsed>, <comment>), or
    None."""
    # A quoted string or name, with a `% @ $ ! c` prefix or none.
    if text.count('"') == 2 and text.endswith('"') and (
            text.startswith('"') or (text[1:2] == '"' and text[0] in "%@$!c")):
        return "quoted"
    parent = e.getparent()
    ptag = parent.tag if parent is not None else None
    # An element holding a string without its quotes.
    if e.tag in UNQUOTED_STRING_TAGS or ptag == "string_attr" or \
            (e.tag == "tag" and ptag == "bundle") or \
            (e.tag == "name" and ptag == "target_ext"):
        return "string"
    # Metadata contents (checked after <unparsed> and <comment>).
    metadata = text.startswith("!") or (
        e.tag == "value" and ptag == "data" and
        parent.getparent() is not None and parent.getparent().tag == "metadata")
    if e.tag in FREE_TAGS or any(a.tag in FREE_TAGS for a in e.iterancestors()):
        return "free"
    if metadata:
        return "metadata"
    for a in e.iterancestors():
        if a.tag in METADATA_ANCESTORS or a.tag.startswith("DI"):
            return "metadata"
    return None


# A string (with its prefix), a word (names, numbers, keywords), or one
# punctuation character.  `...` and `-1`, `1.0e+10`, `^0`, `#0` are words.
MD_TOKEN_RE = re.compile(r'[!c%@$]?"[^"]*"|[-A-Za-z0-9_.$#^!%@+]+|[{}()\[\]<>,:=*|]')


# Words after which `(` is written without a space (the rest, such as the
# opcodes of constant expressions and function types, take a space).
MD_GLUED_PAREN = {"addrspace", "blockaddress", "dso_local_equivalent", "no_cfi",
               "comdat", "align", "alignstack", "vscale_range", "allocsize"}


def canonical_metadata(text: str, md_brace: bool = False) -> str:
    """`text`, metadata contents kept as text, with the spacing between its
    tokens that the IR printer writes (14.6 節): `, ` and `: ` between
    items, ` | ` between flags, no space inside `()`, `[]`, `<>` and the
    `{}` of a metadata node (`!{...}`, and the whole `{...}` when
    `md_brace`, as in `operands:` of `!GenericDINode`), a space inside the
    `{}` of a structure, and one space between other tokens.  Strings are
    kept as they are.  LLLexer.cpp skips white space between tokens, so
    this does not change the meaning.  Text that is not made of these
    tokens is returned as it is."""
    toks = MD_TOKEN_RE.findall(text)
    if "".join(toks) != _without_spaces(text):
        return text            # something not tokenized: leave as written
    out = []
    stack = []                 # kinds of the open brackets: "md", "st", "(", "[", "<"
    prev = None
    for i, t in enumerate(toks):
        if prev is None:
            sep = ""
        elif t == ",":
            sep = ""
        elif prev == ",":
            sep = " "
        elif t == ":":
            sep = ""
        elif prev == ":":
            sep = " "
        elif t in ("|", "=") or prev in ("|", "="):
            sep = " "
        elif prev == "{":
            sep = "" if (stack and stack[-1] == "md") or t == "}" else " "
        elif t == "}":
            sep = "" if stack and stack[-1] == "md" else " "
        elif t == "{":
            sep = "" if prev in ("!", "<", "(", "[") else " "
        elif t == "(":
            sep = "" if (prev.startswith("!") or prev in MD_GLUED_PAREN or prev in ("(", "[", "<")) else " "
        elif t in (")", "]", ">"):
            sep = ""
        elif prev in ("(", "[", "<"):
            sep = ""
        else:
            sep = " "
        out.append(sep + t)
        if t == "{":
            stack.append("md" if prev == "!" or (md_brace and prev is None) else "st")
        elif t in ("(", "[", "<"):
            stack.append(t)
        elif t in ("}", ")", "]", ">") and stack:
            stack.pop()
        prev = t
    return "".join(out)


MD_STRING_RE = re.compile(r'[!c%@$]?"[^"]*"')


def _without_spaces(text):
    """`text` with the white space outside strings removed."""
    parts = MD_STRING_RE.split(text)
    strs = MD_STRING_RE.findall(text)
    out = []
    for i, p in enumerate(parts):
        out.append(re.sub(r"\s+", "", p))
        if i < len(strs):
            out.append(strs[i])
    return "".join(out)


MD_SPACING_CHARS_RE = re.compile(r'[\s,|:=({\[<;]')


def normalize_metadata_spacing(root: etree._Element) -> None:
    """Give the metadata contents kept as text (3.2 節) the IR printer's
    spacing (canonical_metadata).  In a <line> of <summary>, only the code
    before a comment is changed."""
    for e in root.iter():
        if not isinstance(e.tag, str) or len(e) or not e.text:
            continue
        text = e.text
        if not MD_SPACING_CHARS_RE.search(text) or content_kind(e, text) != "metadata":
            continue
        if e.tag == "line" and any(a.tag == "summary" for a in e.iterancestors()):
            # A line of <summary> (13.5 節): the code gets the IR printer's
            # spacing, the comment is kept, and the white space before the
            # line, which does not change the meaning, is removed.
            code, comment = strip_comment(text)
            has_comment = text.removeprefix(code).startswith(";")
            if not code.strip():
                new = ";" + comment if has_comment else text.strip()
            else:
                new = canonical_metadata(code.strip())
                if has_comment:
                    new += " ;" + comment
        else:
            parent = e.getparent()
            new = canonical_metadata(text, md_brace=(
                e.tag == "operands" and parent is not None and parent.tag == "GenericDINode"))
        if new != text:
            e.text = new


def check_delimiters(root: etree._Element) -> None:
    """Raise IRMLInternalError if the content of an element holds a
    delimiter outside the exceptions of 3.2 節."""
    bad = []
    for e in root.iter():
        if not isinstance(e.tag, str) or len(e):
            continue
        text = e.text or ""
        if not text.strip() or DELIMITERS.isdisjoint(text):
            continue
        if not delimiter_allowed(e, text):
            bad.append(f"<{e.tag}> {text!r} at {root.getroottree().getpath(e)}")
    if bad:
        more = f" (and {len(bad) - 1} more)" if len(bad) > 1 else ""
        raise IRMLInternalError(
            f"3.2: the content of an element holds a delimiter: {bad[0]}{more}")


def check_delimiters(root: etree._Element) -> None:
    """Raise IRMLInternalError if the content of an element holds a
    delimiter outside the exceptions of 3.2 節."""
    bad = []
    for e in root.iter():
        if not isinstance(e.tag, str) or len(e):
            continue
        text = e.text or ""
        if not text.strip() or DELIMITERS.isdisjoint(text):
            continue
        if not delimiter_allowed(e, text):
            bad.append(f"<{e.tag}> {text!r} at {root.getroottree().getpath(e)}")
    if bad:
        more = f" (and {len(bad) - 1} more)" if len(bad) > 1 else ""
        raise IRMLInternalError(
            f"3.2: the content of an element holds a delimiter: {bad[0]}{more}")


def xml_to_string(root: etree._Element, pretty: bool = True) -> str:
    return etree.tostring(
        root.getroottree(), pretty_print=pretty, xml_declaration=True,
        encoding="UTF-8"
    ).decode("utf-8")


# Exit codes (14.5 節): 0 converted; 1 the input is wrong IR (IRMLError:
# XML is not written); 2 any other error: the command line is wrong, the
# input cannot be read (no file, not UTF-8), the output cannot be written,
# or the converter itself failed (IRMLInternalError, 3.2 節, included);
# 3 an <unparsed> was emitted: the XML is not written and the fragments are
# listed, unless --allow-unparse is given (then the XML is written and the
# exit code is 0; 14.4 節).  argparse itself exits with 2 on a wrong
# command line.
EXIT_OK, EXIT_INPUT_ERROR, EXIT_OTHER_ERROR, EXIT_UNPARSED = 0, 1, 2, 3


# A global variable with no initializer whose linkage is not `external` or
# `extern_weak` is wrong IR (11 章, 14.5 節): LLParser::parseGlobal (18.1.3)
# reads an initializer unless the linkage is one of those two
# (GlobalValue::isValidDeclarationLinkage), and LangRef requires every
# global variable definition to be initialized.  The <value> and
# <value_info> inside <metadata> and <attrs> are not initializers.
MISSING_INITIALIZER_XPATH = (
    "/LLVM-IRML/globals/global[kind = 'global' or kind = 'constant']"
    "[not(external) and not(extern_weak)]"
    "[not(.//*[self::value or self::value_info]"
    "[not(ancestor::metadata) and not(ancestor::attrs)])]")


def missing_initializers(root: etree._Element) -> list[etree._Element]:
    """The <global> elements of `root` that need an initializer and have
    none (11 章)."""
    return root.xpath(MISSING_INITIALIZER_XPATH)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(
        description="Convert textual LLVM IR (.ll) to LLVM-IRML XML."
    )
    ap.add_argument("input", help="path to a .ll file, or - for stdin")
    ap.add_argument("-o", "--output", help="output path (default: stdout)")
    ap.add_argument("--compact", action="store_true",
                    help="disable pretty printing")
    ap.add_argument("--allow-unparse", action="store_true",
                    help="write the XML and exit with 0 even if it holds an "
                         "<unparsed> (by default the XML is not written: the "
                         "<unparsed> are listed and the exit code is 3)")
    args = ap.parse_args(argv)
    try:
        return _run(args)
    except IRMLError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return EXIT_INPUT_ERROR
    except Exception as exc:   # noqa: BLE001 -- reported as exit code 2
        print(f"error: {type(exc).__name__}: {exc}", file=sys.stderr)
        return EXIT_OTHER_ERROR


def _run(args) -> int:
    """Read, convert, write and report, for main."""
    if args.input == "-":
        text = sys.stdin.read()
    else:
        with open(args.input, encoding="utf-8") as fh:
            text = fh.read()

    root = irml_parse_module(text)
    leftovers = root.findall(".//unparsed")
    if leftovers and not args.allow_unparse:
        # The XML is not written (14.4 節).
        count = 0
        for node in leftovers:
            parent = node.getparent()
            lines = node.findall("line")
            if lines:
                # Module level: one report per unrecognised line.
                for line in lines:
                    print(f"unparsed: line: {line.text or ''}",
                          file=sys.stderr)
                    count += 1
                continue
            where = (parent.findtext("name") or parent.findtext("output")
                     or parent.findtext("func_name") or "")
            print(f"unparsed: <{parent.tag}> {where}: {node.text or ''}",
                  file=sys.stderr)
            count += 1
        print(f"{count} unparsed fragment(s)", file=sys.stderr)
        return EXIT_UNPARSED
    xml = xml_to_string(root, pretty=not args.compact)
    if args.output:
        with open(args.output, "w", encoding="utf-8") as fh:
            fh.write(xml)
    else:
        sys.stdout.write(xml)
    return EXIT_OK


if __name__ == "__main__":
    raise SystemExit(main())
