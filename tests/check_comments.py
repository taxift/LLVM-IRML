#!/usr/bin/env python3
"""Check that the comments of each .ll are kept in LLVM-IRML (specification
section 3.1).

usage: check_comments.py FILE.ll ...

llvm-as drops the comments of the IR, so the round-trip check (roundtrip.py),
which compares after llvm-as | llvm-dis, does not see them.  This script
checks them on their own, for each .ll that llvmir2xml.py converts:

  content   Every comment of the .ll is in the XML, and the XML holds no
            other: the texts of the <comment> elements, the comments inside
            the <line> elements (lines kept as they are), `; ModuleID = '...'`
            from the ModuleID attribute of <header>, and
            `; Function Attrs: ...` from the description attribute of each
            <Function_Attrs>, are together the comments of the .ll, each as
            many times.
  position  The .ll restored by xml2llvmir.py has the comments in the same
            order and at the same places as the original: a comment at the
            end of a line of code is at the end of the same code, and a line
            that is only a comment is before the same next line of code.
            `; Function Attrs: ...` before a define or a declare is left out
            (xml2llvmir.py does not write it; llvm-dis writes it again), and
            so are the lines of the module summary (`^N = ...`), which
            LLVM-IRML moves to the end, and the comment-only lines before them.

The result of a file is "same"; "content" or "position" when that check
fails; "code-differs" when the comments are the same, in the same order and
each at the end of a line or on its own line as in the original, but the code
beside one of them is written differently in the restored .ll (an input not
written as the IR printer writes it); "fwd-error" when llvmir2xml.py does not
convert the file.

Prints the counts of the results and, for each file that is not "same", what
differs.  The results are written to comments_results.json.  Exits with 0.
"""
import collections
import json
import os
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import irml_inproc  # noqa: E402

FUNC_ATTRS = " Function Attrs: "


def split_comment(line):
    """(code, comment) of one line; comment is None when the line has none.
    A `;` inside a string ("...") does not start a comment."""
    in_string = False
    for i, c in enumerate(line):
        if c == '"':
            in_string = not in_string
        elif c == ";" and not in_string:
            return line[:i], line[i + 1:]
    return line, None


def squeeze(code):
    return " ".join(code.split())


def comments(text):
    """The comments of an IR text, in order: (text, at the end of a line of
    code?, that code or the next line of code)."""
    lines = [split_comment(l) for l in text.split("\n")]
    codes = [squeeze(code) for code, _ in lines]
    out = []
    following = "<end>"
    nexts = [None] * len(lines)
    for i in range(len(lines) - 1, -1, -1):
        nexts[i] = following
        if codes[i]:
            following = codes[i]
    for i, (_, comment) in enumerate(lines):
        if comment is not None:
            out.append((comment, bool(codes[i]), codes[i] or nexts[i]))
    return out


def xml_comments(path):
    """The comments an XML file holds, as a multiset (see the module docstring)."""
    from lxml import etree
    got = collections.Counter()
    root = etree.parse(path).getroot()
    for e in root.iter():
        if e.tag == "comment":
            got[e.text or ""] += 1
        elif e.tag == "line":
            for line in (e.text or "").split("\n"):
                _, comment = split_comment(line)
                if comment is not None:
                    got[comment] += 1
        elif e.tag == "header" and e.get("ModuleID") is not None:
            got[" ModuleID = '" + e.get("ModuleID") + "'"] += 1
        elif e.tag == "Function_Attrs" and e.get("description") is not None:
            got[FUNC_ATTRS + e.get("description")] += 1
    return got


def placed(cs):
    """The comments compared by position: without `; Function Attrs:` before a
    define or a declare, and without those on or before a summary line."""
    out = []
    for text, at_end, code in cs:
        if code.startswith("^"):
            continue
        if not at_end and text.startswith(FUNC_ATTRS) and code.startswith(("define ", "declare ")):
            continue
        out.append((text, at_end, code))
    return out


def same_code(a, b):
    """The code of two comments is the same, or one is the start of the other
    (a statement on several lines is restored on one line)."""
    return a[2] == b[2] or a[2].startswith(b[2]) or b[2].startswith(a[2])


def check(path):
    with open(path, encoding="utf-8", errors="surrogateescape") as fh:
        orig = fh.read()
    with tempfile.TemporaryDirectory() as td:
        x = os.path.join(td, "a.xml")
        b = os.path.join(td, "b.ll")
        rc, err = irml_inproc.fwd(["--allow-unparse", path, "-o", x])
        if rc != 0:
            return path, "fwd-error", err[-300:]
        want = collections.Counter(c[0] for c in comments(orig))
        got = xml_comments(x)
        if want != got:
            lost = sorted((want - got).elements())[:5]
            added = sorted((got - want).elements())[:5]
            return path, "content", f"only in the .ll: {lost}; only in the XML: {added}"
        rc, err = irml_inproc.rev([x, "-o", b])
        if rc in (1, 2) or not os.path.exists(b):
            return path, "rev-error", err[-300:]
        with open(b, encoding="utf-8", errors="surrogateescape") as fh:
            back = fh.read()
    A, B = placed(comments(orig)), placed(comments(back))
    if len(A) != len(B):
        return path, "position", f"{len(A)} comments in the .ll, {len(B)} in the restored .ll"
    for a, c in zip(A, B):
        if a[:2] != c[:2]:
            return path, "position", f".ll: {a}; restored: {c}"
    for a, c in zip(A, B):
        if not same_code(a, c):
            return path, "code-differs", f".ll: {a}; restored: {c}"
    return path, "same", ""


if __name__ == "__main__":
    files = sys.argv[1:]
    if not files:
        print(__doc__.split("\n\n")[1], file=sys.stderr)
        sys.exit(2)
    with irml_inproc.Pool(os.cpu_count() or 1, initializer=irml_inproc.load) as pool:
        res = list(pool.imap(check, files, chunksize=4))
    print(collections.Counter(r[1] for r in res))
    with open(os.path.join(HERE, "comments_results.json"), "w") as fh:
        json.dump(res, fh)
    for r in res:
        if r[1] != "same":
            print("==", r[0], r[1])
            print(r[2][:800])
