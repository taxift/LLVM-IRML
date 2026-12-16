# The implementation of the reverse converter xml2llvmir.py

- Implementation described: `xml2llvmir.py`
- Input: LLVM-IRML (the output of `llvmir2xml.py`)
- Output: the textual IR of LLVM 18.1 (`.ll`)
- Related specification: `LLVM-IRML-spec.md` (version 18.1_irml4)

This document describes the flow of the processing of the reverse converter `xml2llvmir.py`, and the role and processing of each function. Everything in it was confirmed by reading the code. Where it says "confirmed by running", a small `.ll` was turned into XML with `llvmir2xml.py` and that was passed through `xml2llvmir.py`. In this document, "specification section N" means a section of `LLVM-IRML-spec.md`.

## Contents

- [1. Overview](#1-overview)
    - [1.1 Purpose and position](#11-purpose-and-position)
    - [1.2 Usage](#12-usage)
    - [1.3 Exit codes and errors](#13-exit-codes-and-errors)
    - [1.4 What is restored and what is not](#14-what-is-restored-and-what-is-not)
- [2. The overall flow of the processing](#2-the-overall-flow-of-the-processing)
    - [2.1 Stages of the processing](#21-stages-of-the-processing)
    - [2.2 The call tree](#22-the-call-tree)
    - [2.3 Dispatch of the elements directly under the root](#23-dispatch-of-the-elements-directly-under-the-root)
    - [2.4 Writing the comments back](#24-writing-the-comments-back)
    - [2.5 Assembling an instruction](#25-assembling-an-instruction)
    - [2.6 Empty lines and indentation](#26-empty-lines-and-indentation)
- [3. Main data structures and constants](#3-main-data-structures-and-constants)
    - [3.1 Conventions for reading the tree](#31-conventions-for-reading-the-tree)
    - [3.2 Tables of constants](#32-tables-of-constants)
    - [3.3 The store for comments](#33-the-store-for-comments)
- [4. Description of each function](#4-description-of-each-function)
    - [4.1 The exception and the tree helpers](#41-the-exception-and-the-tree-helpers)
    - [4.2 Types](#42-types)
    - [4.3 Values](#43-values)
    - [4.4 Attributes](#44-attributes)
    - [4.5 The common part of instructions](#45-the-common-part-of-instructions)
    - [4.6 Operands and constant expressions](#46-operands-and-constant-expressions)
    - [4.7 Instructions](#47-instructions)
    - [4.8 Functions](#48-functions)
    - [4.9 Global variables](#49-global-variables)
    - [4.10 Metadata](#410-metadata)
    - [4.11 Comments](#411-comments)
    - [4.12 The module](#412-the-module)
    - [4.13 The command line](#413-the-command-line)
- [5. What is not supported, and limits](#5-what-is-not-supported-and-limits)
    - [5.1 What is not restored](#51-what-is-not-restored)
    - [5.2 What is restored in a different form](#52-what-is-restored-in-a-different-form)
    - [5.3 Checking of the XML](#53-checking-of-the-xml)
    - [5.4 Error handling](#54-error-handling)
    - [5.5 Other](#55-other)

---

## 1. Overview

### 1.1 Purpose and position

`xml2llvmir.py` is the reverse converter that turns LLVM-IRML back into the textual IR of LLVM 18.1 (`.ll`).

The specification of LLVM-IRML defines the conversion to be reversible (specification sections 1.1 and 2.6). Reversible means that the IR brought back from the XML and the original IR give the same result when each is passed through `llvm-as` and `llvm-dis`; `xml2llvmir.py` performs that reverse conversion and is a tool for confirming the reversibility with the round-trip test (README chapter 4 and section 5.2). The round-trip test `tests/roundtrip.py` passes the original `.ll`, and the `.ll` brought back through `llvmir2xml.py` and `xml2llvmir.py`, each through `llvm-as` and `llvm-dis` and then compares them. So what the reverse conversion aims at is to write an IR **of the same meaning** as the original IR, not one that is the same as the original text character for character.

The implementation is one file and uses only lxml as an external library (`from lxml import etree`). The top-level definitions are 61 functions and 1 class (`ReverseError`). There are no nested functions.

### 1.2 Usage

```
$ python3 xml2llvmir.py input.xml                 # writes input.ll
$ python3 xml2llvmir.py input.xml -o output.ll
$ python3 llvmir2xml.py a.ll -o - | python3 xml2llvmir.py -   # a pipe: reads standard input, writes standard output
```

| Argument | Meaning |
|---|---|
| `input` | The path of the input XML. With `-`, standard input is read |
| `-o`, `--output` | The path to write to. When omitted, the output goes to the path of the input with its extension replaced by `.ll` (`a/b.xml` → `a/b.ll`). With `-`, or when the input is standard input (`-`) and this is omitted, standard output is written. If the path used when omitted would be the input itself, it is an error with the exit code 2 (`output_path`) |

`main` accepts only these two and `-h` (`--help`), with `argparse.ArgumentParser`. When an argument is missing or there is an unknown option, `argparse` writes the usage and `xml2llvmir.py: error: reason` to standard error and ends with the exit code 2 (the default 2 of `argparse`, the same value as `EXIT_OTHER_ERROR`; section 1.3). `-h` writes the usage and ends with 0. All confirmed by running.

When `-` is given as the input, standard input is read (`etree.parse(sys.stdin.buffer)`). The commands can be joined by a pipe, as in `llvmir2xml.py -o - | xml2llvmir.py -`. The output file is written in UTF-8.

### 1.3 Exit codes and errors

The exit codes are defined as the constants `EXIT_OK` (0), `EXIT_INPUT_ERROR` (1), `EXIT_OTHER_ERROR` (2) and `EXIT_UNRESTORED` (3) (section 3.2). README chapter 4 gives the same four.

| Situation | Output | Standard error | Exit code |
|---|---|---|---|
| Converted normally | written | none | 0 |
| There was an element-level `<unparsed>` | written | `warning: N element-level <unparsed> fragment(s) could not be restored` | 3 |
| The XML is not well-formed, or is not LLVM-IRML that the reverse converter can understand | not written | `error: ` followed by the reason | 1 |
| Any other error (a wrong command line, an input that cannot be read, an output that cannot be written, an internal error of the reverse converter) | not written | `error: name of the exception type: reason` (for a wrong command line, the usage and `xml2llvmir.py: error: reason`) | 2 |

The exit code is 1 when one of `etree.XMLSyntaxError`, `ReverseError`, `IndexError`, `AttributeError` and `TypeError` is raised between reading the XML and `convert`. `XMLSyntaxError` is raised by lxml for XML that is not well-formed. `ReverseError` is the exception each function raises when it finds an unknown element or a missing required child element (section 4.1). The other three are raised by Python when, in an XML of an unexpected shape, an element that is `None` is read or the first child of an element without children is read, and `main` catches them together. For example, a `<define>` without `<args>` gives `error: 'NoneType' object is not iterable`, and an unclosed `<LLVM-IRML><header/>` gives `error: Premature end of data in tag LLVM-IRML …`, both with the exit code 1 (confirmed by running). In this case nothing is written to the output, because `convert` builds the whole string before it is written out.

The exit code is 2 when an `Exception` other than the five above is raised between reading the XML and writing the output. An input file that does not exist gives `error: OSError: Error reading file 'nofile.xml': …`, and an output that cannot be written gives `error: FileNotFoundError: [Errno 2] No such file or directory: '…'` (confirmed by running). A wrong command line also gives 2 (section 1.2). When writing the output fails, 2 is returned without writing the warning even if there is an `<unparsed>`.

### 1.4 What is restored and what is not

Of the structure of the XML of specification chapter 3, every element that appears directly under the root (`<header>`, `<module_asms>`, `<comdats>`, `<ident_struct>`, `<ident_packed_struct>`, `<define>`, `<globals>`, `<declarations>`, `<attribute_groups>`, `<metadata_defs>`, `<uselistorders>`, `<unparsed>`, `<summary>`) is turned back into lines of IR. `<comment>` (specification section 3.1) is written back as an IR comment too. The `<line>` of a module-level `<unparsed>` (specification section 18.1) and of `<summary>` (specification chapter 17) hold the original lines as they were, so they are written out as they are.

What cannot be brought back is the **element-level `<unparsed>`** (specification section 18.2). An element-level `<unparsed>` holds a fragment of the input that the converter could not make into elements, but where in the original line the fragment was is not kept in the XML. So the reverse converter skips it, only counts them, warns, and returns the exit code 3 (the warning of `main` says "could not be restored").

```xml
<!-- the input XML (converted from %3 = call i32 @f(i32 %2) nounwind) -->
<call>
  <output>%3</output>
  <type>i32</type>
  <func_name>@f</func_name>
  <args>
    <arg><type>i32</type><value>%2</value></arg>
  </args>
  <attrs/>
  <metadata/>
  <unparsed>nounwind</unparsed>
</call>
```

```llvm
  %3 = call i32 @f(i32 %2)
```

`nounwind` is lost (confirmed by running).

Besides this, the `; Function Attrs:` comment (the `description` attribute of `<Function_Attrs>`, specification section 6.1) is not written. The original empty lines are not brought back either. Details are in chapter 5.

---

## 2. The overall flow of the processing

### 2.1 Stages of the processing

1. `main` parses the arguments with `argparse.ArgumentParser`, reads the XML with `etree.parse`, and gives the root element to `convert`
2. `convert` first calls `_comments_to_placeholders`, which removes the XML comments that were in the input and then replaces every `<comment>` element in the tree with an XML comment node that holds only a number. The string of the comment is put away in `_CTEXT` (sections 2.4 and 3.3)
3. `convert` takes out the comments of the header lines that are just before `<header>` (section 2.4)
4. `convert` looks at the children of the root in order from the first, makes lines of IR for each kind of element, and adds them to the list of lines `lines` (section 2.3)
5. The `<unparsed>` whose parent is not the root are counted
6. The string made by joining `lines` with newlines and adding one newline at the end, and the number of `<unparsed>`, are returned
7. `main` writes the string to the output, and returns 3 with a warning if there was an `<unparsed>`, otherwise 0. If an exception is raised on the way, it returns 1 or 2 (section 1.3)

The order of the elements of the XML, both directly under the root and inside each element, keeps the order of the lines of the IR and the order within a line (specification chapter 3 and section 2.5). The reverse converter relies on this and does not reorder lines.

### 2.2 The call tree

The call relations of the main functions are shown below. `kids`, `text` and `child` are called by almost every function and are left out. `[...]` is the condition of a call.

```
main
├── (for a wrong argument, argparse ends with the exit code 2)
└── convert
    ├── _comments_to_placeholders
    ├── ctext, cmt, emit, trail_comments, comments_after, close_cmts_nodes   (comments)
    ├── [<header>]               emit
    ├── [<module_asms>]          emit
    ├── [<comdats>]              emit
    ├── [<ident_struct>]         core_type, emit
    ├── [<define>]
    │   ├── signature
    │   │   ├── type_slot, param_attr, param_attrs
    │   │   ├── modifier_text ── type_slot, value
    │   │   └── metadata_attachments, attr_refs
    │   ├── block_lines
    │   │   ├── comments_after, lead_comments, trail_comments, cmt, emit
    │   │   └── instruction        (section 2.5)
    │   └── uselistorder ── type_slot, value
    ├── [<globals>]              global_line ── core_type, initializer, type_slot, value,
    │                                           metadata_attachments, attr_refs
    ├── [<declarations>]         signature
    ├── [<attribute_groups>]     attribute_group ── structured_attr, param_attr
    ├── [<metadata_defs>]        metadata_line ── mdtuple_elem ── typed_value, md_specialized
    │                                         └── md_specialized
    └── [<uselistorders>]        uselistorder

instruction
├── operands_binary ── type_slot, value
├── operands_cast ── type_slot, value, slot_type_of, child_list
├── operands_gep ── core_type, pointer, typed_value, _without_first, child_list
├── operands_aggregate ── type_slot, value, typed_value, child_list
├── operands_cmp ── operands_binary, child_list
├── call_like ── first_by_tag, type_slot, param_attrs, arg_types, value, typed_value, attr_refs
├── pointer ── slot_type_of_items, value, param_attr
├── core_type, _lens, slot_type_of, typed_value, value, unwind_text
└── metadata_operand        (debug records)

value
├── constexpr ── flag_words, body_items, type_slot, value,
│                operands_gep, operands_cast, operands_aggregate, child_list
├── metadata_operand ── typed_value, md_specialized, core_type, initializer
├── initializer ── value, value_info, core_type, initializer (recursion)
│   └── value_info ── type_slot, _array, value, initializer, core_type, value_info (recursion)
└── core_type ── type_slot, _lens, _array, _elem_after, arg_types, core_type (recursion)

typed_value ── type_slot, value, param_attr
param_attr ── structured_attr
```

`type_slot` and `core_type` call each other and follow nested types recursively. `value`, `initializer`, `value_info` and `constexpr` also call each other and follow nested constants.

### 2.3 Dispatch of the elements directly under the root

`convert` processes the children of the root in order as follows. For a section element (specification chapter 3), the children inside are processed in order, and one line of IR is made from one child.

| Element | Lines made | Function that makes the lines | Specification |
|---|---|---|---|
| The replacement of a comment | `;comment` | `cmt` | section 3.1 |
| `<header>` | `; ModuleID = '…'`, `source_filename = "…"`, `target … = "…"` | `convert` | chapter 4 |
| `<module_asm>` of `<module_asms>` | `module asm "…"` | `convert` | chapter 15 |
| `<comdat>` of `<comdats>` | `$name = comdat kind` | `convert` | chapter 16 |
| `<ident_struct>`, `<ident_packed_struct>` | `%name = type { … }`, `<{ … }>`, `opaque` | `convert` (the members by `core_type`) | chapter 5 |
| `<define>` | `define … {`, the blocks, `}` | `signature`, `block_lines`, `uselistorder` | chapters 6 and 8 |
| `<global>` of `<globals>` | `@name = …` | `global_line` | chapter 11 |
| `<declare>` of `<declarations>` | `declare …` | `signature` | chapter 12 |
| `<attribute_group>` of `<attribute_groups>` | `attributes #N = { … }` | `attribute_group` | chapter 13 |
| The children of `<metadata_defs>` | `!N = …`, `!name = !{…}` | `metadata_line` | sections 14.1 and 14.2 |
| The children of `<uselistorders>` | `uselistorder …`, `uselistorder_bb …` | `uselistorder` | section 6.5 |
| `<line>` of `<unparsed>` and `<summary>` | the content of `<line>` as it is | `convert` | section 18.1, chapter 17 |
| Anything else | none; `ReverseError` is raised | | |

### 2.4 Writing the comments back

Specification section 3.1 makes an IR comment a `<comment>` element and tells "a comment at the end of a line" from "a line that is only a comment" by its position. The reverse converter follows this rule backwards.

**Preprocessing** First, `_comments_to_placeholders` removes the XML comments (`<!-- … -->`) that are in the input XML to begin with, because they are not part of LLVM-IRML (according to the comment in the code). Next, since `<comment>` is an element, `kids` and the like would count it as a child element as it stands. So `_comments_to_placeholders` replaces each `<comment>` with an XML comment node (`etree.Comment`) whose content is only its number in the store `_CTEXT`. From then on an XML comment node is the "replacement" of an IR comment, and `kids` returns only elements and so does not count the replacements (section 3.1). The string is not put directly inside the XML comment node because `--` cannot be written in an XML comment (according to the comment in the code). A `<comment>` inside or just before `<header>` has a `line` attribute (specification section 3.1), so ` attribute-name ;` is put in front when it is put away, and `convert` separates it later.

**Reading the positions** The position of a replacement corresponds to the position written back as follows.

| Position of the replacement | Meaning (specification section 3.1) | Written back as | Functions |
|---|---|---|---|
| After the last child element of an element | A comment at the end of the line of that element | ` ;comment` after the line | `trail_comments`, `emit` |
| Before the first child element of an instruction element | A comment-only line in the middle of an instruction over several lines | a line `;comment` before the line of the instruction | `lead_comments`, `emit` |
| In the position of a sibling of elements | A comment-only line before the next line | a line `;comment` at that position | `cmt` |
| Just after the `<label>` of a `<block>` | A comment at the end of the label line | `name: ;comment` | `comments_after`, `emit` |
| Just after the `<metadata>` of a `<define>` | A comment at the end of the header line of `define` | `define … { ;comment` | `comments_after`, `emit` |
| After the `<Function_Attrs>` of a `<define>` | A comment at the end of the `}` line | `} ;comment` | `comments_after`, `emit` |
| Inside `<header>` | A comment at the end of a `source_filename` or `target` line | after the line of the `line` attribute | `convert` |
| Just before `<header>` with a `line` attribute | A comment-only line before a header line | before the line of the `line` attribute | `convert` |

When there are several replacements after one element (the comments at the ends of the lines of an instruction over several lines), `emit` puts the first at the end of the line and writes the rest as comment-only lines from the next line.

The comments just before `<header>` are taken out by `convert` first. Going back through the siblings before `<header>`, it gathers the consecutive replacements, removes from the tree those whose content begins with ` attribute-name ;` where the attribute name is `source_filename` or begins with `target_`, is longer than that, and has no white space, and puts them in `before_header`, a list for each attribute name. Those that do not match stay in the tree and are written as comment-only lines before `<header>` when the children of the root are processed in order.

A comment at the end of the header line of a `<define>` and a comment-only line between the header and the first block both come just after `<metadata>` and cannot be told apart in the XML (specification section 3.1). The reverse converter treats all the consecutive ones just after `<metadata>` as comments of the header line, writing the first at the end of the header line and the rest as comment-only lines from the next line.

```xml
<!-- a part of the input XML -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <attrs/>
  <metadata/>
  <comment> hdr</comment>
  <comment> between header and label</comment>
  <block>
    <label><name>entry</name></label>
    ...
```

```llvm
define void @f() { ; hdr
; between header and label
entry:
```

(Confirmed by running.)

### 2.5 Assembling an instruction

`block_lines` gives the children of `<body>` to `instruction` in order. From one instruction element, `instruction` assembles the string of the instruction without `%x = ` in the following order, and puts the left-hand side in front.

1. The left-hand side: `content = ` if there is an `<output>`, its content is not empty, and the opcode is not `store` (specification section 9.1)
2. The head: the call prefix (`tail` and so on), the opcode (the element name), and the flags after the opcode (the content of `<flag>` and the empty elements such as `volatile`), joined with spaces (the same rule as `flag_words`; `instruction` gathers them in one scan of the child elements; specification section 9.2)
3. The operands: made by the branch for each opcode (the table of section 4.7). The child elements the branch uses are those left after removing `<output>`, the flags, the atomic orderings, `<attrs>` and `<metadata>` (the same rule as `body_items`)
4. The attribute group references: the content of `<attrs>` is appended as ` #0 #1` (the same form as `attr_refs`, specification section 9.3). For call instructions `call_like` appends them just after the arguments, so they are not appended here
5. The metadata attachments: the content of `<metadata>` is appended as `, !dbg !11` (the same form as `metadata_attachments`, specification section 9.4)

The value of an operand is made into a string by `value`, and the type by `type_slot` and `core_type`. Values and types can nest, so these functions recurse. An example follows.

```xml
<!-- the input XML -->
<call>
  <output>%r</output>
  <tail/>
  <flag>
    <fast/>
  </flag>
  <type>float</type>
  <func_name>@h</func_name>
  <args>
    <arg>
      <type>float</type>
      <value>%x</value>
    </arg>
  </args>
  <attrs/>
  <metadata/>
</call>
```

```llvm
  %r = tail call fast float @h(float %x)
```

(Confirmed by running.)

### 2.6 Empty lines and indentation

The empty lines and indentation that the reverse converter writes are fixed, and the empty lines of the original `.ll` are not brought back.

- One empty line is written after the lines of `<header>`. It is written even when `<header>` has neither attributes nor comments, so the output begins with an empty line (confirmed by running)
- One empty line is written before and one after a `<define>`. When `<define>` elements follow one another, there are 2 empty lines between them (confirmed by running)
- No empty line is written between other lines
- An instruction, a `uselistorder` inside a function, and a comment-only line inside a function get 2 spaces at the beginning of the line. A label line and the `}` line do not

---

## 3. Main data structures and constants

### 3.1 Conventions for reading the tree

The reverse converter reads the lxml element tree directly and builds no data structure of its own. The conventions for reading the tree are as follows.

- **The list of child elements** `kids(node)` returns the children of `node` that are elements and are not `<unparsed>`. XML comment nodes (the replacements of IR comments) and processing instructions are left out because their `tag` is not a string. So an element-level `<unparsed>` is invisible to almost all of the processing
- **Text** `text(node)` returns `node.text`, or the empty string if it is `None`. It also returns the empty string when `node` itself is `None`. Many callers remove the white space at both ends (the four characters space, tab, line feed and carriage return: `WS`) with `.strip(WS)`. `str.strip()` without an argument and `str.isspace()` also take Unicode white space, so they are not used; `WS` and `is_ws` are used. It is not removed for the elements whose content is a string (`<section>`, `<partition>`, `<gc>`, `<code_model>`, `<key>` and `<value>` of `<string_attr>`, `<module_asm>`, `<asm_string>`, `<constraints>`, `<syncscope>`, `<tag>` of a bundle, `<name>` of `<target_ext>`, `<line>`), which are the elements that specification section 3.2 allows to contain delimiters
- **One child element** `child(node, tag)` looks at the children of `node` in order and returns the first element whose name is `tag`, or `None` if there is none (it does not build the list of `kids`; the `tag` of a comment node is not a string, so it does not match). `first_by_tag(items)` builds from a list of elements a dictionary from name to first element (used by `call_like` to look up the child elements in one pass). `child_list(items, tag)`, which searches a list, raises `ReverseError` if there is none
- **Reading the position of a type** The function that reads a type, `type_slot(items, i)`, takes a list of child elements `items` and a position `i`, and returns the string of the type and the position after the type. An `<addrspace>` just after `ptr` is read on as part of the type (specification sections 7.3 and 7.10). The caller reads the remaining child elements from the position returned

Most of the functions return a string. Only `emit` and `cmt` take the list of lines `lines` and add lines to it.

### 3.2 Tables of constants

At the top of the module there are constants for the keywords of the IR and the element names of the XML that correspond to them. The comment says "mirrors llvmir2xml.py": they follow the keyword constants of `llvmir2xml.py`.

| Name | Content | Functions that use it | Use |
|---|---|---|---|
| `CORE_TAGS` | `var` `array` `vector` `structure` `packed_structure` | `value`, `metadata_operand`, `initializer`, `core_type`, `global_line` | Deciding whether an element is a core type element (specification chapter 7) |
| `CONSTEXPR_OPS` | `getelementptr` `trunc` `bitcast` `addrspacecast` `inttoptr` `ptrtoint` `icmp` `fcmp` `add` `sub` `mul` `shl` `xor` `extractelement` `insertelement` `shufflevector` | `value` | Deciding whether an element inside a value is a constant expression (specification section 9.5) |
| `BINARY_OPS` | The 18 binary operations (from `add` to `xor`) | `instruction`, `constexpr` | Deciding binary operations (specification section 10.1) |
| `CAST_OPS` | The 14 casts (including `ptrtoaddr`) | `instruction`, `constexpr` | Deciding casts (specification section 10.2) |
| `CALL_PREFIXES` | `tail` `musttail` `notail` | `flag_words` | The words written before the opcode |
| `INSTR_FLAGS` | `nuw` `nsw` `exact` `inbounds` `inrange` `volatile` `atomic` `weak` the fast-math flags `disjoint` `nneg` `samesign` `nusw` `inalloca` `swifterror` | `flag_words` | The flags written after the opcode (specification section 9.2) |
| `FLAG_TAGS` | `INSTR_FLAGS`, `CALL_PREFIXES` and `flag` | `body_items` | Elements left out of the operands |
| `ATOMIC_ORDERINGS` | `unordered` `monotonic` `acquire` `release` `acq_rel` `seq_cst` | `instruction` | Atomic orderings (specification section 10.13) |
| `ATOMIC_TAGS` | `ATOMIC_ORDERINGS` and `syncscope` `success` `failure` | `body_items` | Elements left out of the operands |
| `PRE_MODIFIERS` | The linkages, `dso_local` `dso_preemptable`, the visibilities, the DLL storage classes, `callingconv` | `signature` | The modifiers written before the return type of a function (specification section 6.3) |
| `ADDR_MODIFIERS` | `unnamed_addr` `local_unnamed_addr` `addrspace` | `signature` | The modifiers written just after the parameter list of a function |
| `TRAIL_MODIFIERS` | `section` `partition` `comdat` `align` `gc` `prefix` `prologue` `personality` | `signature` | The modifiers written after `#N` of a function |
| `SPACE_VALUED_PARAM_ATTRS` | `align` | `param_attr` | The parameter attributes written as `name N`. The other attributes with a value are `name(N)` |
| `EQ_VALUED_GROUP_ATTRS` | `align` `alignstack` | `attribute_group` | The attributes written as `name=N` inside an attribute group |
| `POSITIONAL_MD_NODES` | `DIExpression` `DIArgList` | `md_specialized` | The specialized nodes whose `<value>` are written as positional arguments (specification section 14.2) |
| `TYPE_ATTRS` | `byval` `byref` `elementtype` `inalloca` `preallocated` `sret` | `structured_attr` | The attributes that take one type (specification section 6.4) |
| `EXIT_OK` `EXIT_INPUT_ERROR` `EXIT_OTHER_ERROR` `EXIT_UNRESTORED` | 0, 1, 2, 3 | `main` | The exit codes (section 1.3) |

Only `TYPE_ATTRS` is defined before the group of attribute functions (after `typed_value`). The four constants of the exit codes are defined on one line after `convert` and before `main`. The comment before them gives the meaning of the exit codes and says that the numbering is the same as in `llvmir2xml.py` (section 1.3 of this document).

`TRAIL_MODIFIERS` is by its name a tuple with an order, but `signature` uses it only to decide membership. The order of the output is the order of the XML, and nothing is reordered into this order (section 5.2).

### 3.3 The store for comments

`_CTEXT` is a global variable of the module, a list of strings. `_comments_to_placeholders` empties it at the beginning of `convert` and then puts in the strings of the `<comment>` elements in their order in the XML. The content of a replacement comment node is the index into this list written in decimal. `ctext` turns it into an `int` and looks up the string.

---

## 4. Description of each function

For each function, the signature, the role, the processing, and the callers and callees are given. Only functions defined in this module are listed as callees. `kids`, `text` and `child` are called by many functions and are left out of the callees.

### 4.1 The exception and the tree helpers

#### `class ReverseError(Exception)`

- **Role**: The exception that says the reverse converter found an XML it cannot understand. Its body is only `pass`
- **Raised by**: `_elem_after`, `child_list`, `constexpr`, `convert`, `core_type`, `initializer`, `mdtuple_elem`, `metadata_line`, `metadata_operand`, `modifier_text`, `slot_type_of_items`, `value`, `value_info`
- **Caught by**: `main`. It writes `error: reason` to standard error and returns the exit code 1 (`EXIT_INPUT_ERROR`)

#### `kids(node) -> list`

- **Role**: Returns the list of the children of an element that are elements and are not `<unparsed>` (section 3.1)
- **Processing**: Chosen with `isinstance(c.tag, str) and c.tag != "unparsed"`
- **Callers**: 28 functions (`core_type`, `instruction`, `convert` and so on; `child` and the comment functions do not call it)
- **Callees**: none

#### `text(node) -> str`

- **Role**: Returns the text of an element. Returns the empty string when there is no text and when the element is `None`
- **Processing**: `(node.text or "") if node is not None else ""`. `node.text` is only the text before the first child. For an element where replacements follow the text, as in `<module_asm>`, only the assembly string is returned (specification section 3.1)
- **Callers**: 28 functions
- **Callees**: none

#### `child(node, tag)`

- **Role**: Looks at the children of `node` in order and returns the first element whose name is `tag`, or `None` if there is none. It does not build the list of `kids` (the `tag` of a comment node is not a string, so it does not match)
- **Callers**: 20 functions
- **Callees**: none

#### `first_by_tag(items) -> dict`

- **Role**: Builds, from a list of elements `items`, a dictionary from name to the first element of that name
- **Processing**: Scans the list once and puts in only the names not yet there
- **Callers**: `call_like` (to look up `<ret_attrs>`, `<func_type>`, `<inline_asm>`, `<func_name>`, `<args>`, `<bundles>`, `<normal>`, `<unwind>`, `<fallthrough>` and `<indirects>` in one scan)
- **Callees**: none

#### `child_list(items, tag)`

- **Role**: Returns the first element whose name is `tag` from a list of elements `items`. Raises `ReverseError("missing <tag>")` if there is none
- **Processing**: Unlike `child`, it takes a list, not an element. It is used to search a list narrowed by `body_items` and the like
- **Callers**: `constexpr`, `instruction`, `operands_aggregate`, `operands_cast`, `operands_cmp`, `operands_gep`
- **Callees**: `ReverseError`

#### `_without_first(node)`

- **Role**: Makes a copy of an element without its first child element. It is used to remove the `<inrange/>` of an index of `getelementptr` (specification section 9.5) before giving it to `typed_value`
- **Processing**: Makes a new element of the same name and adds each element of `kids(node)[1:]`, deep-copied with `etree.tostring` and `etree.fromstring`. Since `kids` is used, replacement comments and `<unparsed>` are not copied
- **Callers**: `operands_gep`
- **Callees**: `kids`

### 4.2 Types

The XML of types is defined in specification chapter 7. There are two kinds of positions that express a type. In a position that expresses the shape in memory (`alloca`, `load` and so on) a core type element is put directly (specification section 7.7), and elsewhere it is put inside an element such as `<type>` (specification section 7.10). The former is read by `core_type`, the latter by `type_slot` and `slot_type_of`.

#### `type_slot(items: list, i: int) -> tuple[str, int]`

- **Role**: Turns the type element (`<type>`, `<to>` and so on) at position `i` of the list `items` into the string of the type, and returns it with the position after the type
- **Processing**:
    1. If `items[i]` has child elements, the first child element is given to `core_type` as a core type element (`<type><structure>…</structure></type>` and so on). If it has none, the text is the type (`<type>i32</type>`)
    2. The position is advanced by one
    3. If the type is `ptr` and the next element is `<addrspace>`, the type becomes `ptr addrspace(N)` and the position is advanced by one more (specification sections 7.3 and 7.10)
- The element name of `items[i]` is not checked. The caller gives the position of a type
- **Callers**: `_elem_after`, `arg_types`, `call_like`, `constexpr`, `core_type`, `global_line`, `instruction`, `modifier_text`, `operands_aggregate`, `operands_binary`, `operands_cast`, `signature`, `slot_type_of`, `slot_type_of_items`, `structured_attr`, `typed_value`, `uselistorder`, `value_info`
- **Callees**: `core_type`

```xml
<type>ptr</type>
<addrspace>1</addrspace>
```

```llvm
ptr addrspace(1)
```

#### `slot_type_of(node) -> str`

- **Role**: Returns the string of the type from an element that holds a type inside, such as the `<to>` of a cast (specification section 10.2) or the `<result_type>` of `va_arg` (specification section 10.17)
- **Processing**: If there is no child element, the text is returned. If the first child element is `<type>`, the type of `type_slot(items, 0)` is returned. Otherwise that child element is given to `core_type`
- **Callers**: `instruction` (`va_arg`), `operands_cast`
- **Callees**: `core_type`, `type_slot`

#### `slot_type_of_items(items) -> str`

- **Role**: Reads the type from the first `<type>` in a list
- **Processing**: Calls `type_slot` at the position of the first `<type>`. If there is no `<type>`, `ReverseError("no <type>")`
- **Callers**: `pointer` (a vector of pointers, specification section 10.4)
- **Callees**: `type_slot`, `ReverseError`

#### `_array(lens: list[str], elem: str) -> str`

- **Role**: Makes the string of an array type from a list of dimensions and the element type (specification section 7.2)
- **Processing**: Wraps with `[N x type]` for each dimension from the last. `_array(["10", "6"], "double")` gives `[10 x [6 x double]]`
- **Callers**: `core_type`, `value_info`
- **Callees**: none

#### `_lens(node) -> list`

- **Role**: Returns the list of the child elements (`<len>`) of `<len_info>`. An empty list if there is no `<len_info>`
- **Callers**: `core_type`, `instruction` (`alloca`)
- **Callees**: `child`, `kids`

#### `_elem_after(items: list, tag_before: str) -> str`

- **Role**: Reads the element type of an array or a vector
- **Processing**: Calls `type_slot` at the position of the first `<type>` in the list. If there is no `<type>`, `ReverseError("no element type after <tag_before>")`. `tag_before` is used only in the text of the error, and it is not checked that the type comes after `<len_info>` or `<len>`
- **Callers**: `core_type`
- **Callees**: `type_slot`, `ReverseError`

#### `core_type(node, skip_count: bool = False) -> str`

- **Role**: Makes the string of a type from a core type element (specification chapter 7), and from `<target_ext>` (specification section 7.3) and `<function>` (specification chapter 11), which are put inside `<type>`
- **Processing**: Branches on the element name.

| Element | Processing | Example of the result | Specification |
|---|---|---|---|
| `<var>` | `type_slot(items, 0)` | `i32`, `ptr addrspace(1)` | section 7.3 |
| `<array>` | The texts of the `<len>` of `<len_info>` are the list of dimensions, the element type is read with `_elem_after`, and they are wrapped with `_array`. When `skip_count` is true and the first `<len>` has a `type` attribute, that dimension is left out | `[2 x [3 x i32]]` | section 7.2 |
| `<vector>` | The text of `<len>` and the element type. If `<len>` has `vscale="true"`, `vscale x ` is added | `<vscale x 4 x i32>` | section 7.4 |
| `<structure>`, `<packed_structure>` | If the first child element is a `<type>` whose text begins with `%`, the type name is returned. Otherwise the child core type elements are made into strings with `core_type` as the members and wrapped in `{ … }` or `<{ … }>`. With no members, `{}` or `<{}>` | `%struct.P`, `{ i32, i8 }` | sections 7.5 and 5.5 |
| `<target_ext>` | `<name>` is put in quotes, followed by the children of `<type_params>` through `core_type` and the `<int>` of `<int_params>` as text, and wrapped in `target(…)`. If `<int_params>` has no child element, its text is taken as one integer | `target("spirv.Image", i8, 1)` | section 7.3 |
| `<function>` | The return type is read with `type_slot` and the parameter types with `arg_types` | `i32 (ptr, ...)` | chapter 11 |
| Anything else | `ReverseError("not a core-type element: <…>")` | | |

`skip_count` is for `alloca`. The operand of the number of elements of `alloca` goes into the leading `<len type="…">` of `<len_info>` (specification sections 7.2 and 10.3), so it is left out when the allocated type is made.

- **Callers**: `convert` (the members of `<ident_struct>`), `core_type`, `global_line`, `initializer`, `instruction`, `metadata_operand`, `operands_gep`, `slot_type_of`, `type_slot`, `value`, `value_info`
- **Callees**: `_array`, `_elem_after`, `_lens`, `arg_types`, `core_type`, `type_slot`, `ReverseError`

#### `arg_types(args) -> str`

- **Role**: Makes the list of parameter types by joining with `, ` the types of the `<arg>` in `<args>` and `<vararg/>`. It is used for function types (`<function>`) and the explicit function type of a call (`<func_type>`, specification section 10.7)
- **Processing**: `<vararg>` gives `...`; otherwise `type_slot(…, 0)` is called on the list of the children of `<arg>`. If `args` is `None`, the empty string is returned
- **Callers**: `call_like`, `core_type`
- **Callees**: `type_slot`

### 4.3 Values

The XML of values is defined in specification section 9.5, and the XML of initializers in specification section 7.6, chapter 11 and section 11.1.

#### `value(node, slot_type: str | None = None) -> str`

- **Role**: Makes the string of a value from an element that holds a value (`<value>`, `<input>`, `<ptr>`, `<func_name>` and so on)
- **Processing**:
    1. If there is no child element, the text is returned (`%x`, `0`, `zeroinitializer`, `c"…"` and so on)
    2. If `slot_type` is `metadata`, it is left to `metadata_operand` (a value of type `metadata`, specification section 9.5)
    3. Branch on the first child element

| First child element | Result | Specification |
|---|---|---|
| An element of `CONSTEXPR_OPS` | The result of `constexpr` | section 9.5 |
| `<blockaddress>` | `blockaddress(@f, %bb)` (`<func_name>` and `<block_ref>`) | section 9.5 |
| `<dso_local_equivalent>` | `dso_local_equivalent @f` (`<func_name>`) | section 9.5 |
| `<no_cfi>` | `no_cfi @f` (`<name>`) | section 9.5 |
| `<splat>` | `splat (T v)`. The core type element inside is read with `core_type` and `initializer` | section 9.5 |
| A core type element | The result of `initializer`. If there is no value, `ReverseError("aggregate value without contents …")` | sections 9.5 and 7.6 |
| Anything else | `ReverseError("unknown value element …")` | |

For a core type element only the value is returned, without a type. The caller adds the type from the `<type>` of the operand.

- **Callers**: `call_like`, `constexpr`, `global_line`, `initializer`, `instruction`, `modifier_text`, `operands_aggregate`, `operands_binary`, `operands_cast`, `pointer`, `typed_value`, `uselistorder`, `value_info`
- **Callees**: `constexpr`, `core_type`, `initializer`, `metadata_operand`, `ReverseError`

#### `metadata_operand(node) -> str`

- **Role**: Makes a string from a value of type `metadata` (specification section 9.5) and from an argument of a debug record (specification section 10.16)
- **Processing**:

| Content | Result |
|---|---|
| Text only | The text (`!3`, `!"…"` and so on) |
| `<DIArgList>` | `!DIArgList(`, then each `<arg>` read with `typed_value` and joined with `, `, then `)` |
| `<DIExpression>` | The result of `md_specialized` |
| A core type element | `type value` (`i32 %n`) with `core_type` and `initializer` |
| Anything else | `ReverseError("unknown metadata operand …")` |

- **Callers**: `instruction` (the elements that begin with `dbg_`), `value`
- **Callees**: `core_type`, `initializer`, `md_specialized`, `typed_value`, `ReverseError`

```xml
<value>
  <DIExpression>
    <value>DW_OP_plus_uconst</value>
    <value>4</value>
  </DIExpression>
</value>
```

```llvm
!DIExpression(DW_OP_plus_uconst, 4)
```

#### `initializer(node) -> str | None`

- **Role**: Makes a string, without a type, from a constant put inside a core type element (the initializer of a global variable, an operand that is an aggregate constant). Returns `None` if there is no constant (specification section 7.6)
- **Processing**:
    1. If there is a `<value>` directly under it, the result of `value` is returned (`zeroinitializer` and constant expressions come here too)
    2. Branch on the element name

| Element | Processing |
|---|---|
| `<var>` | `None` (the value has been read in 1) |
| `<array>` | If there is a `<value_info>`, `[` the result of `value_info` `]`; otherwise `None` |
| `<vector>` | If there is a `<value_info>`, `<` the result of `value_info` `>`; otherwise `None` |
| `<structure>`, `<packed_structure>` | See below |
| Anything else | `None` |

For a structure, the child core type elements are the members; for each member the type from `core_type` and the value from `initializer` are joined as `type value`, and the whole is wrapped in `{ … }` or `<{ … }>` ("the initializer of a structure" in specification chapter 11). If there are no members, `None` is returned. If there is a member without a value, a named structure (whose first child is a `<type>` beginning with `%`) raises `ReverseError("struct initializer element without value")`, and an unnamed structure returns `None`. This is because the members of an unnamed structure also express the type, and so may have no value, as in an `external` declaration.

- **Callers**: `global_line`, `initializer`, `metadata_operand`, `value`, `value_info`
- **Callees**: `core_type`, `initializer`, `value`, `value_info`, `ReverseError`

```xml
<structure>
  <type>%struct.P</type>
  <var><type>i32</type><value>1</value></var>
  <var><type>double</type><value>2.0</value></var>
</structure>
```

```llvm
{ i32 1, double 2.0 }
```

The type `%struct.P` is made separately by the caller with `core_type` and put in front.

#### `value_info(vi) -> str`

- **Role**: Turns the elements of `<value_info>` (specification section 11.1) into the form `type value, type value, …`. The brackets are added by the caller
- **Processing**: There are two cases, by whether the children include a `<len_info>`.
    - **A level with `<len_info>`** (not the innermost level): the children are read as triples of `<len_info>`, a type, and `<value_info>` or `<value>`. The `<len>` of `<len_info>` are the list of dimensions, the type that follows is read with `type_slot`, and `_array` makes the array type. If the value is a `<value_info>`, it recurses and wraps the result in `[ … ]`; if it is a `<value>`, it is read with `value`. If the first of a triple is not `<len_info>`, or the position of the value is neither `<value_info>` nor `<value>`, `ReverseError("unexpected <…> in <value_info>")`
    - **A level without `<len_info>`** (the innermost level): for each child core type element, `type value` is made with `core_type` and `initializer`. If there is an element for which `initializer` returns `None` (an element without a value), `ReverseError("<value_info> entry <…> without a value")` is raised. A `<value_info>` of `<var>` elements without values gives `error: <value_info> entry <var> without a value` and the exit code 1 (confirmed by running)
- **Callers**: `initializer`, `value_info`
- **Callees**: `_array`, `core_type`, `initializer`, `type_slot`, `value`, `value_info`, `ReverseError`

```xml
<value_info>
  <len_info><len>3</len></len_info>
  <type>i8</type>
  <value>c"ab\00"</value>
  <len_info><len>3</len></len_info>
  <type>i8</type>
  <value>zeroinitializer</value>
</value_info>
```

```llvm
[3 x i8] c"ab\00", [3 x i8] zeroinitializer
```

#### `typed_value(node) -> str`

- **Role**: Turns an element whose children are `<type>`, an optional `<addrspace>`, `<value>` and attributes into the form `type attributes value`. It is used for the arguments of a call (specification section 10.7), the indices of `getelementptr` (specification section 10.6), `<iftrue>` and `<iffalse>` of `select` (specification section 10.11), `<cmp>` and `<new>` of `cmpxchg` (specification section 10.13) and so on
- **Processing**: If the first child is `<type>`, the type is read with `type_slot`. Of the remaining children, `<value>` becomes the value with `value(c, type)`, and the others become attributes with `param_attr`. The type, the attributes and the value, in that order, are joined with spaces, leaving out the empty ones. In the XML the attributes come after `<value>` (specification section 6.4), but in the output they are written before the value, following the order of the IR
- **Callers**: `call_like`, `instruction`, `mdtuple_elem`, `metadata_operand`, `operands_aggregate`, `operands_gep`
- **Callees**: `param_attr`, `type_slot`, `value`

```xml
<arg>
  <type>ptr</type>
  <value>%4</value>
  <nonnull/>
</arg>
```

```llvm
ptr nonnull %4
```

### 4.4 Attributes

#### `structured_attr(node) -> str | None`

- **Role**: Turns back into the form of the IR an attribute whose arguments are decomposed into child elements ("attributes whose arguments are decomposed" in specification section 6.3) and an attribute that takes one type (specification section 6.4). Returns `None` for other elements
- **Processing**:

| Element and condition | Result |
|---|---|
| An element of `TYPE_ATTRS` that has a `<type>` | `name(type)`. The type is read with `type_slot` |
| `<memory>` that has a `<default>` | See below |
| `<nofpclass>` that has child elements | `nofpclass(…)` with the names of the child elements joined with spaces |
| `<allocsize>` that has an `<elem_size>` | `allocsize(N)`, or `allocsize(N,M)` if there is a `<num_elems>` |
| `<vscale_range>` that has a `<min>` | `vscale_range(min,max)`. Both the minimum and the maximum are always written |
| `<allockind>` that has child elements | `allockind("…")` with the names of the child elements joined with `,` |

For `memory`, the XML writes all three locations as specification section 6.3 says, so the locations that are the same as the default kind are left out, as the IR printer does. The default kind is written if it is not `none`, or if the two locations (`argmem`, `inaccessiblemem`) are both the same as the default. After it, the locations that differ from the default are written as `location: kind`.

```xml
<memory>
  <default>read</default>
  <argmem>readwrite</argmem>
  <inaccessiblemem>read</inaccessiblemem>
</memory>
```

```llvm
memory(read, argmem: readwrite)
```

That `memory(none)`, `memory(argmem: read, inaccessiblemem: write)` and `memory(readwrite, argmem: none)` also come back to their original form was confirmed by running.

- **Callers**: `attribute_group`, `param_attr`
- **Callees**: `type_slot`

#### `param_attr(node) -> str`

- **Role**: Turns one element of an attribute of a parameter, a return value or a call argument into the form of the IR (specification sections 6.2 and 6.4)
- **Processing**:
    1. If `structured_attr` returns a string, that is returned
    2. For `<string_attr>`, `"key"` if there is no `<value>`, and `"key"="value"` if there is. The white space at the ends of the key and the value is not removed
    3. If the text is empty, the element name (`noundef` and so on)
    4. For `align`, `align N`
    5. Otherwise `name(value)` (`dereferenceable(4)` and so on)
- **Callers**: `attribute_group`, `param_attrs`, `pointer`, `signature`, `typed_value`
- **Callees**: `structured_attr`

#### `param_attrs(nodes) -> str`

- **Role**: Makes strings from a sequence of attribute elements with `param_attr` and joins them with spaces. It is used for the content of `<ret_attrs>`
- **Callers**: `call_like`, `signature`
- **Callees**: `param_attr`

#### `attr_refs(node) -> str`

- **Role**: Joins with spaces the texts of the `<attribute>` in `<attrs>` (`#0` and so on) (specification section 9.3). The empty string if there is no `<attrs>`
- **Callers**: `call_like`, `global_line`, `signature`
- **Callees**: none (only `child`, `kids` and `text`)

#### `attribute_group(node) -> str`

- **Role**: Makes the line `attributes #N = { … }` from an `<attribute_group>` (specification chapter 13)
- **Processing**: The child elements other than `<id>` are made into strings in order as follows and joined with spaces.
    1. A `<string_attr>`, or an element for which `structured_attr` returns a string, gives the result of `param_attr`
    2. If the text is empty, the element name
    3. For `EQ_VALUED_GROUP_ATTRS` (`align`, `alignstack`), `name=value`
    4. Otherwise `name(value)` (`uwtable(sync)` and so on)
- Specification chapter 13 gives four attributes that the IR printer writes as `name=value` inside an attribute group, `align`, `alignstack`, `dereferenceable` and `dereferenceable_or_null`, but `EQ_VALUED_GROUP_ATTRS` has only the first two. The last two are written as `dereferenceable(N)`. With correct input, however, this difference does not affect the result (section 5.2)
- **Callers**: `convert`
- **Callees**: `param_attr`, `structured_attr`

```xml
<attribute_group>
  <id>#0</id>
  <alignstack>16</alignstack>
  <uwtable>sync</uwtable>
  <vscale_range><min>1</min><max>16</max></vscale_range>
  <string_attr><key>k</key></string_attr>
</attribute_group>
```

```llvm
attributes #0 = { alignstack=16 uwtable(sync) vscale_range(1,16) "k" }
```

### 4.5 The common part of instructions

The common structure of instructions is defined in specification chapter 9.

#### `flag_words(node) -> tuple[list[str], list[str]]`

- **Role**: Takes out of an instruction or constant expression element, in the order of the XML, the words written before the opcode and the flags written after the opcode (specification section 9.2)
- **Processing**: Looks at the child elements in order; the names of the child elements inside `<flag>` and the empty elements of `INSTR_FLAGS` go into the list for after, and the elements of `CALL_PREFIXES` into the list for before
- **Callers**: `constexpr`
- **Callees**: none

#### `body_items(node) -> list`

- **Role**: Returns only those child elements of an instruction that express operands
- **Processing**: Leaves out `FLAG_TAGS`, `ATOMIC_TAGS`, `output`, `attrs` and `metadata`. `<align>`, `<callingconv>` and the like remain
- **Callers**: `constexpr`
- **Callees**: none

#### `pointer(node) -> tuple[str, str]`

- **Role**: From the element of a pointer operand (`<input>` of `load`, `<output>` of `store` and so on, specification section 10.4), returns the string `ptr [addrspace(N)] value` and the value of `<align>`
- **Processing**:
    1. If there is a `<type>`, the type is read with `slot_type_of_items` as a vector of pointers (`<4 x ptr>`). If there is none, it is `ptr addrspace(N)` or `ptr` according to whether there is an `<addrspace>`
    2. Looking at the child elements in order, `<addrspace>` and `<type>` are skipped, `<ptr>` becomes the value with `value(c, type)`, `<align>` becomes the value of the alignment, and the others become attributes with `param_attr`
    3. The string made by joining the type, the attributes and the value with spaces, and the value of the alignment (the empty string if there is none), are returned
- The alignment is appended by the caller after the instruction as `, align N`
- **Callers**: `instruction` (`load`, `store`, `atomicrmw`, `cmpxchg`), `operands_gep`
- **Callees**: `param_attr`, `slot_type_of_items`, `value`

#### `metadata_attachments(node, sep: str = ", ") -> str`

- **Role**: Turns each `<data>` in `<metadata>` into `name value` and joins them with `sep` (specification section 9.4). The empty string if there is no `<metadata>`
- **Processing**: Joined with the default `, ` for global variables and with `" "` for the signature of a function (for instructions, `instruction` makes the same form itself). This is because the metadata attachments of `define` and `declare` are written separated by spaces in the IR
- **Callers**: `global_line`, `signature`
- **Callees**: none

#### `unwind_text(node) -> str`

- **Role**: Turns the `<unwind>` of `catchswitch` and `cleanupret` (specification section 10.14) into the form of the IR
- **Processing**: The empty string if there is no `<unwind>`, `unwind to caller` if it has `<caller/>`, and otherwise `unwind label content`
- **Callers**: `instruction`
- **Callees**: none

### 4.6 Operands and constant expressions

The functions below that begin with `operands_` take the list `items` narrowed by `body_items` and make the part after the opcode.

#### `operands_binary(items) -> str`

- **Role**: Turns the operands of a binary operation (specification section 10.1) or a comparison into `type value1, value2`
- **Processing**: The leading type is read with `type_slot`, and of the rest the elements whose name begins with `input` (`<input1>`, `<input2>`) are read with `value(c, type)` and joined with `, `
- **Callers**: `instruction`, `operands_cmp`
- **Callees**: `type_slot`, `value`

#### `operands_cast(items) -> tuple[str, str]`

- **Role**: Turns the operands of a cast (specification section 10.2) into the pair `(type value, destination type)`
- **Processing**: The leading type is read with `type_slot`, `<input>` with `value`, and `<to>` with `slot_type_of`
- **Callers**: `constexpr`, `instruction`
- **Callees**: `child_list`, `slot_type_of`, `type_slot`, `value`

#### `operands_gep(items) -> str`

- **Role**: Turns the operands of `getelementptr` (specification sections 10.6 and 9.5) into `type, pointer, index, …`
- **Processing**:
    1. The leading element is read with `core_type` as a core type element (the source element type, specification section 7.7)
    2. `<input>` is read with `pointer`. The value of the alignment is not used
    3. Each `<index>` of `<indices>` is read with `typed_value`. If the first child element is `<inrange/>`, the copy without it made by `_without_first` is read, and `inrange ` is put in front
- **Callers**: `constexpr`, `instruction`
- **Callees**: `_without_first`, `child_list`, `core_type`, `pointer`, `typed_value`

#### `operands_aggregate(items) -> str`

- **Role**: Turns the operands of an aggregate operation (specification section 10.12) into `type value, …`
- **Processing**: The leading type is read with `type_slot`, and `<input>` is read with `value` as the first operand. Of the rest, the elements that begin with `operand` are added with `typed_value` and `<index>` as text, joined with `, `
- **Callers**: `constexpr`, `instruction`
- **Callees**: `child_list`, `type_slot`, `typed_value`, `value`

#### `operands_cmp(items) -> str`

- **Role**: Turns the operands of a comparison instruction (specification section 10.9) into `condition type value1, value2`
- **Processing**: The text of `<cond>` is put in front, and the list without `<cond>` is given to `operands_binary`
- **Callers**: `instruction`
- **Callees**: `child_list`, `operands_binary`

#### `constexpr(node) -> str`

- **Role**: Turns a constant expression element (specification section 9.5) into a constant expression of the IR
- **Processing**: The element name is the opcode, and the head is the opcode followed by the flags of the list for after of `flag_words`. Unlike an instruction, the operands are put in parentheses, and for binary operations and comparisons each operand gets a type (specification section 9.5).

| opcode | Result |
|---|---|
| `getelementptr` | `getelementptr flags (the result of operands_gep)` |
| `icmp`, `fcmp` | `icmp condition (type value1, type value2)` |
| `BINARY_OPS` | `add (type value1, type value2)` |
| `CAST_OPS` | `ptrtoint (type value to type)` |
| `extractelement`, `insertelement`, `shufflevector` | `opcode (the result of operands_aggregate)` |
| Anything else | `ReverseError("unknown constant expression …")` |

`value` gives only the elements of `CONSTEXPR_OPS` to `constexpr`, so those of `BINARY_OPS` and `CAST_OPS` that do not become constant expressions (`fadd`, `zext` and so on) never come here.

- **Callers**: `value`
- **Callees**: `body_items`, `child_list`, `flag_words`, `operands_aggregate`, `operands_cast`, `operands_gep`, `type_slot`, `value`, `ReverseError`

```xml
<value>
  <getelementptr>
    <flag><inbounds/></flag>
    <array>
      <len_info><len>4</len></len_info>
      <type>i32</type>
    </array>
    <input><ptr>@g</ptr></input>
    <indices>
      <index><type>i64</type><value>0</value></index>
      <index><type>i64</type><value>1</value></index>
    </indices>
  </getelementptr>
</value>
```

```llvm
getelementptr inbounds ([4 x i32], ptr @g, i64 0, i64 1)
```

(Confirmed by running.)

### 4.7 Instructions

#### `call_like(node, items) -> str`

- **Role**: Makes the part after the opcode of `call`, `invoke` and `callbr` (specification section 10.7)
- **Processing**: Assembled in the order of the IR printer, `[calling convention] [return attributes] [addrspace(N)] type [(function type)] callee(arguments)` ("the modifiers before the type" in specification section 10.7).
    1. The return type is read with `type_slot(items, 0)`. An `<addrspace>` just after `ptr` is read here as part of the return type
    2. The `<callingconv>` and `<addrspace>` after the return type are taken out. This `<addrspace>` is the address space of the callee
    3. The calling convention, `<ret_attrs>` (`param_attrs`), `addrspace(N)`, the return type, and `(the result of arg_types)` if there is a `<func_type>`, are put in a row
    4. The callee, if there is an `<inline_asm>`, is `asm` followed by the names of the child elements other than `<asm_string>` and `<constraints>` (`sideeffect` and so on), then `"assembly string",` and `"constraint string"`. If there is none, `<func_name>` is read with `value` (a constant expression can be read too)
    5. The children of `<args>` are read, `<vararg>` as `...` and the others with `typed_value`, and put between `(` and `)`
    6. The result of `attr_refs` is appended after a space (specification section 10.7; just after the argument list for `invoke` and `callbr` too)
    7. If there is a `<bundles>`, each `<bundle>` becomes `"tag"(argument, …)`, and they are appended wrapped in ` [ … ]` (the operand bundles of specification section 10.7)
    8. If there is a `<normal>`, ` to label normal-destination unwind label unwind-destination` is appended; if there is a `<fallthrough>`, ` to label fallthrough-destination [label indirect-destination, …]`
- Function attributes written directly after the arguments become `<unparsed>` in the XML (specification section 10.7), so they are not written here (section 1.4)
- **Callers**: `instruction`
- **Callees**: `arg_types`, `attr_refs`, `param_attrs`, `type_slot`, `typed_value`, `value`

```xml
<invoke>
  <output>%i</output>
  <type>i32</type>
  <func_type>
    <args><arg><type>i32</type></arg><vararg/></args>
  </func_type>
  <func_name>@v</func_name>
  <args>
    <arg><type>i32</type><value>%a</value></arg>
  </args>
  <bundles>
    <bundle><tag>deopt</tag><args/></bundle>
  </bundles>
  <normal>%ok</normal>
  <unwind>%lp</unwind>
  <attrs><attribute>#0</attribute></attrs>
  <metadata/>
</invoke>
```

```llvm
  %i = invoke i32 (i32, ...) @v(i32 %a) #0 [ "deopt"() ] to label %ok unwind label %lp
```

(Confirmed by running.)

#### `instruction(node) -> str`

- **Role**: Makes one line of IR (without the indentation) from one instruction element
- **Processing**: Assembled in the order of section 2.5. The child elements are scanned only once and divided into the call prefixes and flags (the same rule as `flag_words`), `<output>`, the list of operands (the same rule as `body_items`), the atomic words (`<syncscope>` gives `syncscope("name")`, an empty ordering element gives its name, `<success>` and `<failure>` give the name of the first child element inside), `<metadata>` and `<attrs>`; the strings of the left-hand side, the head, the atomic words, the metadata attachments (the same form as `metadata_attachments`) and the attribute group references (the same form as `attr_refs`) are made first, and then the operands are made for each opcode as in the following table. "head" in the table is the call prefixes, the opcode and the flags.

| opcode | Form made | Specification |
|---|---|---|
| `BINARY_OPS` | `head type value1, value2` (`operands_binary`) | section 10.1 |
| `CAST_OPS` | `head type value to type` (`operands_cast`) | section 10.2 |
| `alloca` | `head type[, type count][, align N][, addrspace(N)]`. The type is `core_type(…, skip_count=True)`. If the first `<len>` has a `type` attribute, that type and the count, read from `<len>` with `value`, are added (the count may be a constant expression, specification section 7.2) | section 10.3 |
| `load` | `head type, ptr value[ ordering][, align N]`. The type is the core type element, and the pointer is `<input>` read with `pointer` | section 10.4 |
| `store` | `head type value, ptr value[ ordering][, align N]`. The value is `<input>`, and the pointer is `<output>` read with `pointer` | section 10.5 |
| `getelementptr` | `head the result of operands_gep` | section 10.6 |
| `call`, `invoke`, `callbr` | `head the result of call_like` | section 10.7 |
| `ret` | `head type[ value]` | section 10.8 |
| `br` | `head label destination` if there is a `<dest>`, otherwise `head type value, label true, label false` | section 10.8 |
| `switch` | `head type value, label default [type value, label destination …]`. The cases are written on one line separated by spaces | section 10.8 |
| `icmp`, `fcmp` | `head the result of operands_cmp` | section 10.9 |
| `phi` | `head type [ value, label ], …` | section 10.10 |
| `select` | `head type value, type value, type value`. The condition is `<type>` and `<input>`, and the choices are `<iftrue>` and `<iffalse>` read with `typed_value` | section 10.11 |
| `fneg` | `head type value` | section 10.1 |
| `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` | `head the result of operands_aggregate` | section 10.12 |
| `atomicrmw` | `head operation ptr value, type value[ ordering][, align N]`. The operation is `<operation>`, and the value is `<value>` read with `typed_value` | section 10.13 |
| `cmpxchg` | `head ptr value, type value, type value[ ordering][, align N]` | section 10.13 |
| `landingpad` | `head type clause …`. If a `<clause>` has a `<type>`, `kind type value`; if not, `kind` (`cleanup`). The clauses are written on one line separated by spaces | section 10.14 |
| `indirectbr` | `head type value, [label destination, …]` | section 10.8 |
| `va_arg` | `head type value, result type`. The result type is `<result_type>` read with `slot_type_of` | section 10.17 |
| `unreachable` | `head` | section 10.8 |
| `catchswitch` | `head within parent [label destination, …] unwind …` | section 10.14 |
| `catchpad`, `cleanuppad` | `head within parent [argument, …]` | section 10.14 |
| `catchret` | `head from pad to label destination` | section 10.14 |
| `cleanupret` | `head from pad unwind …` | section 10.14 |
| Those that begin with `dbg_` | `#name(argument, …)`. Each child element is read with `metadata_operand`. No left-hand side or metadata attachment is added, and it is returned here | section 10.16 |
| Anything else | The child elements whose name begins with `input` are read with `typed_value`, and `<align>` as `align N`; they are joined with `, ` and put after the head. The ordering is then appended | section 10.15 |

The last row, "anything else", reads the form of the undefined instructions of specification section 10.15, and `fence`, `freeze`, `resume` and so on are handled here (`fence seq_cst`, `freeze i32 %n` and `resume { ptr, i32 } %lpad` were confirmed by running). After each form of the table, the attribute group references (except for call instructions) and the metadata attachments following `, ` are appended, and the left-hand side is put in front before returning.

- The ordering (the atomic words) is appended only for `load`, `store`, `atomicrmw`, `cmpxchg` and the "anything else" branch
- **Callers**: `block_lines`
- **Callees**: `_lens`, `call_like`, `child_list`, `core_type`, `metadata_operand`, `operands_aggregate`, `operands_binary`, `operands_cast`, `operands_cmp`, `operands_gep`, `pointer`, `slot_type_of`, `type_slot`, `typed_value`, `unwind_text`, `value`

```xml
<alloca>
  <output>%a</output>
  <array>
    <len_info>
      <len type="i32" dynamic="true">%n</len>
      <len>3</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <metadata/>
</alloca>
```

```llvm
  %a = alloca [3 x i32], i32 %n, align 4
```

(Confirmed by running.)

### 4.8 Functions

#### `signature(node, is_define: bool) -> str`

- **Role**: Makes, from `<define>` (specification section 6.2) and `<declare>` (specification chapter 12), the signature without the word `define` or `declare` and without `{`
- **Processing**:
    1. The return type is read with `type_slot(items, 0)`
    2. Looking at the child elements in order, the modifiers are divided into four lists (specification section 6.3). `type` `ret_attrs` `func_name` `args` `attrs` `metadata` `block` `uselistorders` `Function_Attrs` are skipped. An `<addrspace>` that comes before the end of the return type (part of the return type `ptr addrspace(N)`) is skipped too

    | Element | List | Form written |
    |---|---|---|
    | `PRE_MODIFIERS` | before the type | The element name. Only `<callingconv>` gives its text (`fastcc` and so on) |
    | `ADDR_MODIFIERS` | just after the parameters | The element name. `<addrspace>` gives `addrspace(N)` |
    | `TRAIL_MODIFIERS` | after `#N` | The result of `modifier_text` |
    | Anything else | function attributes | `name(value)` if there is text, otherwise the element name |

    3. The parameters are made. For each `<arg>` the type is read with `type_slot`, the text of `<value>` is the parameter name, and the other children become attributes with `param_attr`, giving `type attributes name`. `<vararg>` gives `...` (specification section 6.4)
    4. The following are put in this order and joined with spaces: the metadata attachments for `declare`, the modifiers before the type, `<ret_attrs>`, the return type, `function-name(parameters)`, the modifiers just after the parameters, the function attributes, `#N`, the modifiers after `#N`, and the metadata attachments for `define`
- The position of the metadata attachments differs between `define` and `declare` because, as specification section 6.3 says, the position in the output of the IR printer differs. The form `declare !dbg !0 dso_local i32 @k(i32 signext) local_unnamed_addr` was confirmed by running
- The list of "function attributes" is empty as far as the specification goes, because specification section 6.3 does not make function attributes written directly into elements but into `<unparsed>`. This branch also writes, as an attribute, an element that is not in the specification if one comes (section 5.3)
- The modifiers are written in the order of the XML and are not reordered into the order of `TRAIL_MODIFIERS` (section 5.2)
- **Callers**: `convert`
- **Callees**: `attr_refs`, `metadata_attachments`, `modifier_text`, `param_attr`, `param_attrs`, `type_slot`

#### `modifier_text(c) -> str`

- **Role**: Turns one modifier after `#N` of a function (specification section 6.3) into the form of the IR
- **Processing**:

| Element | Result |
|---|---|
| `<section>`, `<partition>`, `<gc>` | `name "text"`. The white space of the text is not removed |
| `<comdat>` | `comdat($name)` if there is text, otherwise `comdat` |
| `<align>` | `align N` |
| `<prefix>`, `<prologue>`, `<personality>` | `name type value`. The type is read with `type_slot`, and the value is `<value>` read with `value` (aggregate constants and constant expressions can be read too) |
| Anything else | `ReverseError("unknown modifier …")` |

- **Callers**: `signature`
- **Callees**: `type_slot`, `value`, `ReverseError`

#### `block_lines(block) -> list[str]`

- **Role**: Makes, from a `<block>` (specification chapter 8), the list of the label line and the lines of the instructions
- **Processing**:
    1. If `<label>` has a `<name>`, the line `name:` is made, and the replacements just after `<label>` are the comment at the end of the line (`; preds = …` and so on, specification chapter 8). If `<label/>` is empty, no label line is written
    2. The children of `<body>` are looked at in order. A replacement becomes an indented comment-only line with `cmt`, and `<unparsed>` is skipped. An instruction element becomes a line with `instruction`, with the result of `lead_comments` before it and the result of `trail_comments` after it, and is given to `emit` with an indentation of 2 spaces
- If there is no `<body>`, `None` is iterated, which gives a `TypeError` and the exit code 1
- **Callers**: `convert`
- **Callees**: `cmt`, `comments_after`, `emit`, `instruction`, `lead_comments`, `trail_comments`

#### `uselistorder(node) -> str`

- **Role**: Makes a line from `<uselistorder>` and `<uselistorder_bb>` (specification section 6.5)
- **Processing**: The texts of the `<index>` of `<indices>` are joined with `, `. For `<uselistorder_bb>` the line is `uselistorder_bb function, block, { numbers }`; otherwise the type is read with `type_slot` and the value with `value`, giving `uselistorder type value, { numbers }`. Since it is read with `value`, a constant expression element inside `<value>` (specification sections 6.5 and 9.5) also comes back as a constant expression
- **Callers**: `convert` (both inside a function and at module level)
- **Callees**: `type_slot`, `value`

### 4.9 Global variables

#### `global_line(node) -> str`

- **Role**: Makes, from a `<global>` (specification chapter 11), the line of a global variable, an `alias` or an `ifunc`
- **Processing**: `<name>` and `<kind>` are read, and the remaining child elements are divided in order as follows. `<attrs>` and `<metadata>` are read later.

| Child element | Processing |
|---|---|
| A core type element, `<function>` | The body. If `<kind>` is `alias` or `ifunc`, only the type from `core_type`; otherwise the type from `core_type` and the value from `initializer` (if `None`, only the type: the case of a declaration, specification section 7.6) |
| `<aliasee>`, `<resolver>` | `, type value` after the body. If there is no `<type>` (a constant expression), `, value` |
| `<align>` | The trailing item `align N` |
| `<section>`, `<partition>`, `<code_model>` | The trailing item `name "text"` |
| The 4 kinds such as `no_sanitize_address` | The trailing item `name` |
| `<comdat>` | The trailing item `comdat($name)` or `comdat` |
| Anything else | A leading modifier. `name(value)` if there is text (`thread_local(initialexec)`, `addrspace(1)`), otherwise the element name (`dso_local`, `internal` and so on) |

The line is assembled as `name = leading-modifiers kind body`, with the trailing items appended joined by `, `, then `, metadata-attachments`, then a space and `#N`. In the XML the leading modifiers come after the type (specification chapter 11), but here they are moved before the kind. The trailing items are written in the order of the XML.

- **Callers**: `convert`
- **Callees**: `attr_refs`, `core_type`, `initializer`, `metadata_attachments`, `type_slot`, `value`

```xml
<global>
  <name>@t</name>
  <kind>global</kind>
  <array>
    <len_info><len>2</len></len_info>
    <type>i32</type>
    <value_info>…</value_info>
  </array>
  <section>.data.x</section>
  <comdat>$cd</comdat>
  <align>16</align>
  <attrs/>
  <metadata/>
</global>
```

```llvm
@t = global [2 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4]], section ".data.x", comdat($cd), align 16
```

(Confirmed by running. The content of `<value_info>` is omitted.)

### 4.10 Metadata

#### `md_specialized(node) -> str`

- **Role**: Turns a specialized node element (`<DISubprogram>`, `<DIExpression>` and so on, specification section 14.2) into `!name(…)`
- **Processing**: If the element name is in `POSITIONAL_MD_NODES` (`DIExpression`, `DIArgList`), the `<value>` children are positional arguments, as text. Its other children, and all children of other nodes, become `key: text`. As specification section 14.2 says, the `<value>` of `DIEnumerator` is written with its key, as in `value: 0`
- **Callers**: `mdtuple_elem`, `metadata_line`, `metadata_operand`
- **Callees**: none

#### `mdtuple_elem(node) -> str`

- **Role**: Makes a string from an `<elem>` of `<mdtuple>` (specification section 14.2)
- **Processing**: If there is no child element, the text (`!N`, `!"…"`, `null`). If the first child is `<type>`, `typed_value` (`i32 7`). If it is `<DIExpression>`, `md_specialized`. Otherwise `ReverseError("unknown <elem> content …")`
- **Callers**: `metadata_line`
- **Callees**: `md_specialized`, `typed_value`, `ReverseError`

#### `metadata_line(node) -> str`

- **Role**: Makes a line from `<named_metadata>` (specification section 14.1) and `<metadata_def>` (specification section 14.2)
- **Processing**:
    - `<named_metadata>`: `name = !{`, each `<node>` joined with `, `, then `}`. If there is no `<nodes>`, `ReverseError("<named_metadata> name without <nodes>")` (the value of a named metadata is always `!{...}`; specification section 14.1)
    - `<metadata_def>`: The right-hand side is made from the first child other than `<name>`. For `<mdtuple>`, `!{`, each `<elem>` read with `mdtuple_elem` and joined with `, `, then `}`; for `<value>`, the text; otherwise `md_specialized`. If there is a `storage` attribute (`distinct`), it is put before the right-hand side. If there is no child for the right-hand side, `ReverseError("empty metadata definition …")`
- **Callers**: `convert`
- **Callees**: `md_specialized`, `mdtuple_elem`, `ReverseError`

```xml
<metadata_def>
  <name>!0</name>
  <mdtuple>
    <elem><type>i32</type><value>7</value></elem>
    <elem>!"Dwarf Version"</elem>
    <elem><type>i32</type><value>5</value></elem>
  </mdtuple>
</metadata_def>
```

```llvm
!0 = !{i32 7, !"Dwarf Version", i32 5}
```

(Confirmed by running.)

### 4.11 Comments

The handling of comments as a whole is described in section 2.4.

#### `ctext(c) -> str`

- **Role**: Returns, from a replacement comment node, the string of the IR comment that was put away
- **Processing**: `_CTEXT[int(c.text)]`. The XML comments that were in the input XML to begin with are removed first by `_comments_to_placeholders`, so every comment node that comes here is a replacement
- **Callers**: `cmt`, `comments_after`, `convert`, `lead_comments`, `trail_comments`
- **Callees**: none

#### `_comments_to_placeholders(root) -> None`

- **Role**: Turns every `<comment>` element in the tree into a replacement comment node (section 3.3)
- **Processing**:
    1. `_CTEXT` is emptied
    2. All the XML comment nodes in the input (`root.iter(etree.Comment)`) are removed. Those without a parent (outside the root) are skipped. The `tail` (the text after it) of a removed node is added to the `tail` of the previous sibling, or to the `text` of the parent if there is no previous sibling, so that no text of the XML is lost
    3. The list of `root.iter("comment")` is made first and then processed in order. The string of each `<comment>` (with ` attribute-value ;` put in front if there is a `line` attribute) is added to `_CTEXT`, an `etree.Comment` whose content is its index is made, the `tail` (the text after it) of the original element is copied, and it takes the place of the original element in the parent
- **Callers**: `convert`
- **Callees**: none

#### `lead_comments(node) -> list[str]`

- **Role**: Returns the strings of the replacements that come before the first child element of an element. They are the comment-only lines in the middle of an instruction over several lines (specification section 3.1)
- **Processing**: Looks at the children from the first, gathers the comment nodes, and stops at the first element
- **Callers**: `block_lines`
- **Callees**: `ctext`

#### `trail_comments(node) -> list[str]`

- **Role**: Returns, in their original order, the strings of the replacements that come after the last child element of an element. They are the comments at the end of the line of that element (specification section 3.1). For an element without child elements (`<module_asm>`, `<header>`), all the replacements are returned
- **Processing**: Looks at the children from the last, gathers the comment nodes, stops at the first element, and returns them in restored order
- **Callers**: `block_lines`, `convert`
- **Callees**: `ctext`

#### `comments_after(anchor) -> list[str]`

- **Role**: Returns the strings of the replacements that follow an element as its next siblings. It is used to read the comments just after `<label>`, `<metadata>` and `<Function_Attrs>` (the table of specification section 3.1)
- **Processing**: Follows the siblings with `getnext()` and gathers them until one is not a comment node
- **Callers**: `block_lines`, `convert`
- **Callees**: `ctext`

#### `close_cmts_nodes(anchor) -> list`

- **Role**: Returns the replacement comment nodes themselves, over the same range as `comments_after`
- **Processing**: When `convert` looks at the children of a `<define>`, it is used to find which nodes belong to the comments of the `}` line (after `<Function_Attrs>`), so that they are not written a second time as comment-only lines
- **Callers**: `convert`
- **Callees**: none

#### `cmt(node, lines: list[str], indent: str = "") -> bool`

- **Role**: If one child is the replacement of a comment-only line, adds the line `;string` to `lines` and returns true
- **Processing**: For a comment node, adds `indentation;string` and returns `True`. Otherwise it returns `True` if the child is not an element (a processing instruction and so on) and `False` if it is an element. The caller goes on to the next child if the result is true
- **Callers**: `block_lines`, `convert`
- **Callees**: `ctext`

#### `emit(lines: list[str], code: str, trailing: list[str], indent: str = "", lead: list[str] | None = None) -> None`

- **Role**: Adds a line of code to `lines`, together with the comment-only lines before it and the comments at the end of the line
- **Processing**: Each string of `lead` is added as a line `indentation;string`. Then, if there is a `trailing`, the first gives `indentation code ;string` and the rest are added as lines `indentation;string`. If there is none, `indentation code` is added (in these forms there is no space between the indentation and the code)
- **Callers**: `block_lines`, `convert`
- **Callees**: none

### 4.12 The module

#### `convert(root) -> tuple[str, int]`

- **Role**: Makes the whole text of the `.ll` from the root element `<LLVM-IRML>` and returns it with the number of element-level `<unparsed>`
- **Processing**: It proceeds by the stages of section 2.1. The processing for each child of the root is as follows (see the table of section 2.3).
    - **A replacement**: made into a comment-only line with `cmt`
    - **`<header>`** (specification chapter 4): If there is a `ModuleID` attribute, the line `; ModuleID = 'value'` is written. If there is a `source_filename` attribute, `source_filename = "value"` is made, and then the attributes that begin with `target_`, in the order of the attributes, as `target name = "value"`. The comments inside `<header>` obtained with `trail_comments` are divided by line using the ` attribute-name ;` in front, and together with `before_header` are attached after and before the matching line with `emit`. Comments that matched no line are written as comment-only lines after the header lines. Last, an empty line is written
    - **`<module_asms>`** (specification chapter 15): for each `<module_asm>`, `module asm "text"` is written with `trail_comments` attached
    - **`<comdats>`** (specification chapter 16): for each `<comdat>`, `name = comdat kind` is written
    - **`<ident_struct>`, `<ident_packed_struct>`** (specification chapter 5): if there is an `<opaque>`, `name = type opaque`; if not, the children of `<members>` are read with `core_type`, and `name = type body` is written with `{ … }` or `<{ … }>` (`{}` or `<{}>` if there are no members)
    - **`<define>`** (specification section 6.2): An empty line is written, and then the line of `define `, `signature(node, True)` and ` {`, with the comments just after `<metadata>` attached at the end. Then the children are looked at in order. Comments before `<metadata>` are dropped without being written. Of the comments after `<metadata>`, as many as were attached to the header line are skipped, those after `<Function_Attrs>` (decided with `close_cmts_nodes`) are skipped too, and the rest become indented comment-only lines. For a `<block>` the lines of `block_lines` are added, and for `<uselistorders>` a line of `uselistorder` is written with indentation for each child. Last, the `}` line is written with the comments after `<Function_Attrs>` attached, and an empty line is written. The `description` attribute of `<Function_Attrs>` is not read
    - **`<globals>`, `<declarations>`, `<attribute_groups>`, `<metadata_defs>`, `<uselistorders>`**: for each child a line is made with `global_line`, `declare ` and `signature(d, False)`, `attribute_group`, `metadata_line` and `uselistorder` respectively, and written with `trail_comments` attached
    - **`<unparsed>`, `<summary>`** (specification section 18.1, chapter 17): the text of `<line>` is written as one line as it is, without removing the white space at its ends either
    - **Anything else**: `ReverseError("unknown top-level element …")`
    
    Last, those of `root.iter("unparsed")` whose parent is not the root are counted.
- **Callers**: `main`
- **Callees**: `_comments_to_placeholders`, `attribute_group`, `block_lines`, `close_cmts_nodes`, `cmt`, `comments_after`, `core_type`, `ctext`, `emit`, `global_line`, `metadata_line`, `signature`, `trail_comments`, `uselistorder`, `ReverseError`

An example of the comments of the header follows.

```xml
<comment line="source_filename"> first</comment>
<comment line="target_datalayout"> about datalayout</comment>
<header source_filename="a.c" target_datalayout="e-m:e-i64:64-n8:16:32:64-S128">
  <comment line="source_filename"> comment A</comment>
  <comment line="target_datalayout"> comment B</comment>
</header>
```

```llvm
; first
source_filename = "a.c" ; comment A
; about datalayout
target datalayout = "e-m:e-i64:64-n8:16:32:64-S128" ; comment B

```

(Confirmed by running. The last empty line is the empty line after `<header>`.)

### 4.13 The command line

A wrong argument is reported by `argparse`:

```
$ python3 xml2llvmir.py
usage: xml2llvmir.py [-h] [-o OUTPUT] input
xml2llvmir.py: error: the following arguments are required: input
```

(The exit code is the default 2 of `argparse`. Confirmed by running.)

#### `output_path(input_path, output, ext)`

- **Role**: Decides the path to write to (section 1.2). The same rule as the function of the same name in `llvmir2xml.py`
- **Processing**: `None` (standard output) for `-o -`, or when there is no `-o` and the input is `-`. If there is a `-o`, that path as it is. Otherwise the path of the input with its extension replaced by `ext` (`.ll`). If that already exists and is the same file as the input, `ValueError`
- **Callers**: `main`

#### `main(argv=None) -> int`

- **Role**: The entry point of the command line. Returns the exit code
- **Processing**:
    1. `input` and `-o`/`--output` are parsed with `argparse.ArgumentParser` (section 1.2). If something is wrong, `argparse` ends with the exit code 2
    2. Inside the outer `try`, an inner `try` reads the XML with `etree.parse(...)` (`sys.stdin.buffer` if `args.input` is `-`, otherwise the path) and gives the root element to `convert`. The inner `try` catches `ReverseError`, `etree.XMLSyntaxError`, `IndexError`, `AttributeError` and `TypeError`, writes `error: reason` to standard error, and returns `EXIT_INPUT_ERROR` (1)
    3. The output is written in UTF-8 to the path that `output_path(args.input, args.output, ".ll")` returns. If it is `None` (`-o -`, or the input is `-` without `-o`), standard output is written. The default path is the input with its extension replaced by `.ll`, and if that is the input itself, `ValueError` (the exit code 2 by the path of 4)
    4. Any other `Exception` raised during 2 and 3 (an `OSError` for an input file that cannot be opened, an `OSError` for an output that cannot be written, an internal exception other than the five above) is caught by the outer `try`, which writes `error: name of the exception type: reason` to standard error and returns `EXIT_OTHER_ERROR` (2)
    5. If the number of `<unparsed>` is not 0, a warning is written to standard error and `EXIT_UNRESTORED` (3) is returned; if it is 0, `EXIT_OK` (0)
- The `raise SystemExit(main())` at the end of the module makes this value the exit code when the file is run as a script
- **Callers**: none (when run as a script)
- **Callees**: `convert`

---

## 5. What is not supported, and limits

This chapter gives only what was confirmed by reading the code or by running.

### 5.1 What is not restored

- **An element-level `<unparsed>`**: its content is not written (section 1.4). Attributes written directly on a `<define>` or `<global>`, function attributes written directly after the arguments of a call (specification sections 6.3 and 10.7, chapter 11) and so on are of this kind, and are lost from the IR of the output. `@g = global i32 7, align 4 "key"="value"` becomes `@g = global i32 7, align 4`, and `call i32 @f(i32 %2) nounwind` becomes `call i32 @f(i32 %2)` (confirmed by running). The exit code is 3
- **The `; Function Attrs:` comment**: the `description` attribute of `<Function_Attrs>` is not read, so the line of this comment is not written (confirmed by running). This comment has nothing to do with the meaning of the IR (specification section 6.1)
- **The original empty lines**: they are not kept in the XML and so are not brought back. Empty lines are written by the rules of section 2.6
- **Comments before `<metadata>` inside a `<define>`**: dropped without being written. Whether `llvmir2xml.py` ever puts a `<comment>` in this position has not been confirmed
- **Comments between the child elements of an instruction element**: `lead_comments` reads only before the first child element and `trail_comments` only after the last child element, so a replacement between them is not written. In the placement of specification section 3.1, comments inside an instruction are put only in these 2 places

### 5.2 What is restored in a different form

The following have the same meaning, but their text can differ from the original `.ll`.

- **Instructions over several lines**: the table of `switch`, the clauses of `landingpad` and the `to label …` of `invoke` are written on one line. There is 1 space between cases, as in `switch i32 %3, label %4 [i32 0, label %4]` (confirmed by running)
- **Comments inside an instruction over several lines**: a comment-only line in the middle moves before the line of the instruction. Of the comments at the ends of the lines, the first goes to the end of the instruction made into one line, and the rest become comment-only lines from the next line (section 2.4)
- **A comment-only line between the header of `define` and the first block**: it cannot be told apart in the XML, so it is treated as a comment at the end of the header line (section 2.4). When the header line has no comment at its end, the first comment-only line is attached to the end of the header line. `; only line` on the line after `define void @f() {` becomes `define void @f() { ; only line` (confirmed by running)
- **White space and indentation**: the white space before a comment at the end of a label line becomes 1 space (`entry:                 ; a label note` becomes `entry: ; a label note`). A comment-only line inside a function gets an indentation of 2 spaces (a comment-only line just before `}` too). Both confirmed by running
- **The order of the header lines**: the `source_filename` line and then the lines of the attributes that begin with `target_`; the `target` lines are written in the order of the attributes of the XML
- **The order of the modifiers and of the trailing items**: both the modifiers of a function and the trailing items of a global variable are written in the order of the XML. They are not reordered into the order of `TRAIL_MODIFIERS` or the order of `printGlobal` of specification chapter 11. The output of `llvmir2xml.py` keeps the order of the IR (specification section 6.3), so if the original IR was written in the right order, the output is in the right order too. In fact, when a `.ll` with `personality` written before `align` was taken through a round trip, it was written in the same order and `llvm-as` reported the same error as for the original (confirmed by running)
- **`dereferenceable` inside an attribute group**: written as `dereferenceable(N)` and `dereferenceable_or_null(N)`. Specification chapter 13 says that the IR printer writes `dereferenceable=N` inside an attribute group. However, `llvm-as` 18.1.3 treats both `dereferenceable=8` (`expected '('`) and `dereferenceable(8)` (`this attribute does not apply to functions`) inside an attribute group as errors (confirmed by running). So for an XML made from an input that `llvm-as` accepts, this difference does not affect the result
- **Strings**: escapes (`\00` and so on) are written as they are written in the XML. The forms that `llvmir2xml.py` rewrote under specification section 18.6 (adding or removing quotes and so on) come out in the rewritten form

### 5.3 Checking of the XML

The reverse converter does not check whether the input follows the rules of LLVM-IRML. It does not check with the schema (specification chapter 22) either. For an XML that does not follow the rules, it may write a wrong IR without an error.

- An unknown element inside a `<global>` or a `<define>` is written as a modifier or a function attribute. Putting `<bogus/>` in a `<global>` gave `@g = bogus global i32`, with the exit code 0 (confirmed by running)
- `initializer`, when only some of the members of an unnamed structure have no value, leaves out the initializer without an error (section 4.3)

### 5.4 Error handling

- The boundary between the exit codes 1 and 2 is decided by the type of the exception (section 1.3). `IndexError`, `AttributeError` and `TypeError` give 1, as caused by an XML of an unexpected shape. However, these exceptions can also be raised by an error of the reverse converter itself, and when the result is 1, whether the cause is in the input or in the reverse converter cannot be told from the exit code. Conversely, if an XML of an unexpected shape causes an exception other than the five above (`KeyError`, `ValueError` and so on), the result is 2. Whether such an XML actually exists has not been confirmed
- `tests/roundtrip.py` treats the cases where the exit code of the reverse conversion is 1 or 2, and where no output file was made, as an error of the reverse conversion (`rev-error`) (confirmed in the code of `roundtrip.py`). With the exit code 3, the `.ll` that was written is compared as it is
- Even if the input XML has XML comments (`<!-- … -->`), they are removed silently and the conversion goes on. When an XML with XML comments directly under the root and inside `<globals>`, and also with `<comment>` elements, was converted, the XML comments did not appear in the output, the `<comment>` elements were written as IR comments, and the exit code was 0 (confirmed by running)

### 5.5 Other

- **The store**: `_CTEXT` is a global variable of the module and is emptied each time `convert` is called. So if two `convert` are run at the same time in one process (with threads and so on), they destroy each other's store. It is not a problem when the command is run once from the command line
- **Changes to the input tree**: `convert` rewrites the tree it receives (the replacement of `<comment>`, the removal of the comments before `<header>`). If the same tree is given to `convert` twice, the second time takes the replacements made the first time for XML comments that were in the input and removes them, so the output has lost all the IR comments. There is neither an error nor a warning (confirmed by calling `convert` directly twice from Python; only the comment lines of the `<line>` of `<summary>` remained). When it is used as a library, the XML has to be read again for each call
