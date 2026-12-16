# LLVM-IRML Specification

- Version: 18.1_irml4
- Target LLVM: 18.1
- XML version: 1.0

## Contents

- [1. Overview](#1-overview)
    - [1.1 The target version of LLVM and the range for which the conversion is guaranteed](#11-the-target-version-of-llvm-and-the-range-for-which-the-conversion-is-guaranteed)
    - [1.2 The verification status of statements](#12-the-verification-status-of-statements)
    - [1.3 Reference material](#13-reference-material)
- [2. Principles of the conversion](#2-principles-of-the-conversion)
    - [2.1 The opcode is the element name](#21-the-opcode-is-the-element-name)
    - [2.2 Values are expressed by child elements](#22-values-are-expressed-by-child-elements)
    - [2.3 A keyword without a value is an empty element](#23-a-keyword-without-a-value-is-an-empty-element)
    - [2.4 `<type>` is the type just after the opcode](#24-type-is-the-type-just-after-the-opcode)
    - [2.5 The order of the elements is the order of appearance in the line of the IR](#25-the-order-of-the-elements-is-the-order-of-appearance-in-the-line-of-the-ir)
    - [2.6 The conversion is reversible](#26-the-conversion-is-reversible)
- [3. The structure of the XML](#3-the-structure-of-the-xml)
    - [3.1 IR comments](#31-ir-comments)
    - [3.2 The content of elements](#32-the-content-of-elements)
- [4. `<header>`](#4-header)
- [5. Type definitions](#5-type-definitions)
    - [5.1 Structures](#51-structures)
    - [5.2 Packed structures](#52-packed-structures)
    - [5.3 Opaque types](#53-opaque-types)
    - [5.4 Type definitions that are not structures](#54-type-definitions-that-are-not-structures)
    - [5.5 References to type names](#55-references-to-type-names)
- [6. Functions](#6-functions)
    - [6.1 `<Function_Attrs>`](#61-function_attrs)
    - [6.2 `<define>`](#62-define)
    - [6.3 Modifiers](#63-modifiers)
    - [6.4 `<args>` and `<arg>`](#64-args-and-arg)
    - [6.5 `<uselistorders>`](#65-uselistorders)
- [7. Describing types](#7-describing-types)
    - [7.1 Deciding the core type](#71-deciding-the-core-type)
    - [7.2 Arrays](#72-arrays)
    - [7.3 Scalars](#73-scalars)
    - [7.4 Vectors](#74-vectors)
    - [7.5 Structures](#75-structures)
    - [7.6 Placement of initializers](#76-placement-of-initializers)
    - [7.7 Where it applies](#77-where-it-applies)
    - [7.8 Conversion examples](#78-conversion-examples)
    - [7.9 Summary table](#79-summary-table)
    - [7.10 The positions of types such as `<type>`](#710-the-positions-of-types-such-as-type)
- [8. Basic blocks](#8-basic-blocks)
- [9. The common structure of instructions](#9-the-common-structure-of-instructions)
    - [9.1 `<output>`](#91-output)
    - [9.2 `<flag>` and the other flags](#92-flag-and-the-other-flags)
    - [9.3 `<attrs>`](#93-attrs)
    - [9.4 `<metadata>`](#94-metadata)
    - [9.5 Describing values](#95-describing-values)
- [10. Definitions for each instruction](#10-definitions-for-each-instruction)
    - [10.1 Binary operations](#101-binary-operations)
    - [10.2 Casts](#102-casts)
    - [10.3 `alloca`](#103-alloca)
    - [10.4 `load`](#104-load)
    - [10.5 `store`](#105-store)
    - [10.6 `getelementptr`](#106-getelementptr)
    - [10.7 `call` / `invoke` / `callbr`](#107-call--invoke--callbr)
    - [10.8 Terminator instructions](#108-terminator-instructions)
    - [10.9 Comparisons](#109-comparisons)
    - [10.10 `phi`](#1010-phi)
    - [10.11 `select`](#1011-select)
    - [10.12 Aggregate operations](#1012-aggregate-operations)
    - [10.13 Atomic operations](#1013-atomic-operations)
    - [10.14 Exception handling](#1014-exception-handling)
    - [10.15 The generic form (`freeze`, `resume`, undefined instructions)](#1015-the-generic-form-freeze-resume-undefined-instructions)
    - [10.16 Debug records](#1016-debug-records)
    - [10.17 `va_arg`](#1017-va_arg)
- [11. `<globals>`](#11-globals)
    - [11.1 `<value_info>`](#111-value_info)
- [12. `<declarations>`](#12-declarations)
- [13. Attribute groups](#13-attribute-groups)
- [14. Metadata](#14-metadata)
    - [14.1 `<named_metadata>`](#141-named_metadata)
    - [14.2 `<metadata_def>`](#142-metadata_def)
- [15. `<module_asms>`](#15-module_asms)
- [16. `<comdats>`](#16-comdats)
- [17. The module summary](#17-the-module-summary)
- [18. Handling of input outside the guaranteed range](#18-handling-of-input-outside-the-guaranteed-range)
    - [18.1 Module level](#181-module-level)
    - [18.2 Element level](#182-element-level)
    - [18.3 How it is decided](#183-how-it-is-decided)
    - [18.4 Reporting `<unparsed>`](#184-reporting-unparsed)
    - [18.5 Aborting with an error](#185-aborting-with-an-error)
    - [18.6 Ways of writing that the IR printer of LLVM 18.1 does not write](#186-ways-of-writing-that-the-ir-printer-of-llvm-181-does-not-write)
- [19. Rules for generating element names](#19-rules-for-generating-element-names)
- [20. A complete example](#20-a-complete-example)
- [21. Examples of queries with XPath](#21-examples-of-queries-with-xpath)
- [22. XML schema](#22-xml-schema)
    - [22.1 Checking with Schematron](#221-checking-with-schematron)
- [23. Limitations](#23-limitations)

## 1. Overview

LLVM-IRML is an intermediate language for expressing the textual IR of LLVM (`.ll`) in XML form. Each line of the IR is converted into a tree of elements that follows the meaning of the instruction. The version of XML is XML 1.0, and the character encoding is UTF-8.

The intended use is querying and transforming IR with XPath / XSLT. So it has the following two features.

- The kind of an instruction appears directly as the element name
- Operands appear as child elements, not as attributes

In this specification, making LLVM-IRML (the XML form) from the textual IR of LLVM is called the **conversion**, and making the textual IR of LLVM from LLVM-IRML the **reverse conversion**; the program that performs the conversion is called the **converter**, and the program that performs the reverse conversion the **reverse converter**. What this specification defines is the structure of LLVM-IRML, which is the result of the conversion (chapters 2 to 17, 19 and 22), and the properties that the conversion and the reverse conversion must satisfy, namely the range of IR for which the conversion is guaranteed (section 1.1), the handling of input outside the guaranteed range (chapter 18), and reversibility (sections 1.1 and 2.6). The implementation of the converter and the reverse converter (the structure of the programs, their usage, the form of their reports, their exit codes) is not defined in this specification and is left to be defined by the implementation.

The version of this specification is written in the form `18.1_irml1`. The first half, `18.1`, is the version of LLVM that this specification targets. The number after `irml` in the second half is the number of the version among the versions of this specification that target the same version of LLVM; it starts at 1 and is increased by 1 each time the version is revised. When the target version of LLVM is changed, the first half becomes that version of LLVM and the number goes back to 1.

### 1.1 The target version of LLVM and the range for which the conversion is guaranteed

This specification targets the textual IR written by **LLVM 18.1** (the 18.1.x series released in March 2024 [verified in official documentation: the LLVM 18.1.0 release announcement on LLVM Discourse]). When the text speaks of the syntax of LLVM, it means the syntax of LLVM 18.1 unless otherwise noted. Also, when speaking of LLVM 18.1, the documents that serve as its specification (LangRef and so on) and the implementation (the source) are distinguished. The specification is referred to by the name of the document, as in "the LangRef of LLVM 18.1.3", and the implementation by the name of the processing, as in "the IR parser of LLVM 18.1" (the processing that reads `.ll`: `llvm/lib/AsmParser/LLLexer.cpp` and `LLParser.cpp`) and "the IR printer of LLVM 18.1" (the processing that writes `.ll`: `llvm/lib/IR/AsmWriter.cpp`). For Clang, it is stated explicitly that it is Clang.

What this specification guarantees the conversion for is IR in the form that the IR printer of LLVM 18.1 writes. That is, a `.ll` passed through `llvm-as` and `llvm-dis`, and a `.ll` that Clang 18.1 writes with `-S -emit-llvm`. Input of this form is converted entirely into elements and gives no `<unparsed>` (chapter 18, section 22.1). In an implementation, ways of writing that the IR printer does not write (a statement split over several lines, differences in the white space between tokens and so on) should also be converted as far as possible. This specification gives the handling of those ways of writing in section 18.6, as a reference for implementations. A part that cannot be converted is left as `<unparsed>` or is made an error as invalid input (sections 18.1, 18.2 and 18.5). The handling of `<unparsed>` is as in section 18.4.

The conversion is reversible (section 2.6). The IR for which this specification defines reversibility is, of the IR that `llvm-as` of LLVM 18.1 accepts, the IR in the form that the IR printer writes. In an implementation, the forms that section 18.6 defines to be converted should be reversible too. Reversible means that the IR brought back from the XML and the original IR give the same result when each is passed through `llvm-as` and `llvm-dis`. IR that `llvm-as` of LLVM 18.1 does not accept, the forms that section 18.6 defines to be reported as `<unparsed>` (old ways of writing and so on), and the syntax of the provisional definitions below (confirmed, on the grounds given in the table, not to be written by the IR printer of LLVM 18.1) are outside the scope of reversibility.

"The form that the IR printer writes" here means the form of the syntax, and it includes a `.ll` in which instructions or words of versions later than LLVM 18.1 appear without going outside this form of the syntax. Such instructions and words are converted into a form fitted to existing elements, or at least remain as `<unparsed>`. If they end up inside the text of an existing element, the delimiter check (section 3.2) is made, and if there is a violation, the conversion stops without writing an XML (section 18.5).

However, some of the syntax introduced in versions later than LLVM 18.1 is defined **provisionally**, in preparation for the case where IR written by a newer version is given as input. The provisional definitions are, like section 18.6, given in this specification as a reference for implementations. They do not appear in the IR that LLVM 18.1 writes, so they do not affect the output as long as IR of LLVM 18.1 is converted. The provisional definitions are as follows.

| Syntax | Section that defines it | Grounds for judging it outside the range of LLVM 18.1 |
|---|---|---|
| The calling convention `preserve_nonecc` | section 6.3 | [verified in the 18.1 source: it is neither among the keywords of `LLLexer.cpp` nor in the output of `AsmWriter.cpp`]. It was introduced in LLVM 19 [verified in official documentation: `llvm/lib/AsmParser/LLLexer.cpp` of `llvm/llvm-project` on GitHub. The tag `llvmorg-18.1.8`, the last version of the LLVM 18.1 series, has no keyword `preserve_nonecc`, and `llvmorg-19.1.0` has it] |
| `nuw` / `nusw` of `getelementptr` | section 9.2 | [verified in the 18.1 source: the only flag that `parseGetElementPtr` accepts is `inbounds`]. They were introduced in LLVM 19 [verified in official documentation: the LLVM 19.1.0 release notes] |
| `nuw` / `nsw` of `trunc` | section 9.2 | [verified in the 18.1 source: only `add` `sub` `mul` `shl` accept the `nuw` / `nsw` of instructions, and `trunc` is parsed as a cast without reading flags]. They were introduced in LLVM 19 [verified in official documentation: `llvm/test/Assembler/flags.ll` of `llvm/llvm-project` on GitHub. The tag `llvmorg-18.1.8` has no line for `trunc`, and `llvmorg-19.1.0` has tests that read and write `trunc nuw` `trunc nsw`] |
| `samesign` of `icmp` | section 9.2 | [verified in the 18.1 source: `samesign` appears in none of the source files of the IR parser and the IR printer]. It was introduced in LLVM 20 [verified in official documentation: `llvm/lib/AsmParser/LLLexer.cpp` of `llvm/llvm-project` on GitHub. The tags `llvmorg-19.1.0` and `llvmorg-19.1.7` have no keyword `samesign`, and `llvmorg-20.1.0` has it] |
| The constant `splat (...)` | section 9.5 | [verified in the 18.1 source: `LLParser.cpp` accepts it, but `AsmWriter.cpp` has no processing that writes it]. The IR parser of LLVM 18.1 can read it, but the IR printer does not write it. The LangRef of LLVM 18.1.3 describes it [verified in official documentation: LLVM 18.1.3 LangRef ("the preferred syntax is `splat (<Ty> Val)`" under Vector constants)]. It was introduced into the IR parser before the LLVM 18 branch (commit 9c6693f of December 2023, a change to the IR parser and the LangRef only, which does not change the IR printer), and the IR printer writes it from LLVM 19 [verified in official documentation: pull request #74620 of `llvm/llvm-project` on GitHub, and `AsmWriter.cpp` of the tag `llvmorg-19.1.0`. `WriteConstantInternal` of `llvmorg-19.1.0` has processing that writes a `ConstantInt` or `ConstantFP` of vector type in the form `splat (`, and `llvmorg-18.1.3` does not] |
| The `ptrtoaddr` instruction | section 10.2 | [verified in the 18.1 source: it appears in none of the source files of the IR parser and the IR printer]. It was introduced in LLVM 22 [verified in official documentation: the LLVM 22.1.0 release notes] |
| The debug records `#dbg_*` | section 10.16 | [verified in the 18.1 source: the source files of the IR parser and the IR printer have no processing that parses or writes debug records]. See also section 10.16 |

`splat` is accepted by the IR parser of LLVM 18.1 but not written by the IR printer, so by the criterion of this section (the form that the IR printer writes) it is included in the provisional definitions.

### 1.2 The verification status of statements

Of this specification, the statements about the syntax, behavior, terms and versions of LLVM show their verification status with the following reference marks.

| Reference mark | Meaning |
|---|---|
| [verified in official documentation: name of the material] | Verified in material published by the LLVM project. The documents of `LLVM 18.1.3` (LangRef, Exception Handling in LLVM, Source Level Debugging) were verified in the relevant places of the `.rst` files of `llvm/docs/` (tag `llvmorg-18.1.3`) |
| [verified in the 18.1 source] | Verified in the source of LLVM 18.1.3 (including the source of Clang under `clang/`). Mainly three source files were used, `llvm/lib/AsmParser/LLLexer.cpp` and `llvm/lib/AsmParser/LLParser.cpp` of the IR parser and `llvm/lib/IR/AsmWriter.cpp` of the IR printer; when another file was used, its name is given in the reference mark |
| [verified with Clang 18.1.3] | Verified by actually running `clang` / `llvm-as` / `llvm-dis` of the Ubuntu packages of the working environment (version `1:18.1.3-1ubuntu1`) |

The documents and source files used for [verified in official documentation] where the version is given as LLVM 18.1.3, and for [verified in the 18.1 source], are those of LLVM 18.1.3 (tag `llvmorg-18.1.3`). For statements that used material of another version, that version is given in the reference mark. The list of the material referred to is in section 1.3.

LLVM 18.1.8 (tag `llvmorg-18.1.8`) is the last version of the LLVM 18.1 series. The only difference in `llvm/docs/LangRef.rst` between LLVM 18.1.3 and LLVM 18.1.8 is that two lines describing the modifiers `L` `H` for SPARC used in inline assembly strings were added in LLVM 18.1.8, and there is no difference that concerns the syntax of `.ll`. `llvm/docs/ExceptionHandling.rst` and `llvm/docs/SourceLevelDebugging.rst` are identical byte for byte in LLVM 18.1.3 and LLVM 18.1.8 (the SHA-256 match). The source files of the main processing of the IR, that is, `llvm/lib/AsmParser/LLLexer.cpp` and `llvm/lib/AsmParser/LLParser.cpp` of the IR parser and `llvm/lib/IR/AsmWriter.cpp` of the IR printer, are identical byte for byte in LLVM 18.1.3 and LLVM 18.1.8 (the SHA-256 of the files of both versions match). So the statements of this specification marked [verified in the 18.1 source] apply to LLVM 18.1.8 as they are. The tools of the working environment are the packages of Ubuntu 24.04 (noble) (version `1:18.1.3-1ubuntu1`). This version follows the Debian rules: `1:` is the epoch, `18.1.3` the official version, `-1` the first revision of the package in Debian, and `ubuntu1` the first change that Ubuntu added to the Debian version. So the difference from the official LLVM 18.1.3 consists of two steps, "the official LLVM 18.1.3 → `1:18.1.3-1` of Debian" and "the Debian version → `ubuntu1` of Ubuntu".

- **The changes of `ubuntu1` of Ubuntu**: According to the changelog of the package of Ubuntu 24.04, there are two: disabling mold so that the gold plugin is built (LP: #2064187), and stating the bundled files explicitly so that `llvm-18-linker-tools` always includes gold. They are corrections to the composition of the packages and have nothing to do with the behavior of the compiler or the format of the IR, so they do not affect this specification.
- **The changes of `-1` of Debian**: The Debian package is built by applying the patches of `debian/patches/` to the official source. The same version as the working environment, `1:18.1.3-1ubuntu1`, was checked with the tags `import/1%18.1.3-1ubuntu1` (before the patches are applied) and `applied/1%18.1.3-1ubuntu1` (after all the patches are applied) of the repository of the Ubuntu package (section 1.3).
  - Before the patches are applied, all the files of `llvm/` and `clang/` are identical to the official `llvmorg-18.1.3`. The only difference is that `clang/www` (documents for the website), which the official source has, is absent.
  - There are 86 patches in `debian/patches/series`. Applying them does not change a single byte of the following parts: `llvm/lib/AsmParser` and `llvm/include/llvm/AsmParser` (including `LLLexer.cpp` and `LLParser.cpp`), `llvm/lib/IR` and `llvm/include/llvm/IR` (including `AsmWriter.cpp`), `llvm/lib/Bitcode`, `llvm/lib/IRReader`, `llvm/lib/IRPrinter`, `clang/lib/CodeGen` and `clang/include/clang/CodeGen`.
  - The patches that can affect the content of the generated IR are the one that changes the default CPU of 32-bit x86 from `pentium4` to `i686` (`clang-baseline-fix-i386.patch`), the one that removes SSE2 from the features of `pentium4` (`disable-sse2-old-x86.diff`), the one that changes the default floating-point ABI of the ARM EABI from softfp to soft (`26-set-correct-float-abi.diff`), those for MIPS (`mips/mips-force-nomadd4.patch` and others), and the one that stops treating `strlcpy`/`strlcat` as builtin functions (`23-strlcpy_strlcat_warning_removed.diff`). All of them only change the values of attributes attached for particular targets (`"target-cpu"` and so on) or the handling of calls, and do not change the syntax of `.ll`. The default CPU of 64-bit x86 is `x86-64` in the official source too, and has nothing to do with the statements of this specification.
  - The remaining patches are changes to the `#!` lines of Python scripts, the build configuration, the paths of the driver (Linux and WebAssembly) and so on.

  So the part that handles the syntax of `.ll` and the part of Clang that generates IR are identical to the source of the official LLVM 18.1.3 (including Clang), and the changes of Debian do not affect this specification.

Every item marked [verified with Clang 18.1.3] in this specification agrees with the behavior expected from the official source of the same version ([verified in the 18.1 source]), and no case has been found in which the tools of the working environment behaved differently from the official LLVM 18.1.3.

The examples of IR given in this specification are verified with `llvm-as` 18.1.3. Fragments such as one line of an instruction were verified with their surroundings, such as the frame of a function and the declarations of values, supplied. However, the following examples are deliberately invalid input or syntax that LLVM 18.1 does not have, and do not pass `llvm-as`: the unknown word `newcc_2030` of section 6.3, the `source_filename` line without `=` of section 18.1, `getelementptr inbounds nuw` of section 9.2, the debug records of section 10.16, and `!2 = !"..."` of section 14.2.

### 1.3 Reference material

The material used to verify the statements of this specification is given here. Where each was used is given in the reference marks of the text (section 1.2).

**Documents of LLVM (`llvm/docs/` of `llvm/llvm-project` on GitHub, tag `llvmorg-18.1.3`)**

| File | Name of the material |
|---|---|
| `llvm/docs/LangRef.rst` | LLVM Language Reference Manual |
| `llvm/docs/ExceptionHandling.rst` | Exception Handling in LLVM |
| `llvm/docs/SourceLevelDebugging.rst` | Source Level Debugging with LLVM |
| `llvm/docs/Passes.rst` | LLVM's Analysis and Transform Passes (the entry for `verify`, section 18.5) |

**Source of LLVM (`llvm/llvm-project` on GitHub, tag `llvmorg-18.1.3`; including the source of Clang)**

| File | Use |
|---|---|
| `llvm/lib/AsmParser/LLLexer.cpp` | Lexical analysis of `.ll` (the main object of [verified in the 18.1 source]) |
| `llvm/lib/AsmParser/LLParser.cpp` | Parsing of `.ll` (same as above) |
| `llvm/lib/IR/AsmWriter.cpp` | Writing of `.ll` (same as above) |
| `llvm/include/llvm/IR/Attributes.td` | The list of attribute names (section 6.3) |
| `llvm/lib/IR/Attributes.cpp` | Turning attributes into strings (chapter 13) |
| `llvm/include/llvm/IR/CallingConv.h` | The numbers of the calling conventions (section 6.3) |
| `llvm/include/llvm/IR/Metadata.h` | The `StorageType` of metadata (section 14.2) |
| `llvm/tools/llvm-dis/llvm-dis.cpp` and others | `-preserve-ll-uselistorder` (section 6.5) |
| `llvm/lib/IR/Verifier.cpp`, `llvm/tools/llvm-as/llvm-as.cpp` | The verification of IR that `llvm-as` performs (section 18.5) |
| `clang/lib/CodeGen/CodeGenTypes.cpp`, `clang/lib/AST/Type.cpp` | How Clang names types (chapter 5) |
| `clang/include/clang/Driver/Options.td`, `clang/lib/Driver/ToolChains/Clang.cpp`, `clang/lib/CodeGen/BackendUtil.cpp` | `-emit-llvm-uselists` of Clang (section 6.5), the output of the LTO summary (chapter 17) |
| `clang/lib/CodeGen/CGOpenMPRuntime.cpp`, `clang/lib/CodeGen/CGCall.cpp` | The keys of the string attributes that Clang attaches (chapter 13) |

**Material used to compare versions (tag `llvmorg-18.1.8`)**

The LLVM 18.1.8 versions of `LangRef.rst`, `ExceptionHandling.rst`, `SourceLevelDebugging.rst`, `LLLexer.cpp`, `LLParser.cpp` and `AsmWriter.cpp` among the above. The result of the comparison with LLVM 18.1.3 is given in section 1.2.

**Material of versions or times other than LLVM 18.1.3**

| Material | Version or time | Where used |
|---|---|---|
| The LLVM 18.1.0 release announcement on LLVM Discourse | 18.1.0 | section 1.1 |
| The LLVM 19.1.0 release notes | 19.1.0 | section 1.1 |
| The LLVM 22.1.0 release notes | 22.1.0 | section 1.1 |
| `llvm/lib/AsmParser/LLLexer.cpp` of `llvm/llvm-project` on GitHub | tags `llvmorg-18.1.8`, `llvmorg-19.1.0`, `llvmorg-19.1.7`, `llvmorg-20.1.0` | section 1.1 (confirming the version of introduction) |
| `llvm/test/Assembler/flags.ll` of `llvm/llvm-project` on GitHub | tags `llvmorg-18.1.8`, `llvmorg-19.1.0` | section 1.1 (confirming the version of introduction) |
| `llvm/lib/IR/AsmWriter.cpp` (`WriteOptimizationInfo`) and `llvm/lib/IR/Operator.cpp` (`FastMathFlags::print`) of `llvm/llvm-project` on GitHub | tags `llvmorg-19.1.0`, `llvmorg-20.1.0` | section 9.2 (the output order of the flags of the provisional definitions) |
| `llvm/include/llvm/IR/GEPNoWrapFlags.h` of `llvm/llvm-project` on GitHub | tag `llvmorg-20.1.0` | section 9.2 (that `inbounds` includes `nusw`) |
| The LLVM 20.1.0 document "Debug info migration: From intrinsics to records" | 20.1.0 | section 10.16 |
| LLVM Project Blog "LLVM 3.0 Type System Rewrite" | November 2011 | section 5.4 |

**Tools and packages of the working environment**

| Material | Version | Use |
|---|---|---|
| `clang` / `llvm-as` / `llvm-dis` of Ubuntu 24.04 (noble) | `1:18.1.3-1ubuntu1` | Running for [verified with Clang 18.1.3] |
| The changelog of the same package (`/usr/share/doc/llvm-18/changelog.Debian.gz`) | `1:18.1.3-1ubuntu1` | Confirming the changes in Ubuntu and Debian (section 1.2) |
| The tags `import/1%18.1.3-1ubuntu1` and `applied/1%18.1.3-1ubuntu1` of the repository of the Ubuntu package (`https://git.launchpad.net/ubuntu/+source/llvm-toolchain-18`) | `1:18.1.3-1ubuntu1` | The content of the Debian patches (`debian/patches/`) and the comparison with the official source (section 1.2) |

**The relation between Clang and LLVM**

The implementation of Clang is part of the official source of the LLVM project. The source of Clang is in the `clang/` directory of `llvm/llvm-project` and is managed under the same tags as `llvm/` (it was confirmed that the whole source of the tag `llvmorg-18.1.3` includes `clang/`, and that `clang/lib/CodeGen/CodeGenTypes.cpp` is in it). In the Ubuntu packages of the working environment too, `clang-18`, `llvm-18` (which includes `llvm-as` and `llvm-dis`) and `libllvm18` are made from the same source package `llvm-toolchain-18` (version `1:18.1.3-1ubuntu1`) (confirmed with `dpkg -s` and `dpkg -S`).

The `.ll` that Clang writes is written by the IR printer of the LLVM library. `clang` and `llvm-as` of the working environment both use the same shared library `libLLVM.so.18.1` (confirmed with `ldd`), and this library has the IR printer (`llvm::Module::print`, `AsmWriter.cpp`) and the IR parser (`llvm::LLParser`, `LLParser.cpp`). `libclang-cpp.so.18.1` of Clang uses `llvm::PrintModulePass` of `libLLVM.so.18.1` to write `.ll` (confirmed with `nm`). So the output format marked [verified in the 18.1 source] applies as it is to the `.ll` that Clang 18.1.3 writes.

The statements about the behavior of Clang are based on the source of Clang above (under `clang/` of the tag `llvmorg-18.1.3`) and on the results of running the tools of the working environment. The documents of Clang (`clang/docs/`) are not used as grounds for the statements of this specification. All the statements about Clang in this specification are about what `.ll` Clang writes (what is written with which option), and could be confirmed with the source above and the results of running.

---

## 2. Principles of the conversion

The following principles are also used as rules of interpretation for places not made explicit in this specification.

### 2.1 The opcode is the element name

The opcode of an instruction is the element name as it is. The `add` instruction becomes `<add>`, and the `getelementptr` instruction `<getelementptr>`.

### 2.2 Values are expressed by child elements

XML attributes are used only in the following places. All other information is expressed as child elements of an element or as text content.

| Element | Attributes | Section |
|---|---|---|
| `<header>` | `ModuleID` and so on | chapter 4 |
| `<Function_Attrs>` | `description` | section 6.1 |
| `<len>` | `type` `dynamic` `vscale` | sections 7.2 and 7.4 |
| `<metadata_def>` | `storage` | section 14.2 |
| `<comment>` | `line` | section 3.1 |

### 2.3 A keyword without a value is an empty element

A keyword that has no value in the IR, such as `noundef`, `nsw`, `dso_local`, `inbounds` and `seq_cst` [verified in official documentation: LLVM 18.1.3 LangRef (`noundef` is an attribute attached to parameters and return values)] [verified in the 18.1 source: `nsw` `dso_local` `inbounds` `seq_cst` are keywords of `LLLexer.cpp`], is expressed as an empty element of the same name.

### 2.4 `<type>` is the type just after the opcode

`<type>` holds the type token written just after the opcode in the IR. A scalar type is put in as a string, and for an array, a vector or a structure the core type element defined in this specification (chapter 7) is put inside `<type>` (details in section 7.10). This rule applies in the same way to every instruction, apart from the exceptions given after the table. The following table gives examples. The grounds for the ways of writing IR in the table are [verified in official documentation: LLVM 18.1.3 LangRef (the examples `ret void` `ret i64 %8`)] for `ret`, and [verified in the 18.1 source] for casts, comparisons and `call`.

| IR | Content of `<type>` |
|---|---|
| `sext i32 %a to i64` | `i32` (the source type; the destination is `<to>`) |
| `icmp slt i32 %a, %b` | `i32` (the type of the operands) |
| `call void @f()` | `void` (the return type) |
| `ret void` | `void` |

```xml
<!-- %r = sext i32 %a to i64 -->
<sext>
  <output>%r</output>
  <type>i32</type>
  <input>%a</input>
  <to>
    <type>i64</type>
  </to>
  <metadata/>
</sext>
```

There are exceptions to this principle. For `alloca`, `getelementptr`, `load` and `store`, the type just after the opcode is not wrapped in `<type>`, and a core type element is put directly under the instruction element. In an element with `<len_info>`, the `<type>` inside it is the element type after the dimensions are peeled off (section 7.2).

### 2.5 The order of the elements is the order of appearance in the line of the IR

The order of elements not made explicit in this specification follows the order in which the information is written in the line of the IR.

However, in the following places the order differs from the order in the line of the IR. All are deliberate, and the order is defined in each section.

| Place | Order in the IR | Order in LLVM-IRML |
|---|---|---|
| The modifiers of `<define>` | The linkage, visibility, calling convention, `dso_local` and so on come before the return type [verified in the 18.1 source] | `<internal/>` `<callingconv>` `<dso_local/>` and so on come after `<args>` (sections 6.2 and 6.3) |
| The return attributes of `<define>` `<declare>` and of calls | Before the return type, as in `define nonnull ptr @f()` | `<ret_attrs>` just after `<type>` (sections 6.2 and 10.7) |
| `<Function_Attrs>` | The comment `; Function Attrs: ...` on the line before `define` | The last of the function element (section 6.1) |
| `<arg>` | `ptr noundef %0` (type → attributes → value) [verified in the 18.1 source] | `<type>` `<value>` `<noundef/>` |
| The modifiers of `<global>` | Before `global` `constant`, as in `@d = external dllimport global i32, align 4` | `<external/>` `<dllimport/>` and so on come after the type element and `<section>` `<align>` and so on (chapter 11) |
| `<len_info>` | Appears inside the description of the type | Before `<type>` |
| Inside `<flag>` | The order written (`fadd ninf nnan`) | The output order of the IR printer, whatever the order written (`<nnan/>` `<ninf/>`, section 9.2) |
| `<attrs>` and `<bundles>` of a call | `#N` comes before the bundles (`call ptr @g(i32 1) #0 [ "deopt"(i32 1) ]`) [verified in the 18.1 source] | `<attrs>` and `<metadata>` after `<bundles>` (chapter 9, section 10.7) |
| `align` of `load` `store` | Last, as in `load atomic i32, ptr %p syncscope("agent") seq_cst, align 4` | Just after `<ptr>` inside the element of the pointer operand (before `<syncscope>` and the ordering keyword; sections 10.4 and 10.5) |

```xml
<!-- define internal i64 @f(i32 %a) { ... }  (the modifier internal is written before the return type, but is put after <args>) -->
<define>
  <type>i64</type>
  <func_name>@f</func_name>
  <args>
    <arg>
      <type>i32</type>
      <value>%a</value>
    </arg>
  </args>
  <internal/>
  <attrs/>
  <metadata/>
  <block>...</block>
  <Function_Attrs/>
</define>

<!-- %v = call ptr @g(i32 1) #0 [ "deopt"(i32 1) ]  (#0 is written before the bundle, but is put after <bundles>) -->
<call>
  <output>%v</output>
  <type>ptr</type>
  <func_name>@g</func_name>
  <args>
    <arg>
      <type>i32</type>
      <value>1</value>
    </arg>
  </args>
  <bundles>
    <bundle>
      <tag>deopt</tag>
      <args>
        <arg>
          <type>i32</type>
          <value>1</value>
        </arg>
      </args>
    </bundle>
  </bundles>
  <attrs>
    <attribute>#0</attribute>
  </attrs>
  <metadata/>
</call>
```

### 2.6 The conversion is reversible

From the XML, an IR of the same meaning as the original IR can be brought back. The definition and the scope of reversibility are as in section 1.1. One of the reasons for defining reversibility is so that it can be confirmed, by comparing the reverse-converted IR with the original IR, that the XML has not lost information of the IR. Converting a `.ll` at hand, reverse-converting it, passing it through `llvm-as` and `llvm-dis` and comparing the result with the original gives a regression test of the conversion. Note that the content of an element-level `<unparsed>` (section 18.2) does not come back into the IR.

---

## 3. The structure of the XML

The XML of LLVM-IRML is XML 1.0, and the character encoding is UTF-8 (the XML declaration is `<?xml version='1.0' encoding='UTF-8'?>`). The root element is `<LLVM-IRML>`. Apart from `<header>` and `<summary>`, the child elements are in the order of appearance in the input file.

```
<LLVM-IRML>
  <header/>                  1 (required, always first; counted without <comment>, section 3.1)
  the following in order of appearance:
    <module_asms>
    <comdats>
    <ident_struct> / <ident_packed_struct>
    <define>
    <globals>
    <declarations>
    <attribute_groups>
    <metadata_defs>
    <uselistorders>
    <unparsed>
  <summary>                  0 or 1 (always last if present, chapter 17)
</LLVM-IRML>
```

The eight elements `<module_asms>`, `<comdats>`, `<globals>`, `<declarations>`, `<attribute_groups>`, `<metadata_defs>`, `<uselistorders>` and `<unparsed>` are section elements, which hold together the items of the same kind **written consecutively** in the input file. While items of the same kind continue they are added to the same section element, and when they appear again after lines of another kind (a function definition and so on), a new section element is made at that position. So a section element of the same name can appear more than once, and the order of all the lines of the input file is kept in the XML. For example, in the output of Clang a `<declarations>` is made for each `declare` written between function definitions.

```
<!-- @g = global i32 0
     define void @f() { ... }
     declare void @h()
     define void @k() { ... }
     declare void @j()          -->
<LLVM-IRML>
  <header/>
  <globals>…@g…</globals>
  <define>…@f…</define>
  <declarations>…@h…</declarations>
  <define>…@k…</define>
  <declarations>…@j…</declarations>
</LLVM-IRML>
```

The order of the lines is kept because the IR parser of LLVM 18.1.3 depends on the order of the lines. Unnamed global values (`@0` `@1` and so on) have to be written in the order of the numbers shared by global variables, functions, aliases and ifuncs [verified in the 18.1 source: the check `variable expected to be numbered` of `parseUnnamedGlobal` and the check `function expected to be numbered` for the numbers of functions], the definition of a named type has to be written before a use that needs the content of the type (an `alloca` without `align` and so on) [verified in the 18.1 source: checks such as `isSized`], and a module-level `uselistorder` has to be written after all the uses of the value concerned [verified in the 18.1 source: `sortUseListOrder`]. Also, the order of the functions in the module (`define` and `declare` go into the same list) is decided by the order of the lines [verified in the 18.1 source: `printModule` writes the functions as one list].

A section element with no item at all is not output.

The lines of the module summary (chapter 17), wherever they are in the input, are gathered into `<summary>`, the last child element of the root element, one `<line>` per line. Their order relative to the lines other than the summary is not kept, but the names in the body of the IR that the summary lines refer to only need to be defined before those lines, so gathering the summary lines at the end causes no problem (chapter 17).

### 3.1 IR comments

Of the IR comments (from `;` to the end of the line), all except those converted into other elements or attributes (`; ModuleID = ...` (chapter 4), `; Function Attrs: ...` (section 6.1)) are kept as `<comment>` elements. The content of `<comment>` is the string after the `;` (see below). However, a comment at the end of a line of the module summary, and comment-only lines before and after summary lines (see below), are not made into `<comment>` and stay as lines in the `<line>` of `<summary>` (chapter 17).

**The position of a comment at the end of a line**: A comment written at the end of a line of code is put after the last of the elements converted from that line. If one element was converted, that is just before the closing tag of that element (after its last child element). In an element that contains several lines, it is put after the child elements made from that line. When several comments go into the same position, they are put in the order of the input.

| Line | Position |
|---|---|
| An instruction (including the continuation lines of an instruction over several lines) | Just before the closing tag of the element of that instruction |
| A label line | Just after `<label>` inside `<block>` |
| The header line of `define` | Just after `<metadata>` inside `<define>` (before the first `<block>`) |
| The `}` line at the end of a function | Just before the closing tag of `<define>` (after `<Function_Attrs>`) |
| The `source_filename` and `target` lines | Just before the closing tag of `<header>` (with the attribute name attached as described below) |
| The lines of global variables, `declare`, type definitions, attribute groups, metadata and so on | Just before the closing tag of `<global>`, `<declare>`, `<ident_struct>`, `<attribute_group>`, `<metadata_def>` and so on |

In an element whose content is only text (`<module_asm>`), it is put after the text. Only in this case does `<module_asm>` have content in which text and `<comment>` are mixed (`<module_asm>nop<comment> note</comment></module_asm>`). The assembly string is the first text node of `<module_asm>` (`module_asm/text()[1]` in XPath).

`<header>` holds several lines (`source_filename` and each `target` line) as attributes, so a `<comment>` inside `<header>` gets a `line` attribute that shows at the end of which line it was, with the name of the `<header>` attribute of that line as its value. ` comment A` of `source_filename = "a.c" ; comment A` becomes `<comment line="source_filename"> comment A</comment>`.

A comment-only line before a `source_filename` or `target` line is also put just before `<header>`, by the rule for comment-only lines, and likewise gets the attribute name of the line just after it as its `line` attribute. Only these comments of the header lines have a `line` attribute. A comment at the end of a line is inside `<header>` and a comment-only line is just before `<header>`, so the two can be told apart by position.

```xml
<!-- ; top note
     source_filename = "a.c" ; comment A
     ; about datalayout
     target datalayout = "e-m:e-i64:64-n8:16:32:64-S128" ; comment B
     target triple = "x86_64-pc-linux-gnu" ; comment C -->
<comment line="source_filename"> top note</comment>
<comment line="target_datalayout"> about datalayout</comment>
<header source_filename="a.c" target_datalayout="e-m:e-i64:64-n8:16:32:64-S128" target_triple="x86_64-pc-linux-gnu">
  <comment line="source_filename"> comment A</comment>
  <comment line="target_datalayout"> comment B</comment>
  <comment line="target_triple"> comment C</comment>
</header>
```

With this placement, a comment on the trailing side of an element can be told to be a comment at the end of a line, and a comment just before an element (in the position of a sibling) a comment-only line. However, a comment at the end of the header line of `define` and a comment-only line between the header and a first block that has a label both come just after `<metadata>`, and so cannot be told apart.

**The position of a comment-only line**: It is put just before the topmost of the elements converted from the next line of code, inside the same parent as that element. For example, a comment-only line before an instruction is put just before the element of that instruction inside `<body>`, one before a label just before the `<block>`, and one before a global variable just before that `<global>` inside `<globals>`. The following cases are exceptions.

- One between the last instruction of a function and `}`: put after the last `<block>` inside `<define>` (after `<uselistorders>` if there is one) and before `<Function_Attrs>`
- One in the middle of an instruction over several lines: put inside the element of that instruction, before its first child element
- One just before a line of the module summary (chapter 17): not made into `<comment>`; it stays as a line, as a `<line>` of `<summary>`, before the `<line>` of that line
- One at the end of the file with no next line of code: if the last line of code is a summary line, it stays as a line, as the last `<line>` of `<summary>`. Otherwise it is put at the end of the root element (after `<summary>` if there is one)

The `<line>` of a module-level `<unparsed>` (section 18.1) and the `<line>` of `<summary>` (chapter 17) keep the original line together with its comment, so no `<comment>` is output for them.

Provisions about the position or number of child elements, such as the rule that `<Function_Attrs>` is the last child element (section 6.1), speak of the child elements without `<comment>`. The rule that `<header>` is always first (chapter 3) is the same, and a `<comment>` of a comment of a header line can come before `<header>`. When counting elements or selecting them by position with XPath, leave out `<comment>`, as in `*[not(self::comment)]` (chapter 21).

**Content**: The string after the `;` is the content of `<comment>` as written, white space included. It is not changed even if it contains `--` or the like, so the string of the original comment can be brought back completely.

```llvm
; about g
@g = global i32 0 ; trailing g

define i32 @f(i32 %x) {
entry:                 ; a label note
  ; before add
  %a = add i32 %x, 1 ; on add -- see note
  ret i32 %a
}
```

```xml
<?xml version='1.0' encoding='UTF-8'?>
<LLVM-IRML>
  <header/>
  <globals>
    <comment> about g</comment>
    <global>
      <name>@g</name>
      <kind>global</kind>
      <var>
        <type>i32</type>
        <value>0</value>
      </var>
      <attrs/>
      <metadata/>
      <comment> trailing g</comment>
    </global>
  </globals>
  <define>
    <type>i32</type>
    <func_name>@f</func_name>
    <args>
      <arg>
        <type>i32</type>
        <value>%x</value>
      </arg>
    </args>
    <attrs/>
    <metadata/>
    <block>
      <label>
        <name>entry</name>
      </label>
      <comment> a label note</comment>
      <body>
        <comment> before add</comment>
        <add>
          <output>%a</output>
          <type>i32</type>
          <input1>%x</input1>
          <input2>1</input2>
          <metadata/>
          <comment> on add -- see note</comment>
        </add>
        <ret>
          <type>i32</type>
          <input>%a</input>
          <metadata/>
        </ret>
      </body>
    </block>
    <Function_Attrs/>
  </define>
</LLVM-IRML>
```

### 3.2 The content of elements

The content of an element without child elements corresponds to one token of the IR. White space (including line feeds and tabs), `,`, `;` and `|` are characters that separate tokens of the IR and are not included in the content of an element. These delimiters may be included in the content only in the following cases.

| Case | Example | Section |
|---|---|---|
| Strings and names in quotes (including the prefixes `%` `@` `$` `!` `c`) | `<name>%"class.std::type_info"</name>` | chapter 5, section 18.6 |
| Elements that hold a string without its quotes: `<key>` and `<value>` of `<string_attr>`, `<asm_string>`, `<constraints>`, `<module_asm>`, `<section>`, `<partition>`, `<gc>`, `<code_model>`, `<syncscope>`, `<tag>` of an operand bundle, `<name>` of a target extension type | `<asm_string>movl $1, $0</asm_string>` | sections 6.4, 7.3, chapter 9, sections 10.7, 10.13, chapters 11, 13, 15 |
| The content of metadata: inside `<metadata_def>` `<named_metadata>`, inside elements that begin with `DI`, `<value>` of `<data>` of `<metadata>`, content that begins with `!` (operands such as `metadata !{i32 0, i32 1}`, section 9.5), inside `<summary>` | `<flags>DIFlagTypePassByValue \| DIFlagNonTrivial</flags>` | section 9.4, chapters 14, 17 |
| Elements that keep the input as written: `<comment>`, `<unparsed>` | | section 3.1, chapter 18 |

A delimiter in the content of any other element is an error of syntax. The converter does not output such content. If the result of the conversion would contain such content, it is an error of the converter, and the conversion is aborted without outputting an XML (section 18.5). Schematron (section 22.1) reports this as an error. However, an element whose content is only white space is not covered (`<header>` after its `<comment>` are removed, and so on).

---

## 4. `<header>`

An empty element that holds the meta information of the whole module as attributes.

```xml
<header ModuleID="demo.c"
        source_filename="demo.c"
        target_datalayout="e-m:e-i64:64-n8:16:32:64-S128"
        target_triple="x86_64-pc-linux-gnu"/>
```

| Attribute | Origin |
|---|---|
| `ModuleID` | the comment `; ModuleID = '...'` |
| `source_filename` | `source_filename = "..."` |
| `target_datalayout` | `target datalayout = "..."` |
| `target_triple` | `target triple = "..."` |

The format of these lines is [verified in the 18.1 source: `printModule` of `AsmWriter.cpp`].

The quotes around the values are removed. `target <name> = ...` is converted in general into an attribute named `target_<name>`, so even if LLVM introduces a new `target` line in the future, only an attribute is added.

Only lines of the forms `source_filename = "..."` and `target <name> = "..."` are converted. Here `<name>` is a word that begins with a letter or `_` and consists of letters, digits and `_`, and the value is one string in quotes. The IR parser of LLVM 18.1.3 also accepts only one string constant as the value of these lines [verified in the 18.1 source: `parseSourceFileName` and `parseTargetDefinition` call `parseStringConstant` after `=`]. A line that does not fit this form, such as one without `=` or without a value, is not put into `<header>` and is left in a module-level `<unparsed>` (section 18.1).

These lines can be written only at the beginning of the module (before any other statement, apart from comments and empty lines). The IR parser of LLVM 18.1 reads only those at the beginning, and treats one after another statement as an error [verified in the 18.1 source: `LLParser::Run` reads these lines at the beginning with `parseTargetDefinitions` and then moves to `parseTopLevelEntities`, and `parseTopLevelEntities` gives the error `expected top-level entity` for these lines]. A `source_filename` or `target` line after another statement is invalid input, and the conversion is aborted (section 18.5). If there are two or more lines of the same kind, the value of the later line is used [verified in the 18.1 source: `parseTargetDefinitions` sets the value each time].

---

## 5. Type definitions

The type definitions `%name = type ...` are converted. In the terms of LLVM these are called identified types [verified in official documentation: LLVM 18.1.3 LangRef (there are two kinds of structure types, identified and literal, and an identified type is defined with a name)]. They are converted into the following elements according to the kind of the right-hand side.

| Right-hand side | Converted to | Section |
|---|---|---|
| A structure `{ ... }` | `<ident_struct>` | section 5.1 |
| A packed structure `<{ ... }>` | `<ident_packed_struct>` | section 5.2 |
| The opaque type `opaque` | `<ident_struct>` with `<opaque/>` | section 5.3 |
| Anything else (`i64` and so on) | Invalid input; the conversion is aborted | section 5.4 |

`<name>` holds the type name as it is, including `%`. When the name is in quotes (`%"class.std::type_info" = type { ptr, ptr }`), it is put in as written, quotes included (`<name>%"class.std::type_info"</name>`). However, a name that needs no quotes but is written in quotes (`%"foo"`) is put in the form without the quotes, as the IR printer does (section 18.6). Clang 18.1.3 writes type names that include C++ namespaces in this form [verified with Clang 18.1.3]. The prefixes `%class.` and `%struct.` are only a naming convention that Clang applies [verified in the 18.1 source: `addRecordTypeName` of `clang/lib/CodeGen/CodeGenTypes.cpp` puts the kind name of `RD->getKindName()` and a period at the beginning of the type name. The kind name is one of `class` `struct` `union` `__interface` `enum`, from `TypeWithKeyword::getKeywordName` of `clang/lib/AST/Type.cpp`], and the syntax of type definitions of LLVM has nothing that distinguishes class from struct [verified in the 18.1 source: `parseNamedType` only reads a structure body or a type after `%name = type`], so the elements are not divided by prefix.

How a type name of a type definition is expressed where it is referred to elsewhere is defined in section 5.5.

### 5.1 Structures

The type definition of a structure `{ ... }` is converted into `<ident_struct>`.

```xml
<!-- %class.bm1 = type { [64 x double] } -->
<ident_struct>
  <name>%class.bm1</name>
  <members>
    <array>
      <len_info><len>64</len></len_info>
      <type>double</type>
    </array>
  </members>
</ident_struct>
```

Each field of `{ ... }` becomes a child element of `<members>`. Each field is described with a core type element of chapter 7, and one direct child element corresponds to one member.

```xml
<!-- %struct.Mixed = type { [8 x i32], <4 x float>, double } -->
<ident_struct>
  <name>%struct.Mixed</name>
  <members>
    <array>
      <len_info><len>8</len></len_info>
      <type>i32</type>
    </array>
    <vector>
      <len>4</len>
      <type>float</type>
    </vector>
    <var><type>double</type></var>
  </members>
</ident_struct>
```

### 5.2 Packed structures

In a packed structure `<{ ... }>`, the alignment of the structure is 1 byte and there is no padding between the elements [verified in official documentation: LLVM 18.1.3 LangRef (Structure Type)]. Since the layout differs from that of an ordinary structure, the type definition of a packed structure is converted not into `<ident_struct>` but into `<ident_packed_struct>`, and is distinguished by the element name. The content is `<name>` and `<members>`, as in `<ident_struct>` [verified in the 18.1 source: `parseStructDefinition` accepts `<{ ... }>`].

```xml
<!-- %struct.Pk = type <{ i8, i32 }> -->
<ident_packed_struct>
  <name>%struct.Pk</name>
  <members>
    <var><type>i8</type></var>
    <var><type>i32</type></var>
  </members>
</ident_packed_struct>
```

### 5.3 Opaque types

For the opaque type `type opaque`, `<opaque/>` is put and `<members>` is not output [verified in the 18.1 source: `parseStructDefinition` accepts `opaque`].

```xml
<!-- %struct.Handle = type opaque -->
<ident_struct>
  <name>%struct.Handle</name>
  <opaque/>
</ident_struct>
```

### 5.4 Type definitions that are not structures

In the LangRef of LLVM 18.1.3 and the IR printer of the official LLVM 18.1.3, only a structure type comes on the right-hand side of `%name = type ...`. The grounds are as follows.

- **LangRef**: The LangRef of LLVM 18.1.3 explains `%name = type ...` as the definition of an identified structure type (`%T1 = type { <type list> }`, the packed structure `%T2 = type <{ <type list> }>`), and says that identified types are always defined at the top level with a name [verified in official documentation: LLVM 18.1.3 LangRef (the sections Structure Types and Structure Type)]. No statement that gives a name to a type that is not a structure was found in what was checked
- **The IR printer**: What the IR printer of LLVM 18.1.3 writes as type definition lines is only structure types, for numbered types and named types alike [verified in the 18.1 source: `printTypeIdentities` writes only the list of `StructType` with `printStructBody`]. Also, only structure types are written by name where a type is used, and the other types are always written in their own form [verified in the 18.1 source: in the type printing `TypePrinting::print`, the branch that writes a type name in the form `%name` with `PrintLLVMName` is only under `StructTyID`]. So this form does not appear in the output of Clang 18.1

This state comes from the rewrite of the type system in LLVM 3.0. Before that, type names were managed in a hash table separate from the types, but from 3.0 the type name became part of the type itself, and the only types that can have a name became the identified structure types [verified in official documentation: LLVM Project Blog "LLVM 3.0 Type System Rewrite" (November 2011)].

A type definition whose right-hand side is not a structure type (`{ ... }`, `<{ ... }>`, `opaque`), such as `%int = type i64`, does not exist as a type of LLVM IR. This specification treats it as invalid input, and the converter aborts the conversion with an error (section 18.5).

Note that the IR parser of LLVM 18.1 accepts this form as a type alias for compatibility with old files, and replaces it with the type of the right-hand side when reading [verified in the 18.1 source: `parseStructDefinition` reads a right-hand side that is not a structure as "a random type alias, which we accept for compatibility with old files" and forbids forward references and recursion]. The IR printer does not write type aliases (see above), so this specification does not handle this form.

```llvm
%int = type i64        ; the right-hand side is not a structure type: invalid input, the conversion is aborted
%S = type { i32, i8 }  ; a structure type: converted as in section 5.1
```

### 5.5 References to type names

Where a named type name is referred to (`alloca`, `getelementptr`, `load`, `store`, global variables, `alias` / `ifunc`, the members of other type definitions), it is expressed by a `<structure>` with the type name in `<type>` (section 7.1). Note that the only place that describes the content (the members) of a named type is `<ident_struct>`.

```xml
<!-- %3 = alloca %class.bm1, align 16    (%class.bm1 = type { [64 x double] }) -->
<alloca>
  <output>%3</output>
  <structure>
    <type>%class.bm1</type>
  </structure>
  <align>16</align>
  <metadata/>
</alloca>
```

When the content of the type is needed, refer to the `<ident_struct>` whose `<name>` is the same type name. A structure with only one field is also expressed by its type name, without being contracted into an array or the like.

If the type name is the type of a packed structure, `<packed_structure>` is used instead of `<structure>`. For example, a place that refers to `%struct.Pk` of section 5.2 becomes `<packed_structure><type>%struct.Pk</type></packed_structure>` (section 7.1). The IR printer of LLVM 18.1 writes the type definition lines together before the global variables and functions, so whether a type is a packed structure can be decided at the time of the reference [verified in the 18.1 source: `printModule` writes the type definitions first].

The type name is kept for the following two reasons.

- **Identity of types**: different types with the same content (`%struct.A` and `%struct.B` and so on) can be told apart
- **Hierarchy of types**: Of the indices of `getelementptr`, the first follows the pointer and the second and later follow the hierarchy of the type in order [verified in official documentation: LLVM 18.1.3 LangRef (`getelementptr` Instruction)]. If contracted, the hierarchy of the structure is lost, and the indices no longer correspond to the hierarchy of the type. If the type name is kept, the same hierarchy as in the IR is obtained by following the definition in `<ident_struct>`

---

## 6. Functions

### 6.1 `<Function_Attrs>`

The comment `; Function Attrs: ...` is converted. The content of the comment is put into the `description` attribute. This comment is what `AsmWriter.cpp` writes just before a `define` / `declare` that has function attributes [verified in the 18.1 source].

This comment applies to the `define` or `declare` on the line just below, so it is put as the **last child element** of that function element. This is an order that gathers the signature and the body at the front and puts supplementary information at the end.

```xml
<define>
  <type>i32</type>
  <func_name>@f</func_name>
  ...
  <block>...</block>
  <Function_Attrs description="mustprogress uwtable"/>
</define>
```

For both `<define>` and `<declare>`, when there is no comment, `<Function_Attrs/>` is output as an empty element. In that case there is no `description` attribute. So the last child element of a function element is always `<Function_Attrs>`.

### 6.2 `<define>`

The order of the child elements is fixed.

```xml
<define>
  <type>i32</type>                     the return type
  <ret_attrs>...</ret_attrs>           the return attributes (only if present)
  <func_name>@f</func_name>            the function name (including @)
  <args>...</args>                     the parameter list
  <dso_local/>                         modifiers (0 or more, section 6.3)
  <local_unnamed_addr/>
  <section>.text.hot</section>
  ...
  <attrs>...</attrs>                   attribute group references
  <metadata>...</metadata>             metadata attachments
  <block>...</block>                   basic blocks (1 or more)
  <uselistorders>...</uselistorders>   use-list orders (only if present, section 6.5)
  <Function_Attrs/>                    the ; Function Attrs: comment
</define>
```

`<attrs>` and `<metadata>` are always output, even when their content is empty.

`<attrs>` and `<metadata>` are put after the modifiers. This order is the same for `<declare>` and for `<global>`, and `<attrs>` `<metadata>` are adjacent in this order whatever the number of modifiers. `<declare>` has no blocks, so as a result `<metadata>` is the one before `<Function_Attrs>`, that is, the second child element from the last (not counting an element-level `<unparsed>`; section 18.2).

**Return attributes** (`noundef` of `define noundef i32 @main()` and so on) are gathered as `<ret_attrs>` just after `<type>`. The content has the same form as the parameter attributes of `<arg>`: one without a value is an empty element, and one with a value is an element with content, as in `<align>8</align>`. String return attributes (`"rk"` of `define "rk" ptr @f()` and so on) are also put into `<ret_attrs>` as `<string_attr>`, as in section 6.4. For a function without return attributes, `<ret_attrs>` is not output. That the return attributes are written after the calling convention and before the return type is [verified in the 18.1 source].

### 6.3 Modifiers

What is attached to a function other than the function name and the parameter list is called a "modifier". The modifiers are put after `<args>`, **in the order written in the IR**. The modifiers written before the return type (`dso_local` and so on) come first, and the modifiers written after the parameter list (`local_unnamed_addr`, `section` and so on) come after.

`AsmWriter.cpp` of LLVM 18.1 (`printFunction`) writes the modifiers after the parameter list in the following order [verified in the 18.1 source].

```
[unnamed_addr] [addrspace(N)] [#N] [section "name"] [partition "name"]
[comdat [($name)]] [align N] [gc "name"] [prefix Constant] [prologue Constant] [personality Constant]
```

Function attributes are written as an attribute group reference `#N`, and are not written in a form that lists the attributes one by one [verified in the 18.1 source: `printFunction` writes the function attributes only as `" #" << getAttributeGroupSlot(...)`]. On the other hand, the grammar of the LangRef of LLVM 18.1.3 allows function attributes to be written directly after the parameter list (`[fn Attrs]`) [verified in official documentation: LLVM 18.1.3 LangRef (Functions)]. Function attributes written directly in this way (`define void @f() minsize "frame-pointer"="all" {`) are a form that the IR printer of LLVM 18.1 does not write, and do not appear in the output of Clang 18.1. The IR printer gathers them into one attribute group and writes `#N` [verified with Clang 18.1.3: passing it through `llvm-as` and `llvm-dis` gives `#0` and `attributes #0 = { minsize "frame-pointer"="all" }`]. In this specification, function attributes written directly are not made into elements and are reported as `<unparsed>` as written (chapter 18). This is the same for string attributes (`"k"="v"`), non-string attributes (`nounwind`, `memory(read)` and so on) and attributes in an old way of writing (`readnone` and so on, section 18.6).

```xml
<!-- define void @f() minsize "frame-pointer"="all" { ret void } -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <attrs/>
  <metadata/>
  <block>...</block>
  <unparsed>minsize "frame-pointer"="all"</unparsed>
  <Function_Attrs/>
</define>
```

However, `align N` after the parameter list is not a function attribute but the alignment of the function. The IR parser of LLVM 18.1 first reads it as an attribute, but after reading removes it from the attributes and moves it to the alignment field of the function [verified in the 18.1 source: "If the alignment was parsed as an attribute, move to the alignment field." and `FuncAttrs.removeAttribute(Attribute::Alignment)` in `parseFunctionHeader`]. The IR printer writes it as `align N` at the position in the order above [verified in the 18.1 source: `Out << " align " << A->value()` in `printFunction`] [verified with Clang 18.1.3: passing `define void @f() align 16 nounwind` through `llvm-as` and `llvm-dis` gives `define void @f() #0 align 16`], so it becomes `<align>`.

The metadata attachments of `define` are written after `personality` and before `{` [verified in the 18.1 source]. The metadata attachments of `declare`, on the other hand, are written just after `declare`, before the linkage [verified in the 18.1 source]. The metadata attachments at either position are put into `<metadata>`.

A modifier is converted in one of the following ways according to whether it has a value and the form of the value.

| Form | Example | Output |
|---|---|---|
| Has no value | `dso_local` `local_unnamed_addr` | `<dso_local/>` |
| Takes a number | `align 16` `addrspace(1)` | `<align>16</align>` |
| A calling convention | `fastcc` `amdgpu_kernel` `cc11` | `<callingconv>fastcc</callingconv>` |
| Takes a string | `section ".text.hot"` `gc "statepoint-example"` | `<section>.text.hot</section>` (without the quotes) |
| Takes a typed constant | `prefix i32 7` `personality ptr @f` | `<prefix><type>i32</type><value>7</value></prefix>` |

Of the examples in the table above, the formats of `align` `addrspace` `section` `gc` `prefix` `prologue` `personality` and of the calling conventions are [verified in the 18.1 source: `printFunction` and `PrintCallingConv`].

`comdat` becomes `<comdat>$cd</comdat>` for `comdat($cd)` and `<comdat/>` without parentheses [verified in the 18.1 source: `maybePrintComdat` writes both forms].

```xml
<!-- define void @f() section ".text.hot" comdat($cd) align 16 gc "statepoint-example"
       prefix i32 7 prologue ptr @p personality ptr @__gxx_personality_v0 { -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <section>.text.hot</section>
  <comdat>$cd</comdat>
  <align>16</align>
  <gc>statepoint-example</gc>
  <prefix><type>i32</type><value>7</value></prefix>
  <prologue><type>ptr</type><value>@p</value></prologue>
  <personality><type>ptr</type><value>@__gxx_personality_v0</value></personality>
  <attrs/>
  <metadata/>
  <block>...</block>
  <Function_Attrs/>
</define>
```

The `<type>` and `<value>` of a typed constant are described by the same rules as the operands of instructions (sections 7.10 and 9.5). An aggregate constant such as `prologue <{ i8, i8, ptr }> <{ i8 235, i8 8, ptr @md }>` is decomposed by putting a core type element inside `<value>`, and for a constant expression such as `personality ptr bitcast (ptr @f to ptr)` the element of the constant expression is put inside `<value>`. That an aggregate constant can be written for `prologue` is [verified in official documentation: LLVM 18.1.3 LangRef (`prologue %0 <{ i8 235, i8 8, ptr @md}>` in the section Prologue Data)]. The example of the LangRef writes the type with the named type `%0`, but the form that writes the type directly, as in the example of this section, and the form that writes a constant expression for `personality` are also accepted by the IR parser of LLVM 18.1 [verified in the 18.1 source: `parseFunctionHeader` reads what follows `prefix`, `prologue` and `personality` with `parseGlobalTypeAndValue`, and accepts any type and any constant, including constant expressions] [verified with Clang 18.1.3: `llvm-as` accepts `prologue <{ i8, i8, ptr }> <{ i8 235, i8 8, ptr @md }> personality ptr bitcast (ptr @__gxx_personality_v0 to ptr)`].

**The calling convention** is put inside `<callingconv>` as a string in the form that the IR printer writes (see below). LLVM calls this concept `CallingConv` [verified in the 18.1 source: `PrintCallingConv` does the writing and `parseOptionalCallingConv` the parsing]. The calling conventions include target-specific ones such as `amdgpu_kernel` `spir_kernel` `ptx_kernel` `x86_stdcallcc` [verified in the 18.1 source: `PrintCallingConv` writes all of them]. Of these, `preserve_nonecc` is a **provisional definition** for a calling convention introduced in a version later than LLVM 18.1 (section 1.1).

The IR printer of LLVM 18.1 writes a calling convention without a name with no space between `cc` and the number, as in `cc10` [verified in the 18.1 source: the default branch of `PrintCallingConv` writes `"cc" << number`]. The IR parser also accepts `cc 10` with a space and reads it as the same number as `cc10` [verified in the 18.1 source: `LLLexer.cpp` reads `ccNNNN` divided into `cc` and the number, and `parseOptionalCallingConv` of `LLParser.cpp` reads the number after `cc` with `parseUInt32`]. The IR printer writes the name if the number has a name (10 is `ghccc`, 8 is `fastcc`), writes `ccN` if it has none, and does not write the C calling convention (0, `ccc`) [verified in the 18.1 source: `PrintCallingConv` and the tests in its callers such as `if (F->getCallingConv() != CallingConv::C)`] [verified with Clang 18.1.3: passing `cc 10` and `cc10` through `llvm-as` and `llvm-dis` gives `ghccc`, and `cc 11` gives `cc11`]. So that the same calling convention gives the same XML, `<callingconv>` holds the same form as the IR printer. `cc 10`, `cc10` and `ghccc` all become `<callingconv>ghccc</callingconv>`, `cc 11` becomes `<callingconv>cc11</callingconv>`, and for `ccc` and `cc 0` no `<callingconv>` is output. Of the calling conventions whose numbers are defined in `CallingConv.h` of LLVM 18.1.3, the ones that have no name in `PrintCallingConv` and are written as `ccN` are the seven `HiPE` (11), `AVR_BUILTIN` (86), `MSP430_BUILTIN` (94), `WASM_EmscriptenInvoke` (99), `M68k_INTR` (101), `ARM64EC_Thunk_X64` (108) and `ARM64EC_Thunk_Native` (109) [verified in the 18.1 source: the enumerators of `llvm/include/llvm/IR/CallingConv.h` were matched against the `case` of `PrintCallingConv`. `C` (0) is excluded before `PrintCallingConv` is called, and `FirstTargetCC` (64) is the same number as `X86_StdCall`]. Numbers not defined in `CallingConv.h` (the upper limit is 1023, `MaxID`) are also written as `ccN`.

**Attributes whose arguments are decomposed** The following attributes have the arguments in their parentheses decomposed into child elements. So that ways of writing with the same meaning give the same XML, the child elements are normalized to the form that the IR printer writes [verified in the 18.1 source: the forms accepted are in `parseMemoryAttr`, `parseNoFPClassAttr`, `parseAllocSizeArguments`, `parseVScaleRangeArguments` and `parseAllocKind` of `LLParser.cpp`, and the forms written are in `Attribute::getAsString` of `Attributes.cpp` and `operator<<(raw_ostream &, FPClassTest)` of `FloatingPointMode.cpp`]. This rule is the same whether they appear in an attribute group (chapter 13) or among the attributes of parameters and return values (section 6.4). Function attributes written directly become `<unparsed>` (see above), so they are not decomposed.

| Attribute | Child elements | Example |
|---|---|---|
| `memory(...)` | `<default>`, `<argmem>` and `<inaccessiblemem>` are always all put in this order, each holding the kind of access (`none` `read` `write` `readwrite`) | `memory(argmem: read)` → `<default>none</default><argmem>read</argmem><inaccessiblemem>none</inaccessiblemem>` |
| `nofpclass(...)` | Empty elements with the names of the floating-point classes. As the IR printer does, names that can be merged are merged (`snan qnan` is `<nan/>`, and all of them `<all/>`) and put in the order of the IR printer. The order is that of the groups `nan`, `inf`, `zero`, `sub`, `norm`, and for each group, if both signs (for `nan`, both kinds) are present the one name of the group (`nan` `inf` `zero` `sub` `norm`) is put, and if only one is present its name (`snan` `qnan`, `ninf` `pinf`, `nzero` `pzero`, `nsub` `psub`, `nnorm` `pnorm`) (`nofpclass(pinf snan nzero)` → `<snan/><pinf/><nzero/>`). The form written as a number (`nofpclass(3)`) is also turned into names | `nofpclass(snan qnan inf)` → `<nan/><inf/>` |
| `allocsize(...)` | `<elem_size>`, the number of the argument that gives the size of an element, and `<num_elems>`, the number of the argument that gives the number of elements (optional) | `allocsize(0,1)` → `<elem_size>0</elem_size><num_elems>1</num_elems>` |
| `vscale_range(...)` | The minimum `<min>` and the maximum `<max>`. The form without the maximum takes the same value as the minimum, and no upper limit is `<max>0</max>`, as in the IR printer | `vscale_range(2)` → `<min>2</min><max>2</max>` |
| `allockind("...")` | Empty elements of the kinds, put in the order of the IR printer (`alloc` `realloc` `free` `uninitialized` `zeroed` `aligned`) | `allockind("uninitialized,alloc")` → `<alloc/><uninitialized/>` |

`memory` expresses which memory a function or a call may read or write [verified in official documentation: LLVM 18.1.3 LangRef (`memory(...)` under Function Attributes)]. `argmem` is access based on the pointers of the arguments, `inaccessiblemem` is access to memory that cannot be touched from the current module, and the default kind, written without a location, is access to all other locations. The IR printer leaves out the locations that are the same as the default kind (`memory(read)`), but in this specification all three locations are written so that each location can be examined with XPath.

```xml
<!-- attributes #0 = { memory(read, argmem: readwrite) vscale_range(1,16) } -->
<attribute_group>
  <id>#0</id>
  <memory>
    <default>read</default>
    <argmem>readwrite</argmem>
    <inaccessiblemem>read</inaccessiblemem>
  </memory>
  <vscale_range>
    <min>1</min>
    <max>16</max>
  </vscale_range>
</attribute_group>
```

Arguments of a wrong form (one with the default kind later, as in `memory(argmem: read, read)`, an unknown name and so on) are not accepted by the IR parser of LLVM 18.1 either [verified in the 18.1 source: the parsing functions above give an error]. This specification treats them as invalid input and aborts the conversion (section 18.5).

Only linkages, visibilities and the `unnamed_addr` family are treated as modifiers without a value. What this specification calls a function attribute is an attribute that the definitions of `llvm/include/llvm/IR/Attributes.td` say attaches to a function (`FnAttr`), and what it calls a parameter attribute or a return attribute is an attribute that the same file says attaches to a parameter (`ParamAttr`) or a return value (`RetAttr`) [verified in the 18.1 source]. **Anything that fits none of these rules is not made into an element and is reported as `<unparsed>` of chapter 18.** This is because making an unknown word into an empty element would turn a value such as `@__gxx_personality_v0` into a tag name.

When there is an unknown word before the return type too, only that word becomes `<unparsed>`, and the return type, the function name and the parameters that follow are parsed as usual.

```xml
<!-- define dso_local newcc_2030 noundef i32 @d() -->
<define>
  <type>i32</type>
  <ret_attrs><noundef/></ret_attrs>
  <func_name>@d</func_name>
  <args/>
  <dso_local/>
  ...
  <unparsed>newcc_2030</unparsed>
  <Function_Attrs/>
</define>
```

An unknown word is skipped only when what follows it can be interpreted as "return attributes, a return type and `@function-name`". So even if a new calling convention or linkage is added to LLVM, the effect is limited to the report of that word.

### 6.4 `<args>` and `<arg>`

```xml
<args>
  <arg>
    <type>ptr</type>
    <value>%0</value>
    <noundef/>
  </arg>
  <vararg/>
</args>
```

`<value>` is not output when there is no parameter name, as in `declare`. A parameter attribute with a value has the attribute name as the element name and the value as the text content (`align 8` → `<align>8</align>`, `dereferenceable(4)` → `<dereferenceable>4</dereferenceable>`). The format `dereferenceable(<n>)` is [verified in official documentation: LLVM 18.1.3 LangRef (Parameter Attributes)]. The formats `align <n>` and `align(<n>)` are also [verified in official documentation: LLVM 18.1.3 LangRef (Parameter Attributes)]. The converter makes both `<align>8</align>`. The `...` of a variable argument list becomes `<vararg/>`.

**String parameter attributes** (`"foo"` and `"k"="v"`) become the same `<string_attr>` as in attribute groups (chapter 13), with the key in `<key>` and the value in `<value>`, and are put with the other parameter attributes in the order written. The IR printer of LLVM 18.1 writes the string attributes of parameters and return values after the other attributes [verified with Clang 18.1.3: a round trip through `llvm-as` and `llvm-dis` gives the order `ptr noundef "foo" "k"="v" %p`]. This rule is common to the parameters and return values of `define` and `declare` and to the arguments and return values of calls (section 10.7).

```xml
<!-- define "rk" ptr @f(ptr noundef "foo" "k"="v" %p) #0 { -->
<define>
  <type>ptr</type>
  <ret_attrs>
    <string_attr>
      <key>rk</key>
    </string_attr>
  </ret_attrs>
  <func_name>@f</func_name>
  <args>
    <arg>
      <type>ptr</type>
      <value>%p</value>
      <noundef/>
      <string_attr>
        <key>foo</key>
      </string_attr>
      <string_attr>
        <key>k</key>
        <value>v</value>
      </string_attr>
    </arg>
  </args>
  ...
</define>
```

The `<type>` of a parameter is described by the rules of section 7.10. `ptr addrspace(1)` becomes `<type>ptr</type><addrspace>1</addrspace>`, and for a structure or array type a core type element is put inside `<type>`.

The parameter attributes that take one type, `byval` `byref` `elementtype` `inalloca` `preallocated` `sret`, always have exactly one type in their parentheses [verified in the 18.1 source: they are defined as `TypeAttr` in `llvm/include/llvm/IR/Attributes.td`, and `parseRequiredTypeAttr` of `LLParser.cpp` reads just one type after `(`]. That type is described by putting a `<type>` inside the element of the attribute, following the rules of section 7.10 (the positions that express a type with an element name other than `<type>`). When the type is a function type (`elementtype(void ())` and so on), a `<function>` is put inside `<type>`, as for the type of the value of an `alias` (chapter 11) [verified with Clang 18.1.3: `llvm-as` accepts `elementtype(i32 (i32, ptr addrspace(1), i32))` of `llvm/test/CodeGen/X86/statepoint-ra.ll` and others of LLVM 18.1.3].

```xml
<!-- ptr byval(<8 x i32>) %a -->
<arg>
  <type>ptr</type>
  <value>%a</value>
  <byval>
    <type>
      <vector>
        <len>8</len>
        <type>i32</type>
      </vector>
    </type>
  </byval>
</arg>
```

When a parameter of `define` has no name (`define void @f(ptr)`), `<value>%0</value>` is put with its number as the name. The IR printer of LLVM 18.1 writes an unnamed parameter by its number, as in `%0` [verified in the 18.1 source: `printArgument` writes `" %" << Slot` for an unnamed parameter], so the XML is the same as for the form that the IR printer writes. For an unnamed parameter of `declare`, no `<value>` is put.

### 6.5 `<uselistorders>`

`uselistorder` and `uselistorder_bb` are lines that specify the order of the use list of a value. The specification of a use list is not an instruction and does not affect the meaning of the IR. Inside a function it is placed after the terminator instruction of the last basic block [verified in official documentation: LLVM 18.1.3 LangRef (Use-list Order Directives)]. `uselistorder_bb` is for reordering, from outside the function, the use list of a basic block whose address is taken with `blockaddress()` [verified in official documentation: LLVM 18.1.3 LangRef (same as above)].

The IR printer of LLVM 18.1 writes these only when the preservation of the use-list order is enabled [verified in the 18.1 source: `if (ShouldPreserveUseListOrder)` in `printModule`]. In LLVM 18.1.3, `llvm-dis`, `opt`, `llvm-link` and `llvm-extract` have a hidden option `-preserve-ll-uselistorder`, disabled by default [verified in the 18.1 source: `cl::init(false), cl::Hidden` in `llvm/tools/llvm-dis/llvm-dis.cpp` and others]. Clang has a cc1 option `-emit-llvm-uselists` that preserves the use-list order, and its value is passed to the `PrintModulePass` used to write `.ll` [verified in the 18.1 source: `clang/include/clang/Driver/Options.td` and `clang/lib/CodeGen/BackendUtil.cpp`]. The driver adds this option automatically only when writing bitcode, and not with `-S -emit-llvm` [verified in the 18.1 source: `if (JA.getType() == types::TY_LLVM_BC)` in `clang/lib/Driver/ToolChains/Clang.cpp`]. So Clang 18.1.3 does not write the specification of use lists into `.ll` by default, but writes it when `-Xclang -emit-llvm-uselists` is given [verified with Clang 18.1.3: `; uselistorder directives` and `uselistorder` lines are written inside the function].

There are two **places where they appear**.

| Place | Output of LLVM 18.1 | Element after conversion |
|---|---|---|
| Inside a function | Written after all the basic blocks and before `}`, following an empty line and `; uselistorder directives`, with 2 spaces at the beginning of the line. Only `uselistorder` appears | `<uselistorders>` after the last `<block>` of `<define>` and before `<Function_Attrs>` |
| Module level | Written after all the functions. Both `uselistorder` and `uselistorder_bb` appear | The section element `<uselistorders>` directly under the root |

Both are [verified in the 18.1 source: `printUseLists(F)` in `printFunction`, and `printModule`, `printUseListOrder`].

The syntax line of the LangRef is `uselistorder_bb @function, %block { <order-indexes> }`, without the comma after `%block`, but the IR parser of LLVM 18.1.3 requires a comma at this position [verified in the 18.1 source: `expected comma in uselistorder_bb directive` in `parseUseListOrderBB`]. This specification follows the IR parser and handles the form with the comma.

`uselistorder_bb` does not appear inside a function because `printUseListOrder` writes basic blocks too as an ordinary `uselistorder` inside a function [verified in the 18.1 source].

The object of **`uselistorder type value, { index, ... }`** is any value, and it is written with its type [verified in the 18.1 source: `writeOperand(V, true)`]. The type and the value are divided into `<type>` and `<value>`. `<type>` is described by the rules of section 7.10 (`{ ptr, i32 }` is a `<structure>` inside `<type>`, and `ptr addrspace(1)` is `<type>ptr</type><addrspace>1</addrspace>`), and `<value>` by the rules of section 9.5 (a constant expression such as `getelementptr (...)` is the element of the constant expression inside `<value>`). The type when a function or a global variable is referred to as a value is a pointer type [verified in the 18.1 source: `getGlobalVal` gives an error for a reference that is not of pointer type], not the return type of the function.

The object of **`uselistorder_bb @function, %block, { index, ... }`** is a basic block, and `@function` shows the function that the block belongs to [verified in the 18.1 source: `BB->getParent()` and the block are written without a type]. The function becomes `<func_name>` and the block `<block_ref>`. A reference to a block is `<block_ref>` so as to distinguish it from the `<block>` of `<define>` (chapter 8), which expresses the content of a basic block. `blockaddress` (section 9.5) uses the same element name.

The numbers inside `{ ... }` become `<index>` inside `<indices>`, in the order written. The numbers are the numbers assigned to each use of the value concerned, and the use list is reordered by these numbers [verified in official documentation: LLVM 18.1.3 LangRef (Use-list Order Directives)]. There are 2 or more numbers [verified in the 18.1 source: `assert(Shuffle.size() >= 2)`].

```xml
<!-- inside a function:  uselistorder ptr %p, { 1, 0 } -->
<define>
  ...
  <block>...</block>
  <uselistorders>
    <uselistorder>
      <type>ptr</type>
      <value>%p</value>
      <indices><index>1</index><index>0</index></indices>
    </uselistorder>
  </uselistorders>
  <Function_Attrs/>
</define>

<!-- module level:  uselistorder_bb @f, %bb, { 1, 0 } -->
<uselistorders>
  <uselistorder_bb>
    <func_name>@f</func_name>
    <block_ref>%bb</block_ref>
    <indices><index>1</index><index>0</index></indices>
  </uselistorder_bb>
</uselistorders>
```

`; uselistorder directives` is a comment, and by the rules of section 3.1 it is put as a `<comment>` just before the `<uselistorder>` that follows it.

---

## 7. Describing types

A type is described by exactly one of the following five elements, according to its shape. In this specification these five elements are called the **core type elements**.

| Shape | Element |
|---|---|
| Scalar | `<var>` |
| Array | `<array>` |
| Vector | `<vector>` |
| Structure (a named type, or an unnamed structure) | `<structure>` |
| Packed structure (a named type, or an unnamed packed structure) | `<packed_structure>` |

The numbers of elements of an array are not multiplied together. The information of each dimension is kept as it is.

### 7.1 Deciding the core type

If the type concerned is `[N x T]`, `N` is recorded as a dimension and the process moves on to `T`. This is repeated until the type is no longer an array.

The type that remains when the process stops is the **core type**, and the sequence of the recorded dimensions is called the **dimension list**.

A named type (`%class.bm1` and so on) is not replaced by its definition and is the core type as it is. If the core type is a named type it becomes `<structure><type>%class.bm1</type></structure>`, and if that type is a packed structure, `<packed_structure><type>…</type></packed_structure>` (section 5.5). For an unnamed structure (`{ ... }`) the process does not go inside, whatever the number of fields, and the members are put inside `<structure>`. A packed structure (`<{ ... }>`) is a separate core type element, `<packed_structure>` (section 5.2), and the members are put inside it. A vector `<N x T>` is not an object of the repetition either, so the process stops there and it is the core type.

If the dimension list is not empty, the type is an array and takes the form of section 7.2. If it is empty, the core type itself takes one of the forms of sections 7.3 to 7.5.

### 7.2 Arrays

Inside `<array>` are put `<len_info>`, which lists the dimension list, and `<type>`, which expresses the element type. After `<len_info>` there is always `<type>`.

```xml
<!-- [10 x [10 x [6 x double]]] -->
<array>
  <len_info>
    <len>10</len>
    <len>10</len>
    <len>6</len>
  </len_info>
  <type>double</type>
</array>
```

The only child elements of `<len_info>` are `<len>`. Successive dimensions are not nested but listed in one `<len_info>`. The element type is expressed not inside `<len_info>` but by the `<type>` that follows.

If the core type is a scalar, the content of `<type>` is the string of that type. If the core type is a vector or a structure (including named types and packed structures), that core type element is put inside `<type>`.

```xml
<!-- [3 x <4 x float>] -->
<array>
  <len_info>
    <len>3</len>
  </len_info>
  <type>
    <vector>
      <len>4</len>
      <type>float</type>
    </vector>
  </type>
</array>
```

The operand of the number of elements of `alloca` is added at the head of `<len_info>` as the outermost dimension (section 10.3). The operand of the number of elements is written with a type, so that type is put in the `type` attribute of `<len>`.

When the number of elements is not an integer literal, `dynamic="true"` is attached to that `<len>`. It is information of each dimension, so it is an attribute of `<len>`, not of `<len_info>`.

```xml
<!-- alloca [3 x i32], i32 %n -->
<array>
  <len_info>
    <len type="i32" dynamic="true">%n</len>
    <len>3</len>
  </len_info>
  <type>i32</type>
</array>
```

A `<len>` without attributes is an integer literal. The `N` of an array type `[N x T]` of LLVM is always an unsigned integer literal [verified in the 18.1 source: `parseArrayVectorType`], so `dynamic="true"` appears only on the outermost dimension that comes from the operand of the number of elements of `alloca`.

An integer literal, whether written in decimal or in hexadecimal (`u0x10`), is put into `<len>` as written (section 18.6).

The operand of the number of elements of `alloca` is a value like the other operands. The IR parser of LLVM 18.1 reads the number of elements with `parseTypeAndValue` and checks only that it is of integer type [verified in the 18.1 source: `element count must have integer type` in `parseAlloc`], so a constant expression can be written too. When the number of elements is a constant expression, the content of `<len>` is described by the rules of section 9.5, and the element of the constant expression is put there. An `alloca` whose number of elements is not a `ConstantInt` is treated the same as an alloca whose size is decided at run time [verified in the 18.1 source: `AllocaInst::isStaticAlloca` returns false if the number of elements is not a `ConstantInt`], so `dynamic="true"` is attached.

```xml
<!-- %0 = alloca i8, i64 ptrtoint (ptr @d to i64), align 16 -->
<alloca>
  <output>%0</output>
  <array>
    <len_info>
      <len type="i64" dynamic="true">
        <ptrtoint>
          <type>ptr</type>
          <input>@d</input>
          <to>
            <type>i64</type>
          </to>
        </ptrtoint>
      </len>
    </len_info>
    <type>i8</type>
  </array>
  <align>16</align>
  <metadata/>
</alloca>
```

### 7.3 Scalars

A scalar type is put inside `<type>` as the string of the type name. This is the same inside `<var>`, in the element type of arrays and vectors (sections 7.2 and 7.4), and in the `<type>` of the operands of instructions (section 7.10).

As a core type element, `<var>` is put, with `<type>` inside it. There are no dimensions, so `<len_info>` is not output.

```xml
<!-- double -->
<var><type>double</type></var>
```

`<var>` appears in positions where a core type element is expected. The members of a structure are also positions of core type elements, so a scalar member is wrapped in `<var>`.

A target extension type `target("name", ...)` is put in the position of `<type>` like a scalar type, but is expressed not as a string but by putting `<target_ext>` inside `<type>`. The LangRef of LLVM 18.1.3 explains the target extension type as one of the Single Value Types, and says that it has a name and optional type parameters and integer parameters, with the type parameters before the integer parameters [verified in official documentation: LLVM 18.1.3 LangRef (Target Extension Type)]. The IR printer of LLVM 18.1 writes a target extension type as `target("name"` followed by the type parameters and the integer parameters separated by `, ` and closed with `)` [verified in the 18.1 source: `Type::TargetExtTyID` in `TypePrinting::print`].

Inside `<target_ext>` the following elements are put in this order.

| Element | Content |
|---|---|
| `<name>` | The name, put in without its quotes (as for `section` and so on of section 6.3) |
| `<type_params>` | The type parameters. One core type element for each parameter, in the order written. Not output if there are no type parameters |
| `<int_params>` | The integer parameters. Each is put in an `<int>`, in the order written. Not output if there are no integer parameters |

Any type can be written as a type parameter [verified in the 18.1 source: `parseTargetExtType` reads a type parameter with `parseType(TypeParam, /*AllowVoid=*/true)`]. The type parameters are expressed with core type elements, so the rules for address spaces (this section), arrays (section 7.2) and named types (section 5.5) apply as they are. `void` becomes `<var><type>void</type></var>`.

One whose name is not a string in quotes, one with a type parameter after an integer parameter, and one with a parameter that can be read neither as a type nor as an unsigned integer are not accepted by the IR parser of LLVM 18.1 [verified in the 18.1 source: `parseTargetExtType` reads the name with `parseStringConstant`, gives the error `expected uint32 param` when a type comes after an integer parameter, and reads the other parameters with `parseType`]. This specification treats them as invalid input, and the converter aborts the conversion with an error (section 18.5). For example, when a type parameter is a named type, the IR printer of LLVM 18.1 writes it in the form of a type definition, as in `target("x", %struct.S = type { i32 })`, but the IR parser of LLVM 18.1 does not accept this output [verified with Clang 18.1.3: passing the output of a round trip through `llvm-as` and `llvm-dis` to `llvm-as` gives the error `expected ')' in target extension type`], so it is invalid input.

```xml
<!-- target("spirv.Image", i8, 1) -->
<var>
  <type>
    <target_ext>
      <name>spirv.Image</name>
      <type_params>
        <var><type>i8</type></var>
      </type_params>
      <int_params>
        <int>1</int>
      </int_params>
    </target_ext>
  </type>
</var>

<!-- target("x", ptr addrspace(1), 3, 7) -->
<var>
  <type>
    <target_ext>
      <name>x</name>
      <type_params>
        <var>
          <type>ptr</type>
          <addrspace>1</addrspace>
        </var>
      </type_params>
      <int_params>
        <int>3</int>
        <int>7</int>
      </int_params>
    </target_ext>
  </type>
</var>
```

Only pointer types have an address space. The LangRef of LLVM 18.1.3 explains the address space as an attribute that pointer types have [verified in official documentation: LLVM 18.1.3 LangRef (Pointer Type)]. The IR parser of LLVM 18.1 also reads `addrspace` inside a type only after `ptr` and inside the typed pointers described below [verified in the 18.1 source: `Type ::= ptr ('addrspace' '(' uint32 ')')?` and `Type ::= Type 'addrspace' '(' uint32 ')' '*'` in `parseType`]. For a pointer type of an address space other than 0, `ptr addrspace(N)`, `ptr` is put into `<type>` and `<addrspace>` holding N is put just after it. This is the same in every position where a pointer type goes into `<type>` (inside `<var>`, the element type of an array, the element type of a vector, the `<type>` of section 7.10 and so on). No `<addrspace>` is attached to a `ptr` of address space 0. The IR printer of LLVM 18.1 writes a pointer type of address space 0 as just `ptr`, and the others as `ptr addrspace(N)` [verified in the 18.1 source: `TypePrinting::print` adds ` addrspace(N)` only when `if (unsigned AddressSpace = PTy->getAddressSpace())`].

```xml
<!-- ptr addrspace(1) -->
<var>
  <type>ptr</type>
  <addrspace>1</addrspace>
</var>
```

**Typed pointers** (pointer types that write the type pointed to, such as `i8*`, `[4 x i32]*` and `%T addrspace(1)*`) are not part of the IR of LLVM 18.1. The LangRef of LLVM 18.1.3 explains typed pointers as the way of writing pointer types before LLVM 15 [verified in official documentation: "Prior to LLVM 15, pointer types also specified a pointee type, such as `i8*` …" in LLVM 18.1.3 LangRef (Pointer Type)]. The IR parser of LLVM 18.1 accepts them for old files and reads them as `ptr` [verified in the 18.1 source: `parseType` reads `Type '*'` with `PointerType::getUnqual`], but this specification targets only the IR of LLVM 18.1, so it treats typed pointers as invalid input, and the converter aborts the conversion with an error (section 18.5). In the IR of LLVM 18.1, the only `*` outside strings and comments is the `*` of typed pointers [verified in the 18.1 source: `LLLexer.cpp` makes `*` the token `lltok::star`, and the only place where `LLParser.cpp` accepts it is the typed pointer part of `parseType` (`ptr*` is an error)]. So the converter gives an error for input that has a `*` outside strings and comments.

### 7.4 Vectors

`<len>` and `<type>` are put directly inside `<vector>`. The element type of a vector of LLVM is an integer, floating-point or pointer type [verified in official documentation: LLVM 18.1.3 LangRef (Vector Type)], so it never nests further than this form. Unlike an array, `<len_info>` is not used.

```xml
<!-- <4 x float> -->
<vector>
  <len>4</len>
  <type>float</type>
</vector>
```

The number of elements of a scalable vector `<vscale x N x T>` is not N itself but N × vscale, where vscale is a positive integer unknown at compile time that has the same value for all scalable vectors at run time [verified in official documentation: LLVM 18.1.3 LangRef (Vector Type)]. For a scalable vector, `vscale="true"` is attached to `<len>` [verified in the 18.1 source: `parseArrayVectorType` accepts `vscale x`]. Like `dynamic="true"` (section 7.2), it is an attribute that says "the content of `<len>` is not the number of elements as it is".

```xml
<!-- <vscale x 4 x i32> -->
<vector>
  <len vscale="true">4</len>
  <type>i32</type>
</vector>
```

A `<vector>` with a `<len>` without attributes is of fixed length.

When the element type is `ptr addrspace(N)`, `<addrspace>` is put just after `<type>` by the rules of section 7.3.

```xml
<!-- <2 x ptr addrspace(3)> -->
<vector>
  <len>2</len>
  <type>ptr</type>
  <addrspace>3</addrspace>
</vector>
```

### 7.5 Structures

Inside `<structure>` the descriptions of the fields are put in a row. One direct child element of `<structure>` corresponds to one member, so there is no element that wraps a member. Each member is described by applying the rules of this chapter recursively. A scalar member is expressed with `<var>`, as in section 7.3.

```xml
<!-- { [8 x i32], [8 x i32] } -->
<structure>
  <array>
    <len_info><len>8</len></len_info>
    <type>i32</type>
  </array>
  <array>
    <len_info><len>8</len></len_info>
    <type>i32</type>
  </array>
</structure>
```

```xml
<!-- { [8 x i32], <4 x float>, double } -->
<structure>
  <array>
    <len_info><len>8</len></len_info>
    <type>i32</type>
  </array>
  <vector>
    <len>4</len>
    <type>float</type>
  </vector>
  <var><type>double</type></var>
</structure>
```

When a structure contains a structure, it nests in the same way.

```xml
<!-- { { i32, i8 }, [2 x [3 x i16]] } -->
<structure>
  <structure>
    <var><type>i32</type></var>
    <var><type>i8</type></var>
  </structure>
  <array>
    <len_info><len>2</len><len>3</len></len_info>
    <type>i16</type>
  </array>
</structure>
```

### 7.6 Placement of initializers

An **initializer** is the initial value of a global variable, written after the type in the definition of that global variable. For example, `5` of `@g = global i32 5` and `[i32 1, i32 2]` of `@a = global [2 x i32] [i32 1, i32 2]` are initializers.

Only the definition of a global variable has an initializer. The LangRef of LLVM 18.1.3 says that the definition of a global variable must be initialized, and that a declaration of a global variable in another translation unit has no initializer [verified in official documentation: LLVM 18.1.3 LangRef (Global Variables)]. So a declaration such as `@e = external global i32` has no initializer. Functions, aliases and ifuncs have no initializer either (the `<aliasee>` of an alias and the `<resolver>` of an ifunc are not initializers; chapter 11).

The initializer is put **inside** the core type element that expresses the type of the global variable. For a scalar, it is put as `<value>` inside `<var>`. An aggregate constant such as an array is divided into its elements, which are listed inside `<value_info>` (section 11.1).

```xml
<!-- @g = global i32 5 -->
<var>
  <type>i32</type>
  <value>5</value>
</var>

<!-- @e = external global i32 (a declaration, so there is no initializer) -->
<var>
  <type>i32</type>
</var>
```

An aggregate constant (a constant of an array, a structure or a vector) written as an operand of an instruction or as the `prefix` / `prologue` of a function (section 6.3) is not an initializer, but its values are put inside core type elements in the same form (section 9.5).

The aggregate constants without elements, `[]`, `{}` and `<{}>`, give the same XML as the form that the IR printer of LLVM 18.1 writes. The IR printer writes a constant of an array without elements as `undef`, and a constant of a structure without members as `zeroinitializer` [verified with Clang 18.1.3: passing `[0 x i32] []`, `{} {}` and `<{}> <{}>` through `llvm-as` and `llvm-dis` gives `[0 x i32] undef`, `{} zeroinitializer` and `<{}> zeroinitializer` respectively]. So `[]` gives the same XML as when `undef` is written, and `{}` and `<{}>` the same as `zeroinitializer`.

For a vector constant `<T a, T b, ...>`, `<value_info>` is put inside `<vector>`, and inside it the core type elements for the elements are listed with their values. It is the same form as the innermost level of an array (section 11.1).

```xml
<!-- @v = global <2 x i32> <i32 7, i32 8> -->
<vector>
  <len>2</len>
  <type>i32</type>
  <value_info>
    <var>
      <type>i32</type>
      <value>7</value>
    </var>
    <var>
      <type>i32</type>
      <value>8</value>
    </var>
  </value_info>
</vector>
```

A **constant expression** is an expression that performs on constants the same operation as an instruction, such as `ptrtoint (ptr @g to i64)` and `getelementptr inbounds ([4 x i32], ptr @a, i64 0, i64 1)`. It can be written as a constant in a position where a value is written. The LangRef of LLVM 18.1.3 says that constant expressions allow expressions involving other constants to be used as constants, and that they may involve operations without side effects [verified in official documentation: LLVM 18.1.3 LangRef (Constant Expressions)].

When the value of an initializer or of an element of an aggregate constant is a constant expression, the element of the constant expression, whose element name is the opcode of the operation, is put inside `<value>`. The element of a constant expression has the same child elements as the instruction of the same name, but has no result and so no `<output>` (section 9.5).

```xml
<!-- @p = global i64 ptrtoint (ptr @g to i64) -->
<var>
  <type>i64</type>
  <value>
    <ptrtoint>
      <type>ptr</type>
      <input>@g</input>
      <to>
        <type>i64</type>
      </to>
    </ptrtoint>
  </value>
</var>
```

### 7.7 Where it applies

Types are described with core type elements in the following places.

| Element | The type concerned |
|---|---|
| `<alloca>` | The allocated type |
| `<getelementptr>` | source element type |
| `<load>` | The type of the value read |
| `<store>` | The type of the value written |
| `<global>` | The type of the global variable (for `alias`, by the rules of chapter 11) |

All of these are positions that express the shape of an object in memory, and a core type element is put directly. The other positions, which express a type with an element such as `<type>`, are described by the rules of section 7.10.

The inside of `<members>` of a type definition `<ident_struct>` is also described with the same core type elements (chapter 5). When a named type appears as a member too, it stays as the type name, `<structure><type>…</type></structure>`.

### 7.8 Conversion examples

The following shows the correspondence between the type given to `alloca` and the description generated from it. All are results of conversion according to this specification.

**Scalar** — `alloca double`

The whole type is a scalar, so there is a `<var>`. There is no `<len_info>`.

```xml
<var>
  <type>double</type>
</var>
```

**One-dimensional array** — `alloca [64 x double]`

One dimension is recorded, so it becomes `<array>`. The scalar inside is only `<type>`, without `<var>`.

```xml
<array>
  <len_info>
    <len>64</len>
  </len_info>
  <type>double</type>
</array>
```

**Multi-dimensional array** — `alloca [10 x [10 x [6 x double]]]`

The dimensions are not multiplied together and are listed in one `<len_info>` in order from the outermost.

```xml
<array>
  <len_info>
    <len>10</len>
    <len>10</len>
    <len>6</len>
  </len_info>
  <type>double</type>
</array>
```

**Named type** — `alloca %class.bm1` (`%class.bm1 = type { [64 x double] }`)

A named type is not expanded into its definition, and the type name is kept (section 5.5). The same holds for a structure with only one field.

```xml
<structure>
  <type>%class.bm1</type>
</structure>
```

**Array of a named type** — `alloca [2 x %struct.P]`

```xml
<array>
  <len_info>
    <len>2</len>
  </len_info>
  <type>
    <structure>
      <type>%struct.P</type>
    </structure>
  </type>
</array>
```

**Vector** — `alloca <4 x float>`

`<len_info>` is not used, and `<len>` and `<type>` are put directly in `<vector>`.

```xml
<vector>
  <len>4</len>
  <type>float</type>
</vector>
```

**Scalable vector** — `alloca <vscale x 4 x i32>`

`vscale="true"` is attached to `<len>`. It is told apart from the fixed-length `<4 x i32>` by whether this attribute is present.

```xml
<vector>
  <len vscale="true">4</len>
  <type>i32</type>
</vector>
```

**Array of vectors** — `alloca [3 x <4 x float>]`

The dimension of the array goes on the `<array>` side, and the number of elements of the vector on the `<vector>` side. Since the two are in separate elements, which of 3 and 4 is the dimension of the array can be told.

```xml
<array>
  <len_info>
    <len>3</len>
  </len_info>
  <type>
    <vector>
      <len>4</len>
      <type>float</type>
    </vector>
  </type>
</array>
```

**Unnamed structure** — `alloca { [8 x i32], [8 x i32] }`

The members are listed inside `<structure>`. One direct child element is one member.

```xml
<structure>
  <array>
    <len_info>
      <len>8</len>
    </len_info>
    <type>i32</type>
  </array>
  <array>
    <len_info>
      <len>8</len>
    </len_info>
    <type>i32</type>
  </array>
</structure>
```

**Unnamed packed structure** — `alloca <{ i8, i32 }>`

The members are listed inside `<packed_structure>`. A place that refers to a named packed structure (`%struct.Pk = type <{ i8, i32 }>`) becomes `<packed_structure><type>%struct.Pk</type></packed_structure>`.

```xml
<packed_structure>
  <var><type>i8</type></var>
  <var><type>i32</type></var>
</packed_structure>
```

**Mixed structure** — `alloca { [8 x i32], <4 x float>, double }`

The shape may differ from member to member. The third member is a scalar, so it is expressed with `<var>`. This contrasts with the `i32` inside `<array>`, which gets no `<var>`.

```xml
<structure>
  <array>
    <len_info>
      <len>8</len>
    </len_info>
    <type>i32</type>
  </array>
  <vector>
    <len>4</len>
    <type>float</type>
  </vector>
  <var><type>double</type></var>
</structure>
```

**Nested structure** — `alloca { { i32, i8 }, [2 x [3 x i16]] }`

If a member is a structure, `<structure>` nests.

```xml
<structure>
  <structure>
    <var><type>i32</type></var>
    <var><type>i8</type></var>
  </structure>
  <array>
    <len_info>
      <len>2</len>
      <len>3</len>
    </len_info>
    <type>i16</type>
  </array>
</structure>
```

**With an operand of the number of elements** — `alloca i32, i32 4`

The number of elements is treated as the outermost dimension, so it becomes an array. This contrasts with `alloca i32` without a number of elements, which becomes `<var>`. The type of the number of elements goes into the `type` attribute.

```xml
<array>
  <len_info>
    <len type="i32">4</len>
  </len_info>
  <type>i32</type>
</array>
```

**When the number of elements is not a constant** — `alloca double, i32 %n`

The form is the same; the content of `<len>` is a reference to a register, and `dynamic="true"` is attached.

```xml
<array>
  <len_info>
    <len type="i32" dynamic="true">%n</len>
  </len_info>
  <type>double</type>
</array>
```

If the allocated type itself is an array, dynamic and static dimensions are mixed. Since it is an attribute, which dimension it applies to is unambiguous.

```xml
<!-- alloca [3 x i32], i32 %n -->
<array>
  <len_info>
    <len type="i32" dynamic="true">%n</len>
    <len>3</len>
  </len_info>
  <type>i32</type>
</array>
```

### 7.9 Summary table

| IR type | Core type element | `<len_info>` |
|---|---|---|
| `double` | `<var>` | none |
| `[64 x double]` | `<array>` → `<type>double</type>` | `64` |
| `[10 x [10 x [6 x double]]]` | `<array>` → `<type>double</type>` | `10 10 6` |
| `{ [64 x double] }` | `<structure>` → `<array>` | `64` in the member |
| `<{ i8, i32 }>` | `<packed_structure>` → `<var>` × 2 | none |
| `%struct.Pk` (the type name of a packed structure) | `<packed_structure>` → `<type>%struct.Pk</type>` | none |
| `%class.bm1` | `<structure>` → `<type>%class.bm1</type>` | none |
| `[2 x %struct.P]` | `<array>` → `<type>` → `<structure>` → `<type>%struct.P</type>` | `2` |
| `<4 x float>` | `<vector>` | none (it has `<len>4</len>` directly) |
| `<vscale x 4 x i32>` | `<vector>` | none (it has `<len vscale="true">4</len>` directly) |
| `[3 x <4 x float>]` | `<array>` → `<type>` → `<vector>` | `3` |
| `{ [8 x i32], [8 x i32] }` | `<structure>` → `<array>` × 2 | `8` in each member |
| `{ [8 x i32], <4 x float>, double }` | `<structure>` → `<array>` `<vector>` `<var>` | `8` in the first member only |
| `{ { i32, i8 }, [2 x [3 x i16]] }` | `<structure>` → `<structure>` `<array>` | `2 3` in the second member |
| `alloca i32, i32 4` | `<array>` → `<type>i32</type>` | `4` (`type="i32"`) |
| `alloca [3 x i32], i32 4` | `<array>` → `<type>i32</type>` | `4` (`type="i32"`), `3` |
| `alloca double, i32 %n` | `<array>` → `<type>double</type>` | `%n` (`type="i32"`, `dynamic="true"`) |
| `alloca [3 x i32], i32 %n` | `<array>` → `<type>i32</type>` | `%n` (`type="i32"`, `dynamic="true"`), `3` |

### 7.10 The positions of types such as `<type>`

Except in the places listed in the table of section 7.7, a type is described inside a `<type>` element. This covers the `<type>` of arithmetic instructions and casts, the `<type>` of comparisons, `phi`, `select` and terminator instructions, the `<type>` of the return value and the parameters of a function, the `<type>` of the return value of a call, the `<type>` of operands, the type of `landingpad`, and the types of constants such as `prologue`.

The content of `<type>` is written as follows according to the shape of the type. It is the same rule as for the element type of `<array>` (section 7.2).

| Type | Content of `<type>` |
|---|---|
| Scalar | The string of the type (`<type>i32</type>`) |
| `ptr addrspace(N)` | `<type>ptr</type>`, with `<addrspace>N</addrspace>` put just after it (section 7.3) |
| Array | `<array>` (section 7.2) |
| Vector | `<vector>` (section 7.4) |
| Named type, unnamed structure | `<structure>` (sections 7.5 and 5.5) |
| Packed structure | `<packed_structure>` |

```xml
<!-- the <type> of  %e = extractvalue { i32, i8 } %agg, 0 -->
<type>
  <structure>
    <var><type>i32</type></var>
    <var><type>i8</type></var>
  </structure>
</type>

<!-- the <type> of  %q = addrspacecast ptr addrspace(1) %p to ptr -->
<type>ptr</type>
<addrspace>1</addrspace>
```

A position that expresses a type with an element name other than `<type>` also has a `<type>` put inside that element, described by the same rules. The destination of a cast, `<to>` (section 10.2), and the result type of `va_arg`, `<result_type>` (section 10.17), are such positions.

```xml
<!-- ... to ptr addrspace(3) -->
<to>
  <type>ptr</type>
  <addrspace>3</addrspace>
</to>
```

For the explicit function type of a call, `(ptr, ...)`, an `<arg>` for each parameter type and `<vararg/>` for a variable argument list are listed in the `<args>` inside `<func_type>` (section 10.7). The type of each `<arg>` is also described by the rules of this section.

---

## 8. Basic blocks

`<block>` elements come directly under `<define>`.

```xml
<block>
  <label>
    <name>then</name>
  </label>
  <comment> preds = %2</comment>
  <body>
    ...instructions...
  </body>
</block>
```

`<label>` is always present. For the implicit entry block without a label it is empty, `<label/>`.

The definition of a function consists of `{`, one or more basic blocks, and `}`, and each basic block ends with a terminator instruction (`ret` `br` `switch` and so on, chapter 10). A `uselistorder` inside a function (section 6.5) is placed after the terminator instruction of the last basic block. The LangRef defines that the definition of a function contains a list of basic blocks, that each basic block ends with a terminator instruction, and that `uselistorder` must appear after the terminator instruction of the last basic block [verified in official documentation: LLVM 18.1.3 LangRef (Functions, Terminator Instructions, Use-list Order Directives)]. The IR parser of LLVM 18.1 is the same [verified in the 18.1 source: `parseFunctionBody` requires one or more blocks (`function body requires at least one basic block`), and after reading the blocks reads only `uselistorder` up to `}` (`expected uselistorder directive`). `parseBasicBlock` reads instructions up to a terminator instruction (`expected instruction opcode`). If the end of the file is reached, `found end of file when expecting more instructions`]. The following forms are invalid input, and the conversion is aborted (section 18.5).

- A block that does not end with a terminator instruction (a label line before the terminator instruction, or a last block that does not end with a terminator instruction)
- A function without a block (no instruction between `define void @f() {` and `}`)
- An instruction or a label after a `uselistorder` inside a function
- A function without `}`

The `; preds = ...` (the list of predecessor blocks) that the IR printer of LLVM 18.1 attaches to a label line is put just after `<label>` as a `<comment>`, like other comments (section 3.1) [verified in the 18.1 source: `printBasicBlock` writes, on the label lines other than that of the entry block, `;` and ` preds = ` followed by the predecessor blocks. If there are no predecessors it writes ` No predecessors!`]. LLVM does not read comments, so this comment has nothing to do with the meaning of the IR, and in a `.ll` written by hand it may disagree with the actual predecessor blocks. The predecessor blocks are found from the destinations of the branch instructions (section 10.8).

A block without a label line, other than the entry block, begins with the instruction after a terminator instruction. The LangRef of LLVM 18.1.3 says that a block with no label name written gets, as an implicit label, the next number from the same sequence of numbers as unnamed values [verified in official documentation: LLVM 18.1.3 LangRef (Functions)]. The IR printer of LLVM 18.1 writes a numbered label such as `2:` for unnamed blocks other than the entry block [verified in the 18.1 source: `printBasicBlock` writes `Slot << ":"` for unnamed blocks other than the entry block]. So this implicit number is put into the `<name>` of a block without a label line. The numbers are counted over unnamed parameters, an entry block without a label, the `%N =` instructions and the instructions that make a value without a name being written (section 9.1), and numbered labels, in order. The XML is the same as for the form that the IR printer writes. The old form `; <label>:N` is treated as a comment (section 3.1).

An instruction over several lines (the table of `switch`, the continuation line `to label ... unwind ...` of `invoke`, the `cleanup` clause of `landingpad` and so on) is joined into one instruction and then converted. That the table of `switch`, what follows `to` of `invoke` and `callbr`, and the clauses of `landingpad` are each written on new lines is [verified in the 18.1 source].

---

## 9. The common structure of instructions

Every instruction element follows this order.

```
<opcode>
  <output/>          the result register (only instructions with a result value; for store the destination, section 10.5)
  <flag/>            nuw / nsw and the other flags (section 9.2; only if written; in the output order of the IR printer)
  ...elements specific to the opcode...
  <syncscope/>       the synchronization scope (only the instructions concerned)
  <seq_cst/>         the atomic ordering (only the instructions concerned)
  <attrs/>           attribute group references (section 9.3)
  <metadata/>        metadata attachments (section 9.4)
</opcode>
```

### 9.1 `<output>`

In principle it is the left-hand side of `%3 = ...`, that is, the register that receives the result of the instruction. For an instruction without a result value, that is, an instruction without the left-hand side `%x =` (`store` [verified in official documentation: LLVM 18.1.3 LangRef (the syntax of `store` says `yields void`)], `ret`, `br` and so on), no `<output>` as a left-hand side is output. A left-hand side cannot be written for an instruction of type `void` [verified in the 18.1 source: `LLParser.cpp` gives the error `instructions returning void cannot have a name`].

When an instruction that makes a value is written without `%x =` (a line with only `add i32 %0, %1` and so on), its result gets the next number of the unnamed values. The IR printer of LLVM 18.1 writes this with the number, as in `%3 = add i32 %0, %1` [verified with Clang 18.1.3: a round trip through `llvm-as` and `llvm-dis` writes a numbered left-hand side], so that number is put into `<output>` (chapter 8).

```xml
<!-- add i32 %0, %1  in the first block of  define i32 @f(i32 %0, i32 %1) {
     the first block, which has no label, is %2, so the result is %3 -->
<add>
  <output>%3</output>
  <type>i32</type>
  <input1>%0</input1>
  <input2>%1</input2>
  <metadata/>
</add>
```

The "result value" here is the result of the instruction itself, which is different from the return value of the function. `ret i32 %8` returns `%8` to the caller, but has no result as an instruction, so no `<output>` is output.

However, `store` is an exception. `store` has no result value; instead, the destination in memory (the pointer to store to) is put into `<output>` (section 10.5). `store` is the only instruction that uses `<output>` with a meaning other than the left-hand side.

### 9.2 `<flag>` and the other flags

The flags of **optimization information** attached to an instruction are output as empty elements that are children of `<flag>`. The optimization information is the flags that the IR printer of LLVM 18.1 writes together in one function, that is, the fast-math flags (`fast` `reassoc` `nnan` `ninf` `nsz` `arcp` `contract` `afn`), `nuw` `nsw`, `exact`, `disjoint`, `inbounds` and `nneg` [verified in the 18.1 source: `WriteOptimizationInfo` of `AsmWriter.cpp`]. They are marks that express assumptions of the operation, and of them the fast-math flags `nnan` `ninf`, and `nuw` `nsw` `exact` `disjoint` `inbounds` `nneg`, are treated as flags that leave the IR correct when removed [verified in the 18.1 source: `dropPoisonGeneratingFlags` of `Instruction.cpp`].

```xml
<!-- %7 = add nuw nsw i32 %5, 1 -->
<add>
  <output>%7</output>
  <flag>
    <nuw/>
    <nsw/>
  </flag>
  <type>i32</type>
  ...
```

- `<flag>` is output only when flags of optimization information are written. If there is none, `<flag>` itself is not output (the empty element `<flag/>` is not output)
- The inside of `<flag>` is fixed to the output order of the IR printer, whatever the order written in the IR. That is, the fast-math flags are put first in the order `reassoc` `nnan` `ninf` `nsz` `arcp` `contract` `afn`, followed, for `getelementptr`, by `inbounds` (or `nusw`) and then `nuw`, and for the other instructions by `nuw` `nsw` `exact` `disjoint` `nneg` `samesign` in this order [verified in the 18.1 source: `WriteOptimizationInfo`, and `FastMathFlags::print` of `Operator.cpp`]
- If all seven fast-math flags are written, they become one `<fast/>`, as in the IR printer. `fast` means that all seven are set, and the IR printer writes only `fast` when all seven are present [verified in the 18.1 source: `FastMathFlags::print` writes ` fast` when `all()`] [verified with Clang 18.1.3: passing `fadd nnan ninf nsz arcp contract afn reassoc` through `llvm-as` and `llvm-dis` gives `fadd fast`, and `fadd afn nnan` gives `fadd nnan afn`]

The instructions that can take the flags are as follows.

| Flag | Instructions |
|---|---|
| The fast-math flags | `fneg` `fadd` `fsub` `fmul` `fdiv` `frem` `fcmp` `phi` `select` `call` [verified in the 18.1 source: `FPMathOperator::classof` of `Operator.h`] |
| `nuw` `nsw` | `add` `sub` `mul` `shl` [verified in the 18.1 source: these are the only instructions for which the IR parser accepts `nuw` / `nsw`] |
| `exact` | `udiv` `sdiv` `lshr` `ashr` |
| `disjoint` | `or` |
| `inbounds` | `getelementptr` |
| `nneg` | `zext` |

`nuw` / `nsw` of `trunc`, `nuw` and `nusw` of `getelementptr`, and `samesign` of `icmp` are **provisional definitions** for syntax introduced in versions later than LLVM 18.1 (section 1.1). They too are optimization information and are put into `<flag>` in the same way. The order is that of the IR printer of the version in which they were introduced. `WriteOptimizationInfo` of LLVM 19.1.0 and 20.1.0 writes, for `getelementptr`, either `inbounds` or `nusw` and then `nuw`; for `trunc`, `nuw` `nsw` in this order; and for `icmp`, `samesign` [verified in official documentation: `llvm/lib/IR/AsmWriter.cpp` of the tags `llvmorg-19.1.0` and `llvmorg-20.1.0` of `llvm/llvm-project` on GitHub]. `inbounds` includes `nusw` [verified in official documentation: `llvm/include/llvm/IR/GEPNoWrapFlags.h` of the tag `llvmorg-20.1.0` of `llvm/llvm-project` on GitHub. `inBounds()` is `InBoundsFlag | NUSWFlag`], so if both are written, only `<inbounds/>` is put, as in the IR printer. `getelementptr` does not take `nsw`. In the IR of LLVM 18.1 these are not written.

`volatile`, `atomic`, `weak` (`cmpxchg`), `tail` `musttail` `notail`, `inalloca` and `swifterror` are words that express the kind or nature of an instruction, and are not optimization information. The IR printer also writes them not in `WriteOptimizationInfo` but in the processing for each instruction [verified in the 18.1 source]. They are not wrapped in `<flag>`, and each is output as an empty element of the same name [verified in the 18.1 source: all the words listed are keywords of `LLLexer.cpp`].

The flags are put just after `<output>`, in the output order of the IR printer. The IR printer writes `tail` `musttail` `notail` before the opcode, `atomic` `weak` `volatile` just after the opcode, then the optimization information, and writes `inalloca` `swifterror` before the allocated type [verified in the 18.1 source: `printInstruction` of `AsmWriter.cpp`]. So after `<output>` come the call prefix, `atomic` `weak` `volatile`, `<flag>`, and the other flags, in this order.

```xml
<!-- %b = getelementptr inbounds nuw i32, ptr %p, i64 1 -->
<getelementptr>
  <output>%b</output>
  <flag>
    <inbounds/>
    <nuw/>
  </flag>
  <var>
    <type>i32</type>
  </var>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices>
    <index>
      <type>i64</type>
      <value>1</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>

<!-- %r = tail call fast float @g(float %x) -->
<call>
  <output>%r</output>
  <tail/>
  <flag>
    <fast/>
  </flag>
  <type>float</type>
  ...
</call>
```

### 9.3 `<attrs>`

It holds the references to attribute groups such as `#0`.

```xml
<attrs>
  <attribute>#3</attribute>
</attrs>
```

Only the syntactic positions that go through `LLParser::parseFnAttributeValuePairs` of LLVM, that is, the places where the grammar allows `#N` to be written, have `<attrs>` [verified in the 18.1 source: the functions in `LLParser.cpp` that call `parseFnAttributeValuePairs` are the six of the table below].

| Place | Caller in LLParser |
|---|---|
| `attributes #N = { ... }` | `parseUnnamedAttrGrp` |
| Definition of a global variable | `parseGlobal` |
| `define` / `declare` | `parseFunctionHeader` |
| `call` | `parseCall` |
| `invoke` | `parseInvoke` |
| `callbr` | `parseCallBr` |

In these places `<attrs/>` is output as an empty element even when there is no reference. For instructions other than the above, such as `add` and `load`, `<attrs>` is not output.

### 9.4 `<metadata>`

It holds the trailing metadata attachments such as `, !dbg !11`. That the metadata attachments of an instruction are written at the end of the instruction separated by `, ` is [verified in the 18.1 source]. It is always output for every instruction, even when its content is empty.

```xml
<metadata>
  <data>
    <name>!dbg</name>
    <value>!11</value>
  </data>
</metadata>
```

`<name>` holds the kind name including `!`, and `<value>` the reference to a metadata node.

The IR parser of LLVM 18.1 also accepts an attachment that writes a node in place instead of a reference (`!prof !{!"branch_weights", i32 1, i32 2}`, `!dbg !DILocation(line: 1, scope: !4)`) [verified in the 18.1 source: `parseMetadataAttachment` calls `parseMDNode`, and `parseMDNode` reads nodes such as `!{...}` and `!DILocation(...)` in place]. The IR printer writes this as a reference `!N` and writes the node on a separate line [verified with Clang 18.1.3: passing it through `llvm-as` and `llvm-dis` gives `!prof !0`]. A node written in place is put into `<value>` as a string. The white space between its tokens is then normalized to the form in which the IR printer writes a node (section 18.6). The metadata attachments of `define` and `declare` (section 6.3) and of global variables (chapter 11) are the same.

### 9.5 Describing values

The content of an element that holds the value of an operand (`<value>`, `<input>`, `<input1>`, `<ptr>`, `<func_name>` and so on) is written as follows according to the form of the value.

| Value | Content |
|---|---|
| A constant of a structure, array or vector (`{ ... }` `<{ ... }>` `[ ... ]` `< ... >`) | The core type element of the type of the value, with the values put inside it in the same form as the initializer of a global variable (section 7.6, chapter 11, section 11.1) |
| A constant expression | The element of the instruction of the same name (see below) |
| Anything else | The string as written |

`zeroinitializer`, `undef`, `poison` and `c"..."` fall under "anything else" even for values of structure or array type, and are put in as strings.

```xml
<!-- the argument of  call void @g({ i32, i8 } { i32 1, i8 2 }) -->
<arg>
  <type>
    <structure>
      <var><type>i32</type></var>
      <var><type>i8</type></var>
    </structure>
  </type>
  <value>
    <structure>
      <var><type>i32</type><value>1</value></var>
      <var><type>i8</type><value>2</value></var>
    </structure>
  </value>
</arg>
```

```xml
<!-- the <input1> of  %v = add <2 x i32> <i32 1, i32 2>, %w -->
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

A constant of a structure is matched against the type of the structure, like the initializer of a global variable, and it is an error if they do not match (chapter 11, section 18.5).

A **constant expression** becomes an element with the same child elements as the instruction of the same name. However, it has no result, so no `<output>` is output. What the IR parser of LLVM 18.1.3 accepts as constant expressions is `getelementptr` `trunc` `bitcast` `addrspacecast` `inttoptr` `ptrtoint` `icmp` `fcmp` `add` `sub` `mul` `shl` `xor` `extractelement` `insertelement` `shufflevector` [verified in the 18.1 source: `parseValID`. The other instruction names give the error `... constexprs are no longer supported`].

```xml
<!-- the <ptr> of  %a = load i32, ptr getelementptr inbounds ([4 x i32], ptr @g, i64 0, i64 1), align 4 -->
<ptr>
  <getelementptr>
    <flag>
      <inbounds/>
    </flag>
    <array>
      <len_info><len>4</len></len_info>
      <type>i32</type>
    </array>
    <input>
      <ptr>@g</ptr>
    </input>
    <indices>
      <index><type>i64</type><value>0</value></index>
      <index><type>i64</type><value>1</value></index>
    </indices>
  </getelementptr>
</ptr>

<!-- the initializer of  @pi = global i64 ptrtoint (ptr @g to i64) -->
<value>
  <ptrtoint>
    <type>ptr</type>
    <input>@g</input>
    <to>
      <type>i64</type>
    </to>
  </ptrtoint>
</value>
```

The format of a constant expression differs from that of an instruction in the following points, which are handled as follows.

- The operands are enclosed in `( )`. The parentheses are not output
- `icmp` `fcmp` and the binary operations (`add` `sub` `mul` `shl` `xor`) write each of the two operands with its type [verified in the 18.1 source: both are read twice with `parseGlobalTypeAndValue`]. The IR parser of LLVM 18.1.3 gives an error if the two types are not the same [verified in the 18.1 source: `compare operands must have the same type`, `operands of constexpr must have same type`]. So, as for the instruction, the type is written only once in `<type>`, and `<input1>` `<input2>` hold only the values. If the types differ, it is invalid input and the conversion is aborted with an error (section 18.5)
- An index of `getelementptr` may have `inrange` [verified in the 18.1 source: `parseGlobalValueVector` accepts `inrange` before an index, and `AsmWriter.cpp` writes `inrange `]. `inrange` is put as an empty element `<inrange/>` at the head of the `<index>` of that index

If an operand of a constant expression is a constant expression, it nests by the same rules.

For the **constants with a keyword**, `blockaddress`, `dso_local_equivalent`, `no_cfi` and `splat`, an element of the same name as the keyword is put inside `<value>` and the like.

| Constant | Format in LLVM 18.1.3 | XML |
|---|---|---|
| `blockaddress` | `blockaddress(@function, %block)` | `<func_name>` and `<block_ref>` inside `<blockaddress>` |
| `dso_local_equivalent` | `dso_local_equivalent @name` | `<func_name>` inside `<dso_local_equivalent>` |
| `no_cfi` | `no_cfi @name` | `<name>` inside `<no_cfi>` |
| `splat` | `splat (type value)` | Inside `<splat>`, the core type element of the type with the value inside it |

The formats are [verified in the 18.1 source: parsed in `parseValID`, written in `WriteConstantInternal`]. The first argument of `blockaddress` must be a function name and the second a basic block name [verified in the 18.1 source: `expected function name in blockaddress`, `expected basic block name in blockaddress`]. The reference to a basic block is `<block_ref>`, as in `uselistorder_bb` (section 6.5). The object of `dso_local_equivalent` is limited to a function, an alias to a function, or an ifunc [verified in the 18.1 source: `expected a function, alias to function, or ifunc in dso_local_equivalent`], so it is `<func_name>`, and the object of `no_cfi` is the name of a global value [verified in the 18.1 source: `expected global value name in no_cfi`], so it is `<name>`, the same as in `<global>`.

`splat` is described in the LangRef of LLVM 18.1.3 [verified in official documentation: LLVM 18.1.3 LangRef (Vector constants)], and the IR parser of LLVM 18.1.3 also accepts it, but `AsmWriter.cpp` has no processing that writes `splat` [verified in the 18.1 source]. So it does not appear in the IR that LLVM 18.1 writes, and the conversion of `splat` is a **provisional definition** (section 1.1).

```xml
<!-- the initializer of  @ba = global ptr blockaddress(@f, %bb) -->
<value>
  <blockaddress>
    <func_name>@f</func_name>
    <block_ref>%bb</block_ref>
  </blockaddress>
</value>

<!-- the initializer of  @de = global ptr dso_local_equivalent @f -->
<value>
  <dso_local_equivalent>
    <func_name>@f</func_name>
  </dso_local_equivalent>
</value>

<!-- the initializer of  @nc = global ptr no_cfi @f -->
<value>
  <no_cfi>
    <name>@f</name>
  </no_cfi>
</value>

<!-- the initializer of  @sp = global <4 x i32> splat (i32 1) -->
<value>
  <splat>
    <var>
      <type>i32</type>
      <value>1</value>
    </var>
  </splat>
</value>
```

A **value of type `metadata`** is metadata passed as a value, for example as an argument of a call. `metadata` is a type keyword [verified in the 18.1 source: `TYPEKEYWORD("metadata", Type::getMetadataTy(Context))` in `LLLexer.cpp`], and when the type of an argument of a call is `metadata`, the IR parser reads what follows as metadata passed as a value [verified in the 18.1 source: `parseMetadataAsValue` is called under `if (ArgTy->isMetadataTy())`]. So `<type>` is `<type>metadata</type>` as for the other arguments, and the content of the metadata is written inside `<value>` as follows.

| Content | Format in LLVM 18.1.3 | Content of `<value>` |
|---|---|---|
| A value | With its type, as in `i32 %n` | The core type element of the type of the value, with the value inside it (`<var><type>i32</type><value>%n</value></var>`) |
| `DIExpression` | `!DIExpression(...)` expanded in place | A `<value>` for each argument inside `<DIExpression>` (the same form as the definition of section 14.2) |
| `DIArgList` | `!DIArgList(i32 %a, ...)` expanded in place | An `<arg>` for each argument inside `<DIArgList>` (`<type>` and `<value>`) |
| Other nodes | A reference such as `!3` | The string as written |
| A string | `!"..."` | The string as written |

The formats are [verified in the 18.1 source: `WriteAsOperandInternal` (the Metadata version). `DIExpression` and `DIArgList` are written expanded in place when used as values, and `DIArgList` appears only when passed as a value].

```xml
<!-- call void @llvm.dbg.value(metadata i32 %n, metadata !3, metadata !DIExpression(DW_OP_plus_uconst, 4)), !dbg !4 -->
<call>
  <type>void</type>
  <func_name>@llvm.dbg.value</func_name>
  <args>
    <arg>
      <type>metadata</type>
      <value>
        <var>
          <type>i32</type>
          <value>%n</value>
        </var>
      </value>
    </arg>
    <arg>
      <type>metadata</type>
      <value>!3</value>
    </arg>
    <arg>
      <type>metadata</type>
      <value>
        <DIExpression>
          <value>DW_OP_plus_uconst</value>
          <value>4</value>
        </DIExpression>
      </value>
    </arg>
  </args>
  <attrs/>
  <metadata>
    <data>
      <name>!dbg</name>
      <value>!4</value>
    </data>
  </metadata>
</call>

<!-- the argument  metadata !DIArgList(i32 %a, i32 %b) -->
<arg>
  <type>metadata</type>
  <value>
    <DIArgList>
      <arg>
        <type>i32</type>
        <value>%a</value>
      </arg>
      <arg>
        <type>i32</type>
        <value>%b</value>
      </arg>
    </DIArgList>
  </value>
</arg>
```

---

## 10. Definitions for each instruction

The XML of the examples below shows results of conversion according to this specification, including the common elements of chapter 9 such as `<flag>` `<attrs>` `<metadata>`. `...` marks an omission.

### 10.1 Binary operations

Covered: `add` `fadd` `sub` `fsub` `mul` `fmul` `udiv` `sdiv` `fdiv` `urem` `srem` `frem` `shl` `lshr` `ashr` `and` `or` `xor` [verified in the 18.1 source]

```xml
<!-- %7 = add nsw i32 %1, 1 -->
<add>
  <output>%7</output>
  <flag>
    <nsw/>
  </flag>
  <type>i32</type>
  <input1>%1</input1>
  <input2>1</input2>
  <metadata/>
</add>
```

The two operands share a type, so `<input1>` `<input2>` hold only the values [verified in the 18.1 source: `AsmWriter.cpp` writes the type only once when the types of the operands are all the same].

`fneg` is unary [verified in the 18.1 source: it is parsed in `parseUnaryOp`] and has `<output>` `<type>` `<input>`.

### 10.2 Casts

Covered: `trunc` `zext` `sext` `fptrunc` `fpext` `fptoui` `fptosi` `uitofp` `sitofp` `ptrtoint` `inttoptr` `bitcast` `addrspacecast` `ptrtoaddr` (except `ptrtoaddr`, [verified in the 18.1 source])

Of these, `ptrtoaddr` is a **provisional definition** for an instruction introduced in a version later than LLVM 18.1 (section 1.1). It does not appear in the IR of LLVM 18.1.

```xml
<!-- %5 = sext i32 %4 to i64 -->
<sext>
  <output>%5</output>
  <type>i32</type>
  <input>%4</input>
  <to>
    <type>i64</type>
  </to>
  <metadata/>
</sext>
```

The destination type is described by putting `<type>` inside `<to>` (section 7.10). For a pointer type with an address space, `<addrspace>` follows `<type>`.

```xml
<!-- %q = addrspacecast ptr addrspace(1) %p to ptr -->
<addrspacecast>
  <output>%q</output>
  <type>ptr</type>
  <addrspace>1</addrspace>
  <input>%p</input>
  <to>
    <type>ptr</type>
  </to>
  <metadata/>
</addrspacecast>

<!-- %s = addrspacecast ptr %r to ptr addrspace(3) -->
<addrspacecast>
  <output>%s</output>
  <type>ptr</type>
  <input>%r</input>
  <to>
    <type>ptr</type>
    <addrspace>3</addrspace>
  </to>
  <metadata/>
</addrspacecast>
```

### 10.3 `alloca`

The allocated type is described with the core type elements of chapter 7.

```xml
<!-- %3 = alloca %class.bm1, align 16 -->
<alloca>
  <output>%3</output>
  <structure>
    <type>%class.bm1</type>
  </structure>
  <align>16</align>
  <metadata/>
</alloca>
```

When the operand of the number of elements is given, it says that that many elements are allocated, and it is 1 if not specified [verified in official documentation: LLVM 18.1.3 LangRef (`alloca` Instruction)]. So it is treated as an array, and the number of elements is added at the head of `<len_info>` as the outermost dimension. Whether it is a constant or an expression, it is put into `<len>`, with the type of the number of elements as the `type` attribute. That the operand of the number of elements is written in the form `, type value` is [verified in the 18.1 source].

```llvm
%1 = alloca i32, i32 4, align 4
```

```xml
<alloca>
  <output>%1</output>
  <array>
    <len_info>
      <len type="i32">4</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <metadata/>
</alloca>
```

`alloca i32` without a number of elements is a scalar, and takes the form of only `<type>i32</type>` inside `<var>` (there is no `<len_info>`; sections 7.3 and 7.8). This difference expresses whether 1 or 4 are allocated.

`alloca i32, i32 4`, which writes the operand of the number of elements, and `alloca [4 x i32]`, which allocates an array type, allocate the same region but are different instructions as IR, and this specification distinguishes them. They are distinguished by attaching the `type` attribute only to the `<len>` that comes from the operand of the number of elements (`alloca [4 x i32]` gives `<len>4</len>`).

- The region allocated is the same. The LangRef of LLVM 18.1.3 says that `alloca` allocates `sizeof(<type>)*NumElements` bytes [verified in official documentation: LLVM 18.1.3 LangRef (`alloca` Instruction)]. The alignment when `align` is omitted is the same too. The alignment of an array type is the alignment of its element type [verified in the 18.1 source: `getAlignment` of `DataLayout.cpp` returns the alignment of the element type for `ArrayTyID`].
- On the other hand, the allocated types differ (`i32` and `[4 x i32]`). The IR printer writes the two distinctly [verified with Clang 18.1.3: passing them through `llvm-as` and `llvm-dis` writes them unchanged as `alloca i32, i32 4, align 4` and `alloca [4 x i32], align 4`]. An optimization of LLVM (InstCombine) rewrites the former into the latter [verified in the 18.1 source: "Convert: alloca Ty, C - where C is a constant != 1 into: alloca [C x Ty], 1" in `simplifyAllocaArraySize` of `InstCombineLoadStoreAlloca.cpp`] [verified with Clang 18.1.3: `opt -passes=instcombine` rewrites it into `alloca [4 x i32]`]. It is done as a transformation that does not change the meaning, but the instruction itself is rewritten.
- Without the distinction, the original IR cannot be brought back from the XML. Also, when the number of elements is a run-time value (`alloca double, i32 %n`) it cannot be rewritten into an array type, and the type of the number of elements (`i64` of `alloca i32, i64 4`) is part of the IR too (see below).

If the allocated type itself is an array, the number of elements goes outside it. `alloca [3 x i32], i32 4` allocates 4 arrays of 3 elements [verified in official documentation: LLVM 18.1.3 LangRef (same as above)], so it becomes `<len type="i32">4</len><len>3</len>`.

```llvm
%3 = alloca [3 x i32], i32 4, align 4
```

```xml
<alloca>
  <output>%3</output>
  <array>
    <len_info>
      <len type="i32">4</len>
      <len>3</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <metadata/>
</alloca>
```

When the number of elements is not a constant, the form is the same, but `dynamic="true"` is attached to that `<len>`.

```llvm
%2 = alloca double, i32 %n, align 8
```

```xml
<alloca>
  <output>%2</output>
  <array>
    <len_info>
      <len type="i32" dynamic="true">%n</len>
    </len_info>
    <type>double</type>
  </array>
  <align>8</align>
  <metadata/>
</alloca>
```

Even when the number of elements is 1, if its type is other than `i32`, the IR printer of LLVM 18.1 writes the number of elements, as in `alloca i32, i64 1` [verified in the 18.1 source: `AsmWriter.cpp` writes the number of elements explicitly when its type is not `i32`. The comment in the source says this is so that the type does not change in a round trip]. This case too is converted into an `<array>` of length 1, with `<len type="i64">1</len>`.

#### Flags and the address space

The syntax line of the LangRef of LLVM 18.1.3 is `alloca [inalloca] <type> [, <ty> <NumElements>] [, align <alignment>] [, addrspace(<num>)]`, which does not include `swifterror` [verified in official documentation: LLVM 18.1.3 LangRef (`alloca` Instruction)].

The IR printer of LLVM 18.1 writes `inalloca` and `swifterror` just after `alloca`, and `, addrspace(N)` at the end [verified in the 18.1 source: the output processing of `alloca` in `AsmWriter.cpp`]. `inalloca` and `swifterror` are put as empty elements just after `<output>`, like the flags of other instructions, and the address space becomes `<addrspace>`, as for call instructions (section 10.7).

```xml
<!-- %s = alloca swifterror ptr, align 8, addrspace(5) -->
<alloca>
  <output>%s</output>
  <swifterror/>
  <var>
    <type>ptr</type>
  </var>
  <align>8</align>
  <addrspace>5</addrspace>
  <metadata/>
</alloca>

<!-- %s = alloca inalloca i32, i64 4, align 4, addrspace(5) -->
<alloca>
  <output>%s</output>
  <inalloca/>
  <array>
    <len_info>
      <len type="i64">4</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <addrspace>5</addrspace>
  <metadata/>
</alloca>
```

An `alloca` with `swifterror` must allocate a pointer type and cannot specify a number of elements [verified with Clang 18.1.3: the verification of `llvm-as` gives the errors `swifterror alloca must have pointer type` and `swifterror alloca must not be array allocation`].

### 10.4 `load`

```xml
<!-- %6 = load double, ptr %5, align 8 -->
<load>
  <output>%6</output>
  <var>
    <type>double</type>
  </var>
  <input>
    <ptr>%5</ptr>
    <align>8</align>
  </input>
  <metadata/>
</load>
```

The type of the value read is described with the core type elements of chapter 7, as for `alloca` and `getelementptr`. An array is `<array>`, a vector `<vector>`, and a named type keeps its type name as `<structure><type>…</type></structure>` (section 5.5).

```xml
<!-- %struct.P = type { i32, double }
     %2 = load [2 x %struct.P], ptr %p, align 8 -->
<load>
  <output>%2</output>
  <array>
    <len_info>
      <len>2</len>
    </len_info>
    <type>
      <structure>
        <type>%struct.P</type>
      </structure>
    </type>
  </array>
  <input>
    <ptr>%p</ptr>
    <align>8</align>
  </input>
  <metadata/>
</load>
```

#### The address space of a pointer operand

`<input>` of `load`, `<output>` of `store`, and `<input>` of `getelementptr`, `atomicrmw` and `cmpxchg` express a pointer operand; the type `ptr` is not written, and only the value is put into `<ptr>`. However, when the pointer has an address space (`ptr addrspace(1)`), that too is part of the type, so it is put before `<ptr>` as `<addrspace>`. In the IR too, `addrspace(1)` is written before the value.

```xml
<!-- %v = load i32, ptr addrspace(1) %p, align 4 -->
<load>
  <output>%v</output>
  <var>
    <type>i32</type>
  </var>
  <input>
    <addrspace>1</addrspace>
    <ptr>%p</ptr>
    <align>4</align>
  </input>
  <metadata/>
</load>
```

A pointer without `<addrspace>` is in address space 0 [verified in the 18.1 source: a pointer type is always written as `ptr`, and ` addrspace(N)` is added only when the address space is other than 0].

The pointer operand of `getelementptr` may be a vector of pointers [verified in official documentation: LLVM 18.1.3 LangRef (the syntax `getelementptr <ty>, <N x ptr> <ptrval>, [inrange] <vector index type> <idx>` of `getelementptr` Instruction)]. Clang 18.1.3 also writes this form in vectorized loops [verified with Clang 18.1.3: `getelementptr inbounds i32, <4 x ptr> %19, i64 3` is written with `-O3 -march=skylake-avx512`]. In this case the type is not `ptr`, so it is not omitted; `<type>` is put before `<ptr>` and described by the rules of section 7.10. When the element pointers have an address space (`<2 x ptr addrspace(1)>`), `<addrspace>` is put just after `<type>ptr</type>` inside `<vector>` (section 7.4).

```xml
<!-- %23 = getelementptr inbounds i32, <4 x ptr> %19, i64 3 -->
<getelementptr>
  <output>%23</output>
  <flag>
    <inbounds/>
  </flag>
  <var>
    <type>i32</type>
  </var>
  <input>
    <type>
      <vector>
        <len>4</len>
        <type>ptr</type>
      </vector>
    </type>
    <ptr>%19</ptr>
  </input>
  <indices>
    <index>
      <type>i64</type>
      <value>3</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>
```

In positions other than a pointer operand too (parameters, arguments of calls, the type of the value read by `load`, the types of casts and so on), `ptr addrspace(1)` becomes `<type>ptr</type>` and `<addrspace>1</addrspace>` just after it (sections 7.3 and 7.10). For the type of the value read by `load` it is `<var><type>ptr</type><addrspace>1</addrspace></var>`.

### 10.5 `store`

```xml
<!-- store i32 %7, ptr %0, align 4 -->
<store>
  <var>
    <type>i32</type>
  </var>
  <input>%7</input>
  <output>
    <ptr>%0</ptr>
    <align>4</align>
  </output>
  <metadata/>
</store>
```

The type of the value written is described with the core type elements of chapter 7, as for `load`. The value written itself is not put inside the core type element but in `<input>`.

The `<output>` of `store` is the destination in memory, and its meaning differs from the `<output>` of other instructions, which expresses a register.

### 10.6 `getelementptr`

```xml
<!-- %5 = getelementptr inbounds %class.bm1, ptr %3, i64 0, i32 0 -->
<getelementptr>
  <output>%5</output>
  <flag>
    <inbounds/>
  </flag>
  <structure>
    <type>%class.bm1</type>
  </structure>
  <input>
    <ptr>%3</ptr>
  </input>
  <indices>
    <index>
      <type>i64</type>
      <value>0</value>
    </index>
    <index>
      <type>i32</type>
      <value>0</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>
```

`getelementptr` is an instruction that computes the address of a subelement of an aggregate data structure, and does not touch memory. The syntax in the LangRef of LLVM 18.1.3 is `getelementptr [inbounds] <ty>, ptr <ptrval>{, [inrange] <ty> <idx>}*`, and `getelementptr <ty>, <N x ptr> <ptrval>, [inrange] <vector index type> <idx>` with a vector of pointers as the base (`[inbounds]` merges what the LangRef writes as two lines, with and without `inbounds`; `inrange` is described later) [verified in official documentation: LLVM 18.1.3 LangRef (`getelementptr` Instruction)]. The IR parser of LLVM 18.1 reads `inbounds`, the type and the pointer operand in this order, and then reads zero or more typed indices separated by `,` [verified in the 18.1 source: `parseGetElementPtr` of `LLParser.cpp`]. The child elements are put in this order.

- `<flag>`: `inbounds` (section 9.2). The only flag of the `getelementptr` instruction of LLVM 18.1 is `inbounds`
- **Core type element**: the type of the first argument (the source element type). As an exception to section 2.4, it is not wrapped in `<type>`, and a core type element of chapter 7 is put directly (section 7.7). `%class.bm1` becomes `<structure><type>%class.bm1</type></structure>`, `i8` becomes `<var><type>i8</type></var>`, `[4 x i32]` becomes `<array>`, and an unnamed structure becomes a `<structure>` with its members listed
- `<input>`: the pointer operand that is the base. As for `load` and the like, the type `ptr` is not written, and the value is put into `<ptr>`. The address space and a vector of pointers follow the rules of section 10.4
- `<indices>`: the indices. In the order written, one index is one `<index>`, with the type of the index as `<type>` (section 7.10) and the value as `<value>` (section 9.5) inside it. If there are no indices, it is the empty `<indices/>`

Each index has a `<type>` because the type of an index can differ from index to index. The LangRef allows only `i32` constants for indices that go through a structure, and integers of any width for indices that go through an array, a pointer or a vector [verified in official documentation: LLVM 18.1.3 LangRef (Arguments of `getelementptr` Instruction)]. In the example at the beginning too, the first index is `i64`, and the second index, which goes through the structure `%class.bm1`, is `i32`. The IR printer of LLVM 18.1 also writes each index with its type [verified with Clang 18.1.3: passing it through `llvm-as` and `llvm-dis` writes `getelementptr inbounds %class.bm1, ptr %0, i64 0, i32 0`]. `getelementptr { i32, double }, ptr %p, i32 0, i64 1`, in which the index that goes through a structure is `i64`, is given the error `invalid getelementptr indices` by `llvm-as` [verified with Clang 18.1.3].

```xml
<!-- %a = getelementptr i8, ptr %p -->
<getelementptr>
  <output>%a</output>
  <var>
    <type>i8</type>
  </var>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices/>
  <metadata/>
</getelementptr>

<!-- %g = getelementptr { i32, double }, ptr %p, i32 0, i32 1 -->
<getelementptr>
  <output>%g</output>
  <structure>
    <var>
      <type>i32</type>
    </var>
    <var>
      <type>double</type>
    </var>
  </structure>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices>
    <index>
      <type>i32</type>
      <value>0</value>
    </index>
    <index>
      <type>i32</type>
      <value>1</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>

<!-- %e = getelementptr i32, ptr %p, <4 x i64> %vi -->
<getelementptr>
  <output>%e</output>
  <var>
    <type>i32</type>
  </var>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices>
    <index>
      <type>
        <vector>
          <len>4</len>
          <type>i64</type>
        </vector>
      </type>
      <value>%vi</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>
```

The syntax of the LangRef above says that `[inrange]` can be written before an index [verified in official documentation: LLVM 18.1.3 LangRef (`getelementptr` Instruction)], but the IR parser of LLVM 18.1 does not accept `inrange` on an index of the `getelementptr` instruction. Only the constant expression `getelementptr` reads `inrange` [verified in the 18.1 source: `parseGetElementPtr` reads the indices with `parseTypeAndValue` and does not read `inrange`] [verified with Clang 18.1.3: `llvm-as` gives the error `expected type` for `getelementptr i32, ptr %p, inrange i64 1`]. The constant expression `getelementptr` has the same child elements as the instruction, with `inrange` as `<inrange/>` at the head of `<index>` (section 9.5).

### 10.7 `call` / `invoke` / `callbr`

```xml
<!-- call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #3, !dbg !11 -->
<call>
  <type>void</type>
  <func_name>@llvm.lifetime.start.p0</func_name>
  <args>
    <arg>
      <type>i64</type>
      <value>8</value>
    </arg>
    <arg>
      <type>ptr</type>
      <value>%4</value>
      <nonnull/>
    </arg>
  </args>
  <attrs>
    <attribute>#3</attribute>
  </attrs>
  <metadata>
    <data><name>!dbg</name><value>!11</value></data>
  </metadata>
</call>
```

#### The modifiers before the type

The IR printer of LLVM 18.1 writes a call in the order `call [calling convention] [return attributes] [addrspace(N)] type callee(arguments)` [verified in the 18.1 source]. `invoke` has the same order, and `callbr` does not write `addrspace(N)` [verified in the 18.1 source].

These are converted with the same placement as in `<define>`. The return attributes are put just after `<type>` as `<ret_attrs>`, and the calling convention and `addrspace(N)` are put just before `<attrs>` as modifiers. As for the modifiers of `<define>` (section 6.3), the calling convention is `<callingconv>fastcc</callingconv>` and the address space `<addrspace>1</addrspace>`.

```xml
<!-- %r = call fastcc noundef zeroext addrspace(1) i8 @z() -->
<call>
  <output>%r</output>
  <type>i8</type>
  <ret_attrs><noundef/><zeroext/></ret_attrs>
  <func_name>@z</func_name>
  <args/>
  <callingconv>fastcc</callingconv>
  <addrspace>1</addrspace>
  <attrs/>
  <metadata/>
</call>
```

When there is a word before the type that cannot be recognized as a calling convention or the like, that word is skipped only when what follows it can be read as "return attributes, `addrspace(N)`, a type and a callee". The skipped word is not reflected in the output, so it is reported as `<unparsed>` (chapter 18). As in the case of `<define>` (section 6.3), this is to prevent an unknown word from slipping into `<func_name>` and the like.

The modifiers come after `<bundles>` and `<normal>` / `<unwind>`, `<fallthrough>` / `<indirects>`. This position satisfies both the rule of `<define>` that the modifiers come after `<args>` and before `<attrs>`, and the rule that `<bundles>` comes just after `<args>`.

#### Function attributes after the arguments

The grammar of the LangRef of LLVM 18.1.3 allows function attributes to be written directly after the argument list of a call (`[fn attrs]`) [verified in official documentation: LLVM 18.1.3 LangRef (the Syntax of `call`, `invoke` and `callbr`)]. The IR printer of LLVM 18.1 does not write them, and writes them gathered into an attribute group `#N` [verified in the 18.1 source: `printInstruction` writes the function attributes of a call only as `" #" << getAttributeGroupSlot(...)`] [verified with Clang 18.1.3: passing `call i32 @g() nounwind "a"="b"` through `llvm-as` and `llvm-dis` gives `call i32 @g() #0` and `attributes #0 = { nounwind "a"="b" }`]. Function attributes written directly are, as for `<define>` (section 6.3), not made into elements and are reported as `<unparsed>` (chapter 18). `#N` is put into `<attrs>`.

```xml
<!-- %c = call i32 @g() nounwind "a"="b" #0 -->
<call>
  <output>%c</output>
  <type>i32</type>
  <func_name>@g</func_name>
  <args/>
  <attrs>
    <attribute>#0</attribute>
  </attrs>
  <metadata/>
  <unparsed>nounwind "a"="b"</unparsed>
</call>
```

When an explicit function type is written, as in `call i32 (ptr, ...) @printf(...)`, `<func_type>` comes between `<type>` and `<func_name>`. The IR printer of LLVM 18.1 writes the function type when the function type of the callee is variadic [verified in the 18.1 source]. The return type of the function type is in `<type>`, so `<func_type>` lists only the parameter types, as `<arg><type>` and `<vararg/>` inside `<args>`, in the same way as the `<args>` of `<define>` (section 6.4) and the function type of `alias` (chapter 11).

```xml
<!-- %1 = call i32 (ptr, ...) @printf(ptr @fmt, i32 1) -->
<call>
  <output>%1</output>
  <type>i32</type>
  <func_type>
    <args>
      <arg>
        <type>ptr</type>
      </arg>
      <vararg/>
    </args>
  </func_type>
  <func_name>@printf</func_name>
  <args>
    <arg>
      <type>ptr</type>
      <value>@fmt</value>
    </arg>
    <arg>
      <type>i32</type>
      <value>1</value>
    </arg>
  </args>
  <attrs/>
  <metadata/>
</call>
```

If the callee is a constant expression, the element of the constant expression is put inside `<func_name>` (section 9.5).

If the callee is **inline assembly**, `<inline_asm>` is put instead of `<func_name>`. The IR printer of LLVM 18.1 writes inline assembly in the form `asm [sideeffect] [alignstack] [inteldialect] [unwind] "assembly string", "constraint string"` [verified in the 18.1 source: `WriteAsOperandInternal`]. The keywords become empty elements of the same name, and the two strings are put into `<asm_string>` and `<constraints>` without their quotes. Escapes inside the strings (`\0A` and so on) are kept as written. An empty string becomes an empty element.

```xml
<!-- call void asm sideeffect "nop", ""() -->
<call>
  <type>void</type>
  <inline_asm>
    <sideeffect/>
    <asm_string>nop</asm_string>
    <constraints/>
  </inline_asm>
  <args/>
  <attrs/>
  <metadata/>
</call>
```

For a `musttail call` inside a variadic function, the IR printer of LLVM 18.1 writes `...` after the actual arguments. This is for readability, and a `musttail` call passes the variable arguments on as they are [verified in the 18.1 source: `AsmWriter.cpp` writes `...` when `CI->isMustTailCall()` and the calling function is variadic, and `LLParser.cpp` gives the error `unexpected ellipsis in argument list` for `...` in other calls]. This `...` becomes `<vararg/>` at the end of `<args>`, as in the parameter list of a function (section 6.4).

```xml
<!-- %r = musttail call i32 (i32, ...) @v(i32 %a, ...) -->
<call>
  <output>%r</output>
  <musttail/>
  <type>i32</type>
  <func_type>
    <args>
      <arg>
        <type>i32</type>
      </arg>
      <vararg/>
    </args>
  </func_type>
  <func_name>@v</func_name>
  <args>
    <arg>
      <type>i32</type>
      <value>%a</value>
    </arg>
    <vararg/>
  </args>
  <attrs/>
  <metadata/>
</call>
```

For `invoke`, `<normal>` and `<unwind>` follow `<args>`.

```xml
<!-- %i = invoke i32 @k(i32 %v) #1 to label %y unwind label %lp -->
<invoke>
  <output>%i</output>
  <type>i32</type>
  <func_name>@k</func_name>
  <args>...</args>
  <normal>%y</normal>
  <unwind>%lp</unwind>
  <attrs><attribute>#1</attribute></attrs>
  <metadata/>
</invoke>
```

For `callbr`, after `<args>` the normal continuation is put as `<fallthrough>` and the list of indirect destinations as `<indirect>` inside `<indirects>`. `[]` with no indirect destinations becomes `<indirects/>`.

```xml
<!-- %r = callbr i32 asm "", "=r,r,!i,!i"(i32 %v) #1 to label %y [label %x, label %z] -->
<callbr>
  <output>%r</output>
  <type>i32</type>
  <inline_asm>
    <asm_string/>
    <constraints>=r,r,!i,!i</constraints>
  </inline_asm>
  <args>...</args>
  <fallthrough>%y</fallthrough>
  <indirects>
    <indirect>%x</indirect>
    <indirect>%z</indirect>
  </indirects>
  <attrs><attribute>#1</attribute></attrs>
  <metadata/>
</callbr>
```

The keyword `label` is removed from `<fallthrough>` and `<indirect>`, and only `%name` is kept. This is the same handling as for branch destinations such as `<dest>`.

The attribute group references `#N` of `invoke` and `callbr` are written after the argument list and before `to label` [verified in the 18.1 source]. They are not at the end of the line, but go into the same `<attrs>`.

#### operand bundle

The operand bundles `[ "tag"(...), ... ]` attached to `call` / `invoke` / `callbr` are put just after `<args>` as `<bundles>`. One bundle corresponds to one `<bundle>`, with the tag name in `<tag>` and the arguments in the parentheses in the same `<args><arg>` structure as call arguments. The quotes are removed from `<tag>`.

```xml
<!-- call void @h() #0 [ "deopt"(i32 1, ptr %p), "gc-live"() ], !dbg !5 -->
<call>
  <type>void</type>
  <func_name>@h</func_name>
  <args/>
  <bundles>
    <bundle>
      <tag>deopt</tag>
      <args>
        <arg><type>i32</type><value>1</value></arg>
        <arg><type>ptr</type><value>%p</value></arg>
      </args>
    </bundle>
    <bundle>
      <tag>gc-live</tag>
      <args/>
    </bundle>
  </bundles>
  <attrs><attribute>#0</attribute></attrs>
  <metadata>
    <data><name>!dbg</name><value>!5</value></data>
  </metadata>
</call>
```

`<bundles>` is output only for calls that have bundles.

The order written in the IR is "argument list → `#N` → bundles → `to label ...`" [verified in the 18.1 source], but `<attrs>` and `<metadata>` follow the exception that puts them at the end (section 2.5), so in the output `<bundles>` comes before `<attrs>`. For `invoke` and `callbr`, `<normal>` / `<unwind>` or `<fallthrough>` / `<indirects>` follow `<bundles>`.

### 10.8 Terminator instructions

```xml
<!-- ret i32 %8 / ret void -->
<ret>
  <type>i32</type>
  <input>%8</input>
  <metadata/>
</ret>

<!-- br label %exit -->
<br>
  <dest>%exit</dest>
  <metadata/>
</br>

<!-- br i1 %4, label %then, label %exit -->
<br>
  <type>i1</type>
  <input>%4</input>
  <iftrue>%then</iftrue>
  <iffalse>%exit</iffalse>
  <metadata/>
</br>

<!-- switch i32 %n, label %d [ i32 0, label %a ] -->
<switch>
  <type>i32</type>
  <input>%n</input>
  <default>%d</default>
  <cases>
    <case>
      <type>i32</type>
      <value>0</value>
      <dest>%a</dest>
    </case>
  </cases>
  <metadata/>
</switch>

<!-- indirectbr ptr %p, [label %a, label %b] -->
<indirectbr>
  <type>ptr</type>
  <input>%p</input>
  <dests>
    <dest>%a</dest>
    <dest>%b</dest>
  </dests>
  <metadata/>
</indirectbr>

<unreachable>
  <metadata/>
</unreachable>
```

The list of destinations of `indirectbr` is the complete set of destinations that the address may point to, and the behavior when jumping to a block not in the list is undefined. The same block may appear in the list more than once [verified in official documentation: LLVM 18.1.3 LangRef (`indirectbr` Instruction)]. `indirectbr` is written with the address of the destination as a typed operand, followed, between `[` and `]`, by the destination blocks with their type, as in `label %a` [verified in the 18.1 source: the output processing of `IndirectBrInst` in `AsmWriter.cpp`]. The address is put into `<type>` and `<input>`, and the destinations into `<dest>` inside `<dests>`. `[]` with no destinations becomes `<dests/>`. Since the list of destinations is the complete set, the edges of the control flow graph can be found from `<dests>`. Duplicate `<dest>` are output as they are.

The keyword `label` is removed from `<dest>` `<iftrue>` `<iffalse>` `<default>`, which hold branch destinations, and only `%name` is kept [verified in the 18.1 source: a branch destination is written with the label type `label`].

### 10.9 Comparisons

```xml
<!-- %4 = icmp slt i32 %1, 10 -->
<icmp>
  <output>%4</output>
  <cond>slt</cond>
  <type>i32</type>
  <input1>%1</input1>
  <input2>10</input2>
  <metadata/>
</icmp>
```

`fcmp` has the same structure [verified in the 18.1 source: a comparison instruction writes the type after the predicate].

### 10.10 `phi`

```xml
<!-- %8 = phi i32 [ %7, %then ], [ 0, %2 ] -->
<phi>
  <output>%8</output>
  <type>i32</type>
  <incomings>
    <incoming>
      <value>%7</value>
      <label>%then</label>
    </incoming>
    <incoming>
      <value>0</value>
      <label>%2</label>
    </incoming>
  </incomings>
  <metadata/>
</phi>
```

`phi` is the instruction that expresses the φ function of SSA form, and takes the value that corresponds to the block executed just before. The syntax in the LangRef of LLVM 18.1.3 is `phi [fast-math-flags] <ty> [ <val0>, <label0>], ...`, where the first type is the type of the incoming values, followed by a pair of a value and a label for each predecessor block [verified in official documentation: LLVM 18.1.3 LangRef (`phi` Instruction)]. The child elements are put in this order.

- `<flag>`: the fast-math flags (section 9.2). The LangRef allows fast-math flags only on a `phi` whose type is a floating-point scalar or vector, or an array of them [verified in official documentation: LLVM 18.1.3 LangRef (same as above)]
- `<type>`: the type of the incoming values (sections 2.4 and 7.10)
- `<incomings>`: the pairs of a value and a label. In the order written, one pair `[ value, label ]` is one `<incoming>`, with the value as `<value>` (section 9.5) and the label of the block as `<label>` inside it

All the values have the type of `<type>`, so no type is put inside `<incoming>`. The IR parser of LLVM 18.1 reads the value of each pair as a value of the type of the `phi`, and the label as a value of type `label` [verified in the 18.1 source: `parsePHI` of `LLParser.cpp` reads them with `parseValue(Ty, ...)` and `parseValue(Type::getLabelTy(Context), ...)`]. The IR printer also writes the type only once, and writes the value and the label of each pair without a type [verified in the 18.1 source: the output processing of `phi` in `AsmWriter.cpp` writes the value and the block of each pair with `writeOperand(..., false)`].

The content of `<label>` is the name of the block with `%`, as for branch destinations such as `<dest>` (chapter 8). An unnamed block is written by its number. `%2` in the example above is the entry block without a label line, which gets the number after the parameters `%0` and `%1` [verified with Clang 18.1.3: `llvm-as` accepts a function in which, inside `define i32 @f(i32 %0, i32 %1)`, the entry block branches to `%then` and to the block that has this `phi`]. That `<label>` points to a block of that function is checked with Schematron (section 22.1).

A constant expression can also be written as a value (section 9.5). The IR parser of LLVM 18.1 also accepts a `phi` with no pair at all [verified in the 18.1 source: `parsePHI` ends without reading pairs if there is no `[` after the type] [verified with Clang 18.1.3: `llvm-as` accepts `%z = phi i32` in a block without predecessors]. In this case it is the empty `<incomings/>`.

```xml
<!-- %x = phi fast double [ 1.0, %a ], [ 2.0, %entry ] -->
<phi>
  <output>%x</output>
  <flag>
    <fast/>
  </flag>
  <type>double</type>
  <incomings>
    <incoming>
      <value>1.0</value>
      <label>%a</label>
    </incoming>
    <incoming>
      <value>2.0</value>
      <label>%entry</label>
    </incoming>
  </incomings>
  <metadata/>
</phi>

<!-- %z = phi i32 -->
<phi>
  <output>%z</output>
  <type>i32</type>
  <incomings/>
  <metadata/>
</phi>
```

### 10.11 `select`

```xml
<!-- %x = select i1 %c, i64 %a, i64 %b -->
<select>
  <output>%x</output>
  <type>i1</type>
  <input>%c</input>
  <iftrue>
    <type>i64</type>
    <value>%a</value>
  </iftrue>
  <iffalse>
    <type>i64</type>
    <value>%b</value>
  </iffalse>
  <metadata/>
</select>
```

Following section 2.4, `<type>` is the type of the condition, `i1`. The types of the values are inside `<iftrue>` `<iffalse>`.

### 10.12 Aggregate operations

Covered: `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector`

After `<output>` `<type>` `<input>`, the remaining operands are put in order. An operand with a type becomes `<operand1>` `<operand2>` … with `<type>` `<value>`, and a constant index without a type becomes `<index>` with only text content.

`<type>` is the type of the first operand (the aggregate value or the vector) and holds a core type element of chapter 7. `<input>` is the value of that operand.

```xml
<!-- %a = extractvalue { i32, float } %s, 1 -->
<extractvalue>
  <output>%a</output>
  <type>
    <structure>
      <var>
        <type>i32</type>
      </var>
      <var>
        <type>float</type>
      </var>
    </structure>
  </type>
  <input>%s</input>
  <index>1</index>
  <metadata/>
</extractvalue>
```

```xml
<!-- %b = insertvalue { i32, float } %s, i32 7, 0 -->
<insertvalue>
  <output>%b</output>
  <type>
    <structure>
      <var>
        <type>i32</type>
      </var>
      <var>
        <type>float</type>
      </var>
    </structure>
  </type>
  <input>%s</input>
  <operand1>
    <type>i32</type>
    <value>7</value>
  </operand1>
  <index>0</index>
  <metadata/>
</insertvalue>
```

The indices of `extractelement` and `insertelement` have a type, so they become `<operand>` (not `<index>`).

```xml
<!-- %d = insertelement <4 x i32> %v, i32 9, i64 2 -->
<insertelement>
  <output>%d</output>
  <type>
    <vector>
      <len>4</len>
      <type>i32</type>
    </vector>
  </type>
  <input>%v</input>
  <operand1>
    <type>i32</type>
    <value>9</value>
  </operand1>
  <operand2>
    <type>i64</type>
    <value>2</value>
  </operand2>
  <metadata/>
</insertelement>
```

The mask of `shufflevector` is a constant vector, so the inside of the `<value>` of `<operand2>` is the description of a value of section 9.5 (the `<value_info>` of section 7.6).

```xml
<!-- %e = shufflevector <4 x i32> %v, <4 x i32> %w, <4 x i32> <i32 0, i32 4, i32 1, i32 5> -->
<shufflevector>
  <output>%e</output>
  <type>
    <vector>
      <len>4</len>
      <type>i32</type>
    </vector>
  </type>
  <input>%v</input>
  <operand1>
    <type>
      <vector>
        <len>4</len>
        <type>i32</type>
      </vector>
    </type>
    <value>%w</value>
  </operand1>
  <operand2>
    <type>
      <vector>
        <len>4</len>
        <type>i32</type>
      </vector>
    </type>
    <value>
      <vector>
        <len>4</len>
        <type>i32</type>
        <value_info>
          <var>
            <type>i32</type>
            <value>0</value>
          </var>
          <var>
            <type>i32</type>
            <value>4</value>
          </var>
          <var>
            <type>i32</type>
            <value>1</value>
          </var>
          <var>
            <type>i32</type>
            <value>5</value>
          </var>
        </value_info>
      </vector>
    </value>
  </operand2>
  <metadata/>
</shufflevector>
```

### 10.13 Atomic operations

```xml
<!-- %3 = atomicrmw add ptr %1, i32 1 syncscope("agent") seq_cst, align 4 -->
<atomicrmw>
  <output>%3</output>
  <operation>add</operation>
  <input>
    <ptr>%1</ptr>
  </input>
  <value>
    <type>i32</type>
    <value>1</value>
  </value>
  <syncscope>agent</syncscope>
  <seq_cst/>
  <align>4</align>
  <metadata/>
</atomicrmw>
```

`unordered` `monotonic` `acquire` `release` `acq_rel` `seq_cst` are output as empty elements, and `syncscope("...")` as `<syncscope>` holding the scope name [verified in the 18.1 source: the ordering keywords and the format of `syncscope("...")`].

The IR printer of LLVM 18.1.3 writes `syncscope("...")`, the ordering keyword and `, align N` in this order [verified in the 18.1 source: `printInstruction` writes `, align` after `writeAtomic` / `writeAtomicCmpXchg`, and both functions write the ordering after `writeSyncScope`]. Following section 2.5, `<syncscope>`, the ordering element and `<align>` are put in this order. The `<align>` of `load` and `store` is put inside the element of the pointer operand (sections 10.4 and 10.5).

```xml
<!-- fence syncscope("agent") seq_cst -->
<fence>
  <syncscope>agent</syncscope>
  <seq_cst/>
  <metadata/>
</fence>
```

The three operands of `cmpxchg` are, in order, the pointer, the value to compare and the new value, and the two orderings are, in order, the ordering on success and on failure [verified in the 18.1 source: `parseCmpXchg` reads `Ptr`, `Cmp`, `New` and `SuccessOrdering`, `FailureOrdering` in order]. The pointer is `<ptr>` inside `<input>`, as for `atomicrmw` (the address space is `<addrspace>`, section 10.4), the value to compare is `<cmp>` and the new value `<new>`, each with `<type>` and `<value>`. The two orderings are put inside `<success>` and `<failure>`. `weak` and `volatile` are empty elements, like the other flags (section 9.2).

```xml
<!-- %cx = cmpxchg weak volatile ptr addrspace(1) %p, i32 0, i32 1 syncscope("agent") acq_rel monotonic, align 4 -->
<cmpxchg>
  <output>%cx</output>
  <weak/>
  <volatile/>
  <input>
    <addrspace>1</addrspace>
    <ptr>%p</ptr>
  </input>
  <cmp>
    <type>i32</type>
    <value>0</value>
  </cmp>
  <new>
    <type>i32</type>
    <value>1</value>
  </new>
  <syncscope>agent</syncscope>
  <success>
    <acq_rel/>
  </success>
  <failure>
    <monotonic/>
  </failure>
  <align>4</align>
  <metadata/>
</cmpxchg>
```

### 10.14 Exception handling

```xml
<!-- %9 = landingpad { ptr, i32 } cleanup -->
<landingpad>
  <output>%9</output>
  <type>
    <structure>
      <var><type>ptr</type></var>
      <var><type>i32</type></var>
    </structure>
  </type>
  <clauses>
    <clause>
      <kind>cleanup</kind>
    </clause>
  </clauses>
  <metadata/>
</landingpad>
```

For `catch` / `filter`, `<clause>` has `<type>` and `<value>` after `<kind>` [verified in the 18.1 source: the formats of `cleanup` `catch` `filter`].

`catchswitch` `catchpad` `cleanuppad` `catchret` `cleanupret` are instructions used for exception handling on Windows [verified in official documentation: Exception Handling in LLVM of LLVM 18.1.3 (`llvm/docs/ExceptionHandling.rst`). These instructions are explained in the section Exception Handling using the Windows Runtime]. The IR printer of LLVM 18.1.3 writes them in the following formats [verified in the 18.1 source: `printInstruction` of `AsmWriter.cpp`].

| Instruction | Format in LLVM 18.1.3 |
|---|---|
| `catchswitch` | `within parent [label %h, ...] unwind label %bb` or `unwind to caller` |
| `catchpad` / `cleanuppad` | `within parent [typed argument, ...]` |
| `catchret` | `from %pad to label %bb` |
| `cleanupret` | `from %pad unwind label %bb` or `unwind to caller` |

The value after a keyword is put into an element of the same name as the keyword.

| IR | XML |
|---|---|
| `within parent` | `<within>` (the parent is `none` or a value) |
| `[label %h, ...]` (`catchswitch`) | `<handler>` elements listed inside `<handlers>` |
| `[typed argument, ...]` (`catchpad` / `cleanuppad`) | `<arg>` elements, the same as the arguments of a call, listed inside `<args>`. `[]` with no arguments is `<args/>` |
| `from %pad` | `<from>` |
| `to label %bb` (`catchret`) | `<dest>` |
| `unwind label %bb` | `<unwind>%bb</unwind>` (the same as `invoke`) |
| `unwind to caller` | `<unwind><caller/></unwind>` |

`unwind to caller` is not one keyword but the sequence of the three keywords `unwind` `to` `caller` [verified in the 18.1 source: separate keywords in `LLLexer.cpp`]. After `unwind`, the IR parser of LLVM 18.1.3 always reads `caller` if there is a `to`, and reads a typed basic block if there is not. With `to caller` the instruction has no unwind destination block [verified in the 18.1 source: `parseCatchSwitch` and `parseCleanupRet` give the error `expected 'caller' in ...` if there is no `caller` after `to`, and set the unwind destination to `nullptr`]. What follows `to` is fixed as `caller`, so it is expressed by the empty element `<caller/>` inside `<unwind>`. If what follows `unwind` is neither `to caller` nor `label %bb` (`unwind to nowhere` and so on), it is invalid input and the conversion is aborted with an error (section 18.5).

The keyword `label` is removed from `<handler>` `<dest>` `<unwind>`, which hold branch destinations, as for other branch destinations.

```xml
<!-- %cs = catchswitch within none [label %h, label %h2] unwind to caller -->
<catchswitch>
  <output>%cs</output>
  <within>none</within>
  <handlers>
    <handler>%h</handler>
    <handler>%h2</handler>
  </handlers>
  <unwind>
    <caller/>
  </unwind>
  <metadata/>
</catchswitch>

<!-- %cp = catchpad within %cs [ptr null, i32 64, ptr null] -->
<catchpad>
  <output>%cp</output>
  <within>%cs</within>
  <args>
    <arg>
      <type>ptr</type>
      <value>null</value>
    </arg>
    <arg>
      <type>i32</type>
      <value>64</value>
    </arg>
    <arg>
      <type>ptr</type>
      <value>null</value>
    </arg>
  </args>
  <metadata/>
</catchpad>

<!-- catchret from %cp to label %ok -->
<catchret>
  <from>%cp</from>
  <dest>%ok</dest>
  <metadata/>
</catchret>

<!-- %cl1 = cleanuppad within none [] -->
<cleanuppad>
  <output>%cl1</output>
  <within>none</within>
  <args/>
  <metadata/>
</cleanuppad>

<!-- cleanupret from %cl2p unwind label %sw2 -->
<cleanupret>
  <from>%cl2p</from>
  <unwind>%sw2</unwind>
  <metadata/>
</cleanupret>
```

### 10.15 The generic form (`freeze`, `resume`, undefined instructions)

An opcode that falls under none of the above has the opcode as the element name, and after `<output>` its operands are listed as `<input1>` `<input2>` … (`<input>` when there is one). Each operand has `<type>` and `<value>`. `align N` is taken out as `<align>`.

```xml
<!-- %q = frob i32 %i, i32 2 -->
<frob>
  <output>%q</output>
  <input1>
    <type>i32</type>
    <value>%i</value>
  </input1>
  <input2>
    <type>i32</type>
    <value>2</value>
  </input2>
  <metadata/>
</frob>

<!-- %r = frob2 i32 %i -->
<frob2>
  <output>%r</output>
  <input>
    <type>i32</type>
    <value>%i</value>
  </input>
  <metadata/>
</frob2>
```

Of the instructions of LLVM 18.1, only the two `freeze` and `resume` are converted in the form of this section. Both have one operand `type value` [verified in official documentation: LLVM 18.1.3 LangRef (`<result> = freeze ty <val>` of `freeze` Instruction, `resume <type> <value>` of `resume` Instruction)], and the IR printer of LLVM 18.1 also writes them in this form. The other instructions of LLVM 18.1 have their own forms defined in sections 10.1 to 10.14 and 10.17.

```xml
<!-- %y = freeze i32 %x -->
<freeze>
  <output>%y</output>
  <input>
    <type>i32</type>
    <value>%x</value>
  </input>
  <metadata/>
</freeze>

<!-- resume { ptr, i32 } %e -->
<resume>
  <input>
    <type>
      <structure>
        <var>
          <type>ptr</type>
        </var>
        <var>
          <type>i32</type>
        </var>
      </structure>
    </type>
    <value>%e</value>
  </input>
  <metadata/>
</resume>
```

`resume` has no result value, so there is no `<output>`.

### 10.16 Debug records

The debug record format does not appear in the IR of LLVM 18.1 [verified in the 18.1 source: the source files of the IR parser and the IR printer have no processing that parses or writes debug records]. On the other hand, the migration guide included in the documentation of LLVM 20.1.0 (Debug info migration: From intrinsics to records) shows examples of calls of debug intrinsics side by side with the corresponding debug records, and says that tools that analyze the IR written by LLVM need to handle the new format [verified in official documentation: the LLVM 20.1.0 document Debug info migration: From intrinsics to records]. **From this it can be read that, at least in LLVM 20.1.0, debug information is written in this format.**

This specification does not identify the version in which this format first came to be written.

This section is defined **provisionally**, in preparation for the case where IR written by such a newer version is given as input. Since it is syntax outside the range of LLVM 18.1, which this specification targets, the definition is limited to the syntactic handling and does not go into the meaning of the arguments.

A debug record such as `#dbg_value(...)` is not an instruction, but like an instruction it is put inside `<body>` in order of appearance. The name without `#` is the element name, and the arguments in the parentheses, separated at the top-level commas, are listed as `<value>` in the order written.

```xml
<!-- #dbg_value(i32 %1, !3, !DIExpression(), !4) -->
<dbg_value>
  <value>
    <var>
      <type>i32</type>
      <value>%1</value>
    </var>
  </value>
  <value>!3</value>
  <value>
    <DIExpression/>
  </value>
  <value>!4</value>
</dbg_value>
```

The content of each `<value>` is written by the same rules as a value of type `metadata` (section 9.5). A typed value `i32 %1` becomes a core type element, `!DIExpression(...)` becomes `<DIExpression>`, `!DIArgList(...)` becomes `<DIArgList>`, and a reference such as `!3` is put in as a string. `#dbg_declare` `#dbg_assign` `#dbg_label` become `<dbg_declare>` and so on by the same rules.

**No role is assigned to each position.** This is because the debug record format does not appear in the IR of LLVM 18.1, and the version that this specification targets has no definition of the order of the arguments and their meaning. To handle the meaning of an argument, refer to it by position, as in `//dbg_value/value[2]`.

A debug record is never treated as a continuation line of the instruction before it.

The debug information that LLVM 18.1 actually writes is a call of an intrinsic, `call void @llvm.dbg.value(metadata i32 %1, metadata !3, metadata !DIExpression()), !dbg !4` [verified in official documentation: Source Level Debugging of LLVM 18.1.3 (`llvm/docs/SourceLevelDebugging.rst`) describes debug information as calls of intrinsics such as `llvm.dbg.declare`, and debug records such as `#dbg_value` do not appear], and this is converted into the `<call>` of section 10.7.

### 10.17 `va_arg`

```xml
<!-- %v = va_arg ptr %ap, i32 -->
<va_arg>
  <output>%v</output>
  <type>ptr</type>
  <input>%ap</input>
  <result_type>
    <type>i32</type>
  </result_type>
  <metadata/>
</va_arg>
```

`va_arg` returns a value of the specified type [verified in official documentation: LLVM 18.1.3 LangRef (`va_arg` Instruction)]. The IR printer of LLVM 18.1 writes `va_arg` in the order "typed operand, comma, type". The last type is the type of the instruction itself, that is, the result type [verified in the 18.1 source: `AsmWriter.cpp` writes `TypePrinter.print(I.getType(), Out)` last, and `parseVAArg` passes the last type to the creation of the `VAArgInst`]. This is not an operand, so it becomes `<result_type>`, described by putting `<type>` inside it, as for `<to>` (section 7.10).

Following section 2.4, `<type>` is the type of the operand written just after the opcode.

---

## 11. `<globals>`

```xml
<!-- @table = dso_local global [2 x [2 x i32]] [...], align 16 -->
<global>
  <name>@table</name>
  <kind>global</kind>
  <array>
    <len_info>
      <len>2</len>
      <len>2</len>
    </len_info>
    <type>i32</type>
    <value_info>...</value_info>
  </array>
  <align>16</align>
  <dso_local/>
  <attrs/>
  <metadata/>
</global>
```

The type is described with the core type elements of chapter 7, and the initializer is put **inside** that core type element. For a scalar global it goes inside `<var>`.

A global variable (`<kind>` is `global` or `constant`) has an initializer unless its linkage is `external` or `extern_weak`. The LangRef says that the definition of a global variable must be initialized [verified in official documentation: LLVM 18.1.3 LangRef (Global Variables)]. The IR parser of LLVM 18.1 also always reads an initializer when the linkage is not `external` or `extern_weak` [verified in the 18.1 source: `parseGlobal` of `LLParser.cpp` and `GlobalValue::isValidDeclarationLinkage`]. An input without an initializer, such as `@v = dllimport global i32`, is invalid input and the conversion is aborted (section 18.5). Whether there is an initializer is decided by whether the converted `<global>` has a `<value>` or a `<value_info>` outside `<metadata>` and `<attrs>`. Schematron (section 22.1) also treats it as an error by the same test.

```xml
<!-- @counter = dso_local local_unnamed_addr global i32 0, align 4 -->
<global>
  <name>@counter</name>
  <kind>global</kind>
  <var>
    <type>i32</type>
    <value>0</value>
  </var>
  <align>4</align>
  <dso_local/>
  <local_unnamed_addr/>
  <attrs/>
  <metadata/>
</global>
```

`<kind>` is one of `global` / `constant` / `alias` / `ifunc` [verified in the 18.1 source]. Modifier keywords such as the linkage are listed as empty elements, and after them come `<attrs>` for the attribute group references (section 9.3) and `<metadata>` for the metadata attachments, in this order. `<attrs>` and `<metadata>` are always output, even when their content is empty (section 6.2).

#### The items after the initializer

After the initializer, the IR printer of LLVM 18.1 writes `section`, `partition`, `code_model`, the sanitizer specifications, `comdat`, `align`, the metadata attachments and `#N` in this order, separated by commas [verified in the 18.1 source: `printGlobal`]. These are converted as follows, and up to `<align>` are put in order of appearance.

| IR | XML |
|---|---|
| `section ".data.x"` | `<section>.data.x</section>` |
| `partition "p1"` | `<partition>p1</partition>` |
| `code_model "large"` | `<code_model>large</code_model>` |
| `no_sanitize_address` and so on | Empty elements such as `<no_sanitize_address/>` |
| `comdat($c)` / `comdat` | `<comdat>$c</comdat>` / `<comdat/>` |
| `align 4` | `<align>4</align>` |
| `!dbg !0` | `<data>` inside `<metadata>` |
| `#0` | `<attribute>` inside `<attrs>` |

There are four sanitizer specifications, `no_sanitize_address` `no_sanitize_hwaddress` `sanitize_memtag` `sanitize_address_dyninit` [verified in the 18.1 source: `printGlobal` writes them]. A value in quotes has its quotes removed, as for `section`. The handling of `comdat` is the same as for functions (section 6.3).

The IR parser of LLVM 18.1 also reads the form in which attributes are written directly after a global variable, with the same `parseFnAttributeValuePairs` as for functions [verified in the 18.1 source: `parseGlobal`]. Both string attributes (`@g = global i32 7 "key"="value"`) and non-string attributes written without `,` (`@g = external global i32 align 4`, `@a = global i32 0 align 4`) are read as attributes. The `align 4` of the latter is different from `, align 4` (the alignment of the global variable): it goes into the set of attributes of the global variable and is not moved to the alignment field [verified in the 18.1 source: unlike the case of functions, `parseGlobal` and `validateEndOfModule` do not move the `Alignment` attribute of a global variable to the alignment] [verified with Clang 18.1.3: passing `@a = global i8 0 align 16` through `llvm-as` and `llvm-dis` gives `@a = global i8 0 #0` and `attributes #0 = { align=16 }`, and the output of llc (x86_64) has no `.p2align`].

The IR printer of LLVM 18.1 always writes the attributes of a global variable as `#N` [verified in the 18.1 source: `Out << " #" << Machine.getAttributeGroupSlot(Attrs)` in `printGlobal`], so the form written directly is a form that the IR printer does not write, and it does not appear in the output of Clang 18.1. In this specification, as for functions (section 6.3), attributes written directly are not made into elements and are reported as `<unparsed>` as written (chapter 18). The converter does not read these words as an initializer. A declaration (`external`, `extern_weak`) has no initializer [verified in the 18.1 source: `parseGlobal` does not read an initializer for a declaration linkage], so all the words after the type are attributes.

```xml
<!-- @g = global i32 7, align 4 "key"="value" -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <var><type>i32</type><value>7</value></var>
  <align>4</align>
  <attrs/>
  <metadata/>
  <unparsed>"key"="value"</unparsed>
</global>
```

```xml
<!-- @g = dso_local global i32 0, section ".data.x", partition "p1", code_model "large",
         no_sanitize_address, comdat($c), align 4, !dbg !0 #0 -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <var><type>i32</type><value>0</value></var>
  <section>.data.x</section>
  <partition>p1</partition>
  <code_model>large</code_model>
  <no_sanitize_address/>
  <comdat>$c</comdat>
  <align>4</align>
  <dso_local/>
  <attrs><attribute>#0</attribute></attrs>
  <metadata><data><name>!dbg</name><value>!0</value></data></metadata>
</global>
```

Items other than these are not output and are reported as `<unparsed>` (chapter 18).

Of the modifiers before `global` / `constant`, those that take an argument in parentheses become elements with the argument as content [verified in the 18.1 source: `thread_local(...)` and `addrspace(N)` are written before `global` / `constant`].

```xml
<!-- @g = internal addrspace(1) global [4 x i32] [...] -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <array>...</array>
  <internal/>
  <addrspace>1</addrspace>
  <attrs/>
  <metadata/>
</global>

<!-- @t = thread_local(initialexec) global i32 0, align 4 -->
<global>
  ...
  <thread_local>initialexec</thread_local>
  <attrs/>
  <metadata/>
</global>
```

When the initializer is an array constant of the form `[ ... ]`, `<value_info>` is put instead of `<value>` and it is decomposed dimension by dimension (section 11.1). A vector constant is also decomposed element by element with `<value_info>` (section 7.6). An initializer without `[ ]`, such as `zeroinitializer` and `c"..."` [verified in the 18.1 source], is put into `<value>` as it is. If the initializer is a constant expression, the element of the constant expression is put inside `<value>` (section 9.5).

#### The initializer of a structure

The initializer of a global variable is put inside the core type element. The initializer of a structure (`{ ... }`, or `<{ ... }>` for a packed structure) is decomposed by applying this rule to each member.

Before the decomposition, the initializer is matched against the type of the structure. If the number of elements, whether it is a packed structure, or the type of each element does not agree with the types of the members, it is invalid input and the conversion is aborted with an error (section 18.5). This is the same check that the IR parser of LLVM 18.1.3 makes [verified in the 18.1 source: `LLParser.cpp` gives the errors `initializer with struct type has wrong # elements`, `packed'ness of initializer and type don't match` and `element N of struct initializer doesn't match struct element type`]. A named structure is matched against the members of its type definition, and it is also an error if there is no type definition or the type is opaque.

- **Unnamed structure**: Inside each of the member elements made from the type, the initializer of that member is put. For a scalar member, `<value>` inside `<var>`; for an array member, `<value_info>` or `<value>` inside `<array>`; for a structure member, the same rules applied in a nested way
- **Named structure**: The reference side has no member elements, so the member elements are made from the type and value of each element written in the initializer and listed after `<type>`
- **When the initializer is not of the form `{ ... }`** (`zeroinitializer`, a constant expression and so on): It is not decomposed into members, and is put as written as `<value>` directly under `<structure>`, by the rule at the beginning of chapter 11. For an unnamed structure it is put after the member elements made from the type (which hold no value)

```xml
<!-- @g2 = global { i32, double } { i32 1, double 2.0 } -->
<structure>
  <var>
    <type>i32</type>
    <value>1</value>
  </var>
  <var>
    <type>double</type>
    <value>2.0</value>
  </var>
</structure>

<!-- @p = global %struct.P { i32 1, double 2.0 } -->
<structure>
  <type>%struct.P</type>
  <var>
    <type>i32</type>
    <value>1</value>
  </var>
  <var>
    <type>double</type>
    <value>2.0</value>
  </var>
</structure>

<!-- @m = global { i32, [4 x i8] } { i32 1, [4 x i8] zeroinitializer } -->
<structure>
  <var>
    <type>i32</type>
    <value>1</value>
  </var>
  <array>
    <len_info>
      <len>4</len>
    </len_info>
    <type>i8</type>
    <value>zeroinitializer</value>
  </array>
</structure>

<!-- @z = global %struct.P zeroinitializer -->
<structure>
  <type>%struct.P</type>
  <value>zeroinitializer</value>
</structure>

<!-- @b = global { i32, i8 } zeroinitializer  (an unnamed structure: <value> after the member elements) -->
<structure>
  <var>
    <type>i32</type>
  </var>
  <var>
    <type>i8</type>
  </var>
  <value>zeroinitializer</value>
</structure>
```

A packed structure has the same form, with the element name `<packed_structure>`.

For an unnamed structure, the types of the members are written in two places, the type (`{ i32, double }`) and the initializer (`{ i32 1, double 2.0 }`), but appear only once in the output. After the match above has confirmed that the two agree, the check of the remainder treats the types on the initializer side too as reflected by the `<type>` of the members (section 18.3).

#### `alias` and `ifunc`

`alias` and `ifunc` are not variables but new symbols that point to something existing [verified in official documentation: LLVM 18.1.3 LangRef (the sections Aliases and IFuncs)]. The aliasee is a global value (a function or a global variable) or a constant expression [verified in official documentation: LLVM 18.1.3 LangRef (the section Aliases)], and what an `ifunc` points to is decided by calling the resolver function at run time [verified in official documentation: LLVM 18.1.3 LangRef (the section IFuncs)].

The IR printer of LLVM 18.1 writes these as `alias type, aliasee` / `ifunc type, resolver`, followed by `, partition "…"`. The first type is the type of the value of the left-hand side [verified in the 18.1 source: `printAlias` / `printIFunc` write `getValueType()`]. The aliasee and the resolver are written with a type if they are not constant expressions, and without a type if they are [verified in the 18.1 source: `writeOperand(Aliasee, !isa<ConstantExpr>(Aliasee))`].

These are converted as follows.

- The left-hand side is `<name>`, as for other `<global>`
- The value type of `alias` and `ifunc` is described with the core type elements of chapter 7, like the type of `getelementptr` ("The value type of `alias` and `ifunc`" below). There is no initializer, so no `<value>` or `<value_info>` is put inside the core type element
- The aliasee is `<aliasee>` and the resolver `<resolver>`, with `<type>` and `<value>` if typed, and only `<value>` if a constant expression. A constant expression is put inside `<value>` as the element of the constant expression (section 9.5)
- `partition` becomes `<partition>`

```xml
<!-- @a = alias i32, ptr @g, partition "p2" -->
<global>
  <name>@a</name>
  <kind>alias</kind>
  <var>
    <type>i32</type>
  </var>
  <aliasee>
    <type>ptr</type>
    <value>@g</value>
  </aliasee>
  <partition>p2</partition>
  <attrs/>
  <metadata/>
</global>

<!-- @b = alias i8, getelementptr (i8, ptr @g, i64 1) -->
<global>
  <name>@b</name>
  <kind>alias</kind>
  <var>
    <type>i8</type>
  </var>
  <aliasee>
    <value>
      <getelementptr>
        <var>
          <type>i8</type>
        </var>
        <input>
          <ptr>@g</ptr>
        </input>
        <indices>
          <index>
            <type>i64</type>
            <value>1</value>
          </index>
        </indices>
      </getelementptr>
    </value>
  </aliasee>
  <attrs/>
  <metadata/>
</global>

<!-- @i = ifunc void (), ptr @res, partition "p3" -->
<global>
  <name>@i</name>
  <kind>ifunc</kind>
  <function>
    <type>void</type>
    <args/>
  </function>
  <resolver>
    <type>ptr</type>
    <value>@res</value>
  </resolver>
  <partition>p3</partition>
  <attrs/>
  <metadata/>
</global>
```

##### The value type of `alias` and `ifunc`

| Value type | Example | XML |
|---|---|---|
| Scalar | `i32` | `<var><type>i32</type></var>` |
| Array | `[2 x [3 x i32]]` | `<array>` (2 and 3 in `<len_info>`, `<type>i32</type>`) |
| Vector | `<4 x float>` | `<vector><len>4</len><type>float</type></vector>` |
| Named type | `%struct.P` | `<structure><type>%struct.P</type></structure>` |
| Unnamed structure | `{ i32, %struct.P }` | The members listed inside `<structure>` |
| Function | `void (i32, ptr)` | `<function>` |

A named type is put into the `<type>` of `<structure>` as its type name, as elsewhere (section 5.5). The same holds for type names that appear as elements of an array or members of an unnamed structure.

A function type has the return type as `<type>`, the parameter types as `<arg><type>` inside `<args>`, and the `...` of a variable argument list as `<vararg/>`. The form is aligned with `<define>` (section 6.2). The return type and the parameter types are described by the rules of section 7.10.

```xml
<!-- %struct.P = type { i32, double }
     @ps = global [2 x %struct.P] zeroinitializer
     @ps2 = alias [2 x %struct.P], ptr @ps -->
<global>
  <name>@ps2</name>
  <kind>alias</kind>
  <array>
    <len_info>
      <len>2</len>
    </len_info>
    <type>
      <structure>
        <type>%struct.P</type>
      </structure>
    </type>
  </array>
  <aliasee>
    <type>ptr</type>
    <value>@ps</value>
  </aliasee>
  <attrs/>
  <metadata/>
</global>

<!-- @fv = alias i32 (ptr, ...), ptr @fvar -->
<global>
  <name>@fv</name>
  <kind>alias</kind>
  <function>
    <type>i32</type>
    <args>
      <arg>
        <type>ptr</type>
      </arg>
      <vararg/>
    </args>
  </function>
  <aliasee>
    <type>ptr</type>
    <value>@fvar</value>
  </aliasee>
  <attrs/>
  <metadata/>
</global>
```

The IR of this example consists of 3 lines, and the lines of the type definition and the global variable are converted into `<ident_struct>` and another `<global>`. These 3 lines pass `llvm-as` 18.1.3, and `llvm-dis` writes the same 3 lines. The example of `@fv` was confirmed to pass `llvm-as` with `@fvar` supplied as `define i32 @fvar(ptr %p, ...)`.

`<aliasee>` and `<resolver>` have different element names because `<aliasee>` is what is pointed to itself, whereas `<resolver>` is not what is pointed to but the function called to decide what is pointed to.

`<attrs>` and `<metadata>` are output in line with other `<global>`. The IR printer of LLVM 18.1.3 (`printAlias` / `printIFunc`) writes neither attribute group references nor metadata attachments, so these are always empty [verified in the 18.1 source].

### 11.1 `<value_info>`

When the initializer is an array constant of the form `[ ... ]`, `<value_info>` is output instead of `<value>`, and it is decomposed dimension by dimension. The decomposition is a repetition that peels off one level at a time from the outside, and does not depend on the number of dimensions.

**Procedure**

1. Remove the outermost `[ ]` and split into elements at the top-level commas
2. If the split elements are not arrays, this is the innermost level. For each element, make the core type element that expresses that element (`<var>` for a scalar), put the value inside it, list them directly under `<value_info>`, and finish
3. If they are arrays, do the following for each element
4. Make `<len_info>` and `<type>` (section 7.2) from the type at the head of the element (`[2 x i32]` and so on) and put them directly under `<value_info>`
5. If the value part that follows is `[ ... ]`, make a `<value_info>` and go back to 1
6. If the value part is not `[ ... ]` but written as one value (`zeroinitializer`, `c"..."`, `undef` and so on), put it into `<value>` as written

So the child elements of `<value_info>` are one of the following.

| Level | Child elements |
|---|---|
| Innermost | A core type element for each element (`<var>`, `<vector>`, `<structure>`, `<packed_structure>`). The value goes inside it |
| Other | For each element, a triple of `<len_info>`, `<type>`, and `<value_info>` or `<value>` |

The content of each element at the innermost level is made by the same rules as the initializer of a global variable. A scalar is `<var><type>…</type><value>…</value></var>`, and a structure is matched against its type and decomposed member by member, as in "The initializer of a structure" of chapter 11.

**One-dimensional example**

```xml
<!-- @a = global [2 x double] [double 1.0, double 2.0]
     the part of <value_info> that is put inside <array> -->
<value_info>
  <var>
    <type>double</type>
    <value>1.0</value>
  </var>
  <var>
    <type>double</type>
    <value>2.0</value>
  </var>
</value_info>
```

**Two-dimensional example**

```xml
<!-- @t = global [2 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4]] -->
<value_info>
  <len_info>
    <len>2</len>
  </len_info>
  <type>i32</type>
  <value_info>
    <var>
      <type>i32</type>
      <value>1</value>
    </var>
    <var>
      <type>i32</type>
      <value>2</value>
    </var>
  </value_info>
  <len_info>
    <len>2</len>
  </len_info>
  <type>i32</type>
  <value_info>
    <var>
      <type>i32</type>
      <value>3</value>
    </var>
    <var>
      <type>i32</type>
      <value>4</value>
    </var>
  </value_info>
</value_info>
```

**Example where an inner element is written as one value**

```xml
<!-- @names = global [2 x [3 x i8]] [[3 x i8] c"ab\00", [3 x i8] zeroinitializer] -->
<value_info>
  <len_info>
    <len>3</len>
  </len_info>
  <type>i8</type>
  <value>c"ab\00"</value>
  <len_info>
    <len>3</len>
  </len_info>
  <type>i8</type>
  <value>zeroinitializer</value>
</value_info>
```

**Example with structures as elements**

```xml
<!-- %struct.P = type { i32, double }
     @ps = global [2 x %struct.P] [%struct.P { i32 1, double 2.0 }, %struct.P zeroinitializer] -->
<value_info>
  <structure>
    <type>%struct.P</type>
    <var>
      <type>i32</type>
      <value>1</value>
    </var>
    <var>
      <type>double</type>
      <value>2.0</value>
    </var>
  </structure>
  <structure>
    <type>%struct.P</type>
    <value>zeroinitializer</value>
  </structure>
</value_info>
```

**Three-dimensional example**

Input:

```llvm
@cube = global [2 x [2 x [2 x double]]] [[2 x [2 x double]] [[2 x double] [double 1.0, double 2.0], [2 x double] [double 3.0, double 4.0]], [2 x [2 x double]] [[2 x double] [double 5.0, double 6.0], [2 x double] [double 7.0, double 8.0]]], align 16
```

The IR printer of LLVM 18.1 writes the definition of a global variable on one line [verified in the 18.1 source: `printGlobal`], and the converter also reads one line as one definition, so the input is shown on one line.

Output:

```xml
<global>
  <name>@cube</name>
  <kind>global</kind>
  <array>
    <len_info>
      <len>2</len>
      <len>2</len>
      <len>2</len>
    </len_info>
    <type>double</type>
    <value_info>
      <len_info>
        <len>2</len>
        <len>2</len>
      </len_info>
      <type>double</type>
      <value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>1.0</value>
          </var>
          <var>
            <type>double</type>
            <value>2.0</value>
          </var>
        </value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>3.0</value>
          </var>
          <var>
            <type>double</type>
            <value>4.0</value>
          </var>
        </value_info>
      </value_info>
      <len_info>
        <len>2</len>
        <len>2</len>
      </len_info>
      <type>double</type>
      <value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>5.0</value>
          </var>
          <var>
            <type>double</type>
            <value>6.0</value>
          </var>
        </value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>7.0</value>
          </var>
          <var>
            <type>double</type>
            <value>8.0</value>
          </var>
        </value_info>
      </value_info>
    </value_info>
  </array>
  <align>16</align>
  <attrs/>
  <metadata/>
</global>
```

The `<len_info>` of each triple is the type of that element resolved by the procedure of section 7.1. At the outermost level the type of the element is `[2 x [2 x double]]` with two dimensions left, so there are two `<len>`, and one level inside it is `[2 x double]`, so there is one `<len>`.

---

## 12. `<declarations>`

It holds a `declare` line. The structure of the child elements is the same as for `<define>`, but there is no `<block>`. `<Function_Attrs>` is always output as the last child element, as for `<define>`.

```xml
<declarations>
  <declare>
    <type>i32</type>
    <func_name>@g</func_name>
    <args>
      <arg><type>i32</type></arg>
    </args>
    <dso_local/>
    <local_unnamed_addr/>
    <attrs>
      <attribute>#1</attribute>
    </attrs>
    <metadata/>
    <Function_Attrs description="nounwind"/>
  </declare>
</declarations>
```

`<declare>` has no blocks, so the last three are always `<attrs>` `<metadata>` `<Function_Attrs>`, not counting an element-level `<unparsed>` (section 18.2).

---

## 13. Attribute groups

```xml
<!-- attributes #0 = { noinline nounwind memory(argmem: readwrite) "frame-pointer"="all"
                        "no-trapping-math"="true" "uniform-work-group-size" } -->
<attribute_groups>
  <attribute_group>
    <id>#0</id>
    <noinline/>
    <nounwind/>
    <memory>
      <default>none</default>
      <argmem>readwrite</argmem>
      <inaccessiblemem>none</inaccessiblemem>
    </memory>
    <string_attr>
      <key>frame-pointer</key>
      <value>all</value>
    </string_attr>
    <string_attr>
      <key>no-trapping-math</key>
      <value>true</value>
    </string_attr>
    <string_attr>
      <key>uniform-work-group-size</key>
    </string_attr>
  </attribute_group>
</attribute_groups>
```

The attributes inside the `{ }` of `attributes #N = { ... }` are made into elements one by one in the order written and listed after `<id>`. An attribute without a value is an empty element of the same name, and an attribute that takes an argument in parentheses (`uwtable(sync)` and so on) is an element with the content of the parentheses as its content. However, `memory`, `allocsize`, `vscale_range`, `allockind` and `nofpclass` have their arguments decomposed (section 6.3). An attribute of the form `name=value` is also an element with the value as its content (`alignstack=16` → `<alignstack>16</alignstack>`). The IR printer of LLVM 18.1 writes four attributes in this form inside an attribute group, `align=N`, `alignstack=N`, `dereferenceable=N` and `dereferenceable_or_null=N`, and outside an attribute group writes them as `align N`, `alignstack(N)`, `dereferenceable(N)` and `dereferenceable_or_null(N)` respectively [verified in the 18.1 source: `Attribute::getAsString` of `llvm/lib/IR/Attributes.cpp` writes differently according to whether it is inside an attribute group].

Each string attribute in quotes becomes a `<string_attr>`, with the key in `<key>` and the value in `<value>`. For the form with only `"key"`, `<value>` is not output. The key and the value have their quotes removed, and their content is kept as written. If `"key"=""` is written, it becomes the empty element `<value/>`.

The key and the value are made the content of elements, not the name and value of an XML attribute, because any string can be written as a key. The IR parser of LLVM 18.1.3 accepts any string constant as the key of a string attribute [verified in the 18.1 source: `parseStringAttribute` takes `Lex.getStrVal()` as the key as it is]. So a key that contains characters that cannot be used in an XML name, such as white space and `:`, can be written as far as the syntax goes. Clang 18.1.3 too sometimes writes such keys. A function with `declare simd` of OpenMP gets an attribute with a key such as `"_ZGVbN4v_function-name"`, which contains the function name [verified in the 18.1 source: `clang/lib/CodeGen/CGOpenMPRuntime.cpp` includes `Fn->getName()` in the key], and the function name can be made any string with `__asm__("…")`. The cc1 option `-default-function-attr` also attaches an attribute with any key [verified in the 18.1 source: `clang/lib/CodeGen/CGCall.cpp`] [verified with Clang 18.1.3: `"_ZGVbN4v_my func:1"` is written with `__asm__("my func:1")` and `#pragma omp declare simd`, and `"my key:x"="1"` with `-Xclang -default-function-attr -Xclang "my key:x=1"`].

Note that the IR parser of LLVM 18.1.3 registers the form with only `"key"` as an attribute whose value is the empty string [verified in the 18.1 source: `parseStringAttribute` calls `B.addAttribute(Attr, Val)` with an empty `Val` when there is no `=`]. So `"key"` and `"key"=""` are the same attribute inside LLVM. The IR printer of LLVM 18.1 writes a string attribute with an empty value in the form `"key"`, and does not write the form `"key"=""` [verified in the 18.1 source: `Attribute::getAsString` of `llvm/lib/IR/Attributes.cpp` adds `="value"` only when the value is not empty] [verified with Clang 18.1.3: a round trip of `"key"=""` through `llvm-as` and `llvm-dis` writes `"key"`]. This specification keeps the forms written distinct.

Anything that fits none of these is not made into an element and is reported as `<unparsed>` (chapter 18).

---

## 14. Metadata

There are two kinds of module-level metadata lines, named (`!llvm.module.flags = !{...}` and so on, section 14.1) and numbered (`!0 = ...`, section 14.2), and both are listed inside the section element `<metadata_defs>` (chapter 3) in the order of the input. Metadata attached to instructions and functions (`!dbg !5` and so on) is the `<metadata>` of section 9.4.

### 14.1 `<named_metadata>`

This is metadata with a name, such as `!llvm.module.flags`. The value is always of the form `!{ ... }` [verified in the 18.1 source: `parseNamedMetadata`]. Any other value (`!llvm.foo = !"bar"` and so on) is invalid input, and the conversion is aborted (section 18.5). The content is a list of references `!N` to other metadata nodes, but the IR parser of LLVM 18.1 also accepts `!DIExpression(...)` written directly [verified in the 18.1 source]. Inside `<nodes>`, each element separated at the top-level commas is listed as a `<node>`.

```xml
<!-- !llvm.module.flags = !{!0, !1} -->
<named_metadata>
  <name>!llvm.module.flags</name>
  <nodes>
    <node>!0</node>
    <node>!1</node>
  </nodes>
</named_metadata>
```

`!llvm.dbg.cu = !{}` with no reference at all becomes `<nodes/>`.

### 14.2 `<metadata_def>`

This is the definition of metadata identified by a number, such as `!0 = ...`.

The keyword written before the `!` of the right-hand side is put into the `storage` attribute. It is the information that corresponds to `StorageType { Uniqued, Distinct, Temporary }` of LLVM [verified in the 18.1 source: `enum StorageType { Uniqued, Distinct, Temporary };` in `llvm/include/llvm/IR/Metadata.h`], and only `distinct` appears in textual IR [verified in the 18.1 source: the only keyword that `parseStandaloneMetadata` accepts before `!` is `distinct`]. A node without the attribute is uniqued.

```xml
<!-- !9 = distinct !{!9, !0} -->
<metadata_def storage="distinct">
  <name>!9</name>
  <mdtuple>
    <elem>!9</elem>
    <elem>!0</elem>
  </mdtuple>
</metadata_def>
```

The child elements that follow `<name>` take one of three forms according to the form of the right-hand side.

**`!{ ... }`** — `<mdtuple>` is put, and each element separated at the top-level commas is listed as an `<elem>`. In the terms of LLVM, `!{ ... }` is an MDTuple, which together with the specialized nodes such as `!DISubprogram(...)` is a kind of MDNode [verified in the 18.1 source: in `parseStandaloneMetadata`, `!{ ... }` is parsed by `parseMDTuple` and the specialized nodes by `parseSpecializedMDNode`, and both are handled as `MDNode`]. The element name takes the narrower name so that the two are not confused. Each element is one value [verified in the 18.1 source: `parseMDNodeVector` reads each element one at a time as `null` or with `parseMetadata`], and the content of `<elem>` is described as follows according to the form of the element.

- **A typed value** (`i32 7`, `[2 x i32] [i32 1, i32 2]`, `ptr getelementptr (...)` and so on): `<type>` and `<value>` are put inside `<elem>`. `<type>` is described by the rules of section 7.10 and `<value>` by the rules of section 9.5. `i32 7` becomes `<type>i32</type><value>7</value>`, an aggregate constant becomes a core type element and `<value_info>` inside `<value>`, and a constant expression becomes the element of the constant expression inside `<value>`
- **`!DIExpression(...)`**: `<DIExpression>` is put inside `<elem>`, with the arguments listed as `<value>`
- **`!N`, `!"string"`, `null`**: kept as text

The only nodes that the IR printer of LLVM 18.1.3 writes directly in the position of an element are `DIExpression` and `DIArgList`, and the other nodes are written as references `!N` [verified in the 18.1 source: `WriteAsOperandInternal` of `AsmWriter.cpp`]. `DIArgList` can be used only inside a function [verified in the 18.1 source: `parseDIArgList` requires the function state], so it does not appear among the elements of `!N = ...`. The IR parser also accepts `!{ ... }` written directly in the position of an element [verified in the 18.1 source: `parseMetadata`], but the IR printer of LLVM 18.1.3 writes it as a separate node with `!N` [verified with Clang 18.1.3: a round trip through `llvm-as` and `llvm-dis` separates it into `!1`]. When it is written directly, that element is kept as text.

```xml
<!-- !0 = !{i32 7, !"Dwarf Version", i32 5} -->
<metadata_def>
  <name>!0</name>
  <mdtuple>
    <elem>
      <type>i32</type>
      <value>7</value>
    </elem>
    <elem>!"Dwarf Version"</elem>
    <elem>
      <type>i32</type>
      <value>5</value>
    </elem>
  </mdtuple>
</metadata_def>
```

`!1 = !{}` with no elements becomes `<mdtuple/>`.

**`!7` or `!"string"`** — It is a single value, so `<value>` is put directly under `<metadata_def>` without `<mdtuple>` in between. **However, the IR parser of LLVM 18.1 does not accept this form as the right-hand side of numbered metadata** [verified in the 18.1 source: `parseStandaloneMetadata` accepts only a specialized node or `!{ ... }` after `distinct`]. So this form does not appear in the IR of LLVM 18.1, and the definition of this item and the example below are for syntax that does not exist in LLVM 18.1.

```xml
<!-- !2 = !"clang version 18.1.0" -->
<metadata_def>
  <name>!2</name>
  <value>!"clang version 18.1.0"</value>
</metadata_def>
```

**`!identifier( ... )`** — The identifier is the element name (the leading `!` cannot be used in an XML element name and is removed). An identifier here is a sequence that begins with a letter or `_` and consists of letters, digits and `_` [verified in the 18.1 source: the 31 names of the specialized nodes defined in `llvm/include/llvm/IR/Metadata.def` (from `DILocation` to `DIGenericSubrange`) all consist of letters only, and `parseSpecializedMDNode` of `LLParser.cpp` does not accept a name not in this list, giving the error `expected metadata type`]. The identifier of `!DISubprogram(...)` is `DISubprogram`. The inside of the parentheses is separated at the top-level commas, and for the form `key: value` the key is the element name and the value the content. A positional argument without a key becomes `<value>`. [verified in the 18.1 source: the fields of the specialized nodes have the form `name: value`, and the arguments of `DIExpression` are written as positional arguments]

A field whose name is `value` (`value: 0` of `!DIEnumerator(name: "A", value: 0)` and so on) also becomes `<value>` by the rule that the key is the element name, so it has the same element name as a positional argument. However, the two can be told apart by the kind of the node. The only specialized nodes that take positional arguments are `DIExpression` and `DIArgList`, and neither has fields of the form `name: value`. The other specialized nodes take only fields of the form `name: value` and have no positional arguments [verified in the 18.1 source: of the 31 parsing functions for the specialized nodes in `LLParser.cpp`, `parseDIExpression` and `parseDIArgList` only read values separated by commas, `parseDIAssignID` takes no arguments, and the remaining 28 all read only the form `name: value` with `PARSE_MD_FIELDS()`]. So a `<value>` inside `<DIExpression>` is a positional argument, and a `<value>` inside any other specialized node is the `value:` field. `DIArgList` appears only as a metadata argument inside a function, and its arguments are `<arg>`, not `<value>` (section 9.5).

```xml
<!-- !4 = distinct !DISubprogram(name: "main_kernel0", scope: !5, file: !5, line: 12, unit: !6, spFlags: DISPFlagDefinition) -->
<metadata_def storage="distinct">
  <name>!4</name>
  <DISubprogram>
    <name>"main_kernel0"</name>
    <scope>!5</scope>
    <file>!5</file>
    <line>12</line>
    <unit>!6</unit>
    <spFlags>DISPFlagDefinition</spFlags>
  </DISubprogram>
</metadata_def>

<!-- !8 = !DIExpression(DW_OP_plus_uconst, 4) -->
<metadata_def>
  <name>!8</name>
  <DIExpression>
    <value>DW_OP_plus_uconst</value>
    <value>4</value>
  </DIExpression>
</metadata_def>
```

The values of the fields are kept as they are, quotes included. The `<name>` inside `<DISubprogram>` is different from the `<name>` directly under `<metadata_def>` (the identifier of the node itself).

---

## 15. `<module_asms>`

`module asm "..."` is inline assembly attached to the whole module. The IR printer of LLVM 18.1.3 splits the assembly string of the module at line feeds and writes each line as `module asm "..."`, after the `target` lines and before the type definitions [verified in the 18.1 source: `printModule`].

One line becomes one `<module_asm>`, holding the content without the quotes, as written. The `<module_asm>` elements are gathered in the section element `<module_asms>`.

```xml
<!-- module asm "nop"
     module asm ".globl foo" -->
<module_asms>
  <module_asm>nop</module_asm>
  <module_asm>.globl foo</module_asm>
</module_asms>
```

---

## 16. `<comdats>`

A comdat definition `$name = comdat selection-kind` becomes `<comdat>`, with the name in `<name>` and the selection kind in `<selection>`. The `<comdat>` elements are gathered in the section element `<comdats>`. There are five selection kinds, `any` `exactmatch` `largest` `nodeduplicate` `samesize` [verified in the 18.1 source: `Comdat::print`]. It is a value of which exactly one of the five is always present, so it is the content of `<selection>`, not an empty element. A line with any other selection kind is not converted and is left in a module-level `<unparsed>` (section 18.1).

```xml
<!-- $c = comdat any -->
<comdats>
  <comdat>
    <name>$c</name>
    <selection>any</selection>
  </comdat>
</comdats>
```

The `comdat($c)` of a function or a global variable (section 6.3, chapter 11) refers to this `<name>`.

---

## 17. The module summary

A line that begins with `^number = `, such as `^0 = module: (...)`, is an entry of the module summary (`ModuleSummaryIndex`). The IR printer of LLVM 18.1.3 writes them with `printModuleSummaryIndex`, and there are six kinds of entries, `module:`, `gv:`, `typeid:`, `typeidCompatibleVTable:`, `flags:` and `blockcount:` [verified in the 18.1 source: `printModuleSummaryIndex` of `AsmWriter.cpp`. The parsing is `parseSummaryEntry` of `LLParser.cpp`]. `printModuleSummaryIndex` is called only by `ModuleSummaryIndex::print`, and is not called from `Module::print` (`printModule`), which writes the IR module [verified in the 18.1 source]. Clang 18.1.3 writes these lines at the end of the `.ll` when `-flto=thin` or `-flto=full` is added to `-S -emit-llvm`. Without them it does not write them [verified with Clang 18.1.3] [verified in the 18.1 source: when writing `.ll` (`Backend_EmitLL`), `clang/lib/CodeGen/BackendUtil.cpp` tells `PrintModulePass` to write the summary when preparing for ThinLTO, and when `shouldEmitRegularLTOSummary` (preparing for LTO, with a target vendor other than Apple) is true]. The `gv:`, `typeid:` and `typeidCompatibleVTable:` lines have a comment `; guid = ...` [verified in the 18.1 source: `printModuleSummaryIndex` writes `; guid = ` and the GUID at the end of the `typeid:` and `typeidCompatibleVTable:` lines, and `printSummaryInfo` at the end of the `gv:` lines. On a `gv:` line it is added when the name of the value is known].

The summary is not the IR module itself, so the content of the entries is not converted into elements. If it was in the input, one `<summary>` is put as the last child element of the root element, and each line is listed inside it as a `<line>` in the order of the input. A `<line>` holds the line including the comment at its end (`; guid = ...` and so on). The comment is kept as written. In the code part, the white space between tokens is normalized to the form of the IR printer (separated by `, ` and `: `, no space inside parentheses, 1 space before and after `=`, 1 space before the comment), and the white space at the beginning of the line is removed (section 18.6). A comment-only line just before a summary line, and a comment-only line at the end of the file after the last summary line, are also not made into `<comment>` but into `<line>`, with the white space at the beginning of the line removed (section 3.1). So a `<line>` of `<summary>` is either a line that begins with `^number = ` or a comment-only line that begins with `;`. If there are no summary lines, `<summary>` is not output.

Even when the summary lines are in the middle of the input, `<summary>` is put at the end of the root element and all the summary lines are gathered in it. The IR printer of LLVM 18.1.3 always writes the summary lines after the module (see above), so the only input whose positions change with this handling is one in which summary lines were written in the middle. Note that the IR parser of LLVM 18.1.3 maps the `name:` of a `gv:` line to a global variable or function defined before that line, and so treats a `gv:` line written before the definition of the name as an error [verified in the 18.1 source: the error `Reference to undefined global` of `LLParser.cpp`] [verified with Clang 18.1.3: `llvm-as` reports this error]. So even when all the summary lines are gathered after the module, a `gv:` line comes after the definition of the name it refers to, and an input that the IR parser of LLVM 18.1.3 accepts remains accepted.

```xml
<!-- Input:
     ^0 = module: (path: "a.o", hash: (0, 0, 0, 0, 0))
     ; a note
     ^1 = gv: (name: "f", summaries: (...)) ; guid = 14740650423002898831
     ^2 = flags: 8 -->
<LLVM-IRML>
  ...
  <summary>
    <line>^0 = module: (path: "a.o", hash: (0, 0, 0, 0, 0))</line>
    <line>; a note</line>
    <line>^1 = gv: (name: "f", summaries: (...)) ; guid = 14740650423002898831</line>
    <line>^2 = flags: 8</line>
  </summary>
</LLVM-IRML>
```

`summaries: (...)` is an omission. The `; guid = ...` at the end of a line stays inside `<line>` as part of the line, and a comment-only line (`; a note`) becomes a separate `<line>` that begins with `;`, so the two can be told apart. `<line>` is the content of an element, so a line that contains `--` (when a file name contains `--` and so on) can also be put in as it is, without inserting a space. `14740650423002898831` is the value that Clang 18.1.3 wrote for the function `f` [verified with Clang 18.1.3: the output of converting `void f(void){}` with `-O1 -flto=thin -S -emit-llvm`].

---

## 18. Handling of input outside the guaranteed range

This chapter defines the handling of input outside the range for which the conversion is guaranteed (section 1.1). A place that the converter does not support is left in the XML as `<unparsed>` (sections 18.1 to 18.4). For input that this specification defines as an error, the conversion is aborted (section 18.5). In an implementation, ways of writing that the IR printer does not write should also be converted as far as possible. Their handling is given in section 18.6 as a reference for implementations.

`<unparsed>` expresses input that could not be fully converted. `<unparsed>` appears in two forms, module level and element level.

**That this element is not output anywhere confirms that the input was converted without anything being dropped.** Put the other way, a place where `<unparsed>` appears is a place that the converter does not support.

### 18.1 Module level

A line that fell under none of the rules is kept in a section element directly under the root.

```xml
<!-- source_filename "a.c" -->
<unparsed>
  <line>source_filename "a.c"</line>
</unparsed>
```

This example is a `source_filename` line that does not fit the form of chapter 4 because `=` is missing.

`<line>` holds one line of the `.ll` as it is. Neither the comment, the indentation nor the white space inside the line is removed, and the rewriting of white space and names of section 18.6 is not done either. So the content of `<line>` and the original line agree completely, and a `<line>` of a module-level `<unparsed>` comes back as a line of IR as it is in the reverse conversion. However, for a statement made by joining several lines, or statements divided from one line, under section 18.6, the one statement after the joining or dividing is a `<line>`. Also, raw control characters and non-ASCII characters inside strings and names, and characters that cannot be written in XML 1.0, are written as `\XX`, as in section 18.6.

### 18.2 Element level

When a line was recognized as a line but a part of it was left that was not reflected in the output, `<unparsed>` is put as a child of that element, holding **the part not reflected, as the original text**. The content of an element-level `<unparsed>` does not come back into the IR in the reverse conversion, because which element it belongs to is not decided (outside the scope of reversibility of section 1.1).

The original text is the text before the rewriting of white space and names of section 18.6. For example, `memory ( none )` is put in as `memory ( none )`, and `@"h"` as `@"h"`. However, as in section 18.1, for a statement made by joining several lines it is taken from the text after the joining. Raw control characters and non-ASCII characters inside strings and names, and characters that cannot be written in XML 1.0, are also written as `\XX`, as in section 18.1.

```xml
<!-- call void @h() readonly -->
<call>
  <type>void</type>
  <func_name>@h</func_name>
  <args/>
  <attrs/>
  <metadata/>
  <unparsed>readonly</unparsed>
</call>
```

`readonly` in this example is a function attribute written directly after the arguments of a call (section 10.7), and moreover in an old way of writing (section 18.6). `llvm-as` 18.1.3 accepts this form, replaces it with `memory(read)` and gathers it into an attribute group, but the IR printer of LLVM 18.1 does not write this form, so it is reported as `<unparsed>`.

When there are several parts not reflected at separate positions, one `<unparsed>` for each consecutive part is listed in the order of appearance in the input.

```xml
<!-- define void @f() "a"="1" #0 "b"="2" { -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <attrs><attribute>#0</attribute></attrs>
  <metadata/>
  <block>...</block>
  <unparsed>"a"="1"</unparsed>
  <unparsed>"b"="2"</unparsed>
  <Function_Attrs/>
</define>
```

`"a"="1"` and `"b"="2"` in this example are string attributes written directly on the function (section 6.3), and the `#0` between them is reflected in `<attrs>`, so there are two `<unparsed>`. `llvm-as` 18.1.3 accepts this form, but the IR printer of LLVM 18.1 writes the attributes gathered into an attribute group [verified with Clang 18.1.3].

The elements that can have `<unparsed>` are instructions (including the undefined instructions of section 10.15), debug records (section 10.16), `<define>`, `<declare>`, `<global>`, `<ident_struct>`, `<ident_packed_struct>`, `<attribute_group>`, `<metadata_def>`, `<named_metadata>`, `<uselistorder>` and `<uselistorder_bb>`. For `<module_asm>` and `<comdat>`, a line that does not fit the defined form (chapters 15 and 16) becomes a module-level `<unparsed>` of section 18.1, so they have no element-level `<unparsed>`. The position is always among the last child elements, but for `<define>` and `<declare>` it is just before `<Function_Attrs>`, so as to keep that last.

The unit of the check is a syntactic element. An instruction over several lines is checked as the one joined instruction, and for `<define>` only the header is checked (the instructions of the body are each checked separately). Comments are not checked.

### 18.3 How it is decided

The part of the input text that has no corresponding description anywhere in the output is called the "part not consumed".

1. From the generated subtree, take out all the element names, text contents and attribute values. However, for an attribute whose value is `true`, take out the attribute name, not the value (because `vscale="true"` expresses `vscale` in the source)
2. In order from the longest, find one occurrence in the input that is **not yet matched** and match it. Matches are made only at token boundaries, so `i32` never matches part of `@foo_i32`
3. One output corresponds to only one occurrence in the input. So when the same word is written twice and appears only once in the output, the remaining one is reported
4. Take out the ranges of consecutive unmatched characters, and drop the separators left at both ends (`,` `=`, empty `()`, unbalanced brackets, structural words)
5. If the remaining range is only structural words and symbols, it is not reported

The following are regarded as consumed even if they do not appear in the output.

| Kind | Example | Reason |
|---|---|---|
| Structural words | `x` `to` `label` `type` `attributes` `...` | Expressed by the shape of the XML |
| The name of a named type | `%class.bm1` | Output in the `<type>` of `<structure>` (section 5.5) |
| The types of the elements of the initializer of a structure | `i32` of `{ i32 1, double 2.0 }` | For an unnamed structure, after confirming that they agree with the types of the members, they are regarded as reflected by the `<type>` of the members (chapter 11) |
| Separator symbols | `,` `=` `()` `!` | The corresponding structure has been consumed |

This decision is a detection of omissions, not a guarantee of the correctness of the result of the conversion. It only confirms that each part of the input corresponds to somewhere in the output, so a value that went into the wrong element is not detected.

### 18.4 Reporting `<unparsed>`

When there is `<unparsed>` in even one place, the converter by default does not output an XML, reports the list of the places, and stops. When it is told to output an XML that contains `<unparsed>`, it outputs the XML with `<unparsed>` without reporting. How this is specified and the form of the report are left to be defined by the implementation.

### 18.5 Aborting with an error

`<unparsed>` is a mechanism that goes on processing even when part of the input cannot be converted and reports all the places that could not be converted (sections 18.1 to 18.4). Apart from this, when input that this specification defines as an error is received, the conversion itself is aborted. At present the following are of this kind.

- A type definition whose right-hand side is not a structure type (section 5.4)
- An initializer of a structure or a constant of a structure that does not agree with the type of the structure (chapter 11, section 9.5)
- A constant expression of a comparison or a binary operation whose two operands differ in type (section 9.5)
- A `catchswitch` / `cleanupret` in which what follows `unwind` is neither `to caller` nor `label %bb` (section 10.14)
- A target extension type of a form that the IR parser of LLVM 18.1 does not accept (section 7.3)
- A typed pointer (section 7.3)
- An attribute argument of a wrong form (`memory` `nofpclass` `allocsize` `vscale_range` `allockind`, section 6.3)
- A `source_filename` or `target` line after another statement (chapter 4)
- A block that does not end with a terminator instruction, a function without a block, an instruction or a label after a `uselistorder` inside a function, a function without `}` (chapter 8)
- A global variable without an initializer (chapter 11)
- A named metadata whose value is not of the form `!{ ... }` (section 14.1)

A converter that receives invalid input aborts without outputting an XML.

Also, when the content of an element of the result of the conversion would come to contain a delimiter outside the exceptions of section 3.2, the converter aborts in the same way, as an error of the converter.

Apart from the input that this section defines as an error and the rules of the schema of chapter 22, neither the converter nor the schema checks the constraints of LLVM. The constraints here are the constraints of meaning that the LangRef defines for each instruction and each piece of syntax (the consistency of the types of operands, the ranges of values, which combinations are allowed, required fields, the conditions for undefined behavior and so on), at whatever stage LLVM checks them. In `llvm-as` of LLVM, the IR parser (`LLParser`) checks and rejects part of the constraints of meaning while parsing the `.ll` (the combinations of types of casts, a mismatch of types between the use side and the definition side, required fields of `!DICompileUnit(...)` and the like, the upper limit of `align`, the combinations of orderings of `cmpxchg`, the values of the data layout string and so on), and after the parsing the Verifier (`verifyModule` of `llvm/lib/IR/Verifier.cpp`) checks the rest and rejects input that fails with `assembly parsed, but does not verify as correct!` and the exit code 1 [verified in the 18.1 source: `llvm/tools/llvm-as/llvm-as.cpp` calls `verifyModule` after the parsing. The beginning of `Verifier.cpp` and "`verify`: Module Verifier" of `llvm/docs/Passes.rst` list the items the Verifier checks: that both operands of a binary operation have the same type, that a `phi` has a pair for each predecessor block, that a block ends with a terminator instruction, the types of the arguments and return values of intrinsics and so on]. What the IR parser checks while parsing, what the Verifier checks, and what neither checks (IR that `llvm-as` accepts but that is wrong in meaning or is undefined behavior) are all outside what this specification checks. This specification maps the syntax of the IR onto the structure of XML, and input that violates these constraints is also converted according to the form of its syntax and can be valid against the schema of chapter 22. The reverse conversion likewise brings it back into IR according to the form of the syntax, so the violation of the constraints stays as it is (the reversibility of section 1.1 is defined only for IR that `llvm-as` of LLVM 18.1 accepts). Whether the IR is correct as LLVM is to be confirmed with `llvm-as` before and after the conversion (chapter 23).

### 18.6 Ways of writing that the IR printer of LLVM 18.1 does not write

This section gives the handling of ways of writing that the IR printer does not write, as a reference for implementations. Statements of this section such as "gives the same XML" and "joined with the next line" are also not defined as specification, and are a reference for when an implementation converts those ways of writing. The range for which the conversion is guaranteed as specification is as in section 1.1.

The IR parser of LLVM 18.1 treats a line feed the same as a space [verified in the 18.1 source: `LLLexer.cpp` skips `'\n'` in the same way as `' '`]. So even when a statement that the IR printer writes on one line is split over several lines, or several statements are written on one line, the IR parser reads the same IR. Before the conversion, the converter arranges the lines of the input into one statement per line as follows. Lines in the form that the IR printer writes are not changed.

| Input | Handling |
|---|---|
| A string that spans several lines | Joined into one line. A line feed inside the string is written as `\0A`, as the IR printer does |
| Outside a function: a statement whose brackets are not closed, a statement that ends with `,` or `=`, a `declare` or `define` line that does not yet have its `@` name, a line of a global variable that does not yet have the word `global` or `constant`, a line of a global variable that ends before the initial value (described after the table; `@g = global i32` with the next line `0, align 4`, and so on), a line with only a name (`@q` with the next line `= global i32 3`), a statement that ends with a word that takes a value (`section`, `align` and so on), a statement whose next line begins with `,` `[` `(` `<` `{`, a function attribute word (`nounwind`, `memory(...)` and so on) or `#N` | Joined with the next line |
| A `define` line whose part up to `{` is on several lines | Joined up to `{` |
| A whole function on one line, as in `define ... { instruction }` | Divided into the lines of the heading, the instructions and `}` |
| Inside a function, a label and an instruction on the same line (`entry: %x = ...`, `br label %a b:`) | Divided into the lines of the label and the instruction |
| Inside a function, an instruction whose brackets (`{` `(`, and `[` other than of `switch`) are not closed, an instruction that ends with `,`, an instruction whose next line begins with `(` or `,` | Joined with the next line |
| Inside a function, the last instruction and the `}` at the end of the function on the same line (`ret void}`) | Divided into the lines of the instruction and `}` |
| Inside a function, two or more instructions on one line (`%a = ... %b = ...`, `store ... align 4 ret void`) | Divided into a line for each instruction. An instruction without `%x =` is taken to begin at the word of its opcode. However, the operation name after `atomicrmw` (`add` and so on) and a constant expression followed by `(` (`getelementptr (...)` and so on) are not taken as the beginning of an instruction |
| Outside a function, two or more definitions of metadata (`!9 = !{null}!10 = ...`) or of global variables on one line | Divided into a line for each definition |

A line of a global variable that ends before the initial value is a line with nothing after the word `global` or `constant`, or a line with only a type after the word and a linkage that is neither `external` nor `extern_weak` (`@g = global i32`). The type is always required, and the initial value can be omitted only when the linkage is `external` or `extern_weak` [verified in the 18.1 source: `parseGlobal` of `LLParser.cpp` reads the initial value when the linkage is not `isValidDeclarationLinkage` (`external` or `extern_weak`)]. However, when the next line with code (comment-only lines and empty lines are skipped) is the beginning of a statement (a word such as `define`, or a name and `=` such as `@name =`), it is not joined [verified in the 18.1 source: `parseTopLevelEntities`, and `parseNamedGlobal` and others, which require `=` after the name]. In this case the line that was not joined is a global variable without an initializer, which is invalid input, and the conversion is aborted (chapter 11, section 18.5). A line with only a name (a name with `@` `%` `$` `!` `^`) is not a statement by itself either, so it is joined with the next line. A line outside a function that fits none of the rows of the table is not joined with the next line. So even when the next line is a correct continuation of the IR, in a form not in the table (`@g = external global i32` with the next line `align 4`, and so on) the next line becomes `<unparsed>` of section 18.1.

A comment that was in the middle of joined lines is treated as a comment-only line before that statement (section 3.1).

Besides these, the following forms that the IR parser accepts give the same XML as the form that the IR printer writes.

| Input | Handling |
|---|---|
| No white space just after the opcode (`fmul<4 x float>`, `ret{ i32 } ...`, `alloca[4 x i32]`) | The opcode and what follows are read separately |
| Raw control characters and non-ASCII characters inside strings and names | Written as `\XX` (2 hexadecimal digits), as the IR printer does. A non-ASCII character is written as `\XX` for each byte of UTF-8 (`c"é"` → `c"\C3\A9"`, `section "é"` → `section "\C3\A9"`, `!"é"` → `!"\C3\A9"`) [verified in the 18.1 source: `printEscapedString` writes a non-printable character as `\` and 2 hexadecimal digits. Verified by running: passing `c"é"` through `llvm-as` and `llvm-dis` writes `c"\C3\A9"`]. Non-ASCII characters inside comments are not rewritten. Control characters that cannot be written in XML 1.0 are rewritten in the same way inside comments too |
| Aggregate constants without elements | section 7.6 |
| White space between tokens that differs from the IR printer in presence or number (`<16x i16>`, `[4x i8]`, `i16-1`, `fmul nsz<4 x double>`, `@g=global i32 0`, `%x=tail call i32@f(i32%a)`, `ptrtoint(ptr @g)to i64`, `, !dbg!5`, `asm"nop"`, `< { i32 } >`, `syncscope ( "x" )`, `!DIExpression ( )`), and white space before or after the `=` of a string attribute (`"key" = "value"`) | Gives the same XML as the form that the IR printer writes (`<16 x i16>`, `i16 -1`, `nsz <4 x double>`, `@g = global i32 0`, `<{ i32 }>`, `syncscope("x")`, `"key"="value"` and so on). White space inside a string is the value itself and is kept as it is [verified in the 18.1 source: `LexDigitOrNegative` of `LLLexer.cpp` ends a number after a run of digits, and `LexIdentifier` ends an integer type after `i` and a run of digits, and a keyword after a run of letters, digits and `_`. A name (`@g`, `%x`, `!dbg`) ends with a run of the characters of `isLabelChar` (letters, digits and `-` `$` `.` `_`). Symbols such as `<` `{` `(` `,` `=` are each one token, and the `<{` of a packed structure is also the two tokens `<` and `{`] [verified with Clang 18.1.3: `llvm-as` accepts the `.ll` of `llvm/test` with the white space between tokens removed, with it increased, and with spaces turned into tabs, and the result of passing them through `llvm-as` and `llvm-dis` agrees with that of the original `.ll`] |
| Integers written in hexadecimal (`u0x10`, `s0x8000`, `[u0x10 x i8]` for the number of elements of an array or a vector) | The IR printer writes them in decimal [verified in the 18.1 source: `TypePrinting::print` writes the number of elements, and `WriteConstantInternal` integer constants, in decimal], but a number written in other than decimal is not normalized and is kept as written (`<len>u0x10</len>`, `<value>u0x10</value>`). The meaning of hexadecimal integers is [verified in official documentation: LLVM 18.1.3 LangRef ("`u0x8000` gives 32768" under Integer constants)] |
| In `%`, `@`, `$` names and labels: quotes where none are needed (`%"foo"`, `"entry":`), no quotes where they are needed (`@a$b`), and characters written as `\\` or `\XX` inside quotes | Rewritten into the same form as the IR printer (`%foo`, `entry:`, `@"a$b"`). Quotes are not needed when the name is not empty, does not begin with a digit, and consists only of letters, digits and `-` `.` `_`. Any other name is put in quotes. A name that begins with a digit is one of these (`%"1a"`, or `"1a":` for a label). `%5` and `5:`, with digits only, are not names but numbers (chapter 8), and are not put in quotes. `%"5"` in quotes is the name `5`, a different value from the number `%5`. Inside the quotes, printable ASCII characters are written as they are, `\` as `\\`, `"` as `\22`, and any other byte (control characters, and each byte of the UTF-8 of non-ASCII characters) as `\XX` (2 hexadecimal digits, upper case) (`@"a\5Cb\41\22"` → `@"a\\bA\22"`) [verified in the 18.1 source: `printLLVMNameWithoutPrefix` writes a name without quotes when it does not begin with a digit and consists only of letters, digits and `-` `.` `_`, and otherwise writes it in quotes with `printEscapedString`. The IR parser turns `\\` and `\XX` inside quotes back into 1 byte with `UnEscapeLexed`] |
| A block without a label line, an unnamed parameter, an instruction that makes a value without `%x =` being written | chapter 8, sections 6.4 and 9.1 |
| A tab as white space between tokens | Treated the same as a space [verified in the 18.1 source: `LLLexer::LexToken` skips `' '`, `'\t'`, `'\n'` and `'\r'` in the same way]. A tab inside a string or a comment is part of the value, so inside a string it is written as `\09` (the control characters above), and inside a comment it is kept as it is |
| White space between the tokens of metadata content put into an element as a string (a node written in place (section 9.4), the value of a field of a DI node (`DIFlagA \| DIFlagB` and so on), a summary line (chapter 17)) | Normalized to the form of the IR printer. Items are separated by `, `; a field name is followed by `: `; there is 1 space before and after `\|` and `=`; there is no space inside `( )`, `[ ]`, `< >` and the `!{ }` of a metadata node; there is 1 space inside the `{ }` of a structure; and there is 1 space between other tokens. The `operands: { }` of `GenericDINode` has no `!` but is a list of metadata nodes, so there is no space inside it (`operands: {!1, !"x", null}`). Before `(` there is no space after a word that begins with `!` (`!DIExpression(`) and after `addrspace` and `blockaddress`, and 1 space after the opcode of a constant expression (`i64 ptrtoint (ptr @f to i64)`). The inside of strings is not changed |
| The white space at the beginning of summary lines and of the comment-only lines before and after them | Removed (chapter 17) |

```xml
<!-- a definition of a global variable split over several lines:
     @g = global i32
       7, align 4
     is joined as the one statement `@g = global i32 7, align 4` and becomes one <global> -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <var>
    <type>i32</type>
    <value>7</value>
  </var>
  <align>4</align>
  <attrs/>
  <metadata/>
</global>

<!-- differences in the white space between tokens: `<16x i16> %v` and `fmul nsz<4 x double> ...`
     give the same XML as `<16 x i16> %v` and `fmul nsz <4 x double> ...` -->
<arg>
  <type>
    <vector>
      <len>16</len>
      <type>i16</type>
    </vector>
  </type>
  <value>%v</value>
</arg>
<fmul>
  <output>%a</output>
  <flag>
    <nsz/>
  </flag>
  <type>
    <vector>
      <len>4</len>
      <type>double</type>
    </vector>
  </type>
  <input1>zeroinitializer</input1>
  <input2>zeroinitializer</input2>
  <metadata/>
</fmul>

<!-- a hexadecimal integer: @h = global i32 u0x10 is kept as written -->
<global>
  <name>@h</name>
  <kind>global</kind>
  <var>
    <type>i32</type>
    <value>u0x10</value>
  </var>
  <attrs/>
  <metadata/>
</global>
```

Of the forms that the IR printer does not write, those that are not in the grammar of the LangRef of LLVM 18.1.3 (`readonly` and `readnone` as function attributes, `argmemonly` and `inaccessiblememonly` inside an attribute group and so on, which the IR parser of LLVM 18.1 accepts as old ways of writing and replaces [verified in the 18.1 source: `upgradeMemoryAttr` replaces `readnone` `readonly` and so on among function attributes with `memory(...)`]) are reported with `<unparsed>`. Typed pointers (`i8*`) are also accepted by the IR parser as an old way of writing, but they are not part of the IR of LLVM 18.1, so they are invalid input and the conversion is aborted (sections 7.3 and 18.5).

A string constant ends at the first `"` that appears. `\` does not cancel `"` [verified in the 18.1 source: `LLLexer::ReadString` reads up to the next `"`, and `UnEscapeLexed` then turns `\\` and `\XX` back]. For example, `directory: "C:\"` is the string `C:\`.

---

## 19. Rules for generating element names

When an element name is made from an opcode or a type name, characters that cannot be used in an XML name (`%`, `@`, `$`, white space and so on) are replaced with `_`. If the first character is not a letter or `_`, `_` is added at the beginning. `.` and `-`, which can be used in an XML name, are not replaced.

```xml
<!-- %a = fr$ob i32 1   (an undefined instruction, section 10.15; `$` becomes `_`) -->
<fr_ob>
  <output>%a</output>
  <input>
    <type>i32</type>
    <value>1</value>
  </input>
  <metadata/>
</fr_ob>

<!-- %b = 9frob i32 1   (begins with a digit, so `_` is added) -->
<_9frob>
  <output>%b</output>
  <input>
    <type>i32</type>
    <value>1</value>
  </input>
  <metadata/>
</_9frob>
```

---

## 20. A complete example

**Input**

```llvm
; ModuleID = 'demo.c'
source_filename = "demo.c"
target triple = "x86_64-pc-linux-gnu"

%class.bm1 = type { [64 x double] }

; Function Attrs: mustprogress uwtable
define dso_local i32 @f(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = alloca %class.bm1, align 16
  %4 = icmp slt i32 %1, 10
  br i1 %4, label %then, label %exit

then:                                             ; preds = %2
  %5 = add nsw i32 %1, 1
  store i32 %5, ptr %0, align 4
  br label %exit

exit:                                             ; preds = %then, %2
  %6 = phi i32 [ %5, %then ], [ 0, %2 ]
  tail call void @use(i32 noundef %6)
  ret i32 %6
}

declare void @use(i32 noundef) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define dso_local void @g() local_unnamed_addr #0 {
  tail call void @log()
  ret void
}

declare void @log() local_unnamed_addr

attributes #0 = { mustprogress uwtable }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2}
!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, emissionKind: FullDebug)
!1 = !DIFile(filename: "demo.c", directory: "/")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!8 = distinct !DISubprogram(name: "f", scope: !1, file: !1, line: 1, type: !9, unit: !0, spFlags: DISPFlagDefinition)
!9 = !DISubroutineType(types: !10)
!10 = !{}
```

**Output**

```xml
<?xml version='1.0' encoding='UTF-8'?>
<LLVM-IRML>
  <header ModuleID="demo.c" source_filename="demo.c" target_triple="x86_64-pc-linux-gnu"/>
  <ident_struct>
    <name>%class.bm1</name>
    <members>
      <array>
        <len_info>
          <len>64</len>
        </len_info>
        <type>double</type>
      </array>
    </members>
  </ident_struct>
  <define>
    <type>i32</type>
    <func_name>@f</func_name>
    <args>
      <arg>
        <type>ptr</type>
        <value>%0</value>
        <noundef/>
      </arg>
      <arg>
        <type>i32</type>
        <value>%1</value>
        <noundef/>
      </arg>
    </args>
    <dso_local/>
    <local_unnamed_addr/>
    <attrs>
      <attribute>#0</attribute>
    </attrs>
    <metadata>
      <data>
        <name>!dbg</name>
        <value>!8</value>
      </data>
    </metadata>
    <block>
      <label/>
      <body>
        <alloca>
          <output>%3</output>
          <structure>
            <type>%class.bm1</type>
          </structure>
          <align>16</align>
          <metadata/>
        </alloca>
        <icmp>
          <output>%4</output>
          <cond>slt</cond>
          <type>i32</type>
          <input1>%1</input1>
          <input2>10</input2>
          <metadata/>
        </icmp>
        <br>
          <type>i1</type>
          <input>%4</input>
          <iftrue>%then</iftrue>
          <iffalse>%exit</iffalse>
          <metadata/>
        </br>
      </body>
    </block>
    <block>
      <label>
        <name>then</name>
      </label>
      <comment> preds = %2</comment>
      <body>
        <add>
          <output>%5</output>
          <flag>
            <nsw/>
          </flag>
          <type>i32</type>
          <input1>%1</input1>
          <input2>1</input2>
          <metadata/>
        </add>
        <store>
          <var>
            <type>i32</type>
          </var>
          <input>%5</input>
          <output>
            <ptr>%0</ptr>
            <align>4</align>
          </output>
          <metadata/>
        </store>
        <br>
          <dest>%exit</dest>
          <metadata/>
        </br>
      </body>
    </block>
    <block>
      <label>
        <name>exit</name>
      </label>
      <comment> preds = %then, %2</comment>
      <body>
        <phi>
          <output>%6</output>
          <type>i32</type>
          <incomings>
            <incoming>
              <value>%5</value>
              <label>%then</label>
            </incoming>
            <incoming>
              <value>0</value>
              <label>%2</label>
            </incoming>
          </incomings>
          <metadata/>
        </phi>
        <call>
          <tail/>
          <type>void</type>
          <func_name>@use</func_name>
          <args>
            <arg>
              <type>i32</type>
              <value>%6</value>
              <noundef/>
            </arg>
          </args>
          <attrs/>
          <metadata/>
        </call>
        <ret>
          <type>i32</type>
          <input>%6</input>
          <metadata/>
        </ret>
      </body>
    </block>
    <Function_Attrs description="mustprogress uwtable"/>
  </define>
  <declarations>
    <declare>
      <type>void</type>
      <func_name>@use</func_name>
      <args>
        <arg>
          <type>i32</type>
          <noundef/>
        </arg>
      </args>
      <local_unnamed_addr/>
      <attrs/>
      <metadata/>
      <Function_Attrs/>
    </declare>
  </declarations>
  <define>
    <type>void</type>
    <func_name>@g</func_name>
    <args/>
    <dso_local/>
    <local_unnamed_addr/>
    <attrs>
      <attribute>#0</attribute>
    </attrs>
    <metadata/>
    <block>
      <label/>
      <body>
        <call>
          <tail/>
          <type>void</type>
          <func_name>@log</func_name>
          <args/>
          <attrs/>
          <metadata/>
        </call>
        <ret>
          <type>void</type>
          <metadata/>
        </ret>
      </body>
    </block>
    <Function_Attrs description="mustprogress uwtable"/>
  </define>
  <declarations>
    <declare>
      <type>void</type>
      <func_name>@log</func_name>
      <args/>
      <local_unnamed_addr/>
      <attrs/>
      <metadata/>
      <Function_Attrs/>
    </declare>
  </declarations>
  <attribute_groups>
    <attribute_group>
      <id>#0</id>
      <mustprogress/>
      <uwtable/>
    </attribute_group>
  </attribute_groups>
  <metadata_defs>
    <named_metadata>
      <name>!llvm.dbg.cu</name>
      <nodes>
        <node>!0</node>
      </nodes>
    </named_metadata>
    <named_metadata>
      <name>!llvm.module.flags</name>
      <nodes>
        <node>!2</node>
      </nodes>
    </named_metadata>
    <metadata_def storage="distinct">
      <name>!0</name>
      <DICompileUnit>
        <language>DW_LANG_C99</language>
        <file>!1</file>
        <emissionKind>FullDebug</emissionKind>
      </DICompileUnit>
    </metadata_def>
    <metadata_def>
      <name>!1</name>
      <DIFile>
        <filename>"demo.c"</filename>
        <directory>"/"</directory>
      </DIFile>
    </metadata_def>
    <metadata_def>
      <name>!2</name>
      <mdtuple>
        <elem>
          <type>i32</type>
          <value>2</value>
        </elem>
        <elem>!"Debug Info Version"</elem>
        <elem>
          <type>i32</type>
          <value>3</value>
        </elem>
      </mdtuple>
    </metadata_def>
    <metadata_def storage="distinct">
      <name>!8</name>
      <DISubprogram>
        <name>"f"</name>
        <scope>!1</scope>
        <file>!1</file>
        <line>1</line>
        <type>!9</type>
        <unit>!0</unit>
        <spFlags>DISPFlagDefinition</spFlags>
      </DISubprogram>
    </metadata_def>
    <metadata_def>
      <name>!9</name>
      <DISubroutineType>
        <types>!10</types>
      </DISubroutineType>
    </metadata_def>
    <metadata_def>
      <name>!10</name>
      <mdtuple/>
    </metadata_def>
  </metadata_defs>
</LLVM-IRML>
```

---

## 21. Examples of queries with XPath

```xpath
(: all the function names :)
//define/func_name

(: the places that call a particular function :)
//call[func_name = '@_Z10collect_peIP3bm1IdEPdEvT_T0_i']

(: integer additions with nsw :)
//add[flag/nsw]

(: alloca that directly allocates an array of 512 elements (types written by a type name are not included) :)
//alloca/array/len_info[len = '512']

(: alloca that allocates the type %class.bm1 :)
//alloca[structure/type = '%class.bm1']

(: the definitions of the named types allocated by alloca :)
//ident_struct[name = //alloca/structure/type]

(: alloca of a multi-dimensional array :)
//alloca/array[count(len_info/len) > 1]

(: allocations whose element is double :)
//alloca//var[type = 'double']

(: alloca that allocates a structure :)
//alloca/structure

(: type definitions that have a vector as a member :)
//ident_struct[members/vector]/name

(: type definitions with 3 or more members :)
//ident_struct[count(members/*[not(self::comment)]) >= 3]/name

(: basic blocks that receive values from 2 or more blocks with phi :)
//block[body/phi[count(incomings/incoming) >= 2]]

(: the terminator instruction of each basic block (counted without the <comment> of IR comments; section 3.1) :)
//block/body/*[not(self::comment)][last()]

(: load with the metadata !tbaa attached :)
//load[metadata/data/name = '!tbaa']

(: globals that have an initializer :)
//global[.//value or .//value_info]

(: allocations whose size is decided at run time :)
//alloca//len[@dynamic]

(: allocations in which all the dimensions are constants :)
//alloca/array[not(len_info/len[@dynamic])]

(: the places that call with fastcc :)
//call[callingconv = 'fastcc']

(: the places that handle scalable vectors :)
//vector[len/@vscale]

(: stores to global memory (address space 1) :)
//store[output/addrspace = '1']
```

---

## 22. XML schema

The structure of the XML of this specification is defined as the XML Schema 1.0 schema `LLVM-IRML.xsd`. What the schema defines is the structure of the XML with the `<comment>` elements of IR comments (section 3.1) removed. This is because `<comment>` appears at any position inside almost every element, and XML Schema 1.0 cannot write such an element while still defining the order of the other elements.

What the schema defines is the kinds of child elements and attributes that each element can have, the ranges of values such as `<kind>` and the `<selection>` of a comdat, that the first of `<LLVM-IRML>` is `<header>` and that `<summary>`, if present, is last, and the order inside the following elements, for which the text defines the order of the child elements in one way: the core type elements (chapter 7), `<function>` of a function type (section 6.4, chapter 11), `<target_ext>` (section 7.3), `<ident_struct>` and `<ident_packed_struct>` (chapter 5), `<comdat>` (chapter 16), `<block>` (chapter 8), `<case>`, `<incoming>` and `<clause>` (sections 10.8, 10.10 and 10.14), `<inline_asm>` and `<bundle>` (section 10.7), `<blockaddress>` (section 9.5), `<string_attr>` and the attributes whose arguments are decomposed (`<memory>`, `<nofpclass>`, `<allocsize>`, `<vscale_range>`, `<allockind>`, the attributes that take a type; sections 6.3 and 6.4, chapter 13), and `<data>` of `<metadata>` (section 9.4). The following points are not defined by the schema and follow the provisions of the text (some are checked with Schematron; section 22.1).

- The order of the child elements of instructions, functions, global variables, attribute groups and metadata definitions (the sections of the text, and section 2.5). Schematron checks part of the order, such as the first child element and the last child element
- The elements of the fields inside specialized metadata nodes (`<DISubprogram>` and so on) (the field name is the element name as it is, so the content is not checked), and the element names of the specialized metadata nodes (the identifier is the element name as it is, so they are not enumerated; section 14.2)
- The element names and content of undefined instructions (section 10.15; checked with Schematron)
- The combinations of elements that go into the position of a value (`<value>`, `<input>` and so on) (section 9.5)
- The `<comment>` elements (section 3.1). They are removed before the check. `<comment>` itself is checked with Schematron (section 22.1)

`<header>` has mixed content so as to allow the indentation white space that remains after `<comment>` is removed, but the converter never writes text there.

An XML with `<comment>` removed can also be checked with a general validator such as `xmllint --schema`.

### 22.1 Checking with Schematron

Conditions that cannot be written in XML Schema are checked with the ISO Schematron schema `LLVM-IRML.sch` (the query language is XSLT 1.0 / XPath 1.0). The message of each rule gives the section of the text that defines the condition. The rules are divided into two phases. The phase `structure` has the rules about structure, such as the order and number of child elements, and checks the XML with `<comment>` removed, like XML Schema. The phase `comments` has the rules about `<comment>` itself, and checks the XML as it is. The conditions checked are as follows.

| Category | Condition | Section |
|---|---|---|
| Structure of the XML | A section element is not empty, and section elements of the same name are not adjacent | chapter 3 |
| Functions | The first child element is `<type>`, `<args>` is just after `<func_name>`, `<metadata>` is just after `<attrs>`, the last child element is `<Function_Attrs>`, and the blocks are after `<metadata>`. `<define>` has blocks and `<declare>` does not | sections 6.1 and 6.2, chapter 12 |
| Basic blocks | Only the first block may have no label. Branch destinations, the `<label>` of `phi` and so on point to blocks of the same function (a first block without a label has the number of unnamed parameters as its number) | chapter 8, section 10.8 |
| Instructions | Has one `<metadata>`, which is the last child element apart from `<unparsed>`. Only `call`, `invoke` and `callbr` have `<attrs>`, and they always have it. `<output>` is the first child element (except for `store`) | sections 9.1, 9.3 and 9.4 |
| Flags | `<flag>` is not empty, there is at most one per instruction, and it is put after `<output>`, the call prefix and `atomic` `weak` `volatile`. Its content is only flags of optimization information, in the output order of the IR printer, and it does not have `<fast/>` together with other fast-math flags, or `<inbounds/>` together with `<nusw/>`. Each flag is attached only to the instructions of the table of section 9.2 (and the instructions of the provisional definitions), and `getelementptr` does not have `nsw` | section 9.2 |
| Individual instructions | That the `<output>` of `store` has `<ptr>`, the form of `br`, the operands and the two orderings of `cmpxchg`, the `<incoming>` of `phi`, the form of `<unwind>` | chapter 10 |
| Constant expressions | Have no `<output>`, `<metadata>` or `<attrs>` | section 9.5 |
| Types | A reference to a named type is defined by an `<ident_struct>` (`<ident_packed_struct>` for a packed structure). A type name is defined only once. The `type` attribute of `<len>` is only on the first `<len>` of `alloca` | chapter 5, section 7.2 |
| Globals | Begin with `<name>` and `<kind>`. The names of globals (including functions) are unique. An alias has `<aliasee>` and an ifunc `<resolver>`. A global variable whose linkage is neither `external` nor `extern_weak` has an initializer | chapter 11 |
| Metadata | `storage` is only `distinct`. Numbered metadata is defined only once, and the references `!N` are defined | sections 9.4, 14.1 and 14.2 |
| Summary | Each `<line>` of `<summary>` begins with `^number =` or is a comment-only line, and there is at least one `^number =` line | chapter 17 |
| IR comments (phase `comments`) | `<comment>` has no child elements, and its only attribute is `line`. Only the comments of the header lines (inside `<header>` or just before `<header>`) have `line`, and its value is `source_filename` or a name that begins with `target_`. A `<comment>` inside `<header>` has `line`. No `<comment>` is put inside `<summary>` | section 3.1, chapter 17 |
| Content of elements | A delimiter (white space, `,`, `;`, `\|`) is in the content of an element without child elements only in the cases of section 3.2 | section 3.2 |
| Warnings | That there is an `<unparsed>`. A reference to an attribute group that is not defined (the IR parser of LLVM 18.1.3 ignores attribute groups that are not found [verified in the 18.1 source: `validateEndOfModule` merges only the attribute groups that are found], so this is a warning, not an error) | chapter 18, section 9.3 |

---

## 23. Limitations

1. The values of the fields of specialized nodes, the arguments of `DIExpression`, and those elements of `<mdtuple>` that are `!N`, `!"string"` or `null` (section 14.2) are not decomposed further and are kept as strings
2. The decision of section 18.3 is a detection of omissions, not a guarantee that the result of the conversion is correct
3. Apart from the input that section 18.5 defines as an error and the rules of the schema of chapter 22, neither the converter nor the schema checks the constraints of LLVM (the constraints of meaning of the LangRef, including those that the IR parser checks while parsing and those that the Verifier checks) (section 18.5). Whether the IR is correct as LLVM is to be confirmed with `llvm-as`
