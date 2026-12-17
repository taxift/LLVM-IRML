# The implementation of llvmir2xml.py

- Described: `llvmir2xml.py` (the converter from the textual IR of LLVM 18.1 to LLVM-IRML)
- Corresponding specification: `LLVM-IRML-spec.md` (version `18.1_irml4`)
- Position of this document: it describes the file layout of the converter, the flow of the processing, the data structures, and the role and processing of every function. Whereas the specification defines "what is output", this document describes "how it is output"

This document describes the flow of the processing of the converter `llvmir2xml.py`, and the role and processing of each function. Everything in it was confirmed by reading the code, and the examples of IR and XML in this document are, unless noted, actual output of the converter (the XML is sometimes shown with its indentation reduced). In this document, "specification section N" means a section of `LLVM-IRML-spec.md`. The location of a function is given not by line numbers, which change, but by the separator headings in the file (`# lexical helpers` and so on).



## Contents

- [1. Overview](#1-overview)
    - [1.1 Purpose](#11-purpose)
    - [1.2 Usage from the command line](#12-usage-from-the-command-line)
    - [1.3 Exit codes](#13-exit-codes)
    - [1.4 Usage as a library](#14-usage-as-a-library)
    - [1.5 Layout of the file](#15-layout-of-the-file)
- [2. The overall flow of the processing](#2-the-overall-flow-of-the-processing)
    - [2.1 Stages of the processing](#21-stages-of-the-processing)
    - [2.2 Arranging the lines of the input](#22-arranging-the-lines-of-the-input)
    - [2.3 Reading only once, and type names before their definition](#23-reading-only-once-and-type-names-before-their-definition)
    - [2.4 The main loop: dispatch of lines](#24-the-main-loop-dispatch-of-lines)
    - [2.5 Function bodies and instructions](#25-function-bodies-and-instructions)
    - [2.6 Describing types and values](#26-describing-types-and-values)
    - [2.7 Placement of comments](#27-placement-of-comments)
    - [2.8 The check of the remainder](#28-the-check-of-the-remainder)
    - [2.9 Post-processing and output](#29-post-processing-and-output)
    - [2.10 The call tree](#210-the-call-tree)
- [3. Main data structures](#3-main-data-structures)
    - [3.1 `TypeTable`](#31-typetable)
    - [3.2 `WrittenInt`](#32-writtenint)
    - [3.3 `IRMLError`](#33-irmlerror)
    - [3.4 `Instruction`](#34-instruction)
    - [3.5 `IMPLIED_ATTR` and "implicitly consumed text"](#35-implied_attr-and-implicitly-consumed-text)
    - [3.6 The module variables `_TABLE`, `_LINES`, `_WRITTEN`, `_CTX`, `_NORMALIZED_COUNT`, `_UNPARSED`, `_HANDLERS`, `_TAGS`, `_PIECE_TOKENS`](#36-the-module-variables-_table-_lines-_written-_ctx-_normalized_count-_unparsed-_handlers-_tags-_piece_tokens)
    - [3.7 Tables of keyword constants](#37-tables-of-keyword-constants)
    - [3.8 Lexical helpers and character sets](#38-lexical-helpers-and-character-sets)
- [4. Description of each function](#4-description-of-each-function)
    - [4.1 lexical helpers](#41-lexical-helpers)
    - [4.2 named-type resolution](#42-named-type-resolution)
    - [4.3 XML helpers](#43-xml-helpers)
    - [4.4 attributes whose argument is decomposed](#44-attributes-whose-argument-is-decomposed)
    - [4.5 values: aggregate constants and constant expressions in a value slot](#45-values-aggregate-constants-and-constant-expressions-in-a-value-slot)
    - [4.6 instruction parsing](#46-instruction-parsing)
    - [4.7 residual check: surface source text the converter did not consume](#47-residual-check-surface-source-text-the-converter-did-not-consume)
    - [4.8 function / module level](#48-function--module-level)
    - [4.9 normalization of metadata spacing](#49-normalization-of-metadata-spacing)
    - [4.10 Parsing by tokens (token parser)](#410-parsing-by-tokens-token-parser)
- [5. What the implementation (`llvmir2xml.py`) does not support](#5-what-the-implementation-llvmir2xmlpy-does-not-support)
- [6. Notes for maintenance](#6-notes-for-maintenance)

---

## 1. Overview

### 1.1 Purpose

`llvmir2xml.py` is the converter that converts the textual IR of LLVM 18.1 (`.ll`) into LLVM-IRML. It is written in Python alone and uses neither the LLVM libraries nor llvmlite. The only external library is `lxml` (`from lxml import etree`), which builds the XML tree. From the standard library it uses `argparse`, `os`, `sys` and `itertools.islice` (`re` is not used).

The conversion reads the `.ll` once from the beginning and cuts the lines into statements (section 2.2); the instructions of function bodies and the definitions of metadata are handled by a parser (section 4.10) that divides a statement into a sequence of tokens (`tokenize`: `str.replace` and `str.split`; section 4.10.3) and reads it from the beginning, and the other lines are told apart with the methods of `str` and the matching of brackets (regular expressions are not used; section 3.8). No syntax tree is kept, and the XML elements are made while reading. A statement all of whose tokens were read is its own check, and for the other statements it is confirmed just after the conversion, by matching strings, that the XML output corresponds to every part of the input (the check of the remainder, section 2.8). A part without a correspondence stays in the output as `<unparsed>` (specification chapter 18).

### 1.2 Usage from the command line

The arguments that `main` accepts with `argparse.ArgumentParser` are as follows.

| Argument | Meaning |
|---|---|
| `input` (positional, required) | The path of the input `.ll`. With `-`, standard input is read |
| `-o`, `--output` | The path to write to. When omitted, the output goes to the path of the input with its extension replaced by `.xml` (`a/b.ll` → `a/b.xml`; if there is no extension it is appended). With `-`, or when the input is standard input (`-`) and this is omitted, standard output is written. If the path used when omitted would be the input itself, it is an error with the exit code 2 (`output_path`) |
| `--compact` | Output without indentation (`pretty=False` of `xml_to_string`) |
| `--allow-unparse` | Even if there is an `<unparsed>`, it is not reported, the XML with `<unparsed>` is output, and the exit code 0 is returned. Without it, if there is even one `<unparsed>`, no XML is output, the list is written to standard error, and the exit code 3 is returned |

```
python3 llvmir2xml.py input.ll                      # writes input.xml
python3 llvmir2xml.py input.ll -o output.xml
python3 llvmir2xml.py input.ll -o -                 # writes standard output
cat input.ll | python3 llvmir2xml.py -              # reads standard input, writes standard output
python3 llvmir2xml.py input.ll --allow-unparse -o out.xml
```

Files are read and written as UTF-8 (`open(..., encoding="utf-8")`).

The form of the report of `<unparsed>` is defined by this document (specification section 18.4 defines only that a report is made, and leaves the form to the documents of the implementation). The report has the following form. For a module-level `<unparsed>`, `unparsed: line: the-line` is written for each `<line>`. For an element-level `<unparsed>`, `unparsed: <parent-element-name> name: fragment` is written, with the name of the parent element and the first found of the `<name>`, `<output>` and `<func_name>` of the parent element. Last, `N unparsed fragment(s)` is written. If there is no `<unparsed>` at all, nothing is written.

```llvm
source_filename "a.c"
@a = global i32 0 align 4
define void @f() {
  call void @h() readonly
  ret void
}
attributes #0 = { argmemonly }
```

```
unparsed: line: source_filename "a.c"
unparsed: <global> @a: align 4
unparsed: <call> @h: readonly
unparsed: <attribute_group> : { argmemonly }
4 unparsed fragment(s)
```

The first line is a line that does not become `<header>` because `=` is missing, and is reported in the form `line:` as a module-level `<unparsed>` (specification section 18.1). `<call>` has neither `<name>` nor `<output>`, so `@h` of `<func_name>` is written. `<attribute_group>` has none of the three, so it is empty. The braces of `{ argmemonly }` remain because both `{` and `}` are left unconsumed, and `_clean_span` drops only unbalanced brackets (section 4.7).

### 1.3 Exit codes

The exit codes are expressed by the constants `EXIT_OK` (0), `EXIT_INPUT_ERROR` (1), `EXIT_OTHER_ERROR` (2) and `EXIT_UNPARSED` (3). The specification defines only that the conversion is aborted without outputting an XML for invalid input (specification section 18.5) and for `<unparsed>` (specification section 18.4), and the exit codes and the form of the messages are defined by this document.

| Situation | XML output | Exit code | Place in the code |
|---|---|---|---|
| Converted normally | yes | 0 | the last `return EXIT_OK` of `_run` |
| An error for invalid input (input that specification section 18.5 defines as an error; `IRMLError` is raised) | no (the file of `-o` is not made either) | 1 | `except IRMLError` of `main` |
| Any other error (a wrong command line, an input that cannot be read (no such file, not UTF-8), an output that cannot be written, an internal error of the converter; including the case where the content of an element of the result of the conversion would contain a delimiter outside the exceptions of specification section 3.2 (`IRMLInternalError`)) | no | 2 | the default of `argparse`, `except Exception` of `main` |
| There was an `<unparsed>` (specification section 18.4) | no (yes with `--allow-unparse`) | 3 (0 with `--allow-unparse`) | `if _UNPARSED and not args.allow_unparse:` of `_run` |

The exit code 1 is only for input that specification section 18.5 defines as an error, and a wrong command line gives 2. On an error, the reason, beginning with `error:`, is written to standard error. With the exit code 2, the name of the exception type is written before the reason (`error: FileNotFoundError: ...`).

```
$ python3 llvmir2xml.py input.ll -o out.xml
error: named type %int is not a struct type: %int = type i64
$ python3 llvmir2xml.py nope.ll
error: FileNotFoundError: [Errno 2] No such file or directory: 'nope.ll'
```

For a wrong command line, the usage and `llvmir2xml.py: error: reason` are written to standard error and the program ends with the exit code 2, as is the default of `argparse`. `-h` writes the usage and ends with 0.

`except Exception` of `main` catches only classes derived from `Exception`, so `KeyboardInterrupt` and the like are not caught. Some exceptions raised inside the conversion functions for each instruction are caught by `emit_instruction` before they reach here and turned into `<unparsed>` (`emit_instruction` in section 4.10.6).

### 1.4 Usage as a library

```python
from llvmir2xml import irml_parse_module, xml_to_string
root = irml_parse_module(open("input.ll"))
print(xml_to_string(root))
```

`irml_parse_module(lines)` takes an iterator over the physical lines of a `.ll` (an open file, an `io.StringIO`, a list of lines and so on; each line may include its trailing `\n`), reads it only once from the beginning, and returns the root element `<LLVM-IRML>` as an `lxml.etree._Element`. For invalid input it raises `IRMLError` (specification section 18.5). If the tree would have a delimiter in the content of an element outside the exceptions of specification section 3.2, it raises `IRMLInternalError` without returning the tree (4.8.53). `xml_to_string(root, pretty=True)` returns a string with the XML declaration.

`irml_parse_module` rewrites the module variables `_TABLE`, `_LINES`, `_CTX` and `_UNPARSED`, and rewrites `_WRITTEN` and `_NORMALIZED_COUNT` through `statements`, and `_CTX` through `FunctionBody` (section 3.6). So it is not meant to be called at the same time from several threads of the same process.

### 1.5 Layout of the file

The file is divided by the following separator headings (comments between `# -----` lines). Chapter 4 lists the functions following these separators.

| Heading | Content | This document |
|---|---|---|
| `# lexical helpers` | Handling of strings, brackets and commas, reading of types, cutting out of parameter attributes | section 4.1 |
| `# named-type resolution` | `WrittenInt`, `IRMLError`, `TypeTable`, cutting out the fields of a structure | section 4.2 |
| `# XML helpers` | Generating element names and adding elements | section 4.3 |
| `# attributes whose argument is decomposed (sections 6.3, 6.4, chapter 13)` | Besides making attributes into elements, the description of types (core type elements) and the placement of initializers | section 4.4 |
| `# values: aggregate constants and constant expressions in a value slot` | The description of the position of a value (constant expressions, constants with a keyword, aggregate constants, values of type `metadata`) | section 4.5 |
| `# instruction parsing` | Only `cut_attr_groups` (cutting off the trailing `#N`) | section 4.6 |
| `# residual check: surface source text the converter did not consume` | Besides the check of the remainder, the result of decomposing a constant expression (`Instruction`), the flags, and the conversion functions for each operator of constant expressions (the subheading `# -- constant-expression operators`) | section 4.7 |
| `# function / module level` | The module-level lines such as functions, global variables and metadata | section 4.8 |
| `# token parser for the instructions of a function body (chapter 10)` | The parser by tokens (`Toks`, `h_*`, `emit_instruction`, `metadata_def`). Under this heading there also follow `FunctionBody`, the arranging of lines (`statements`), `irml_parse_module`, the constants of the exit codes, `main` and `_run` (handled in this document as the latter half of section 4.8) | sections 4.10 and 4.8 |

The name of a heading and its content do not always agree. Under `# attributes whose argument is decomposed` there are the functions for describing types, and under `# residual check` there are the parsing of instructions and the conversion functions for each instruction.

The file has 293 top-level functions and classes and methods of classes in total (8 classes, 29 methods, 256 functions). Chapter 4 covers them (the functions of the token parser, `h_*`, and the reading helpers are gathered in the tables of section 4.10).

---

## 2. The overall flow of the processing

### 2.1 Stages of the processing

The processing from `main` to the output of the XML is shown in the order of the calls. `main` parses the arguments and calls `_run`, and `_run` does the reading, the conversion, the writing and the reporting.

1. **Input** (`_run`): Opens the file or standard input and gives the iterator over its lines to `irml_parse_module`. The whole text is not read first
2. **Arranging the lines** (`irml_parse_module` → `statements`): Reads the physical lines in order from the beginning, rebuilds them into logical lines of one statement per line, and normalizes the way names and white space are written to the form of the IR printer. Each statement is given to the main loop (section 2.2). `read_ahead` takes them out 64 lines at a time (section 2.3)
3. **The main loop** (`irml_parse_module`): Dispatches the logical lines one by one by the form of the line to the `emit_*` functions and builds the XML tree. The `.ll` is only read once from the beginning, and no line is looked at twice. For a function definition, the header is given to `emit_signature`, and the lines of the body, up to `}`, are given to `FunctionBody` as they come (sections 2.4 and 2.5). The instructions of function bodies and the definitions of metadata are converted by a parser that reads a sequence of tokens from the beginning (`emit_instruction`, `metadata_def`; section 4.10) (only the forms of metadata definitions that it cannot read are passed to `emit_metadata_value`). For a type name used before its type definition, `TypeTable` renames the elements and makes the checks when the definition comes (section 2.3)
4. **The check of the remainder**: For a statement that the token parser read to the end, having read all the tokens is itself the check, so no check is made. For an instruction for which a word was skipped, left unread or could not be read, and for the other lines (the header of a function definition, global variables and so on), `report_unparsed` (for a header, `unconsumed_spans` and `written_slices`) is called just after the conversion, and the parts of the input not reflected in the output are added as `<unparsed>` (section 2.8). Each `<unparsed>` is recorded in `_UNPARSED` when it is made
5. **Placement of comments**: `<comment>` elements are put with `place_comments` and others just after each line is converted (section 2.7)
6. **Post-processing** (the end of `irml_parse_module`): The check of type names left without a definition, the gathering of the lines of the module summary into `<summary>`, the placement of the comments at the end of the file, and the removal of the XML attribute `irml-implied`, which is for the checks (section 2.9)
7. **Output** (`_run` → `xml_to_string`): If even one `<unparsed>` is recorded and there is no `--allow-unparse`, the `<unparsed>` are listed without writing the XML. Otherwise the XML is made into a string and written

### 2.2 Arranging the lines of the input

`statements(lines)` is a generator that arranges the input into one statement per line, in line with the IR parser of LLVM 18.1 treating a line feed the same as a space (specification section 18.6). It reads the physical lines in order from the beginning and returns `(number, logical line, line as written or None)` one statement at a time. Lines in the form that the IR printer writes are returned as they are. Of the lines read, only the lines of the statement being cut and the next 1 or 2 lines that `continues` looks at are held (the buffers `phys` and `scans`; discarded each time a statement is returned). The processing is in the following order.

1. The nested function `fill(k)` reads physical lines until the `k`-th line is in the buffer. For each line, the trailing `\n` is removed; `escape_xml_invalid` rewrites the control characters that cannot be written in XML 1.0 (`\x00` to `\x1f` except tab, line feed and carriage return) as `\XX` (it is not called for a line for which `str.isprintable` is true, that is, for most lines); and for a line that has a `"` or begins in the middle of a string, `_escape_in_strings` is applied, rewriting control characters such as tabs, and `\x7f`, inside string literals as `\XX`. As in the lexer of LLVM, only `\n` ends a line (lines are not divided at U+0085 or U+2028 as `str.splitlines()` would; the file that `_run` opens has the standard newline handling of Python, so `\r\n` and a lone `\r` become `\n` when read)
2. Each line is divided into code and comment with `_scan` (a line with neither `;` nor `"` is left undivided)
3. While the nested function `continues` is true, the next line is joined. Outside a function, besides conditions such as brackets not being closed or the line ending with `,` or `=`, lines are also joined when the next line begins with `,` `[` `(` `<` `{`, a function attribute word or `#N`, for a definition of a global variable that does not yet have its initializer (or type) (`_global_needs_more`; but only when the next line of code is not the beginning of a module-level statement (`statement_starts`)), and for a line with only a name (`top_level_name_only`) (`statements` in section 4.8). If a line ends in the middle of a string, the lines are joined with `\0A` in between, and otherwise with 1 space. A comment that was in the middle of joined lines is output as a comment-only line before the statement
4. The result of the joining, or a statement of one line, is divided into several statements if needed. A line in which the body follows `define ... {` is divided with `_split_body_text`; a line outside a function with several metadata definitions or definitions of global variables with `_split_metadata_defs`; and a line inside a function with a label and an instruction, or with several instructions, with `label_at_end`, `label_at_start`, `_split_assignments` and `_split_unassigned`
5. Whether it is inside a function (`in_body`) is switched at the `define ... {` line and the `}` line as it goes
6. Before returning, `normalize_line` is applied to each line. `normalize_line` applies `normalize_spacing` (which supplies the white space between tokens, as in `<16x i16>` → `<16 x i16>`, and removes white space where the IR printer puts none, as in `< { i32 } >` → `<{ i32 }>` and `memory ( none )` → `memory( none )`) and `normalize_names` (`%"foo"` → `%foo`, `%a$b` → `%"a$b"` and so on) in this order, and if the line changed, records in `_WRITTEN` the line before the rewriting and the table from positions after the rewriting to positions before it

```llvm
define void @k(ptr %p) { entry: store i32 1, ptr %p, align 4 ret void }
```

This one line becomes the 5 lines `define void @k(ptr %p) {`, `entry:`, `  store i32 1, ptr %p, align 4`, `  ret void` and `}`.

For a logical line that was neither joined nor divided, `statements` returns with it, as the third of the returned tuple, the physical line after steps 1 and 2 and before step 6 (`None` for joined or divided lines). `irml_parse_module` puts into the `<line>` of a module-level `<unparsed>` and the `<line>` of `<summary>` this line, the one before the rewriting of step 6, if there is one (specification section 18.1, chapter 17). If there is none, the logical line after the rewriting goes in.

Apart from this, for a logical line that was changed by the rewriting in step 6, the line before the rewriting (the line after the joining and dividing of steps 3 to 5) and the table of positions are recorded in the module variable `_WRITTEN` with the number of the logical line as the key (section 3.6). `written_slices` of the check of the remainder uses this to put the text before the rewriting into `<unparsed>` (section 2.8, specification section 18.2).

### 2.3 Reading only once, and type names before their definition

The `.ll` is read only once from the beginning. All the lines are not scanned before the main loop, and the following two things are also done inside the main loop. This is so that all the lines are not held in memory (only the lines of the statement being converted and the 64 lines read ahead are held) and no line is scanned twice.

- **The check for typed pointers**: For a line (its code part) that contains `*` (in the IR of LLVM 18.1 `*` appears outside strings and comments only in typed pointers, so lines without `*` are not scanned), `check_typed_pointer` looks for typed pointers (`i8*` and so on) with `typed_pointer_spans`, and if there is even one raises `IRMLError("typed pointer ... is not LLVM 18.1 IR (use ptr): ...")` (specification sections 7.3 and 18.5). It is done for each line of the main loop, the continuation lines of the header of `define`, and each line of a function body. Since all the lines are not looked at first, if there is another error on a line before the typed pointer, the `IRMLError` for that comes first (either way no XML is output)
- **Registration of type definitions**: When a line `%name = type ...` comes, `emit_type_definition` registers it with `TypeTable.add`. A type name may be used before its definition (the IR parser of LLVM allows forward references), so `TypeTable` delays the following two things (section 3.1)
    - A reference to the type name of a packed structure becomes `<packed_structure>` (specification chapter 7). A reference to a type name that has no definition yet is made as `<structure>` and recorded in `TypeTable.pending`, and if a definition `<{ ... }>` comes later, `add` renames that element to `packed_structure` (the name of an lxml element can be rewritten). If no definition comes, it stays `<structure>`
    - The check that matches the initializer of a named structure against the type definition (`_attach_initializer`) is done on the spot if there is a definition, and otherwise is handed to `TypeTable.when_defined` and done when the definition comes. If no definition comes by the end of the module, `TypeTable.finish` makes the check, which gives `IRMLError` because there is no definition (`struct initializer for %T, whose definition is missing or opaque`)

That the check of the remainder regards the type names of `table.defs` as consumed (section 2.8) also applies to the type names defined up to that statement.

If the processing that cuts lines (`statements`) and the processing that makes elements (the main loop) alternate line by line, the whole is about 15 % slower than doing them in batches (0.597 s against 0.516 s for parser_O0_g; because of going back and forth between the two kinds of processing for each line). So `read_ahead` takes 64 lines at a time from `statements` and then gives them to the main loop (0.513 s with 64 lines; the same speed as cutting all the lines first, while holding only 64 lines).

### 2.4 The main loop: dispatch of lines

The main loop reads the logical lines in order from the beginning and dispatches them as follows by the form of the code part. The tests are made from the top, and the first that fits is used.

| Form of the line | Test | Processing | Output to |
|---|---|---|---|
| A comment-only line | The code part is empty | For `; ModuleID = '...'`, the `ModuleID` attribute of `<header>`; for `; Function Attrs: ...`, held as the `description` of the next function; otherwise accumulated in `carry` | (specification section 3.1, chapter 4, section 6.1) |
| `source_filename = "..."`, `target name = "..."` | `header_line` | Made an attribute of `<header>` | `<header>` (specification chapter 4) |
| `^N = ...` | `is_summary_entry` | Accumulated in `summary` as a line | `<summary>` (specification chapter 17) |
| `module asm "..."` | `module_asm_string` | `<module_asm>` | `<module_asms>` (specification chapter 15) |
| `$name = comdat kind` | `comdat_def` | `<comdat>` | `<comdats>` (specification chapter 16) |
| `%name = type ...` | `type_def` | `emit_type_definition` | `<ident_struct>` and so on directly under the root (specification chapter 5) |
| `define ...` | `code.startswith("define")` | Up to `{` goes to `emit_signature` as the header, and each line up to the `}` line goes to `FunctionBody.line` as it comes | `<define>` directly under the root (specification chapter 6) |
| `declare ...` | `code.startswith("declare")` | `emit_signature` | `<declarations>` (specification chapter 12) |
| `uselistorder ...` | `uselistorder_parts` | `emit_uselistorder` | `<uselistorders>` (specification section 6.5) |
| `attributes #N = { ... }` | `attributes_line` | `emit_attribute_group` | `<attribute_groups>` (specification chapter 13) |
| `!...` | `code.startswith("!")` | `<named_metadata>` if named, `metadata_def` if numbered (forms that cannot be read go to `emit_metadata_value`) | `<metadata_defs>` (specification sections 14.1 and 14.2) |
| `@...` | `code.startswith("@")` | `emit_global` | `<globals>` (specification chapter 11) |
| Anything else | | Made a `<line>` as a line | `<unparsed>` (specification section 18.1) |

A section element (`<globals>` and so on) is obtained with the nested function `section(name)`. If the last child of the root is a section element of the same name it is returned, and otherwise a new one is made. With this, items of the same kind go into the same section element while they continue, and a new section element is made after lines of another kind (specification chapter 3).

### 2.5 Function bodies and instructions

When a `define` line comes, `irml_parse_module` processes it in the following order.

1. Joins the following lines until the header ends with `{`, and makes the return type, the function name, the parameters, the modifiers, `<attrs>` and `<metadata>` with `emit_signature(define, header)`
2. The check of the remainder for the header alone: `_CTX` is set to the number of the line of the header, and the fragments to become `<unparsed>` are found with `unconsumed_spans` and `written_slices` (there is no body yet, so the text of the body cannot hide what is left of the header). The fragments are added in step 5
3. Makes `FunctionBody(define, table)` and gives each line of the body to `FunctionBody.line` until a line with only `}` comes. `FunctionBody` gathers the lines into instructions and makes `<block>` and the instruction elements. For each instruction, `emit_instruction` (4.10.6) makes the element while reading the sequence of tokens along the grammar of the instruction, and adds the flags, the ordering, `<attrs>` and `<metadata>`. An instruction with a skipped word or something left unread, and an instruction that the grammar cannot read (only the result name and `<metadata>` are kept), are checked with `report_unparsed`, and `<unparsed>` is added (section 2.8). If the file ends without a `}`, `IRMLError`
4. `FunctionBody.finish` settles the last instruction, and `irml_parse_module` adds `<Function_Attrs>` last
5. The fragments of step 2 are added with `_append_unparsed` (after `<Function_Attrs>`)
6. The comments are placed

`FunctionBody` counts the numbers of unnamed values (`counter`). It gives unnamed parameters, an entry block without a label, instructions that make a value without `%x =` being written, and blocks without a label line the same numbers as the IR printer of LLVM 18.1 (specification section 6.4, chapter 8, section 9.1).

```llvm
define dso_local fastcc i32 @f(i32 %x, ptr) #0 {
entry:
  %a = add nsw nuw i32 %x, 1
  add i32 %a, 1
  br label %next
  %z = add i32 1, 2
  ret i32 %z
next:
  ret i32 %a
}
```

In this function, the unnamed second parameter becomes `<value>%0</value>`, the `add` without `%x =` becomes `<output>%1</output>`, and the block without a label line after `br` becomes `<label><name>2</name></label>`.

### 2.6 Describing types and values

Types are described by two functions.

- `render_type`: makes a type into one core type element (`<var>`, `<array>`, `<vector>`, `<structure>`, `<packed_structure>`) (specification chapter 7). It is used for the types of `alloca`, `load`, `store` and `getelementptr`, the types of global variables, and the members of type definitions (specification section 7.7). For a global variable the initializer is put inside the core type element (`_attach_initializer`)
- `describe_type`: writes the type in the position of `<type>` (specification section 7.10). For a scalar it is the string of `<type>`, and otherwise a core type element is put inside `<type>`

The position of a value (`<value>`, `<input>`, `<ptr>` and so on) is written with `emit_value` / `fill_value` (specification section 9.5). `fill_value` tells apart a value of type `metadata`, a constant expression, a constant with a keyword, an aggregate constant, and any other string. A constant expression is made into an element by `emit_constexpr`, which reuses the conversion function of the instruction of the same name.

### 2.7 Placement of comments

IR comments are made into `<comment>` elements (specification section 3.1). In every function, comments are handled as two kinds.

- **A comment at the end of a line**: at the end of the element converted from that line (`attach_comments`). When the line corresponds to only some of the children of an element, just after that child (the `after` argument)
- **A comment-only line**: put as a sibling just before the element converted from the next line of code (`before` of `place_comments`). They are accumulated in the variable `carry` and used at the next line of code

The exceptions are as follows, each handled by a separate function or branch.

| Case | Handled in |
|---|---|
| A comment-only line in the middle of an instruction over several lines | `pending_mid` of `FunctionBody` → `lead_comments` (before the first child of the instruction element) |
| A comment at the end of a label line | `FunctionBody.line` → `place_comments(block, ..., after=<label>)` |
| A comment at the end of the header line of `define` | `irml_parse_module` → `place_comments(define, ..., after=<metadata>)` |
| A comment-only line between the last instruction and `}` | The return value of `FunctionBody.finish` → just before `<Function_Attrs>` |
| A comment at the end of the `}` line | `irml_parse_module` → `attach_comments(define, ...)` (after `<Function_Attrs>`) |
| The `source_filename` and `target` lines | The `line` attribute is attached with `header_comments` |
| A summary line and the comment-only lines before it | Not made into `<comment>`; `<line>` of `<summary>` |
| A comment-only line at the end of the file | The end of the root. If the last line of code is a summary line, `<line>` of `<summary>` |

### 2.8 The check of the remainder

The check of the remainder looks for the parts of the text of a statement of the input (one instruction, the header of a `define`, a line of a global variable and so on) that appear nowhere in the subtree output (specification section 18.3). For instructions and metadata definitions for which the token parser (section 4.10) read all the tokens, having read all the tokens gives the same guarantee, so this check is not made. An instruction is checked only when the conversion function skipped a word (function attributes written directly on a call, `#N` on a non-call instruction, an unknown leading word) or left something unread, and when the grammar could not read it (only the result name and `<metadata>` are kept). The steps of the check follow.

`unconsumed_spans` first tries the fast path `_fully_covered`: if all the meaningful tokens of the input (`coverage_tokens` without the structural words) are among the tokens of the pieces output, `implied` and the registered type names, there is no remainder and the following 3 steps are skipped (most statements in the form of the IR printer end here). Only the statements not settled by that go through the following 3 steps.

1. The type names registered in `TypeTable` are consumed, from the longest, at every position where they appear in the input (because named types are recorded in `<ident_struct>`)
2. The strings of the argument `implied` (the types written twice in the initializer of a structure of a global variable and so on) are consumed
3. The element names, texts and XML attribute values of the subtree (`_emitted_pieces`) are matched, from the longest and one at a time, to positions of the input not yet consumed, and consumed (`_consume`). Matches are made only at token boundaries

The ranges of consecutive unconsumed characters are tidied with `_clean_span` (dropping `,` `=`, empty brackets and structural words at the ends), and if a meaningful word remains, that range (a pair of positions in `source`) is returned. `report_unparsed` turns each range back into the text of the input before the rewriting with `written_slices` (specification section 18.2), and adds an `<unparsed>` for each fragment. The number of the line of the statement that `written_slices` refers to is put into `_CTX` by `irml_parse_module` and `FunctionBody` for each statement converted (section 3.6).

```llvm
declare i32 @k() memory ( none )
```

This line becomes `declare i32 @k() memory( none )` by the rewriting, and the check of the remainder finds `memory( none )` after the rewriting, but `memory ( none )` as written goes into `<unparsed>`.

The units of the check and the places it is called from are as follows.

| Unit | Function that checks | Called from |
|---|---|---|
| An instruction (one over several lines after joining; only instructions with something skipped, left unread or unreadable) | `report_unparsed(node, code, table[, implied, known])` | `emit_instruction` (4.10.6) |
| A debug record | `report_unparsed` | `emit_debug_record` |
| `uselistorder` | `report_unparsed` | `emit_uselistorder` |
| The header of `define` (checked before the body is made, and the fragments are added after the body) | `unconsumed_spans` → `written_slices` → `_append_unparsed` | `irml_parse_module` |
| `declare`, type definitions, attribute groups, metadata, `module asm`, comdat | `report_unparsed` | `irml_parse_module` |
| Global variables | `report_unparsed(..., implied)` (the `implied` that `emit_global` returns is passed) | `irml_parse_module` |

The lines of the header, of the summary and of a module-level `<unparsed>` are not checked: for a header line `header_line` takes out the whole value, and the summary and a module-level `<unparsed>` keep the line as it is.

### 2.9 Post-processing and output

After the main loop, `irml_parse_module` does the following.

0. Empties `_LINES` and `_WRITTEN`, and with `TypeTable.finish` makes the checks of the initializers that were handed over for type names whose definition did not come (section 2.3; `IRMLError`, because there is no definition)
1. If the last line of code was a summary line (`last_was_summary`), the comment-only lines at the end of the file (`carry_raw`) are added to `summary`, and `carry` is emptied
2. If `summary` is not empty, `<summary>` is made at the end of the root, and each line becomes a `<line>`
3. The remaining `carry` (the comment-only lines at the end of the file) is added at the end of the root as `<comment>`
4. `missing_initializers` (4.8.55) looks for definitions of global variables without an initializer, and if there is one `IRMLError` is raised (specification chapter 11, section 18.5)
5. The XML attribute `irml-implied` (`IMPLIED_ATTR`, section 3.5) is deleted from the whole tree with `etree.strip_attributes`, and the tree is walked only once, doing the following two things for each element: if the content of an element without child elements is metadata put in as a string, `canonical_metadata_text` (4.9.2) normalizes its white space to the form of the IR printer (specification section 18.6); and `delimiter_violation` (4.8.53) confirms that the content after the normalization has no delimiter outside the exceptions of specification section 3.2, and the violations are collected. If there is even one, `raise_delimiter_violations` raises `IRMLInternalError`, and the tree is not returned

`_run`, if even one `<unparsed>` is recorded in `_UNPARSED` (the tree is not walked), lists them and ends with the exit code 3, and otherwise makes the string with `xml_to_string` and writes it.

### 2.10 The call tree

The call relations of the main functions are shown. For the same function the details are omitted from the second time on. `(nested)` marks a function defined inside a function.

```
main (parse_args of argparse)
└─ _run
   ├─ irml_parse_module
   │  ├─ read_ahead ── statements (a generator; 64 lines at a time)
   │  │  ├─ fill (nested) ── escape_xml_invalid, _escape_in_strings, _scan
   │  │  ├─ continues (nested) ── _bracket_depths, _body_brace, _depth, _top_level_has, _mask_strings, fill,
   │  │  │                       _global_needs_more ── _mask_strings, read_type,
   │  │  │                       statement_starts
   │  │  ├─ _body_brace ── match_bracket, skip_string
   │  │  ├─ _closing_brace
   │  │  ├─ _split_body_text ── _split_assignments, _split_unassigned, _depth
   │  │  ├─ _split_metadata_defs ── _split_global_defs, _depth, _in_string
   │  │  ├─ _split_assignments ── _depth, _in_string
   │  │  ├─ _split_unassigned ── _mask_strings, _depth
   │  │  └─ normalize_line
   │  │     ├─ normalize_spacing ── strip_comment, _mask_strings
   │  │     ├─ normalize_names ── _name_segments ── strip_comment, printed_name, _unescape_lexed, skip_string
   │  │     ├─ _spacing_segments ── strip_comment, _mask_strings
   │  │     ├─ _segment_maps
   │  │     └─ _name_segments
   │  ├─ (the main loop; forget_lines for each statement; for a line with `*`, check_typed_pointer ── typed_pointer_spans)
   │  │  ├─ section (nested)
   │  │  ├─ header lines ── _unquote, header_comments, place_comments
   │  │  ├─ module asm / comdat ── el, report_unparsed, place_comments
   │  │  ├─ type definitions ── emit_type_definition ── TypeTable.add (renaming of pending, running of checks), struct_fields, render_type
   │  │  ├─ define
   │  │  │  ├─ emit_signature ── read_calling_conv, printed_calling_conv, _add_implied,
   │  │  │  │                    _signature_starts, _reaches_signature, strip_param_attributes,
   │  │  │  │                    read_type, describe_type, emit_param_attrs, emit_value,
   │  │  │  │                    _read_constant, _skip_token, emit_attrs, emit_metadata
   │  │  │  ├─ (the check of the remainder of the header) unconsumed_spans, written_slices
   │  │  │  ├─ FunctionBody (line for each line, finish at the end)
   │  │  │  │  ├─ open_block / note_number / flush (flush sets _CTX), _starts_instruction, bracket_delta
   │  │  │  │  ├─ emit_instruction ── Toks, cut_tail, h_* (read_type_text, typed_value, pointer_node,
   │  │  │  │  │                     value_to_sep, read_param_attrs, atomic_suffix, _call_head_at ──
   │  │  │  │  │                     describe_type, render_type, emit_value, emit_param_attrs,
   │  │  │  │  │                     emit_func_type, emit_inline_asm, _emit_bundles),
   │  │  │  │  │                     build_flag_nodes ── optimization_flag_order, emit_attrs,
   │  │  │  │  │                     emit_metadata, report_unparsed (when skipped, left unread, or Fallback) (section 4.10)
   │  │  │  │  ├─ emit_debug_record ── fill_metadata_value, report_unparsed
   │  │  │  │  ├─ emit_uselistorder ── describe_type, emit_value, report_unparsed
   │  │  │  │  └─ place_comments, lead_comments
   │  │  │  └─ _append_unparsed (the fragments of the header), comment_element, place_comments, attach_comments
   │  │  ├─ declare ── emit_signature, report_unparsed
   │  │  ├─ uselistorder ── emit_uselistorder
   │  │  ├─ attributes ── emit_attribute_group ── attr_element, emit_string_attr, el
   │  │  ├─ metadata ── metadata_def ── Toks, emit_mdtuple_elem, el (4.10.7; the next one on Fallback)
   │  │  │             └─ emit_metadata_value ── emit_mdtuple_elem, split_key_value; report_unparsed
   │  │  └─ global variables ── emit_global ── render_type, render_value_type, describe_type,
   │  │                                    emit_value, emit_attrs, emit_metadata
   │  ├─ (post-processing) TypeTable.finish, comment_element
   │  ├─ missing_initializers (MISSING_INITIALIZER_XPATH; IRMLError if any)
   │  ├─ (the final walk) canonical_metadata_text ── content_kind, canonical_metadata
   │  └─ (the final walk) delimiter_violation ── delimiter_allowed ── content_kind; raise_delimiter_violations (IRMLInternalError if there are violations)
   └─ xml_to_string
```

The functions that describe types and values call each other recursively.

```
render_type
├─ TypeTable.peel
├─ _render_core ── vector_type / struct_fields, TypeTable.structure, emit_scalar_type, render_type (for each member)
├─ _element_type ── is_aggregate_type, emit_scalar_type, _render_core
├─ fill_value (when the number of elements of alloca is a constant expression)
└─ _attach_initializer
   ├─ empty_aggregate, _struct_literal_items, _check_struct_initializer
   ├─ render_type (the members of a named structure, the elements of a vector constant)
   ├─ _attach_initializer (for each member of an unnamed structure)
   ├─ emit_value_info ── _fill_value_info ── _is_nested_array, emit_len_info,
   │                                          _element_type, render_type, _fill_value_info
   └─ fill_value

describe_type ── is_aggregate_type, emit_scalar_type (── emit_target_ext ── render_type), render_type

emit_value ── fill_value
              ├─ empty_aggregate
              ├─ fill_metadata_value ── emit_typed_value, emit_metadata_value, render_type
              ├─ emit_constexpr ── _constexpr_parts, _drop_second_type, Instruction,
              │                    _HANDLERS[op] / _emit_binary / _emit_cast, build_flag_nodes
              ├─ emit_special_constant ── render_type
              └─ render_type (aggregate constants)

emit_typed_value ── read_type, strip_param_attributes, describe_type, emit_value, emit_param_attrs
emit_param_attrs ── attr_element (── describe_type, render_value_type), emit_string_attr

report_unparsed ── unconsumed_spans ── _emitted_pieces
                │                    ├─ _fully_covered ── coverage_tokens
                │                    ├─ _consume ── _is_word_char
                │                    ├─ _mask_strings, coverage_tokens
                │                    └─ _clean_span ── coverage_tokens
                ├─ written_slices ── strip_comment (reads _LINES, _WRITTEN and _CTX)
                └─ _append_unparsed ── el
```

---

## 3. Main data structures

### 3.1 `TypeTable`

The class that holds the definitions of named types (the separator `# named-type resolution`). It has three attributes. `defs: dict[str, str]` is a dictionary from a type name (`%struct.P` and so on, as written, quotes included) to the text of the right-hand side of the definition (`{ i32, double }`, `<{ i8, i32 }>`, `opaque`). The `.ll` is read only once from the beginning, so a type name may be used before its definition (section 2.3). `pending: dict[str, list[etree._Element]]` is a dictionary from a type name that has no definition yet to the list of `<structure>` elements made as references to it; if the definition is a packed structure, `add` renames those elements to `packed_structure`. `checks: dict[str, list]` is a dictionary from a type name that has no definition yet to the list of checks (functions without arguments) to run when the definition comes.

| Method | Use | Used in |
|---|---|---|
| `add(name, definition)` | Registers. Renames the elements of `pending` for that name and runs the checks of `checks` | `emit_type_definition` |
| `is_packed(name)` | Whether it is the type name of a packed structure (for a registered name) | `_attach_initializer` (inside a check handed over) |
| `structure(parent, name)` | Makes the element `<structure>` / `<packed_structure>` for a reference to the type name. If there is no definition, makes `<structure>` and records it in `pending` | `_render_core` |
| `when_defined(name, check)` | Runs `check()` at once if `name` is registered, and otherwise hands it to `checks` | `_attach_initializer` |
| `finish()` | Runs all the checks still handed over (they give `IRMLError`, because there is no definition) | `irml_parse_module` (after the main loop) |
| `peel(type_text)` | Peels off the dimensions of an array and gets the core type | `render_type`, `_render_core` |
| `dimension_steps(type_text)` | Gets the dimensions and the element type left at each level | `emit_len_info`, `_is_nested_array`, `_fill_value_info` |

`irml_parse_module` makes one instance and passes it as the argument `table` to almost all the `emit_*` functions and the functions for types and values. The same instance also goes into the module variable `_TABLE` (section 3.6). `unconsumed_spans` of the check of the remainder regards the type names of `table.defs` (those defined up to that statement) as consumed.

### 3.2 `WrittenInt`

A class derived from `int` that expresses the number of elements of an array or a vector (the separator `# named-type resolution`). The value is the value as a number, the `text` attribute holds the string as written, and `str()` returns `text`. The number of elements of `[u0x10 x i8]` has the value 16, but `u0x10` is written in the XML (specification sections 18.6 and 7.2).

`TypeTable.peel` and `dimension_steps` make it from the string returned by `array_type` (the number of elements is cut out by `len_literal_at`). `el()` writes the content with `str(text)`, so the string as written goes into `<len>`. The result of an operation between `WrittenInt` values is an ordinary `int`.

### 3.3 `IRMLError`

A class derived from `Exception`, raised when input that the specification defines as an error is received (specification section 18.5). It has no body. It is raised in the following places.

| Function that raises | Condition | Specification |
|---|---|---|
| `check_typed_pointer` (from `irml_parse_module`) | There is a typed pointer | section 7.3 |
| `emit_type_definition` | The right-hand side of a type definition is neither a structure nor `opaque` | section 5.4 |
| `_check_struct_initializer` | The number of elements of an initializer or constant of a structure, whether it is packed, or the types of the elements do not agree with the type | chapter 11, section 9.5 |
| `_attach_initializer` (a check handed to `TypeTable.when_defined`; run when the definition comes, or in `TypeTable.finish` if it does not) | An initializer of a named structure whose type definition is missing or is an opaque type | chapter 11 |
| `_drop_second_type` | The types of the two operands of a constant expression of a comparison or a binary operation differ | section 9.5 |
| `emit_target_ext` | The name of a target extension type is not in quotes, a type parameter comes after an integer parameter, or a parameter is neither a type nor an unsigned integer | section 7.3 |
| `attr_element`, `_uint` | The form of the argument of `memory`, `nofpclass`, `allocsize`, `vscale_range` or `allockind` is wrong | section 6.3 |
| `irml_parse_module` | A `source_filename` or `target` line after another statement | chapter 4 |
| `irml_parse_module` | A function without `}` | chapter 8 |
| `FunctionBody` | A block that does not end with a terminator instruction, a function without a block, an instruction or a label after a `uselistorder` inside a function | chapter 8 |
| `irml_parse_module` (`missing_initializers`) | A definition of a global variable without an initializer | chapter 11 |
| `irml_parse_module` | A named metadata whose value is not of the form `!{...}` | section 14.1 |
| `h_unwind` | What follows `unwind` of `catchswitch` or `cleanupret` is neither `to caller` nor `label %bb` | section 10.14 |

`main` catches it and makes the exit code 1 (`EXIT_INPUT_ERROR`).

Apart from this, `IRMLInternalError` (a class derived from `Exception`, not from `IRMLError`) is raised by the final walk of `irml_parse_module` when the converter was about to output an XML that goes against specification section 3.2 (4.8.51 to 4.8.53). It is treated as an error of the converter, not of the input, so `except Exception` of `main` catches it and makes the exit code 2 (`EXIT_OTHER_ERROR`).

### 3.4 `Instruction`

The class that holds the result of decomposing a constant expression (specification section 9.5) so as to pass it to the conversion function for each operator (the separator `# residual check`). Its attributes are fixed with `__slots__`. `emit_constexpr` (4.5.3) makes and fills it, and `_emit_gep`, `_emit_cmp`, `_emit_aggregate`, `_emit_binary` and `_emit_cast` (section 4.7) read it. It is not used for converting instructions (instructions are read as the sequence of tokens `Toks`; section 4.10).

| Attribute | Type | Content | Set in | Read in |
|---|---|---|---|---|
| `source` | `str` | The text of the constant expression | `emit_constexpr` | (for reference) |
| `result` | `str \| None` | Always `None` (the `<output>` that a conversion function makes is removed by `emit_constexpr`) | `emit_constexpr` | Each conversion function (`<output>`) |
| `opcode` | `str` | The operator | `emit_constexpr` | (for reference; `emit_constexpr` passes `op` directly to `build_flag_nodes`) |
| `flags` | `list[str]` | The flags just after the operator (`inbounds`, `nsw` and so on) | `emit_constexpr` | (same as above; `flags` is passed directly) |
| `rest` | `str` | The part of the operands inside the parentheses | `emit_constexpr` | Each conversion function |

### 3.5 `IMPLIED_ATTR` and "implicitly consumed text"

`IMPLIED_ATTR = "irml-implied"` is the name of an XML attribute attached to elements only for the check of the remainder (the separator `# values`). It records on an element text that is written in the input but does not appear in the element names or texts of the output. `_emitted_pieces` divides the value of this attribute at line feeds and uses each part to consume the input. The attributes are all deleted at the end of `irml_parse_module`, so they do not appear in the XML output.

The places where the attribute is attached, and its values, are as follows.

| Function that attaches | Element attached to | Value | Reason |
|---|---|---|---|
| `attr_element` | An attribute whose arguments are decomposed (`memory` and so on; not the attributes that take a type) | The text of the arguments in the parentheses | Because the arguments turn into child elements of another form (`memory(read)` → three child elements) |
| `emit_constexpr` | The element of a constant expression of a comparison or a binary operation | The type of the second operand | Because the type is output only once (`_drop_second_type`) |
| `fill_value` | The element of a value that holds an aggregate constant | The types of the members written twice in the aggregate constant (separated by line feeds) | Because a type written in both the type and the constant is output only once |
| `build_flag_nodes` | `<flag>` | The flags expressed by another flag (the seven fast-math flags included in `fast`, `nusw` when there is `inbounds`) | Because they are merged into the same form as the IR printer (specification section 9.2) |
| `h_call`, `emit_signature` (through `_add_implied`) | The element of a call or a function | A calling convention written in a form different from the output (`ccc`, `cc 10` and so on) | Because `ccc` is not output and `cc 10` is output as `ghccc` (specification section 6.3) |
| `emit_inline_asm` | `<inline_asm>` | `asm` | Because the keyword is expressed by the element name |
| `irml_parse_module` | `<module_asm>` | `module` and `asm` | Same as above |
| `FunctionBody` | The `<value>` added for an unnamed parameter | The empty string | The empty string consumes nothing, so it does not affect the check. The purpose of attaching it cannot be judged from the code |

For the initializer of a global variable, information for the same purpose is passed not in the attribute but in a list called `implied`. `emit_global` passes the list to `_attach_initializer` through `render_type(..., implied=implied)`, and `_attach_initializer` adds the types of the members of the initializer of an unnamed structure. `emit_global` returns that list, and `irml_parse_module` passes it to `report_unparsed(..., implied)`. For an aggregate constant that is an operand of an instruction, `fill_value` makes the same list, joins it with line feeds, and puts it into `IMPLIED_ATTR`.

```llvm
@s = global { i32, i8 } { i32 1, i8 2 }
```

```xml
<global>
  <name>@s</name>
  <kind>global</kind>
  <structure>
    <var><type>i32</type><value>1</value></var>
    <var><type>i8</type><value>2</value></var>
  </structure>
  <attrs/>
  <metadata/>
</global>
```

`i32` and `i8` of this line are each written twice, but appear only once each in the output. The second ones are consumed through `implied` and do not become `<unparsed>`.

### 3.6 The module variables `_TABLE`, `_LINES`, `_WRITTEN`, `_CTX`, `_NORMALIZED_COUNT`, `_UNPARSED`, `_HANDLERS`, `_TAGS`, `_PIECE_TOKENS`

**`_TABLE`** (the separator `# attributes whose argument is decomposed`): a `TypeTable | None` whose initial value is `None`. `irml_parse_module` assigns the `TypeTable` of that module to it at its beginning (`global _TABLE`). Only `attr_element` reads it, using it when the argument `table` is not given. Neither of the callers of `attr_element` (`emit_param_attrs` and `emit_attribute_group`) passes `table`, so the description of the type of an attribute that takes a type (`byval(%struct.P)` and so on) always uses `_TABLE`. When `_TABLE` is `None` too (when called without going through `irml_parse_module`), an empty `TypeTable` is used.

**`_LINES`, `_WRITTEN`, `_CTX`** (the separator `# residual check`, after `typed_pointer_spans`): variables for putting the text before the rewriting into `<unparsed>` in the check of the remainder (`written_slices`, specification section 18.2). All are used by rewriting the content of the same object (there is no `global` declaration).

| Variable | Type | Content | Rewritten in | Read in |
|---|---|---|---|---|
| `_LINES` | `dict[int, str]` | The logical lines (after the rewriting) of the statement being converted, keyed by number. The `.ll` is read only once, so the lines of a statement whose conversion is over are discarded with `forget_lines`, and all the lines are never held | `irml_parse_module` (put in for each line, `forget_lines` for each statement), `FunctionBody.flush` and `FunctionBody.line` (`forget_lines`) | `written_slices` |
| `_WRITTEN` | `dict[int, tuple[str, list[int], list[int]]]` | A dictionary from the number of a logical line changed by the rewriting to `(line before the rewriting, position table lo, position table hi)`. The tables hold, for each of the positions 0 to the length of the line after the rewriting, the minimum and the maximum of the positions of the line before the rewriting that it stands for. The line before the rewriting is the line after `statements` joined or divided it and before it is given to `normalize_line`. Like `_LINES`, the entries of a statement whose conversion is over are discarded | `statements` (emptied at the start), `normalize_line` (records), `forget_lines`, `irml_parse_module` (emptied at the end) | `written_slices` |
| `_CTX` | `list[int]` | The numbers of the logical lines that make up the statement being converted (in order) | `irml_parse_module` (`[i]` for each line, and the numbers of the lines of the header before the check of the header of `define`), `FunctionBody` (`flush` for each instruction, and the `uselistorder` lines) | `written_slices` |

**`_NORMALIZED_COUNT`** (the separator `# function / module level`, after `normalize_line`): a list of one element, `[int]`, which holds the number of the line that `normalize_line` processes next (the number of the line that `statements` returns). `statements` sets it back to 0 before returning the first line, and it is increased by 1 each time `normalize_line` is called. The keys of `_WRITTEN` are this value.

**`_UNPARSED`** (the separator `# residual check`, just before `_append_unparsed`): a `list[etree._Element]`. It holds the `<unparsed>` elements made in the conversion of that module, and the `<line>` elements of module-level `<unparsed>`, in the order made (the same as the order in the XML). `irml_parse_module` empties it at its beginning, and `_append_unparsed` and the last branch of the main loop add to it. When it is not empty and there is no `--allow-unparse`, `_run` lists it without walking the tree and ends with the exit code 3 (section 1.3 of this document, specification section 18.4).

**`_HANDLERS`** (the end of the separator `# residual check`): a dictionary from those operators of constant expressions that have their own conversion function to that function (looked up by `emit_constexpr`; if absent, a binary operation goes to `_emit_binary` and anything else to `_emit_cast`).

| Operator | Conversion function |
|---|---|
| `getelementptr` | `_emit_gep` |
| `icmp` / `fcmp` | `_emit_cmp` |
| `extractelement` / `insertelement` / `shufflevector` | `_emit_aggregate` |

**`_TAGS`, `_PIECE_TOKENS`** (just before `sanitize_tag` and `_piece_tokens` respectively): dictionaries that memoize results and have nothing to do with the meaning of the conversion (4.3.1, 4.7.1). They carry over between modules, but what they memoize is correspondences that do not depend on the input (name → element name, piece → sequence of tokens), so the result does not change when several modules are converted in the same process. Their size has an upper limit.

### 3.7 Tables of keyword constants

These are sets of keywords of the IR. All are `set` (some are `frozenset` or `tuple`), made when the module is loaded and unchanged afterwards. The attribute names of `FN_ATTR_KEYWORDS` and `PARAM_ATTR_KEYWORDS` have been matched against the attributes that `llvm/include/llvm/IR/Attributes.td` of LLVM 18.1.3 says attach to functions (`FnAttr`), parameters (`ParamAttr`) and return values (`RetAttr`) (the definitions of function attributes, parameter attributes and return attributes in specification section 6.3).

**Classification of instructions** (the separator `# lexical helpers`)

| Constant | Content | Used in |
|---|---|---|
| `CALL_PREFIXES` | `tail` `musttail` `notail` | `emit_instruction` (puts the word before the opcode into `flags`), `build_flag_nodes`, `KNOWN_OPCODES`, `opcode_words`, `_split_unassigned` |
| `INSTR_FLAGS` | The words that can be written just after the opcode: `nuw` `nsw` `exact` `inbounds` `inrange` `volatile` `atomic` `weak`, the fast-math flags, `disjoint` `nneg` `samesign` `nusw` `inalloca` `swifterror` | `emit_instruction` |
| `BINARY_OPS` | The 18 binary operations (specification section 10.1) | `KNOWN_OPCODES`, the choice of the conversion function in `emit_instruction` and `emit_constexpr` |
| `CAST_OPS` | The 14 casts (including `ptrtoaddr`; specification section 10.2) | `KNOWN_OPCODES`, `emit_instruction` |
| `TERMINATORS` | The 11 terminator instructions | Only `KNOWN_OPCODES` (the separate `TERMINATOR_OPCODES` is used to decide the end of a block) |
| `MEMORY_OPS` | `alloca` `load` `store` `fence` `cmpxchg` `atomicrmw` `getelementptr` | Only `KNOWN_OPCODES` |
| `OTHER_OPS` | `icmp` `fcmp` `phi` `select` `call` `va_arg` `landingpad` `catchpad` `cleanuppad`, the aggregate operations, `freeze` `fneg` | Only `KNOWN_OPCODES` |
| `KNOWN_OPCODES` | The union of the five above and `CALL_PREFIXES` | `_starts_instruction` (whether a line begins a new instruction), `_split_unassigned` (the preliminary test of whether there are two or more opcode words), `opcode_words` |
| `ATOMIC_ORDERINGS` | `unordered` `monotonic` `acquire` `release` `acq_rel` `seq_cst` | `atomic_suffix` |
| `ATTRS_CARRIERS` | `call` `invoke` `callbr` | `emit_instruction` (the instructions that get `<attrs>` even when empty; specification section 9.3) |

**Modifiers and attributes of functions and global variables**

| Constant | Separator | Content | Used in |
|---|---|---|---|
| `LINKAGE_KEYWORDS` | lexical helpers | The linkages, `dso_local` `dso_preemptable`, the visibilities, `dllimport` `dllexport`, `thread_local`, `unnamed_addr` `local_unnamed_addr`, `externally_initialized` | `emit_signature` (modifiers without a value), `emit_global` (modifiers before `global`), `MODIFIER_KEYWORDS` |
| `CCONV_KEYWORDS` | lexical helpers | The calling conventions with a name (including `preserve_nonecc`) | `read_calling_conv`, `h_call`, `MODIFIER_KEYWORDS` |
| `PARAM_ATTR_KEYWORDS` | lexical helpers | The names of the attributes of parameters and return values | `strip_param_attributes`, `read_param_attrs`, `typed_value` and `_plain` (section 4.10), `GLOBAL_INLINE_ATTR_WORDS` |
| `FN_ATTR_KEYWORDS` | function / module level | The names of function attributes (including `memory` `allocsize` `allockind` `alignstack` `vscale_range`, which take arguments) | `h_call` (through `FN_ATTR_WORDS`), `emit_signature`, `statements` (whether the next line begins with a function attribute word), `GLOBAL_INLINE_ATTR_WORDS`, `MODIFIER_KEYWORDS`, `GROUP_ATTR_KEYWORDS` |
| `LEGACY_FN_ATTRS` | attributes ... | The old function attributes that the IR parser of LLVM 18.1 replaces with `memory(...)` (`readnone` `argmemonly` and so on) | `h_call` (through `FN_ATTR_WORDS`), `emit_signature`, `statements` (same as above), `GLOBAL_INLINE_ATTR_WORDS` |
| `MODIFIER_KEYWORDS` | function / module level | `LINKAGE_KEYWORDS \| CCONV_KEYWORDS \| FN_ATTR_KEYWORDS` | `emit_signature` (modifiers without a value after the parameter list) |
| `GLOBAL_INLINE_ATTR_WORDS` | function / module level | `FN_ATTR_KEYWORDS \| PARAM_ATTR_KEYWORDS \| LEGACY_FN_ATTRS \| {align, alignstack}` | `emit_global` (attribute words written without a comma after the initializer) |
| `GROUP_ATTR_KEYWORDS` | function / module level | `FN_ATTR_KEYWORDS \| {allocsize, allockind, uwtable}`. The IR printer of LLVM 18.1 writes only function attributes in attribute groups, so parameter attribute words (`readnone` and so on) are not included | `emit_attribute_group` (the words made into empty elements) |
| `STRING_VALUED` | function / module level | `section` `partition` `gc` | `emit_signature` |
| `CONSTANT_VALUED` | function / module level | `prefix` `prologue` `personality` | `emit_signature` |
| `GLOBAL_SANITIZER_KEYWORDS` | function / module level | `no_sanitize_address` `no_sanitize_hwaddress` `sanitize_memtag` `sanitize_address_dyninit` | `emit_global` |
| `INLINE_ASM_FLAGS` | residual check | `sideeffect` `alignstack` `inteldialect` `unwind` | `emit_inline_asm` |
| `COMDAT_SELECTION_KINDS` | function / module level | `any` `exactmatch` `largest` `nodeduplicate` `samesize` | `comdat_def` |
| `_GLUED_PAREN_WORDS` | function / module level | The words written with `(` following without a space: `syncscope` `addrspace` `blockaddress` `comdat` `target` `alignstack` `uwtable` `dereferenceable` `dereferenceable_or_null` and the words of `STRUCTURED_ATTRS` (a `frozenset`) | `_spacing_edits` |
| `EXIT_OK` `EXIT_INPUT_ERROR` `EXIT_OTHER_ERROR` `EXIT_UNPARSED` | function / module level | The exit codes 0, 1, 2 and 3 (section 1.3 of this document) | `main`, `_run` |
| `DELIMITERS` | function / module level | The delimiters of the content of elements: space, tab, line feed, carriage return, `,`, `;`, `\|` (specification section 3.2) | `delimiter_violation` |
| `UNQUOTED_STRING_TAGS` `METADATA_ANCESTORS` `FREE_TAGS` | function / module level | The names of the elements that may have delimiters: the elements that hold a string without its quotes, the elements whose presence among the ancestors makes the content metadata content, and the elements that keep the input as written (`unparsed` `comment`) | `content_kind` (from `delimiter_allowed` and `canonical_metadata_text`) |
| `MISSING_INITIALIZER_XPATH` | function / module level | The XPath that selects the definitions of global variables without an initializer: those of `/LLVM-IRML/globals/global` whose `<kind>` is `global` or `constant`, that have neither `<external>` nor `<extern_weak>` as a child, and that have neither `<value>` nor `<value_info>` among their descendants outside `<metadata>` and `<attrs>` | `missing_initializers` |

**Decomposition of the arguments of attributes** (the separator `# attributes whose argument is decomposed`; specification section 6.3)

| Constant | Content | Used in |
|---|---|---|
| `TYPE_ATTRS` | The attributes that take one type, `byval` `byref` `elementtype` `inalloca` `preallocated` `sret` | `attr_element` |
| `MEMORY_LOCATIONS` | `argmem` `inaccessiblemem` | `attr_element` (`memory`) |
| `MOD_REF_KINDS` | `none` `read` `write` `readwrite` | `attr_element` (`memory`) |
| `FP_CLASS_NAMES` | The pairs of a name of `nofpclass` and its bits. It includes the names that the IR printer merges into (`all` `nan` `inf` ...) and is in the order of the output | `attr_element` (`nofpclass`) |
| `ALLOC_KINDS` | The words of `allockind`, in the order of the output | `attr_element` (`allockind`) |
| `STRUCTURED_ATTRS` | The attributes whose arguments are decomposed: `TYPE_ATTRS` and `memory` `nofpclass` `allocsize` `vscale_range` `allockind` | `attr_element` |

**Flags** (the separator `# residual check`; specification section 9.2)

| Constant | Content | Used in |
|---|---|---|
| `FAST_MATH_FLAGS` | `reassoc` `nnan` `ninf` `nsz` `arcp` `contract` `afn` (a `tuple` in the order of the output) | `optimization_flag_order` |
| `OPTIMIZATION_FLAGS` | The fast-math flags and `fast` `nuw` `nsw` `exact` `disjoint` `inbounds` `nusw` `nneg` `samesign` | `optimization_flag_order`, `build_flag_nodes` |

**Calling conventions** (the separator `# function / module level`; specification section 6.3)

| Constant | Content | Used in |
|---|---|---|
| `PRINTED_CALLING_CONVS` | A dictionary from a number to the name that the IR printer writes (from `fastcc` for 8 to `graalcc` for 107) | `printed_calling_conv` |
| `CALLING_CONV_NUMBERS` | The reverse of `PRINTED_CALLING_CONVS`, with `ccc` → 0 added | `printed_calling_conv` |

**Classification of values and instructions**

| Constant | Separator | Content | Used in |
|---|---|---|---|
| `CONSTEXPR_OPS` | values | The 16 that the IR parser of LLVM 18.1.3 accepts as constant expressions (specification section 9.5) | `_constexpr_parts` |
| `CONSTEXPR_OPCODES` | function / module level | The opcode words that can begin a constant expression (wider than `CONSTEXPR_OPS`; includes `zext` `lshr` `select` and so on) | `_split_unassigned` (not taken as a new instruction if `(` follows), `_read_constant` (skips the words between the opcode and `(`) |
| `VALUE_OPCODES` | function / module level | The instructions that make a value even without `%x =` | `emit_instruction` (numbering of the result) |
| `TERMINATOR_OPCODES` | function / module level | The terminator instructions (the same content as `TERMINATORS`) | `FunctionBody.flush` (deciding the beginning of a block without a label line) |
| `CORE_TAGS` | attributes ... | The names of the core type elements, `var` `array` `vector` `structure` `packed_structure` | `_attach_initializer` |

**The check of the remainder** (the separator `# residual check`; specification section 18.3)

| Constant | Content | Used in |
|---|---|---|
| `STRUCTURAL_TOKENS` | The structural words `x` `to` `label` `type` `attributes` `...` | `_clean_span`, `_fully_covered` |
| `SEPARATORS` | `,=:*` | `_clean_span` (dropped from both ends of a range) |
| `BOOLEAN_ATTRS` | `vscale` `dynamic` | `_emitted_pieces` (if the value is `true`, the attribute name is used to consume) |
| `QUOTED_TEXT_TAGS` | `asm_string` `constraints` `module_asm` | `_emitted_pieces` (the content is used to consume with quotes added) |
| `QUOTED_CHILD_PARENTS` | `string_attr` | `_emitted_pieces` (the content of the children of this element is used to consume with quotes added) |

### 3.8 Lexical helpers and character sets

The converter does not use regular expressions (`re` is not imported). Cutting out and testing tokens is done with the methods of `str` (`find`, `startswith`, `lstrip(chars)`, `translate`, `split` and so on) and the small helper functions listed here. For testing white space and letters and digits, `str.isspace()`, `str.split()`, `str.strip()`, `str.lstrip()` and `str.rstrip()` without arguments, and `str.isalnum()`, `str.isalpha()`, `str.isdigit()` and `str.isdecimal()`, are not used. These also take Unicode white space (U+00A0, U+3000 and so on), non-ASCII letters and digits, and ASCII control characters (`\x0b`, `\x0c`, `\x1c` to `\x1f`), but what specification section 3.2 and `LLLexer::LexToken` of LLVM 18.1 treat as separating tokens is only the four characters space, tab, line feed and carriage return, and the letters and digits of LLVM are ASCII only. Instead, `WS`, which defines the four characters, and `is_ws(s)` (`s` is not empty and has only characters of `WS`), `ws_split(s)` (cuts at runs of characters of `WS`), `s.strip(WS)`, `s.lstrip(WS)` and `s.rstrip(WS)`, and `is_alnum(s)`, `is_alpha(s)` and `is_digit(s)` (tests limited to ASCII) are used. Not using regular expressions is the result of measuring the speed and choosing: for tests called many times (once to several times per line), looking for the candidate character with `in` or `find` and then looking at the characters before and after is faster than scanning with a regular expression (for example, the test for the normalization of white space took 15.5 µs per line with 6 regular expressions and 2.0 µs with `_spacing_edits`; `_without_spaces`, which removes the white space outside strings, went from 6.7 µs to 0.9 µs). Cutting into tokens is also faster with `str.replace` and `str.split` (section 4.10.3). In addition, there is no time spent compiling regular expressions at startup (about 8 ms for about 80), and each test can be read as a small named function saying "which character is looked for and what is required before and after it", so no regular expression has to be deciphered. The character sets are string constants, given to `str.lstrip(chars)` and `in`.

| Constant | Content | Used in |
|---|---|---|
| `_NAME_CHARS` | The characters of names, `[-A-Za-z0-9_.$]` (the name after `%` `@` `!` `$` `^`, the names of labels, the characters of identifiers) | `word_at`, `name_end`, `is_local_name`, `is_label_name`, `_clean_span`, `_name_segments`, `_type_element_before` and others |
| `_NAME_CHARS_DEL` | A `str.maketrans` table that deletes `_NAME_CHARS` (if the result of `translate` is empty, there are only characters of names) | `is_local_name`, `is_label_name` |
| `_IDENT_CHARS` | The characters of identifiers, `[A-Za-z0-9_]` | `ident_at`, `read_type`, `_starts_instruction`, `_split_unassigned`, `debug_record_kind`, `_ident_before` |
| `_WORD_CHARS` | The characters of words, `[-A-Za-z0-9_.]` | `keyword_at` |
| `_LOWER_CHARS` / `_LOWER_WORD_CHARS` | Lower-case letters and `_` / those and digits | `_constexpr_parts`, `inline_attr_tail`, `constexpr_paren_follows`, `_read_constant` / `strip_param_attributes`, `_read_constant` |
| `_DIGITS` / `_HEX_CHARS` | Decimal digits / hexadecimal digits | `len_literal_at`, `is_int_literal`, `is_summary_entry`, `attributes_line`, `inline_attr_tail` and others |
| `_TOP_NAME_CHARS` | `_NAME_CHARS` and `\` (because the escape `\XX` can be written in the names of metadata) | `top_level_name_only`, `statement_starts` |
| `_TAG_SAFE` | The characters that can be used in an XML name (`_NAME_CHARS` without `$`) | `sanitize_tag` |
| `_XML_INVALID` | A `translate` table that turns the control characters that cannot be written in XML 1.0 into `\XX` | `escape_xml_invalid` |
| `_TOK_WORD_CHARS` / `_TOK_PREFIXES` / `_TOK_OTHERS` / `_TOK_OTHERS_NUL` | The characters of words of tokens, `[-+A-Za-z$._0-9\\]` / the prefixes of names, `% @ ! # ^ $` / a table that deletes those, white space and the 11 kinds of separator characters (the characters left are the "other characters") / a table that also deletes the NUL marker | `_split_plain`, `tokenize` (4.10.1) |
| `_MD_WORD_CHARS` / `_MD_PUNCT` / `_MD_PLAIN_DEL` / `_MD_PLAIN_DEL_NUL` | The characters of words of metadata tokens / the symbols `{}()[]<>,:=*\|` / a table that deletes words, symbols and white space / a table that also deletes the NUL marker | `_md_split_plain`, `md_tokens` (4.9.2) |
| `_COVERAGE_TO_SPACE` | A table that turns the ASCII characters other than the characters of names and `% @ ! #` into spaces | `_coverage_words` |
| `_NONWORD_TO_SPACE` / `_WORD_BREAK_TO_SPACE` | Tables that turn the ASCII characters other than the characters of words (and `=`) into spaces | `_split_unassigned` / `words_with_positions` |
| `_PRINTED_NAME_BYTES` | The bytes of names that need no quotes | `printed_name` |
| `STATEMENT_KEYWORDS` | The words that begin a module-level statement: `declare` `define` `module` `attributes` `uselistorder_bb` `uselistorder` `target` `source_filename` | `statement_starts` |
| `_VALUE_KEYWORDS` / `_GLOBAL_KINDS` / `_GLOBAL_OR_CONSTANT` / `_EXTERNAL_LINKAGES` | The words that take a value, `section` `partition` `code_model` `gc` `align` `prefix` `prologue` `personality` / `global` `constant` `alias` `ifunc` / `global` `constant` / `external` `extern_weak` | `statements` (the nested `continues`), `_global_needs_more` |
| `_GLUED_PAREN_WORDS` | The words written with `(` following without a space (section 3.6) | `_spacing_edits` |

The helper functions divide into those that take a position and return "the token there" (`*_at`, `name_end`, `token_end`), those that examine whether the whole text has a fixed form and return its parts (`array_type`, `header_line`, `comdat_def` and so on; `None` if it does not have the form), those that test the form of a token (`is_*`), and those that examine whether a word stands as one token (the family of `_whole_keyword`).

| Function | What it reads and returns | Used in |
|---|---|---|
| `word_at(s, i, chars)` | The run of `chars` that begins at `s[i]` (`''` if none). Cut with `str.lstrip(chars)` | Many (`ident_at`, `keyword_at`, `len_literal_at`, `_clean_span`, `_name_segments`, `emit_signature` and others) |
| `ident_at(s, i)` / `keyword_at(s, i)` | The identifier `[A-Za-z_][A-Za-z0-9_]*` / the word `[A-Za-z_][-A-Za-z0-9_.]*` at `s[i]` (`''` if none) | `header_line`, `emit_metadata_value`, `statements`, `irml_parse_module` / `emit_signature`, `emit_global`, `emit_attribute_group`, `read_calling_conv`, `_reaches_signature` |
| `name_end(s, i, chars)` | When `s[i]` is a prefix of names, `% @ ! $ ^`, the position just after the name that follows (`"..."` or a run of `chars`). −1 if there is no name | `global_def`, `assignment_at`, `comdat_def`, `type_def`, `md_pair_at`, `_read_constant`, `_body_brace`, `definition_starts`, `emit_signature`, `emit_global` and others |
| `token_end(t, i)` | The end of the token at `t[i]` (before white space or `, { } ( ) [ ]`) | `_read_constant`, `_skip_token` |
| `digits_after(t, j, space)` | The run of digits after white space (1 or more characters if `space`), and its end | `emit_signature`, `read_calling_conv` |
| `_skip_ws(t, i)` | The position after skipping the white space from `t[i]` | Many |
| `global_def(line)` | Turns `@name = rest` into `(@name, rest)` | `emit_global`, `_global_needs_more`, `statements` |
| `whole_name(s, prefix)` | Whether the whole of `s` is one name with `prefix` | `emit_special_constant`, `emit_global` |
| `is_primitive(tok)` / `is_word(tok)` / `is_ident(tok)` / `is_local_name(s)` / `is_label_name(s)` | Whether it is a word of a primitive type (`PRIMITIVE_WORDS` or `iN`) / a word `[A-Za-z_][-A-Za-z0-9_.]*` / an identifier / `%name` or `%"..."` / the name of a label (a run of `_NAME_CHARS` or `"..."`) (all are whole matches) | The functions of section 4.10, `_starts_instruction`, `_split_assignments`, `is_aggregate_type`, `FunctionBody`, `metadata_def` |
| `is_int_literal(s)` | Whether it is an integer literal (signed decimal, or hexadecimal with `u0x` `s0x`) | `render_type` |
| `len_literal_at(s)` | The number of elements at the beginning (decimal or `u0x...`; `''` if none) | `array_type`, `vector_type` |
| `array_type(t)` / `vector_type(t)` | Turns `[N x T]` into `(N, T)` / `<[vscale x] N x T>` into `(whether vscale, N, T)` (`None` if not of the form) | `TypeTable.peel`, `TypeTable.dimension_steps`, `is_aggregate_type` / `_render_core`, `is_aggregate_type`, `_pointer_node`, `pointer_node`, `pointer_node_to` |
| `target_ext_inner(t)` / `addrspace_in(t)` | The `...` of `target(...)` / the `N` of the first `addrspace(N)` (`None` if none) | `emit_target_ext`, `emit_scalar_type` / `_pointer_node`, `pointer_node`, `pointer_node_to` |
| `string_attr_at(text, i)` / `string_attr_tail(text)` | The `"key"` or `"key"="value"` at `text[i]` and the position of its end / the one at the end and the position of its beginning (white space is required just before it) | `strip_param_attributes`, `emit_signature`, `emit_attribute_group` / `emit_global` |
| `md_node_opens(value)` / `md_pair_at(text, i)` | Whether a metadata node begins, as in `!{` `!(` `!DIExpression(` / the pair `!name !value` and the position of its end | `emit_signature`, `emit_global` / `emit_signature` |
| `cut_attr_groups(text)` / `inline_attr_tail(init)` | Cuts off the trailing run of `#N` / the trailing lower-case word (with an argument `N` or `(...)`) and its position | `emit_global` |
| `_constexpr_parts(text)` | Turns `op [words...] ( content )` into `(op, words, content)` (`op` is a word of `CONSTEXPR_OPS` not followed directly by a character of names) | `emit_constexpr` |
| `inline_asm_parts(text)` | Turns `asm [words...] "string", "string"` into `(words, the two strings)` | `emit_inline_asm` |
| `header_line(code)` / `module_id_of(comment)` | Turns `source_filename = "..."` and `target name = "..."` into `(attribute name, value)` / the `...` of `ModuleID = '...'` | `irml_parse_module` |
| `module_asm_string(code)` / `comdat_def(code)` / `is_summary_entry(code)` / `attributes_line(code)` / `type_def(code)` | The string of `module asm "..."` / turns `$name = comdat kind` into `($name, kind)` / whether it is `^N = ...` / turns `attributes #N = { ... }` into `(#N, ...)` / turns `%name = type ...` into `(%name, ...)` | `irml_parse_module` |
| `debug_record_kind(code)` / `uselistorder_parts(code)` | The `dbg_name` of `#dbg_name(` / `uselistorder` `uselistorder_bb` and the rest | `FunctionBody`, `_starts_instruction`, `emit_debug_record` / `FunctionBody`, `emit_uselistorder`, `irml_parse_module` |
| `_read_constant(t, i)` / `_skip_token(t, i)` | One constant after a type (a bracketed group, a string, a name, `dso_local_equivalent @f`, a constant expression) and its end / the position after skipping one token without interpreting it | `emit_signature` / `emit_signature`, `emit_attribute_group` |
| `coverage_tokens(text)` / `_coverage_words(seg)` | The tokens of the check of the remainder (strings, names with `% @ ! #`, words of the characters of names) | `_clean_span`, `_fully_covered`, `unconsumed_spans`, `_piece_tokens` |
| `_type_element_before(masked, k)` | The beginning of the element of a type just before `k` (`%"..."`, a name with a prefix or a word, a closing bracket) | `typed_pointer_spans` |
| `assignment_at(code, p)` / `assignment_starts(code)` | Whether `code[p]` is the beginning of `%name =` / the list of such positions | `_split_assignments` (`assignment_starts` → `assignment_at`) |
| `label_at_end(code)` / `label_at_start(code)` | Decomposition of `instruction label:` / `label: instruction` | `statements`, `_split_body_text` |
| `words_with_positions(m)` / `opcode_words(m)` / `constexpr_paren_follows(m, k)` | The words of `m` and their positions / the opcode words that stand as one token (`tail call` is one) / whether lower-case words and `(` follow the opcode | `opcode_words` (`words_with_positions`), `_split_unassigned` |
| `definition_starts(m, prefix, quoted, value)` | The positions of `<prefix>name =` in the middle of a line (the beginning of the white space before it and the position of the name) | `_split_global_defs`, `_split_metadata_defs` |
| `_whole_keyword(m, i, n)` / `find_keyword(m, words, start, end)` / `has_keyword(m, words)` / `ends_with_keyword(m, words)` | Whether `m[i:i+n]` is a word that stands as one token (what precedes is not a character of names or `% @ ! # ^ "`, and what follows is not a character of names; a word written right after `=` `,` `(` and the like also counts) / the position of the first of `words` that stands so / whether there is one / whether the end is one | `statements` (the nested `continues`), `_global_needs_more`, `emit_global` |
| `top_level_name_only(a)` / `statement_starts(line)` / `switch_starts(acc)` | Whether the whole line is only a name with `% @ $ ! ^` / whether the line is the beginning of a module-level statement (a word of `STATEMENT_KEYWORDS`, or a name and `=`) / whether it is a `switch` statement (it may come after `%name =`) | `statements` (the nested `continues`) |
| `_free_before(m, i)` / `_ident_before(m, k)` / `_digits_before(m, k)` / `_name_run_end(m, k)` / `_glued_int_at(m, i)` / `_glued_int(line)` / `_spacing_edits(m)` | The parts of the normalization of white space (4.8.42): whether `m[i]` is not in the middle of a word / the beginning of the run of identifier characters just before `k` / the beginning of the run of digits / the end of the run of name characters from `k` / whether `m[i]` is the `-` of `iN-D` / whether the line has one / the list of the 6 kinds of edits | `normalize_spacing`, `_spacing_segments`, `_may_need_spacing` |
| `_digit_before(line, sub)` / `_glued_quote(line)` | Whether there is a place where a digit comes just before `sub` / whether there is an opening quote stuck to a name character | `_may_need_spacing` |
| `_split_plain(src)` / `_with_strings(...)` / `tokenize(src)` | The tokens of instructions (4.10.1) | `Toks` |
| `_md_split_plain(text)` / `md_tokens(text)` / `_has_md_spacing_chars(text)` | The tokens of the text of metadata (4.9.2) / whether it contains white space or symbols | `canonical_metadata`, `canonical_metadata_text` |

---

## 4. Description of each function

For each function, the signature, the role, the processing, and the callers and callees are given. Only the functions and classes of this file are listed as callers and callees (the functions of `re` and `etree` and the methods of `str` are not listed). A call through `_HANDLERS` is written as "`emit_instruction` (through `_HANDLERS`)". A nested function is described under the function that contains it.

### 4.1 lexical helpers

These are the low-level functions that handle string literals, brackets and commas, and the reading of types and parameter attributes. Most of the functions use `skip_string` to skip the inside of string literals. With this, `;` `,` `(` and the like inside a string are not mistaken for symbols of the syntax. The scanning is not done by looking at one character at a time in Python, but on a text in which the inside of strings is blanked with spaces (`_mask_strings`; positions do not change), jumping to the next wanted character with `str.find` and keeping the depth by counting with `str.count` the brackets in the stretch jumped over (`_top_level`: a generator that returns in order the positions of `target` outside brackets. `_depth_change(m, a, b)` subtracts the number of closing brackets from the number of the 4 kinds of opening brackets in `m[a:b]`. All run in C). The functions that only count brackets also count with `str.count` on the blanked text.

#### 4.1.1 `skip_string(s: str, i: int) -> int`

**Role** Returns the position after the end of the string literal that begins at the `"` of `s[i]`.

**Processing** Looks for the next `"` with `s.find('"', i + 1)` and returns the position after it. If no `"` is found, returns `len(s)`. `\` does not cancel `"`. As in `LLLexer::ReadString` of LLVM 18.1, a string ends at the first `"` that appears (the last paragraph of specification section 18.6).

**Callers** `strip_comment`, `emit_target_ext`, `_mask_strings`, `emit_signature`, `_read_constant`, `_skip_token`, `_in_string`, `_body_brace`, `_name_segments` **Callees** none

#### 4.1.2 `strip_comment(line: str) -> tuple[str, str]`

**Role** Divides one line into the code part and the comment part.

**Processing** Looks for the next `;` with `find`, and if there is no `"` before it, divides there and returns `(line[:i], line[i+1:])`. If there is a `"`, skips that string with `skip_string` and looks for `;` again beyond it. The comment part does not include the `;`. If there is no `;`, returns `(line, "")`. The caller decides whether there was a comment with `len(code) < len(line)` (so as to tell apart a line with only `;`, whose comment is the empty string).

**Callers** `typed_pointer_spans`, `written_slices`, `normalize_spacing`, `_spacing_segments`, `_may_need_spacing`, `_name_segments`, `irml_parse_module`, `canonical_metadata_text` **Callees** `skip_string`

#### 4.1.3 `match_bracket(s: str, i: int) -> int`

**Role** Returns the position after the closing bracket that matches the opening bracket at `s[i]`.

**Processing** Finds from `CLOSE_BRACKETS` the closing bracket for the kind of `s[i]` (one of `(` `[` `{` `<`), and, on the text with the inside of strings blanked (`_mask_strings`) if there is a `"`, jumps to the next closing bracket with `str.find` while counting with `str.count` the opening brackets of the same kind in the stretch jumped over, and returns the position after the one where the depth is back to 0. Brackets of other kinds are not counted. If it does not close, returns `len(s)`. If `s[i]` is not an opening bracket, `OPEN_BRACKETS.index` raises `ValueError`.

**Callers** `read_type`, `strip_param_attributes`, `attr_element`, `_constexpr_parts`, `_read_constant`, `_skip_token`, `emit_signature`, `emit_debug_record`, `emit_metadata_value`, `render_value_type`, `emit_global`, `emit_attribute_group`, `_body_brace` **Callees** `_mask_strings`

#### 4.1.4 `split_top_level(s: str, sep: str = ",") -> list[str]`

**Role** Splits a string at the separator characters that are outside brackets and strings.

**Processing** If `s` has neither `"` nor brackets (whatever `sep` is), returns the parts of `s.split(sep)`, each with `strip(WS)` applied (`[]` for an `s` of only white space). Otherwise it cuts, on the text with the inside of strings blanked, at the positions of `sep` at depth 0 that `_top_level` returns (the depth goes up by 1 at `(` `[` `{` `<` and down by 1 at `)` `]` `}` `>`; the kinds are not distinguished), and returns the parts, each with `strip(WS)` applied. `sep` is other than a space (because the inside of blanked strings becomes spaces). The last part is added if it is not empty or if there was one or more parts before it. So the empty string gives `[]`, and `"a,"` gives `["a", ""]`. Most of the callers skip empty parts.

`<` `>` are also counted as brackets, so it does not cut at commas inside a vector type `<4 x i32>` or a packed structure `<{ ... }>`. The IR of LLVM 18.1 has no `<` `>` as comparison operators.

**Callers** 21 functions (`struct_fields`, `attr_element`, `emit_target_ext`, `_struct_literal_items`, `_attach_initializer`, `_drop_second_type`, `fill_metadata_value`, `_fill_value_info`, the conversion functions of constant expressions `_emit_binary`, `_emit_cmp`, `_emit_aggregate` and `_emit_gep`, `emit_func_type`, `_emit_bundles`, `emit_signature`, `emit_debug_record`, `emit_uselistorder`, `emit_metadata_value`, `render_value_type`, `emit_global`, `irml_parse_module` and so on) **Callees** `_has_bracket`, `_mask_strings`, `_top_level`

#### 4.1.5 `bracket_delta(code: str) -> int`

**Role** Returns the difference between the opening and closing brackets in a string.

**Processing** 0 if there is neither `"` nor any of `()[]{}` (7 tests with `in`). If there are, the inside of strings is blanked with `_mask_strings` when there is a `"`, and the number of `)` `]` `}` is subtracted from the number of `(` `[` `{` with `str.count`. `<` `>` are not counted (`_depth`, described later, counts them).

**Callers** `FunctionBody.line` (whether the brackets of the instruction being gathered are closed) **Callees** `_mask_strings`

#### 4.1.6 `_is_name_char(c: str) -> bool`

**Role** Returns whether one character is a character that can be part of a keyword or a name (letters, digits and `-` `$` `.` `_`). The lexer of LLVM ends a word at any other character, so if the characters before and after a word are other characters, that word is one token. The docstring cites `isLabelChar` of LLVM.

**Callers** `find_top_level_word` **Callees** none

#### 4.1.7 `find_top_level_word(s: str, word: str) -> int`

**Role** Returns the position of the last of the occurrences of `word` as one token outside brackets and strings. −1 if there is none.

**Processing** −1 if there is no `word`. If there is, it looks, among the positions of `word` at depth 0 that `_top_level` returns on the text with the inside of strings blanked, for those where the character before is neither a name character (`_is_name_char`) nor `%` `@` `!` `#` `^` `"`, and the character after is not a name character. The ends of the string satisfy the condition. So a `to` with no white space around it, as in `)to i64`, is found, and the `to` inside `%to` or `@x.to` is not. The position is updated each time one is found, so the last is returned. It is used to find the `to` of a cast. A `to` inside an operand that is a constant expression (the inner `to` of `inttoptr (i64 add (i64 ptrtoint (ptr @g to i64), i64 8) to ptr)`) is inside brackets and so is not considered.

**Callers** `_emit_cast` **Callees** `_mask_strings`, `_top_level`, `_is_name_char`

#### 4.1.8 `read_type(s: str, i: int = 0) -> tuple[str | None, int]`

**Role** Reads one type that begins at `s[i]` and returns `(text of the type, next position)`. It is used in every place that separates a type from a value: the types of operands, return types, element types and so on.

**Processing**

1. Skips white space. At the end of the string, returns `(None, i)`
2. Reads the beginning of the type by its first character
    - `{` `[` `<`: up to the end of the bracket with `match_bracket` (a structure, an array, a vector, a packed structure)
    - `%`: a name that is `%"..."` or a run of `_NAME_CHARS` (a named type). If there is no name, `(None, start position)`
    - `target(`: a target extension type. From `(` to the end with `match_bracket`
    - Anything else: cuts out the run of identifier characters, and it is a type if `is_primitive` (`void` `i32` `ptr` and so on). Otherwise `(None, start position)`
3. Reads the suffixes that follow, repeatedly
    - `*`: a typed pointer (`i8*`)
    - `addrspace(N)` followed by `*`: a typed pointer (`i32 addrspace(1)*`)
    - The type read is `ptr` and `addrspace(N)` follows: `ptr addrspace(N)` (no `*` follows)
    - `( ... )` followed by `*` or `addrspace`: a pointer to a function type (`void (i32)*`)
4. Returns the range read, with `strip(WS)` applied

For a function type `void (i32)`, there is no `*` after it, so only `void` is read, and the next position is before `(`. The callers (`render_value_type`, `attr_element`) recognize a function type by the rest being only `( ... )`. Typed pointers can be read so that types are delimited correctly, and a typed pointer gives `IRMLError` in `check_typed_pointer` (section 2.3).

For something that cannot be read as a type (`0`, `true`, or `%x` read as a value, and so on), note that `%x` is read as a named type. The callers use it only in positions where both a type and a value are written.

**Callers** `attr_element`, `emit_target_ext`, `_attach_initializer`, `_check_struct_initializer`, `_drop_second_type`, `emit_special_constant`, `fill_metadata_value`, `_is_nested_array`, `_fill_value_info`, `emit_typed_value`, `_pointer_node`, the conversion functions of constant expressions (`_emit_binary`, `_emit_cast`, `_emit_cmp`, `_emit_gep`, `_emit_aggregate`), `_signature_starts`, `emit_signature`, `emit_uselistorder`, `emit_mdtuple_elem`, `render_value_type`, `emit_global`, `_global_needs_more` and so on **Callees** `match_bracket`, `_skip_ws`, `is_primitive`

#### 4.1.9 `strip_param_attributes(text: str) -> tuple[list[tuple[str, object]], str]`

**Role** Takes the parameter attributes (return attributes) from the beginning of a string such as `noundef align 8 %p`, and returns `(list of attributes, rest)` (specification section 6.4).

**Processing** If the first character is `%` `@` `-`, a digit, `<` `[` or `{`, it is the value itself and there are no attributes, so `([], text)` is returned (an attribute begins with a lower-case word or a string in quotes). Otherwise the following is repeated from the beginning.

1. If it begins with `"` and `string_attr_at` can read it (`"foo"` or `"k"="v"`), `(STRING_ATTR, (key, value or None))` is added
2. If the leading word (`[a-z_][a-z_0-9]*`) is not in `PARAM_ATTR_KEYWORDS`, it ends
3. If there is a `(` after the word, `(word, content)` is added with the content of the parentheses as the value (`dereferenceable(4)`, `byval(%struct.P)`, `align(8)`)
4. If the word is `align` `alignstack` `dereferenceable` `dereferenceable_or_null` and white space and digits follow, `(word, digits)` is added (`align 8`)
5. Otherwise an attribute without a value, `(word, "")`, is added

The list of attributes stays in the order written. If the value (`%p` and so on) begins with `%` or `@`, it stops by the condition of 2, so the name of a value is never mistaken for an attribute name.

**Callers** `emit_typed_value`, `_pointer_node`, `_signature_starts`, `emit_signature` **Callees** `match_bracket`, `string_attr_at`

---

### 4.2 named-type resolution

#### 4.2.1 `class WrittenInt(int)`

**Role** A number of elements that keeps the string as written (section 3.2).

**Callers (where it is created)** `TypeTable.peel`, `TypeTable.dimension_steps`

#### 4.2.2 `WrittenInt.__new__(cls, text: str)`

**Role** Makes it from the string of a number of elements.

**Processing** If `text` begins with `u0x`, the value is found from the 4th character on as hexadecimal, and otherwise as decimal; it is made as an `int`, and the original string is put into the `text` attribute. The form `s0x` is not handled (the number of elements is an unsigned integer, so `len_literal_at` accepts only `u0x`, and this form is never passed).

**Callers** The 2 methods above, in the form `WrittenInt(...)` **Callees** none

#### 4.2.3 `WrittenInt.__str__(self) -> str`

**Role** Returns the string as written, `self.text`. Since `el()` writes the content with `str()`, it is output as in `<len>u0x10</len>` (specification section 18.6).

**Callers** `el` and others, through `str()` **Callees** none

#### 4.2.4 `struct_fields(type_text: str) -> list[str] | None`

**Role** Returns the list of the types of the fields from the text of a structure type. `None` if it is not a structure.

**Processing** For `<{ ... }>` the outer `<` `>` are removed. If it is not `{ ... }`, `None` is returned. The inside of `{` `}` is split with `split_top_level`, and the non-empty parts are returned. `{}` gives an empty list, which is distinct from `None`. A named type (`%struct.P`) is not expanded and so gives `None`.

**Callers** `is_aggregate_type`, `_render_core`, `_attach_initializer`, `emit_type_definition` **Callees** `split_top_level`

#### 4.2.5 `class IRMLError(Exception)`

**Role** An error of the input that aborts the conversion (section 3.3, specification section 18.5). It has no methods.

**Callers (where it is raised)** `_uint`, `attr_element`, `emit_target_ext`, `_check_struct_initializer`, `_attach_initializer`, `_drop_second_type`, `emit_type_definition`, `FunctionBody.line`, `FunctionBody.flush`, `FunctionBody.finish`, `check_typed_pointer`, `irml_parse_module`, `main`

#### 4.2.6 `class TypeTable`

**Role** The table of the definitions of named types (section 3.1).

**Callers (where it is created)** `irml_parse_module` (one per module). `attr_element`, `emit_target_ext`, `emit_metadata_value` and `metadata_def` make an empty `TypeTable()` when `table` is not given

#### 4.2.7 `TypeTable.__init__(self) -> None`

**Role** Makes the empty dictionaries `self.defs`, `self.pending` and `self.checks` (section 3.1).

#### 4.2.8 `TypeTable.add(self, name: str, definition: str) -> None`

**Role** Registers the type name and the right-hand side of the definition, each with `strip(WS)` applied. If the same name comes twice, the later one overwrites. If the definition is a packed structure (begins with `<{`), the `<structure>` elements that were made as references to this name before the definition and recorded in `pending` are renamed to `packed_structure` (otherwise the record is discarded). If there are checks handed over for this name (`checks`), all are run (section 2.3).

**Callers** `emit_type_definition` **Callees** none (it runs the check functions handed to `checks`)

#### 4.2.9 `TypeTable.is_packed(self, name: str) -> bool`, `TypeTable.structure(self, parent, name) -> etree._Element`, `TypeTable.when_defined(self, name, check) -> None`, `TypeTable.finish(self) -> None`

**Role** `is_packed` returns whether `name` is defined as a packed structure `<{ ... }>` (specification sections 5.2 and 5.5; true if the right-hand side of the definition begins with `<{`, false for a name that is not registered). `structure` makes in `parent` and returns the element for a reference to the type name `name`: `<packed_structure>` or `<structure>` according to the definition if there is one, and if there is none `<structure>`, recorded in `pending` (`add` renames it when the definition comes). `when_defined` runs `check()` on the spot if `name` is registered, and hands it to `checks` if not. `finish` runs all the checks still handed over (it is called at the end of the module, and the check of the initializer of a type name without a definition raises `IRMLError`).

**Callers** `is_packed`: `_attach_initializer` (inside a check handed over). `structure`: `_render_core`. `when_defined`: `_attach_initializer`. `finish`: `irml_parse_module` **Callees** none

#### 4.2.10 `TypeTable.peel(self, type_text: str | None) -> tuple[list[int], str]`

**Role** Peels off the dimensions of an array from the outside and returns `(list of dimensions, core type)` (specification section 7.1).

**Processing** While `array_type` (`[N x T]`) can read it, `N` is added as a `WrittenInt` and the process moves on to `T` (at most 64 levels). It stops at a vector, a structure or a named type, and does not expand a named type either. `[2 x %class.bm1]` gives `([2], "%class.bm1")`.

**Callers** `render_type`, `_render_core` (the element type of a vector) **Callees** `WrittenInt`, `array_type`

#### 4.2.11 `TypeTable.dimension_steps(self, type_text: str | None) -> tuple[list[tuple[int, str]], str]`

**Role** Peels off the dimensions of an array like `peel`, and also returns the element type left at each level.

**Processing** `[10 x [6 x double]]` gives `([(10, "[6 x double]"), (6, "double")], "double")`. The peeling is the same as in `peel`.

**Callers** `emit_len_info`, `_is_nested_array`, `_fill_value_info` **Callees** `WrittenInt`, `array_type`

---

### 4.3 XML helpers

#### 4.3.1 `sanitize_tag(name: str) -> str`

**Role** Turns a string into a form that can be used as an XML element name (specification chapter 19).

**Processing** The result is memoized in the dictionary `_TAGS`, and for the same name the memoized result is returned (there are a few hundred kinds of names but tens of thousands of calls; since a name may come from the input, the dictionary is limited to 10,000 entries). For a new name, the white space at both ends is removed, and the characters other than `_TAG_SAFE` (letters, digits, `_` `.` `-`) are replaced with `_`. If the result is empty or does not begin with a letter or `_`, `_` is put at the beginning.

**Callers** `el`, `attr_element`, `describe_type`, `emit_value`, `emit_typed_value`, `build_flag_nodes`, `typed_value`, `typed_value_to`, `emit_instruction`, `emit_debug_record`, `emit_metadata_value` **Callees** none

#### 4.3.2 `el(parent: etree._Element, tag: str, text=None) -> etree._Element`

**Role** Adds a child element to `parent` and returns it. Almost all elements are made with this function.

**Processing** Adds with `etree.SubElement` a child element named `sanitize_tag(tag)` (a memoized name is looked up directly in the dictionary `_TAGS` without calling `sanitize_tag`). If `text` is not `None` and `str(text)` is not empty, that is the content. Passing the empty string gives an empty element (`<constraints/>` and so on).

**Callers** About 50 functions (most of the functions that make the elements of types, values, instructions and the module level) **Callees** `sanitize_tag`

---

### 4.4 attributes whose argument is decomposed

The separator heading is about attributes, but under this separator, after making attributes into elements (4.4.1 to 4.4.6), there are also the functions for describing types (4.4.7 to 4.4.14) and for placing the initializers of global variables (4.4.15 to 4.4.19).

#### 4.4.1 `_uint(text: str, what: str) -> str`

**Role** Confirms that the argument of an attribute is an unsigned integer and returns it as a decimal string.

**Processing** If `text` with the white space at both ends removed is not only decimal digits (`is_digit`), `IRMLError` is raised with `what` attached. If it is, `str(int(t))` is returned, so leading zeros are dropped (`007` → `7`).

**Callers** `attr_element` (`allocsize`, `vscale_range`) **Callees** `IRMLError`

#### 4.4.2 `attr_element(name: str, content: str | None, table: TypeTable | None = None) -> etree._Element`

**Role** Makes one attribute as an element without a parent. For the attributes of `STRUCTURED_ATTRS` the arguments are decomposed into child elements (specification section 6.3 "Attributes whose arguments are decomposed", section 6.4, chapter 13).

**Processing** The element name is `sanitize_tag(name)`. `c` is `content` with the white space at both ends removed.

- `name` is not in `STRUCTURED_ATTRS`, or `c` is empty: `c` is the content (an empty element if empty). `uwtable(sync)` → `<uwtable>sync</uwtable>`, `align 8` → `<align>8</align>`, `noundef` → `<noundef/>`
- `TYPE_ATTRS` (`byval` and so on): if `c` has the form `type ( ... )`, that is, a function type, a child element `<type>` is made and `<function>` is put with `render_value_type`. Otherwise `<type>` is put with `describe_type(node, c, tbl)` (specification sections 6.4 and 7.10). `tbl` is `table`, or `_TABLE` if there is none, or an empty `TypeTable` if there is not that either
- `memory`: split into items with `split_top_level`, and each item is divided into location and kind with `partition` at `:` (if there is no `:`, the whole is the kind). If the kind is not in `MOD_REF_KINDS`, or there is a `:` and the location is neither `argmem` nor `inaccessiblemem`, `IRMLError`. An item without a location (the default kind) sets all three locations to that kind. If an item without a location comes after an item with a location, `IRMLError`. Last, `<default>` `<argmem>` `<inaccessiblemem>` are all output in this order (the initial value is `none`)
- `nofpclass`: if it is one number, that is the bit mask (`IRMLError` if it is 0 or has a bit beyond `0x3FF`). If it is a list of names, the bits of each name are found with `FP_CLASS_NAMES` and ORed together (`IRMLError` for an unknown name). Then `FP_CLASS_NAMES` is looked at from the beginning, each name whose bits are all in the mask is output as an empty element, and its bits are removed from the mask. With this, the merged names, as in the IR printer (`snan qnan` → `<nan/>`), come out in the order of the output
- `allocsize`: the 1 or 2 arguments are checked with `_uint` and become `<elem_size>` and `<num_elems>`. `IRMLError` if the number of arguments is different
- `vscale_range`: the 1 or 2 arguments become `<min>` and `<max>`. If there is 1, `<max>` has the same value as `<min>`
- `allockind`: `IRMLError` if it is not `"..."`. The content is split at commas, and `IRMLError` if there is a word not in `ALLOC_KINDS`. The words present are output as empty elements in the order of `ALLOC_KINDS`

For the attributes of `STRUCTURED_ATTRS` other than `TYPE_ATTRS`, `c` is attached to the element as `IMPLIED_ATTR` (section 3.5). The decomposed child elements have a different form from the original arguments, so this makes the original arguments consumed in the check of the remainder.

```llvm
attributes #0 = { memory(argmem: read) nofpclass(snan qnan inf) allocsize(0,1) }
```

```xml
<attribute_group>
  <id>#0</id>
  <memory>
    <default>none</default>
    <argmem>read</argmem>
    <inaccessiblemem>none</inaccessiblemem>
  </memory>
  <nofpclass><nan/><inf/></nofpclass>
  <allocsize><elem_size>0</elem_size><num_elems>1</num_elems></allocsize>
</attribute_group>
```

**Callers** `emit_param_attrs`, `emit_attribute_group` (neither passes `table`) **Callees** `sanitize_tag`, `TypeTable`, `read_type`, `match_bracket`, `render_value_type`, `describe_type`, `split_top_level`, `el`, `_uint`, `IRMLError`

#### 4.4.3 `emit_param_attrs(parent: etree._Element, attrs: list[tuple[str, object]]) -> None`

**Role** Adds the list of attributes that `strip_param_attributes` returned as child elements of `parent`, in the order written (specification section 6.4).

**Processing** For an item of `STRING_ATTR`, `emit_string_attr(parent, key, value)`; for the others, `attr_element(name, value or None)` is added to `parent`.

**Callers** `emit_typed_value`, `_pointer_node`, `pointer_node`, `pointer_node_to`, `typed_value`, `typed_value_to`, `h_call` (`<ret_attrs>`), `emit_signature` (`<ret_attrs>` and `<arg>`) **Callees** `emit_string_attr`, `attr_element`

#### 4.4.4 `emit_string_attr(parent: etree._Element, key: str, value: str | None) -> etree._Element`

**Role** Adds a string attribute as `<string_attr><key>..</key>[<value>..</value>]</string_attr>` (specification chapter 13, section 6.4).

**Processing** The content of `<key>` is `key` (an empty element if empty). If `value` is not `None`, `<value>` is added (the empty element `<value/>` for the empty string). `"key"` and `"key"=""` are distinguished by this difference. The key and the value are made with `etree.SubElement` without going through `el`, so the element names are not converted.

**Callers** `emit_param_attrs`, `emit_attribute_group` **Callees** none

#### 4.4.5 `emit_metadata(parent: etree._Element, items: list[tuple[str, str]]) -> etree._Element`

**Role** Makes the list of metadata attachments into `<metadata>` (specification section 9.4). `<metadata/>` is made even when there are no items.

**Processing** For each item, `<data><name>name</name><value>value</value></data>` is added (the element names are fixed, so they are made directly with `etree.SubElement` without going through `sanitize_tag`). The value is the string as written, even for a node written in place (`!{...}`, `!DILocation(...)`).

**Callers** `emit_instruction`, `emit_signature`, `emit_global` **Callees** none

#### 4.4.6 `emit_attrs(parent: etree._Element, groups: list[str]) -> etree._Element`

**Role** Makes the list of attribute group references into `<attrs><attribute>#N</attribute>...</attrs>` (specification section 9.3). `<attrs/>` is made even when empty.

**Callers** `emit_instruction`, `emit_signature`, `emit_global` **Callees** `el`

#### 4.4.7 `emit_len_info(node, type_text, table, leading=None) -> etree._Element`

Signature: `emit_len_info(node: etree._Element, type_text: str | None, table: TypeTable, leading: int | None = None) -> etree._Element`

**Role** Adds a `<len_info>` with a `<len>` for each dimension of the type (specification sections 7.2 and 11.1). The element type is added by the caller as a sibling of `<len_info>`.

**Processing** Lists the dimensions of `table.dimension_steps(type_text)`. If there is a `leading`, it is added at the head. If there is no dimension at all, it is `[1]`. No call passes the argument `leading`.

**Callers** `_fill_value_info` **Callees** `TypeTable.dimension_steps`, `el`

#### 4.4.8 `emit_target_ext(parent: etree._Element, text: str, table: TypeTable | None) -> etree._Element`

**Role** Makes a target extension type `target("name", types..., integers...)` into `<target_ext>` (specification section 7.3).

**Processing**

1. Takes out the inside of the parentheses with `target_ext_inner` and splits it into arguments with `split_top_level`
2. If the first argument is not one string `"..."`, `IRMLError`
3. Makes `<target_ext>` and puts the name without its quotes into `<name>`
4. Of the remaining arguments, those of only decimal digits (`is_digit`) are integer parameters. If a non-integer argument comes after an integer parameter, `IRMLError`. A non-integer argument is read with `read_type`, and if it cannot be read as a type or something is left after the type, `IRMLError`
5. If there are type parameters, `<type_params>` is made and a core type element is put for each with `render_type`. If there are integer parameters, `<int_params>` is made and `<int>` elements are listed

**Callers** `emit_scalar_type` **Callees** `split_top_level`, `skip_string`, `IRMLError`, `el`, `read_type`, `render_type`, `TypeTable`, `target_ext_inner`

#### 4.4.9 `emit_scalar_type(parent, text, tag="type", table=None) -> etree._Element`

Signature: `emit_scalar_type(parent: etree._Element, text: str | None, tag: str = "type", table: TypeTable | None = None) -> etree._Element`

**Role** Adds a scalar type as the string of `<type>` (specification sections 7.3 and 7.10).

**Processing** If the text begins with neither `ptr` nor `target`, it is neither of the next two, so a `<type>` with the text as content is added and returned (almost all scalar types; the test is not made by the presence of a space because what is between `ptr` and `addrspace` may be a tab). Otherwise as follows.

- `ptr addrspace(N)` (the number between `addrspace(` and `)` after `ptr`): `<type>ptr</type>` is added, and `<addrspace>N</addrspace>` is added as its sibling
- `target(...)`: `<type>` is made, and `<target_ext>` is put inside it with `emit_target_ext`
- Anything else: a `<type>` with the text as content (an empty element if empty)

The element name can be changed with `tag`, but no call passes anything other than the default to `tag`. What is returned is the `<type>` element (not `<addrspace>`).

**Callers** `describe_type`, `_element_type`, `_render_core` **Callees** `el`, `emit_target_ext`, `target_ext_inner`

#### 4.4.10 `is_aggregate_type(text: str | None) -> bool`

**Role** Returns whether a type is an array, a vector, an unnamed structure (including a packed structure) or a named type.

**Processing** False if the first character is none of `[` `<` `{` `%` (all four kinds begin with these). If it is one of them, true if any of `array_type`, `vector_type`, `struct_fields(t) is not None` and `is_local_name` holds. Every named type is regarded as a structure (because the type definitions of LLVM 18.1 are structures only; specification section 5.4).

**Callers** `describe_type`, `_element_type`, `fill_value` **Callees** `struct_fields`, `array_type`, `is_local_name`, `vector_type`

#### 4.4.11 `describe_type(parent, type_text, table, tag="type") -> etree._Element`

Signature: `describe_type(parent: etree._Element, type_text: str | None, table: TypeTable, tag: str = "type") -> etree._Element`

**Role** Writes the type in the position of `<type>` (specification section 7.10). It is used for all types other than in the positions where a core type element is put directly (specification section 7.7): the types of the operands of instructions, return types, parameter types and so on.

**Processing** If it is one word of a primitive type (`is_primitive`: `i32`, `ptr`, `double` and so on; most types), that word is put into `<type>` and returned (the same as what `emit_scalar_type` makes, without calling `is_aggregate_type` and `emit_scalar_type`). Otherwise, if `is_aggregate_type` is false (a scalar), `<type>string</type>` with `emit_scalar_type` (with `<addrspace>` after it for `ptr addrspace(N)`). If true, `<type>` is made and a core type element is put inside it with `render_type`. No call passes anything other than the default to `tag`.

```llvm
%e = extractvalue { i32, i8 } %agg, 0
```

```xml
<type>
  <structure>
    <var><type>i32</type></var>
    <var><type>i8</type></var>
  </structure>
</type>
```

**Callers** 31 functions (`attr_element`, `emit_typed_value`, `_pointer_node`, the functions that read tokens such as `typed_value` and `pointer_node`, many of the conversion functions of instructions, `emit_func_type`, `emit_signature`, `emit_uselistorder`, `emit_mdtuple_elem`, `render_value_type`, `emit_global`) **Callees** `is_aggregate_type`, `emit_scalar_type`, `render_type`, `is_primitive`, `sanitize_tag`

#### 4.4.12 `_element_type(parent, core, fallback, table) -> etree._Element`

Signature: `_element_type(parent: etree._Element, core: str | None, fallback: str | None, table: TypeTable) -> etree._Element`

**Role** Adds the element type that is put after `<len_info>`, always as `<type>` (specification section 7.2).

**Processing** If `core` is a scalar, `emit_scalar_type(parent, core or fallback)`. Otherwise `<type>` is made and the element of the vector or structure is put inside it with `_render_core(..., wrap_scalar=False)`.

**Callers** `render_type`, `_fill_value_info` **Callees** `is_aggregate_type`, `emit_scalar_type`, `_render_core`

#### 4.4.13 `_render_core(parent, core, fallback, table, wrap_scalar) -> etree._Element`

Signature: `_render_core(parent: etree._Element, core: str, fallback: str | None, table: TypeTable, wrap_scalar: bool) -> etree._Element`

**Role** Adds the core type left after the dimensions are peeled off, as a core type element (specification sections 7.1, 7.3 to 7.5, and 5.5).

**Processing** The tests are made in the following order.

1. A vector (`vector_type`): `<vector>` is made, and the number of elements is put into `<len>` as written. If there is `vscale x`, `vscale="true"` is attached to `<len>`. The element type is passed through `table.peel` and `<type>` is added with `emit_scalar_type` (with `<addrspace>` too for `ptr addrspace(N)`)
2. A named type that begins with `%`: with `TypeTable.structure`, `<packed_structure>` is made if the definition is a packed structure, and `<structure>` otherwise (including when there is no definition yet; if a definition `<{ ... }>` comes later, `TypeTable.add` renames it; section 2.3), with `<type>type-name</type>` inside it. The definition is not expanded
3. An unnamed structure (`struct_fields` is not `None`): `<packed_structure>` is made if it begins with `<{`, and `<structure>` otherwise, and a core type element is put for each field with `render_type`
4. A scalar with `wrap_scalar` true: `<var>` is made and `<type>` is put inside it with `emit_scalar_type`
5. A scalar with `wrap_scalar` false: `<type>` is put directly with `emit_scalar_type`

What is returned is the core type element made (`<type>` in 5).

**Callers** `render_type`, `_element_type` **Callees** `el`, `TypeTable.peel`, `TypeTable.structure`, `emit_scalar_type`, `render_type`, `struct_fields`, `vector_type`

#### 4.4.14 `render_type(parent, type_text, table, leading=None, leading_type=None, initializer=None, top=True, implied=None) -> etree._Element`

Signature: `render_type(parent: etree._Element, type_text: str | None, table: TypeTable, leading: str | int | None = None, leading_type: str | None = None, initializer: str | None = None, top: bool = True, implied: list[str] | None = None) -> etree._Element`

**Role** Adds a type as one core type element. It is the central function of the description of types (specification chapter 7). The initializers of global variables and the values of aggregate constants in the position of a value are also put through this function.

**Processing**

0. If there is neither `leading` nor `initializer` and `type_text` is one word of a primitive type (`is_primitive`), `<var><type>word</type></var>` when `top` is true, or `<type>word</type>` when false, is made directly and returned (the same as what the following steps make; most of the types of `load`, `store` and `alloca` are of this kind)
1. Gets the list of dimensions and the core type with `table.peel(type_text)`. If there is a `leading` (the number of elements of `alloca`), it is added at the head of the dimensions
2. If there are dimensions, `<array>` is made, and a `<len>` for each dimension is listed in `<len_info>`
    - If the first dimension is `leading` and there is a `leading_type`, the `type` attribute is attached to that `<len>` (specification sections 7.2 and 10.3)
    - If a dimension is not an integer literal (`is_int_literal`), `dynamic="true"` is attached. If it is `leading`, the text of `<len>` is cleared and rewritten as a value with `fill_value`. If the number of elements is a constant expression, the element of the constant expression goes inside `<len>`
    - Then `<type>` of the element type is added with `_element_type`
3. If there are no dimensions, a core type element is added with `_render_core(..., wrap_scalar=top)`. No call passes `top`, so it is always true. A scalar is wrapped in `<var>`
4. If `initializer` is not `None`, the initializer is put inside the element made, with `_attach_initializer`. For an array the text of the type is not passed, and otherwise the core type is passed

```llvm
%x = alloca i8, i64 ptrtoint (ptr @g to i64), align 16
```

```xml
<alloca>
  <output>%x</output>
  <array>
    <len_info>
      <len type="i64" dynamic="true">
        <ptrtoint>
          <type>ptr</type>
          <input>@g</input>
          <to><type>i64</type></to>
        </ptrtoint>
      </len>
    </len_info>
    <type>i8</type>
  </array>
  <align>16</align>
  <metadata/>
</alloca>
```

**Callers** `emit_target_ext`, `describe_type`, `_render_core`, `_attach_initializer`, `emit_special_constant`, `fill_metadata_value`, `fill_value`, `_fill_value_info`, `h_alloca`, `h_gep`, `h_load_atomic`, `h_store_atomic`, `_emit_gep`, `emit_type_definition`, `render_value_type`, `emit_global` **Callees** `TypeTable.peel`, `el`, `fill_value`, `_element_type`, `_render_core`, `_attach_initializer`, `is_int_literal`, `is_primitive`

#### 4.4.15 `_struct_literal_items(text: str) -> list[str] | None`

**Role** Returns the list of the elements of a constant of a structure, `{ T v, ... }` / `<{ T v, ... }>`. `None` if it is not a constant of a structure.

**Processing** Removes the outer brackets (2 characters each for `<{` `}>`, 1 character each for `{` `}`), splits with `split_top_level`, and returns the non-empty elements.

**Callers** `_attach_initializer` **Callees** `split_top_level`

#### 4.4.16 `_same_type(a: str | None, b: str | None) -> bool`

**Role** Compares the texts of two types with all white space removed.

**Callers** `_check_struct_initializer`, `_drop_second_type` **Callees** none

#### 4.4.17 `_check_struct_initializer(fields, packed, init, items, what) -> None`

Signature: `_check_struct_initializer(fields: list[str], packed: bool, init: str, items: list[str], what: str) -> None`

**Role** Matches the initializer (or constant) of a structure against the type of the structure, and raises `IRMLError` if they do not agree (specification chapter 11 "The initializer of a structure", section 18.5). It examines the same 3 points as the check that the IR parser of LLVM 18.1.3 makes.

**Processing** (1) That the number of elements equals the number of fields, (2) that whether the initializer begins with `<{` agrees with `packed`, (3) that the type at the head of each element (`read_type`) equals the type of the field under `_same_type`. The text of the error includes `what` (the type name or the text of the type).

**Callers** `_attach_initializer` **Callees** `read_type`, `_same_type`, `IRMLError`

#### 4.4.18 `empty_aggregate(value: str) -> str`

**Role** Replaces an aggregate constant without elements with the form that the IR printer of LLVM 18.1 writes (specification section 7.6).

**Processing** Returns `undef` for `[ ]`, and `zeroinitializer` for `{ }` and `<{ }>` (whatever the white space inside the brackets). Otherwise returns `value` as it is. `<` and `>` are removed one at a time with `removeprefix` and `removesuffix`, so `<{ }` and `{ }>` also give `zeroinitializer`, but there is no such input in the IR of LLVM 18.1.

**Callers** `_attach_initializer`, `fill_value` **Callees** none

#### 4.4.19 `_attach_initializer(node, init, table, implied, type_text=None) -> None`

Signature: `_attach_initializer(node: etree._Element, init: str, table: TypeTable, implied: list[str] | None, type_text: str | None = None) -> None`

**Role** Puts the initializer of a global variable (and an aggregate constant in the position of a value) inside the core type element `node` that expresses the type (specification sections 7.6 and 11.1, chapter 11).

**Processing** `init` is passed through `empty_aggregate`, and if it is empty nothing is done. The tests are made in the following order.

1. `node` is `<structure>` or `<packed_structure>`, and `init` is a constant of a structure (`_struct_literal_items` is not `None`)
    - **Named type** (`node` has a `<type>` child and no core type element child): the match against the type definition is passed to `TypeTable.when_defined` (run on the spot if there is a definition, and otherwise when the definition comes; section 2.3): the definition is looked up in `table.defs` and the fields are obtained with `struct_fields`. If there is no definition or it is not a structure (`opaque` and so on), `IRMLError`. They are matched with `_check_struct_initializer`. Apart from the match, for each element of the initializer, `render_type(node, type, initializer=value, implied=implied)` is called with the type of that element, and the member elements are made after `<type>`
    - **Unnamed structure** (`type_text` is a structure): after matching with `_check_struct_initializer`, the member elements already there (made from the type by `render_type`), the fields and the elements of the initializer are paired up, and `_attach_initializer` is called recursively for each member. The types of the elements of the initializer do not appear a second time in the output, so if `implied` is given, the text of the type is added (a type that contains `*` is not added)
2. `init` is `[ ... ]`: `<value_info>` is put with `emit_value_info` (specification section 11.1)
3. `node` is `<vector>` and `init` is `<...>` (not `<{`): `<value_info>` is made, and for each element `<var>` and the like is put with `render_type(value_info, element type, initializer=value, implied=implied)` (specification section 7.6)
4. Anything else: `<value>` is made and filled with `fill_value(<value>, None, init, table)`. `zeroinitializer` and the like become strings, and a constant expression becomes the element of the constant expression. No type is passed, so an aggregate constant is never decomposed here

In the test of 1, even when `node` is a structure, `zeroinitializer` as `init` goes on to 4. For an unnamed structure, if `type_text` is not a structure (when the caller does not pass the type, as for an array, and so on), it goes on to 2 and later.

**Callers** `render_type`, itself (recursion) **Callees** `empty_aggregate`, `_struct_literal_items`, `struct_fields`, `IRMLError`, `_check_struct_initializer`, `TypeTable.when_defined`, `TypeTable.is_packed`, `read_type`, `render_type`, `emit_value_info`, `split_top_level`, `fill_value`

---

### 4.5 values: aggregate constants and constant expressions in a value slot

These are the functions that write the content of the position of a value (`<value>`, `<input>`, `<input1>`, `<ptr>`, `<func_name>` and so on) (specification section 9.5). The center is `fill_value`, which dispatches to the other functions according to the form of the value.

#### 4.5.1 `_constexpr_parts(text: str) -> tuple[str, list[str], str] | None`

**Role** Divides a constant expression of the form `op [words...] ( content )` into `(op, list of words, content)`. `None` if it is not a constant expression.

**Processing** `None` if the leading word of lower-case letters (not followed directly by a name character) is not in `CONSTEXPR_OPS`. What is between the word and the first `(` is split at white space into the list of words, and `None` if not all are `[a-z_]+`. `None` if something is left after the `)` that matches the `(`. `getelementptr inbounds (i8, ptr @g, i64 1)` gives `("getelementptr", ["inbounds"], "i8, ptr @g, i64 1")`, and `icmp eq (ptr @a, ptr @b)` gives `("icmp", ["eq"], "ptr @a, ptr @b")`.

**Callers** `emit_constexpr` **Callees** `match_bracket`, `word_at`

#### 4.5.2 `_drop_second_type(inner: str, text: str) -> tuple[str, str]`

**Role** Removes the second type from the two operands `T a, T b` of a constant expression of a comparison or a binary operation, and returns `("T a, b", "T")` (specification section 9.5).

**Processing** Splits `inner` with `split_top_level`, and if there are not two, returns `(inner, "")` as it is. The types at the head of the two operands are read with `read_type`, and if they differ under `_same_type`, `IRMLError` is raised (specification section 18.5). If they are equal, the string without the second type, and the removed type, are returned. The caller puts the removed type into `IMPLIED_ATTR`.

**Callers** `emit_constexpr` **Callees** `split_top_level`, `read_type`, `_same_type`, `IRMLError`

#### 4.5.3 `emit_constexpr(parent: etree._Element, text: str, table: TypeTable) -> etree._Element | None`

**Role** Adds a constant expression to `parent` as the element of the instruction of the same name (specification section 9.5). If it is not a constant expression, does nothing and returns `None`.

**Processing**

1. Divides it with `_constexpr_parts`. If that is `None`, returns `None`
2. `icmp` / `fcmp`: no flags. The second type is removed with `_drop_second_type`, and the list of words (the condition of the comparison, `eq` and so on) is put back in front, giving the same form as the instruction, `eq ptr @a, @b`
3. `add` `sub` `mul` `shl` `xor`: the list of words is the flags, and the second type is removed with `_drop_second_type`
4. Anything else: the list of words (`inbounds` and so on) is the flags, and the content is the operands as it is
5. Makes an `Instruction`, sets `opcode` `source` `flags` `rest`, adds to `parent` an element named after the opcode, and calls the conversion function. The conversion function is looked up in `_HANDLERS`, and if absent `_emit_binary` is used for `BINARY_OPS` and `_emit_cast` otherwise
6. All the `<output>` elements that the conversion function made are removed (a constant expression has no result). The flag elements made with `build_flag_nodes` are inserted at the beginning
7. If the second type was removed, that type is put into `IMPLIED_ATTR`

Unlike an instruction, it does not go through `emit_instruction`, so no `<metadata>` or `<attrs>` is attached, and the check of the remainder is not made for this element alone either (it is included in the check of the whole statement that contains the constant expression). An exception raised inside the conversion function is not caught either.

```llvm
%a = load i32, ptr getelementptr inbounds ([4 x i32], ptr @g, i64 0, i64 1), align 4
```

```xml
<ptr>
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
</ptr>
```

**Callers** `fill_value` **Callees** `_constexpr_parts`, `_drop_second_type`, `Instruction`, the conversion functions of `_HANDLERS` (`_emit_gep`, `_emit_cmp`, `_emit_aggregate`), `_emit_binary`, `_emit_cast`, `build_flag_nodes`

#### 4.5.4 `emit_special_constant(node: etree._Element, v: str, table: TypeTable) -> bool`

**Role** Makes the constants with a keyword, `blockaddress`, `dso_local_equivalent`, `no_cfi` and `splat`, into elements (specification section 9.5). Returns `False` if it is none of them.

**Processing**

- `blockaddress(@f, %bb)` (the inside of the parentheses is split into two at the comma, and `whole_name` confirms that they are names with `@` and `%`): `<blockaddress><func_name>@f</func_name><block_ref>%bb</block_ref></blockaddress>`
- `dso_local_equivalent @f` / `no_cfi @f` (white space after the keyword, and a name with `@` by `whole_name`): inside the element named after the keyword, `<func_name>` for `dso_local_equivalent` and `<name>` for `no_cfi`
- `splat (T v)`: the content is divided into a type and a value with `read_type`, and if both are there, `<splat>` is made, and the core type element with the value in it is put inside with `render_type(..., initializer=v)`. `splat` is a provisional definition (specification section 1.1)

**Callers** `fill_value` **Callees** `el`, `read_type`, `render_type`, `whole_name`

#### 4.5.5 `fill_metadata_value(node: etree._Element, v: str, table: TypeTable) -> None`

**Role** Writes a value of type `metadata` (metadata passed as an argument of a call and so on) inside `node` (specification section 9.5 "A value of type `metadata`"). It is also used for the arguments of debug records (specification section 10.16).

**Processing**

- `!DIArgList(...)`: `<DIArgList>` is made, and for each argument `<arg>` is put with `emit_typed_value(..., "arg", ...)`
- `!DIExpression(...)`: `<DIExpression>` is put with `emit_metadata_value` (a `<value>` for each argument)
- Something that does not begin with `!` and can be divided into a type and a value (`i32 %n`): the core type element with the value in it is put with `render_type(..., initializer=value)`
- Anything else (`!3`, `!"s"`, `!{...}` and so on): the string as written is the content of `node`

**Callers** `fill_value`, `emit_debug_record` **Callees** `split_top_level`, `emit_typed_value`, `emit_metadata_value`, `read_type`, `render_type`

#### 4.5.6 `fill_value(node: etree._Element, type_text: str | None, value: str, table: TypeTable) -> None`

**Role** Writes a value inside the element `node` of the position of a value. `type_text` is the type of that value (if known) (specification section 9.5).

**Processing** The white space at both ends of `value` is removed, and if it is empty nothing is done. One that begins with `[` `{` `<` is passed through `empty_aggregate` (which turns an empty aggregate constant into the printed form). The tests are made in the following order.

1. `type_text` is `metadata`: `fill_metadata_value`
1'. The value does not begin with `[` `{` `<` and contains neither `(` nor a space nor a tab (a name, a number, a keyword, a string): the string as written is the content of `node`, and it ends. The forms of 2 to 4 all contain a bracket or white space, so a value that ends here is never one of them (the same result as 5 is given earlier)
2. A constant expression: it ends if `emit_constexpr` makes an element
3. A constant with a keyword: it ends if `emit_special_constant` returns true
4. `type_text` is an aggregate type (`is_aggregate_type`), and the value begins with `{` `[` `<` and ends with `}` `]` `>`: the core type element with the value in it is put with `render_type(node, type_text, initializer=value, implied=implied)`. The types for the case where the types of the members are written twice in the constant (`implied`) are joined with line feeds and put into the `IMPLIED_ATTR` of `node`
5. Anything else: the string as written is the content of `node` (`zeroinitializer`, `undef`, `c"..."`, `%x`, `@g` and so on)

Because of the condition of 4, in a position where the type is not known (`fill_value(..., None, ...)`) an aggregate constant is not decomposed and becomes a string.

```llvm
%v = add <2 x i32> <i32 1, i32 2>, %w
```

```xml
<input1>
  <vector>
    <len>2</len>
    <type>i32</type>
    <value_info>
      <var><type>i32</type><value>1</value></var>
      <var><type>i32</type><value>2</value></var>
    </value_info>
  </vector>
</input1>
```

**Callers** `emit_value`, `render_type` (the number of elements of `alloca`), `_attach_initializer` **Callees** `empty_aggregate`, `fill_metadata_value`, `emit_constexpr`, `emit_special_constant`, `is_aggregate_type`, `render_type`

#### 4.5.7 `emit_value(parent, tag, type_text, value, table) -> etree._Element`

Signature: `emit_value(parent: etree._Element, tag: str, type_text: str | None, value: str, table: TypeTable) -> etree._Element`

**Role** Adds an element named `sanitize_tag(tag)` to `parent`, puts the value in it, and returns it. It is the common entry for making the element of the position of a value. If the value is one name, number or word (it does not begin with `[` `{` `<` and contains neither `(` nor white space; the first case of `fill_value`) and the type is not `metadata`, that text is the content as it is. Otherwise it is left to `fill_value`.

**Callers** 30 functions (`emit_typed_value`, `_pointer_node`, the functions that read tokens such as `typed_value` and `pointer_node`, many of the conversion functions of instructions, `emit_signature`, `emit_uselistorder`, `emit_mdtuple_elem`, `emit_global`) **Callees** `sanitize_tag`, `fill_value`

#### 4.5.8 `_is_nested_array(items: list[str], table: TypeTable) -> bool`

**Role** Returns whether any of the elements of an array constant is itself of array type.

**Processing** The type at the head of each element is read with `read_type`, and it is true if `table.dimension_steps` gives one or more dimensions.

**Callers** `_fill_value_info` **Callees** `read_type`, `TypeTable.dimension_steps`

#### 4.5.9 `_fill_value_info(node, text, table, implied=None) -> None`

Signature: `_fill_value_info(node: etree._Element, text: str, table: TypeTable, implied: list[str] | None = None) -> None`

**Role** Writes an array constant `[ ... ]` inside the `<value_info>` element `node`, decomposed dimension by dimension (the procedure of specification section 11.1).

**Processing** Removes the outer `[ ]` and splits into elements with `split_top_level`.

- The elements are not arrays (the innermost level): for each element, `render_type(node, type, initializer=value, implied=implied)` is called with the type of the element, and the core type elements with the values in them (`<var>`, `<structure>` and so on) are listed directly under `node`
- The elements are arrays (an outer level): for each element, `<len_info>` for the dimensions of the type of the element is added with `emit_len_info`, and `<type>` of the element type with `_element_type`. If the value part is `[ ... ]`, a `<value_info>` is made and the function is called recursively, and otherwise (`zeroinitializer`, `c"..."` and so on) it is put into `<value>` as written

```llvm
@g = global [2 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] zeroinitializer], align 16
```

```xml
<value_info>
  <len_info><len>2</len></len_info>
  <type>i32</type>
  <value_info>
    <var><type>i32</type><value>1</value></var>
    <var><type>i32</type><value>2</value></var>
  </value_info>
  <len_info><len>2</len></len_info>
  <type>i32</type>
  <value>zeroinitializer</value>
</value_info>
```

**Callers** `emit_value_info`, itself (recursion) **Callees** `split_top_level`, `_is_nested_array`, `read_type`, `render_type`, `emit_len_info`, `TypeTable.dimension_steps`, `_element_type`, `el`

#### 4.5.10 `emit_value_info(parent, text, table, implied=None) -> etree._Element`

Signature: `emit_value_info(parent: etree._Element, text: str, table: TypeTable, implied: list[str] | None = None) -> etree._Element`

**Role** Adds `<value_info>` to `parent`, decomposes the array constant with `_fill_value_info`, and returns it. The docstring says "peels by repetition", but the actual nesting is by the recursion of `_fill_value_info`.

**Callers** `_attach_initializer` **Callees** `_fill_value_info`

#### 4.5.11 `emit_typed_value(parent, tag, text, table) -> etree._Element`

Signature: `emit_typed_value(parent: etree._Element, tag: str, text: str, table: TypeTable) -> etree._Element`

**Role** Makes a typed value `type [attributes...] value` into `<tag><type>..</type><value>..</value>[attributes...]</tag>`. It is used in the positions that write a pair of a type and a value: the arguments of a call, the indices of `getelementptr`, the arguments of an operand bundle and so on (specification sections 6.4 and 10.7).

**Processing** Reads the type with `read_type`, and divides the rest into attributes and value with `strip_param_attributes`. If there is a type, `<type>` is added with `describe_type`; `<value>` is added with `emit_value` (the type is passed as the type of the value); and last the attributes are added with `emit_param_attrs`. If the value is empty, the whole of `text` is the value. That the order of the elements is `<type>` `<value>` attributes, different from the order of the IR (type → attributes → value), is the exception of specification section 2.5.

**Callers** `fill_metadata_value`, `_emit_gep`, `_emit_bundles`, `_emit_aggregate` **Callees** `sanitize_tag`, `read_type`, `strip_param_attributes`, `describe_type`, `emit_value`, `emit_param_attrs`

---

### 4.6 instruction parsing

Under this separator there is only `cut_attr_groups(text)` (which cuts off the trailing run of `#N` and returns `(text before, list of groups)`; used by `emit_global`). The conversion of instructions is done by the token parser (section 4.10).

### 4.7 residual check: surface source text the converter did not consume

Under this separator, after the check of the remainder (4.7.1 to 4.7.12), there are `Instruction` and the functions for the optimization flags, which the conversion of constant expressions uses, and the conversion functions for each operator of constant expressions (under the subheading `# -- constant-expression operators`; called by `emit_constexpr` (4.5.3)). Instructions themselves are converted by the token parser (section 4.10).

#### 4.7.1 `coverage_tokens(text: str | None) -> list[str]`

**Role** Divides into the tokens of the check of the remainder. It takes out string literals (pairs of `"`), names that begin with `%` `@` `!` `#`, and runs of name characters (outside strings this is `_coverage_words`: `translate` with the table `_COVERAGE_TO_SPACE`, which turns everything other than name characters and prefixes into spaces, then `split`, and each part is cut at each prefix. A prefix without a name is dropped). `_piece_tokens(piece)` memoizes the same result in the dictionary `_PIECE_TOKENS` and returns it; `_fully_covered` uses it for the pieces (element names, type names, words and so on, the same ones coming thousands of times). Pieces of 24 characters or fewer are memoized, up to 20,000 entries.

**Callers** `_clean_span`, `_fully_covered`, `unconsumed_spans`, `_piece_tokens` **Callees** `_coverage_words`

#### 4.7.2 `_is_word_char(c: str) -> bool`

**Role** Returns whether one character is a name character (`[-A-Za-z0-9_.$]`).

**Callers** `_consume` **Callees** none

#### 4.7.3 `_consume(source, consumed, piece, in_string=None, starts=None) -> bool`

Signature: `_consume(source: str, consumed: list[bool], piece: str, in_string: list[bool] | None = None, starts: dict | None = None) -> bool`

**Role** Marks as consumed the leftmost of the occurrences of `piece` in `source` that is not yet consumed (steps 2 and 3 of specification section 18.3).

**Processing** `False` if `piece` is empty. The occurrences are examined in order with `source.find`, and for the first occurrence that satisfies all the following conditions, its range is set to true in `consumed` and `True` is returned.

- If `in_string` is given, the occurrence does not overlap the inside of a string literal
- The left boundary: it is not the case that the character before the occurrence is a name character or `%` `@` `^` `$` and the first character of `piece` is a name character (it does not match the `4` inside `%4`)
- The right boundary: it is not the case that the character after the occurrence and the last character of `piece` are both name characters (it does not match the `i32` inside `@foo_i32_bar`)
- There is no consumed character in the range

If none is found, `False` is returned. One call consumes only one occurrence, so if the same word is in the input twice and in the output only once, one remains.

`starts` records, for each pair of `piece` and whether `in_string` is given, the position to start looking from next (on success the position one after the beginning of that occurrence, and the length of `source` if none was found). `source` does not change and `consumed` only turns true, so an occurrence that once failed the conditions fails them later too. So looking from the recorded position gives the same result as looking from the beginning. Without the record, on a long line with many of the same token in a row, as in `i8, i8, ...`, each call goes through the consumed occurrences again from the beginning, and the time is proportional to the square of the length of the line (for `CodeGen/SystemZ/Large/branch-01.ll` of `llvm/test`, 3 minutes 36 seconds without the record and 6 seconds with it).

**Callers** `unconsumed_spans` **Callees** `_is_word_char`

#### 4.7.4 `_emitted_pieces(node: etree._Element) -> list[str]`

**Role** Collects what the converter wrote in the subtree `node`, as the list of strings used to consume in the check of the remainder (step 1 of specification section 18.3).

**Processing** The following are collected for each element of `node.iter()` (the scan of the attributes is skipped for elements without XML attributes). The elements `<unparsed>`, `<comment>` and `<Function_Attrs>` themselves, and comment nodes (whose tag is not a string), are skipped (`<Function_Attrs>` because it holds the `; Function Attrs:` comment, and `<comment>` because it is a comment). Only the element itself is skipped, and its descendants are examined individually by `iter()`.

- The element name
- `...` for `<vararg>`, and `target` for `<target_ext>`
- For the `<name>` child of `<target_ext>`, the elements of `QUOTED_TEXT_TAGS`, and the children of `QUOTED_CHILD_PARENTS` (`<string_attr>`), the content enclosed in `"`
- Otherwise, if there is content, the content with the white space at both ends removed
- The XML attributes: for `IMPLIED_ATTR` the value divided at line feeds, for `BOOLEAN_ATTRS` (`vscale` `dynamic`) with the value `true` the attribute name, and otherwise the value if not empty (`i32` of `<len type="i32">` and so on)

**Callers** `unconsumed_spans` **Callees** none

#### 4.7.5 `_clean_span(text: str) -> tuple[int, int]`

**Role** Drops, from both ends of an unconsumed range `text`, what is left of the edges of consumed syntax (separator symbols, empty brackets, unbalanced brackets, structural words), and returns the positions `(lo, hi)` of the part that remains (steps 4 and 5 of specification section 18.3). `text[lo:hi]` is cut out of `text` as it is, and only the two ends are dropped.

**Processing** Starts with `lo = 0` and `hi = len(text)`, and with the nested function `strip(chars)` moves `lo` and `hi` by as much as `chars` (white space if `None`) is dropped from both ends of `text[lo:hi]`. First white space is dropped, and then the following is repeated until `(lo, hi)` no longer changes.

1. Drops white space, `SEPARATORS` (`,=:*`) and white space, in this order, from both ends
2. If the beginning is a pair of empty brackets of the same kind (`()`, `[ ]`, `{}`, `<>` and so on, whatever white space is between), drops it
3. If the beginning is a closing bracket, drops 1 character. If the end is an opening bracket, drops 1 character
4. If the beginning is an opening bracket and there are more opening brackets of that kind than closing ones, drops 1 character. If the end is a closing bracket and there are more closing brackets of that kind than opening ones, drops 1 character
5. If the leading word (a run of name characters) is in `STRUCTURAL_TOKENS` (`x` `to` `label` `type` `attributes` `...`), drops it with the white space that follows. If the trailing word is in `STRUCTURAL_TOKENS`, drops it

Last, if among the tokens of `coverage_tokens` of `text[lo:hi]` there is one not in `STRUCTURAL_TOKENS`, `(lo, hi)` is returned, and if there is none the empty range `(lo, lo)`.

Balanced brackets are not dropped, so when something was left unconsumed together with its brackets, as in `{ argmemonly }`, the brackets remain (the example of section 1.2 of this document).

**Callers** `unconsumed_spans` **Callees** `coverage_tokens`, `_skip_ws`, `word_at`

#### 4.7.6 `_fully_covered(pieces, source, table, implied) -> bool`

Signature: `_fully_covered(pieces: list[str], source: str, table: TypeTable | None, implied: list[str] | None) -> bool`

**Role** The fast path of the check of the remainder. Returns true when all the meaningful tokens of `source` can be explained by one of the pieces `pieces` of the subtree output (the result of `_emitted_pieces`), `implied`, and the type names of `table.defs`. If true, `unconsumed_spans` knows that nothing remains, so the processing that consumes character by character (steps 1 to 6 of 4.7.7) is skipped. False only means "there may be a remainder", and that is decided by `unconsumed_spans` (it is a sufficient condition, not a necessary one). Most converted statements have no remainder, so this path settles them.

**Processing**

1. Divides each string of `pieces` and `implied` into tokens with `coverage_tokens`, and counts the number of each token (the multiset of the pieces that can be used)
2. Looks at the tokens of `coverage_tokens` of `source` in order. The words of `STRUCTURAL_TOKENS` and the type names of `table.defs` are skipped
3. Any other token is looked for in the multiset as the token itself (most are found here), as it enclosed in `"`, as it with the leading and trailing `"` removed with `removeprefix('"')` and `removesuffix('"')`, and as it with a leading `!` or `#` removed with `removeprefix`, in this order, and if found the count is reduced by one. If none of the four is there, false is returned. Disregarding the quotes and removing `!` `#` are to match the handling when `_consume` (4.7.3) matches a piece at the beginning of a token (of `!DIExpression`, `DIExpression` is consumed, because `!` and `#` are not name characters)
4. If all are found, true is returned

**Callers** `unconsumed_spans` **Callees** `coverage_tokens`, `_piece_tokens`

#### 4.7.7 `unconsumed_spans(node, source, table=None, implied=None, known=None) -> list[tuple[int, int]]`

Signature: `unconsumed_spans(node: etree._Element, source: str, table: TypeTable | None = None, implied: list[str] | None = None, known: list[str] | None = None) -> list[tuple[int, int]]`

**Role** Returns the positions `(start, end)` of the consecutive ranges of `source` that correspond to nowhere in the subtree `node`, in their order in `source` (specification section 18.3).

**Processing**

0. Takes as `pieces` what was passed as `known`, or the result of `_emitted_pieces` if there was none, and if `_fully_covered(pieces, source, table, implied)` is true, returns an empty list (section 4.7.6). If it is not true, even when `known` was passed, the result of `_emitted_pieces` is taken as `pieces` anew (the rest of the decision is made against the subtree itself)
1. Prepares `consumed` as a list of false of the same length as `source`, and `starts`, to be given to `_consume`, as an empty dictionary
2. If there is a `table`, the type names of `table.defs` are consumed from the longest, repeatedly as long as `_consume` succeeds (all the occurrences are consumed)
3. Each string of `implied` is consumed. If that fails (when part of it was consumed in 2, and so on), it is divided into tokens with `coverage_tokens` and consumed one at a time
4. The positions inside strings, `in_string`, are found with `_mask_strings`
5. The strings of `pieces` are processed in order from the longest
    - A string that is an element name and appears in the content of no element: consumed only outside string literals (so that the element name `<value>` does not consume the word inside `"value"`)
    - Anything else: consumption is first tried as `"string"`, then as the string itself, and last token by token (if a token fails, as it with one `"` removed from the beginning and the end with `removeprefix('"')` and `removesuffix('"')`)
6. Each range `source[i:j]` of consecutive unconsumed characters is passed through `_clean_span`, and the non-empty ranges are turned into positions in `source`, `(i + lo, i + hi)`, and returned

**Callers** `report_unparsed`, `irml_parse_module` (the header of `define`) **Callees** `_emitted_pieces`, `_fully_covered`, `_consume`, `coverage_tokens`, `_mask_strings`, `_clean_span`

#### 4.7.8 `_mask_strings(code: str) -> str`

**Role** Returns a string of the same length in which the content of string literals is replaced with spaces. The quotes are kept.

**Processing** If there is no `"`, `code` is returned as it is. If there is, the ranges of the strings are found in order with `find` and `skip_string` and replaced with `"` + spaces + `"` of the same length as the string (an unclosed `"` of length 1 stays `"`; for an unclosed string the last character is replaced with `"`). The result has the same length as the original, so positions can be applied to the original string as they are.

**Callers** `match_bracket`, `split_top_level`, `bracket_delta`, `find_top_level_word`, `unconsumed_spans`, `typed_pointer_spans`, `split_key_value`, `emit_global`, `_bracket_depths`, `_brace_depth`, `_top_level_has`, `_split_unassigned`, `_split_global_defs`, `_closing_brace`, `normalize_spacing`, `_spacing_segments`, `_global_needs_more`, `statements` **Callees** `skip_string`

#### 4.7.9 `typed_pointer_spans(source: str) -> list[tuple[int, int]]`

**Role** Returns the ranges of the typed pointers (`i8*`, `%T addrspace(1)*`, `[2 x i8]*`, `void (i32)*`) in one line (specification sections 7.3 and 18.5).

**Processing** Removes the comment and blanks the inside of strings with `_mask_strings`. If there is no `*`, an empty list is returned. For each run of `*`, the range is found by going back over the `addrspace(N)` before it (if any) and the element of a type (`_type_element_before`: `%"..."`, a name with `%` `@` or a word, a closing bracket) (if there is no element before `addrspace(N)`, its `)` is handled as the closing bracket). If the element is a closing bracket, it goes back to the matching opening bracket and the whole type is the range. For `)` it is a function type, so it goes back further to the return type. If the closing bracket is `}` or `>` and just before that type there is `<`, that is included (a packed structure `<{ ... }>`). Overlapping ranges are merged.

It is based on the judgment of specification section 7.3 that, in the IR of LLVM 18.1, `*` appears outside strings and comments only in typed pointers. The ranges are used in the text of the error of `irml_parse_module`.

**Callers** `check_typed_pointer` **Callees** `strip_comment`, `_mask_strings`, `_type_element_before`, `word_at`

#### 4.7.10 `written_slices(source: str, spans: list[tuple[int, int]]) -> list[str]`

**Role** Turns the ranges `spans` in `source` back into the text as written in the input, before the rewriting (`normalize_spacing` and `normalize_names`, specification section 18.6), and returns them (specification section 18.2). `source` is the text of the statement being converted, which is the code of the logical lines listed in `_CTX`, with comments removed and the white space at both ends removed, joined with 1 space (or part of that). The lines before the rewriting and the correspondence of positions are obtained from the module variables `_LINES`, `_WRITTEN` and `_CTX` (section 3.6).

**Processing**

1. First makes the list of `source[a:b]` (the text after the rewriting). If `spans` is empty or none of the lines of `_CTX` is in `_WRITTEN`, that is returned
2. Does the following for each line number `k` of `_CTX`. If `k` is not in `_LINES`, the list of 1 is returned
    - Divides `_LINES[k]` into code and comment with `strip_comment`, and finds the range `[s, e)` of the code with the white space at both ends removed (`s = e = 0` if the code is only white space)
    - If there is a `_WRITTEN[k]`, `(line before the rewriting, lo, hi)` is used. If there is none, the line before the rewriting is `_LINES[k]`, and positions correspond as they are
    - The range in the line before the rewriting is `base = hi[s]`, `end = lo[e]`. If `end < base`, the list of 1 is returned
    - Before the second and later lines, 1 space is inserted in both the text after and the text before the rewriting. For each position after the rewriting, the minimum (`lo_map`) and the maximum (`hi_map`) of the positions in the joined text before the rewriting are recorded, kept within `[base, end]`
3. Looks for `source` with `find` in the text of the joined lines after the rewriting. If it is not found, the list of 1 is returned
4. For each range `(a, b)`, cuts out of the text before the rewriting from `hi_map[at + a]` to `lo_map[at + b]` (`at` is the position found in 3). If the start is not before the end, the text after the rewriting is kept

The maximum position is used for the start of a range and the minimum for the end, so when white space removed by the rewriting lies at either end of a range, that white space is not included in the text cut out. For a line with no record in `_WRITTEN` (a line not changed by the rewriting, and a line for which `normalize_line` could not make the table), the line after the rewriting is used as the line before the rewriting as it is.

```llvm
declare <16x i16> @"k"() memory ( none ) "a$b"
```

This line becomes `declare <16 x i16> @k() memory( none ) "a$b"` by the rewriting. The range `memory( none ) "a$b"` that the check of the remainder found is output as written, as `<unparsed>memory ( none ) "a$b"</unparsed>`.

**Callers** `report_unparsed`, `irml_parse_module` (the header of `define`) **Callees** `strip_comment`

#### 4.7.11 `_append_unparsed(node: etree._Element, fragments: list[str]) -> None`

(The `<unparsed>` elements made are added to `_UNPARSED`; section 3.6)

**Role** Adds an `<unparsed>` for each fragment at the end of `node` (specification section 18.2). If even one was added and there is a `<Function_Attrs>`, it is detached and attached again at the end, keeping `<Function_Attrs>` the last child (specification section 6.1).

**Callers** `report_unparsed`, `irml_parse_module` (the header of `define`) **Callees** `el`

#### 4.7.12 `report_unparsed(node, source, table=None, implied=None, known=None) -> list[str]`

Signature: `report_unparsed(node: etree._Element, source: str, table: TypeTable | None = None, implied: list[str] | None = None, known: list[str] | None = None) -> list[str]`

**Role** Finds the remaining ranges with `unconsumed_spans`, turns each range back into the text before the rewriting (a fragment) with `written_slices`, adds `<unparsed>` with `_append_unparsed`, and returns the fragments. No caller uses the return value. The numbers of the lines of the statement that `written_slices` uses (`_CTX`) are set on the caller's side (section 3.6). `known` is passed when the caller itself knows the pieces it wrote for this statement (what `_emitted_pieces` collects), and the fast path of `unconsumed_spans` uses it (4.7.7). At present only the metadata definitions of `irml_parse_module` pass it (the element name of `<metadata_def>`, `<name>` and the word of `storage`, plus the pieces that `emit_metadata_value` returns).

**Callers** `emit_instruction`, `emit_debug_record`, `emit_uselistorder`, `irml_parse_module` **Callees** `unconsumed_spans`, `written_slices`, `_append_unparsed`

#### 4.7.13 `class Instruction`

**Role** The result of decomposing one constant expression (section 3.4). It is not used for converting instructions.

**Callers (where it is created)** `emit_constexpr`

#### 4.7.14 `Instruction.__init__(self) -> None`

**Role** Initializes all the attributes with empty values (the empty string, `None`, an empty list) (the table of section 3.4).

#### 4.7.15 `optimization_flag_order(flags: list[str], opcode: str) -> list[str]`

**Role** Returns those of the flags that are optimization information, in the output order of the IR printer (specification section 9.2).

**Processing** Collects only those in `OPTIMIZATION_FLAGS`. If there is `fast` or all seven fast-math flags, one `fast`; otherwise the fast-math flags in the order of `FAST_MATH_FLAGS`. Then, for `getelementptr`, `inbounds` (or `nusw` if absent) and `nuw` in this order, and for other instructions `nuw` `nsw` `exact` `disjoint` `inbounds` `nusw` `nneg` `samesign` in this order, those that are present.

**Callers** `build_flag_nodes` **Callees** none

#### 4.7.16 `build_flag_nodes(flags: list[str], opcode: str) -> list[etree._Element]`

**Role** Makes the list of the flag elements of an instruction, in the output order of the IR printer (specification section 9.2).

**Processing** Elements without a parent are made in the following order. The same word is used only once.

1. The empty element of the call prefix (`tail` and so on)
2. The empty elements of `atomic` `weak` `volatile` (in the order written)
3. If there are flags of optimization information, `<flag>` is made and the empty elements are put in it in the order of `optimization_flag_order`. Those that were written but are expressed by another flag (the fast-math flags included in `fast`, `nusw` when there is `inbounds`) are put into the `IMPLIED_ATTR` of `<flag>`
4. The empty elements of the other flags (`inalloca`, `swifterror`, `inrange` and so on) (in the order written)

```llvm
%a = add nsw nuw i32 %x, 1
```

```xml
<add>
  <output>%a</output>
  <flag><nuw/><nsw/></flag>
  <type>i32</type>
  <input1>%x</input1>
  <input2>1</input2>
  <metadata/>
</add>
```

If there are no flags, an empty list is returned (`optimization_flag_order` is not called).

**Callers** `emit_instruction`, `emit_constexpr` **Callees** `optimization_flag_order`, `sanitize_tag`

#### 4.7.17 Common points of the conversion functions for each operator of constant expressions

The following `_emit_*` functions all take `(node, ins, table)` as arguments, and add child elements to the operator element `node` that `emit_constexpr` (4.5.3) made, by reading `ins.rest`. They have no return value. The flags are added by the caller, and the `<output>` that a conversion function makes is removed by the caller. There are no type annotations (the types of `node`, `ins` and `table` are `etree._Element`, `Instruction` and `TypeTable` respectively). The conversion of instructions does not use these, and is done by the `h_*` of the token parser (4.10.5).

A conversion function divides into operands with `split_top_level(ins.rest)`, divides each into type and value with `read_type`, and writes the type with `describe_type` or `render_type` and the value with `emit_value`.

#### 4.7.18 `_emit_binary(node, ins, table) -> None`

**Role** Makes a binary operation into `<output>` `<type>` `<input1>` `<input2>` (specification section 10.1).

**Processing** The leading type is made into `<type>` with `describe_type`, the rest is split at the comma, and `<input1>` `<input2>` are made with `emit_value` with that type as the type of the values. It is also used for the constant expression `add (i32 1, 2)` (with the second type removed by `emit_constexpr`).

**Callers** `emit_constexpr` **Callees** `el`, `read_type`, `describe_type`, `split_top_level`, `emit_value`

#### 4.7.19 `_emit_cast(node, ins, table) -> None`

**Role** Makes a cast into `<output>` `<type>` `<input>` `<to>` (specification section 10.2).

**Processing** Looks for the last `to` outside brackets with `find_top_level_word(ins.rest, "to")`; what is before it is the source (type and value), and what is after it the destination type. The source type is written with `describe_type`, the value with `emit_value`, and the destination with `describe_type` inside `<to>`. If there is no `to`, `<to>` is not made. In `emit_constexpr` this function is also used for the constant expressions not in `_HANDLERS` (`trunc` `bitcast` `addrspacecast` `inttoptr` `ptrtoint`).

**Callers** `emit_constexpr` **Callees** `el`, `find_top_level_word`, `read_type`, `describe_type`, `emit_value`

#### 4.7.20 `_pointer_node(node, tag, text, table) -> etree._Element`

**Role** Makes the pointer operand (`<input>`) of the constant expression `getelementptr` into `<tag>[<addrspace>N</addrspace>]<ptr>value</ptr>` and returns it (specification section 10.4 "The address space of a pointer operand"). The pointer operands of instructions (`<input>` of `load`, `<output>` of `store`, `<input>` of `getelementptr` `atomicrmw` `cmpxchg`) are written in the same form by `pointer_node` and `pointer_node_to` (section 4.10), which read from the sequence of tokens.

**Processing** Reads the type of `text`. If the type is a vector (a vector of pointers), the type cannot be omitted, so `<type>` is written with `describe_type`. Otherwise the type `ptr` is not written, and only `<addrspace>` is written if the type has `addrspace(N)`. The rest is divided into attributes and value with `strip_param_attributes`, the value is written into `<ptr>`, and the attributes are added. `<align>` is added inside this element by the caller.

**Callers** `_emit_gep` **Callees** `read_type`, `describe_type`, `el`, `strip_param_attributes`, `emit_value`, `emit_param_attrs`, `addrspace_in`, `vector_type`

#### 4.7.21 `_emit_gep(node, ins, table) -> None`

**Role** Makes `getelementptr` into `<output>`, the core type element of the type, `<input>` (the pointer) and `<indices>` (specification section 10.6). It is also used for the constant expression `getelementptr`.

**Processing** The type of the first part is written with `render_type`, and the second part is made into `<input>` with `_pointer_node`. The third and later parts are the indices, and `<index>` is made with `emit_typed_value`. If there is `inrange` before an index, `<index>` is made without it, and `<inrange/>` is inserted at the head of the `<index>` (specification section 9.5).

**Callers** `emit_constexpr` (through `_HANDLERS`) **Callees** `el`, `split_top_level`, `read_type`, `render_type`, `_pointer_node`, `emit_typed_value`

#### 4.7.22 `emit_func_type(node: etree._Element, fn_type: str, table: TypeTable) -> etree._Element`

**Role** Makes the explicit function type of a call, `(ptr, ...)`, into `<func_type><args><arg><type>..</type></arg>...<vararg/></args></func_type>` (specification sections 10.7 and 7.10). The return type is in the `<type>` of the call and is not included.

**Processing** Removes the outer parentheses and splits at commas; `...` gives `<vararg/>`, and for the others the type is written with `describe_type` inside an `<arg>`.

**Callers** `h_call` **Callees** `split_top_level`, `describe_type`

#### 4.7.23 `emit_inline_asm(node: etree._Element, callee: str) -> bool`

**Role** If the callee is inline assembly, makes `<inline_asm>` instead of `<func_name>` and returns true (specification section 10.7).

**Processing** False if `inline_asm_parts` (`asm words... "string", "string"`; white space after `asm` and the words, `,` between the two strings) cannot read it. If it can, `<inline_asm>` is made with `asm` in its `IMPLIED_ATTR`, the words that are in `INLINE_ASM_FLAGS` become empty elements, and the two strings are put into `<asm_string>` and `<constraints>` without their quotes. A word not in `INLINE_ASM_FLAGS` is not made into an element and is reported by the check of the remainder. `inline_asm_parts` requires white space between `asm` (and the words) and the first string, but a form without white space, as in `asm"nop", ""`, has already been made `asm "nop", ""` by `normalize_spacing` (the edit for a `"` stuck to a word).

**Callers** `h_call` **Callees** `el`, `inline_asm_parts`

#### 4.7.24 `_emit_bundles(node: etree._Element, text: str, table: TypeTable) -> None`

**Role** Makes the list of operand bundles (the inside of `[` `]`) into `<bundles><bundle><tag>..</tag><args>..</args></bundle>...</bundles>` (specification section 10.7 "operand bundle").

**Processing** If an item split at commas has the form `"tag"(...)`, `<bundle>` is made with the tag without its quotes in `<tag>`, and `<arg>` is made with `emit_typed_value` for each argument in the parentheses. An item of a different form is not made into an element and is left to the check of the remainder.

**Callers** `h_call` **Callees** `split_top_level`, `el`, `emit_typed_value`

#### 4.7.25 `_emit_cmp(node, ins, table) -> None`

**Role** Makes `icmp` and `fcmp` into `<output>` `<cond>` `<type>` `<input1>` `<input2>` (specification section 10.9). It is also used for the comparisons of constant expressions.

**Processing** The first word of `rest` becomes `<cond>`, the type at the head of the rest becomes `<type>`, and the values split at the comma become `<input1>` `<input2>`.

**Callers** `emit_constexpr` (through `_HANDLERS`) **Callees** `el`, `read_type`, `describe_type`, `split_top_level`, `emit_value`

#### 4.7.26 `_emit_aggregate(node, ins, table) -> None`

**Role** Converts `extractelement` `insertelement` `shufflevector` of constant expressions (specification section 10.12). `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` as instructions are converted by `h_aggregate` (4.10.5).

**Processing** The type of the first part becomes `<type>` and its value `<input>`. The second and later parts become `<operandN>` with `emit_typed_value` if a type can be read, and a text `<index>` if not (a constant index such as `0`). `N` is the number of the part counting the second part as 1, and a part that became `<index>` also uses up a number, so the numbers of `<operandN>` can skip.

**Callers** `emit_constexpr` (through `_HANDLERS`) **Callees** `el`, `split_top_level`, `read_type`, `describe_type`, `emit_value`, `emit_typed_value`

### 4.8 function / module level

These are the signature and the body of functions, the module-level lines (global variables, metadata, attribute groups and so on), the placement of comments, the arranging of the lines of the input, `irml_parse_module`, and `main` and `_run`.

#### 4.8.1 `_unquote(text: str) -> str`

**Role** Removes the white space at both ends, and if both ends are `"`, removes them and returns the result.

**Callers** `emit_global` (`section` and so on), `irml_parse_module` (the values of the header) **Callees** none

#### 4.8.2 `_skip_ws(t: str, i: int) -> int`

**Role** Returns the position after skipping white space from `t[i]`.

**Callers** Many (`_read_constant`, `emit_signature`, `emit_attribute_group`, `emit_metadata_value`, `_starts_instruction`, `_split_assignments`, `_clean_span`, `read_type`, and many of the helper functions of section 3.8) **Callees** none

#### 4.8.3 `_read_constant(t: str, i: int) -> tuple[str, int]`

**Role** Reads one constant after a type and returns `(text of the constant, next position)`. It is used for the values of `prefix` / `prologue` / `personality`.

**Processing** Skips white space and reads it as one of the following.

- Begins with `{` `[` `<` `(`: up to the end of the bracket with `match_bracket`
- `c"`: up to the end of the string
- `"`: up to the end of the string
- `@name` or `%name` (including a name in quotes): up to before the first character that cannot be used in a name is one value (`@f!dbg !5` is up to `@f`)
- Anything else: reads one token (`token_end`: a run of other than white space, commas and brackets), and reads on as follows according to that word
    - `dso_local_equivalent` or `no_cfi`: includes up to the one token that follows (`@f`) (specification section 9.5). Only the word if no token follows
    - A word of `CONSTEXPR_OPCODES` or `splat`: skips the lower-case words between the word and `(` (`inbounds` of `getelementptr inbounds (...)`, `eq` of `icmp eq (...)`)
    - Then, if the word is `[a-z_]+` and `(` follows (white space may come between), includes up to the end of the bracket (constant expressions such as `bitcast (ptr @f to ptr)` and `getelementptr inbounds (i8, ptr @g, i64 1)`)

```llvm
define void @f() personality ptr getelementptr inbounds (i8, ptr @g, i64 1) {
```

The value of `personality` of this line is read as the whole of `getelementptr inbounds (i8, ptr @g, i64 1)`, and becomes `<getelementptr>` inside the `<value>` of `<personality>`.

**Callers** `emit_signature` **Callees** `_skip_ws`, `match_bracket`, `skip_string`, `name_end`, `token_end`, `word_at`

#### 4.8.4 `_skip_token(t: str, i: int) -> int`

**Role** Returns the position after skipping one token without interpreting its meaning. The end of the string for a string, the end of the bracket for an opening bracket, and otherwise one token of `token_end` (1 character if empty).

**Callers** `emit_signature`, `emit_attribute_group` (to skip a part that cannot be interpreted; the skipped part is reported by the check of the remainder) **Callees** `skip_string`, `match_bracket`, `token_end`

#### 4.8.5 `printed_calling_conv(written: str) -> str | None`

**Role** Returns the calling convention written, in the form that the IR printer of LLVM 18.1 writes (specification section 6.3). `None` for the C calling convention.

**Processing** For `cc N` or `ccN` the number is `N`, and for a name in `CALLING_CONV_NUMBERS` its number is found. A name that is neither is returned as it is. The names that `read_calling_conv` returns are limited to the words of `CCONV_KEYWORDS` and `ccN` / `cc N`, and the only one of `CCONV_KEYWORDS` that is in neither `PRINTED_CALLING_CONVS` nor `CALLING_CONV_NUMBERS` is `preserve_nonecc` (a provisional definition, specification section 1.1), so this is the word actually returned as it is. `None` is returned if the number is 0, its name if it is in `PRINTED_CALLING_CONVS`, and `ccN` if not. `cc 10` → `ghccc`, `cc 11` → `cc11`, `ccc` → `None`.

**Callers** `h_call`, `emit_signature` **Callees** none

#### 4.8.6 `_add_implied(node: etree._Element, text: str) -> None`

**Role** Adds `text` to the `IMPLIED_ATTR` of `node`. If there is already a value, it is appended after a line feed (section 3.5).

**Callers** `h_call`, `emit_signature` **Callees** none

#### 4.8.7 `read_calling_conv(text: str) -> tuple[str | None, str]`

**Role** Reads one calling convention at the beginning of `text` and returns `(the form written, rest)`. `(None, text)` if there is none.

**Processing** If the leading word is `cc` and white space and digits follow, it is read as `cc N`. If the word is in `CCONV_KEYWORDS` or is `ccN` (only digits after `cc`), that word is returned. The form written that is returned may contain a space, as in `cc 10`.

**Callers** `emit_signature` **Callees** `digits_after`, `keyword_at`

#### 4.8.8 `_signature_starts(t: str) -> bool`

**Role** Returns whether the beginning of `t` has the form `[return attributes] type @name`.

**Processing** Removes the attributes with `strip_param_attributes`, reads the type with `read_type`, and it is true if what follows begins with a name with `@` (`name_end`).

**Callers** `emit_signature`, `_reaches_signature` **Callees** `strip_param_attributes`, `read_type`, `_skip_ws`, `name_end`

#### 4.8.9 `_reaches_signature(t: str, limit: int = 8) -> bool`

**Role** Returns whether `_signature_starts` holds within skipping at most `limit` leading words.

**Callers** `emit_signature` **Callees** `_signature_starts`, `keyword_at`

#### 4.8.10 `emit_signature(node: etree._Element, header: str, table: TypeTable) -> None`

**Role** Makes the child elements of `<define>` / `<declare>` from what follows the keyword `define` / `declare` (for `define`, the header without `{`) (specification sections 6.2 to 6.4, chapter 12).

**Processing** The child elements come in the order `<type>`, `<ret_attrs>`, `<func_name>`, `<args>`, the modifiers (in the order written), `<attrs>`, `<metadata>`. The modifiers are accumulated in the list `pending` as pairs `(name, value)` with the nested function `modifier(name, value)`, and the nested function `flush()` makes them into elements with `el` and adds them to `node`. `flush()` is called just before the elements of `prefix` `prologue` `personality` are made, and at the end (before `<attrs>`), so the modifiers are in the order written.

1. **The leading metadata attachments**: the pairs `!name !value` just after the keyword are taken out, as in `declare !dbg !5 void @f()` (there need be no white space between the two; specification section 6.3)
2. **Before the return type**: the following is repeated for the leading word
    - A calling convention (`read_calling_conv`): if the form of `printed_calling_conv` is not `None`, it becomes a `<callingconv>` modifier. If it differs from the form written, that is recorded with `_add_implied`
    - A word of `LINKAGE_KEYWORDS`: becomes a modifier without a value
    - If `_signature_starts` holds, the return attributes or the return type have begun, so it stops
    - If `_reaches_signature` holds after that word, only that word is skipped as an unknown word (it is not made into an element, so it is reported with `<unparsed>`; specification section 6.3)
    - Otherwise it stops
3. **The return value, the name and the parameters**: the return attributes are read with `strip_param_attributes` and the return type with `read_type`. `<type>` is made with `describe_type`, and `<ret_attrs>` if there are return attributes. `@name` becomes `<func_name>`. `( ... )` is split at commas; `...` gives `<vararg/>`, and for the others `<arg>` is made, with the type by `describe_type`, the attributes by `strip_param_attributes` and `emit_param_attrs`, and `<value>` if there is a name (specification section 6.4). `<value>` is written with `el`, not `emit_value`
4. **After the parameter list**: the following is repeated up to `{` or the end of the string
    - `#N`: accumulated as an attribute group reference
    - `!`: if it is `!name !value` (there need be no white space between), it is accumulated as a metadata attachment. If it is a node written in place, as in `!name !{...}` and `!name !DILocation(...)`, the value is up to the end of the bracket. If it is neither, it is skipped with `_skip_token`
    - `"`: a string attribute is not made into an element and is skipped (specification section 6.3)
    - `section` `partition` `gc` followed by a string: a modifier whose content is the string without its quotes
    - `prefix` `prologue` `personality` followed by a type and a constant: after the accumulated modifiers are added with `flush()`, the element of that name is made with `el`, and inside it `<type>` is put with `describe_type` and `<value>` with `emit_value` (the constant is read with `_read_constant`)
    - `comdat`: for `comdat(...)` a modifier whose content is the inside of the parentheses, and without parentheses the empty `<comdat/>`
    - `align N`: a modifier whose content is `N`
    - `addrspace(N)`: a modifier whose content is `N`. There may be white space before `(`, as in `addrspace (N)`
    - A calling convention: the same handling as in 2
    - A word of `FN_ATTR_KEYWORDS` or `LEGACY_FN_ATTRS`: it is a function attribute written directly, so it is not made into an element and is skipped (with its parentheses if `(` follows)
    - A word of `MODIFIER_KEYWORDS`: a modifier without a value (in practice, what comes in this position is a word of `LINKAGE_KEYWORDS` such as `unnamed_addr`)
    - Anything else: skipped with `_skip_token`
5. The modifiers are added, and `<attrs>` is added with `emit_attrs` and `<metadata>` with `emit_metadata`

A part skipped without being made into an element is reported as `<unparsed>` by the check of the remainder of the header in the caller (`define`; section 2.5) or by `report_unparsed` (`declare`).

```llvm
define dso_local newcc_2030 noundef i32 @d() {
```

In this line, `dso_local` becomes a modifier, `newcc_2030` is the unknown word of 2, and `noundef` becomes a return attribute; only `newcc_2030` becomes `<unparsed>` (an unknown calling convention; specification section 6.3).

**Callers** `irml_parse_module` **Callees** `read_calling_conv`, `printed_calling_conv`, `_add_implied`, `_skip_ws`, `_signature_starts`, `_reaches_signature`, `strip_param_attributes`, `read_type`, `describe_type`, `emit_param_attrs`, `el`, `split_top_level`, `match_bracket`, `skip_string`, `_skip_token`, `_read_constant`, `emit_value`, `emit_attrs`, `emit_metadata`, `digits_after`, `keyword_at`, `md_node_opens`, `md_pair_at`, `name_end`, `string_attr_at`, `word_at`

#### 4.8.11 `emit_debug_record(body_el: etree._Element, code: str, table: TypeTable) -> etree._Element`

**Role** Makes a debug record such as `#dbg_value(...)` into an element named without the `#` (specification section 10.16). It is a provisional definition.

**Processing** Reads the name with `debug_record_kind`, splits the inside of the parentheses at commas, and for each argument makes a `<value>` and writes its content with `fill_metadata_value`. No role is assigned to the positions of the arguments. Last, it is checked with `report_unparsed`.

```llvm
#dbg_value(i32 1, !3, !DIExpression(), !4)
```

```xml
<dbg_value>
  <value><var><type>i32</type><value>1</value></var></value>
  <value>!3</value>
  <value><DIExpression/></value>
  <value>!4</value>
</dbg_value>
```

**Callers** `FunctionBody` **Callees** `sanitize_tag`, `match_bracket`, `split_top_level`, `fill_metadata_value`, `report_unparsed`, `debug_record_kind`

#### 4.8.12 `emit_uselistorder(parent: etree._Element, code: str, table: TypeTable) -> etree._Element`

**Role** Makes `uselistorder type value, { index, ... }` and `uselistorder_bb @f, %bb, { index, ... }` into elements (specification section 6.5).

**Processing** Divides into the keyword and the rest with `uselistorder_parts` (after the keyword comes white space, or `@` `%` without white space; `uselistorder_bb@f` is read too), and the keyword is the element name. The rest is split at commas; the last part is the list of numbers `{ ... }`, and what is before it the operands. For `uselistorder_bb` the operands become `<func_name>` and `<block_ref>`, and for `uselistorder` the type is written with `describe_type` and the value becomes `<value>` with `emit_value`. The numbers are listed as `<index>` inside `<indices>`, and it is checked with `report_unparsed`.

**Callers** `FunctionBody` (inside a function), `irml_parse_module` (module level) **Callees** `split_top_level`, `el`, `read_type`, `describe_type`, `emit_value`, `report_unparsed`, `uselistorder_parts`

#### 4.8.13 `comment_element(item) -> etree._Element`

**Role** Makes a `<comment>` element without a parent (specification section 3.1).

**Processing** If `item` is a string, that (the text after the `;`, as written, white space included) is the content. If it is a pair `(text, name of the line)`, the text is the content, and the name of the line (`source_filename`, `target_triple` and so on) is put into the `line` attribute.

**Callers** `attach_comments`, `lead_comments`, `place_comments`, `irml_parse_module` **Callees** none

#### 4.8.14 `attach_comments(node, texts, after=None) -> None`

Signature: `attach_comments(node: etree._Element, texts: list[str], after: etree._Element | None = None) -> None`

**Role** Places the comments at the end of a line (specification section 3.1 "The position of a comment at the end of a line").

**Processing** If there is no `after`, they are added at the end of `node` in order. If there is an `after`, they are inserted just after it with `addnext`, in reverse order so that they come out in the order of the input.

**Callers** `place_comments`, `irml_parse_module` (the comments of the `}` line) **Callees** `comment_element`

#### 4.8.15 `header_comments(attribute: str, texts: list[str]) -> list[tuple]`

**Role** Pairs the comments of a line that becomes an attribute of `<header>` with that attribute name and returns them (`[(text, attribute name), ...]`). `comment_element` makes this the `line` attribute (specification section 3.1). The placement is done by `place_comments` in the caller.

**Callers** `irml_parse_module` **Callees** none

#### 4.8.16 `lead_comments(node: etree._Element, texts: list[str]) -> None`

**Role** Places the comment-only lines in the middle of an instruction over several lines before the first child of the instruction element, in the order of the input (specification section 3.1).

**Callers** `FunctionBody` **Callees** `comment_element`

#### 4.8.17 `place_comments(node, before, inside, after=None) -> None`

Signature: `place_comments(node: etree._Element, before: list[str], inside: list[str], after: etree._Element | None = None) -> None`

**Role** Places together the comments that correspond to one line (or statement).

**Processing** `before` (the comment-only lines before it) is placed as siblings just before `node`, in the order of the input, with `addprevious`. `inside` (the comments at the end of the line) is placed with `attach_comments(node, inside, after)`.

When it is called for `<header>`, the comments of `before` are placed just before `<header>`, that is, toward the beginning of the root. `<header>` is made first, so even when a header line is in the middle of the file, the comment-only lines before it move to just before `<header>`.

**Callers** `FunctionBody`, `irml_parse_module` **Callees** `comment_element`, `attach_comments`

#### 4.8.18 `class FunctionBody`

Signature: `FunctionBody(define_el: etree._Element, table: TypeTable)`, `line(index: int, code: str, comment: str, has_comment: bool) -> None`, `finish() -> list[str]`

**Role** Receives the lines of the body of a function (between `{` and `}`) one at a time as `irml_parse_module` reads them, makes `<block>` and the instruction elements, and adds them directly under `define_el` (specification chapter 8). The lines of the body are not held together. `finish` settles the last instruction and returns the comment-only lines between the last instruction and `}`.

`index` of `line` is the number of the logical line of that line. It is put into `_CTX` for each instruction so that the check of the remainder can put the text before the rewriting into `<unparsed>` (`written_slices`). `code` is the line with the comment removed and the white space at both ends removed, `comment` is the comment after it, and `has_comment` is whether there was a comment (an empty comment `;` counts too); `irml_parse_module` passes what it divided with `strip_comment` as it is (the same line is not divided twice).

**Processing**

**The numbers of unnamed values** `counter["next"]` holds the next number. At creation, each `<arg>` of `<args>` is looked at, and if it has no `<value>`, a `<value>` of `%number` is added (with the empty string in `IMPLIED_ATTR`) and the number is advanced. If `<value>` is `%N`, the next number becomes `N + 1` (specification section 6.4).

**Methods**

- `note_number(name)`: if `name` is `N` or `%N`, the `%` is removed with `removeprefix("%")`, it is made a number, and the next number becomes `N + 1`
- `open_block(name)`: makes `<block>`, `<label>` (with `<name>` if there is a `name`) and `<body>`, sets `self.body` to the new `<body>`, and sets `self.terminated` to false. Calls `note_number(name)`. Returns the `<block>`
- `flush()`: processes the accumulated lines (`pending_code` and so on) as one instruction. The non-empty code is joined with 1 space and the white space at both ends is removed. `_CTX` is set to the numbers of the accumulated lines (`pending_index`), and what was accumulated is emptied. If the code is empty, nothing is done. If there is no `<body>` yet (an entry block without a label), the number is advanced by one and an unnamed block is opened. If what came just before is a terminator instruction (`self.terminated`), a block named by the next number is opened (specification chapter 8). It is made into an element with `emit_debug_record` for a debug record, and otherwise with `emit_instruction` (4.10.6) (an instruction that makes a value and has no result name gets `%number`; specification section 9.1), and the number of `note_number` is advanced with the result name returned. If the opcode is in `TERMINATOR_OPCODES`, `self.terminated` is set to true. `place_comments` (the comment-only lines before and the comments at the end of the line) and `lead_comments` (the comment-only lines in the middle) are called, and last `forget_lines` discards from `_LINES` the lines up to this instruction

**The processing of `line`**

1. If the code is empty and there is a comment, it is accumulated in `carry`. The old form `; <label>:N` is also just a comment
2. A `uselistorder` line: after `flush()`, `self.uselistorder` is set to true, `_CTX` is set to the number of this line alone, it is added with `emit_uselistorder` to the `<uselistorders>` directly under `define_el` (made if absent), and the comments are placed
3. A label line (ends with `:`, and what is before it is `is_label_name`): after `flush()`, if the open block does not end with a terminator instruction (there is a `self.body` and `self.terminated` is false), `IRMLError` (`expected instruction opcode`) is raised; otherwise a block is opened with `open_block`, the comment at the end of the label line is placed just after `<label>`, and the comment-only lines before it just before `<block>`
4. There is an instruction being accumulated, and its brackets are not closed (the sum of `bracket_delta` is not 0) or this line does not begin a new instruction (`_starts_instruction` is false): it is accumulated as a continuation line (the number of the line is added to `pending_index`). The comment-only lines before this line are added to `pending_mid`, and the comment at its end to `pending_comments`. The lines of the table of `switch`, the `to label ...` line of `invoke` and the lines of the clauses of `landingpad` are of this kind
5. Anything else: after `flush()`, this line (and its number) begins to be accumulated as a new instruction. `carry` becomes `pending_before`

`finish()` calls `flush()`, and raises `IRMLError` (`function body requires at least one basic block`) if there is no block at all, and `IRMLError` (`expected instruction opcode`) if the last block does not end with a terminator instruction. It returns the comment-only lines left in `carry`.

**The check of the syntax of a function** (specification chapter 8, section 18.5) `self.uselistorder` becomes true after a `uselistorder` inside the function is read. If an instruction (inside `flush`) or a label comes after it became true, `IRMLError` (`expected uselistorder directive`) is raised. These are the same conditions as in `LLParser::parseFunctionBody` and `parseBasicBlock` of LLVM 18.1.3.

The tests for each line are made only for the lines that could fit: `uselistorder` for lines that begin with `u`, a label for lines that end with `:`, and a debug record for lines that begin with `#`. The placement of comments (`place_comments`, `lead_comments`) is called only when there are comments.

`_starts_instruction(code)` is a module function that returns whether a line begins a new instruction: true if it begins with `%x =` or `N =` (for a line that begins with `%` or a digit, what is before the first `=` is `is_local_name` or `is_digit`; when the name is `%"..."`, the `=` after `name_end`), is a debug record (`debug_record_kind`), or begins with a word of `KNOWN_OPCODES` (the leading identifier is cut out with `str.lstrip`; a comma may come right after it).

**Callers** `irml_parse_module` (creation, `line`, `finish`) **Callees** `el`, `emit_uselistorder`, `place_comments`, `bracket_delta`, `_starts_instruction`, `emit_debug_record`, `emit_instruction`, `lead_comments`, `forget_lines`, `IRMLError`, `uselistorder_parts`, `is_label_name`, `debug_record_kind`

#### 4.8.19 `split_key_value(text: str) -> tuple[str | None, str]`

**Role** Divides `key: value` at the first `:` outside brackets and strings. `(None, text)` if there is no `:`.

**Processing** If there is no `:`, no scan is made. If there is, it divides at the first `:` at depth 0 that `_top_level` returns on the text with the inside of strings blanked.

**Callers** `emit_metadata_value` (the fields of specialized nodes) **Callees** `_mask_strings`, `_top_level`

#### 4.8.20 `emit_mdtuple_elem(mdtuple: etree._Element, entry: str, table: TypeTable) -> etree._Element`

**Role** Makes one element of `!{ ... }` into `<elem>` (specification section 14.2).

**Processing** For `!DIExpression(...)`, `<DIExpression>` is put inside with `emit_metadata_value`. For something that does not begin with `!`, is not `null`, and can be divided into a type and a value (`i32 7`), `<type>` is put with `describe_type` and `<value>` with `emit_value`. Otherwise (`!N`, `!"s"`, `null`, a `!{...}` written in place) the string as written is the content.

**Callers** `emit_metadata_value`, `metadata_def` **Callees** `emit_metadata_value`, `read_type`, `describe_type`, `emit_value`

#### 4.8.21 `emit_metadata_value(node, value, table=None) -> list[str] | None`

Signature: `emit_metadata_value(node: etree._Element, value: str, table: TypeTable | None = None) -> list[str] | None`

**Role** Writes the right-hand side of `!N = ...` (without the `storage` keyword) (specification section 14.2). It is also used for `!DIExpression(...)` as a value of type `metadata` (specification section 9.5).

**Processing**

- `!{ ... }`: `<mdtuple>` is made, and `<elem>` is added for each element with `emit_mdtuple_elem`. If there is no `table`, an empty `TypeTable` is used
- `!name( ... )`: an element named `name` is made, and the inside of the parentheses is split at commas. Each item is divided with `split_key_value`; if there is a key, it becomes an element with the key as the element name and the value as the content, and if not, `<value>`. The values are not decomposed (item 1 of specification chapter 23)
- Anything else (`!7`, `!"..."`): put into `<value>` as written

The return value is the list of the element names and contents written (in the form that `_emitted_pieces` collects), which `irml_parse_module` passes to the fast path of the check of the remainder (`known` of 4.7.12). For `<mdtuple>`, the elements are made by other functions, so `None` is returned.

**Callers** `fill_metadata_value`, `emit_mdtuple_elem`, `irml_parse_module` **Callees** `TypeTable`, `emit_mdtuple_elem`, `match_bracket`, `sanitize_tag`, `split_top_level`, `split_key_value`, `el`, `_skip_ws`, `ident_at`

#### 4.8.22 `emit_type_definition(root: etree._Element, name: str, definition: str, table: TypeTable) -> None`

**Role** Makes a type definition `%name = type ...` into `<ident_struct>` or `<ident_packed_struct>` and adds it to the root (specification chapter 5).

**Processing** First registers the type name and the right-hand side with `TypeTable.add` (the renaming of the references to this type name made before the definition, and the running of the checks handed over, are done there; section 2.3). If the right-hand side is neither `opaque` nor a structure (`struct_fields` is not `None`), `IRMLError` is raised (specification section 5.4). For `<{ ... }>` it makes `<ident_packed_struct>`, and otherwise `<ident_struct>`, with the type name in `<name>`. For `opaque`, `<opaque/>` is added and it ends. For a structure, `<members>` is made and a core type element is put for each field with `render_type` (specification sections 5.1 and 5.2).

**Callers** `irml_parse_module` **Callees** `TypeTable.add`, `struct_fields`, `IRMLError`, `el`, `render_type`

#### 4.8.23 `render_value_type(parent: etree._Element, type_text: str, table: TypeTable) -> etree._Element`

**Role** Adds the value type of `alias` and `ifunc` as one element (specification chapter 11 "The value type of `alias` and `ifunc`"). It is also used for the function type of an attribute that takes a type (specification section 6.4).

**Processing** If what follows the type read with `read_type` is only `( ... )`, it is a function type: `<function>` is made, with the return type as `<type>` by `describe_type`, and the parameters as `<arg>` (the type by `describe_type`) and `<vararg/>` inside `<args>`. Otherwise it is made into a core type element with `render_type`.

**Callers** `attr_element`, `emit_global` **Callees** `read_type`, `match_bracket`, `describe_type`, `split_top_level`, `render_type`

#### 4.8.24 `emit_global(parent: etree._Element, line: str, table: TypeTable) -> list[str]`

**Role** Makes a line of a global variable, an `alias` or an `ifunc` into `<global>`, adds it to `parent` (`<globals>`), and returns the list `implied` to be passed to the check of the remainder (specification chapter 11).

**Processing**

1. The name of `@name =` becomes `<name>`
2. **The modifiers before `global` and the like**: if a word is `global` `constant` `alias` `ifunc`, that is the kind and it stops. If it is `addrspace` or a word of `LINKAGE_KEYWORDS`, it is accumulated as a modifier. Only for `addrspace` and `thread_local`, if `(...)` follows (whatever white space is before `(`), its content is the value (`thread_local(initialexec)`, `addrspace ( 1 )`). For any other word, if after it (not inside strings) there is a word `global` `constant` `alias` `ifunc` as one token (`has_keyword`), it is skipped as an unknown word without being made into an element (reported with `<unparsed>`, specification chapter 18). If there is none, it stops. The kind is put into `<kind>`
3. **The trailing `#N`**: removed with `cut_attr_groups` and accumulated as attribute group references. After that, if the end is a comma, just one comma is removed with `removesuffix(",")`
4. **The trailing string attributes**: the trailing `"k"="v"` is removed repeatedly with `string_attr_tail` (if what is just before it is a keyword such as `section`, it is a value and is not removed). Each time one is removed, just one comma at the end of the rest is removed. The string attributes removed are not made into elements (specification chapter 11). If there is a `#N` before them, that is removed too, and likewise just one trailing comma
5. The rest is split at commas
    - `alias` / `ifunc`: the first becomes the value type with `render_value_type`. The second becomes `<aliasee>` / `<resolver>`, with `<type>` and `<value>` if it can be divided into a type and a value, and only `<value>` if not (a constant expression). The third and later are the following items
    - A global variable: the first is divided into the type and the initializer. If the modifiers include `external` or `extern_weak`, it is a declaration, so the initializer is made empty. Otherwise, the attribute words written without a comma at the end of the initializer (those that `inline_attr_tail` can read and whose word is in `GLOBAL_INLINE_ATTR_WORDS`) are removed repeatedly. The type and the initializer are written with `render_type(node, type, initializer=initializer, implied=implied)`. The second and later are the following items
6. **The following items**: `align N` becomes `<align>`; `section` `partition` `code_model` become elements of the string without its quotes (there need be no white space, as in `section"x"`); `GLOBAL_SANITIZER_KEYWORDS` become empty elements; `comdat(...)` / `comdat` becomes `<comdat>`; and `!name value` (there need be no white space between) is accumulated as a metadata attachment. Anything else is not made into an element
7. The accumulated modifiers are made into elements and added, and `<attrs>` is added with `emit_attrs` and `<metadata>` with `emit_metadata`

The attribute words removed, the string attributes, the following items not made into elements, and the words after the type of a declaration do not appear in the output, so they are reported by the check of the remainder.

```llvm
@a = global i32 0 align 4
```

```xml
<global>
  <name>@a</name>
  <kind>global</kind>
  <var><type>i32</type><value>0</value></var>
  <attrs/>
  <metadata/>
  <unparsed>align 4</unparsed>
</global>
```

Calling convention words are not handled as modifiers, so in `@g = fastcc global i32 0` (a line for which `llvm-as` 18.1.3 gives the error `expected 'global' or 'constant'`), `fastcc` is skipped as the unknown word of 2.

```xml
<global>
  <name>@g</name>
  <kind>global</kind>
  <var><type>i32</type><value>0</value></var>
  <attrs/>
  <metadata/>
  <unparsed>fastcc</unparsed>
</global>
```

**Callers** `irml_parse_module` **Callees** `el`, `match_bracket`, `_mask_strings`, `split_top_level`, `render_value_type`, `read_type`, `describe_type`, `emit_value`, `render_type`, `_unquote`, `emit_attrs`, `emit_metadata`, `cut_attr_groups`, `global_def`, `has_keyword`, `inline_attr_tail`, `keyword_at`, `md_node_opens`, `name_end`, `string_attr_tail`, `whole_name`

#### 4.8.25 `emit_attribute_group(node: etree._Element, body: str) -> None`

**Role** Makes the attributes inside the `{ }` of `attributes #N = { ... }` into elements one by one in the order written (specification chapter 13).

**Processing** The following is repeated from the beginning.

- `"key"` / `"key"="value"`: `<string_attr>` with `emit_string_attr`
- A word followed by `(` (whatever white space is between; `memory ( none )`): made into an element with `attr_element(word, inside of the parentheses)` (`memory` and the like are decomposed)
- A word followed by `= value`: an element with the value as content (`alignstack=16` → `<alignstack>16</alignstack>`)
- A word in `GROUP_ATTR_KEYWORDS` (the function attribute words): an empty element
- Any other word: not made into an element (it becomes `<unparsed>` in the check of the remainder). Besides `argmemonly`, `readnone`, `readonly` and `writeonly` written inside an attribute group come here too. The IR parser of LLVM 18.1 accepts these by replacing them with `memory(...)`, but the IR printer writes only function attributes in attribute groups and does not write these old ways of writing (specification section 18.6). Many of these forms remain in the original `.ll` of `llvm/test`, but the criterion of specification section 1.1 is the form of the IR printer, and passing them through `llvm-as` and `llvm-dis` gives `memory(...)`
- Something that is not a word: skipped with `_skip_token`

What was not made into an element is reported by `report_unparsed` of `irml_parse_module`.

**Callers** `irml_parse_module` **Callees** `_skip_ws`, `emit_string_attr`, `match_bracket`, `attr_element`, `el`, `_skip_token`, `keyword_at`, `string_attr_at`

#### 4.8.26 `escape_xml_invalid(text: str) -> str`

**Role** Replaces the control characters that cannot be written in XML 1.0 (`\x00` to `\x08`, `\x0b`, `\x0c`, `\x0e` to `\x1f`) with `\XX` (2 hexadecimal digits, upper case) (specification section 18.6). Those inside comments are replaced too. A line for which `str.isprintable` is true (most lines) is returned as it is, and the others go through `translate` with the table `_XML_INVALID`.

**Callers** `statements` (`fill`) **Callees** none

#### 4.8.27 `_scan(line: str, in_string: bool) -> tuple[str, str | None, bool]`

**Role** Divides one physical line into `(code, comment or None, whether the end of the line is inside a string)`. So as to handle a string that spans lines, it receives in `in_string` whether the beginning of the line is inside a string.

**Processing** Looks for the next `;` and `"` with `find`, and if there is no `"` before the `;`, divides there. If there is a `"`, it switches between inside and outside a string and goes on (inside a string it jumps to the next `"`). If there is a `;`, the end of the line is outside a string.

**Callers** `statements` (`fill` calls it once for each physical line read and holds the result in the buffer `scans`, which is used for the line itself and for the reference to the next line by `continues`. For a line with neither `;` nor `"` it is not called and `(line, None, False)` is used. Only a line that begins inside a string is called again with `in_string` true) **Callees** none

#### 4.8.28 `_escape_in_strings(line: str, in_str: bool = False) -> tuple[str, bool]`

**Role** Replaces, in one physical line, the control characters (`\x00` to `\x1f` and `\x7f`) and the non-ASCII characters inside string literals with `\XX` (specification section 18.6; for a non-ASCII character each byte of UTF-8 becomes `\XX`; the same as `printEscapedString` of the IR printer), and returns the replaced line and whether the end of the line is inside a string.

**Processing** A line with no `"` and with `in_str` false has no character to replace and is returned as it is. Otherwise it starts from `in_str` (whether the line begins inside a string continued from the previous line) and looks at one character at a time, switching between inside and outside a string at `"`. From a `;` outside a string to the end of the line is a comment and is kept as it is. `fill` of `statements` passes the second of the return values of each line as the `in_str` of the next line (it is not called for a line with no `"` that is not in the middle of a string), so inside and outside are decided correctly on the second and later lines of a string that spans several lines too (a tab after the string on the second line is not rewritten). `escape_xml_invalid`, the step before, has already replaced the characters that cannot be written in XML, so what is actually replaced here is mainly tabs, `\x7f`, and a lone carriage return (`\r`) without `\n`.

A line with no `;`, no control character and no non-ASCII character (`str.isascii` and `str.isprintable`) is not scanned; the line is returned as it is, and the state at the end of the line is decided by whether the number of `"` is odd or even (there is no character to replace, and if there is no comment every `"` is a boundary of a string).

**Callers** `statements` (`fill`) **Callees** none

#### 4.8.29 `_bracket_depths(code: str) -> tuple[int, int, int, int]`, `_depth(code: str) -> int`

**Role** `_bracket_depths` returns the difference between the opening and closing brackets outside strings as a 4-tuple in the order `()` `[]` `{}` `<>`. `_depth` is their sum (unlike `bracket_delta`, `<` `>` are counted too).

**Processing** `(0, 0, 0, 0)` if there is none of the 8 kinds of brackets (8 tests with `in`). If there are, the inside of strings is blanked with `_mask_strings` when there is a `"`, and the differences between the numbers of opening and closing brackets are taken with `str.count`. There is no loop that looks at one character at a time.

**Callers** `_depth`: `_split_assignments`, `_split_unassigned`, `_split_global_defs`, `_split_metadata_defs`, `_split_body_text`, `statements`. `_bracket_depths`: `statements` (in the nested `continues`, to get in one go the depths of `()` `[]` `{}` of a line inside a function that contains `"`; for a line without `"` the differences of `str.count` are taken on the spot), `_depth` **Callees** `_mask_strings`

#### 4.8.30 `_brace_depth(code: str, pair: str = "{}") -> int`

**Role** Returns the difference between the opening and closing brackets of the one kind `pair`, outside strings.

**Processing** 0 if neither bracket of `pair` is there. If they are, the inside of strings is blanked with `_mask_strings` when there is a `"`, and the difference of `str.count` is returned.

**Callers** `statements`, `_split_body_text` **Callees** `_mask_strings`

#### 4.8.31 `_top_level_has(code: str, ch: str) -> bool`

**Role** Returns whether the character `ch` is there outside brackets and strings.

**Processing** False if there is no `ch`. If there is, true if `_top_level` returns even one `ch` at depth 0 on the text with the inside of strings blanked.

**Callers** `statements` (whether a `declare` line has `@`) **Callees** `_mask_strings`, `_top_level`

#### 4.8.32 `_split_assignments(code: str) -> list[str]`

**Role** When several instructions are written on one line, as in `%a = ... %b = ...`, divides before the second and later `%x =` (specification section 18.6).

**Processing** Divides at those positions of `assignment_starts` (the positions where `=` follows `%name` or `%number`; the white space before it and around `=` may be absent: `%x%z=fsub`; examined with `assignment_at` for each `%`) that are not at the beginning of the line, before which the brackets are closed (`_depth` is 0), and that are not inside a string. Empty parts are left out. White space after `=` is not assumed because `LLLexer` reads `=` as one token and a name ends with a run of name characters (specification section 18.6).

A line without `=` is not divided (a second `%x =` needs an `=`). If there is only one `=` and it is that of `%x =` at the beginning of the line (what is before `=` is `is_local_name`; when the name is `%"..."`, `assignment_at` at the beginning of the line), it is not divided either.

**Callers** `_split_body_text`, `statements` **Callees** `_depth`, `_in_string`, `is_local_name`, `_skip_ws`, `assignment_at`, `assignment_starts`

#### 4.8.33 `_split_unassigned(code: str) -> list[str]`

**Role** When there is a second instruction without `%x =` on one line (`store i32 %v, ptr %p, align 4 ret void`), divides before its opcode (specification section 18.6).

**Processing** Looks for the opcode words of the line with the inside of strings blanked (`opcode_words`: the line is divided into words (`words_with_positions`: `translate` with the table `_WORD_BREAK_TO_SPACE`, which turns everything other than word characters into spaces, then `split`), and the words of `KNOWN_OPCODES` that are not just after `%` `@` `!` `#` `^` `"`. `tail call` and the like count as the one `call`, with the position at the prefix word. Not only after white space but also just after `)` and the like: `call void @g()ret void`), and leaves out the matches that are any of the following: at the beginning of the line, what is just before ends with `=`, the word just before (including a word written right after `=`: `tail` of `%x=tail call`) is `atomicrmw` `volatile` `tail` `musttail` `notail`, inside brackets, or a word of `CONSTEXPR_OPCODES` followed (with lower-case words between) by `(` (`constexpr_paren_follows`). It divides at the remaining positions, and puts the indentation of the original line on the second and later parts.

Most lines are one instruction, so before that, lines are excluded with processing by str alone: for a line of ASCII only, `str.translate` with the table `_NONWORD_TO_SPACE`, which turns every character other than word characters (`[-A-Za-z0-9_.$]`; `=` is kept as a word) into a space, then `split` into words; if the opcode of the line itself (the first word, or the word after the `=` of `%x =`; prefix words such as `tail` are skipped up to the next opcode word) is in `KNOWN_OPCODES` and there is no word of `KNOWN_OPCODES` after it, the line is returned undivided. A line with no opcode word either at the beginning or just after `=` skips this test and goes on to the proper check that follows. A name that contains an opcode word (`%add`) looks like the word `add`, but that only sends the line to the proper check that follows, and the result does not change.

**Callers** `_split_body_text`, `statements` **Callees** `_mask_strings`, `_depth`, `constexpr_paren_follows`, `opcode_words`

#### 4.8.34 `_split_global_defs(code: str) -> list[str]`

**Role** When there are several definitions of global variables on one module-level line (`... align 1@"b" = internal global ptr @a`), divides before the second and later `@name =`.

**Processing** Not divided if there are fewer than two `=`. On the line with the inside of strings blanked, the positions of `definition_starts(masked, "@", quoted=True, value=False)` are looked for (the positions where `=` follows an `@name` in the middle of the line; the name may be `"..."`, and the white space around `=` may be absent: `align 1@b=internal`), and it divides at those that are not at the beginning of the line and up to whose name the brackets are closed.

A line with fewer than two `=` is not divided (a second `@name =` needs a second `=`).

**Callers** `_split_metadata_defs` **Callees** `_mask_strings`, `_depth`, `definition_starts`

#### 4.8.35 `_split_metadata_defs(code: str) -> list[str]`

**Role** Divides one module-level line into several definitions (specification section 18.6).

**Processing** If the line begins with `@`, it is left to `_split_global_defs`. If it does not begin with `!`, it is returned as it is. If it begins with `!` (and there are two or more `=`), it divides at those positions of `definition_starts(code, "!", quoted=False, value=True)` (a `!name =` in the middle of the line, with something following the `=`) that are outside brackets, not inside a string, and not at the beginning of the line (`!9 = !{null}!10 = ...`). Despite the name of the function, it handles lines of global variables too.

A line with fewer than two `=` is not divided (a second `!name =` needs a second `=`).

**Callers** `statements` **Callees** `_split_global_defs`, `_depth`, `_in_string`, `definition_starts`

#### 4.8.36 `_in_string(code: str, pos: int) -> bool`

**Role** Returns whether the position `pos` is inside a string literal.

**Processing** Looks for `"` in order with `find`, and it is true if the end of the string found with `skip_string` goes beyond `pos`.

**Callers** `_split_assignments`, `_split_metadata_defs`, `statements` **Callees** `skip_string`

#### 4.8.37 `_body_brace(code: str) -> int | None`

**Role** Returns the position of the `{` that opens the body of the function in a `define` statement. `None` if there is none.

**Processing** Skips the parameter list with `match_bracket` from the first `(` after the first `@name` or `@N`, and returns the position of the last of the `{` outside brackets after it. A `{` inside brackets, as in `prologue <{ ... }>`, is excluded.

**Callers** `statements` (including the nested `continues`) **Callees** `match_bracket`, `skip_string`, `name_end`

#### 4.8.38 `_closing_brace(text: str) -> int | None`

**Role** Returns the position of the `}` that closes the body (the `}` at depth 0) in `text`, which begins just after the `{` that opens the body. `None` if there is none.

**Processing** On the text with the inside of strings blanked, jumps to the next `}` with `str.find` while keeping the depth by the number of brackets in the stretch jumped over (`_depth_change`).

**Callers** `statements` **Callees** `_depth_change`, `_mask_strings`

#### 4.8.39 `_split_body_text(text: str) -> list[str]`

**Role** Divides the code of the body of a function written on one line into the lines of labels and instructions (specification section 18.6).

**Processing** For each part divided by `_split_assignments`, the following is repeated: a leading `label:` (`label_at_start`; one that does not begin with `%` `@` `!` `#`) is cut out, a part that is only a label is left as it is, and a trailing `label:` (`label_at_end`, outside brackets) is cut out. Lines of instructions get an indentation of 2 spaces. Last, the lines that are not labels are divided with `_split_unassigned`.

**Callers** `statements` **Callees** `_split_assignments`, `_depth`, `_split_unassigned`, `is_label_name`, `label_at_end`, `label_at_start`

#### 4.8.40 `_unescape_lexed(body: str) -> bytes`

**Role** Returns the byte string in which `\\` and `\XX` inside quotes are turned back into 1 byte (the same as `UnEscapeLexed` of LLVM; specification section 18.6).

**Processing** The string is made into bytes as UTF-8 (`surrogateescape`), `\\` becomes `\`, and `\` with 2 hexadecimal digits becomes 1 byte. Any other `\` is kept as it is.

**Callers** `_name_segments` **Callees** none

#### 4.8.41 `printed_name(prefix: str, name: bytes) -> str`

**Role** Returns a name in the form that the IR printer of LLVM 18.1 writes (specification section 18.6).

**Processing** If the name is not empty, does not begin with a digit, and all its bytes are `[-a-zA-Z0-9._]`, it is returned with `prefix` and without quotes. Otherwise it is put in quotes, with `\` as `\\`, printable ASCII characters (except `"`) as they are, and any other byte as `\XX` (the same as `printEscapedString` of the IR printer). `$` is a character that needs quotes.

**Callers** `_name_segments` **Callees** none

#### 4.8.42 `normalize_spacing(line: str) -> str`

**Role** Normalizes the white space between tokens to the form that the IR printer writes (specification section 18.6). White space is supplied where the IR printer puts it, and removed where it puts none. The IR parser of LLVM 18.1 reads both forms as the same tokens.

**Processing** First `_may_need_spacing` decides on the raw line whether any of the following 6 could apply, and if none could, the line is returned as it is (more than 90 % of the lines in the form of the IR printer end here; the raw line includes the code with the inside of strings blanked, so nothing is missed). `_may_need_spacing` does not scan the line but looks with `in` for the 2-character sequences that each edit cannot do without: ` (`, `x ` (one with a digit just before it, `_digit_before`), `< ` or `} `, `_glued_int` if there is a `-`, an opening quote touching a name character if there is a `"` (`_glued_quote`: in a line without a comment the `"` pair up from the left, so the character just before each odd-numbered `"` is looked at), and last `<` `[` `{` `%` `@` `!` just after a name character (looked at in order with `str.find`). A line that contains a tab or a non-ASCII character (decided on the raw line, comment included) is not decided here and goes on to the next step. For the other lines, if there is a `;` the comment is removed before the 2-character sequences are looked for. For a line where one could apply, the comment is removed, and on the code with the inside of strings blanked (`_mask_strings`), `_spacing_edits` collects the following edits. If there is none, the line is returned as it is.

| Edit (in the order of `_spacing_edits`) | Applies to | Edit |
|---|---|---|
| A number and `x` | An `x` before white space with a run of digits just before it (`_digits_before`) (`16x i16`; excluded if the run of digits is in the middle of a name) | A space is inserted after the number (`16 x i16`) |
| An integer type and a negative number | A `-` with `i` and digits before it and a digit after it, where the run of name characters after it is not followed by `:` (`_glued_int_at`; `i16-1`; the label name `i8-1:` is excluded) | A space is inserted after the type (`i16 -1`) |
| A word and `<` `[` `{` `%` `@` `!` | One with a run of identifier characters just before it (`_ident_before`; not beginning with a digit) (`fmul<4 x float>`, `inbounds%T`) | A space is inserted after the word (`fmul <4 x float>`, `inbounds %T`) |
| A word and `"` | The same, where the word is not `c` (`asm"nop"`, `asm sideeffect"nop"`, `section".x"`; the `c"` of a string constant is excluded) | A space is inserted after the word (`asm "nop"`) |
| A word and `(` | One where the identifier before the white space before `(` is a word of `_GLUED_PAREN_WORDS`, or a name that begins with `!` and an upper-case letter and contains no `_` (`!DIExpression` and so on) (`memory ( none )`, `addrspace (1)`, `!DIExpression ()`) | The white space is removed (`memory( none )`) |
| The brackets of a packed structure | The white space between `<` and `{`, and between `}` and `>` (`< { i32 } >`) | The white space is removed (`<{ i32 }>`) |

The 5 edits other than the brackets of a packed structure exclude a word (likewise a run of digits, and `i` with digits) that is in the middle of a name (what is just before is a name character or `%` `@` `!` `#` `^` `"`: `_free_before` is false).

This is done as edits to the original text, rather than by cutting the line into tokens and joining them again with the white space of the IR printer, for two reasons. One is that, to put the text as written into `<unparsed>` (specification section 18.2), the correspondence from positions after the rewriting to positions before it (`_spacing_segments`, `written_slices`) is needed, and joining again would lose it. The other is speed: a line in the form of the IR printer has no edit at all, and the line can be returned as it is with only the `in` tests of `_may_need_spacing` (cutting into tokens and joining again would take the time to cut and to rebuild the string for every line). The number of spaces is not normalized (`i32  %x` stays as it is): the cutting out of tokens (`split` and `strip`) absorbs differences in number, so the XML does not change, and normalizing it would mean rewriting almost every line that contains white space. The edits are collected as tuples `(position, string to insert, number of characters to delete)` and applied in order from the largest position, so an earlier edit does not shift the position of a later one. Last, the comment is put back as it was. The white space inside brackets (`( none )`) is not changed.

That, with this rewriting, differences in the white space between tokens do not affect the XML is checked by the test script `tests/llvmtest/spacing.py`.

```llvm
%T = type < { i32 } >
attributes #0 = { memory ( none ) }
```

These 2 lines are converted as `%T = type <{ i32 }>` and `attributes #0 = { memory( none ) }` (the former becomes `<ident_packed_struct>`, and the latter `<memory>` with three children).

**Callers** `normalize_line` **Callees** `_may_need_spacing` (→ `_glued_quote`, `_digit_before`, `_glued_int`), `strip_comment`, `_mask_strings`, `_spacing_edits`

#### 4.8.43 `_spacing_segments(line: str) -> list[tuple[str, int, int]] | None`

**Role** Returns the result of `normalize_spacing(line)` as a list of segments `(text, start, end)`. Each segment is a pair of the text of a part of the result and the range `line[start:end]` of `line` that it stands for. If edits overlap, `None` is returned (no position table is made for that line; `normalize_line`, `written_slices`).

**Processing** As in `normalize_spacing`, the edits `(position, string to insert, number of characters to delete)` are collected with the same `_spacing_edits` on the code with the comment removed and the inside of strings blanked. The edits are looked at in order from the smallest position (for the same position, in the order of the string to insert), and if an edit begins before the end `cur` of the previous edit, `None` is returned. Otherwise the unchanged parts `(code[cur:position], cur, position)` and the parts of the edits `(string to insert, position, position + number of characters to delete)` are listed alternately, and last the remaining part (including the comment) `(line[cur:], cur, len(line))` is added. If there are no edits, the whole line is one segment.

`normalize_spacing` applies the edits in order from the largest position and does not examine overlaps. When no edits overlap, the texts of the segments joined together are the same as `normalize_spacing(line)`.

**Callers** `normalize_line` **Callees** `strip_comment`, `_mask_strings`, `_spacing_edits`

#### 4.8.44 `_segment_maps(line: str, segs: list[tuple[str, int, int]]) -> tuple[str, list[int], list[int]]`

**Role** From the list of segments `segs`, makes and returns the string `new` of the texts of the segments joined together, and the tables of the minimum `lo` and the maximum `hi` of the positions of `line` that each position of `new` (from 0 to `len(new)`) stands for.

**Processing** `lo` is initialized to `len(line)` and `hi` to 0, and for each segment, pairs of a position of `new` and a position of `line` are made, taking the minimum for `lo` and the maximum for `hi`.

- A segment whose text is the same as `line[start:end]`: each position in the segment corresponds one to one
- A segment that differs (an insertion, a deletion, a rewritten name): the position of the beginning of the segment corresponds to `start` (with `end` as the maximum if the text is empty), the positions inside the segment to `start` through `end`, and, if the text is not empty, the position of the end of the segment to `end`

For a deletion (the text is empty), one position of `new` corresponds to the whole deleted range of `line`.

**Callers** `normalize_line` **Callees** none

#### 4.8.45 `normalize_line(line: str) -> str`

**Role** Returns `normalize_names(normalize_spacing(line))`. If the line changed, the line before the rewriting and the table from positions after the rewriting to positions before it are recorded in `_WRITTEN` (section 3.6). `statements` calls it in order for each of the lines it returns.

**Processing**

1. Finds `new = normalize_names(normalize_spacing(line))`
2. If `new` differs from `line`, the key `k` is `_NORMALIZED_COUNT[0]` (the number of this line), and the following is done
    - If `_spacing_segments(line)` is `None`, nothing is recorded
    - Otherwise, the line `mid` after the rewriting of white space and its tables are made with `_segment_maps`. From `_name_segments(mid)` (one segment of the whole of `mid` if `None`), the final line and its tables are made with `_segment_maps`. If the final line agrees with `new`, the two tables are composed (position after the rewriting of names → position after the rewriting of white space → position before the rewriting), and `_WRITTEN[k] = (line, lo, hi)`. If it does not agree, nothing is recorded
3. Whether or not the line changed, `_NORMALIZED_COUNT[0]` is increased by 1, and `new` is returned

```llvm
declare i32 @k() memory ( none )
```

This line becomes `declare i32 @k() memory( none )`, and what is recorded in `_WRITTEN` is a table in which the position just before `(` after the rewriting (23) corresponds to 23 (the minimum) and 24 (the maximum) before the rewriting, that is, to before and after the deleted space. The other positions correspond to the same position before `(` and to the position one further on after it.

**Callers** `statements` **Callees** `normalize_spacing`, `normalize_names`, `_spacing_segments`, `_segment_maps`, `_name_segments`

#### 4.8.46 `normalize_names(line: str) -> str`

**Role** Rewrites `%` `@` `$` names and labels into the form that the IR printer writes (specification section 18.6). `%"foo"` → `%foo`, `%a$b` → `%"a$b"`, `"entry":` → `entry:`.

**Processing** If `_name_segments(line)` is `None`, `line` is returned as it is. Otherwise the texts of the segments are joined and returned.

**Callers** `normalize_line` **Callees** `_name_segments`

#### 4.8.47 `_name_segments(line: str) -> list[tuple[str, int, int]] | None`

**Role** Returns the rewriting of `normalize_names` as a list of segments `(text, start, end)` of the same form as `_spacing_segments`. `None` is returned if the code has neither `"` nor `$`.

**Processing** If the raw line (comment included) has no `$`, `%"` or `@"` and does not begin with `"`, `None` is returned (the code is the leading part of the line, so what is not in the line is not in the code either). Otherwise the code is taken out with `strip_comment`, and segments are made from the beginning as follows.

1. For an unquoted label that contains `$` at the beginning of the line (`a$b:`), the white space before it is one segment, and a segment with the name of the label rewritten with `printed_name` is added
2. For each string literal, it is a name if there is a character just before it and that is `%` `@` `$` (and what is before that is not a letter, a digit or `_` `.` `-`), and a label if it is at the beginning of the line (after the indentation) and is followed by `:` and a space, a tab or the end of the line; its content is made into bytes with `_unescape_lexed` and rewritten with `printed_name`. For a name, the one-character segment of the `%` or the like just before it is replaced by one segment of the `%` and the rewritten name together. A name with empty content (`%""`), an unclosed string, and any other string (`c"..."`, `!"..."`, the strings of attributes and so on) become one segment as they are
3. For an unquoted `%` `@` `$` name (one where what is just before is not a letter, a digit or `_` `.` `-` `$`), if the run of name characters after the prefix (`word_at`) contains `$` and does not begin with a digit, a segment with it put in quotes by `printed_name` is added
4. Every other character becomes a segment of one character

Last, the part after the code (the comment, beginning with `;`) is added as a segment as it is.

A string at a position with no character before it (the beginning of a line without indentation) is not regarded as a name. Such a string is rewritten as a label if it satisfies the conditions for a label (`"entry":` → `entry:`), and kept as written if not (`"abc" x` does not change).

Even for a line that contains `"` but has nothing to rewrite (`call void @f(ptr "x")` and so on), not `None` but a list of segments without rewriting is returned.

If the code has no `$`, `%"` or `@"` and the line does not begin with `"`, `None` is returned (the only things for which rewriting can occur are quoted names, names that contain `$`, and quoted labels at the beginning of a line).

**Callers** `normalize_names`, `normalize_line` **Callees** `strip_comment`, `skip_string`, `printed_name`, `_unescape_lexed`, `word_at`

#### 4.8.48 `_global_needs_more(a: str) -> bool`

**Role** Returns whether `a` is a definition of a global variable that has the word `global` or `constant` but ends before the initializer. `statements` joins the next line to a statement for which this is true.

**Processing**

1. False if `a` does not begin with `@name =` (`global_def`)
2. Looks for `global` or `constant` as one token (`find_keyword`) in the text with the inside of strings blanked (`_mask_strings`). False if there is none
3. True if there is only white space after that word (because the type is always required)
4. False if `external` or `extern_weak` is there as one token before the word
5. Reads what follows the word with `read_type`. False if an exception is raised. True if there is only white space after the type, and false if there is anything

The docstring gives as grounds that `LLParser::parseGlobal` of LLVM 18.1.3 reads an initializer unless the linkage is `external` or `extern_weak` (`isValidDeclarationLinkage`). So an `external` declaration that ends with only the type (`@e = external global i32`) is not joined with the next line.

```llvm
@g = global i32
  0, align 4
@h = global %T
  zeroinitializer
```

These 4 lines become the 2 lines `@g = global i32 0, align 4` and `@h = global %T zeroinitializer`.

Even when it is true, `statements` does not join if the next line of code is the beginning of a statement (`statement_starts`) (4.8.49).

**Callers** `statements` (the nested `continues`) **Callees** `_mask_strings`, `read_type`, `find_keyword`, `global_def`

#### 4.8.49 `statements(lines)`, `read_ahead(gen, n=64)`, `check_typed_pointer(code: str) -> None`, `forget_lines(upto: int) -> None`

**Role** `statements` is a generator that reads the iterator `lines` over the physical lines of the input from the beginning and returns the logical lines of one statement per line, one at a time, as tuples `(number, line, line as written or None)` (specification section 18.6, section 2.2 of this document). The numbers are given in order from 0. The third is, for a line that was neither joined nor divided, the physical line before the rewriting (used for the `<line>` of a module-level `<unparsed>` and of `<summary>`), and otherwise `None`.

`read_ahead(gen, n)` takes the items of the generator `gen` out `n` at a time (`itertools.islice`) and returns them in order. `irml_parse_module` uses `read_ahead(statements(lines))`, cutting 64 lines before giving them to the main loop (section 2.3). `check_typed_pointer(code)` calls `typed_pointer_spans` for the code of a line that contains `*`, and raises `IRMLError` if there is a typed pointer (section 2.3). `forget_lines(upto)` discards from `_LINES` and `_WRITTEN` the lines whose number is `upto` or less (the lines of statements whose conversion is over; section 3.6).

**Processing** (`statements`) It follows the steps of section 2.2. The lines read are held in the buffers `phys` (the lines) and `scans` (the results of `_scan`), and each time one statement is returned the lines of that statement are discarded. The nested function `fill(k)` reads with `next(it)` until the `k`-th line is in the buffer (false if the input is exhausted), removes the trailing `\n` of each line, applies `escape_xml_invalid` (only for lines that are not `str.isprintable`) and `_escape_in_strings` (only for lines with a `"` or lines that begin in the middle of a string; the string state at the end of the line is carried to the next line), and adds the result of `_scan` (`(line, None, False)` for a line with neither `;` nor `"`) to `scans`. At the start, `_WRITTEN` is emptied and `_NORMALIZED_COUNT[0]` is set back to 0. The following is done for each line at the head of the buffer.

1. A line whose code is empty (an empty line or a comment-only line) has `normalize_line` applied and is returned together with its physical line
2. While the nested function `continues(acc, in_str, in_body, i)` is true, the next physical line (the `i`-th of the buffer; read with `fill(i)` if not there) is joined. `continues` returns true in the following cases
    - It is in the middle of a string
    - **Inside a function** (`in_body`): `{` or `(` is not closed, it ends with `,`, `[` is not closed (except the table of `switch`; the table is joined later by `FunctionBody`), or the next line begins with `(` or `,`
    - **Outside a function**: in a `define` statement the `{` of the body is not there yet (`_body_brace` is `None`); brackets are not closed (`_depth`); it ends with `,` or `=`; it ends with one of the words `section` `partition` `code_model` `gc` `align` `prefix` `prologue` `personality`; in an `@name =` statement none of the words `global` `constant` `alias` `ifunc` is there yet (`has_keyword` and `ends_with_keyword` confirm that the word is one token, so the `global` of `@g=global i32 0` is also found as a word, and the line is not joined under this condition); in a `declare` statement there is no `@` outside brackets yet; the next line begins with `,` `[` `(` `<` `{`; the next line begins with a word of `FN_ATTR_KEYWORDS` or `LEGACY_FN_ATTRS`, or with `#` and a digit; `_global_needs_more` is true (there is no type after the word `global` or `constant`, or there is only a type in a definition that is not `external` or `extern_weak`) and there is a next line of code (the first line after skipping the lines whose code by `_scan` is only white space, that is, empty lines and comment-only lines) and it is not the beginning of a statement (`statement_starts`); or the whole statement is only a name (`top_level_name_only`). They are examined from the top, and true is returned at the first that fits. However, for a `define` statement the result is decided by the presence of the `{` of the body alone, and the later conditions are not examined

    An example of a statement of only a name is `@q` with the next line `= global i32 3`, which becomes `@q = global i32 3`. Under the condition of `_global_needs_more`, the line is not joined when the next line begins a module-level statement. For example, for an input in which `@dllimport.var = dllimport global i32` (with neither an initializer nor an `external` linkage, which is an error in LLVM 18.1) is followed by a comment-only line and `define private void @private() {` (`Bitcode/linkage-types-3.2.ll` of `llvm/test`), the global variable stays on one line without an initializer, and the `define` is converted as usual. This global variable becomes only `<var><type>i32</type></var>`, and no `<unparsed>` appears. That there is no initializer is found by `missing_initializers` in the post-processing of `irml_parse_module`, and gives `IRMLError` (4.8.55, specification chapter 11). When lines are joined, the comment-only lines between them are also joined one by one (their code is empty), and their comments are handled as in step 3. The name characters of `top_level_name_only` (`_TOP_NAME_CHARS`) include `\`, so a metadata name that contains `\`, such as `!llvm.named.register.r1\3A0`, is also handled as one name. A line that fits none of the conditions, such as `@anInt = global i32 1` with the next line `alias i32 @anAlias`, is not joined and stays a separate line (it becomes a module-level `<unparsed>` in `irml_parse_module`)
3. When lines were joined, the last of the comments of the joined lines (that of the last line with a comment) is attached to the end of the statement, and the earlier ones are output before the statement as lines `;comment`. If a line ends in the middle of a string, the break between the lines is made `\0A` and the lines are joined without a space
4. The statement is divided
    - A `define` statement outside a function with code after the `{` of the body: if `}` is found with `_closing_brace`, it is divided into the header, the result of `_split_body_text`, and `}` (a function on one line). If not, it is divided into the header and the result of `_split_body_text`, and the state goes inside the function
    - Anything else outside a function: divided with `_split_metadata_defs`
    - Inside a function, ending with `}` and with a negative difference of `{`: the last instruction and `}` are on the same line (`ret void}`). Divided into the result of `_split_body_text` and `}`
    - Anything else inside a function: divided with `label_at_end` (a label after an instruction) or `label_at_start` (an instruction after a label), and each statement is further divided with `_split_assignments` and `_split_unassigned`
5. The state goes inside a function at a `define ... {` statement and outside at a `}` statement

Each statement is returned with `normalize_line` applied. A line that was neither joined nor divided in steps 2 to 4 is returned together with the physical line before the rewriting as the third item (the rewriting is not applied to it). `normalize_line` records in `_WRITTEN` the line before the rewriting and the position table for a line changed by the rewriting. After returning, the lines of that statement are discarded from the buffers (`del phys[:i], scans[:i]`).

Each test of the nested `continues` is made only for the lines that could fit: the depth of brackets inside a function is counted only for lines that contain one of `(` `{` `[` (the difference of `str.count` for a line without `"`, and `_bracket_depths` for one with); the test for ending with a value word is made for lines that end with a letter, the test for global variables for lines that begin with `@`, the test for `declare` for lines that begin with `d`, the test for a function attribute word on the next line when the next line begins with a letter, `_` or `#`, and the test for a line of only a name for lines that begin with `%` `@` `$` `!` `^` and contain no white space (or have a `"` name). For a line inside a function that contains no `:`, the tests for labels (`label_at_end`, `label_at_start`) are not made. `continues` is defined only once, outside the loop (no closure is made for each line), and receives `in_body` and `i` as arguments.

**Callers** `irml_parse_module` (through `read_ahead`) **Callees** `escape_xml_invalid`, `_escape_in_strings`, `_scan`, `_brace_depth`, `_body_brace`, `_depth`, `_bracket_depths`, `_mask_strings`, `_top_level_has`, `_global_needs_more`, `_closing_brace`, `_split_body_text`, `_split_metadata_defs`, `_in_string`, `_split_assignments`, `_split_unassigned`, `normalize_line`, `ends_with_keyword`, `global_def`, `has_keyword`, `ident_at`, `label_at_end`, `label_at_start`, `statement_starts`, `switch_starts`, `top_level_name_only`

#### 4.8.50 `irml_parse_module(lines) -> etree._Element`

**Role** Reads the iterator over the physical lines of a `.ll` once from the beginning, makes the LLVM-IRML tree, and returns the root element. It is the entry as a library (section 1.4 of this document).

**Processing** It follows the flow of sections 2.1 to 2.9. The main points are supplemented here.

- **Preparation**: Makes the root `<LLVM-IRML>` and `<header>`. Makes a `TypeTable` and puts it into `_TABLE`, and empties `_UNPARSED`. Makes `stream = read_ahead(statements(lines))`, and the main loop takes out one statement at a time with `for i, raw, physical in stream`. At the beginning of each line, `_LINES` is emptied and only that line is put in (`forget_lines(i - 1)` if there is anything in `_WRITTEN`), and `_CTX[:] = [i]` (the number of that line) (for `written_slices` of the check of the remainder; section 3.6). The variable `written` is the physical line if there is a `physical`, and the logical line if not (for the elements that keep the line as written; specification section 18.1). A line with code that contains `*` is put through `check_typed_pointer` (section 2.3)
- **Dispatch by the kind of statement**: The functions that read each kind of statement (`header_line`, `is_summary_entry`, `module_asm_string`, `comdat_def`, `type_def`, `uselistorder_parts`, `attributes_line`) are called only when the first character of the code is the beginning of a statement of that kind (`s`/`t`, `^`, `m`, `$`, `%`, `u`, `a`). Most of the lines of a module begin with `!` or `@`, so for most lines the branch is taken without calling any of them
- **The nested function `section(name)`**: section 2.4
- **The state variables**: `pending_func_attrs` (the content of `; Function Attrs:`; it becomes the `description` of the `<Function_Attrs>` of the next `define` / `declare`, and goes back to `None` when used; specification section 6.1), `summary` (the lines of `<summary>`), `carry` (the contents of the comment-only lines not yet placed), `carry_raw` (the `written` of the same lines; for the summary), `last_was_summary`
- **Comment-only lines**: `; ModuleID = '...'` and `; Function Attrs: ...` become attributes of elements and do not become `<comment>`. The others are accumulated in `carry` and `carry_raw`
- **Header lines**: If `header_line` can read it, the value is put in with `source_filename` or `target_name` as the attribute name (specification chapter 4). A form that does not match (a line without `=` and so on) goes on to the last branch and becomes a module-level `<unparsed>` (specification section 18.1). The variable `header_done` is set to true when the first line that is neither a header line nor a comment-only line is read. If there is a line that `header_line` can read after it became true, `IRMLError` (`expected top-level entity`) is raised (specification chapter 4, section 18.5; `LLParser::Run` of LLVM 18.1.3 reads only these lines at the beginning, with `parseTargetDefinitions`)
- **Summary lines**: The comment-only lines before it (the content of `carry_raw`) and the `written` of the line are added to `summary`. `carry` is discarded (specification chapter 17)
- **`define`**: Until the header ends with `{`, the next line is taken out with `next(stream)` and the code is joined with 1 space (after `statements` it is normally already joined), and the numbers of the lines of the header are collected in `head_ctx`. `head.removeprefix("define").rstrip().removesuffix("{")` is passed to `emit_signature`. Since it is `removesuffix`, only one trailing `{` is removed (if it ends with `{{`, one remains). Next, `_CTX[:] = head_ctx`, the fragments of `<unparsed>` of the header are found with `unconsumed_spans` and `written_slices` for `head.rstrip().removesuffix("{")` (including `define`) (there is no body yet), and the lines of the header are discarded with `forget_lines`. A `FunctionBody` is made, and until a line with only `}` comes, the lines of the body are taken out of `stream` and `(number, code, comment, whether there is a comment)`, divided with `strip_comment`, is passed to `FunctionBody.line` (code that contains `*` goes through `check_typed_pointer` first). If the end of the file is reached without a `}` line, `IRMLError` (`found end of file when expecting more instructions`) is raised (specification chapter 8, section 18.5). After `FunctionBody.finish`, `<Function_Attrs>` is added, and the fragments of the header are added with `_append_unparsed` (section 2.5). The comments of the header line are placed just after `<metadata>`, and the comments of the `}` line at the end of `<define>`
- **`declare`**: Makes `<declare>` in `<declarations>`, and does `emit_signature` (`code.removeprefix("declare")` is passed), `<Function_Attrs>`, and `report_unparsed` (the whole code of the line)
- **Numbered metadata** (a name whose part after `!` is not only digits is named; decided with `is_digit`): First the whole statement is read by the grammar of tokens with `metadata_def` (the check of the remainder is not made). Only for the forms for which `Fallback` is raised, the words before the `!` of the right-hand side (`distinct`; there need be no white space, as in `distinct!{...}`) are put into the `storage` attribute (there may be several), `emit_metadata_value` is called, and its return value is passed to `report_unparsed` as `known` (specification section 14.2)
- **Named metadata**: For `!{...}`, a `<node>` for each element is made inside `<nodes>` (specification section 14.1). For any other value, since the value of a named metadata is always `!{...}`, `IRMLError` (`named metadata !name: the value must be !{...}: value`) is raised as invalid input (specification section 18.5)
- **A line that fits none**: `written` (including the comment) is put into a `<line>` of `<unparsed>` and added to `_UNPARSED`. The comment-only lines before it are placed as `<comment>` just before the `<line>` inside `<unparsed>`
- **Post-processing**: section 2.9. After the main loop, `_LINES` and `_WRITTEN` are emptied and `TypeTable.finish` is called

In the final walk, first `IMPLIED_ATTR` is removed from the whole tree with `etree.strip_attributes` (processed in C), and then only the elements (not comments) are visited with `root.iter(etree.Element)`. An element without content (an element with children has `None` as content, since this is before indentation) and an element whose content contains none of `MD_SPACING_CHARS` (white space, `,` `|` `:` `=` `(` `{` `[` `<` `;`) (mostly names, numbers and words) are subject neither to the normalization of white space nor to the delimiter check, so they are skipped with one set test (the test is `_has_md_spacing_chars`).

**Callers** `_run` **Callees** `missing_initializers`, `canonical_metadata_text`, `delimiter_violation`, `raise_delimiter_violations`, `TypeTable`, `TypeTable.finish`, `read_ahead`, `statements`, `forget_lines`, `strip_comment`, `check_typed_pointer`, `IRMLError`, `_unquote`, `header_comments`, `place_comments`, `el`, `report_unparsed`, `emit_type_definition`, `emit_signature`, `unconsumed_spans`, `written_slices`, `FunctionBody`, `_append_unparsed`, `comment_element`, `attach_comments`, `emit_uselistorder`, `emit_attribute_group`, `split_top_level`, `metadata_def`, `emit_metadata_value`, `emit_global`, `attributes_line`, `comdat_def`, `header_line`, `ident_at`, `is_summary_entry`, `module_asm_string`, `module_id_of`, `type_def`, `uselistorder_parts`

#### 4.8.51 `class IRMLInternalError(Exception)`

**Role** The exception that says the converter was about to output an XML that goes against a rule that the specification defines the converter to keep (at present only the rule of delimiters of specification section 3.2). Unlike `IRMLError`, it expresses an error of the converter, not of the input, so it is not made a class derived from `IRMLError`. `main` makes the exit code 2 (section 1.3 of this document, specification section 18.5). It has no body.

**Callers (where it is raised)** `raise_delimiter_violations` (from the final walk of `irml_parse_module`)

#### 4.8.52 `delimiter_allowed(e: etree._Element, text: str) -> bool`

**Role** Returns whether the content `text` of an element `e` without child elements may have delimiters (the four cases of the table of specification section 3.2). It is the same condition as the pattern `delimiters` of Schematron (`LLVM-IRML.sch`).

**Processing** Returns true if `content_kind(e, text)` is not `None`. `content_kind` returns which of the following it is, as `"quoted"`, `"string"`, `"metadata"` or `"free"`, and returns `None` if it is none of them. The test of 4 is made before that of 3 (content that begins with `!` inside `<unparsed>` is `"free"`).

1. A string or name in quotes: there are exactly two `"`, and `text` ends with `"` and either begins with `"` or has `"` after one of the characters `% @ $ ! c`
2. An element that holds a string without its quotes: the element name is in `UNQUOTED_STRING_TAGS` (`asm_string`, `constraints`, `module_asm`, `section`, `partition`, `gc`, `code_model`, `syncscope`), the parent is `<string_attr>`, it is a `<tag>` whose parent is `<bundle>`, or it is a `<name>` whose parent is `<target_ext>`
3. The content of metadata: `text` begins with `!`, it is the `<value>` of a `<data>` of `<metadata>`, or among the ancestors there is one of `METADATA_ANCESTORS` (`metadata_def`, `named_metadata`, `summary`) or an element whose name begins with `DI`
4. An element that keeps the input as written: the element itself or an ancestor is `<unparsed>` or `<comment>` (`FREE_TAGS`)

**Callers** `delimiter_violation` **Callees** `content_kind`

#### 4.8.53 `delimiter_violation(e, text) -> str | None`, `raise_delimiter_violations(bad: list[str]) -> None`

**Role** `delimiter_violation` returns, if the content `text` of an element `e` without child elements has a delimiter (space, tab, line feed, carriage return, `,`, `;`, `|`; `DELIMITERS`) outside the exceptions of specification section 3.2, a string giving the element name, the content and the position as an XPath, and `None` if not. `raise_delimiter_violations`, if there is even one violation collected, raises `IRMLInternalError` with the first one and the number of the others. The final walk of `irml_parse_module` (section 2.9) calls it for every element whose tag is a string (leaving out the comments of lxml and the like) and that has no child elements.

**Processing** (`delimiter_violation`) `None` if the content is only white space, contains no character of `DELIMITERS`, or `delimiter_allowed` is true. An element whose content is only white space is not covered (specification section 3.2). The tree is not changed.

```
$ python3 llvmir2xml.py v.ll -o v.xml
error: IRMLInternalError: 3.2: the content of an element holds a delimiter: <input2> '%x    %z=fsub <4 x float>%y' at /LLVM-IRML/define[1]/block/body/fadd/input2
```

**Callers** `irml_parse_module` **Callees** `delimiter_allowed`, `IRMLInternalError`

The test input `tests/ll/direct/t_delimiter.ll` (the word `iXLen`, which cannot be read as a type, goes into the content of `<value>` together with the value) tries this ending (section 8.5 of TESTS.md).

#### 4.8.54 `xml_to_string(root: etree._Element, pretty: bool = True) -> str`

**Role** Makes the tree into an XML string. It passes `pretty_print=pretty`, `xml_declaration=True` and `encoding="UTF-8"` to `etree.tostring`, turns the bytes back into a string as UTF-8, and returns it. The XML declaration is `<?xml version='1.0' encoding='UTF-8'?>`.

**Callers** `_run` **Callees** none

#### 4.8.55 `missing_initializers(root: etree._Element) -> list[etree._Element]`

**Role** Returns those `<global>` of the tree `root` that need an initializer but have none (specification chapter 11, section 18.5). `irml_parse_module` calls it in the post-processing and raises `IRMLError` if there is even one. The LangRef of LLVM requires an initializer for the definition of a global variable, and `LLParser::parseGlobal` of LLVM 18.1.3 reads an initializer unless the linkage is `external` or `extern_weak` (`GlobalValue::isValidDeclarationLinkage`) (according to the comment in the code). A definition that `statements` left without an initializer (the example `@dllimport.var = dllimport global i32` of 4.8.49) and the like are of this kind.

**Processing** Returns `root.xpath(MISSING_INITIALIZER_XPATH)`. What is selected is those of `/LLVM-IRML/globals/global` whose `<kind>` is `global` or `constant`, that have neither `<external>` nor `<extern_weak>` as a child, and that have neither `<value>` nor `<value_info>` among their descendants, leaving out those inside `<metadata>` and `<attrs>`. `alias` and `ifunc` are not covered. The tree is not changed.

```llvm
@v = dllimport global i32
@e = external global i32
```

Only `@v` is returned. `@e` is a declaration and is not returned.

**Callers** `irml_parse_module` **Callees** none

#### 4.8.56 `main(argv: list[str] | None = None) -> int`

**Role** The entry point of the command line (sections 1.2 and 1.3 of this document, specification sections 18.4 and 18.5). It parses the arguments, leaves the body of the processing to `_run`, and turns exceptions into exit codes.

**Processing** Registers `input`, `-o`/`--output`, `--compact` and `--allow-unparse` (whose help says that the XML is written and the exit code is 0 even if there is an `<unparsed>`) with `argparse.ArgumentParser` and parses with `parse_args(argv)` (if something is wrong, `argparse` ends with the exit code 2). It calls `_run(args)` and returns its return value. If `IRMLError` is raised, it writes `error: reason` to standard error and returns `EXIT_INPUT_ERROR` (1). For any other exception of a class derived from `Exception` (`FileNotFoundError`, `UnicodeDecodeError`, a class derived from `OSError` when the output cannot be written, an internal error of the converter and so on), it writes `error: name of the exception type: reason` and returns `EXIT_OTHER_ERROR` (2). The `if __name__ == "__main__": raise SystemExit(main())` at the end of the file makes the return value the exit code.

**Callers** none (when run as a script) **Callees** `_run`

#### 4.8.57 `_run(args) -> int`

**Role** For `main`, does the reading of the input, the conversion, the report of `<unparsed>` and the writing, and returns the exit code.

**Processing** Standard input if `args.input` is `-`, and otherwise the file opened as UTF-8, is given to `irml_parse_module` as an iterator over lines (the whole text is not read first). The `<unparsed>` made during the conversion are recorded in `_UNPARSED` (section 3.6). If there is one or more and there is no `--allow-unparse`, the following is written to standard error without writing the XML, and `EXIT_UNPARSED` (3) is returned (section 1.2 of this document).

1. The report for each `<unparsed>` (in the order recorded, which is the order in the XML): for a module-level `<line>` that line is written, and for the others it is written with the name of the parent element and its identifying name
2. The count, `N unparsed fragment(s)`

```llvm
@a = global i32 0 align 4
```

```
$ python3 llvmir2xml.py m.ll -o m.xml
unparsed: <global> @a: align 4
1 unparsed fragment(s)
```

Otherwise (there is no `<unparsed>`, or there is `--allow-unparse`), the string is made with `xml_to_string` (without indentation for `--compact`), written to the file of the path that `output_path` returns (standard output if `None`), and `EXIT_OK` (0) is returned. Exceptions are not caught and are left to `main`. Nothing is written for an exception before the conversion is over, so no XML is output with the exit codes 1 and 2 either.

**Callers** `main` **Callees** `irml_parse_module`, `xml_to_string`, `output_path`

#### 4.8.58 `output_path(input_path: str, output: str | None, ext: str) -> str | None`

**Role** Decides the path to write to (section 1.2). `None` means standard output.

**Processing** `None` if `-o -` was given, or there is no `-o` and the input is standard input (`-`). If there is a `-o`, it is returned as it is. Otherwise `os.path.splitext(input_path)[0] + ext` is returned (`a/b.ll` → `a/b.xml`; `a/b` without an extension gives `a/b.xml`). If that path already exists and is the same file as the input (`os.path.samefile`), `ValueError` is raised so as not to overwrite the input (`main` makes the exit code 2). `xml2llvmir.py` has the same function and passes `.ll` as `ext`.

The default output is the file that corresponds to the input, not standard output, because putting the `.ll` and the XML as a pair in the same place is the usual way of use, and this saves writing `-o` each time. When standard output is wanted, it can be chosen with `-o -`.

**Callers** `_run` **Callees** none

### 4.9 normalization of metadata spacing

These are the functions that normalize the white space of the content of metadata put in as a string to the form of the IR printer (specification section 18.6).

#### 4.9.1 `content_kind(e: etree._Element, text: str) -> str | None`

**Role** Returns which of the exceptions of specification section 3.2 the content `text` of an element `e` without child elements falls under (see 4.8.52). It is used by `delimiter_allowed` and `canonical_metadata_text`.

**Callers** `delimiter_allowed`, `canonical_metadata_text` **Callees** none

#### 4.9.2 `canonical_metadata(text: str, md_brace: bool = False) -> str`, `canonical_metadata_text(e, text) -> str`

**Role** `canonical_metadata` returns the content `text` of metadata put in as a string, with the white space between its tokens in the form of the IR printer (specification section 18.6). `canonical_metadata_text` returns, if the content `text` of an element `e` without child elements is `"metadata"` by `content_kind`, the content in this form, and otherwise `text` as it is. The final walk of `irml_parse_module` calls it for every element concerned (section 2.9).

**Processing** (`canonical_metadata`) It divides with `md_tokens` into strings (including the prefixes `!` `c` `%` `@` `$`), words (runs of `_MD_WORD_CHARS`) and one-character symbols (`_MD_PUNCT`) (other characters do not become tokens; the same mechanism of `_with_strings` as `tokenize`: 4.10.3). Unlike `normalize_spacing` (4.8.42), this one cuts into tokens and joins them again. This is because the whole of the string kept as the content of an element has to be normalized to the form of the IR printer (it becomes the content of the XML, the number of spaces included), and since it is already in the element, no correspondence of positions is needed. It covers only the metadata elements whose content has white space or symbols (`MD_SPACING_CHARS`), and the others (mostly content of only names, numbers and words) are skipped with the one set test of the final walk. If the tokens joined together do not agree with `text` with the white space outside strings removed (`_without_spaces`), `text` is returned as it is. The following white space is put between tokens: none before and 1 after `,` and `:`; 1 before and after `|` and `=`; none inside the `{` of a metadata node (a `{` just after `!`, or the leading `{` if `md_brace`); 1 inside the `{` of a structure (none for an empty `{}`); none after `(` `[` `<` and before `)` `]` `>`; and before `(`, none after a word that begins with `!`, a word of `MD_GLUED_PAREN` or an opening bracket, and 1 otherwise.

**Processing** (`canonical_metadata_text`) Only content that contains one of `MD_SPACING_CHARS` (white space, `,` `|` `:` `=` `(` `{` `[` `<` `;`) is handled (`_has_md_spacing_chars`). For a `<line>` of `<summary>`, the code before the comment is normalized with `canonical_metadata`, and if there is a comment, ` ;` and the comment follow. The white space at the beginning of the line is removed, and a comment-only line begins at `;`. The `<operands>` of `<GenericDINode>` is handled with `md_brace=True`.

That this form does not change the form of the IR printer was confirmed with the 54,035 metadata contents of the XML of tests and the 3,195 of the XML of the normalized `.ll` of `llvm/test`.

**Callers** `irml_parse_module` (the final walk) **Callees** `content_kind`, `strip_comment`, `canonical_metadata`, `_without_spaces`, `md_tokens`

---

### 4.10 Parsing by tokens (token parser)

These are the functions placed under the separator `# token parser for the instructions of a function body`. They handle the instructions of function bodies (specification chapter 10) and the definitions of metadata (specification section 14.2) by dividing the text of a statement into a sequence of tokens only once, and making elements while reading that sequence on from the beginning. The order of reading is the grammar of the instruction itself (LangRef, LLParser), so a statement all of whose tokens were read has nothing left unread, and the check of the remainder (section 4.7) need not be made. Words that are not in the grammar (function attributes written directly, `#N` on an instruction that is not a call, an unknown leading word and so on: the input that specification section 18.6 makes `<unparsed>`) are skipped, and only statements with something skipped or left unread go through the check of the remainder to make `<unparsed>`. A statement that the grammar cannot read at all is signalled by the exception `Fallback`, and `emit_instruction` keeps only the result name and `<metadata>` and puts it through the check of the remainder. Forms of metadata definitions that cannot be read are passed to `emit_metadata_value` and the check of the remainder.

Types and values are cut out of the original text by the range of tokens and passed to the functions that describe types and values (`describe_type`, `render_type`, `emit_value`, `emit_param_attrs`; section 2.6).

#### 4.10.1 Constants

| Constant | Content |
|---|---|
| `_TOK_WORD_CHARS`, `_TOK_PREFIXES` | The characters of words of tokens, `[-+a-zA-Z$._0-9\\]`, and the prefixes of names, `% @ ! # ^ $`. A token is one of a string with a prefix (`c"..."`, `%"..."`, `@"..."`, `!"..."`, `$"..."`), a name, word or number (`%x`, `@f`, `!7`, `#3`, `^2`, `i32`, `1.0e+10`, `-1`), or any other single character (a bracket, `,`, `=`, `:`, `*`, a lone `!` and so on), and is cut at the same boundaries as by the lexer of LLVM (LLLexer) |
| `_TOK_OTHERS`, `_TOK_OTHERS_NUL` | `str.maketrans` tables that delete word characters, white space, `( ) , [ ] { } < > = * :` and the prefixes `% @ ! # ^` (the latter NUL too). The characters left in `src.translate(_TOK_OTHERS)` (`'`, `|` and so on) each become a token of one character |
| `OPEN`, `CLOSE`, `PAIR`, `PAIR_REV` | The bracket characters, and the correspondence between opening and closing |
| `PRIMITIVE_WORDS` | The words of primitive types (except `iN`) |
| `_NAME_CHARS_DEL`, `_IDENT_CHARS` (defined under the separator of the lexical helpers; section 3.8) | The table with which `is_local_name` and `is_label_name` delete name characters by `str.translate`, and the characters with which `_starts_instruction` cuts out an identifier by `str.lstrip` |
| `FN_ATTR_WORDS` | `FN_ATTR_KEYWORDS | LEGACY_FN_ATTRS` (the words of function attributes written directly) |
| `HANDLERS` | opcode → conversion function (`h_*`). The binary operations and the casts are handled through `BINARY_OPS` and `CAST_OPS`, and the calls (`call`, `invoke`, `callbr`) by `h_call`, so they are not in the table |
| `ATOMIC_HANDLERS` | The conversion functions of the 5 atomic instructions (`load`, `store`, `fence`, `atomicrmw`, `cmpxchg`). `load` and `store` are handled by the same functions even when not atomic (`emit_instruction` sends an opcode that is in `ATOMIC_HANDLERS` here unconditionally) |
| `SubElement` | An alias of `etree.SubElement` (used where elements are made directly; faster by just one attribute lookup) |

#### 4.10.2 `class Fallback(Exception)`

**Role** Says that the statement cannot be read by the grammar of tokens. It has no body. The methods of `Toks` and the `h_*` raise it, and `emit_instruction` catches it, removes the child elements made so far, keeps only the result name and `<metadata>`, and puts the statement through the check of the remainder (4.10.6). When `metadata_def` raises it, `irml_parse_module` catches it and passes the statement to `emit_metadata_value` and the check of the remainder.

#### 4.10.3 `class Toks`

**Role** The sequence of tokens of one statement and the reading position on it. It holds `src` (the text of the statement), `t` (the sequence of tokens; `tokenize`), `i` (the reading position), `n` (the number of tokens), `end` (the end of the range to read; smaller than `n` when the trailing metadata and `#N` are cut off), `sp_i` and `sp_pos` (the continuation of the search for positions: token `sp_i` is at or after `sp_pos` in `src`), and `skipped` (whether there was a word that a conversion function skipped without making an element, or something left unread; if set, `emit_instruction` puts the statement through the check of the remainder).

| Method | Content |
|---|---|
| `start_of(a)` | The position of token `a` in `src`. The tokens are in order with only white space between them, so the next token is looked for in order with `str.find` from the end of the previous token, and how far the search has got (`sp_i`, `sp_pos`) is remembered so that the next call continues from there (if the wanted position goes back, it starts again from the beginning). No table of the positions of all the tokens is made |
| `peek(k=0)` | The token at position `i + k`. `None` if out of range |
| `take()` | Returns the token at the position and advances by one. `Fallback` if out of range |
| `expect(tok)` | Advances by one if the token at the position is `tok`. `Fallback` if not |
| `accept(tok)` | If the token at the position is `tok`, advances by one and is true. False if not |
| `text(a, b)` | The original text of tokens `a` to `b-1` (cut out of `src`, from `start_of(a)` to the end of token `b-1`). For one token it is that token itself (no position is looked for) |
| `close_of(j)` | The position of the closing bracket that matches the opening bracket at position `j` (only brackets of the same kind are counted; the same as `match_bracket`). `Fallback` if it does not close |
| `skip_group()` | Skips the bracketed group that opens at the position |
| `next_sep()`, `next_sep_from(j)` | The position of the next `,` at bracket depth 0 from the position (or from `j`). `end` if there is none |
| `done()` | Whether the position is the end of the range |

`tokenize(src)` makes the sequence of tokens. A statement without `"` goes to `_split_plain`: if characters are left after deleting with `_TOK_OTHERS` (`'`, `|` and so on; there are none in most instructions), spaces are put around them; spaces are put around the 12 kinds of separator characters (`( ) , [ ] { } < > = * :`) (`str.replace`); a space is also put before the prefixes of names `% @ ! # ^` (so that a name stuck to the word before it, as in `i32%x` and `!m!0`, also becomes a separate token); and it is split at white space with `str.split`. A statement with `"` goes to `_with_strings`: the `"` are paired from the left and the string literals are cut out (a `%` `@` `!` just before is a prefix; `$` and `c` are word characters, so they are a prefix only when what is before them is not a word character or a prefix: `cc"x"` is `cc` and `"x"`), the text outside the strings is joined with a NUL marker (` \0 `) and put through `_split_plain` in one go, and the marker tokens are replaced by the respective strings (only when the statement contains NUL are the texts outside put through `_split_plain` one by one). Joining with the marker and cutting in one go is because putting the texts outside strings through `_split_plain` one by one repeats the chain of `replace` as many times as there are strings, and was about 30 % slower for a typical statement with one string (`!DILocalVariable(name: "x", ...)`). This way of writing, "put spaces around the separator characters and then `str.split`", was chosen by measuring the speed. Measuring the 11,563 instruction statements of `parser_O0_g.ll` alternately in the same process, this way took 26.7 ms, `findall` with a regular expression that cuts the same tokens 28.8 ms, splitting at white space with `split` and then cutting in Python only the pieces that contain separator characters 67.7 ms, and a loop that looks at one character at a time 73.0 ms. Python's `str` has no method that splits at several separator characters at once, so cutting directly at the separator characters becomes a Python loop and is slow, while the chain of `str.replace` and `str.split` runs entirely inside C and is the fastest. Mapping the separator characters to several characters such as ` ( ` with `str.translate` also falls off the fast path of C, unlike a mapping to one character, and was 5 times slower than the chain of `replace`.

#### 4.10.4 Reading types and values

The form of a token is tested with the methods of str.

| Function | Content |
|---|---|
| `is_primitive(tok)` | Whether it is a word of a primitive type: in `PRIMITIVE_WORDS`, or only digits after `i` (`is_digit`) |
| `is_ident(tok)` | Whether it is an identifier `[A-Za-z_][A-Za-z0-9_]*` (`str.isascii` and `str.isidentifier`) |
| `is_word(tok)` | Whether it is `[A-Za-z_][-A-Za-z0-9_.]*` (an unknown word that `h_call` may skip) |
| `is_local_name(s)` | Whether it is `%name` or `%"..."` (whether deleting everything but name characters with `_NAME_CHARS_DEL` leaves it empty) |
| `is_label_name(s)` | Whether it is the name of a label, `[-a-zA-Z0-9_.$]+` or `"..."` |
| `_plain(v)` | Whether a value of one token may be made the content as it is (it does not begin with `( [ { <` and is not a parameter attribute word; a value that `emit_value` writes as it is) |
| `read_type_text(tk)` | Reads the type at the position and returns its original text (the same range as `read_type`). A type that begins with a bracket as the whole group, `%name`, `target(...)`, a primitive type (including `addrspace(N)` after `ptr`). If it is not a type, `None` without moving the position. A `*` after the type is a typed pointer, so `Fallback` |
| `read_type_or_fail(tk)` | The same. `Fallback` if it is not a type |
| `value_to_sep(tk)` | The original text from the position to the next top-level `,` (a value). `Fallback` if empty |
| `value_to(tk, j)` | The original text from the position to `j`. `Fallback` if empty |
| `value_to_sep_or_close(tk)` | From the position to the next top-level `,` or closing bracket (inside the table of destinations of `indirectbr`) |
| `read_param_attrs(tk)` | Returns the parameter attributes that follow from the position, as a list of the same form as `strip_param_attributes`: `"key"="value"` / `"key"` (`STRING_ATTR`), a word of `PARAM_ATTR_KEYWORDS` (with the content of `(...)`, or the number after `align` and the like, or empty) |
| `_call_head_at(tk, i)` | Whether it can be read from position `i` as `[parameter attributes] [addrspace(N)] type callee` (the position is put back). It is used to decide whether `h_call` may skip unknown leading words (up to 8 words of `is_word`) |
| `read_align(tk)` | If `align N` is at the position and what follows `N` is `,` or the end of the range, `N` (and advances). Otherwise `None` |
| `label_ref(tk)` | The `%bb` of `label %bb` (`label` may be omitted) |
| `typed_value(parent, tag, tk, table)` | Makes `type [attributes] value` (up to the next top-level `,`) into `<tag><type/><value/>[attributes]</tag>` (`emit_typed_value`). The following forms that begin with a primitive type have their elements made directly, without calling `describe_type` and `emit_value` (the same as what those two make): a value of one token (`i32 %x`, `ptr @g`, `i64 0`) gives `<type>` and `<value>`; `metadata T v` (`T` a primitive type, `v` one token) gives `<type>metadata</type><value><var><type>T</type><value>v</value></var></value>` (the form of `fill_metadata_value` → `render_type`); `metadata !DIExpression(a, b)` (each argument one token) gives `<value><DIExpression>` with a `<value>` for each argument; a primitive type, parameter attributes and a value of one token (`ptr noundef nonnull align 8 %p`) give `<type>`, `<value>` and the attribute elements (`emit_param_attrs`). Otherwise it is made with `read_type_text`, `read_param_attrs`, `describe_type` and `emit_value` |
| `typed_value_to(parent, tag, tk, j, table)` | The same, up to `j`. It has none of the shortcuts of `typed_value` and always uses the general path |
| `pointer_node(parent, tag, tk, table)`, `pointer_node_to(...)` | Makes a pointer operand into the same form as `_pointer_node` (`<type>` for the type of a vector, `<addrspace>` for the address space, `<ptr>` for the value, and the parameter attributes) |
| `md_name(tok)` | Whether it is `!name` (the name of a metadata attachment; the name characters of LLLexer::LexExclaim) |
| The shortcuts of `pointer_node`, `describe_type`, `render_type` and `emit_value` | For a primitive type (`is_primitive`) or a value of one token, the element is made directly without going through the general path (`is_aggregate_type`, `peel`, `_render_core`, `fill_value`) (4.4.11, 4.4.14, 4.5.7) |
| `cut_tail(tk)` | Cuts off from the end, in order, the attachments `, !name value` at the end of the statement (the value is `!7`, `!"s"`, an in-place `!{...}` or `!name(...)`) and the run of `#N` (when not preceded by `,`), returns them, and sets `tk.end` to before them |
| `atomic_suffix(tk, j, atomic)` | Going back from the end `j` of the operands, collects the ordering words (`ATOMIC_ORDERINGS`) and `syncscope("...")` into `atomic` (in the order written), and returns the actual end of the operands |

#### 4.10.5 The conversion functions for each instruction, `h_*`

`h_name(node, tk, result, table)` (the atomic instructions also receive `atomic`, and `h_call` also `opcode`; only `h_call` returns the run of `#N` that it read). `node` is the element of the instruction, and `result` is the name of `%x =` (`None` for an instruction without one; for an instruction that makes a value, if it was not written, the number that `emit_instruction` gave). Each function makes the elements of its instruction of specification chapter 10 while reading the tokens (using the functions that describe types and values of section 2.6). For a form that cannot be read, `Fallback` is raised (4.10.6).

For the forms that LLVM 18.1 writes most often (a primitive type and operands of one token; `_plain`), after the number and the order of the tokens are confirmed, the elements are made directly without going through the functions that describe types and values (the same as what the general path makes): `h_binary` and `h_cmp` (`type v1 , v2`), `h_ret` (`type v`), `h_br` (`i1 v , label a , label b`), `h_alloca` (`type [, align N]`), `h_gep` (`type , ptr p , type v ...`). `load` and `store` are handled by `h_load_atomic` and `h_store_atomic` and have no shortcut (they are read by the general path). The other forms are read by the general path below.

| Function | opcode | Order of reading |
|---|---|---|
| `h_binary` | `BINARY_OPS` | The type, a value `, ` a value … |
| `h_cast` | `CAST_OPS` | The type, the value (up to the last `to` outside brackets), `to`, the type |
| `h_cmp` | `icmp` `fcmp` | The condition, the type, a value `, ` a value |
| `h_ret` | `ret` | `void`, or a type and a value |
| `h_br` | `br` | `label %bb`, or a type, a value and `, label %t, label %f` |
| `h_switch` | `switch` | A type and a value `, label %default [ type value, label %bb ... ]` |
| `h_indirectbr` | `indirectbr` | A type and a value `, [ label %a, ... ]` |
| `h_load_atomic` | `load` | The type `, ` the pointer (without the ordering word and `syncscope`) `, align N` |
| `h_store_atomic` | `store` | A type and a value `, ` the pointer `, align N` |
| `h_fence` | `fence` | Only the ordering word and `syncscope` |
| `h_atomicrmw` | `atomicrmw` | The operation word, the pointer `, ` a type and a value `, align N` |
| `h_cmpxchg` | `cmpxchg` | The pointer `, ` a type and a value (cmp) `, ` a type and a value (new), the two ordering words `, align N` |
| `h_alloca` | `alloca` | The type `, ` a type and the count `, align N` `, addrspace(N)` |
| `h_gep` | `getelementptr` | The type `, ` the pointer `, ` [`inrange`] a type and an index … |
| `h_phi` | `phi` | The type, `[ value, %bb ]` …. If there is no pair at all, the empty `<incomings/>` (specification section 10.10) |
| `h_select` | `select` | A type and a value `, ` a type and a value `, ` a type and a value |
| `h_fneg` | `fneg` | A type and a value |
| `h_aggregate` | `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` | A type and a value, and after that a type and a value if there is a type (`<operandN>`), or an index if not (`<index>`) |
| `h_landingpad` | `landingpad` | The type, `cleanup` / `catch type constant` / `filter type constant` … |
| `h_va_arg` | `va_arg` | A type and a value `, ` the type |
| `h_catchswitch`, `h_funclet_pad`, `h_catchret`, `h_cleanupret` | The 5 instructions of exception handling | `within`, `[ ... ]`, `unwind` (`h_within`, `h_unwind`; `IRMLError` if what follows `unwind` is neither `to caller` nor `label %bb`; section 3.3), `from`, `to` |
| `h_generic` | `resume` `freeze` and the opcodes not in the table (the element name goes through `sanitize_tag`) | `type [attributes] value` for each comma (`align N` separately) |
| `h_unreachable` | `unreachable` | Reads nothing |
| `h_call` | `call` `invoke` `callbr` | The calling convention, the attributes of the return value, `addrspace(N)`, the return type, the function type `(...)`, the callee (a name, a constant expression or inline assembly; the argument list is the group of the `(` just after a name, a `)` or the strings of the assembly, or the last group if there is none; a `@name` / `%name` of one token is written directly into `<func_name>`), the arguments (`typed_value`, `...`), `#N` (into `<attrs>`), the operand bundles `[ ... ]`, `to label %n unwind label %u` (invoke) / `to label %f [ ... ]` (callbr), and last the modifiers (the calling convention, `<addrspace>`). An unknown word after the calling convention is skipped only when what follows can be read as `[return attributes] [addrspace(N)] type callee` (`_call_head_at`). Function attributes written directly after the argument list (the words of `FN_ATTR_WORDS` with their `(...)`, `"key"[="value"]`) are skipped. A statement with something skipped goes through the check of the remainder, and the skipped words become `<unparsed>` |

#### 4.10.6 `emit_instruction(body_el, code, table, counter) -> tuple[etree._Element, str | None, str]`

**Role** Makes the instruction `code` into an element under `body_el`, and returns `(element, result name, opcode)`.

**Processing**

1. `Toks(code)`. If the beginning is `%name =` or `N =`, that is the result name
2. The trailing metadata attachments and `#N` are cut off with `cut_tail`
3. The call prefix (`tail` and so on), the opcode (`""` if there is none: the element name is `unknown`) and the flags of the instruction (`INSTR_FLAGS`) are read
4. If there is a `#N` and it is not a call instruction, no element is made and `tk.skipped` is set (the check of the remainder makes it `<unparsed>`; specification section 9.3)
5. If there is no result name and it is an instruction that makes a value (`VALUE_OPCODES`, or a call whose return type is not `void`), the number of `counter["next"]` becomes the name
6. The element of the opcode is made (an opcode other than those of `HANDLERS` and `ATOMIC_HANDLERS`, the binary operations, the casts and the calls goes to `h_generic`; the element name goes through `sanitize_tag`), and `h_*` is called. If the position after reading is not the end of the range, `tk.skipped` is set (the check of the remainder reports what was left unread). If `h_*` raises `Fallback` (a form that the grammar cannot read at all: a word of an unknown type, a missing operand and so on), the child elements made so far are removed, only `<output>` (if there is a result name) and `<metadata>` are put, it goes through `report_unparsed`, and it returns
7. The flag elements of `build_flag_nodes` are put after `<output>`. The `syncscope` and the ordering of atomics (`<success>` / `<failure>` for `cmpxchg`) are put before the direct child `<align>` (at the end if there is none). For a call `<attrs>`, and last `<metadata>`
8. If `tk.skipped` is set, it goes through the check of the remainder with `report_unparsed(node, code, table)`, and `<unparsed>` is added (specification section 18.3)

**Callers** `FunctionBody` (`flush`) **Callees** `Toks`, `cut_tail`, `h_*`, `build_flag_nodes`, `emit_attrs`, `emit_metadata`, `sanitize_tag`, `report_unparsed`, `el`

#### 4.10.7 `metadata_def(node, code, table) -> None`

**Role** Writes a statement `!N = [storage] value` under the `<metadata_def>` element `node`, in the same form as `emit_metadata_value` (the `storage` attribute, `<mdtuple>` / the element of `!name(...)` / `<value>`). The whole statement is read by tokens, so the check of the remainder is not needed. For a form that cannot be read (no `!` follows the `storage` word, something comes after the closing bracket of `!{...}` or `!name(...)`, the key of `key: value` is not a word, and so on), `Fallback` is raised before any element is made.

The element of `!name(...)` and the elements of its fields are made directly with `etree.SubElement` (the name and the keys have been confirmed to be words, so `sanitize_tag` is not needed). Of the elements of `!{...}`, `!N`, `!"s"` and `null` (a `!` token that does not begin with `!D`, and `null`) are written into `<elem>` as they are, and only the others (`T v`, `!DIExpression(...)`) are passed to `emit_mdtuple_elem`.

**Callers** `irml_parse_module` **Callees** `Toks`, `emit_mdtuple_elem`, `el`, `is_ident`

---

## 5. What the implementation (`llvmir2xml.py`) does not support

This chapter lists what was confirmed in the source of LLVM 18.1 to be a form that the IR printer of LLVM 18.1 writes, but that the present implementation cannot handle correctly.

At present there is nothing of this kind. However, this confirmation is limited to the range of the material given in section 1.3 of the specification (LLVM-IRML-spec.md). Also, what was tried with the actual output of Clang 18.1.3 is 1,791 `.ll` files made by converting various C / C++ / Objective-C / OpenCL sources with combinations of options such as optimization levels, debug information, LTO and sanitizers and about 30 targets [verified with Clang 18.1.3: none gives `<unparsed>`, and the result of reverse-converting them and passing them through `llvm-as` and `llvm-dis` agrees with that of the original `.ll`], and it does not cover every form that Clang can write.

---

## 6. Notes for maintenance

These are points noticed while reading the code. All describe the present behavior as it is, and whether they need fixing has not been judged.

**Unused constants, arguments and conditions**

| Item | State |
|---|---|
| The argument `top` of `render_type`, the argument `leading` of `emit_len_info`, the argument `tag` of `describe_type` and `emit_scalar_type` | Never passed with anything other than the default |
| The condition `"*" not in itype` of `_attach_initializer` | Always true, because a typed pointer is an error in `check_typed_pointer` for that line |
| The empty string of `IMPLIED_ATTR` attached to the `<value>` of an unnamed parameter | Does not affect the check of the remainder |
| The argument `opcode` of `h_call` | Received but not used |

**Constants and functions with similar roles**

- `TERMINATORS` and `TERMINATOR_OPCODES` have the same content. The former is used for `KNOWN_OPCODES` and the latter to decide the end of a block
- `CONSTEXPR_OPS` (the opcodes converted as constant expressions) and `CONSTEXPR_OPCODES` (the words regarded as the beginning of a constant expression when lines are divided and in `_read_constant`) differ in content
- `bracket_delta` does not count `<` `>`, and `_depth` does. `_brace_depth` counts only one kind of bracket
- `OPEN` and `CLOSE` (the token parser) and `OPEN_BRACKETS` and `CLOSE_BRACKETS` (the lexical helpers) have the same content
- `_split_metadata_defs` handles lines of global variables too (leaving them to `_split_global_defs`)
- `MODIFIER_KEYWORDS` includes `FN_ATTR_KEYWORDS` and `CCONV_KEYWORDS`, but in `emit_signature` those words are handled in earlier branches, so only the words of `LINKAGE_KEYWORDS` come to the branch of `MODIFIER_KEYWORDS`

**Characteristics of the behavior**

- The physical line that `statements` returns as "the line as written" is the one after `escape_xml_invalid` and `_escape_in_strings`. So for a line that contains a control character that cannot be written in XML, or a tab inside a string, the `<line>` of a module-level `<unparsed>` and of `<summary>` has the form rewritten to `\XX` (a character that cannot be written in XML cannot be output as it is). Also, for joined or divided lines it is `None`, so the logical line after the rewriting goes into these `<line>`. Both are exceptions that specification section 18.1 defines
- The check of the remainder is made on the line after the rewriting (after `normalize_spacing` and `normalize_names`), and `written_slices` turns the ranges found back into ranges of the line before the rewriting to put into `<unparsed>`. For example, the report for `declare i32 @k() memory ( none )` is `<unparsed>memory ( none )</unparsed>` (specification section 18.2). For a line where the edits of the rewriting overlap and the correspondence of positions cannot be made (a line for which `_spacing_segments` returns None; the same for a line where the line made from the segments does not agree with the line after the rewriting), and when `source` is not found in the statement, the text after the rewriting is put in as it is
- An instruction with an unknown opcode (`%q = frob i32 1, i32 2`) is converted by `h_generic`, and the opcode becomes the element name, so no `<unparsed>` appears. This is the behavior of specification section 10.15
- `irml_parse_module` (and `statements` and `FunctionBody`, called from it) rewrites the module variables `_TABLE`, `_LINES`, `_WRITTEN`, `_CTX`, `_NORMALIZED_COUNT` and `_UNPARSED`, so if it is called from several threads at the same time, `attr_element` may refer to the type definitions of another module, or a line of another input may go into `<line>` or `<unparsed>`
- The processing that removes the trailing `{` from the header of `define` (`irml_parse_module`), and the processing in `emit_global` that removes the trailing comma after `#N` or string attributes are removed, use `removesuffix` and so remove only one character. When the text ends with `{{` or `,,`, the remaining one character is passed on to the later processing as it is. For example, for `define void @f() {{`, `void @f() {` is passed to `emit_signature`, but the remaining `{` is dropped by `_clean_span` as an unbalanced bracket, so no `<unparsed>` appears
- A definition of a global variable without an initializer (one that ends with the type although it is not `external` or `extern_weak`, as in `@v = dllimport global i32`) is, if the next line of code is the beginning of a statement, converted as it is without being joined, and only lacks `<value>` in `<var>`, with no `<unparsed>`. It is not found by the check of the remainder, so `missing_initializers` finds it by looking at the XML in the post-processing of `irml_parse_module` and makes it `IRMLError` (specification chapter 11, section 18.5)

**Correspondence with the specification**

- The table of exceptions of specification section 2.5 gives the position of `<dso_local/>` of `<define>` as after `<args>` (specification section 6.3). This agrees with the behavior of `emit_signature`, which puts the modifiers after `<args>` and before `<attrs>`
