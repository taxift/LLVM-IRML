#!/usr/bin/env python3
"""
llvmir2xml.py -- Convert textual LLVM IR (.ll) into LLVM-IRML XML using lxml.

Pure Python: no llvmlite, no LLVM toolchain, no third-party deps except lxml.

Usage
-----
    python3 llvmir2xml.py input.ll                  # writes input.xml
    python3 llvmir2xml.py input.ll -o output.xml
    python3 llvmir2xml.py input.ll -o -             # to stdout
    cat input.ll | python3 llvmir2xml.py -          # from stdin, to stdout

As a library
------------
    from llvmir2xml import irml_parse_module, xml_to_string
    root = irml_parse_module(open("input.ll"))     # any iterable of lines
    print(xml_to_string(root))

The .ll is read once, from the top, one statement at a time; the elements
are made as the statements are read (IMPL-llvmir2xml.md, chapter 2).

Schema conventions (LLVM-IRML-spec.md)
--------------------------------------
* The opcode is the element name; operands are child elements, not
  attributes (chapter 10).
* Valueless keywords become empty elements: <noundef/>, <nsw/>, <dso_local/>.
* A named type is kept as written, <structure><type>%name</type></structure>
  (or <packed_structure>); its definition is a top-level <ident_struct> /
  <ident_packed_struct> (chapters 5 and 7).
* A function is <define> with one <block><label/><body>...</body></block>
  per basic block (chapter 8).
"""

from __future__ import annotations

import argparse
import os
import sys
from itertools import islice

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
# lexical helpers
# ---------------------------------------------------------------------------

OPEN_BRACKETS = "([{<"
CLOSE_BRACKETS = ")]}>"

# The characters of the words of the IR (LLLexer): a name after its `%`
# `@` `!` `$` `^` prefix, an identifier, the lower-case letters.
_NAME_CHARS = "-abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_.$"
_NAME_CHARS_DEL = str.maketrans("", "", _NAME_CHARS)
_IDENT_CHARS = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"
_LOWER_CHARS = "abcdefghijklmnopqrstuvwxyz_"
_LOWER_WORD_CHARS = "abcdefghijklmnopqrstuvwxyz_0123456789"
_DIGITS = "0123456789"


def word_at(s: str, i: int, chars: str = _IDENT_CHARS) -> str:
    """The run of `chars` that starts at s[i] ('' when s[i] is not one)."""
    rest = s[i:] if i else s
    return rest[:len(rest) - len(rest.lstrip(chars))]


_WORD_CHARS = "-abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_."


def keyword_at(s: str, i: int = 0) -> str:
    """The keyword (`[A-Za-z_][-A-Za-z0-9_.]*`: a letter or `_`, then
    letters, digits, `-` `_` `.`) at s[i], or ''."""
    w = word_at(s, i, _WORD_CHARS)
    return w if is_alpha(w[:1]) or w[:1] == "_" else ""


def token_end(t: str, i: int) -> int:
    """The end of the token at t[i]: up to white space or one of `, { } (
    ) [ ]`."""
    n = len(t)
    j = i
    while j < n and not is_ws(t[j]) and t[j] not in ",{}()[]":
        j += 1
    return j


def digits_after(t: str, j: int, space: bool) -> "tuple[str, int] | None":
    """Decimal digits at t[j] after white space (at least one character of
    it when `space`): (digits, end index), or None."""
    k = _skip_ws(t, j)
    if space and k == j:
        return None
    digits = word_at(t, k, _DIGITS)
    return (digits, k + len(digits)) if digits else None


def ident_at(s: str, i: int = 0) -> str:
    """The identifier (`[A-Za-z_][A-Za-z0-9_]*`) at s[i], or ''."""
    w = word_at(s, i)
    return "" if is_digit(w[:1]) else w


def name_end(s: str, i: int, chars: str = _NAME_CHARS) -> int:
    """`s[i]` is a name prefix (`%` `@` `!` `$` `^`): the index just past the
    name that follows it (quoted `"..."`, or a run of `chars`), or -1 when
    no name follows."""
    if s[i + 1:i + 2] == '"':
        j = s.find('"', i + 2)
        return -1 if j < 0 else j + 1
    rest = s[i + 1:]
    k = len(rest) - len(rest.lstrip(chars))
    return i + 1 + k if k else -1


def global_def(line: str) -> "tuple[str, str] | None":
    """`@name = rest` (white space allowed around) -> (`@name`, rest)."""
    i = _skip_ws(line, 0)
    if line[i:i + 1] != "@":
        return None
    j = name_end(line, i)
    if j < 0:
        return None
    k = _skip_ws(line, j)
    if line[k:k + 1] != "=":
        return None
    return line[i:j], line[k + 1:]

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
    j = s.find('"', i + 1)
    return len(s) if j < 0 else j + 1


# The scanning helpers below look for a character or word outside string
# literals and brackets.  They work on the text with its string contents
# masked (_mask_strings; the positions do not change), find the next
# occurrence with str.find, and keep the bracket depth with str.count over
# the text in between (_depth_change) -- no character loop in Python.

def _has_bracket(m: str) -> bool:
    return ("(" in m or ")" in m or "[" in m or "]" in m or "{" in m
            or "}" in m or "<" in m or ">" in m)


def _depth_change(m: str, a: int, b: int) -> int:
    """Openings minus closings of the four kinds of bracket in m[a:b]."""
    count = m.count
    return (count("(", a, b) + count("[", a, b) + count("{", a, b) + count("<", a, b)
            - count(")", a, b) - count("]", a, b) - count("}", a, b) - count(">", a, b))


def _top_level(m: str, target: str, start: int = 0):
    """The indices of `target` in `m` (its strings masked) that are outside
    brackets, in order."""
    nested = _has_bracket(m)
    depth = 0
    pos = start
    find = m.find
    while True:
        j = find(target, pos)
        if j < 0:
            return
        if nested:
            depth += _depth_change(m, pos, j)
        if depth == 0:
            yield j
        pos = j + len(target)


def strip_comment(line: str) -> tuple[str, str]:
    """Split a line into (code, comment) honouring string literals."""
    if ";" not in line:
        return line, ""
    pos = 0
    while True:
        i = line.find(";", pos)
        if i < 0:
            return line, ""
        q = line.find('"', pos, i)
        if q < 0:
            return line[:i], line[i + 1:]
        pos = skip_string(line, q)     # the `;` is after a string: look again


def match_bracket(s: str, i: int) -> int:
    """Index just past the bracket that closes the one at `s[i]`, or
    len(s) when it is not closed."""
    opener = s[i]
    closer = CLOSE_BRACKETS[OPEN_BRACKETS.index(opener)]
    m = _mask_strings(s) if '"' in s else s
    depth = 0
    pos = i
    while True:
        j = m.find(closer, pos)
        if j < 0:
            return len(s)
        depth += m.count(opener, pos, j) - 1
        if depth == 0:
            return j + 1
        pos = j + 1


def split_top_level(s: str, sep: str = ",") -> list[str]:
    """`s` split at the `sep` outside brackets and strings, each part
    stripped; [] for a blank `s`.  `sep` is not white space (the string
    contents are masked with spaces)."""
    if '"' not in s and not _has_bracket(s):
        parts = [p.strip(WS) for p in s.split(sep)]
        return [] if len(parts) == 1 and not parts[0] else parts
    m = _mask_strings(s) if '"' in s else s
    parts: list[str] = []
    start = 0
    for i in _top_level(m, sep):
        parts.append(s[start:i].strip(WS))
        start = i + len(sep)
    tail = s[start:].strip(WS)
    if tail or parts:
        parts.append(tail)
    return parts




def bracket_delta(code: str) -> int:
    """Openings minus closings of `()`, `[]` and `{}` outside strings (`<`
    `>` not counted: they also occur in comparisons' names of vectors)."""
    if ("(" not in code and ")" not in code and "[" not in code and "]" not in code
            and "{" not in code and "}" not in code and '"' not in code):
        return 0
    if '"' in code:
        code = _mask_strings(code)
    return (code.count("(") + code.count("[") + code.count("{")
            - code.count(")") - code.count("]") - code.count("}"))


def _is_name_char(c: str) -> bool:
    """A character that can be part of a keyword or name (isLabelChar)."""
    return is_alnum(c) or c in "-$._"


def find_top_level_word(s: str, word: str) -> int:
    """Index of the last `word` standing alone outside brackets and strings,
    or -1."""
    if word not in s:
        return -1
    found = -1
    n = len(word)
    m = _mask_strings(s) if '"' in s else s
    for i in _top_level(m, word):
        # A whole token: the lexer ends a word at a character that cannot
        # be in it, so `)to i64` holds the word `to` too.
        if ((i == 0 or not (_is_name_char(s[i - 1]) or s[i - 1] in '%@!#^"'))
                and (i + n == len(s) or not _is_name_char(s[i + n]))):
            found = i
    return found


def read_type(s: str, i: int = 0) -> tuple[str | None, int]:
    """Read one LLVM type starting at s[i]. Returns (type_text, next_index)."""
    n = len(s)
    while i < n and is_ws(s[i]):
        i += 1
    if i >= n:
        return None, i
    start = i
    c = s[i]

    if c in "{[<":
        i = match_bracket(s, i)
    elif c == "%":
        # `%name` or `%"..."`
        if s[i + 1:i + 2] == '"':
            j = s.find('"', i + 2)
            if j < 0:
                return None, start
            i = j + 1
        else:
            rest = s[i + 1:]
            k = len(rest) - len(rest.lstrip(_NAME_CHARS))
            if k == 0:
                return None, start
            i += 1 + k
    elif s.startswith("target", i) and s[_skip_ws(s, i + 6):][:1] == "(":
        # Target extension type: `target("name", <types>, <ints>)`
        i = match_bracket(s, s.index("(", i))
    else:
        # A primitive type word (the word at `i` as a whole)
        rest = s[i:]
        word = rest[:len(rest) - len(rest.lstrip(_IDENT_CHARS))]
        if not word or not is_primitive(word):
            return None, start
        i += len(word)

    while True:
        j = i
        while j < n and is_ws(s[j]):
            j += 1
        if j < n and s[j] == "*":
            i = j + 1
            continue
        if s.startswith("addrspace", j):
            k = j + len("addrspace")
            while k < n and is_ws(s[k]):
                k += 1
            if k < n and s[k] == "(":
                close = match_bracket(s, k)
                k = close
                while k < n and is_ws(s[k]):
                    k += 1
                if k < n and s[k] == "*":
                    # Typed pointer: `i32 addrspace(1)*`
                    i = k + 1
                    continue
                if s[start:i].strip(WS) == "ptr":
                    # Opaque pointer (LLVM 17+): `ptr addrspace(1)`
                    i = close
                    continue
        if j < n and s[j] == "(":
            k = match_bracket(s, j)
            m = k
            while m < n and is_ws(s[m]):
                m += 1
            if m < n and (s[m] == "*" or s.startswith("addrspace", m)):
                i = k
                continue
        break
    return s[start:i].strip(WS), i


STRING_ATTR = "string_attr"


def string_attr_tail(text: str) -> "tuple[str, str | None, int] | None":
    """`"key"` or `"key"="value"` at the end of `text`, after white space:
    (key, value or None, the index where it starts), or None."""
    r = text.rstrip(WS)
    if r[-1:] != '"':
        return None
    q = r.rfind('"', 0, len(r) - 1)
    if q < 0:
        return None
    key, value, start = r[q + 1:-1], None, q
    before = r[:q].rstrip(WS)
    if before.endswith("="):
        quoted = before[:-1].rstrip(WS)
        q2 = quoted.rfind('"', 0, len(quoted) - 1) if quoted[-1:] == '"' else -1
        if q2 >= 0:
            key, value, start = quoted[q2 + 1:-1], r[q + 1:-1], q2
    if start == 0 or not is_ws(text[start - 1]):
        return None
    return key, value, start


def md_node_opens(value: str) -> bool:
    """`!{`, `!(`, `!DIExpression(`, ...: a metadata node written in place
    begins so (`!` and an optional name of letters and digits, then `{` or
    `(`)."""
    name = word_at(value, 1, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789") \
        if value[:1] == "!" else None
    if name is None or (name and not is_alpha(name[0])):
        return False
    return value[1 + len(name):2 + len(name)] in ("{", "(")


def string_attr_at(text: str, i: int = 0) -> "tuple[str, str | None, int] | None":
    """`"key"` or `"key"="value"` at text[i] (white space allowed around
    `=`): (key, value or None, the end index), or None."""
    if i:
        found = string_attr_at(text[i:])
        return None if found is None else (found[0], found[1], i + found[2])
    if text[:1] != '"':
        return None
    j = text.find('"', 1)
    if j < 0:
        return None
    key, end, value = text[1:j], j + 1, None
    rest = text[end:].lstrip(WS)
    if rest[:1] == "=":
        quoted = rest[1:].lstrip(WS)
        k = quoted.find('"', 1) if quoted[:1] == '"' else -1
        if k >= 0:
            value = quoted[1:k]
            end = len(text) - len(quoted) + k + 1
    return key, value, end


def strip_param_attributes(text: str) -> tuple[list[tuple[str, object]], str]:
    """Peel leading parameter attributes off `noundef align 8 %p`.

    String attributes (`"foo"`, `"k"="v"`) are returned as
    (STRING_ATTR, (key, value-or-None)); 18.1 prints them after the other
    attributes of an argument or return value.
    """
    attrs: list[tuple[str, object]] = []
    text = text.strip(WS)
    if text and text[0] in "%@-0123456789<[{":
        # A value (name, number, aggregate): no attribute before it, since
        # attributes are lower-case words or quoted strings.
        return attrs, text
    while True:
        if text[:1] == '"':
            found = string_attr_at(text)
            if found:
                key, value, end = found
                attrs.append((STRING_ATTR, (key, value)))
                text = text[end:].lstrip(WS)
                continue
        # The leading lower-case word (`[a-z_][a-z_0-9]*`).
        word = text[:len(text) - len(text.lstrip(_LOWER_WORD_CHARS))]
        if not word or is_digit(word[0]) or word not in PARAM_ATTR_KEYWORDS:
            break
        rest = text[len(word):]
        lead = len(rest) - len(rest.lstrip(WS))
        if rest.lstrip(WS).startswith("("):
            j = match_bracket(rest, lead)
            attrs.append((word, rest[lead + 1:j - 1].strip(WS)))
            text = rest[j:].lstrip(WS)
            continue
        if word in ("align", "alignstack", "dereferenceable",
                    "dereferenceable_or_null") and lead:
            # `align N`: the number right after the white space
            after = rest[lead:]
            number = after[:len(after) - len(after.lstrip("0123456789"))]
            if number:
                attrs.append((word, number))
                text = after[len(number):].lstrip(WS)
                continue
        attrs.append((word, ""))
        text = rest.lstrip(WS)
    return attrs, text


# ---------------------------------------------------------------------------
# named-type resolution
# ---------------------------------------------------------------------------

# An element count is an unsigned integer literal: decimal, or hexadecimal
# written `u0x...` (LangRef "Integer constants"; parseArrayVectorType).  It is
# kept as written (section 18.6).
_HEX_CHARS = "0123456789abcdefABCDEF"


def len_literal_at(s: str) -> str:
    """The element count at the start of `s`: decimal digits or `u0x`
    and hexadecimal digits; '' when there is none."""
    if s.startswith("u0x"):
        digits = word_at(s, 3, _HEX_CHARS)
        return "u0x" + digits if digits else ""
    return word_at(s, 0, _DIGITS)


def array_type(t: str) -> "tuple[str, str] | None":
    """`[N x T]` -> (N as written, T); None for any other text."""
    if t[:1] != "[" or not t.endswith("]"):
        return None
    inner = t[1:-1].strip(WS)
    n = len_literal_at(inner)
    rest = inner[len(n):].lstrip(WS)
    if not n or rest[:1] != "x":
        return None
    return n, rest[1:].strip(WS)


def vector_type(t: str) -> "tuple[bool, str, str] | None":
    """`<N x T>` or `<vscale x N x T>` -> (scalable?, N as written, T);
    None for any other text."""
    if t[:1] != "<" or not t.endswith(">"):
        return None
    inner = t[1:-1].strip(WS)
    vscale = False
    if inner.startswith("vscale") and is_ws(inner[6:7]):
        rest = inner[6:].lstrip(WS)
        if rest[:1] == "x" and is_ws(rest[1:2]):
            vscale = True
            inner = rest[1:].lstrip(WS)
    n = len_literal_at(inner)
    rest = inner[len(n):].lstrip(WS)
    if not n or rest[:1] != "x":
        return None
    return vscale, n, rest[1:].strip(WS)


# An integer literal: decimal, or hexadecimal `u0x...` / `s0x...`
# (LangRef "Integer constants").


def is_int_literal(s: str) -> bool:
    """An integer literal: decimal with an optional sign, or hexadecimal
    `u0x...` / `s0x...` (LangRef "Integer constants")."""
    if s[:1] in "us" and s[1:3] == "0x":
        return len(s) > 3 and not s[3:].strip(_HEX_CHARS)
    return is_digit(s.removeprefix("-").removeprefix("+")) if s[:1] in "-+" \
        else is_digit(s)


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
    t = (type_text or "").strip(WS)
    if t.startswith("<{") and t.endswith("}>"):
        t = t.removeprefix("<").removesuffix(">").strip(WS)
    if not (t.startswith("{") and t.endswith("}")):
        return None
    return [f for f in split_top_level(t.removeprefix("{").removesuffix("}")) if f]


class IRMLError(Exception):
    """Input that this converter rejects outright (conversion is aborted)."""


class TypeTable:
    """Resolves named struct types down to (scalar element type, count)."""

    def __init__(self) -> None:
        self.defs: dict[str, str] = {}
        # The .ll is read once, from the top (chapter 3), so a named type may be
        # used before its definition.  Until the definition comes, a use is
        # made as if the type were not packed and recorded here; the
        # definition then retags it (`add`), and checks that need the
        # definition (struct initializers, chapter 11) wait in `checks`.
        self.pending: dict[str, list[etree._Element]] = {}
        self.checks: dict[str, list] = {}

    def add(self, name: str, definition: str) -> None:
        name, definition = name.strip(WS), definition.strip(WS)
        self.defs[name] = definition
        if definition.startswith("<{"):
            for node in self.pending.pop(name, ()):
                node.tag = "packed_structure"
        else:
            self.pending.pop(name, None)
        for check in self.checks.pop(name, ()):
            check()

    def is_packed(self, name: str) -> bool:
        """True if `name` is defined as a packed struct `<{ ... }>`."""
        body = self.defs.get((name or "").strip(WS))
        return body is not None and body.startswith("<{")

    def structure(self, parent: etree._Element, name: str) -> etree._Element:
        """`<structure>` or `<packed_structure>` for a use of the named
        type `name` (retagged by `add` when the definition comes later)."""
        name = name.strip(WS)
        body = self.defs.get(name)
        node = etree.SubElement(parent, "packed_structure"
                                if body is not None and body.startswith("<{")
                                else "structure")
        if body is None:
            self.pending.setdefault(name, []).append(node)
        return node

    def when_defined(self, name: str, check) -> None:
        """Run `check()` now if `name` is defined, else when it is; a check
        still waiting at the end of the module is run by `finish`."""
        name = name.strip(WS)
        if name in self.defs:
            check()
        else:
            self.checks.setdefault(name, []).append(check)

    def finish(self) -> None:
        for checks in self.checks.values():
            for check in checks:
                check()

    def peel(self, type_text: str | None) -> tuple[list[int], str]:
        """Strip array dimensions down to the core type.

        Only array dimensions are stripped.  Named types are kept as written
        (they are rendered as `<structure>%name</structure>`), and structs are
        never entered, whatever their number of fields: `[2 x %class.bm1]`
        yields ([2], "%class.bm1").
        """
        t = (type_text or "").strip(WS)
        dims: list[int] = []
        for _ in range(64):
            found = array_type(t) if t[:1] == "[" else None
            if found:
                dims.append(WrittenInt(found[0]))
                t = found[1]
                continue
            break
        return dims, t

    def dimension_steps(self, type_text: str | None
                        ) -> tuple[list[tuple[int, str]], str]:
        """Peel dimensions, keeping the element type left at each step.

        `[10 x [6 x double]]` -> ([(10, "[6 x double]"), (6, "double")],
        "double").  Nothing is multiplied together.
        """
        t = (type_text or "").strip(WS)
        steps: list[tuple[int, str]] = []
        for _ in range(64):
            # Only array dimensions `[N x T]` are peeled.  Vectors, structs
            # and named types are element types, as in peel() (7.1).
            found = array_type(t) if t[:1] == "[" else None
            if found:
                steps.append((WrittenInt(found[0]), found[1]))
                t = found[1]
                continue
            break
        return steps, t


# ---------------------------------------------------------------------------
# XML helpers
# ---------------------------------------------------------------------------

_TAG_SAFE = _NAME_CHARS.replace("$", "")      # letters, digits, `_` `.` `-`


_TAGS: dict[str, str] = {}   # sanitize_tag results (a few hundred names)


def sanitize_tag(name: str) -> str:
    tag = _TAGS.get(name)
    if tag is None:
        tag = "".join(c if c in _TAG_SAFE and c.isascii() else "_" for c in name.strip(WS))
        if not tag or not (tag[0].isascii() and (is_alpha(tag[0]) or tag[0] == "_")):
            tag = "_" + tag
        if len(_TAGS) < 10000:    # the names come from the input too
            _TAGS[name] = tag
    return tag


def el(parent: etree._Element, tag: str, text=None) -> etree._Element:
    node = etree.SubElement(parent, _TAGS.get(tag) or sanitize_tag(tag))
    if text is not None:
        text = str(text)
        if text:
            node.text = text
    return node


# ---------------------------------------------------------------------------
# attributes whose argument is decomposed (sections 6.3, 6.4, chapter 13)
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
    t = text.strip(WS)
    if not is_digit(t):
        raise IRMLError(f"{what}: expected an unsigned integer, got {t!r}")
    return str(int(t))


def attr_element(name: str, content: str | None,
                 table: "TypeTable | None" = None) -> etree._Element:
    """An attribute as an element.  The argument of the attributes in
    STRUCTURED_ATTRS is decomposed, written as the IR printer writes it
    (one representation for one meaning); any other argument is the text
    of the element (`uwtable(sync)` -> `<uwtable>sync</uwtable>`)."""
    node = etree.Element(sanitize_tag(name))
    c = (content or "").strip(WS)
    if name not in STRUCTURED_ATTRS or not c:
        node.text = c or None
        return node
    if name in TYPE_ATTRS:
        # section 7.10: the type in a <type> inside the element.  A function type
        # (`elementtype(void ())`) is a <function>, as for an alias (chapter 11).
        tbl = table or _TABLE or TypeTable()
        ret, pos = read_type(c)
        rest = c[pos:].strip(WS) if ret else ""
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
            location, colon, kind = item.strip(WS).partition(":")
            location, kind = location.strip(WS), kind.strip(WS)
            if not colon:
                location, kind = "", location
            if kind not in MOD_REF_KINDS or (
                    colon and location not in ("argmem", "inaccessiblemem")):
                raise IRMLError(f"invalid memory attribute: memory({c})")
            if colon:
                modes[location] = kind
                seen_loc = True
            else:
                if seen_loc:
                    raise IRMLError("memory: the default access kind must "
                                    f"be specified first: memory({c})")
                modes = dict.fromkeys(modes, kind)
        for key in ("default",) + MEMORY_LOCATIONS:
            el(node, key, modes[key])
    elif name == "nofpclass":
        # LLParser::parseNoFPClassAttr; printed by operator<<(FPClassTest).
        words = ws_split(c)
        if len(words) == 1 and is_digit(words[0]):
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
        if not (len(c) >= 2 and c[0] == '"' and c[-1] == '"' and '"' not in c[1:-1]):
            raise IRMLError(f"expected allockind value: allockind({c})")
        kinds = c[1:-1].split(",")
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


def emit_string_attr(parent: etree._Element, key: str,
                     value: str | None) -> etree._Element:
    """`"key"="value"` -> `<string_attr><key>key</key><value>value</value>
    </string_attr>`; `"key"` alone has no `<value>` (chapter 13)."""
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
        etree.SubElement(data, "name").text = name or None
        etree.SubElement(data, "value").text = value or None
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


def target_ext_inner(t: str) -> "str | None":
    """The `...` of `target(...)`, or None for any other text."""
    inner = t[6:].lstrip(WS) if t.startswith("target") else ""
    return inner[1:-1] if inner[:1] == "(" and inner.endswith(")") else None


def emit_target_ext(parent: etree._Element, text: str,
                    table: "TypeTable | None") -> etree._Element:
    """A target extension type `target("name", T..., N...)` as
    `<target_ext><name/>[<type_params/>][<int_params/>]</target_ext>`.

    Type parameters are core-type elements; each integer parameter is an
    `<int>` in `<int_params>`.  A parameter that is neither a whole type nor
    an unsigned integer, or a type parameter after an integer one, is
    rejected as LLVM 18.1 rejects it (18.5).
    """
    inner = target_ext_inner(text)
    parts = split_top_level(inner)
    name = parts[0].strip(WS) if parts else ""
    if not (len(name) >= 2 and name.startswith('"') and name.endswith('"')
            and skip_string(name, 0) == len(name)):
        raise IRMLError(f"target extension type without a quoted name: {text}")
    node = etree.SubElement(parent, "target_ext")
    el(node, "name", name.removeprefix('"').removesuffix('"'))
    types: list[str] = []
    ints: list[str] = []
    for p in (q.strip(WS) for q in parts[1:]):
        if is_digit(p):
            ints.append(p)
            continue
        if ints:
            raise IRMLError(
                f"type parameter after an integer parameter in {text}")
        t, end = read_type(p)
        if t is None or p[end:].strip(WS):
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
    t = (text or "").strip(WS)
    if not (t.startswith("ptr") or t.startswith("target")):
        # Neither `ptr addrspace(N)` (the white space may be a tab) nor
        # `target(...)`: the text itself (nearly every scalar type).
        return el(parent, tag, t or None)
    if is_ws(t[3:4]):
        # `ptr addrspace(N)`
        rest = t[4:].lstrip(WS)
        inner = rest[9:].lstrip(WS) if rest.startswith("addrspace") else ""
        if inner[:1] == "(" and inner[-1:] == ")" and is_digit(inner[1:-1].strip(WS)):
            node = el(parent, tag, "ptr")
            el(parent, "addrspace", inner[1:-1].strip(WS))
            return node
    if target_ext_inner(t) is not None:
        node = etree.SubElement(parent, tag)
        emit_target_ext(node, t, table)
        return node
    return el(parent, tag, t or None)


def is_aggregate_type(text: str | None) -> bool:
    """True for an array, vector, literal struct or named (struct) type."""
    t = (text or "").strip(WS)
    if not t or t[0] not in "[<{%":
        return False        # an array, vector, struct or named type starts so
    return bool(array_type(t) or vector_type(t)
                or struct_fields(t) is not None
                or is_local_name(t))


def describe_type(parent: etree._Element, type_text: str | None,
                  table: "TypeTable", tag: str = "type") -> etree._Element:
    """A type in a `<type>` slot (rule of 7.2, applied everywhere).

    A scalar is the text itself (`<type>i32</type>`, with `<addrspace>`
    beside it for `ptr addrspace(N)`); any other type is described by its
    core-type element inside `<type>`.
    """
    t = (type_text or "").strip(WS)
    if is_primitive(t) if t else False:
        node = etree.SubElement(parent, _TAGS.get(tag) or sanitize_tag(tag))
        node.text = t
        return node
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
    vector = vector_type(core) if core[:1] == "<" else None
    fields = struct_fields(core)

    if vector:
        scalable, count, elem_type = vector
        node = etree.SubElement(parent, "vector")
        length = el(node, "len", count)
        if scalable:
            # <vscale x 4 x i32>: the element count is 4 x vscale, fixed only
            # at run time, so the literal 4 is marked like a dynamic length.
            length.set("vscale", "true")
        _, element = table.peel(elem_type)
        emit_scalar_type(node, element or elem_type, table=table)
        return node
    if (core or "").startswith("%"):
        # A named type is kept as written, as <structure><type>%name</type>
        # </structure>; its body is in <ident_struct>.  Being an element (not
        # text), it leaves room for a global's initializer beside it.
        node = table.structure(parent, core)
        el(node, "type", core)
        return node
    if fields is not None:
        # A packed struct `<{ ... }>` has a different layout from `{ ... }`
        # (no padding, 1-byte alignment), so it gets its own core element,
        # just as a vector does.
        packed = (core or "").strip(WS).startswith("<{")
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
    if leading is None and initializer is None and type_text and is_primitive(type_text):
        # A primitive scalar (`i32`, `ptr`, `double`: most types), without
        # the general path (peel, _render_core, emit_scalar_type).
        if top:
            node = etree.SubElement(parent, "var")
            etree.SubElement(node, "type").text = type_text
            return node
        node = etree.SubElement(parent, "type")
        node.text = type_text
        return node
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
            if not is_int_literal(str(length).strip(WS)):
                node_len.set("dynamic", "true")
                if index == 0 and leading is not None:
                    # The element-count operand of alloca is a value like
                    # any other operand (section 9.5): a constant expression is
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
    t = text.strip(WS)
    if t.startswith("<{") and t.endswith("}>"):
        inner = t.removeprefix("<{").removesuffix("}>")
    elif t.startswith("{") and t.endswith("}"):
        inner = t.removeprefix("{").removesuffix("}")
    else:
        return None
    return [item for item in split_top_level(inner) if item.strip(WS)]


def _same_type(a: str | None, b: str | None) -> bool:
    """Compare two type texts, ignoring whitespace."""
    return "".join(ws_split((a or ""))) == "".join(ws_split((b or "")))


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
    if init.strip(WS).startswith("<{") != packed:
        raise IRMLError(
            f"packed'ness of initializer and type {what} do not match: {init}")
    for index, (field, item) in enumerate(zip(fields, items)):
        itype, _ = read_type(item)
        if not _same_type(itype, field):
            raise IRMLError(
                f"element {index} of the initializer for {what} has type "
                f"{itype} but the member type is {field}: {init}")


def empty_aggregate(value: str) -> str:
    """An empty aggregate constant as LLVM 18.1 prints it (section 7.6): `[]`
    (an array of no elements) is printed `undef`, `{}` and `<{}>` (a struct
    of no members) `zeroinitializer`; the XML is that of the printed form."""
    v = value.strip(WS)
    if v[:1] == "[" and v[-1:] == "]" and not v[1:-1].strip(WS):
        return "undef"
    w = v.removeprefix("<").removesuffix(">")
    if w[:1] == "{" and w[-1:] == "}" and not w[1:-1].strip(WS):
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
    init = empty_aggregate(init).strip(WS)
    if not init:
        return
    items = (_struct_literal_items(init)
             if node.tag in ("structure", "packed_structure") else None)
    if items is not None:
        members = [child for child in node if child.tag in CORE_TAGS]
        named = node.find("type")
        if named is not None and not members:
            name = (named.text or "").strip(WS)

            def check(name=name, init=init, items=items) -> None:
                body = table.defs.get(name)
                fields = struct_fields(body) if body else None
                if fields is None:
                    raise IRMLError(
                        f"struct initializer for {name}, whose definition is "
                        f"missing or opaque: {init}")
                _check_struct_initializer(fields, table.is_packed(name), init,
                                          items, name)
            # The definition may come later in the .ll (TypeTable).
            table.when_defined(name, check)
            for item in items:
                itype, ipos = read_type(item)
                render_type(node, itype, table,
                            initializer=item[ipos:].strip(WS), implied=implied)
            return
        fields = struct_fields(type_text) if type_text else None
        if fields is not None:
            _check_struct_initializer(
                fields, (type_text or "").strip(WS).startswith("<{"), init,
                items, type_text.strip(WS))
            for member, field, item in zip(members, fields, items):
                itype, ipos = read_type(item)
                if implied is not None and itype:
                    if "*" not in itype:
                        implied.append(itype)
                _attach_initializer(member, item[ipos:].strip(WS), table,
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
            if item.strip(WS):
                itype, ipos = read_type(item)
                render_type(value_info, itype, table,
                            initializer=item[ipos:].strip(WS), implied=implied)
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
    t = text.strip(WS)
    op = word_at(t, 0, "abcdefghijklmnopqrstuvwxyz")
    # (the operator is a whole word: no name character follows it)
    if not op or op not in CONSTEXPR_OPS or (t[len(op):len(op) + 1] in _NAME_CHARS
                                             and len(t) > len(op)):
        return None
    k = t.find("(", len(op))
    if k < 0:
        return None
    words = ws_split(t[len(op):k])
    if not all(not w.strip(_LOWER_CHARS) for w in words):
        return None
    end = match_bracket(t, k)
    if t[end:].strip(WS):
        return None
    return op, words, t[k + 1:end - 1]


def _drop_second_type(inner: str, text: str) -> tuple[str, str]:
    """`T a, T b` -> (`T a, b`, `T`).

    The 18.1.3 parser requires both operands of a binary or compare constant
    expression to have the same type, so the second is the first written
    again; anything else is not valid IR.
    """
    parts = [p for p in split_top_level(inner) if p.strip(WS)]
    if len(parts) != 2:
        return inner, ""
    t1, _ = read_type(parts[0])
    t2, p2 = read_type(parts[1])
    if not _same_type(t1, t2):
        raise IRMLError(
            f"operands of constant expression must have the same type: {text}")
    return f"{parts[0]}, {parts[1][p2:].strip(WS)}", t2 or ""


def emit_constexpr(parent: etree._Element, text: str,
                   table: TypeTable) -> etree._Element | None:
    """A constant expression as the element of the same-named instruction.

    The children are those of the instruction (chapter 10), without `<output>`:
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
    ins.source = text.strip(WS)
    ins.flags = flags
    ins.rest = rest.strip(WS)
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


def whole_name(s: str, prefix: str) -> bool:
    """`s` is one name with the prefix `%` `@` `!` `$` `^` (and nothing else)."""
    return s[:1] == prefix and name_end(s, 0) == len(s)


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
    if v.startswith("blockaddress"):
        # blockaddress(@f, %bb)
        inner = v[12:].lstrip(WS)
        if inner[:1] == "(" and inner.endswith(")"):
            func, comma, block = inner[1:-1].partition(",")
            func, block = func.strip(WS), block.strip(WS)
            if comma and whole_name(func, "@") and whole_name(block, "%"):
                holder = etree.SubElement(node, "blockaddress")
                el(holder, "func_name", func)
                el(holder, "block_ref", block)
                return True
    for keyword in ("dso_local_equivalent", "no_cfi"):
        if v.startswith(keyword) and is_ws(v[len(keyword):len(keyword) + 1]):
            name = v[len(keyword):].lstrip(WS)
            if whole_name(name, "@"):
                holder = etree.SubElement(node, keyword)
                el(holder, "func_name" if keyword == "dso_local_equivalent"
                   else "name", name)
                return True
    after = v[5:].lstrip(WS) if v.startswith("splat") else ""
    if after[:1] == "(" and after.endswith(")"):
        inner = after[1:-1].strip(WS)
        itype, ipos = read_type(inner)
        if itype and inner[ipos:].strip(WS):
            holder = etree.SubElement(node, "splat")
            render_type(holder, itype, table,
                        initializer=inner[ipos:].strip(WS))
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
    v = v.strip(WS)
    if v.startswith("!DIArgList(") and v.endswith(")"):
        holder = etree.SubElement(node, "DIArgList")
        for arg in split_top_level(v.removeprefix("!DIArgList(").removesuffix(")")):
            if arg.strip(WS):
                emit_typed_value(holder, "arg", arg, table)
        return
    if v.startswith("!DIExpression(") and v.endswith(")"):
        emit_metadata_value(node, v, table)
        return
    if not v.startswith("!"):
        vtype, vpos = read_type(v)
        if vtype and v[vpos:].strip(WS):
            render_type(node, vtype, table, initializer=v[vpos:].strip(WS))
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
                                      initializer (chapter 11)
    * anything else                -> the text as written
    """
    v = (value or "").strip(WS)
    if not v:
        return
    if v[0] in "[{<":
        v = empty_aggregate(v).strip(WS)
    if (type_text or "").strip(WS) == "metadata":
        fill_metadata_value(node, v, table)
        return
    if v[0] not in "[{<" and "(" not in v and " " not in v and "\t" not in v:
        # A name, a number, a keyword (`undef`, `null`, ...), a string: the
        # text as written.  The other forms below all hold a bracket or a
        # space.
        node.text = v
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
    node = etree.SubElement(parent, _TAGS.get(tag) or sanitize_tag(tag))
    v = value.strip(WS) if value else ""
    if v and v[0] not in "[{<" and "(" not in v and " " not in v and "\t" not in v \
            and (type_text or "").strip(WS) != "metadata":
        # A name, a number, a keyword: the text as written (the first case
        # of fill_value).
        node.text = v
    else:
        fill_value(node, type_text, v, table)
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
    text = text.strip(WS)
    elements = [e for e in split_top_level(text.removeprefix("[").removesuffix("]"))
                if e.strip(WS)]
    if not _is_nested_array(elements, table):
        for element in elements:
            etype, epos = read_type(element)
            render_type(node, etype, table,
                        initializer=element[epos:].strip(WS), implied=implied)
        return

    for element in elements:
        etype, epos = read_type(element)
        emit_len_info(node, etype, table)
        _, escalar = table.dimension_steps(etype)
        _element_type(node, escalar or etype, etype, table)
        rest = element[epos:].strip(WS)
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
    emit_value(node, "value", type_, value or text.strip(WS), table)
    emit_param_attrs(node, attrs)
    return node


# ---------------------------------------------------------------------------
# instruction parsing
# ---------------------------------------------------------------------------

def cut_attr_groups(text: str) -> tuple[str, list[str]]:
    """The `#N` attribute groups at the end of `text` taken off: (the text
    before them, the groups in order)."""
    groups: list[str] = []
    r = text.rstrip(WS)
    while True:
        i = r.rfind("#")
        if i < 0 or not r[i + 1:] or not is_digit(r[i + 1:]):
            break
        groups.insert(0, r[i:])
        r = r[:i].rstrip(WS)
    return r, groups


# ---------------------------------------------------------------------------
# residual check: surface source text the converter did not consume
# ---------------------------------------------------------------------------

_COVERAGE_TO_SPACE = {c: " " for c in range(128)
                      if chr(c) not in _NAME_CHARS + "%@!#"}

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
SEPARATORS = ",=:*"


def coverage_tokens(text: str | None) -> list[str]:
    """The tokens of `text` for the residual check: quoted strings, names
    with their `%` `@` `!` `#` prefix, and bare words of name characters;
    every other character separates tokens."""
    out: list[str] = []
    text = text or ""
    pos = 0
    while True:
        q = text.find('"', pos)
        _coverage_words(text[pos:] if q < 0 else text[pos:q], out)
        if q < 0:
            return out
        end = text.find('"', q + 1)
        if end < 0:
            # An unclosed quote is no token; the rest is words.
            _coverage_words(text[q + 1:], out)
            return out
        out.append(text[q:end + 1])
        pos = end + 1


def _coverage_words(seg: str, out: list[str]) -> None:
    """The name and word tokens of `seg` (no quotes in it), appended to
    `out`.  A prefix character with no name after it is dropped; a prefix
    inside a word ends the word before it."""
    if not seg.isascii():
        seg = "".join(c if c.isascii() else " " for c in seg)
    for piece in ws_split(seg.translate(_COVERAGE_TO_SPACE)):
        while piece:
            if piece[0] in "%@!#":
                name = word_at(piece, 1, _NAME_CHARS)
                if name:
                    out.append(piece[:1 + len(name)])
                piece = piece[1 + len(name):]
            else:
                word = word_at(piece, 0, _NAME_CHARS)
                out.append(word)
                piece = piece[len(word):]


_PIECE_TOKENS: dict[str, list[str]] = {}   # coverage_tokens of short pieces


def _piece_tokens(piece: str) -> list[str]:
    """coverage_tokens(piece), remembered for the short pieces (tags, type
    names, keywords) that come back thousands of times."""
    tokens = _PIECE_TOKENS.get(piece)
    if tokens is None:
        tokens = coverage_tokens(piece)
        if len(piece) <= 24 and len(_PIECE_TOKENS) < 20000:
            _PIECE_TOKENS[piece] = tokens
    return tokens


def _is_word_char(c: str) -> bool:
    return len(c) == 1 and c in _NAME_CHARS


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
    append = pieces.append
    for element in node.iter():
        tag = element.tag
        if (not isinstance(tag, str) or tag == "unparsed"
                or tag == "comment" or tag == "Function_Attrs"):
            # <Function_Attrs> holds the `; Function Attrs:` comment, which
            # is not part of the code and must not mask code words.
            # <comment> carries IR comments, which the residual check never
            # sees (it works on the code part of each line).
            continue
        append(tag)
        text = element.text
        if tag == "vararg":
            # `...` in an argument list.
            append("...")
        elif tag == "target_ext":
            # `target("name", ...)`: the keyword is implied by the element.
            append("target")
        parent = element.getparent()
        if tag == "name" and parent is not None and parent.tag == "target_ext":
            append(f'"{text or ""}"')
        elif tag in QUOTED_TEXT_TAGS or (
                parent is not None and parent.tag in QUOTED_CHILD_PARENTS):
            append(f'"{text or ""}"')
        elif text and text.strip(WS):
            append(text.strip(WS))
        if not element.attrib:
            continue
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
        # An empty pair of brackets `( )` at the start.
        if t[:1] in OPEN_BRACKETS and t[:1]:
            after = _skip_ws(t, 1)
            if t[after:after + 1] == CLOSE_BRACKETS[OPEN_BRACKETS.index(t[0])]:
                lo += after + 1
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
        # A structural word at the start (with the white space after it)
        # or at the end.
        t = text[lo:hi]
        word = word_at(t, 0, _NAME_CHARS)
        if word in STRUCTURAL_TOKENS:
            lo += _skip_ws(t, len(word))
        t = text[lo:hi].rstrip(WS)
        word = t[len(t.rstrip(_NAME_CHARS)):]
        if word in STRUCTURAL_TOKENS:
            hi = lo + len(t) - len(word)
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
    get = available.get
    for piece in pieces:
        for token in _piece_tokens(piece):
            available[token] = get(token, 0) + 1
    for piece in implied or []:
        for token in _piece_tokens(piece):
            available[token] = get(token, 0) + 1
    names = table.defs if table is not None else {}
    for token in coverage_tokens(source):
        if token in STRUCTURAL_TOKENS or token in names:
            continue
        if get(token, 0) > 0:
            available[token] -= 1
            continue
        # The slow check consumes a piece at the start of a token, so it
        # takes `DIExpression` out of `!DIExpression` (the `!` and `#`
        # prefixes are not name characters to it; `%` `@` `^` `$` are).
        for candidate in (f'"{token}"', token.removeprefix('"').removesuffix('"'),
                          token.removeprefix("!").removeprefix("#")):
            if get(candidate, 0) > 0:
                available[candidate] -= 1
                break
        else:
            return False
    return True


def unconsumed_spans(node: etree._Element, source: str,
                     table: "TypeTable | None" = None,
                     implied: "list[str] | None" = None,
                     known: "list[str] | None" = None) -> list[tuple[int, int]]:
    """The bounds of the contiguous slices of `source` that no emitted
    value accounts for (section 18.3), trimmed by `_clean_span`.  `known` is
    what the caller wrote into `node` (the pieces _emitted_pieces would
    collect), when it can say so: then the fast path needs no walk of the
    subtree; a leftover is still decided on the subtree itself."""
    pieces = _emitted_pieces(node) if known is None else known
    if _fully_covered(pieces, source, table, implied):
        return []
    if known is not None:
        pieces = _emitted_pieces(node)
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
    texts = {(e.text or "").strip(WS) for e in node.iter()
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
    """`code` with the inside of every string literal replaced by spaces
    (the quotes stay; an unclosed string is masked to the end)."""
    i = code.find('"')
    if i < 0:
        return code
    out, pos = [], 0
    while i >= 0:
        j = skip_string(code, i)
        # `"` + spaces + `"`, as long as the literal (an unclosed one at the
        # end gets a closing quote in place of its last character).
        out.append(code[pos:i])
        out.append('"' + " " * (j - i - 2) + '"' if j - i >= 2 else '"')
        pos = j
        i = code.find('"', j)
    out.append(code[pos:])
    return "".join(out)


def _type_element_before(masked: str, k: int) -> int:
    """The start of the type element that ends at `k` (white space before
    `k` skipped): a quoted `%"..."` name, a name or word with its `%`/`@`
    prefix, or a closing bracket; -1 when there is none."""
    while k > 0 and is_ws(masked[k - 1]):
        k -= 1
    if k == 0:
        return -1
    c = masked[k - 1]
    if c == '"':
        q = masked.rfind('"', 0, k - 1)
        return q - 1 if q > 0 and masked[q - 1] == "%" else -1
    if c in CLOSE_BRACKETS:
        return k - 1
    if c in _NAME_CHARS:
        before = masked[:k]
        start = len(before.rstrip(_NAME_CHARS))
        return start - 1 if start > 0 and masked[start - 1] in "%@" else start
    return -1


def typed_pointer_spans(source: str) -> list[tuple[int, int]]:
    """Typed pointers (`i8*`, `%T addrspace(1)*`) in a line.  LLVM 18.1 has
    only the opaque `ptr` (LangRef "Pointer Type"), so this converter rejects
    them (section 18.5).  A `*` occurs in LLVM 18.1 IR only there, outside string
    literals and comments."""
    if "*" not in source:
        return []
    code, _ = strip_comment(source)
    masked = _mask_strings(code)
    if "*" not in masked:
        return []
    spans = []
    j = -1
    while True:
        j = masked.find("*", j + 1)
        if j < 0:
            break
        stars = word_at(masked, j, "*")
        end = j + len(stars)
        # Before the `*`: an optional `addrspace(N)`, then the type element.
        k = j
        while k > 0 and is_ws(masked[k - 1]):
            k -= 1
        start = -1
        if masked[k - 1:k] == ")":
            o = masked.rfind("(", 0, k)
            if o > 0 and is_digit(masked[o + 1:k - 1].strip(WS)) and \
                    masked[:o].rstrip(WS).endswith("addrspace"):
                start = _type_element_before(
                    masked, len(masked[:o].rstrip(WS)) - len("addrspace"))
        if start < 0:
            # (no type element before an `addrspace(N)`: its `)` counts as
            # the closing bracket of the element, as in the pattern)
            start = _type_element_before(masked, k)
        j = end - 1
        if start < 0:
            continue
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
                    r = _type_element_before(masked, k)
                    if r >= 0:
                        start = r
                if close in ">}" and start > 0 and masked[start - 1] == "<":
                    start -= 1          # a packed struct `<{ ... }>`
        if spans and start < spans[-1][1]:
            spans[-1] = (min(spans[-1][0], start), end)
        else:
            spans.append((start, end))
    return spans


# The logical lines of the statement being converted (statements), and for
# each line that normalize_line changed, the line before the change with the
# position maps between the two (`_segment_maps`).  `_CTX` holds the indices
# of the lines of the statement being converted, in order.  Set by
# irml_parse_module and FunctionBody.
_LINES: dict[int, str] = {}
_WRITTEN: dict[int, tuple[str, list[int], list[int]]] = {}
_CTX: list[int] = []


def forget_lines(upto: int) -> None:
    """Drop the lines up to index `upto` from `_LINES` and `_WRITTEN`: the
    statements they belong to are converted (the .ll is read once, so only
    the lines of the statement being converted are held)."""
    for k in list(_LINES):
        if k <= upto:
            del _LINES[k]
    if _WRITTEN:
        for k in list(_WRITTEN):
            if k <= upto:
                del _WRITTEN[k]


def written_slices(source: str, spans: list[tuple[int, int]]) -> list[str]:
    """The slices `spans` of `source`, as written in the input.

    `source` is the code of the statement (the code of the lines in `_CTX`
    without their comments, stripped and joined with a space, or a part of
    that).  A slice is mapped back through the maps of `_WRITTEN` to the
    text before the spacing and name rewrites (section 18.6), so `<unparsed>`
    keeps the text as written (section 18.2).  When `source` cannot be found in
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
        line = _LINES.get(k)
        if line is None:
            return out
        code, _ = strip_comment(line)
        s = len(code) - len(code.lstrip(WS))
        e = len(code.rstrip(WS))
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


# The <unparsed> elements (and the module-level <line>s) of the module being
# converted, in document order, counted as they are made (section 18.4): the
# converter then knows at the end whether there are any without a walk of
# the tree.  Reset by irml_parse_module.
_UNPARSED: list[etree._Element] = []


def _append_unparsed(node: etree._Element, fragments: list[str]) -> None:
    for fragment in fragments:
        _UNPARSED.append(el(node, "unparsed", fragment))
    if fragments:
        # <Function_Attrs> stays the last child of a function element.
        tail = node.find("Function_Attrs")
        if tail is not None:
            node.remove(tail)
            node.append(tail)


def report_unparsed(node: etree._Element, source: str,
                    table: "TypeTable | None" = None,
                    implied: "list[str] | None" = None,
                    known: "list[str] | None" = None) -> list[str]:
    """Append one `<unparsed>` per slice of `source` left unconsumed.

    Each `<unparsed>` holds source text verbatim, so `//unparsed` finding
    nothing means every part of every line reached the output.  The text is
    that of the lines as written, before the spacing and name rewrites of
    section 18.6 (`written_slices`).
    """
    fragments = written_slices(source, unconsumed_spans(node, source, table,
                                                        implied, known))
    _append_unparsed(node, fragments)
    return fragments


class Instruction:
    """A constant expression taken apart for its operator's handler
    (emit_constexpr): the operator, its flags and its operand text."""
    __slots__ = ("source", "result", "opcode", "flags", "rest")

    def __init__(self) -> None:
        self.source = ""
        self.result: str | None = None
        self.opcode = ""
        self.flags: list[str] = []
        self.rest = ""


# Optimization flags (section 9.2): what the IR printer writes in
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
    """The flag elements of an instruction, in the printer's order (section 9.2):
    call prefixes (`tail`, ...), which the printer writes before the opcode,
    then `atomic` `weak` `volatile`, then one `<flag>` holding the
    optimization flags (only when there is one), then the other flags
    (`inalloca`, `swifterror`, ...) in the order written."""
    if not flags:
        return []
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


# -- constant-expression operators (emit_constexpr; the instructions are read
# by the token parser below) ---------------------------------------------------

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
    emit_value(node, "input", type_, source[pos:].strip(WS), table)
    if dest:
        # The destination type, described inside <to> as in a <type> slot.
        describe_type(etree.SubElement(node, "to"), dest.strip(WS), table)


def addrspace_in(type_text: str) -> "str | None":
    """The N of the first `addrspace(N)` in `type_text`, or None."""
    i = type_text.find("addrspace")
    if i < 0:
        return None
    j = _skip_ws(type_text, i + 9)
    if type_text[j:j + 1] != "(":
        return None
    k = type_text.find(")", j + 1)
    return None if k < 0 else type_text[j + 1:k]


def _pointer_node(node, tag, text, table) -> etree._Element:
    """`<tag>[<addrspace>N</addrspace>]<ptr>%p</ptr><align>8</align></tag>`;
    a vector of pointers gets `<type><vector>..</vector></type>` instead of
    `<addrspace>`.

    The pointer's type is otherwise implied (`ptr`), but an address space is
    part of that type and must be kept; it is written first, in source order.
    """
    sub = etree.SubElement(node, tag)
    type_, pos = read_type(text)
    if vector_type((type_ or "").strip(WS)):
        # A vector of pointers (`getelementptr i32, <4 x ptr> %p, i64 3`):
        # the type is not implied, so it is written in <type> (7.10).
        describe_type(sub, type_, table)
    else:
        space = addrspace_in(type_) if type_ else None
        if space is not None:
            el(sub, "addrspace", space.strip(WS))
    attrs, value = strip_param_attributes(text[pos:])
    emit_value(sub, "ptr", type_, value, table)
    emit_param_attrs(sub, attrs)
    return sub


def _emit_gep(node, ins, table) -> None:
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    type_, _ = read_type(parts[0]) if parts else (None, 0)
    render_type(node, type_, table)
    if len(parts) > 1:
        _pointer_node(node, "input", parts[1], table)
    indices = etree.SubElement(node, "indices")
    for part in parts[2:]:
        stripped = part.lstrip(WS)
        inrange = stripped.startswith("inrange") and is_ws(stripped[7:8])
        index = emit_typed_value(indices, "index",
                                 stripped[7:].lstrip(WS) if inrange else part, table)
        if inrange:
            # `inrange` (constant expressions only), before the index.
            index.insert(0, etree.Element("inrange"))


def emit_func_type(node: etree._Element, fn_type: str,
                   table: TypeTable) -> etree._Element:
    """`(ptr, ...)` -> `<func_type><args><arg><type>ptr</type></arg>
    <vararg/></args></func_type>`, laid out like the arguments of an alias's
    `<function>` and of `<define>`.  The return type is the call's `<type>`.
    """
    holder = etree.SubElement(node, "func_type")
    args = etree.SubElement(holder, "args")
    inner = fn_type.strip(WS)
    if inner.startswith("(") and inner.endswith(")"):
        inner = inner.removeprefix("(").removesuffix(")")
    for param in split_top_level(inner):
        param = param.strip(WS)
        if param == "...":
            etree.SubElement(args, "vararg")
        elif param:
            describe_type(etree.SubElement(args, "arg"), param, table)
    return holder


# Keywords printed between `asm` and the asm string by the 18.1.3 AsmWriter
# (writeAsOperandInternal), in this order.
INLINE_ASM_FLAGS = ("sideeffect", "alignstack", "inteldialect", "unwind")
def inline_asm_parts(text: str) -> "tuple[list[str], str, str] | None":
    """`asm [flags] "string", "constraints"` -> (the flag words, the two
    strings between their quotes); None for any other text."""
    if not text.startswith("asm") or not is_ws(text[3:4]):
        return None
    rest = text[3:]
    words: list[str] = []
    while True:
        rest = rest.lstrip(WS)
        if rest[:1] == '"':
            break
        word = word_at(rest, 0, "abcdefghijklmnopqrstuvwxyz")
        if not word or not is_ws(rest[len(word):len(word) + 1]):
            return None
        words.append(word)
        rest = rest[len(word):]
    q = rest.find('"', 1)
    if q < 0:
        return None
    string, rest = rest[1:q], rest[q + 1:].lstrip(WS)
    if rest[:1] != ",":
        return None
    rest = rest[1:].lstrip(WS)
    if rest[:1] != '"':
        return None
    q = rest.find('"', 1)
    if q < 0 or rest[q + 1:].strip(WS):
        return None
    return words, string, rest[1:q]


def emit_inline_asm(node: etree._Element, callee: str) -> bool:
    """`asm sideeffect "nop", ""` in place of `<func_name>`:

    `<inline_asm><sideeffect/><asm_string>nop</asm_string>
    <constraints></constraints></inline_asm>`.  The two strings are kept as
    written between their quotes.  Returns False if `callee` is not inline
    assembly.
    """
    parts = inline_asm_parts(callee.strip(WS))
    if parts is None:
        return False
    words, asm_string, constraints = parts
    holder = etree.SubElement(node, "inline_asm")
    # The `asm` keyword is carried by <inline_asm> itself.
    holder.set(IMPLIED_ATTR, "asm")
    for word in words:
        # Unknown words are left out and reported by the residual check.
        if word in INLINE_ASM_FLAGS:
            etree.SubElement(holder, word)
    el(holder, "asm_string", asm_string)
    el(holder, "constraints", constraints)
    return True


def _emit_bundles(node: etree._Element, text: str, table: TypeTable) -> None:
    """`"tag"(ty val, ...)` entries -> <bundles><bundle><tag/><args/>."""
    bundles = etree.SubElement(node, "bundles")
    for entry in split_top_level(text):
        if not entry:
            continue
        close = entry.find('"', 1) if entry[:1] == '"' else -1
        rest = entry[close + 1:].strip(WS) if close > 0 else ""
        if not (rest[:1] == "(" and rest.endswith(")")):
            # Left for the residual check to report verbatim.
            continue
        bundle = etree.SubElement(bundles, "bundle")
        el(bundle, "tag", entry[1:close])
        args = etree.SubElement(bundle, "args")
        for arg in split_top_level(rest[1:-1]):
            if arg:
                emit_typed_value(args, "arg", arg, table)


def _emit_cmp(node, ins, table) -> None:
    el(node, "output", ins.result)
    bits = ins.rest.split(None, 1)
    el(node, "cond", bits[0])
    remainder = bits[1] if len(bits) > 1 else ""
    type_, pos = read_type(remainder)
    describe_type(node, type_, table)
    for i, operand in enumerate(split_top_level(remainder[pos:]), start=1):
        emit_value(node, f"input{i}", type_, operand, table)


def _emit_aggregate(node, ins, table) -> None:
    """extractvalue / insertvalue / extractelement / insertelement."""
    el(node, "output", ins.result)
    parts = split_top_level(ins.rest)
    type_, pos = read_type(parts[0])
    describe_type(node, type_, table)
    emit_value(node, "input", type_, parts[0][pos:].strip(WS), table)
    for i, part in enumerate(parts[1:], start=1):
        ptype, ppos = read_type(part)
        if ptype:
            emit_typed_value(node, f"operand{i}", part, table)
        else:
            el(node, "index", part)


# The constant-expression operators with a handler of their own (the others
# are binary operators or casts; emit_constexpr).
_HANDLERS = {
    "getelementptr": _emit_gep,
    "icmp": _emit_cmp,
    "fcmp": _emit_cmp,
    "extractelement": _emit_aggregate,
    "insertelement": _emit_aggregate,
    "shufflevector": _emit_aggregate,
}


# ---------------------------------------------------------------------------
# function / module level
# ---------------------------------------------------------------------------

def module_id_of(comment: str) -> "str | None":
    """The `...` of a `; ModuleID = '...'` comment, or None."""
    t = comment.lstrip(WS)
    if not t.startswith("ModuleID"):
        return None
    t = t[8:].lstrip(WS)
    if t[:1] != "=":
        return None
    t = t[1:].lstrip(WS)
    end = t.find("'", 1) if t[:1] == "'" else -1
    return None if end < 0 else t[1:end]


def header_line(code: str) -> "tuple[str, str] | None":
    """`source_filename = "..."` / `target <name> = "..."` (the header
    lines of a module, chapter 4): (the attribute name `source_filename` or
    `target_<name>`, the quoted value), or None.  The value is a single
    string constant; LLVM strings contain no `"` (it is written \22)."""
    if code.startswith("source_filename"):
        attr, rest = "source_filename", code[15:]
    elif code.startswith("target") and is_ws(code[6:7]):
        name = ident_at(code, _skip_ws(code, 6))
        if not name:
            return None
        attr, rest = "target_" + name, code[_skip_ws(code, 6) + len(name):]
    else:
        return None
    rest = rest.lstrip(WS)
    if rest[:1] != "=":
        return None
    value = rest[1:].lstrip(WS)
    if len(value) < 2 or value[0] != '"' or value[-1] != '"' or '"' in value[1:-1]:
        return None
    return attr, value


def _unquote(text: str) -> str:
    text = text.strip(WS)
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



def _skip_ws(t: str, i: int) -> int:
    while i < len(t) and is_ws(t[i]):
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
    if t[i] in "@%" and name_end(t, i) > 0:
        # A name ends at the first character that cannot be in it
        # (`@f!dbg !5` is `@f` and `!dbg`).
        j = name_end(t, i)
        return t[i:j], j
    j = token_end(t, i)
    if j == i:
        return "", i
    word = t[i:j]
    if word in ("dso_local_equivalent", "no_cfi"):
        # `dso_local_equivalent @f`, `no_cfi @f` (parseValID): the name too.
        k = _skip_ws(t, j)
        n = token_end(t, k)
        return (t[i:n], n) if n > k else (t[i:j], j)
    # A constant expression such as `bitcast (ptr @f to ptr)`, with any
    # keywords between the opcode and `(`: `getelementptr inbounds (...)`,
    # `icmp eq (...)`, `add nuw (...)`.
    k = _skip_ws(t, j)
    if word in CONSTEXPR_OPCODES or word == "splat":
        while True:
            w = word_at(t, k, _LOWER_WORD_CHARS)
            if not w or is_digit(w[0]):
                break
            k = _skip_ws(t, k + len(w))
    if k < len(t) and t[k] == "(" and not word.strip(_LOWER_CHARS):
        j = match_bracket(t, k)
    return t[i:j], j


def _skip_token(t: str, i: int) -> int:
    """Advance past one token without interpreting it."""
    if t[i] == '"':
        return skip_string(t, i)
    if t[i] in OPEN_BRACKETS:
        return match_bracket(t, i)
    j = token_end(t, i)
    return j if j > i else i + 1


# Calling convention numbers the 18.1.3 IR printer writes by name
# (AsmWriter.cpp PrintCallingConv, numbers from CallingConv.h); any other
# number is written `ccN`, and C (0) is not written at all (section 6.3).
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
    w = written.strip(WS)
    number = w[2:].lstrip(WS) if w.startswith("cc") else ""
    if number and is_digit(number):
        n = int(number)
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
    t = text.lstrip(WS)
    word = keyword_at(t)
    if not word:
        return None, text
    if word == "cc":
        found = digits_after(t, 2, space=False)
        if found:
            end = found[1]
            return t[:end].strip(WS), t[end:]
        return None, text
    if word in CCONV_KEYWORDS or (word[:2] == "cc" and is_digit(word[2:])):
        return word, t[len(word):]
    return None, text


def _signature_starts(t: str) -> bool:
    """True if `[ret attrs] <type> @name` begins at the start of `t`."""
    _, rest = strip_param_attributes(t)
    ret_type, pos = read_type(rest)
    if not ret_type:
        return False
    k = _skip_ws(rest, pos)
    return rest[k:k + 1] == "@" and name_end(rest, k) > 0


def _reaches_signature(t: str, limit: int = 8) -> bool:
    """True if skipping a few leading words makes `_signature_starts` hold."""
    for _ in range(limit):
        if _signature_starts(t):
            return True
        word = keyword_at(t)
        if not word:
            return False
        t = t[len(word):].lstrip(WS)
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
    text = header.strip(WS)

    # `declare` prints its metadata attachments right after the keyword,
    # before the linkage: `declare !dbg !5 void @f(i32)`.
    lead_metadata: list[tuple[str, str]] = []
    while True:
        pair = md_pair_at(text, 0)
        if not pair:
            break
        lead_metadata.append((pair[0], pair[1]))
        text = text[pair[2]:].strip(WS)
    # The modifiers are written after <args> in the order written; the ones
    # before the type wait here until <args> is made (`flush`).
    pending: list[tuple[str, str | None]] = []

    def modifier(name: str, value: str | None = None) -> None:
        pending.append((name, value))

    def flush() -> None:
        for name, value in pending:
            el(node, name, value)
        pending.clear()

    # --- before the return type: linkage, visibility, cconv -------------
    while True:
        i = _skip_ws(text, 0)
        word = keyword_at(text, i)
        if not word:
            break
        conv, after = read_calling_conv(text)
        if conv is not None:
            printed = printed_calling_conv(conv)
            if printed != conv:
                # Written in another form (`cc 10`), or not at all (`ccc`).
                _add_implied(node, conv)
            if printed is not None:
                modifier("callingconv", printed)
            text = after.strip(WS)
            continue
        if word in LINKAGE_KEYWORDS:
            modifier(word)
            text = text[i + len(word):].strip(WS)
            continue
        if _signature_starts(text):
            # The return attributes / return type begin here.
            break
        rest = text[i + len(word):].strip(WS)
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
    text = text[pos:].strip(WS)

    if text[:1] == "@" and name_end(text, 0) > 0:
        j = name_end(text, 0)
        el(node, "func_name", text[:j])
        text = text[_skip_ws(text, j):]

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

        if text[i] == "#" and word_at(text, i + 1, _DIGITS):
            group = "#" + word_at(text, i + 1, _DIGITS)
            attr_groups.append(group)
            i += len(group)
            continue

        if text[i] == "!":
            pair = md_pair_at(text, i)
            if pair and not text.startswith(("(", "{"), pair[2]):
                metadata.append((pair[0], pair[1]))
                i = pair[2]
                continue
            # A node written in place: `!prof !{...}`, `!dbg !DILocation(...)`
            # (as on an instruction, 9.4).
            j = name_end(text, i)
            k = _skip_ws(text, j) if j > 0 else -1
            if k > 0 and md_node_opens(text[k:]):
                opens = k + 1 + len(word_at(text, k + 1, _IDENT_CHARS))
                end = match_bracket(text, opens)
                metadata.append((text[i:j], text[k:end]))
                i = end
                continue
            i = _skip_token(text, i)
            continue

        if text[i] == '"':
            # A string attribute written directly (`"frame-pointer"="all"`)
            # is not printed by the 18.1 IR printer (it writes `#N`): no
            # element; the residual check reports it (section 6.3, chapter 18).
            found = string_attr_at(text, i)
            if found:
                i = found[2]
                continue

        word = keyword_at(text, i)
        if not word:
            i = _skip_token(text, i)
            continue
        j = i + len(word)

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
                    flush()
                    holder = el(node, word)
                    describe_type(holder, ctype, table)
                    emit_value(holder, "value", ctype, value.strip(WS), table)
                    i = end
                    continue

        if word == "comdat":
            k = _skip_ws(text, j)
            if k < len(text) and text[k] == "(":
                end = match_bracket(text, k)
                modifier("comdat", text[k + 1:end - 1].strip(WS))
                i = end
            else:
                modifier("comdat")
                i = j
            continue

        if word == "align" and not text.startswith("(", j):
            found = digits_after(text, j, space=True)
            if found:
                modifier(word, found[0])
                i = found[1]
                continue

        k = _skip_ws(text, j)
        if word == "addrspace" and text.startswith("(", k):
            end = match_bracket(text, k)
            modifier("addrspace", text[k + 1:end - 1].strip(WS))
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
            # (section 6.3, chapter 18).
            k = _skip_ws(text, j)
            i = match_bracket(text, k) if text.startswith("(", k) else j
            continue

        if word in MODIFIER_KEYWORDS:
            modifier(word)
            i = j
            continue

        # Unknown: leave it for the residual check.
        i = _skip_token(text, i)

    flush()
    emit_attrs(node, attr_groups)
    emit_metadata(node, metadata)


def debug_record_kind(code: str) -> str:
    """The `dbg_...` of a debug record `#dbg_...(...)` at the start of
    `code`, or ''."""
    if not code.startswith("#dbg_"):
        return ""
    kind = word_at(code, 1, _IDENT_CHARS)
    return kind if code[_skip_ws(code, 1 + len(kind)):][:1] == "(" else ""


def md_pair_at(text: str, i: int) -> "tuple[str, str, int] | None":
    """`!name !value` (two metadata names, white space allowed between)
    at text[i], after white space: (name, value, end index), or None."""
    i = _skip_ws(text, i)
    if text[i:i + 1] != "!":
        return None
    j = name_end(text, i)
    if j < 0:
        return None
    k = _skip_ws(text, j)
    if text[k:k + 1] != "!":
        return None
    end = name_end(text, k)
    return None if end < 0 else (text[i:j], text[k:end], end)


def emit_debug_record(body_el: etree._Element, code: str,
                      table: TypeTable) -> etree._Element:
    """`#dbg_value(a, b, c, d)` -> `<dbg_value><value>a</value>...</dbg_value>`.

    Arguments are kept positionally, as written.  No role is assigned to a
    position: the record kinds and their argument order are not part of the
    LLVM 18.1 IR this converter targets, so no meaning is asserted here.
    """
    kind = debug_record_kind(code)
    node = etree.SubElement(body_el, sanitize_tag(kind))
    open_at = code.index("(", 1)
    close = match_bracket(code, open_at)
    for arg in split_top_level(code[open_at + 1:close - 1]):
        if arg:
            fill_metadata_value(etree.SubElement(node, "value"), arg, table)
    report_unparsed(node, code, table)
    return node


def uselistorder_parts(code: str) -> "tuple[str, str] | None":
    """`uselistorder ...` / `uselistorder_bb ...` -> (the keyword, the
    rest); None for any other text.  The rest follows white space, or a
    `@`/`%` name directly."""
    kind = "uselistorder_bb" if code.startswith("uselistorder_bb") else (
        "uselistorder" if code.startswith("uselistorder") else "")
    if not kind:
        return None
    rest = code[len(kind):]
    if is_ws(rest[:1]):
        return kind, rest.lstrip(WS)
    return (kind, rest) if rest[:1] in "@%" else None


def emit_uselistorder(parent: etree._Element, code: str,
                      table: TypeTable) -> etree._Element:
    """`uselistorder <ty> <v>, { i, ... }` / `uselistorder_bb @f, %bb, { ... }`

    18.1 prints these after a function's blocks (only `uselistorder`) and at
    module level after all functions (both forms), when use-list order is
    preserved.
    """
    kind, rest = uselistorder_parts(code.strip(WS))
    node = etree.SubElement(parent, kind)
    parts = split_top_level(rest)
    shuffle = parts[-1].strip(WS) if parts else ""
    operands = parts[:-1]
    if kind == "uselistorder_bb":
        # The target is the block; the function only says which one it is.
        if len(operands) >= 1:
            el(node, "func_name", operands[0].strip(WS))
        if len(operands) >= 2:
            el(node, "block_ref", operands[1].strip(WS))
    elif operands:
        vtype, pos = read_type(operands[0])
        # The type follows section 7.10 like any other <type>.
        describe_type(node, vtype, table)
        # The value follows section 9.5 (a constant expression is its element).
        emit_value(node, "value", vtype, operands[0][pos:].strip(WS), table)
    indices = etree.SubElement(node, "indices")
    if shuffle.startswith("{") and shuffle.endswith("}"):
        for index in split_top_level(shuffle.removeprefix("{").removesuffix("}")):
            if index.strip(WS):
                el(indices, "index", index.strip(WS))
    report_unparsed(node, code, table)
    return node


def comment_element(item) -> etree._Element:
    """An IR comment as a <comment> element (section 3.1).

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
    of its line as its `line` attribute (section 3.1).  Line-end comments go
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


TERMINATOR_OPCODES = {"ret", "br", "switch", "indirectbr", "invoke", "callbr",
                      "resume", "catchswitch", "catchret", "cleanupret",
                      "unreachable"}


# ---------------------------------------------------------------------------
# token parser for the instructions of a function body (chapter 10)
# ---------------------------------------------------------------------------
# An instruction's text is cut once into tokens (tokenize, with their
# positions); emit_instruction reads them in order, following the
# instruction's grammar (LangRef / LLParser), and makes the elements as it
# goes, with the type and value primitives (describe_type, render_type,
# emit_value) on exact slices of the text.  Every token is read by the
# grammar, so an instruction fully read needs no residual check (section 18.3).
# Tokens a handler passes over (function attributes written directly on a
# call) or leaves unread, and a statement a handler cannot read at all
# (Fallback: only the result and <metadata> are kept), go through the
# residual check, which reports them in <unparsed> (chapter 18).

# A token is a quoted string with its `%` `@` `!` `$` `c` prefix, a word
# (the characters below, with a `%` `@` `!` `#` `^` `$` prefix: a prefix
# begins a token even glued to the word before it, `i32%x`), or any other
# character that is not white space, on its own.
_TOK_WORD_CHARS = "-+abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ$._0123456789\\"
_TOK_PREFIXES = "%@!#^$"
# The statement with its word characters, name prefixes, white space and
# the twelve delimiters below removed: what is left (usually nothing) are
# the other characters, each a token of its own.  `_TOK_OTHERS_NUL` also
# removes the NUL marker of _with_strings.
_TOK_OTHERS = str.maketrans("", "", _TOK_WORD_CHARS + "%@!#^ \t\n\r\x0b\x0c(),[]{}<>=*:")
_TOK_OTHERS_NUL = str.maketrans("", "", _TOK_WORD_CHARS + "%@!#^ \t\n\r\x0b\x0c(),[]{}<>=*:\0")


def _split_plain(src: str, others=_TOK_OTHERS) -> list[str]:
    """The tokens of statement text without a string literal: each
    delimiter and each other character (`others`) set apart with spaces,
    each name prefix with a space before it, then split at white space.
    (Chosen for speed: str has no split at several delimiters, so cutting
    at the delimiters directly needs a Python loop, measured 2.5 times
    slower; the chain of str.replace and str.split runs entirely in C and
    is faster than a regular expression.  IMPL-llvmir2xml.md 4.10.3.)"""
    rest = src.translate(others)
    if rest:
        for c in set(rest):
            src = src.replace(c, " " + c + " ")
    return ws_split((src.replace("(", " ( ").replace(")", " ) ").replace(",", " , ")
            .replace("[", " [ ").replace("]", " ] ").replace("{", " { ")
            .replace("}", " } ").replace("<", " < ").replace(">", " > ")
            .replace("=", " = ").replace("*", " * ").replace(":", " : ")
            .replace("%", " %").replace("@", " @").replace("!", " !")
            .replace("#", " #").replace("^", " ^")))


def _with_strings(src: str, prefixes: str, word_chars: str, glue: str,
                  split_plain, others) -> list[str]:
    """The tokens of `src`, text with string literals.  A string literal
    is a `"` pair (paired from the left; an unclosed `"` is not a string)
    with its prefix: the character before the opening quote when it is
    one of `prefixes` and does not continue a word, that is, it is not a
    word character (`a%"x"` is `a` `%"x"`) or the character before it is
    not one of `glue` (word characters and name prefixes: `cc"x"` is
    `cc` `"x"`, `^c"x"` is `^c` `"x"`).  The text outside the strings is
    tokenized at once (`split_plain`, with `others`: the translation that
    also removes the NUL marker standing for each string), unless the
    text holds a NUL itself (then piece by piece)."""
    parts: list[str] = []          # the text outside the strings
    strings: list[str] = []
    pos = 0
    i = src.find('"')
    while i >= 0:
        j = src.find('"', i + 1)
        if j < 0:
            break
        start = i - 1 if i and src[i - 1] in prefixes and (
            src[i - 1] not in word_chars or i < 2
            or src[i - 2] not in glue) else i
        parts.append(src[pos:start])
        strings.append(src[start:j + 1])
        pos = j + 1
        i = src.find('"', pos)
    parts.append(src[pos:])
    if "\0" in src:
        out: list[str] = []
        for piece, lit in zip(parts, strings):
            out += split_plain(piece)
            out.append(lit)
        out += split_plain(parts[-1])
        return out
    toks = split_plain(" \0 ".join(parts), others)
    k = 0
    for lit in strings:              # each marker becomes its string
        k = toks.index("\0", k)
        toks[k] = lit
    return toks


def tokenize(src: str) -> list[str]:
    """The tokens of a statement: quoted strings with their prefix
    (`c"..."`, `%"..."`), words (names included), and every other
    character on its own (the comment above)."""
    if '"' not in src:
        return _split_plain(src)
    return _with_strings(src, '%@!$c', _TOK_WORD_CHARS,
                         _TOK_WORD_CHARS + _TOK_PREFIXES,
                         _split_plain, _TOK_OTHERS_NUL)


OPEN = "([{<"
CLOSE = ")]}>"
PAIR = {"(": ")", "[": "]", "{": "}", "<": ">"}
PAIR_REV = {")": "(", "]": "[", "}": "{", ">": "<"}
PRIMITIVE_WORDS = frozenset({"void", "half", "bfloat", "float", "double", "fp128",
                             "x86_fp80", "x86_mmx", "x86_amx", "ppc_fp128", "label",
                             "metadata", "token", "ptr", "opaque"})


def is_primitive(tok: str) -> bool:
    """Whether the token is a primitive type word: one of PRIMITIVE_WORDS
    or `iN`."""
    return tok in PRIMITIVE_WORDS or (tok[0] == "i" and is_digit(tok[1:]))


def is_word(tok: str) -> bool:
    """`[A-Za-z_][-A-Za-z0-9_.]*` as a whole."""
    return tok.isascii() and (is_alpha(tok[0]) or tok[0] == "_") and \
        tok.replace("-", "").replace(".", "").isidentifier()


def is_local_name(s: str) -> bool:
    """A local name as a whole: `%name` or `%"..."`."""
    if s[:1] != "%" or len(s) < 2:
        return False
    if s[1] == '"':
        return len(s) >= 3 and s[-1] == '"' and '"' not in s[2:-1]
    return s.isascii() and not s[1:].translate(_NAME_CHARS_DEL)


def is_label_name(s: str) -> bool:
    """The name of a label line `name:`: `[-a-zA-Z0-9_.$]+` or `"..."`."""
    if s[:1] == '"':
        return len(s) >= 2 and s[-1] == '"' and '"' not in s[1:-1]
    return bool(s) and s.isascii() and not s.translate(_NAME_CHARS_DEL)


def is_ident(tok: str) -> bool:
    """`[A-Za-z_][A-Za-z0-9_]*` as a whole."""
    return tok.isascii() and tok.isidentifier()
FN_ATTR_WORDS = FN_ATTR_KEYWORDS | LEGACY_FN_ATTRS
SubElement = etree.SubElement


class Fallback(Exception):
    pass


class Toks:
    """The tokens of one statement and a cursor over them."""
    __slots__ = ("src", "t", "i", "n", "end", "sp_i", "sp_pos", "skipped")

    def __init__(self, src: str):
        self.src = src
        self.t = tokenize(src)
        self.i = 0
        self.n = self.end = len(self.t)
        # Set when a handler passed over tokens it makes no element for
        # (function attributes written directly on a call, section 10.7): the
        # statement then goes through the residual check (section 18.3).
        self.skipped = False
        # Position search: token `sp_i` starts at or after `sp_pos` in
        # `src` (the tokens follow one another with only white space
        # between them, so each is found from the end of the one before).
        self.sp_i = self.sp_pos = 0

    def start_of(self, a: int) -> int:
        """The position in `src` of token `a`."""
        t = self.t
        find = self.src.find
        if self.sp_i > a:
            self.sp_i = self.sp_pos = 0
        i, pos = self.sp_i, self.sp_pos
        while i < a:
            pos = find(t[i], pos) + len(t[i])
            i += 1
        start = find(t[a], pos)
        self.sp_i, self.sp_pos = a + 1, start + len(t[a])
        return start

    def peek(self, k: int = 0):
        j = self.i + k
        return self.t[j] if j < self.end else None

    def take(self) -> str:
        if self.i >= self.end:
            raise Fallback("unexpected end")
        tok = self.t[self.i]
        self.i += 1
        return tok

    def expect(self, tok: str) -> None:
        if self.i >= self.end or self.t[self.i] != tok:
            raise Fallback(f"expected {tok!r}")
        self.i += 1

    def accept(self, tok: str) -> bool:
        if self.i < self.end and self.t[self.i] == tok:
            self.i += 1
            return True
        return False

    def text(self, a: int, b: int) -> str:
        if b <= a:
            return ""
        if b == a + 1:
            return self.t[a]            # one token: its own text
        start = self.start_of(a)
        self.start_of(b - 1)
        return self.src[start:self.sp_pos]

    def close_of(self, j: int) -> int:
        """Index of the bracket closing the one at `j` (same kind only)."""
        opener = self.t[j]
        closer = PAIR[opener]
        depth = 0
        t = self.t
        while j < self.end:
            tok = t[j]
            if tok == opener:
                depth += 1
            elif tok == closer:
                depth -= 1
                if depth == 0:
                    return j
            j += 1
        raise Fallback("unclosed bracket")

    def skip_group(self) -> None:
        self.i = self.close_of(self.i) + 1

    def next_sep(self) -> int:
        """Index of the next `,` at bracket depth 0 from the cursor, or end."""
        depth = 0
        j = self.i
        t = self.t
        while j < self.end:
            tok = t[j]
            if tok in OPEN:
                depth += 1
            elif tok in CLOSE:
                depth -= 1
            elif tok == "," and depth == 0:
                return j
            j += 1
        return j

    def next_sep_from(self, j: int) -> int:
        depth = 0
        t = self.t
        while j < self.end:
            tok = t[j]
            if tok in OPEN:
                depth += 1
            elif tok in CLOSE:
                depth -= 1
            elif tok == "," and depth == 0:
                return j
            j += 1
        return j

    def done(self) -> bool:
        return self.i >= self.end


# -- types and values ----------------------------------------------------------

def read_type_text(tk: Toks) -> str | None:
    """Read one type at the cursor; its source text, or None (cursor kept)."""
    i0 = tk.i
    tok = tk.peek()
    if tok is None:
        return None
    if tok in "{[<":
        tk.skip_group()
    elif tok[0] == "%" and len(tok) > 1:
        tk.i += 1
    elif tok == "target" and tk.peek(1) == "(":
        tk.i += 1
        tk.skip_group()
    elif is_primitive(tok):
        tk.i += 1
        if tok == "ptr" and tk.peek() == "addrspace" and tk.peek(1) == "(":
            tk.i += 1
            tk.skip_group()
    else:
        return None
    if tk.peek() == "*":
        raise Fallback("typed pointer")
    return tk.text(i0, tk.i)


def read_type_or_fail(tk: Toks) -> str:
    t = read_type_text(tk)
    if t is None:
        raise Fallback("expected type")
    return t


def value_to_sep(tk: Toks) -> str:
    """The text of the tokens up to the next top-level `,` (not consumed)."""
    j = tk.next_sep()
    if j == tk.i:
        raise Fallback("empty value")
    text = tk.text(tk.i, j)
    tk.i = j
    return text


def read_param_attrs(tk: Toks) -> list:
    attrs = []
    while tk.i < tk.end:
        tok = tk.t[tk.i]
        if tok[0] == '"':
            key = tok.removeprefix('"').removesuffix('"')
            tk.i += 1
            if tk.peek() == "=" and (tk.peek(1) or "").startswith('"'):
                tk.i += 1
                attrs.append((STRING_ATTR, (key, tk.take().removeprefix('"').removesuffix('"'))))
            else:
                attrs.append((STRING_ATTR, (key, None)))
            continue
        if tok in PARAM_ATTR_KEYWORDS:
            tk.i += 1
            if tk.peek() == "(":
                a = tk.i
                tk.skip_group()
                attrs.append((tok, tk.text(a + 1, tk.i - 1).strip(WS)))
            elif tok in ("align", "alignstack", "dereferenceable",
                         "dereferenceable_or_null") and is_digit((tk.peek() or "")):
                attrs.append((tok, tk.take()))
            else:
                attrs.append((tok, ""))
            continue
        break
    return attrs


def typed_value(parent, tag: str, tk: Toks, table) -> etree._Element:
    """`<tag><type/><value/>[attrs]</tag>` from `type [attrs] value` up to
    the next top-level comma (emit_typed_value)."""
    node = etree.SubElement(parent, sanitize_tag(tag))
    j = tk.next_sep()
    t = tk.t
    i = tk.i
    # The common shape first: a scalar type and a one-token value (`i32 %x`,
    # `ptr @g`, `i64 0`), the elements written directly (what describe_type
    # and emit_value would make for them).
    if is_primitive(t[i]):
        ty = t[i]
        if j - i == 2:
            v = t[i + 1]
            if v[0] not in "[{<" and "(" not in v and v not in PARAM_ATTR_KEYWORDS:
                SubElement(node, "type").text = ty
                SubElement(node, "value").text = v
                tk.i = j
                return node
        elif ty == "metadata":
            # A metadata operand (fill_metadata_value): `metadata T v`
            # with a scalar `T` and a one-token `v` is `<var>` holding the
            # two; `metadata !DIExpression(a, b)` is `<DIExpression>` with
            # a `<value>` per one-token argument.
            if j - i == 3 and is_primitive(t[i + 1]):
                v = t[i + 2]
                if v[0] not in "[{<(" and "(" not in v and " " not in v \
                        and "\t" not in v:
                    SubElement(node, "type").text = "metadata"
                    var = SubElement(SubElement(node, "value"), "var")
                    SubElement(var, "type").text = t[i + 1]
                    SubElement(var, "value").text = v
                    tk.i = j
                    return node
            elif t[i + 1] == "!DIExpression" and t[i + 2] == "(" and t[j - 1] == ")":
                args = t[i + 3:j - 1]
                # `a , b , c`: one-token arguments at the odd positions.
                if all(x == "," for x in args[1::2]) and all(
                        x != "," and x[0] not in "([{<\"" and ")" not in x
                        for x in args[::2]) and (not args or len(args) % 2 == 1):
                    SubElement(node, "type").text = "metadata"
                    expr = SubElement(SubElement(node, "value"), "DIExpression")
                    for x in args[::2]:
                        SubElement(expr, "value").text = x
                    tk.i = j
                    return node
        else:
            # `T attrs v`: the attributes between a scalar type and a
            # one-token value (`ptr noundef nonnull align 8 %p`).
            tk.i = i + 1
            attrs = read_param_attrs(tk)
            if tk.i == j - 1:
                v = t[j - 1]
                if v[0] not in "[{<" and "(" not in v and " " not in v \
                        and "\t" not in v and v not in PARAM_ATTR_KEYWORDS:
                    SubElement(node, "type").text = ty
                    SubElement(node, "value").text = v
                    emit_param_attrs(node, attrs)
                    tk.i = j
                    return node
            tk.i = i
    whole = tk.text(i, j)
    type_ = read_type_text(tk)
    attrs = read_param_attrs(tk) if type_ else []
    value = tk.text(tk.i, j) if j > tk.i else ""
    tk.i = j
    if type_:
        describe_type(node, type_, table)
    emit_value(node, "value", type_, value or whole.strip(WS), table)
    emit_param_attrs(node, attrs)
    return node


def pointer_node(parent, tag: str, tk: Toks, table) -> etree._Element:
    """_pointer_node on the tokens up to the next top-level comma."""
    sub = etree.SubElement(parent, tag)
    j = tk.next_sep()
    type_ = read_type_text(tk)
    if type_ is not None and type_[:1] == "<" and vector_type(type_):
        describe_type(sub, type_, table)
    else:
        space = addrspace_in(type_) if type_ else None
        if space is not None:
            el(sub, "addrspace", space.strip(WS))
    attrs = read_param_attrs(tk) if type_ else []
    value = tk.text(tk.i, j) if j > tk.i else ""
    tk.i = j
    emit_value(sub, "ptr", type_, value, table)
    emit_param_attrs(sub, attrs)
    return sub


def read_align(tk: Toks):
    """`align N` at the cursor -> N (consumed), else None."""
    if tk.peek() == "align" and is_digit((tk.peek(1) or "")) and (
            tk.i + 2 >= tk.end or tk.t[tk.i + 2] == ","):
        tk.i += 2
        return tk.t[tk.i - 1]
    return None


def label_ref(tk: Toks) -> str:
    """`label %bb` -> `%bb` (the `label` keyword optional, as _strip_label)."""
    tk.accept("label")
    return tk.take()


# -- the tail: metadata attachments and attribute groups ------------------------

def md_name(tok: str) -> bool:
    return len(tok) > 1 and tok[0] == "!" and (is_alpha(tok[1]) or tok[1] in "-$._\\")


def cut_tail(tk: Toks):
    """Cut `, !name value` attachments and `#N` groups off the end (they are
    read last); return (metadata, attrs) and set tk.end."""
    t = tk.t
    end = tk.n
    metadata = []
    while end >= 3:
        last = t[end - 1]
        if last in (")", "}"):
            depth = 0
            k = end - 1
            opener = PAIR_REV[last]
            while k >= 0:
                if t[k] == last:
                    depth += 1
                elif t[k] == opener:
                    depth -= 1
                    if depth == 0:
                        break
                k -= 1
            if k <= 1:
                break
            head = t[k - 1]
            if last == ")" and md_name(head):
                vstart = k - 1
            elif last == "}" and head == "!":
                vstart = k - 1
            elif last == "}" and md_name(head):
                vstart = k
            else:
                break
            name_at = vstart - 1
        else:
            if not last.startswith("!"):
                break
            vstart = end - 1
            name_at = end - 2
        if name_at < 1 or not md_name(t[name_at]) or t[name_at - 1] != ",":
            break
        metadata.insert(0, (t[name_at], tk.text(vstart, end)))
        end = name_at - 1
    attrs = []
    k = end
    while k > 0 and t[k - 1].startswith("#") and is_digit(t[k - 1].removeprefix("#")):
        k -= 1
    if k < end and not (k > 0 and t[k - 1] == ","):
        attrs = t[k:end]
        end = k
        if end > 0 and t[end - 1] == ",":
            end -= 1
    tk.end = end
    return metadata, attrs


# -- instruction handlers --------------------------------------------------------

# -- the common shapes, read directly from the tokens ----------------------
#
# Each handler below first tries the shape LLVM 18.1 prints most often for
# its instruction (a primitive type, one-token operands) and makes the
# elements of that shape directly; anything else goes through the general
# path after it (the same elements, through the type and value primitives).

def _plain(v: str) -> bool:
    """A one-token operand written as it is (emit_value): not an
    aggregate or a constant expression, not a parameter attribute."""
    return v[0] not in "([{<" and v not in PARAM_ATTR_KEYWORDS


def h_binary(node, tk, result, table):
    el(node, "output", result)
    t, i = tk.t, tk.i
    if tk.end - i == 4 and t[i + 2] == "," and is_primitive(t[i]) \
            and _plain(t[i + 1]) and _plain(t[i + 3]):
        SubElement(node, "type").text = t[i]
        SubElement(node, "input1").text = t[i + 1]
        SubElement(node, "input2").text = t[i + 3]
        tk.i = tk.end
        return
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    emit_value(node, "input1", type_, value_to_sep(tk), table)
    i = 2
    while tk.accept(","):
        emit_value(node, f"input{i}", type_, value_to_sep(tk), table)
        i += 1


def h_cast(node, tk, result, table):
    el(node, "output", result)
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    # the operand runs to the last top-level `to`
    t = tk.t
    depth = 0
    at = -1
    for j in range(tk.i, tk.end):
        tok = t[j]
        if tok in OPEN:
            depth += 1
        elif tok in CLOSE:
            depth -= 1
        elif tok == "to" and depth == 0:
            at = j
    if at < 0:
        emit_value(node, "input", type_, tk.text(tk.i, tk.end).strip(WS), table)
        tk.i = tk.end
        return
    emit_value(node, "input", type_, tk.text(tk.i, at).strip(WS), table)
    tk.i = at + 1
    dest = read_type_or_fail(tk)
    describe_type(etree.SubElement(node, "to"), dest, table)


def h_cmp(node, tk, result, table):
    el(node, "output", result)
    el(node, "cond", tk.take())
    t, i = tk.t, tk.i
    if tk.end - i == 4 and t[i + 2] == "," and is_primitive(t[i]) \
            and _plain(t[i + 1]) and _plain(t[i + 3]):
        SubElement(node, "type").text = t[i]
        SubElement(node, "input1").text = t[i + 1]
        SubElement(node, "input2").text = t[i + 3]
        tk.i = tk.end
        return
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    emit_value(node, "input1", type_, value_to_sep(tk), table)
    i = 2
    while tk.accept(","):
        emit_value(node, f"input{i}", type_, value_to_sep(tk), table)
        i += 1


def h_ret(node, tk, result, table):
    if tk.done() or (tk.peek() == "void" and tk.i + 1 == tk.end):
        tk.i = tk.end
        el(node, "type", "void")
        return
    t, i = tk.t, tk.i
    if tk.end - i == 2 and is_primitive(t[i]) and _plain(t[i + 1]):
        SubElement(node, "type").text = t[i]
        SubElement(node, "input").text = t[i + 1]
        tk.i = tk.end
        return
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, tk.text(tk.i, tk.end).strip(WS), table)
    tk.i = tk.end


def h_br(node, tk, result, table):
    if tk.peek() == "label":
        el(node, "dest", label_ref(tk))
        return
    t, i = tk.t, tk.i
    if tk.end - i == 8 and t[i] == "i1" and _plain(t[i + 1]) and t[i + 2] == "," \
            and t[i + 3] == "label" and t[i + 5] == "," and t[i + 6] == "label":
        SubElement(node, "type").text = "i1"
        SubElement(node, "input").text = t[i + 1]
        SubElement(node, "iftrue").text = t[i + 4]
        SubElement(node, "iffalse").text = t[i + 7]
        tk.i = tk.end
        return
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, value_to_sep(tk), table)
    tk.expect(",")
    el(node, "iftrue", label_ref(tk))
    tk.expect(",")
    el(node, "iffalse", label_ref(tk))


def h_alloca(node, tk, result, table):
    el(node, "output", result)
    t, i, end = tk.t, tk.i, tk.end
    if end - i in (4, 1) and is_primitive(t[i]) and (end - i == 1 or (
            t[i + 1] == "," and t[i + 2] == "align" and is_digit(t[i + 3]))):
        # `alloca T[, align N]`
        SubElement(SubElement(node, "var"), "type").text = t[i]
        if end - i == 4:
            SubElement(node, "align").text = t[i + 3]
        tk.i = end
        return
    type_ = read_type_or_fail(tk)
    count = count_type = align = addrspace = None
    while tk.accept(","):
        a = read_align(tk)
        if a is not None:
            align = a
            continue
        if tk.peek() == "addrspace" and tk.peek(1) == "(":
            a0 = tk.i + 1
            tk.i += 1
            tk.skip_group()
            addrspace = tk.text(a0 + 1, tk.i - 1).strip(WS)
            continue
        count_type = read_type_or_fail(tk)
        count = value_to_sep(tk)
    render_type(node, type_, table, leading=count or None, leading_type=count_type)
    if align:
        el(node, "align", align)
    if addrspace is not None:
        el(node, "addrspace", addrspace)


def h_gep(node, tk, result, table):
    el(node, "output", result)
    t, i, end = tk.t, tk.i, tk.end
    if end - i >= 7 and t[i + 1] == "," and t[i + 2] == "ptr" and is_primitive(t[i]) \
            and _plain(t[i + 3]) and t[i + 4] == "," and (end - i - 4) % 3 == 0 \
            and all(t[k] == "," and is_primitive(t[k + 1]) and _plain(t[k + 2])
                    for k in range(i + 4, end, 3)):
        # `getelementptr T, ptr P, T1 V1, T2 V2, ...`
        SubElement(SubElement(node, "var"), "type").text = t[i]
        SubElement(SubElement(node, "input"), "ptr").text = t[i + 3]
        indices = SubElement(node, "indices")
        for k in range(i + 5, end, 3):
            index = SubElement(indices, "index")
            SubElement(index, "type").text = t[k]
            SubElement(index, "value").text = t[k + 1]
        tk.i = end
        return
    type_ = read_type_or_fail(tk)
    render_type(node, type_, table)
    if tk.accept(","):
        pointer_node(node, "input", tk, table)
    indices = etree.SubElement(node, "indices")
    while tk.accept(","):
        inrange = tk.accept("inrange")
        index = typed_value(indices, "index", tk, table)
        if inrange:
            index.insert(0, etree.Element("inrange"))


def h_phi(node, tk, result, table):
    el(node, "output", result)
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    incomings = etree.SubElement(node, "incomings")
    if tk.i >= tk.end:
        return                 # no pair at all: `%r = phi i32` (section 10.10)
    first = True
    while first or tk.accept(","):
        first = False
        if tk.peek() != "[":
            raise Fallback("phi incoming")
        tk.i += 1
        inc = etree.SubElement(incomings, "incoming")
        emit_value(inc, "value", type_, value_to_sep(tk), table)
        tk.expect(",")
        el(inc, "label", tk.take())
        tk.expect("]")


def h_select(node, tk, result, table):
    el(node, "output", result)
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, value_to_sep(tk), table)
    tk.expect(",")
    typed_value(node, "iftrue", tk, table)
    tk.expect(",")
    typed_value(node, "iffalse", tk, table)


def h_fneg(node, tk, result, table):
    el(node, "output", result)
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, tk.text(tk.i, tk.end).strip(WS), table)
    tk.i = tk.end


def h_unreachable(node, tk, result, table):
    return


def h_aggregate(node, tk, result, table):
    el(node, "output", result)
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    emit_value(node, "input", type_, value_to_sep(tk), table)
    i = 1
    while tk.accept(","):
        j = tk.i
        ptype = read_type_text(tk)
        tk.i = j
        if ptype:
            typed_value(node, f"operand{i}", tk, table)
        else:
            el(node, "index", value_to_sep(tk))
        i += 1




def _call_head_at(tk: Toks, i: int) -> bool:
    """True if `[ret attrs] [addrspace(N)] <type> <callee...>` starts at
    token `i` (the cursor is left where it was)."""
    saved = tk.i
    tk.i = i
    try:
        read_param_attrs(tk)
        if tk.peek() == "addrspace" and tk.peek(1) == "(":
            tk.i += 1
            tk.skip_group()
        ret_type = read_type_text(tk)
        return bool(ret_type) and tk.i < tk.end
    except Fallback:
        return False
    finally:
        tk.i = saved


def h_call(node, tk, result, table, opcode):
    if result:
        el(node, "output", result)
    modifiers = []
    # calling convention
    tok = tk.peek()
    if tok == "cc" and is_digit((tk.peek(1) or "")):
        conv = tk.text(tk.i, tk.i + 2)
        tk.i += 2
    elif tok is not None and (tok in CCONV_KEYWORDS or (tok[:2] == "cc" and is_digit(tok[2:]))):
        conv = tk.take()
    else:
        conv = None
    if conv is not None:
        printed = printed_calling_conv(conv)
        if printed is not None:
            modifiers.append(("callingconv", printed))
        if printed != conv:
            modifiers.append((IMPLIED_ATTR, conv))
    # An unknown leading word (a calling convention missing from the table,
    # say) would otherwise end up as the return type.  Pass over such words
    # only when what follows reads as [ret attrs] [addrspace] <type>
    # <callee>; the words are then reported by the residual check
    # (_call_head_starts).
    if not _call_head_at(tk, tk.i):
        start = tk.i
        found = False
        for _ in range(8):
            tok = tk.peek()
            if tok is None or not is_word(tok):
                break
            tk.i += 1
            if _call_head_at(tk, tk.i):
                found = True
                break
        if found:
            tk.skipped = True
        else:
            tk.i = start
    ret_attrs = read_param_attrs(tk)
    if tk.peek() == "addrspace" and tk.peek(1) == "(":
        a0 = tk.i + 1
        tk.i += 1
        tk.skip_group()
        modifiers.append(("addrspace", tk.text(a0 + 1, tk.i - 1).strip(WS)))
    ret_type = read_type_text(tk)
    if ret_type is None:
        raise Fallback("call return type")
    describe_type(node, ret_type, table)
    if ret_attrs:
        emit_param_attrs(etree.SubElement(node, "ret_attrs"), ret_attrs)
    # function type `(args)` before the callee
    if tk.peek() == "(":
        a0 = tk.i
        tk.skip_group()
        emit_func_type(node, tk.text(a0, tk.i), table)
    # callee: a name, a constant expression `op (...)`, or inline asm; it
    # ends at the `(` of the argument list, which is the last top-level `(`
    # before the tail.  Find the argument list: scan for `(` at depth 0
    # whose preceding token is a name or `)` or an asm string.
    # (_split_callee: the first `(...)` group after a name, a `)` or an asm
    # string; otherwise the last group.)
    t = tk.t
    j = tk.i
    depth = 0
    arg_open = -1
    last_open = -1
    while j < tk.end:
        tok = t[j]
        if tok == "(" and depth == 0:
            last_open = j
            if j > tk.i:
                prev = t[j - 1]
                if prev[0] in "@%" or prev == ")" or prev[0] == '"':
                    arg_open = j
                    break
        if tok in OPEN:
            depth += 1
        elif tok in CLOSE:
            depth -= 1
        j += 1
    if arg_open < 0:
        arg_open = last_open
    if arg_open < 0:
        raise Fallback("call args")
    callee = tk.text(tk.i, arg_open).strip(WS)
    if arg_open == tk.i + 1 and callee[0] in "@%":
        SubElement(node, "func_name").text = callee     # a name (fill_value)
    elif not emit_inline_asm(node, callee):
        emit_value(node, "func_name", None, callee, table)
    tk.i = arg_open
    close = tk.close_of(arg_open)
    args_el = etree.SubElement(node, "args")
    tk.i = arg_open + 1
    tk_end_saved = tk.end
    tk.end = close
    while tk.i < close:
        if tk.peek() == "...":
            tk.i += 1
            etree.SubElement(args_el, "vararg")
        else:
            typed_value(args_el, "arg", tk, table)
        if tk.i < close:
            tk.expect(",")
    tk.end = tk_end_saved
    tk.i = close + 1
    # tail: `#N` groups (into attrs), bundles, invoke/callbr targets
    groups = []
    while tk.i < tk.end:
        tok = t[tk.i]
        if tok[0] == "#" and is_digit(tok.removeprefix("#")):
            groups.append(tk.take())
            continue
        # Function attributes written directly (not as `#N`) are not printed
        # by the 18.1 IR printer: no element; they are passed over here and
        # the residual check reports them in <unparsed> (inline_fn_attrs).
        if tok[0] == '"':
            tk.i += 1
            if tk.peek() == "=" and (tk.peek(1) or "")[:1] == '"':
                tk.i += 2
            tk.skipped = True
            continue
        if tok in FN_ATTR_WORDS:
            tk.i += 1
            if tk.peek() == "(":
                tk.skip_group()
            tk.skipped = True
            continue
        break
    if tk.peek() == "[":
        a0 = tk.i
        tk.skip_group()
        _emit_bundles(node, tk.text(a0 + 1, tk.i - 1), table)
    if tk.peek() == "to":
        tk.i += 1
        tk.expect("label")
        target = tk.take()
        if tk.peek() == "unwind":
            tk.i += 1
            tk.expect("label")
            el(node, "normal", target)
            el(node, "unwind", tk.take())
        elif tk.peek() == "[":
            el(node, "fallthrough", target)
            indirects = etree.SubElement(node, "indirects")
            tk.i += 1
            while tk.peek() != "]":
                el(indirects, "indirect", label_ref(tk))
                if not tk.accept(","):
                    break
            tk.expect("]")
        else:
            raise Fallback("call tail")
    for name, value in modifiers:
        if name == IMPLIED_ATTR:
            _add_implied(node, value)
            continue
        el(node, name, value)
    return groups


def atomic_suffix(tk: Toks, j: int, atomic: list) -> int:
    """From the end `j` of an operand backwards, take the ordering words and
    a `syncscope("...")` written after the operand (sections 10.4, 10.5 and 10.13) into
    `atomic` (in source order) and return the operand's real end."""
    t = tk.t
    found = []
    while j > tk.i:
        if t[j - 1] in ATOMIC_ORDERINGS:
            found.insert(0, ("ordering", t[j - 1]))
            j -= 1
        elif j - 4 >= tk.i and t[j - 4] == "syncscope" and t[j - 3] == "(" and t[j - 1] == ")":
            found.insert(0, ("syncscope", t[j - 2].removeprefix('"').removesuffix('"')))
            j -= 4
        else:
            break
    atomic.extend(found)
    return j


def value_to(tk: Toks, j: int) -> str:
    text = tk.text(tk.i, j)
    if not text:
        raise Fallback("empty value")
    tk.i = j
    return text


def h_load_atomic(node, tk, result, table, atomic):
    el(node, "output", result)
    type_ = read_type_or_fail(tk)
    render_type(node, type_, table)
    tk.expect(",")
    j = atomic_suffix(tk, tk.next_sep(), atomic)
    sub = pointer_node_to(node, "input", tk, j, table)
    tk.i = tk.next_sep()
    align = None
    while tk.accept(","):
        a = read_align(tk)
        if a is None:
            raise Fallback("load operand")
        align = a
    if align:
        el(sub, "align", align)


def h_store_atomic(node, tk, result, table, atomic):
    type_ = read_type_or_fail(tk)
    render_type(node, type_, table)
    emit_value(node, "input", type_, value_to_sep(tk), table)
    tk.expect(",")
    j = atomic_suffix(tk, tk.next_sep(), atomic)
    sub = pointer_node_to(node, "output", tk, j, table)
    tk.i = tk.next_sep()
    align = None
    while tk.accept(","):
        a = read_align(tk)
        if a is None:
            raise Fallback("store operand")
        align = a
    if align:
        el(sub, "align", align)


def pointer_node_to(parent, tag: str, tk: Toks, j: int, table) -> etree._Element:
    """_pointer_node on the tokens up to `j`."""
    sub = etree.SubElement(parent, tag)
    type_ = read_type_text(tk)
    if type_ is not None and type_[:1] == "<" and vector_type(type_):
        describe_type(sub, type_, table)
    else:
        space = addrspace_in(type_) if type_ else None
        if space is not None:
            el(sub, "addrspace", space.strip(WS))
    attrs = read_param_attrs(tk) if type_ else []
    value = tk.text(tk.i, j) if j > tk.i else ""
    tk.i = j
    emit_value(sub, "ptr", type_, value, table)
    emit_param_attrs(sub, attrs)
    return sub


def h_fence(node, tk, result, table, atomic):
    atomic_suffix(tk, tk.end, atomic)
    tk.i = tk.end


def h_atomicrmw(node, tk, result, table, atomic):
    el(node, "output", result)
    tok = tk.peek()
    if tok is not None and tok[0] not in "%@" and not is_primitive(tok) \
            and tok not in "{[<":
        el(node, "operation", tk.take())
    j = atomic_suffix(tk, tk.next_sep(), atomic)
    pointer_node_to(node, "input", tk, j, table)
    tk.i = tk.next_sep()
    while tk.accept(","):
        a = read_align(tk)
        if a is not None:
            el(node, "align", a)
            continue
        j = atomic_suffix(tk, tk.next_sep(), atomic)
        typed_value_to(node, "value", tk, j, table)
        tk.i = tk.next_sep()


def typed_value_to(parent, tag: str, tk: Toks, j: int, table) -> etree._Element:
    node = etree.SubElement(parent, sanitize_tag(tag))
    whole = tk.text(tk.i, j)
    type_ = read_type_text(tk)
    attrs = read_param_attrs(tk) if type_ else []
    value = tk.text(tk.i, j) if j > tk.i else ""
    tk.i = j
    if type_:
        describe_type(node, type_, table)
    emit_value(node, "value", type_, value or whole.strip(WS), table)
    emit_param_attrs(node, attrs)
    return node


def h_cmpxchg(node, tk, result, table, atomic):
    el(node, "output", result)
    index = 0
    align = None
    first = True
    while first or tk.accept(","):
        first = False
        a = read_align(tk)
        if a is not None:
            align = a
            continue
        j = atomic_suffix(tk, tk.next_sep(), atomic)
        if index == 0:
            pointer_node_to(node, "input", tk, j, table)
        elif index <= 2:
            typed_value_to(node, ("cmp", "new")[index - 1], tk, j, table)
        else:
            raise Fallback("cmpxchg operand")
        tk.i = tk.next_sep()
        index += 1
    if align:
        el(node, "align", align)


def h_generic(node, tk, result, table):
    """resume, freeze and any opcode without a grammar of its own (10.15):
    `type value` operands at the commas, `align N` aside."""
    if result:
        el(node, "output", result)
    seps = []
    j = tk.i
    while True:
        k = tk.next_sep_from(j)
        seps.append((j, k))
        if k >= tk.end:
            break
        j = k + 1
    operands = [(a, b) for a, b in seps if not (
        b - a == 2 and tk.t[a] == "align" and is_digit(tk.t[a + 1]))]
    index = 1
    for a, b in seps:
        tk.i = a
        if b - a == 2 and tk.t[a] == "align" and is_digit(tk.t[a + 1]):
            el(node, "align", tk.t[a + 1])
            tk.i = b
            continue
        typed_value_to(node, f"input{index}" if len(operands) > 1 else "input",
                       tk, b, table)
        index += 1
    tk.i = tk.end


def h_switch(node, tk, result, table):
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    j = tk.next_sep()
    emit_value(node, "input", type_, value_to(tk, j), table)
    tk.expect(",")
    el(node, "default", label_ref(tk))
    cases = etree.SubElement(node, "cases")
    tk.expect("[")
    while tk.peek() != "]":
        case = etree.SubElement(cases, "case")
        ctype = read_type_or_fail(tk)
        describe_type(case, ctype, table)
        emit_value(case, "value", ctype, value_to_sep(tk), table)
        tk.expect(",")
        el(case, "dest", label_ref(tk))
    tk.expect("]")


def h_landingpad(node, tk, result, table):
    el(node, "output", result)
    type_ = read_type_or_fail(tk)
    describe_type(node, type_, table)
    clauses = etree.SubElement(node, "clauses")
    while tk.peek() in ("cleanup", "catch", "filter"):
        kind = tk.take()
        clause = etree.SubElement(clauses, "clause")
        el(clause, "kind", kind)
        if kind == "cleanup":
            continue
        ptype = read_type_or_fail(tk)
        # one constant: a bracketed group, a string, a name, or a word
        # (with a constant expression's parentheses) -- _read_constant
        a = tk.i
        tok = tk.take()
        if tok in "{[<(":
            tk.i = a
            tk.skip_group()
        elif tok[0] in "@%" or tok[0] == '"' or tok.startswith('c"'):
            pass
        elif tok in ("dso_local_equivalent", "no_cfi"):
            tk.take()
        else:
            while tk.peek() is not None and tk.peek() not in "(" and tk.peek() not in (
                    "cleanup", "catch", "filter") and is_alpha(tk.peek()):
                tk.take()
            if tk.peek() == "(":
                tk.skip_group()
        value = tk.text(a, tk.i)
        describe_type(clause, ptype, table)
        emit_value(clause, "value", ptype, value.strip(WS), table)


def h_indirectbr(node, tk, result, table):
    atype = read_type_or_fail(tk)
    describe_type(node, atype, table)
    emit_value(node, "input", atype, value_to_sep(tk), table)
    dests = etree.SubElement(node, "dests")
    if tk.accept(","):
        tk.expect("[")
        while tk.peek() != "]":
            read_type_or_fail(tk)
            el(dests, "dest", value_to_sep_or_close(tk))
            if not tk.accept(","):
                break
        tk.expect("]")


def value_to_sep_or_close(tk: Toks) -> str:
    """A value up to the next top-level `,` or `]` (inside a bracket)."""
    depth = 0
    j = tk.i
    t = tk.t
    while j < tk.end:
        tok = t[j]
        if tok in OPEN:
            depth += 1
        elif tok in CLOSE:
            if depth == 0:
                break
            depth -= 1
        elif tok == "," and depth == 0:
            break
        j += 1
    return value_to(tk, j)


def h_va_arg(node, tk, result, table):
    el(node, "output", result)
    vtype = read_type_or_fail(tk)
    describe_type(node, vtype, table)
    emit_value(node, "input", vtype, value_to_sep(tk), table)
    if tk.accept(","):
        describe_type(etree.SubElement(node, "result_type"), read_type_or_fail(tk), table)


def h_within(node, tk) -> None:
    if tk.peek() == "within":
        tk.i += 1
        el(node, "within", tk.take())


def h_unwind(node, tk) -> None:
    """`unwind to caller` or `unwind label %bb`; anything else after
    `unwind` is wrong input (sections 10.14 and 18.5), not <unparsed>."""
    if tk.peek() != "unwind":
        return
    tk.i += 1
    if tk.peek() == "to":
        tk.i += 1
        if tk.peek() != "caller":
            raise IRMLError("unwind to: expected 'caller' (section 10.14)")
        tk.i += 1
        etree.SubElement(etree.SubElement(node, "unwind"), "caller")
        return
    if tk.peek() != "label":
        raise IRMLError("unwind: expected 'to caller' or 'label %bb' "
                        "(section 10.14)")
    tk.i += 1
    el(node, "unwind", tk.take())


def h_catchswitch(node, tk, result, table):
    el(node, "output", result)
    h_within(node, tk)
    if tk.peek() == "[":
        tk.i += 1
        handlers = etree.SubElement(node, "handlers")
        while tk.peek() != "]":
            el(handlers, "handler", label_ref(tk))
            if not tk.accept(","):
                break
        tk.expect("]")
    h_unwind(node, tk)


def h_funclet_pad(node, tk, result, table):
    el(node, "output", result)
    h_within(node, tk)
    args = etree.SubElement(node, "args")
    if tk.peek() == "[":
        tk.i += 1
        close = tk.close_of(tk.i - 1)
        saved = tk.end
        tk.end = close
        while tk.i < close:
            typed_value(args, "arg", tk, table)
            if tk.i < close:
                tk.expect(",")
        tk.end = saved
        tk.i = close + 1


def h_catchret(node, tk, result, table):
    tk.expect("from")
    el(node, "from", tk.take())
    tk.expect("to")
    el(node, "dest", label_ref(tk))


def h_cleanupret(node, tk, result, table):
    tk.expect("from")
    el(node, "from", tk.take())
    h_unwind(node, tk)


HANDLERS = {
    "icmp": h_cmp, "fcmp": h_cmp, "ret": h_ret, "br": h_br,
    "alloca": h_alloca, "getelementptr": h_gep, "phi": h_phi,
    "select": h_select, "fneg": h_fneg, "unreachable": h_unreachable,
    "extractvalue": h_aggregate, "insertvalue": h_aggregate,
    "extractelement": h_aggregate, "insertelement": h_aggregate,
    "shufflevector": h_aggregate, "switch": h_switch, "landingpad": h_landingpad,
    "indirectbr": h_indirectbr, "va_arg": h_va_arg, "catchswitch": h_catchswitch,
    "catchpad": h_funclet_pad, "cleanuppad": h_funclet_pad, "catchret": h_catchret,
    "cleanupret": h_cleanupret, "resume": h_generic, "freeze": h_generic,
}
ATOMIC_HANDLERS = {"load": h_load_atomic, "store": h_store_atomic, "fence": h_fence,
                   "atomicrmw": h_atomicrmw, "cmpxchg": h_cmpxchg}


def emit_instruction(body_el, code: str, table, counter
                     ) -> "tuple[etree._Element, str | None, str]":
    """The instruction `code` as its element under `body_el` (chapter 10): the
    element, the result name (None for none) and the opcode."""
    tk = Toks(code)
    t = tk.t
    result = None
    if tk.n >= 3 and t[1] == "=" and (t[0][0] == "%" or is_digit(t[0])):
        result = t[0]
        tk.i = 2
    metadata, attrs = cut_tail(tk)
    flags = []
    while tk.i < tk.end and t[tk.i] in CALL_PREFIXES:
        flags.append(tk.take())
    opcode = tk.take() if tk.i < tk.end else ""      # "" -> <unknown>
    while tk.i < tk.end and t[tk.i] in INSTR_FLAGS:
        flags.append(tk.take())
    if attrs and opcode not in ATTRS_CARRIERS:
        # Only calls take attribute groups (section 9.3): `#N` written on another
        # instruction gets no element; the residual check reports it.
        tk.skipped = True
    atomic: list = []
    handler = HANDLERS.get(opcode)
    if opcode in ATOMIC_HANDLERS:
        handler = ATOMIC_HANDLERS[opcode]
    elif handler is None:
        if opcode in BINARY_OPS:
            handler = h_binary
        elif opcode in CAST_OPS:
            handler = h_cast
        elif opcode in ("call", "invoke", "callbr"):
            handler = None
        else:
            handler = h_generic          # an opcode without a grammar (10.15)
    if result is None:
        if opcode in VALUE_OPCODES:
            result = f"%{counter['next']}"
        elif opcode in ("call", "invoke", "callbr"):
            # void before the callee's name: no result
            k = tk.i
            while k < tk.end and t[k][0] not in "@%":
                k += 1
            if "void" not in t[tk.i:k]:
                result = f"%{counter['next']}"
    node = SubElement(body_el, opcode if handler is not h_generic or opcode in HANDLERS
                      else sanitize_tag(opcode or "unknown"))
    try:
        if not opcode:
            raise Fallback("no opcode")
        if handler is None:
            groups = h_call(node, tk, result, table, opcode)
            attrs = groups + attrs
        elif opcode in ATOMIC_HANDLERS:
            handler(node, tk, result, table, atomic)
        else:
            handler(node, tk, result, table)
        if tk.i != tk.end:
            # Tokens the handler did not read (`alloca i32 (i32)`): the
            # residual check reports them (section 18.3).
            tk.skipped = True
    except Fallback:
        # A form the grammar does not read (not one LLVM 18.1 prints: an
        # unknown type word, a missing operand): keep only the result; the
        # residual check then reports the rest as <unparsed> (chapter 18).
        for child in list(node):
            node.remove(child)
        if result:
            el(node, "output", result)
        SubElement(node, "metadata")
        report_unparsed(node, code, table)
        return node, result, opcode
    insert_at = 1 if len(node) and node[0].tag == "output" else 0
    for offset, flag_node in enumerate(build_flag_nodes(flags, opcode)):
        node.insert(insert_at + offset, flag_node)
    if atomic:
        # syncscope, then the ordering(s), then `, align N` (writeAtomic in
        # printInstruction): placed before a direct <align> child.
        items = []
        orders = []
        for kind, value in atomic:
            if kind != "syncscope":
                orders.append(etree.Element(sanitize_tag(value)))
        for kind, value in atomic:
            if kind == "syncscope":
                scope = etree.Element("syncscope")
                scope.text = value
                items.append(scope)
                break                  # one syncscope
        if opcode == "cmpxchg" and len(orders) == 2:
            for role, order in zip(("success", "failure"), orders):
                holder = etree.Element(role)
                holder.append(order)
                items.append(holder)
        else:
            items.extend(orders)
        align = node.find("align")
        for item in items:
            if align is not None:
                align.addprevious(item)
            else:
                node.append(item)
    if opcode in ATTRS_CARRIERS:
        emit_attrs(node, attrs)
    emit_metadata(node, metadata)
    if tk.skipped:
        report_unparsed(node, code, table)
    return node, result, opcode




def metadata_def(node: etree._Element, code: str, table) -> None:
    """`!N = [storage] value` on the tokens of the statement (section 14.2): the
    `storage` attribute and the value under <metadata_def> `node`, in the
    layout of emit_metadata_value.  The whole statement is read, so no
    residual check is needed.  Fallback (before any element is made) for a
    form this grammar does not read."""
    tk = Toks(code)
    t = tk.t
    if tk.n < 3 or t[1] != "=":
        raise Fallback("metadata def")
    i = 2
    storage = None
    if is_ident(t[2]):
        if tk.n > 3 and t[3].startswith("!"):
            storage = t[2]
            i = 3
        else:
            raise Fallback("metadata storage")
    value = code[tk.start_of(i):].strip(WS)
    tok = t[i]
    plan = None
    if value.startswith("!{") and value.endswith("}"):
        if tok != "!" or i + 1 >= tk.n or t[i + 1] != "{" or tk.close_of(i + 1) != tk.n - 1:
            raise Fallback("metadata tuple")
        entries = []
        tk.i = i + 2
        tk.end = tk.n - 1
        while tk.i < tk.end:
            j = tk.next_sep()
            if j > tk.i:
                entries.append(tk.text(tk.i, j))
            tk.i = j + 1
        plan = ("tuple", entries)
    elif tok.startswith("!") and i + 1 < tk.n and t[i + 1] == "(" \
            and is_ident(tok.removeprefix("!")):
        close = tk.close_of(i + 1)
        if close != tk.n - 1:
            raise Fallback("metadata node tail")
        fields = []
        tk.i = i + 2
        tk.end = close
        while tk.i < tk.end:
            a = tk.i
            j = tk.next_sep()
            if j > a:
                if j - a >= 2 and t[a + 1] == ":":
                    if not is_ident(t[a]):
                        raise Fallback("metadata key")
                    # (a one-token value is the token itself: most fields)
                    fields.append((t[a], t[a + 2] if j == a + 3 else tk.text(a + 2, j)))
                else:
                    depth = 0
                    for k in range(a, j):
                        x = t[k]
                        if x in OPEN:
                            depth += 1
                        elif x in CLOSE:
                            depth -= 1
                        elif x == ":" and depth == 0:
                            raise Fallback("metadata field")
                    fields.append((None, tk.text(a, j)))
            tk.i = j + 1
        plan = ("node", tok.removeprefix("!"), fields)
    elif tk.n == i + 1 and tok.startswith("!"):
        plan = ("value", value)
    else:
        raise Fallback("metadata value")
    # build
    if storage is not None:
        node.set("storage", storage)
    if plan[0] == "tuple":
        mdtuple = SubElement(node, "mdtuple")
        for entry in plan[1]:
            if entry[0] == "!" and entry[1:2] != "D" or entry == "null":
                # `!N`, `!"s"`, `null`: the text as written (the common
                # case of emit_mdtuple_elem, without its tests).
                SubElement(mdtuple, "elem").text = entry
            else:
                emit_mdtuple_elem(mdtuple, entry, table or TypeTable())
    elif plan[0] == "node":
        # The node name and the keys are identifiers (checked above), so
        # they are XML names as they are (no sanitize_tag).
        node_el = SubElement(node, plan[1])
        for key, val in plan[2]:
            field = SubElement(node_el, key if key else "value")
            if val:
                field.text = val
    else:
        el(node, "value", plan[1])




class FunctionBody:
    """The body of a `define` as its lines come, one `<block><label/><body>
    ...</body></block>` per block directly under `define_el`.

    `line(index, raw_line)` takes one logical line of the body (index: its
    number among the logical lines, `_LINES`, so that `<unparsed>` keeps
    the text as written, `written_slices`); `finish()` is called at the
    `}` and returns the comment-only lines left over after the last line
    (they belong to the closing `}`).  IR comments that the mapping does
    not otherwise capture become XML comments on the element of their line
    (for a comment-only line, of the next line).
    """
    __slots__ = ("define_el", "table", "body", "terminated", "uselistorder",
                 "counter", "pending_code", "pending_index", "pending_before",
                 "pending_comments", "pending_mid", "carry")

    def __init__(self, define_el: etree._Element, table: TypeTable):
        self.define_el = define_el
        self.table = table
        self.body = None
        self.terminated = False
        self.uselistorder = False
        # LLVM numbers unnamed values in order: unnamed arguments first,
        # then the entry block if it has no label, then unnamed instructions
        # and blocks.  A block that starts right after a terminator without
        # a label line takes the next number (implicit label, chapter 8).
        args_el = define_el.find("args")
        self.counter = counter = {"next": 0}
        # An unnamed argument gets its number as its name, as LLVM 18.1
        # prints it (`define void @f(ptr %0)`), so the XML is that of the
        # printed form.
        for a in (args_el if args_el is not None else []):
            if a.tag == "arg":
                v = a.find("value")
                if v is None:
                    el(a, "value", f"%{counter['next']}").set(IMPLIED_ATTR, "")
                    counter["next"] += 1
                else:
                    note = (v.text or "").strip(WS)
                    if note[:1] == "%" and is_digit(note[1:]):    # `%N`
                        counter["next"] = int(note[1:]) + 1
        self.pending_code: list[str] = []
        self.pending_index: list[int] = []     # the logical line of each
        self.pending_before: list[str] = []    # comment-only lines before it
        self.pending_comments: list[str] = []  # comments at the end of its lines
        self.pending_mid: list[str] = []       # comment-only lines inside it
        self.carry: list[str] = []             # comment-only lines not yet placed

    def note_number(self, name: str | None) -> None:
        if name is not None and is_digit(name[-1:]) and is_digit(name.removeprefix("%")):
            self.counter["next"] = int(name.removeprefix("%")) + 1

    def open_block(self, name: str | None) -> etree._Element:
        self.terminated = False
        self.note_number(name)
        block = etree.SubElement(self.define_el, "block")
        label = etree.SubElement(block, "label")
        if name:
            el(label, "name", name)
        self.body = etree.SubElement(block, "body")
        return block

    def flush(self) -> None:
        pending_code = self.pending_code
        code = (pending_code[0] if len(pending_code) == 1
                else " ".join(x for x in pending_code if x)).strip(WS)
        comments, before, mid = self.pending_comments, self.pending_before, self.pending_mid
        _CTX[:] = self.pending_index
        self.pending_code, self.pending_index = [], []
        self.pending_comments, self.pending_before, self.pending_mid = [], [], []
        if not code:
            return
        if self.uselistorder:
            # LLParser::parseFunctionBody (18.1.3) reads the blocks, then
            # only uselistorder directives up to `}` (section 18.5).
            raise IRMLError("expected uselistorder directive: " + code)
        if self.body is None:
            # An unlabeled entry block still takes a number.
            self.counter["next"] += 1
            self.open_block(None)
        elif self.terminated:
            # No label line after a terminator: the block's label is the
            # next number (LangRef: implicit numbered label).
            self.open_block(str(self.counter["next"]))
        if code[0] == "#" and debug_record_kind(code):
            node = emit_debug_record(self.body, code, self.table)
        else:
            node, result, opcode = emit_instruction(
                self.body, code, self.table, self.counter)
            self.note_number(result)
            if opcode in TERMINATOR_OPCODES:
                self.terminated = True
        if before or comments:
            place_comments(node, before, comments)
        if mid:
            lead_comments(node, mid)
        forget_lines(_CTX[-1] if _CTX else -1)

    def line(self, index: int, code: str, comment: str, has_comment: bool) -> None:
        """One logical line of the body: its code (stripped) and the
        comment after it (strip_comment), `has_comment` whether there is
        one (an empty comment, `;`, counts)."""
        if not code:
            # A comment is only a comment: an old-style `; <label>:N`
            # comment does not start a block (the block is found from the
            # terminator before it, with its implicit number).
            if has_comment:
                # A comment-only line: it goes with the next line.
                self.carry.append(comment)
            return

        trailing = [comment] if has_comment else []

        if code[0] == "u" and uselistorder_parts(code):
            # Printed after all blocks; never a continuation of an
            # instruction.  Collected in <uselistorders> under <define>.
            self.flush()
            self.uselistorder = True
            _CTX[:] = [index]
            holder = self.define_el.find("uselistorders")
            if holder is None:
                holder = etree.SubElement(self.define_el, "uselistorders")
            node = emit_uselistorder(holder, code, self.table)
            place_comments(node, self.carry, trailing)
            self.carry = []
            forget_lines(index)
            return

        label = code[:-1] if code[-1] == ":" and is_label_name(code[:-1]) else None
        if label is not None:
            self.flush()
            if self.uselistorder:
                raise IRMLError("expected uselistorder directive: " + code)
            if self.body is not None and not self.terminated:
                # LLParser::parseBasicBlock (18.1.3) reads instructions up
                # to a terminator; LangRef: every basic block ends with a
                # terminator instruction (section 18.5).
                raise IRMLError("expected instruction opcode (a block without "
                                "a terminator before label " + label + ")")
            block = self.open_block(label)
            # A comment on the label line (`; preds = ...` included) is kept
            # as a <comment> right after <label> (section 3.1).  The label line
            # maps to <label>; <body> comes from later lines.
            place_comments(block, self.carry, trailing, after=block[0])
            self.carry = []
            forget_lines(index)
            return

        pending_code = self.pending_code
        if pending_code:
            depth = sum(bracket_delta(x) for x in pending_code)
            if depth != 0 or not _starts_instruction(code):
                # A continuation line of the instruction being collected.
                pending_code.append(code)
                self.pending_index.append(index)
                # Comment-only lines in the middle of an instruction cannot
                # be placed before a line of their own, so they go before
                # the first child of the instruction's element.
                self.pending_mid.extend(self.carry)
                self.pending_comments.extend(trailing)
                self.carry = []
                return
            self.flush()
        self.pending_code.append(code)
        self.pending_index.append(index)
        self.pending_before, self.pending_comments = self.carry, trailing
        self.carry = []

    def finish(self) -> list[str]:
        self.flush()
        if self.body is None:
            # LLParser::parseFunctionBody (18.1.3): "function body requires
            # at least one basic block" (section 18.5).
            raise IRMLError("function body requires at least one basic block")
        if not self.terminated:
            raise IRMLError("expected instruction opcode (the last block has no "
                            "terminator)")
        return self.carry


def _starts_instruction(code: str) -> bool:
    """Whether a body line starts an instruction (else it continues the
    one before it)."""
    c0 = code[0]
    if c0 == "%" or is_digit(c0):
        # `%x = ...` / `N = ...` (the line is stripped)
        if code[1:2] == '"':
            j = name_end(code, 0)
            if j > 0 and code[_skip_ws(code, j):][:1] == "=":
                return True
        else:
            k = code.find("=")
            if k > 0:
                head = code[:k].rstrip(WS)
                if is_digit(head) if c0 != "%" else is_local_name(head):
                    return True
    elif c0 == "#":
        if debug_record_kind(code):
            # A debug record (#dbg_value(...) etc.) is its own entry, never
            # a continuation of the previous instruction.
            return True
    # The opcode may be followed directly by a comma, as in
    # `unreachable, !dbg !5` (a metadata attachment on an instruction
    # without operands).
    # The leading identifier, cut with str.lstrip.
    return code[:len(code) - len(code.lstrip(_IDENT_CHARS))] in KNOWN_OPCODES


def split_key_value(text: str) -> tuple[str | None, str]:
    """Split `key: value` at the first top-level colon."""
    if ":" not in text:
        return None, text.strip(WS)
    m = _mask_strings(text) if '"' in text else text
    for i in _top_level(m, ":"):
        return text[:i].strip(WS), text[i + 1:].strip(WS)
    return None, text.strip(WS)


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
    e = entry.strip(WS)
    if e.startswith("!DIExpression(") and e.endswith(")"):
        emit_metadata_value(node, e, table)
        return node
    if not e.startswith("!") and e != "null":
        etype, epos = read_type(e)
        if etype and e[epos:].strip(WS):
            describe_type(node, etype, table)
            emit_value(node, "value", etype, e[epos:].strip(WS), table)
            return node
    node.text = e
    return node


def emit_metadata_value(node: etree._Element, value: str,
                        table: "TypeTable | None" = None) -> "list[str] | None":
    """Describe the right-hand side of a `!N = ...` definition.

    * `!{ ... }`          -> `<mdtuple>` with one `<elem>` per element
                             (emit_mdtuple_elem)
    * `!7` / `!"text"`    -> `<value>` directly on the definition
    * `!DILocation(...)`  -> `<DILocation>` with `<key>value</key>` per named
                             field and `<value>` per positional one

    The return value lists what was written (element names and contents,
    as _emitted_pieces collects them), for the fast path of the residual
    check; None for `<mdtuple>`, whose elements are made by other functions.
    """
    value = value.strip(WS)

    if value.startswith("!{") and value.endswith("}"):
        mdtuple = etree.SubElement(node, "mdtuple")
        for entry in split_top_level(value.removeprefix("!{").removesuffix("}")):
            if entry:
                emit_mdtuple_elem(mdtuple, entry, table or TypeTable())
        return None

    node_name = ident_at(value, 1) if value[:1] == "!" else ""
    if node_name and value[_skip_ws(value, 1 + len(node_name)):][:1] == "(":
        start = value.index("(", 1)
        end = match_bracket(value, start)
        inner = value[start + 1:end - 1]
        tag = sanitize_tag(node_name)
        node_el = etree.SubElement(node, tag)
        pieces = [tag]
        for field in split_top_level(inner):
            if not field:
                continue
            key, val = split_key_value(field)
            child = el(node_el, key if key else "value", val)
            pieces.append(child.tag)
            if child.text:
                pieces.append(child.text.strip(WS))
        return pieces

    child = el(node, "value", value)
    return ["value", child.text.strip(WS)] if child.text else ["value"]


def emit_type_definition(root: etree._Element, name: str, definition: str,
                         table: TypeTable) -> None:
    """Emit `<ident_struct>` for a `%name = type ...` line.

    The definition is kept as written: single-field structs are *not* peeled
    here, because this is the one place that defines the type's shape.  Every
    field of the `{ ... }` becomes a child of `<members>`, described by the
    core-type rules of chapter 7.
    """
    body = definition.strip(WS)
    table.add(name, body)
    fields = None if body == "opaque" else struct_fields(body)
    if body != "opaque" and fields is None:
        # The official 18.1.3 printer only writes struct types as type
        # definitions, and the 18.1.3 LangRef describes `%name = type ...`
        # only for structs; anything else is outside this specification.
        raise IRMLError(
            f"named type {name.strip(WS)} is not a struct type: "
            f"{name.strip(WS)} = type {body}")

    packed = body.startswith("<{") and body.endswith("}>")
    node = etree.SubElement(root,
                            "ident_packed_struct" if packed else "ident_struct")
    el(node, "name", name.strip(WS))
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
    t = type_text.strip(WS)
    ret, pos = read_type(t)
    rest = t[pos:].strip(WS) if ret else ""
    if rest.startswith("(") and match_bracket(rest, 0) == len(rest):
        fn = etree.SubElement(parent, "function")
        describe_type(fn, ret, table)
        args = etree.SubElement(fn, "args")
        for param in split_top_level(rest.removeprefix("(").removesuffix(")")):
            param = param.strip(WS)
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


def inline_attr_tail(init: str) -> "tuple[str, int] | None":
    """A lower-case word at the end of `init` (after white space), with an
    optional `N` or `(...)` argument: (the word, the index where it
    starts), or None."""
    r = init
    if r.endswith(")"):
        o = r.rfind("(")
        if o < 0 or ")" in r[o + 1:-1]:
            return None
        r = r[:o].rstrip(WS)
    else:
        word = r[len(r.rstrip(_DIGITS)):]
        if word and is_ws(r[:-len(word)][-1:]):
            r = r[:-len(word)].rstrip(WS)
    word = r[len(r.rstrip(_LOWER_CHARS)):]
    start = len(r) - len(word)
    if not word or start == 0 or not is_ws(r[start - 1]):
        return None
    return word, start


def emit_global(parent: etree._Element, line: str,
                table: TypeTable) -> list[str]:
    implied: list[str] = []
    node = etree.SubElement(parent, "global")
    found = global_def(line)
    if found:
        name, rhs = found
    else:
        name, _, rhs = line.partition("=")
    el(node, "name", name.strip(WS))
    rhs = rhs.strip(WS)

    # Modifiers before the `global`/`constant` keyword, as (name, value):
    #   dso_local           -> ("dso_local", None)   -> <dso_local/>
    #   thread_local(initialexec)
    #                       -> ("thread_local", "initialexec")
    #   addrspace(1)        -> ("addrspace", "1")    -> <addrspace>1</addrspace>
    flags: list[tuple[str, str | None]] = []
    kind = "global"
    while True:
        rhs = rhs.strip(WS)
        word = keyword_at(rhs)
        if not word:
            break
        after = rhs[len(word):]
        if word in ("global", "constant", "alias", "ifunc"):
            kind = word
            rhs = after
            break
        if word == "addrspace" or word in LINKAGE_KEYWORDS:
            # `addrspace(1)`, `thread_local(initialexec)`; also written with
            # a space before `(`
            if after.lstrip(WS).startswith("(") and (
                    word == "addrspace" or word == "thread_local"):
                after = after.lstrip(WS)
                end = match_bracket(after, 0)
                flags.append((word, after[1:end - 1].strip(WS)))
                rhs = after[end:]
            else:
                flags.append((word, None))
                rhs = after
            continue
        if has_keyword(_mask_strings(after), ("global", "constant", "alias", "ifunc")):
            # An unknown word before the `global`/`constant` keyword
            # (`fastcc`): no element; the residual check reports it (chapter 18).
            rhs = after
            continue
        break
    rhs = rhs.strip(WS)
    el(node, "kind", kind)

    rhs, attr_groups = cut_attr_groups(rhs)
    rhs = rhs.strip(WS).removesuffix(",").strip(WS)
    # String attributes written directly on a global
    # (`@g = global i32 7 "k"="v"`) are taken off the end before the
    # initializer is read.  The 18.1 IR printer writes `#N` instead
    # (printGlobal), so they get no element and the residual check reports
    # them in <unparsed> (chapter 11).
    string_attrs: list[tuple[str, str | None]] = []
    while True:
        found = string_attr_tail(rhs)
        if not found or rhs[:found[2]].rstrip(WS).endswith(
                ("section", "partition", "code_model", "gc")):
            break
        string_attrs.insert(0, (found[0], found[1]))
        rhs = rhs[:found[2]].rstrip(WS).removesuffix(",").strip(WS)
        rhs, groups = cut_attr_groups(rhs)
        if groups:
            # `#N` written before the string attributes.
            attr_groups[:0] = groups
            rhs = rhs.rstrip(WS).removesuffix(",").strip(WS)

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
            target = parts[1].strip(WS)
            holder = etree.SubElement(
                node, "aliasee" if kind == "alias" else "resolver")
            ttype, tpos = read_type(target)
            if ttype and target[tpos:].strip(WS):
                describe_type(holder, ttype, table)
                emit_value(holder, "value", ttype, target[tpos:].strip(WS), table)
            else:
                emit_value(holder, "value", None, target, table)
        rest_parts = parts[2:]
    elif parts:
        type_, pos = read_type(parts[0])
        init = parts[0][pos:].strip(WS)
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
                found = inline_attr_tail(init)
                if not found or found[0] not in GLOBAL_INLINE_ATTR_WORDS:
                    break
                init = init[:found[1]].rstrip(WS)
        render_type(node, type_, table, initializer=init, implied=implied)
    # Items after the initializer, in the order 18.1 prints them:
    #   section, partition, code_model, sanitizer flags, comdat, align,
    #   metadata attachments (then `#N`, taken off above).
    metadata: list[tuple[str, str]] = []
    for extra in rest_parts:
        extra = extra.strip(WS)
        if not extra:
            continue
        if extra.startswith("align") and is_ws(extra[5:6]) and is_digit(extra[5:].strip(WS)):
            el(node, "align", extra[5:].strip(WS))
            continue
        keyword = next((k for k in ("section", "partition", "code_model")
                        if extra.startswith(k)), None)
        quoted = extra[len(keyword):].lstrip(WS) if keyword else ""
        if len(quoted) >= 2 and quoted[0] == '"' and quoted[-1] == '"':
            el(node, keyword, _unquote(quoted))
            continue
        if extra in GLOBAL_SANITIZER_KEYWORDS:
            el(node, extra)
            continue
        if extra.startswith("comdat"):
            inner = extra[6:].lstrip(WS)
            if not inner:
                el(node, "comdat", None)
                continue
            if inner[:1] == "(" and inner.endswith(")") and ")" not in inner[1:-1]:
                el(node, "comdat", inner[1:-1].strip(WS))
                continue
        if extra[:1] == "!":
            # `!name !N` or `!name !{...}` / `!name !DIExpression(...)`
            j = name_end(extra, 0)
            value = extra[j:].lstrip(WS) if j > 0 else ""
            if value[:1] == "!" and (whole_name(value, "!") or (
                    md_node_opens(value) and value[-1] in "})")):
                metadata.append((extra[:j], value))
                continue
        # Anything else is left out and reported by the residual check.
    for flag, value in flags:
        el(node, flag, value)
    emit_attrs(node, attr_groups)
    emit_metadata(node, metadata)
    return implied




# Valueless words of an attribute group that have an element (chapter 13):
# the function attributes, which are all that LLVM 18.1 prints in a group.
# A parameter attribute word written in a group (readnone, readonly,
# writeonly: an old spelling that the 18.1 parser upgrades to memory(...))
# is not printed by 18.1 and is reported as <unparsed> (18.6), like
# argmemonly.  The XML Schema lists the same words (gen_xsd.py).
GROUP_ATTR_KEYWORDS = FN_ATTR_KEYWORDS | {"allocsize", "allockind", "uwtable"}


def emit_attribute_group(node: etree._Element, body: str) -> None:
    """The attributes of `attributes #N = { ... }`, one element each, in the
    order written.

    Same rules as the function modifiers of 6.3:
      keyword            -> `<noinline/>`
      keyword(args)      -> `<uwtable>sync</uwtable>`
      keyword=value      -> `<alignstack>16</alignstack>` (18.1 prints
                            alignstack in a group this way)
    A string attribute:
      "key"="value"      -> `<string_attr><key>key</key><value>value</value>
                            </string_attr>`
      "key"              -> `<string_attr><key>key</key></string_attr>`
    Key and value are kept as written between their quotes.  Anything else
    is left out and reported by the residual check.
    """
    t = body.strip(WS)
    i = 0
    while i < len(t):
        i = _skip_ws(t, i)
        if i >= len(t):
            break
        if t[i] == '"':
            found = string_attr_at(t, i)
            if found:
                emit_string_attr(node, found[0], found[1])
                i = found[2]
                continue
        word = keyword_at(t, i)
        if word:
            j = i + len(word)
            k = _skip_ws(t, j)
            if t.startswith("(", k):
                # `memory(none)`, also written `memory ( none )`
                end = match_bracket(t, k)
                node.append(attr_element(word, t[k + 1:end - 1]))
                i = end
                continue
            if t[k:k + 1] == "=":
                # name=value, e.g. alignstack=16 as printed in a group
                v = _skip_ws(t, k + 1)
                end = v
                while end < len(t) and not is_ws(t[end]) and t[end] not in '"(){}':
                    end += 1
                if end > v:
                    el(node, word, t[v:end])
                    i = end
                    continue
            if word in GROUP_ATTR_KEYWORDS:
                el(node, word)
            # A word LLVM 18.1 does not print in an attribute group
            # (argmemonly or readnone, say, which its parser upgrades to
            # memory(...)) is left out and reported as <unparsed> (18.6).
            i = j
            continue
        i = _skip_token(t, i)


def module_asm_string(code: str) -> "str | None":
    """`module asm "..."` -> the string between the quotes, or None."""
    if not code.startswith("module") or not is_ws(code[6:7]):
        return None
    rest = code[6:].lstrip(WS)
    if not rest.startswith("asm"):
        return None
    quoted = rest[3:].lstrip(WS)
    if len(quoted) < 2 or quoted[0] != '"' or '"' not in quoted[1:]:
        return None
    end = quoted.index('"', 1)
    return quoted[1:end] if not quoted[end + 1:].strip(WS) else None


# The five selection kinds printed by Comdat::print in the 18.1.3 AsmWriter.
COMDAT_SELECTION_KINDS = ("any", "exactmatch", "largest", "nodeduplicate",
                          "samesize")


def comdat_def(code: str) -> "tuple[str, str] | None":
    """`$name = comdat <selection kind>` -> (`$name`, the kind), or None."""
    if code[:1] != "$":
        return None
    j = name_end(code, 0)
    if j < 0:
        return None
    rest = code[j:].lstrip(WS)
    if rest[:1] != "=":
        return None
    rest = rest[1:].lstrip(WS)
    if not rest.startswith("comdat") or not is_ws(rest[6:7]):
        return None
    kind = rest[6:].strip(WS)
    return (code[:j], kind) if kind in COMDAT_SELECTION_KINDS else None


def is_summary_entry(code: str) -> bool:
    """`^N = ...`: a module summary entry printed by printModuleSummaryIndex
    (18.1.3): ^N = module: (...) / gv: (...) / typeid: (...) /
    typeidCompatibleVTable: (...) / flags: N / blockcount: N."""
    number = word_at(code, 1, _DIGITS) if code[:1] == "^" else ""
    return bool(number) and code[_skip_ws(code, 1 + len(number)):][:1] == "="


def attributes_line(code: str) -> "tuple[str, str] | None":
    """`attributes #N = { ... }` -> (`#N`, the `...`), or None."""
    if not code.startswith("attributes"):
        return None
    rest = code[10:].lstrip(WS)
    digits = word_at(rest, 1, _DIGITS) if rest[:1] == "#" else ""
    if not digits:
        return None
    group = rest[:1 + len(digits)]
    rest = rest[len(group):].lstrip(WS)
    if rest[:1] != "=":
        return None
    body = rest[1:].lstrip(WS)
    if body[:1] != "{" or not body.rstrip(WS).endswith("}"):
        return None
    return group, body.rstrip(WS)[1:-1]


def type_def(code: str) -> "tuple[str, str] | None":
    """`%name = type ...` -> (`%name`, the `...`), or None.  The name may be
    quoted (`%"class.std::type_info"`), as LLLexer accepts and PrintLLVMName
    prints for names that need it; `type` is followed by white space or
    the `<` `{` `[` of the definition."""
    if code[:1] != "%":
        return None
    j = name_end(code, 0)
    if j < 0:
        return None
    rest = code[j:].lstrip(WS)
    if rest[:1] != "=":
        return None
    rest = rest[1:].lstrip(WS)
    if not rest.startswith("type") or not (is_ws(rest[4:5]) or rest[4:5] in "<{["
                                          and rest[4:5]):
        return None
    return code[:j], rest[4:].lstrip(WS)


# The characters XML 1.0 cannot hold (apart from tab, newline, return).
_XML_INVALID = {c: "\\%02X" % c for c in range(0x20) if c not in (0x09, 0x0A, 0x0D)}


def escape_xml_invalid(text: str) -> str:
    """Write characters that XML 1.0 cannot hold as LLVM's `\\XX` escape.

    LLVM 18.1 reads a raw control character inside a quoted name or string
    as itself, and its IR printer writes it as `\\XX`; the escaped form is
    therefore the same IR (section 18.6)."""
    if text.isprintable():       # (every line of nearly every .ll)
        return text
    return text.translate(_XML_INVALID)


def _scan(line: str, in_string: bool) -> tuple[str, str | None, bool]:
    """Split one physical line into (code, comment or None) and report whether
    it ends inside a string literal (a string may span lines)."""
    pos = 0
    while True:
        if in_string:
            q = line.find('"', pos)
            if q < 0:
                return line, None, True
            pos, in_string = q + 1, False
        i = line.find(";", pos)
        q = line.find('"', pos, i if i >= 0 else len(line))
        if q < 0:
            return (line, None, False) if i < 0 else (line[:i], line[i + 1:], False)
        pos, in_string = q + 1, True


def _escape_in_strings(line: str, in_str: bool = False) -> "tuple[str, bool]":
    """Inside string literals, write a control character (a tab, say) and
    a character outside ASCII as LLVM 18.1 prints them: `\\XX` for each
    byte (printEscapedString; `é` is `\\C3\\A9`).  `in_str` is whether
    the line begins inside a string that began on an earlier line; a `;`
    outside strings begins a comment, which is kept as it is.  Returns the
    line and whether it ends inside a string."""
    if '"' not in line and not in_str:
        return line, False
    if ";" not in line and line.isascii() and line.isprintable():
        # No control character (str.isprintable) and no character outside
        # ASCII, so nothing to rewrite; without a comment, every `"`
        # toggles the string state.
        return line, in_str ^ (line.count('"') % 2 == 1)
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
        elif in_str and ord(c) > 0x7F:
            out.append("".join("\\%02X" % b for b in c.encode("utf-8")))
        else:
            out.append(c)
    return "".join(out), in_str




def _bracket_depths(code: str) -> tuple[int, int, int, int]:
    """The depth (openings minus closings, outside strings) of each kind of
    bracket at the end of `code`, in the order `()`, `[]`, `{}`, `<>`.
    Counted with str.count on the code with its strings masked, so no
    character loop in Python; (0, 0, 0, 0) at once when `code` has no
    bracket."""
    if ("(" not in code and ")" not in code and "[" not in code and "]" not in code
            and "{" not in code and "}" not in code and "<" not in code and ">" not in code):
        return 0, 0, 0, 0
    if '"' in code:
        code = _mask_strings(code)
    return (code.count("(") - code.count(")"), code.count("[") - code.count("]"),
            code.count("{") - code.count("}"), code.count("<") - code.count(">"))


def _depth(code: str) -> int:
    """Openings minus closings of all four kinds of bracket, outside strings."""
    return sum(_bracket_depths(code))


def _brace_depth(code: str, pair: str = "{}") -> int:
    """Openings minus closings of one kind of bracket, outside strings."""
    if pair[0] not in code and pair[1] not in code:
        return 0
    if '"' in code:
        code = _mask_strings(code)
    return code.count(pair[0]) - code.count(pair[1])


def _top_level_has(code: str, ch: str) -> bool:
    """Whether the character `ch` occurs outside brackets and strings."""
    if ch not in code:
        return False
    m = _mask_strings(code) if '"' in code else code
    for _ in _top_level(m, ch):
        return True
    return False


# Where a top-level local assignment starts.  White space is optional on
# both sides of `=` and before the name (`%y = fadd ... %x%z=fsub ...`):
# LLLexer.cpp ends a name at the first character that is not a name
# character, and `%` begins a new token (section 18.6).
def assignment_at(code: str, p: int) -> bool:
    """A local assignment `%name =` (white space allowed before `=`)
    begins at code[p]."""
    if code[p:p + 1] != "%":
        return False
    j = name_end(code, p)
    return j > 0 and code[_skip_ws(code, j):][:1] == "="


def assignment_starts(code: str) -> list[int]:
    """The indices in `code` where a local assignment `%name =` begins."""
    out: list[int] = []
    p = code.find("%")
    while p >= 0:
        if assignment_at(code, p):
            out.append(p)
        p = code.find("%", p + 1)
    return out


def label_at_end(code: str) -> "tuple[str, int, str] | None":
    """`code label:` (a label after code, on one line, white space between):
    (the code, the index of the label, the label), or None."""
    r = code.rstrip(WS)
    if r[-1:] != ":":
        return None
    body = r[:-1]
    if body[-1:] == '"':
        q = body.rfind('"', 0, len(body) - 1)
        if q < 0:
            return None
        start = q
    else:
        start = len(body.rstrip(_NAME_CHARS))
        if start == len(body):
            return None
    if start == 0 or not is_ws(body[start - 1]):
        return None
    head = body[:start].rstrip(WS)
    return (head, start, body[start:]) if head else None


def label_at_start(code: str) -> "tuple[str, str, str] | None":
    """`label: code` (code after a label, on one line, white space
    between): (the indent, the label, the code), or None."""
    i = _skip_ws(code, 0)
    if code[i:i + 1] == '"':
        j = code.find('"', i + 1)
        if j < 0:
            return None
        j += 1
    else:
        j = i + len(word_at(code, i, _NAME_CHARS))
        if j == i:
            return None
    if code[j:j + 1] != ":" or not is_ws(code[j + 1:j + 2]):
        return None
    rest = code[j + 1:].lstrip(WS)
    return (code[:i], code[i:j], rest) if rest else None


def _split_assignments(code: str) -> list[str]:
    """Split `%a = ...   %b = ...` (two instructions on one line) at each
    top-level local assignment after the first, with or without white space
    around `=` (`%a=... %b=...`)."""
    if "=" not in code:
        return [code] if code.strip(WS) else []
    if code.count("=") == 1:
        # The only `=` is the line's own `%x =`: nothing to split.
        head = code[:code.index("=")].strip(WS)
        if (assignment_at(code, _skip_ws(code, 0)) if head[1:2] == '"'
                else is_local_name(head)):
            return [code]
    cuts = []
    for p in assignment_starts(code):
        if p > 0 and _depth(code[:p]) == 0 and not _in_string(code, p):
            cuts.append(p)
    parts, last = [], 0
    for c in cuts:
        parts.append(code[last:c].rstrip(WS))
        last = c
    parts.append(code[last:])
    return [p for p in parts if p.strip(WS)]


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
# Every ASCII character that is not part of a word (the characters of
# the lexer's word: letters, digits, `-` `_` `.` `$`), mapped to a space;
# `=` kept as a word of its own in _split_unassigned's first test.
_NONWORD_TO_SPACE = {c: " " for c in range(128)
                     if not (is_alnum(chr(c)) or chr(c) in "-_.$=")}
_WORD_BREAK_TO_SPACE = {c: " " for c in range(128)
                        if not (is_alnum(chr(c)) or chr(c) in "-_.$")}


def words_with_positions(m: str):
    """(index, word) for each word of `m` (a run of letters, digits, `-`
    `_` `.` `$`), in order."""
    if not m.isascii():
        m = "".join(c if c.isascii() or is_alnum(c) else " " for c in m)
    t = m.translate(_WORD_BREAK_TO_SPACE)
    pos = 0
    for w in ws_split(t):
        i = t.find(w, pos)
        pos = i + len(w)
        yield i, w


def opcode_words(m: str):
    """(start, opcode, end) for each opcode word of `m` that stands as a
    whole token (not right after a name prefix `% @ ! # ^ "`); `tail call`
    and the like count as one, starting at the prefix word."""
    words = list(words_with_positions(m))
    for k, (i, w) in enumerate(words):
        if i and m[i - 1] in '%@!#^"':
            continue
        if w in CALL_PREFIXES:
            if k + 1 < len(words) and words[k + 1][1] == "call" \
                    and not m[i + len(w):words[k + 1][0]].strip(WS):
                yield i, "call", words[k + 1][0] + 4
        elif w in KNOWN_OPCODES:
            yield i, w, i + len(w)


def constexpr_paren_follows(m: str, k: int) -> bool:
    """After an opcode at m[:k]: lower-case words (each after white space)
    and then `(`, as a constant expression is written."""
    while True:
        j = _skip_ws(m, k)
        w = word_at(m, j, _LOWER_CHARS) if j > k else ""
        if not w:
            break
        k = j + len(w)
    return m[_skip_ws(m, k):][:1] == "("


def _split_unassigned(code: str) -> list[str]:
    """Split a line holding a second instruction that has no `%x =`
    (`store i32 %v, ptr %p, align 4 ret void`) before that instruction's
    opcode (section 18.6).  An opcode word is taken as a new instruction only at
    the top level, outside strings, after something other than `atomicrmw`
    (whose operation names are opcode words too) or a call prefix, and,
    for an opcode that also begins a constant expression, when no `(`
    follows its keywords."""
    # Nearly every line holds one instruction: it is left alone when no
    # opcode word could start a second one, judged on the words of the line
    # (cut, in C, at every character that cannot be in a word; `=` kept as
    # a word of its own): an opcode word after the first word, not right
    # after `=` or a prefix word.  A name holding an opcode word (`%add`)
    # only sends the line to the full check below.
    if code.isascii():
        words = ws_split(code.replace("=", " = ").translate(_NONWORD_TO_SPACE))
        # The line's own opcode: the first word, or the word after `%x =`,
        # and the call prefixes before `call`.
        j = 0 if words and words[0] in KNOWN_OPCODES else (
            2 if len(words) > 2 and words[1] == "=" and words[2] in KNOWN_OPCODES else -1)
        if j >= 0:
            while words[j] in CALL_PREFIXES and j + 1 < len(words) \
                    and words[j + 1] in KNOWN_OPCODES:
                j += 1
            if KNOWN_OPCODES.isdisjoint(words[j + 1:]):
                return [code]
    masked = _mask_strings(code)
    cuts = []
    for start, word, end in opcode_words(masked):
        if not masked[:start].strip(WS):
            continue
        before = masked[:start].rstrip(WS)
        # The word before it, also when glued to `=` (`%x=tail call`).
        prev = before[len(before.rstrip(_IDENT_CHARS)):].lstrip(_DIGITS)
        if before.endswith("=") or prev in (
                "atomicrmw", "volatile", "tail", "musttail", "notail"):
            continue
        if _depth(masked[:start]) != 0:
            continue
        if word in CONSTEXPR_OPCODES and constexpr_paren_follows(masked, end):
            continue
        cuts.append(start)
    if not cuts:
        return [code]
    indent = code[:len(code) - len(code.lstrip(WS))]
    parts, last = [], 0
    for c in cuts:
        parts.append(code[last:c].rstrip(WS))
        last = c
    parts.append(code[last:])
    return [parts[0]] + [indent + p for p in parts[1:] if p.strip(WS)]


def definition_starts(m: str, prefix: str, quoted: bool, value: bool) -> list[tuple[int, int]]:
    """Where a definition `<prefix>name =` begins after other text on the
    line: (the index where the white space before it starts, the index of
    the name) for each; a name at the start of the line is not one.
    `quoted`: the name may be `"..."`; `value`: something must follow the
    `=` on the line."""
    out: list[tuple[int, int]] = []
    p = m.find(prefix)
    while p >= 0:
        if quoted or m[p + 1:p + 2] != '"':
            j = name_end(m, p)
            k = _skip_ws(m, j) if j > 0 else -1
            if k > 0 and m[k:k + 1] == "=" and (not value or _skip_ws(m, k + 1) < len(m)):
                start = len(m[:p].rstrip(WS))
                if start > 0:
                    out.append((start, p))
        p = m.find(prefix, p + 1)
    return out


def _split_global_defs(code: str) -> list[str]:
    """Split a module-level line at each top-level `@name =` after the first,
    with or without white space around `=` (`... align 1@"b" = internal
    global ptr @a`, `... align 1@b=internal global ptr @a`)."""
    if code.count("=") < 2:
        return [code]        # a second `@name =` needs a second `=`
    masked = _mask_strings(code)
    cuts = [(a, b) for a, b in definition_starts(masked, "@", True, False)
            if masked[:a].strip(WS) and _depth(masked[:b]) == 0]
    if not cuts:
        return [code]
    parts, last = [], 0
    for a, b in cuts:
        parts.append(code[last:a].rstrip(WS))
        last = b
    parts.append(code[last:])
    return [x for x in parts if x.strip(WS)]


def _split_metadata_defs(code: str) -> list[str]:
    """Split a module-level line at each top-level `!name =` after the first
    (several metadata definitions written on one line)."""
    if code.lstrip(WS).startswith("@"):
        return _split_global_defs(code)
    if not code.lstrip(WS).startswith("!") or code.count("=") < 2:
        return [code]        # a second `!name =` needs a second `=`
    cuts = []
    for a, b in definition_starts(code, "!", False, True):
        if _depth(code[:b]) == 0 and not _in_string(code, b) and code[:a].strip(WS):
            cuts.append((a, b))
    if not cuts:
        return [code]
    parts, last = [], 0
    for a, b in cuts:
        parts.append(code[last:a].rstrip(WS))
        last = b
    parts.append(code[last:])
    return [x for x in parts if x.strip(WS)]


def _in_string(code: str, pos: int) -> bool:
    """Whether position `pos` of `code` is inside a string literal."""
    i = code.find('"')
    while 0 <= i < pos:
        j = skip_string(code, i)
        if j > pos:
            return True
        i = code.find('"', j)
    return False


def _body_brace(code: str) -> int | None:
    """Index of the `{` that opens a function body in a `define` statement:
    the last `{` at bracket depth 0 after `@name(...)`, or None."""
    p = code.find("@")
    while p >= 0 and name_end(code, p) < 0:
        p = code.find("@", p + 1)
    if p < 0:
        return None
    j = code.find("(", name_end(code, p))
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
    m = _mask_strings(text) if '"' in text else text
    depth = pos = 0
    while True:
        j = m.find("}", pos)
        if j < 0:
            return None
        depth += _depth_change(m, pos, j)
        if depth == 0:
            return j
        depth -= 1               # this `}` closes a nested bracket
        pos = j + 1


def _split_body_text(text: str) -> list[str]:
    """Cut code of a function body written on one line into statements:
    labels (`entry:`) and instructions (`%x = ...`)."""
    out: list[str] = []
    for piece in _split_assignments(text.strip(WS)):
        rest = piece.strip(WS)
        while rest:
            found = label_at_start(rest)
            if found and not rest.startswith(("%", "@", "!", "#")):
                out.append(found[1] + ":")
                rest = found[2].strip(WS)
                continue
            r = rest.rstrip(WS)
            if r[-1:] == ":" and is_label_name(r[:-1]):
                out.append(rest)
                break
            found = label_at_end(rest)
            if found and _depth(found[0]) == 0:
                out.append("  " + found[0])
                out.append(found[2] + ":")
                break
            out.append("  " + rest)
            break
    # A second instruction without `%x =` (`call void @f() ret void`).
    return [x for line in out for x in (
        [line] if line.endswith(":") else _split_unassigned(line))]


_PRINTED_NAME_BYTES = frozenset(b"-abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._")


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
    letters, digits, `-`, `.` and `_`; otherwise quoted, with `\` written
    as `\\`, and `"` and every byte that is not printable written as `\XX`
    (printEscapedString)."""
    if name and not is_digit(name[:1]) and _PRINTED_NAME_BYTES.issuperset(name):
        return prefix + name.decode("ascii")
    body = "".join(
        "\\\\" if c == 0x5C else
        chr(c) if 0x20 <= c < 0x7F and c != 0x22 else "\\%02X" % c
        for c in name)
    return f'{prefix}"{body}"'


# Tokens the IR printer separates with a space but the lexer reads apart
# without one (section 18.6): `<16x i16>` (a number ends at the first non-digit,
# LexDigitOrNegative) and `i16-1` (an integer type ends at the first
# non-digit, LexIdentifier) and `nsz<4 x double>` (a keyword ends at the
# first character that is not alphanumeric or `_`, LexIdentifier); `< { i32
# } >` is `<{ i32 }>` (the `<` `{` and `}` `>` of a packed struct are
# separate tokens, LLLexer); a keyword glued to a following string
# (`asm"nop"`, `section"x"`; `c"..."` is one token, a string constant, and
# is not split); and a keyword whose argument list the IR printer writes
# right after it (`syncscope("x")`, `addrspace(1)`, `memory(none)`,
# `!DIExpression()`), written with a space before `(` (the lexer reads `(`
# as a separate token either way).  Words the printer writes with a space
# before `(` (function types `void (i32)`, constant expressions
# `bitcast (...)`) are not in _GLUED_PAREN_WORDS.
_GLUED_PAREN_WORDS = frozenset(
    {"syncscope", "addrspace", "blockaddress", "comdat", "target",
     "alignstack", "uwtable", "dereferenceable", "dereferenceable_or_null"}
    | STRUCTURED_ATTRS)


def _free_before(m: str, i: int) -> bool:
    """m[i] does not continue a word: the character before it is not a
    name character nor a name prefix (`% @ ! # ^ "`)."""
    c = m[i - 1] if i else ""
    return not (is_alnum(c) or c in '-_.$%@!#^"' and c)


def _ident_before(m: str, k: int) -> int:
    """The start of the run of identifier characters (`[A-Za-z0-9_]`)
    that ends at m[k] (k itself when there is none)."""
    j = k
    while j and m[j - 1] in _IDENT_CHARS:
        j -= 1
    return j


def _digits_before(m: str, k: int) -> int:
    """The start of the run of digits that ends at m[k]."""
    j = k
    while j and is_digit(m[j - 1]):
        j -= 1
    return j


def _name_run_end(m: str, k: int) -> int:
    """The end of the run of name characters (alphanumeric, `-` `_` `.`
    `$`) at m[k]."""
    n = len(m)
    while k < n and (is_alnum(m[k]) or m[k] in "-_.$"):
        k += 1
    return k


def _glued_int_at(m: str, i: int) -> bool:
    """m[i] is the `-` of `iN-D` (an integer type glued to a negative
    number): `i` + digits before it, not continuing a word, a digit
    after it, and the name run after the `-` not followed by `:` (that
    would be a label `i8-1:`)."""
    if not is_digit(m[i + 1:i + 2]):
        return False
    j = _digits_before(m, i)
    if j == i or j < 1 or m[j - 1] != "i" or not _free_before(m, j - 1):
        return False
    return m[_name_run_end(m, i + 1):][:1] != ":"


def _glued_int(line: str) -> bool:
    """Does `line` have an integer type glued to a negative number
    (_glued_int_at)?"""
    i = line.find("-")
    while i >= 0:
        if _glued_int_at(line, i):
            return True
        i = line.find("-", i + 1)
    return False


def _spacing_edits(m: str) -> "list[tuple[int, str, int]]":
    """The edits that give the masked code `m` the IR printer's spacing
    (the comment above): (position, text to insert, number of characters
    to delete), unsorted."""
    edits: list[tuple[int, str, int]] = []
    # `16x ` -> `16 x`: digits glued to `x` before white space.
    i = m.find("x")
    while i >= 0:
        if is_ws(m[i + 1:i + 2]):
            j = _digits_before(m, i)
            if j < i and _free_before(m, j):
                edits.append((i, " ", 0))
        i = m.find("x", i + 1)
    # `i16-1` -> `i16 -1`.
    i = m.find("-")
    while i >= 0:
        if _glued_int_at(m, i):
            edits.append((i, " ", 0))
        i = m.find("-", i + 1)
    # `nsz<4 x double>` -> `nsz <4 x double>`: an identifier glued to
    # `<` `[` `{` `%` `@` `!`; and `asm"nop"` -> `asm "nop"`: an identifier
    # other than `c` glued to a string.
    for ch in '<[{%@!"':
        i = m.find(ch)
        while i >= 0:
            j = _ident_before(m, i)
            if j < i and not is_digit(m[j]) and _free_before(m, j) \
                    and not (ch == '"' and m[j:i] == "c"):
                edits.append((i, " ", 0))
            i = m.find(ch, i + 1)
    # `addrspace (1)` -> `addrspace(1)`, `!DIExpression ()` ->
    # `!DIExpression()`: the white space between the word and `(`.
    i = m.find("(")
    while i >= 0:
        k = i
        while k and is_ws(m[k - 1]):
            k -= 1
        j = _ident_before(m, k)
        if k < i and j < k and (
                (m[j:k] in _GLUED_PAREN_WORDS and _free_before(m, j))
                or (m[j].isupper() and "_" not in m[j:k] and m[j - 1:j] == "!"
                    and (j < 2 or not (is_alnum(m[j - 2])
                                       or m[j - 2] in "-_.$")))):
            edits.append((k, "", i - k))
        i = m.find("(", i + 1)
    # `< {` -> `<{` and `} >` -> `}>`: the white space of a packed struct's
    # brackets.
    for a, b in (("<", "{"), ("}", ">")):
        i = m.find(a)
        while i >= 0:
            k = _skip_ws(m, i + 1)
            if k > i + 1 and m[k:k + 1] == b:
                edits.append((i + 1, "", k - i - 1))
            i = m.find(a, i + 1)
    return edits


# Where one of the six patterns below could match at all: a digit before
# `x` or `-`, a name character before `<` `[` `{` `%` `@` `!` `"`, white
# space between `<` and `{` or `}` and `>`, or between a name character and
# `(`.  Checked on the raw line first (a superset of the masked code, since
# the quotes of a string stay in the masked text), so that the lines of the
# IR printer's form, which are nearly all, skip the six searches.
def _glued_quote(line: str) -> bool:
    """Is some opening quote in `line` glued to a name character before
    it (`asm"nop"`, `section".x"`, `c"..."`)?  Only for a line without a
    comment: the quotes are then paired from the left."""
    i = line.find('"')
    opening = True
    while i >= 0:
        if opening and i and (is_alnum(line[i - 1]) or line[i - 1] == "_"):
            return True
        opening = not opening
        i = line.find('"', i + 1)
    return False


def _may_need_spacing(line: str) -> bool:
    """Can `line` need one of the spacing edits (_spacing_edits)?  Each
    needs a character pair that `in` finds much faster than the walk over
    the line: ` (`, `x `, `< ` or `} `, `-`, a glued opening quote, a name
    character before `<` `[` `{` `%` `@` `!`.  A line with a tab or a
    non-ASCII character is not judged here."""
    if not line.isascii() or "\t" in line:
        return True
    if ";" in line:
        line = strip_comment(line)[0]     # (the edits see the code only)
    if " (" in line or "< " in line or "} " in line:
        return True
    if "x " in line and _digit_before(line, "x "):
        return True
    if "-" in line and _glued_int(line):
        return True
    if '"' in line and _glued_quote(line):
        return True
    # A name character right before `<` `[` `{` `%` `@` `!`.
    for ch in "<[{%@!":
        i = line.find(ch)
        while i >= 0:
            c = line[i - 1] if i else " "
            if is_alnum(c) or c == "_":
                return True
            i = line.find(ch, i + 1)
    return False


def _digit_before(line: str, sub: str) -> bool:
    """Is some occurrence of `sub` in `line` right after a digit?"""
    i = line.find(sub)
    while i >= 0:
        if i and is_digit(line[i - 1]):
            return True
        i = line.find(sub, i + 1)
    return False


def normalize_spacing(line: str) -> str:
    if not _may_need_spacing(line):
        return line
    code, _ = strip_comment(line)
    edits = _spacing_edits(_mask_strings(code))
    if not edits:
        return line
    new = code
    for pos, ins, drop in sorted(edits, reverse=True):
        new = new[:pos] + ins + new[pos + drop:]
    return new + line.removeprefix(code)


def _spacing_segments(line: str) -> "list[tuple[str, int, int]] | None":
    """normalize_spacing(line) as segments (text, start, end): each piece
    of the result with the slice of `line` it stands for.  None when the
    edits overlap (then no map is kept; `written_slices`)."""
    code, _ = strip_comment(line)
    edits = _spacing_edits(_mask_strings(code))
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
    the lines yielded by `statements`), for `written_slices`."""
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
    (18.6): `%"foo"` becomes `%foo`, `%a$b` becomes `%"a$b"`.  Strings that
    are not names (`c"..."`, `!"..."`, attribute strings) are left alone.

    Returns the result as segments (text, start, end) of `line`
    (`_segment_maps`), or None when the code of the line has no `"` and no
    `$` (then nothing can need rewriting)."""
    # Only a quoted name (`%"` `@"` `$"`), a name with `$`, or a quoted label
    # at the start of the line can need rewriting; `c"..."` and `!"..."`
    # strings are not names.  (Judged on the whole line, comment included,
    # before the comment is cut off: a line without these has no such
    # code either.)
    if not ("$" in line or '%"' in line or '@"' in line
            or line.lstrip(WS)[:1] == '"'):
        return None
    code, comment = strip_comment(line)
    out: list[tuple[str, int, int]] = []
    i, n = 0, len(code)
    label_pos = len(code) - len(code.lstrip(WS))
    label = word_at(code, label_pos, _NAME_CHARS)
    after = code[label_pos + len(label):label_pos + len(label) + 2]
    if label and "$" in label and after[:1] == ":" and (is_ws(after[1:2]) or not after[1:2]):
        # A label with `$`, written without quotes (`$N:`).
        out.append((code[:label_pos], 0, label_pos))
        out.append((printed_name("", label.encode()), label_pos, label_pos + len(label)))
        i = label_pos + len(label)
    while i < n:
        c = code[i]
        if c == '"':
            j = skip_string(code, i)
            prev = code[i - 1] if i else ""
            is_name = prev != "" and prev in "%@$" and (
                i < 2 or not (is_alnum(code[i - 2]) or code[i - 2] in "_.-"))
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
        if c in "%@$" and (i == 0 or not (is_alnum(code[i - 1])
                                          or code[i - 1] in "_.-$")):
            bare = word_at(code, i + 1, _NAME_CHARS)
            if "$" in bare and not is_digit(bare[:1]):
                out.append((printed_name(c, bare.encode()), i, i + 1 + len(bare)))
                i += 1 + len(bare)
                continue
        out.append((c, i, i + 1))
        i += 1
    out.append((line.removeprefix(code), len(code), len(line)))
    return out


# A keyword as a whole token: the lexer ends a keyword at a character that
# cannot be in it (LexIdentifier), so it may be written next to `=`, `,`,
# `(`, `[`, ... without a space (`@g=global i32 0`), but not inside a name
# (`@global`, `%x.global`) or another word.
def _whole_keyword(m: str, i: int, n: int) -> bool:
    """m[i:i+n] is a keyword standing on its own: not preceded by a name
    character or a name prefix (`% @ ! # ^ "`), not followed by a name
    character (the lexer would read a longer word otherwise)."""
    before = m[i - 1] if i else ""
    after = m[i + n:i + n + 1]
    return not (is_alnum(before) or before in '-_.$%@!#^"' and before) and \
        not (is_alnum(after) or after in "-_.$" and after)


def find_keyword(m: str, words, start: int = 0, end: int | None = None) -> int:
    """The index of the first of `words` in m[start:end] that stands on its
    own (_whole_keyword), or -1."""
    found = -1
    for w in words:
        i = m.find(w, start, end)
        while i >= 0 and not _whole_keyword(m, i, len(w)):
            i = m.find(w, i + 1, end)
        if i >= 0 and (found < 0 or i < found):
            found = i
    return found


def has_keyword(m: str, words) -> bool:
    return find_keyword(m, words) >= 0


def ends_with_keyword(m: str, words) -> bool:
    """m ends with one of `words` standing on its own."""
    return any(m.endswith(w) and _whole_keyword(m, len(m) - len(w), len(w))
               for w in words)


# The characters of a module-level name after its prefix: a metadata name
# may hold `\` escapes (LLLexer.cpp LexExclaim).
_TOP_NAME_CHARS = _NAME_CHARS + "\\"


def top_level_name_only(a: str) -> bool:
    """`a` (stripped) is only a `@` `%` `$` `!` `^` name, quoted or not."""
    return a[:1] in "%@$!^" and name_end(a, 0, _TOP_NAME_CHARS) == len(a)


# The keywords that begin a module-level statement (LLParser.cpp 18.1.3:
# parseTopLevelEntities, parseTargetDefinitions).
STATEMENT_KEYWORDS = frozenset({"declare", "define", "module", "attributes",
                                "uselistorder_bb", "uselistorder", "target",
                                "source_filename"})


def statement_starts(line: str) -> bool:
    """`line` starts a module-level statement: one of STATEMENT_KEYWORDS as
    a whole word, or a `%` `@` `$` `!` `^` name followed by `=`."""
    s = line.lstrip(WS)
    if s[:1] in "%@$!^":
        j = name_end(s, 0, _TOP_NAME_CHARS)
        return j > 0 and s[_skip_ws(s, j):][:1] == "="
    w = word_at(s, 0, _NAME_CHARS)
    return w in STATEMENT_KEYWORDS and not is_alnum(s[len(w):len(w) + 1])


# Keywords whose value may be on the next line (`section` / `"x"`).
_VALUE_KEYWORDS = ("section", "partition", "code_model", "gc", "align",
                   "prefix", "prologue", "personality")
_GLOBAL_KINDS = ("global", "constant", "alias", "ifunc")
_GLOBAL_OR_CONSTANT = ("global", "constant")
_EXTERNAL_LINKAGES = ("external", "extern_weak")


def switch_starts(acc: str) -> bool:
    """`acc` is a switch statement: `switch` as a whole word, after an
    optional `%name =`."""
    s = acc.lstrip(WS)
    if s[:1] == "%":
        j = name_end(s, 0)
        if j < 0:
            return False
        k = _skip_ws(s, j)
        if s[k:k + 1] != "=":
            return False
        s = s[k + 1:].lstrip(WS)
    return s.startswith("switch") and not (is_alnum(s[6:7]) or s[6:7] == "_")


def _global_needs_more(a: str) -> bool:
    """Whether `a` is a global variable definition that has its `global` or
    `constant` keyword but stops before its initializer: after the keyword
    there is no type yet, or only a type and the linkage is not `external`
    or `extern_weak`.  LLParser::parseGlobal (18.1.3) reads an initializer
    unless the linkage is one of those two (isValidDeclarationLinkage)."""
    if global_def(a) is None:
        return False
    masked = _mask_strings(a)
    i = find_keyword(masked, _GLOBAL_OR_CONSTANT)
    if i < 0:
        return False
    rest = a[i + (6 if masked.startswith("global", i) else 8):]
    if not rest.strip(WS):
        # The type is always required.
        return True
    if find_keyword(masked, _EXTERNAL_LINKAGES, 0, i) >= 0:
        return False
    try:
        _, pos = read_type(rest)
    except Exception:
        return False
    return not rest[pos:].strip(WS)


def statements(lines):
    """Read the physical lines of a .ll (an iterable of lines, usually the
    open file) and yield one (index, line, written) per statement, in
    order, as the lines are read; `index` counts the yielded lines,
    `written` is the physical line as written when the statement is one
    unchanged physical line, else None.

    LLVM 18.1 reads a newline as white space, so a statement may span lines
    and a line may hold several statements; its IR printer writes one
    statement per line (switch, landingpad and the `to ... unwind`
    continuation of invoke and callbr aside).  Lines the printer could
    have written are yielded unchanged.  Otherwise (section 18.6):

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

    Only the lines of the statement being cut and the one or two after it
    (looked at by `continues`) are held: `phys` and `scans` are a buffer of
    the physical lines read but not yet used, each cut once at its comment
    (as a line that does not begin inside a string).
    """
    it = iter(lines)
    phys: list[str] = []
    scans: list[tuple] = []
    state = [False, False]        # [end of input reached, inside a string]

    def fill(k: int) -> bool:
        """Read until the buffer holds line `k`; False at the end of input."""
        while len(phys) <= k:
            if state[0]:
                return False
            try:
                raw = next(it)
            except StopIteration:
                state[0] = True
                return False
            # Only `\n` ends a line for the LLVM lexer (a `\r` before it is
            # white space; U+0085, U+2028, ... may occur raw inside a string
            # literal, and the file is opened so that only `\n` cuts).
            y = raw.removesuffix("\n")
            if not y.isprintable():
                y = escape_xml_invalid(y)
            if '"' in y or state[1]:
                y, state[1] = _escape_in_strings(y, state[1])
            phys.append(y)
            # (_scan, inline for the usual line without `;` or `"`)
            scans.append((y, None, False) if ";" not in y and '"' not in y
                         else _scan(y, False))
        return True

    def continues(acc: str, in_str: bool, in_body: bool, i: int) -> bool:
        """Whether the statement `acc` (the lines so far) goes on in line
        `i` of the buffer."""
        if in_str:
            return True
        if in_body:
            # An instruction whose brackets are still open (a constant
            # spanning lines, or a switch table): a line `}` inside it
            # must not be taken for the end of the function.
            # Also an instruction whose line ends with `,` or whose next
            # line starts with `(` or `,` (an operand continues).
            # (The depths are counted only when the line has an
            # opening bracket of these kinds at all.)
            if "(" in acc or "{" in acc or "[" in acc:
                if '"' in acc:
                    paren, square, brace, _angle = _bracket_depths(acc)
                else:
                    # (no string: the counts are the depths)
                    paren = acc.count("(") - acc.count(")")
                    brace = acc.count("{") - acc.count("}")
                    square = acc.count("[") - acc.count("]")
                if brace > 0 or paren > 0:
                    return True
                # An operand bundle list `[` left open (a switch table
                # is joined later, keeping its comments in place).
                if square > 0 and not switch_starts(acc):
                    return True
            if acc.rstrip(WS).endswith(","):
                return True
            if len(phys) > i or fill(i):
                return scans[i][0].lstrip(WS).startswith(("(", ","))
            return False
        a = acc.strip(WS)
        if a.startswith("define"):
            # The header runs up to the `{` that opens the body.
            return _body_brace(a) is None
        if _depth(a) > 0:
            return True
        if a.endswith((",", "=")):
            return True
        # A keyword whose value is on the next line (`section` /
        # `"llvm.metadata"`), or a global whose `global`/`constant`
        # keyword is on the next line.  (Each test is made only when
        # the line can satisfy it: a keyword at the end needs the line
        # to end with a letter, a global needs `@` first.)
        if is_alpha(a[-1]) and ends_with_keyword(_mask_strings(a), _VALUE_KEYWORDS):
            return True
        if a[0] == "@" and global_def(a) and not has_keyword(
                _mask_strings(a), _GLOBAL_KINDS):
            return True
        if a[0] == "d" and a.startswith("declare") and not _top_level_has(a, "@"):
            return True
        if len(phys) > i or fill(i):
            # No module-level statement starts with these: the next line
            # continues this one (`@g = global [4 x i8]` / `[i8 1, ...]`).
            nxt = scans[i][0]
            if nxt.lstrip(WS).startswith((",", "[", "(", "<", "{")):
                return True
            # Function attributes on the next line (`declare void @f()`
            # / `    memory(read)`): no module-level statement starts with
            # an attribute word or `#N`.
            s = nxt.lstrip(WS)
            c = s[:1]
            if c == "#":
                if is_digit(s[1:2]):
                    return True
            elif is_alpha(c) or c == "_":
                w = ident_at(s)
                if w in FN_ATTR_KEYWORDS or w in LEGACY_FN_ATTRS:
                    return True
        # A global whose initializer (or type) is on the next line
        # (`@g = global i32` / `0, align 4`), unless the next line starts
        # a statement of its own (then the global is left as it is,
        # without an initializer, which irml_parse_module reports as
        # wrong IR, chapter 11; `@v = dllimport global i32` / `define ...`).
        if a[0] == "@" and _global_needs_more(a):
            # The next line with code, past comment-only lines.
            j = i
            while (len(phys) > j or fill(j)) and not scans[j][0].strip(WS):
                j += 1
            if (len(phys) > j or fill(j)) and not statement_starts(scans[j][0]):
                return True
        # A name alone (`@q` / `= global i32 3`): no statement is a name
        # without what follows it.
        if a[0] in "%@$!^" and (a[1:2] == '"' or (" " not in a and "\t" not in a)) \
                and top_level_name_only(a):
            return True
        return False

    _WRITTEN.clear()
    _NORMALIZED_COUNT[0] = 0
    out = 0                       # the index of the next statement yielded
    in_body = False
    i = 0
    while phys or fill(0):
        line = phys[0]
        code, comment, in_str = scans[0]
        i = 1
        if not code.strip(WS):
            yield out, normalize_line(line), line
            out += 1
            del phys[:i], scans[:i]
            i = 0
            continue
        parts = [code]
        comments: list[str] = [comment] if comment is not None else []
        joined = False

        while (len(phys) > i or fill(i)) and \
                continues(code if not joined else "".join(parts), in_str, in_body, i):
            nxt = phys[i]
            i += 1
            if in_str:
                c2, cm2, in_str = _scan(nxt, True)
                # The line break inside the string is the byte 0x0A, which
                # LLVM 18.1 prints as \0A.
                parts.append("\\0A" + c2)
            else:
                c2, cm2, in_str = scans[i - 1]
                parts.append(" " + c2.strip(WS))
            if cm2 is not None:
                comments.append(cm2)
            joined = True

        code = "".join(parts)
        if joined:
            for c in comments[:-1]:
                yield out, normalize_line(";" + c), None
                out += 1
            tail = comments[-1] if comments else None
        else:
            tail = comment
        stmts = [code] if not joined else [code.strip(WS)]

        stripped = code.strip(WS)
        opens_body = False
        if not in_body and stripped.startswith("define"):
            k = _body_brace(stripped)
            if k is not None:
                opens_body = True
                rest = stripped[k + 1:].strip(WS)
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
            pieces = _split_metadata_defs(code.strip(WS) if joined else code)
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
            # An instruction followed by the next block's label on one line,
            # or a label followed by code (both hold a `:`).
            tail_label = False
            if ":" in code:
                found = label_at_end(code)
                if found and _depth(found[0]) == 0 and \
                        not _in_string(code, found[1]):
                    code = found[0]
                    stmts = [code, found[2] + ":"]
                    joined = True
                    tail_label = True
                found = None if tail_label else label_at_start(code)
                if found and not code.lstrip(WS).startswith(("%", "@", "!", "#")):
                    stmts = [found[0] + found[1] + ":", found[0] + found[2]]
                    joined = True
            pieces = []
            for st in stmts:
                for piece in _split_assignments(st):
                    pieces.extend(_split_unassigned(piece))
            if len(pieces) != len(stmts):
                stmts, joined = pieces, True

        if not joined:
            yield out, normalize_line(line), line
            out += 1
        else:
            for k, st in enumerate(stmts):
                last = k == len(stmts) - 1
                yield out, normalize_line(
                    st + (";" + tail if last and tail is not None else "")), None
                out += 1

        if opens_body:
            in_body = True
        elif in_body and stripped == "}":
            in_body = False
        del phys[:i], scans[:i]
        i = 0


def read_ahead(gen, n: int = 64):
    """The items of `gen`, taken `n` at a time: a block of lines is cut
    (`statements`) before any of it is converted.  Converting each line as
    soon as it is cut, in turn with the cutting, measured about 15 % slower
    on the whole conversion (the two kinds of work alternate at every
    line); taking 64 lines at a time is as fast as cutting the whole file
    first, with only those lines held (IMPL section 2.1)."""
    while True:
        block = list(islice(gen, n))
        if not block:
            return
        yield from block


def check_typed_pointer(code: str) -> None:
    """Reject a typed pointer (`i8*`) in the code of a line (section 18.5);
    called when the line has a `*` at all."""
    spans = typed_pointer_spans(code)
    if spans:
        # LLVM 18.1 has only the opaque `ptr` (section 18.5).
        a, b = spans[0]
        raise IRMLError(f"typed pointer {code[a:b]} is not LLVM 18.1 IR "
                        f"(use ptr): {code}")


def irml_parse_module(lines) -> etree._Element:
    """Parse textual LLVM IR (`lines`: the physical lines, usually the open
    file) and return the root <LLVM-IRML> element.

    The .ll is read once, from the top, one statement at a time
    (`statements`), and each statement is made into its elements as it is
    read; nothing is looked at twice (chapter 3, IMPL section 2.1)."""
    root = etree.Element("LLVM-IRML")
    header = etree.SubElement(root, "header")

    global _TABLE
    table = TypeTable()
    _TABLE = table
    _UNPARSED.clear()
    stream = read_ahead(statements(lines))

    # A section container holds a run of consecutive items of the same kind.
    # An item is added to the last top-level element if that is a section of
    # its kind; otherwise a new section is started.  So every line keeps its
    # place relative to every other line of the .ll (chapter 3): a `declare`
    # between two `define`s gets its own <declarations> between them.
    def section(name: str) -> etree._Element:
        if len(root) and root[-1].tag == name:
            return root[-1]
        return etree.SubElement(root, name)

    pending_func_attrs: str | None = None
    header_done = False          # a top-level entity has been read (chapter 4)
    summary: list = []
    # IR comments not mapped elsewhere (`; ModuleID` and `; Function Attrs:`
    # are) are kept as <comment> elements (section 3.1) before the first child
    # of the element their line maps to; a comment-only line goes with the
    # next line.  `carry` holds comment-only lines not yet placed.
    carry: list[str] = []
    # The raw comment-only lines in `carry`, for the module summary, which
    # keeps them verbatim as <line>s (chapter 17); and whether the last code
    # line was a summary entry (then comment-only lines at the end of the
    # file go into <summary> too).
    carry_raw: list[str] = []
    last_was_summary = False

    for i, raw, physical in stream:
        # A top-level statement is one logical line: only it is held.
        _LINES.clear()
        _LINES[i] = raw
        if _WRITTEN:
            forget_lines(i - 1)
        # The line as written, for the elements that keep it (section 18.1).
        written = raw if physical is None else physical
        _CTX[:] = [i]
        code, comment = strip_comment(raw)
        has_comment = len(code) < len(raw)
        code = code.strip(WS)
        trailing = [comment] if has_comment else []
        if code:
            before_raw, carry_raw = carry_raw, []
            last_was_summary = code[0] == "^" and is_summary_entry(code)
            if "*" in code:
                check_typed_pointer(code)

        if not code:
            module_id = module_id_of(comment) if "ModuleID" in comment else None
            if module_id is not None:
                header.set("ModuleID", module_id)
                continue
            if comment.lstrip(WS).startswith("Function Attrs:"):
                pending_func_attrs = comment.lstrip(WS)[15:].strip(WS)
                continue
            if has_comment:
                carry.append(comment)
                carry_raw.append(written)
            continue

        # Header lines (chapter 4): `source_filename = "..."` and
        # `target <name> = "..."`.  A line of another form falls through and
        # is kept as a module-level <unparsed> line (section 18.1).  These lines
        # are read only at the start of the module: LLParser::Run (18.1.3)
        # reads them with parseTargetDefinitions before the other top-level
        # entities, and parseTopLevelEntities reports a later one as
        # "expected top-level entity"; such a line is wrong IR (section 18.5).
        # The kind of statement is told by its first character before the
        # reader of that kind is tried (the lines of a module are mostly
        # `!` and `@` lines; chapters 11 and 14).
        c0 = code[0]
        found = header_line(code) if c0 in "st" else None
        if found and header_done:
            raise IRMLError(f"expected top-level entity (a header line after "
                            f"the other statements): {code}")
        if found:
            attr, value = found
            header.set(attr, _unquote(value))
            place_comments(header, header_comments(attr, carry),
                           header_comments(attr, trailing))
            carry = []
            continue
        header_done = True

        if c0 == "^" and is_summary_entry(code):
            # A module summary entry (^N = ...): not part of the IR module
            # itself (ModuleSummaryIndex), so it is not mapped to elements.
            # The whole line, its trailing IR comment (`; guid = ...`)
            # included, is kept verbatim as a <line> of <summary>, the last
            # child of the root (chapter 17).  The comment-only lines right
            # before it are kept verbatim as <line>s of <summary> too.
            summary.extend(before_raw)
            summary.append(written)
            carry = []
            continue

        asm_string = module_asm_string(code) if c0 == "m" else None
        if asm_string is not None:
            # module asm "...": one line of the module-level inline asm,
            # which 18.1 prints split at newlines (printModule).
            node = el(section("module_asms"), "module_asm", asm_string)
            node.set(IMPLIED_ATTR, "module\nasm")
            report_unparsed(node, code)
            place_comments(node, carry, trailing)
            carry = []
            continue

        comdat = comdat_def(code) if c0 == "$" else None
        if comdat:
            # $name = comdat <selection kind>   (Comdat::print)
            node = etree.SubElement(section("comdats"), "comdat")
            el(node, "name", comdat[0])
            el(node, "selection", comdat[1])
            report_unparsed(node, code)
            place_comments(node, carry, trailing)
            carry = []
            continue

        definition = type_def(code) if c0 == "%" else None
        if definition:
            emit_type_definition(root, definition[0], definition[1], table)
            report_unparsed(root[-1], code, table)
            place_comments(root[-1], carry, trailing)
            carry = []
            continue

        if code.startswith("define"):
            head = code
            head_ctx = [i]
            head_before, head_comments = carry, trailing
            carry = []
            while not head.rstrip(WS).endswith("{"):
                try:
                    j, hline, _ = next(stream)
                except StopIteration:
                    break
                _LINES[j] = hline
                hcode, hcomment = strip_comment(hline)
                if len(hcode) < len(hline):
                    head_comments.append(hcomment)
                hcode = hcode.strip(WS)
                if "*" in hcode:
                    check_typed_pointer(hcode)
                head += " " + hcode
                head_ctx.append(j)
            define = etree.SubElement(root, "define")
            emit_signature(define, head.removeprefix("define").rstrip(WS).removesuffix("{"),
                           table)
            # Only the header is checked by the residual check; the body
            # is covered per instruction.  The header's <unparsed> go after
            # <Function_Attrs>, so they are added once the body is read.
            _CTX[:] = head_ctx
            head_source = head.rstrip(WS).removesuffix("{")
            head_fragments = written_slices(
                head_source, unconsumed_spans(define, head_source, table))
            forget_lines(head_ctx[-1])
            body = FunctionBody(define, table)
            close_comments: list[str] = []
            closed = False
            for j, bline, _ in stream:
                _LINES[j] = bline
                bcode, bcomment = strip_comment(bline)
                has_comment = len(bcode) < len(bline)
                bcode = bcode.strip(WS)
                if bcode == "}":
                    if has_comment:
                        close_comments.append(bcomment)
                    closed = True
                    break
                if "*" in bcode:
                    check_typed_pointer(bcode)
                body.line(j, bcode, bcomment, has_comment)
            if not closed:
                # LLParser::parseFunctionBody (18.1.3): "found end of file
                # when expecting more instructions" (section 18.5).
                raise IRMLError("found end of file when expecting more "
                                "instructions: " + head)
            # Comment-only lines just before `}` stay at the end of the
            # function body (after the last block).
            close_before = body.finish()
            # The `; Function Attrs:` comment belongs to this function; it is
            # written last so the signature and body stay at the front.
            attrs_node = etree.SubElement(define, "Function_Attrs")
            if pending_func_attrs is not None:
                attrs_node.set("description", pending_func_attrs)
                pending_func_attrs = None
            _append_unparsed(define, head_fragments)
            for text in close_before:
                attrs_node.addprevious(comment_element(text))
            # The header line maps to the children up to <metadata>; the
            # closing `}` line to the end of <define>.
            place_comments(define, head_before, head_comments,
                           after=define.find("metadata"))
            attach_comments(define, close_comments)
            forget_lines(j)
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

        if c0 == "u" and uselistorder_parts(code):
            node = emit_uselistorder(section("uselistorders"), code, table)
            place_comments(node, carry, trailing)
            carry = []
            continue

        attributes = attributes_line(code) if c0 == "a" else None
        if attributes:
            node = etree.SubElement(section("attribute_groups"),
                                    "attribute_group")
            el(node, "id", attributes[0])
            emit_attribute_group(node, attributes[1])
            report_unparsed(node, code)
            place_comments(node, carry, trailing)
            carry = []
            continue

        if c0 == "!":
            key, _, value = code.partition("=")
            named = not is_digit(key.strip(WS)[1:])     # `!N` is unnamed
            node = etree.SubElement(
                section("metadata_defs"),
                "named_metadata" if named else "metadata_def")
            el(node, "name", key.strip(WS))
            value = value.strip(WS)

            if named:
                # The value of named metadata is always `!{ ... }` (14.1);
                # anything else is an invalid input (18.5).
                if not (value.startswith("!{") and value.endswith("}")):
                    raise IRMLError(
                        f"named metadata {key.strip(WS)}: the value must be "
                        f"!{{...}}: {value}")
                # `!llvm.module.flags = !{!0, !1}` -> one <node> per entry.
                nodes = etree.SubElement(node, "nodes")
                for entry in split_top_level(
                        value.removeprefix("!{").removesuffix("}")):
                    if entry:
                        el(nodes, "node", entry)
                report_unparsed(node, code)
                place_comments(node, carry, trailing)
                carry = []
                continue

            # The token grammar reads the whole statement (no residual
            # check needed); other forms take the path below.
            try:
                metadata_def(node, code, table)
                place_comments(node, carry, trailing)
                carry = []
                continue
            except Fallback:
                pass
            # Storage keywords written before the `!` go in the `storage`
            # attribute, matching LLVM's StorageType { Uniqued, Distinct,
            # Temporary }.  Absence of the attribute means uniqued.
            storage: list[str] = []
            while True:
                word = ident_at(value)
                if not word or value[len(word):].lstrip(WS)[:1] != "!":
                    break
                storage.append(word)
                value = value[len(word):].strip(WS)
            if storage:
                node.set("storage", " ".join(storage))
            written_md = emit_metadata_value(node, value, table)
            # What this statement wrote, for the fast path of the residual
            # check: the pieces of <metadata_def> itself and of its value.
            known = (None if written_md is None else
                     ["metadata_def", "name", key.strip(WS)] + storage + written_md)
            report_unparsed(node, code, table, known=known)
            place_comments(node, carry, trailing)
            carry = []
            continue

        if c0 == "@":
            globals_el = section("globals")
            implied = emit_global(globals_el, code, table)
            report_unparsed(globals_el[-1], code, table, implied)
            place_comments(globals_el[-1], carry, trailing)
            carry = []
            continue

        # The line as written, its comment included, is kept as it is.
        node = el(section("unparsed"), "line", written)
        _UNPARSED.append(node)
        place_comments(node, carry, [])
        carry = []

    _LINES.clear()
    _WRITTEN.clear()
    table.finish()

    # Module summary entries: one <summary>, the last child of the root,
    # holding a <line> per line in input order (chapter 17): the entries and the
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

    missing = missing_initializers(root)
    if missing:
        names = ", ".join(n.findtext("name") or "" for n in missing)
        raise IRMLError(f"global variable without an initializer: {names}")
    # One walk of the tree for the three last steps: the residual-check
    # bookkeeping (IMPLIED_ATTR, not part of LLVM-IRML) is removed, metadata
    # kept as text gets the IR printer's spacing (canonical_metadata_text,
    # section 3.2) and the delimiter check (delimiter_violation, section 3.2) is made
    # on the final text.
    bad: list[str] = []
    etree.strip_attributes(root, IMPLIED_ATTR)     # (in C, for the whole tree)
    for e in root.iter(etree.Element):            # elements only, no comments
        text = e.text
        # Nearly every content is a name, a number or a keyword with none
        # of the characters the two checks look at (MD_SPACING_CHARS,
        # DELIMITERS): one set test settles both for it.  (An element with
        # children has no text yet: pretty printing comes later.)
        if text is None or (text.isascii() and MD_SPACING_CHARS.isdisjoint(text)):
            continue            # (a non-ASCII content may hold Unicode space)
        if len(e):
            continue
        new = canonical_metadata_text(e, text)
        if new != text:
            e.text = text = new
        v = delimiter_violation(e, text)
        if v is not None:
            bad.append(v)
    raise_delimiter_violations(bad)
    return root


class IRMLInternalError(Exception):
    """The converter was about to output XML that breaks a rule of the
    spec that it must keep (section 3.2); reported with exit code 2
    (IMPL-llvmir2xml.md 1.3; the spec, 18.5, only says that no XML is written)."""


# White space, `,`, `;` and `|` separate tokens in IR and appear in the
# content of an element only in the exceptions of section 3.2 (the same rule as
# the pattern "delimiters" of LLVM-IRML.sch).
DELIMITERS = frozenset(" \t\n\r,;|")


UNQUOTED_STRING_TAGS = frozenset({"asm_string", "constraints", "module_asm",
                                  "section", "partition", "gc", "code_model",
                                  "syncscope"})


METADATA_ANCESTORS = frozenset({"metadata_def", "named_metadata", "summary"})


FREE_TAGS = frozenset({"unparsed", "comment"})


def delimiter_allowed(e: etree._Element, text: str) -> bool:
    """Whether `text`, the content of the element `e` with no child
    element, may hold a delimiter (the exceptions of section 3.2)."""
    return content_kind(e, text) is not None


def content_kind(e: etree._Element, text: str) -> "str | None":
    """Which exception of section 3.2 the content `text` of the element `e`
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


# The tokens of metadata text: a string (with its `!` `c` `%` `@` `$`
# prefix), a word (names, numbers, keywords; `...` and `-1`, `1.0e+10`,
# `^0`, `#0` are words), or one punctuation character.  Other characters
# (white space, a stray `"`) are passed over.
_MD_WORD_CHARS = "-abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_.$#^!%@+"
_MD_PUNCT = "{}()[]<>,:=*|"
# The text with its word characters, punctuation and white space removed:
# what is left (usually nothing) are the other characters, which are not
# tokens.  `_MD_PLAIN_DEL_NUL` also removes the NUL marker of
# _with_strings.
_MD_PLAIN_DEL = str.maketrans("", "", _MD_WORD_CHARS + _MD_PUNCT + " \t\n\r\x0b\x0c")
_MD_PLAIN_DEL_NUL = str.maketrans("", "", _MD_WORD_CHARS + _MD_PUNCT + " \t\n\r\x0b\x0c\0")


def _md_split_plain(text: str, others=_MD_PLAIN_DEL) -> list[str]:
    """The tokens of metadata text without a string literal: each other
    character (`others`) replaced by a space, each punctuation character
    set apart with spaces, then split at white space."""
    rest = text.translate(others)
    if rest:
        for c in set(rest):
            text = text.replace(c, " ")
    return ws_split((text.replace("(", " ( ").replace(")", " ) ").replace(",", " , ")
            .replace("[", " [ ").replace("]", " ] ").replace("{", " { ")
            .replace("}", " } ").replace("<", " < ").replace(">", " > ")
            .replace("=", " = ").replace("*", " * ").replace(":", " : ")
            .replace("|", " | ")))


def md_tokens(text: str) -> list[str]:
    """The tokens of metadata text (the comment above)."""
    if '"' not in text:
        return _md_split_plain(text)
    return _with_strings(text, '!c%@$', _MD_WORD_CHARS, _MD_WORD_CHARS,
                         _md_split_plain, _MD_PLAIN_DEL_NUL)


# Words after which `(` is written without a space (the rest, such as the
# opcodes of constant expressions and function types, take a space).
MD_GLUED_PAREN = {"addrspace", "blockaddress", "dso_local_equivalent", "no_cfi",
               "comdat", "align", "alignstack", "vscale_range", "allocsize"}


def canonical_metadata(text: str, md_brace: bool = False) -> str:
    """`text`, metadata contents kept as text, with the spacing between its
    tokens that the IR printer writes (section 18.6): `, ` and `: ` between
    items, ` | ` between flags, no space inside `()`, `[]`, `<>` and the
    `{}` of a metadata node (`!{...}`, and the whole `{...}` when
    `md_brace`, as in `operands:` of `!GenericDINode`), a space inside the
    `{}` of a structure, and one space between other tokens.  Strings are
    kept as they are.  LLLexer.cpp skips white space between tokens, so
    this does not change the meaning.  Text that is not made of these
    tokens is returned as it is."""
    toks = md_tokens(text)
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


def _without_spaces(text):
    """`text` with the white space outside strings removed (the `"` are
    paired from the left; an unclosed `"` is not a string)."""
    out = []
    pos = 0
    i = text.find('"')
    while i >= 0:
        j = text.find('"', i + 1)
        if j < 0:
            break
        out.append("".join(ws_split(text[pos:i])))
        out.append(text[i:j + 1])
        pos = j + 1
        i = text.find('"', pos)
    out.append("".join(ws_split(text[pos:])))
    return "".join(out)


# The characters a text gets the IR printer's spacing for: white space,
# and the punctuation the spacing depends on.
MD_SPACING_CHARS = frozenset(WS + ",|:=({[<;")


def _has_md_spacing_chars(text: str) -> bool:
    """Does `text` hold one of MD_SPACING_CHARS?"""
    return not MD_SPACING_CHARS.isdisjoint(text)


def canonical_metadata_text(e: etree._Element, text: str) -> str:
    """`text`, the content of the childless element `e`, with the IR
    printer's spacing when it is metadata contents kept as text (section 3.2,
    canonical_metadata); otherwise `text` itself.  In a <line> of
    <summary>, only the code before a comment is changed."""
    if not _has_md_spacing_chars(text) or content_kind(e, text) != "metadata":
        return text
    if e.tag == "line" and any(a.tag == "summary" for a in e.iterancestors()):
        # A line of <summary> (chapter 17): the code gets the IR printer's
        # spacing, the comment is kept, and the white space before the
        # line, which does not change the meaning, is removed.
        code, comment = strip_comment(text)
        has_comment = text.removeprefix(code).startswith(";")
        if not code.strip(WS):
            return ";" + comment if has_comment else text.strip(WS)
        new = canonical_metadata(code.strip(WS))
        if has_comment:
            new += " ;" + comment
        return new
    parent = e.getparent()
    return canonical_metadata(text, md_brace=(
        e.tag == "operands" and parent is not None and parent.tag == "GenericDINode"))


def delimiter_violation(e: etree._Element, text: str) -> "str | None":
    """A description of the content `text` of the childless element `e`
    when it holds a delimiter outside the exceptions of section 3.2; None when
    it does not."""
    if not text.strip(WS) or DELIMITERS.isdisjoint(text) or delimiter_allowed(e, text):
        return None
    return f"<{e.tag}> {text!r} at {e.getroottree().getpath(e)}"


def raise_delimiter_violations(bad: list[str]) -> None:
    if bad:
        more = f" (and {len(bad) - 1} more)" if len(bad) > 1 else ""
        raise IRMLInternalError(
            f"3.2: the content of an element holds a delimiter: {bad[0]}{more}")


def xml_to_string(root: etree._Element, pretty: bool = True) -> str:
    return etree.tostring(
        root.getroottree(), pretty_print=pretty, xml_declaration=True,
        encoding="UTF-8"
    ).decode("utf-8")


# Exit codes (IMPL-llvmir2xml.md 1.3; the spec, 18.4 and 18.5, only says when
# no XML is written): 0 converted; 1 the input is wrong IR (IRMLError:
# XML is not written); 2 any other error: the command line is wrong, the
# input cannot be read (no file, not UTF-8), the output cannot be written,
# or the converter itself failed (IRMLInternalError, section 3.2, included);
# 3 an <unparsed> was emitted: the XML is not written and the fragments are
# listed, unless --allow-unparse is given (then the XML is written and the
# exit code is 0).  argparse itself exits with 2 on a wrong
# command line.
EXIT_OK, EXIT_INPUT_ERROR, EXIT_OTHER_ERROR, EXIT_UNPARSED = 0, 1, 2, 3


# A global variable with no initializer whose linkage is not `external` or
# `extern_weak` is wrong IR (chapter 11, section 18.5): LLParser::parseGlobal (18.1.3)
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
    none (chapter 11)."""
    return root.xpath(MISSING_INITIALIZER_XPATH)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(
        description="Convert textual LLVM IR (.ll) to LLVM-IRML XML."
    )
    ap.add_argument("input", help="path to a .ll file, or - for stdin")
    ap.add_argument("-o", "--output",
                    help="output path (default: the input path with its "
                         "extension replaced by .xml; - for stdout)")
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
        root = irml_parse_module(sys.stdin)
    else:
        with open(args.input, encoding="utf-8") as fh:
            root = irml_parse_module(fh)
    if _UNPARSED and not args.allow_unparse:
        # The XML is not written; every <unparsed> is listed (section 18.4).
        for node in _UNPARSED:
            if node.tag == "line":
                # Module level: one report per unrecognised line.
                print(f"unparsed: line: {node.text or ''}", file=sys.stderr)
                continue
            parent = node.getparent()
            where = (parent.findtext("name") or parent.findtext("output")
                     or parent.findtext("func_name") or "")
            print(f"unparsed: <{parent.tag}> {where}: {node.text or ''}",
                  file=sys.stderr)
        print(f"{len(_UNPARSED)} unparsed fragment(s)", file=sys.stderr)
        return EXIT_UNPARSED
    xml = xml_to_string(root, pretty=not args.compact)
    output = output_path(args.input, args.output, ".xml")
    if output is None:
        sys.stdout.write(xml)
    else:
        with open(output, "w", encoding="utf-8") as fh:
            fh.write(xml)
    return EXIT_OK


def output_path(input_path: str, output: "str | None", ext: str) -> "str | None":
    """The file to write, or None for stdout: `-o PATH` as given, `-o -` or
    an input read from stdin -> stdout, otherwise the input path with its
    extension replaced by `ext` (`a/b.ll` -> `a/b.xml`; `a/b` -> `a/b.xml`).
    The derived path must not be the input itself."""
    if output == "-" or (output is None and input_path == "-"):
        return None
    if output is not None:
        return output
    derived = os.path.splitext(input_path)[0] + ext
    if os.path.exists(derived) and os.path.samefile(derived, input_path):
        raise ValueError(f"the default output path is the input itself: "
                         f"{derived} (use -o)")
    return derived


if __name__ == "__main__":
    raise SystemExit(main())
