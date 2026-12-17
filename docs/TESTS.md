# Tests (`tests/`)

These are the tools that check the converter and the reverse converter with the `.ll` that Clang 18.1.3 actually writes, with test inputs for single features, and with `llvm/test` of LLVM. For how the files are laid out, see [README.md](../README.md). For the checks of the XML, see [SCHEMA.md](SCHEMA.md).

## Contents

- [1. Requirements](#1-requirements)
- [2. Files](#2-files)
- [3. Options and environment variables (only when needed)](#3-options-and-environment-variables-only-when-needed)
- [4. Procedure](#4-procedure)
    - [4.1 Making the `.ll` written by Clang (`gen.py`)](#41-making-the-ll-written-by-clang-genpy)
    - [4.2 Converting to XML (`runconv.py`)](#42-converting-to-xml-runconvpy)
    - [4.3 The round-trip test (`roundtrip.py`)](#43-the-round-trip-test-roundtrippy)
    - [4.4 Checking](#44-checking)
    - [4.5 Checking the comments (`check_comments.py`)](#45-checking-the-comments-check_commentspy)
    - [4.6 Comparing with the IR as LLVM reads it (`check_semantics.py`)](#46-comparing-with-the-ir-as-llvm-reads-it-check_semanticspy)
- [5. The `.ll` written by Clang: what they are and how to reproduce them](#5-the-ll-written-by-clang-what-they-are-and-how-to-reproduce-them)
    - [5.1 The 1,791 files of `ll/clang/`](#51-the-1791-files-of-llclang)
    - [5.2 Required software](#52-required-software)
    - [5.3 The 24 files whose names begin with `x_`](#53-the-24-files-whose-names-begin-with-x_)
    - [5.4 The `.ll` from the C++ sources (the 114 files of `ll/cxx/`)](#54-the-ll-from-the-c-sources-the-114-files-of-llcxx)
- [6. Checks with the tests of LLVM (`llvm/test`)](#6-checks-with-the-tests-of-llvm-llvmtest)
    - [6.1 Making the `.ll` normalized to the form of the IR printer (`mknorm.py`)](#61-making-the-ll-normalized-to-the-form-of-the-ir-printer-mknormpy)
    - [6.2 Checks with the normalized `.ll` (`run_suite.py`)](#62-checks-with-the-normalized-ll-run_suitepy)
    - [6.3 Checking the white space between tokens (`spacing.py`)](#63-checking-the-white-space-between-tokens-spacingpy)
    - [6.4 The results of the last run](#64-the-results-of-the-last-run)
    - [6.5 Checks with the original `.ll` (`llvm-orig`)](#65-checks-with-the-original-ll-llvm-orig)
- [7. Rough running times](#7-rough-running-times)
    - [7.1 Conversion time of each `.ll` (`conv_times.py`) and reverse conversion time of each XML (`rev_times.py`)](#71-conversion-time-of-each-ll-conv_timespy-and-reverse-conversion-time-of-each-xml-rev_timespy)
    - [7.2 Time of each step of `ci_check.py`](#72-time-of-each-step-of-ci_checkpy)
    - [7.3 How the time of the tests is kept short](#73-how-the-time-of-the-tests-is-kept-short)
- [8. The list of expected results and the automatic test (`ci_check.py`)](#8-the-list-of-expected-results-and-the-automatic-test-ci_checkpy)
    - [8.1 The list of expected results](#81-the-list-of-expected-results)
    - [8.2 How to use `ci_check.py`](#82-how-to-use-ci_checkpy)
    - [8.3 GitHub Actions](#83-github-actions)
    - [8.4 The record of the expected results (`tests/expected/`)](#84-the-record-of-the-expected-results-testsexpected)
    - [8.5 Checking the exit codes (`exit-codes`)](#85-checking-the-exit-codes-exit-codes)
    - [8.6 The kinds of checks](#86-the-kinds-of-checks)

## 1. Requirements

| Item | Used for | Version used in the working environment |
|---|---|---|
| Python 3 | every script | 3.13 |
| lxml | the converter, the checks with the schema and Schematron | 6.1.3 |
| `llvm-as` and `llvm-dis` of LLVM 18.1 | the round-trip test (`roundtrip.py`), the checks with `llvm/test` (`tests/llvmtest/`) | 18.1.3 |
| `clang` and `clang++` of Clang 18.1 | generating the `.ll` for the tests (`gen.py`) | 18.1.3 |
| The development files of LLVM 18.1 (`llvm-18-dev` on Ubuntu) and a C++ compiler | The comparison with the IR as LLVM reads it (building `irdump`, which `check_semantics.py` uses) | 18.1.3, g++ 13.3.0 |

The additional software used to generate the `.ll` for the tests is given in section 5.2. LLVM and Clang, including locally built ones, can be chosen with options or environment variables (chapter 3).

## 2. Files

| File | Content |
|---|---|
| `tests/gen_tests/gen.py` | Compiles the sources in `src_variants/`, `src_features/` and so on with Clang and writes the `.ll` to `tests/ll/clang/` (chapters 4 and 5) |
| `tests/gen_tests/gen_cxx.py` | Compiles the C++ sources with one fixed command and writes the `.ll` to `tests/ll/cxx/` (section 5.4) |
| `tests/runconv.py` | Converts every `.ll` of `ll/` to XML and writes it to `xml/` |
| `tests/roundtrip.py` | Converts and reverse-converts, and compares with the original `.ll` |
| `tests/check_comments.py` | Checks that the IR comments are kept in the XML and are at the same positions in the `.ll` brought back (section 4.5) |
| `tests/check_semantics.py` | Checks that the XML converted from a `.ll` normalized to the form of the IR printer says the same as what LLVM reads from that `.ll` (section 4.6) |
| `tests/irdump/irdump.cpp`, `tests/irdump/build.sh` | The program that reads a `.ll` with the LLVM 18.1 libraries and writes out what LLVM holds as JSON, and the script that builds it. Used by `check_semantics.py` (section 4.6) |
| `tests/llvmtest/mknorm.py` | Passes the `.ll` of `llvm/test` that `llvm-as` accepts through `llvm-as` and `llvm-dis`, and makes copies normalized to the form of the IR printer (chapter 6) |
| `tests/llvmtest/run_suite.py` | Converts and reverse-converts every normalized `.ll` and records the results (chapter 6) |
| `tests/llvmtest/summarize.py` | Summarizes the results of `run_suite.py` (chapter 6) |
| `tests/llvmtest/check_schema.py` | Checks the XML left by `run_suite.py` with XML Schema and Schematron (chapter 6) |
| `tests/llvmtest/spacing.py` | Checks that a `.ll` with the white space between tokens changed becomes the same XML as the original `.ll` (chapter 6) |
| `tests/irml_inproc.py` | The common part for calling the converter and the reverse converter inside the process of the tests, not as a command for each file (section 7.3). Used by `runconv.py`, `roundtrip.py`, `run_suite.py` and `spacing.py` |
| `tests/ci_check.py` | Runs all the tests above and checks that the results equal the expected results of section 8.1. It is PASS (exit code 0) only when all are equal (chapter 8) |
| `tests/expected/tests.json`, `tests/expected/llvm_test.json.gz` | The expected results that `ci_check.py` compares with (the result of each file and so on; section 8.4) |
| `tests/expected/digests.json` | The SHA-256 hashes of each `.ll` of `ll/clang/` and `ll/cxx/` and of the XML converted from it (section 8.4) |
| `tests/conv_times.py` | Passes the `.ll` of `ll/` through `llvmir2xml.py` one at a time, measures the time, and writes it to `tests/conv-times.csv` (section 7.1) |
| `tests/conv-times.csv` | The conversion time of each `.ll`, measured by `conv_times.py` in the working environment (section 7.1) |
| `tests/rev_times.py` | Passes the XML of `xml/` through `xml2llvmir.py` one at a time, measures the time, and writes it to `tests/rev-times.csv` (section 7.1) |
| `tests/rev-times.csv` | The reverse conversion time of each XML, measured by `rev_times.py` in the working environment (section 7.1) |
| `.github/workflows/tests.yml` | The GitHub Actions configuration that runs `ci_check.py` on every commit (section 8.3) |
| `tests/gen_tests/src_variants/` | The sources that `gen.py` compiles with many combinations of optimization levels, options and targets (section 5.1) |
| `tests/gen_tests/src_features/` | The sources that `gen.py` compiles to try particular features with fixed options (section 5.1) |
| `tests/gen_tests/src_c++/` | The C++ sources that `gen_cxx.py` compiles (section 5.4) |
| `tests/ll/clang/` | The `.ll` written by Clang (1,791 files). Not kept in the repository. Made with `gen.py` (section 4.1) |
| `tests/ll/cxx/` | The `.ll` made from the C++ sources (114 files). Not kept in the repository. Made with `gen_cxx.py` (section 4.1) |
| `tests/ll/direct/` | The `.ll` that are test inputs for single features (115 files). They are not output of Clang but written directly so that one file tries one feature |
| `tests/xml/direct/` | The XML converted with `runconv.py` from the `.ll` of `ll/direct/` (106 files). `t_nonstruct.ll`, `t_target_bad.ll`, `t_typed_ptr.ll`, `t_bad_memory.ll`, `t_bad_unwind.ll`, `t_no_initializer.ll`, `t_named_md_value.ll`, `t_delimiter.ll` and `t_uspace_ideographic.ll` are inputs that stop with an error, so they have no XML |
| `tests/xml/clang/`, `tests/xml/cxx/` | The XML converted with `runconv.py` from the `.ll` of `ll/clang/` and `ll/cxx/` (1,791 and 114 files). Not kept in the repository. Made by `runconv.py` and `ci_check.py` |

The `.ll` of `ll/clang/` and `ll/cxx/`, and the XML converted from them, are not kept in the repository, because they contain the result of compiling the contents of the sources and headers of other software. They are made with `gen.py` and `gen_cxx.py` before the tests (section 4.1). `gen.py` writes to `ll/clang/` the 1,791 `.ll` and the `.cmd` file of the command that made each. `gen_cxx.py` writes to `ll/cxx/` the 114 `.ll`, their `.cmd` files, and the vectorization reports that Clang gave when compiling (`.remarks`). Whether the `.ll` made are the same as the recorded ones is checked with the hashes of `tests/expected/digests.json` (`conv` in section 8.1).

## 3. Options and environment variables (only when needed)

The LLVM and Clang to use, and the places of the sources of the required software, can be given with options or environment variables. Give them when using a locally built Clang, or when the tools are installed under names such as `clang-18`. The option is used if given, otherwise the environment variable, otherwise the default.

| What | Option | Environment variable | Default | Scripts |
|---|---|---|---|---|
| `llvm-as` | `--llvm-as` | `IRML_LLVM_AS` | `llvm-as` | `roundtrip.py`, `run_suite.py`, `mknorm.py`, `spacing.py`, `ci_check.py` (environment variable only) |
| `llvm-dis` | `--llvm-dis` | `IRML_LLVM_DIS` | `llvm-dis` | `roundtrip.py`, `run_suite.py`, `mknorm.py`, `ci_check.py` (environment variable only) |
| `clang` | `--clang` | `IRML_CLANG` | `clang` for `gen.py`, `clang-18` for `gen_cxx.py` | `gen.py`, `gen_cxx.py` |
| `clang++` | `--clangxx` | `IRML_CLANGXX` | `clang++` | `gen.py` |
| The places of the sources of the required software | five options such as `--mypyc-dir` | five variables such as `IRML_MYPYC_DIR` | the paths in the working environment | `gen.py` (see section 5.2) |

Example:

```
$ python3 tests/roundtrip.py --llvm-as llvm-as-18 --llvm-dis llvm-dis-18 tests/ll/direct/*.ll
$ IRML_LLVM_AS=llvm-as-18 IRML_LLVM_DIS=llvm-dis-18 python3 tests/roundtrip.py tests/ll/direct/*.ll
$ python3 tests/gen_tests/gen.py --clang ~/llvm-build/bin/clang --clangxx ~/llvm-build/bin/clang++
```

The list of the options of `gen.py` and `roundtrip.py` is shown with `--help`.

## 4. Procedure

### 4.1 Making the `.ll` written by Clang (`gen.py`)

```
$ python3 tests/gen_tests/gen.py
```

The sources are passed through Clang with various optimization levels, options and targets, and the `.ll` are written to `tests/ll/clang/`. The command that made each `.ll` is kept in the file with the same name plus `.cmd`. A command is to be run in the top folder of the repository; one that is run in the folder of the source begins with `cd folder &&`. The compiler is written as `clang` or `clang++`, whatever was given with the options or environment variables. The command of a file made from the sources of the required software has the following form, with the place written as an environment variable (`"$IRML_GO_ROOT"` and so on). Set that environment variable before running it.

```
(cd "$IRML_GO_ROOT" && clang -S -emit-llvm -w src/runtime/cgo/gcc_aix_ppc64.c -o - -O0 -I"$IRML_GO_ROOT"/src/runtime/cgo ... -ffile-prefix-map="$IRML_GO_ROOT"=IRML_GO_ROOT ...) > tests/ll/clang/go_root.src.runtime.cgo.gcc_aix_ppc64_O0.ll
```
The name of a `.ll` is the name of the source joined with the options. The options are taken in the order written, with the leading `-` removed and every character other than letters, digits, `.` and `+` turned into `-`, and joined with `_`. `--target=` becomes just the name of the target; include paths (`-I`), `-ffile-prefix-map=`, and `-Xclang` and `-mllvm`, which only pass other options, are not put in the name. A file made from the sources of the required software has the name of the place and the path inside it, joined with `.`, in front.

| Source and options | Name of the `.ll` |
|---|---|
| `c_basic.c`, `-O2 -g` | `c_basic_O2_g.ll` |
| `fs_c.c`, `-O0 --target=aarch64-linux-gnu -ffreestanding` | `fs_c_O0_aarch64-linux-gnu_ffreestanding.ll` |
| `omp.c`, `-O2 -fopenmp -fsanitize=address` | `omp_O2_fopenmp_fsanitize-address.ll` |
| `src/runtime/cgo/gcc_aix_ppc64.c` of Go, `-O0` | `go_root.src.runtime.cgo.gcc_aix_ppc64_O0.ll` |

The names that begin with `x_` are decided inside `gen.py` (chapter 5).

A combination that could not be compiled is recorded in `tests/gen_tests/gen_failures.txt` and skipped.

The `.ll` of `ll/clang/` and `ll/cxx/` are not kept in the repository, so they are made by this procedure before the tests (chapter 8). The versions with which the same `.ll` as the recorded ones are made are given in section 5.2.

The `.ll` from the C++ sources (`ll/cxx/`) are made by another script (section 5.4).

```
$ python3 tests/gen_tests/gen_cxx.py
114/114 compiled
```

### 4.2 Converting to XML (`runconv.py`)

```
$ python3 tests/runconv.py clang direct cxx
clang Counter({0: 1791})
direct Counter({0: 93, 3: 13, 1: 7, 2: 2})
cxx Counter({0: 114})
```

The `.ll` in the folders under `ll/` given as arguments (`clang`, `direct`, `cxx`) are converted and written to the folder of the same name under `tests/xml/`. A `.ll` whose exit code is 3 (there is an `<unparsed>`; no XML is written) is converted once more with `--allow-unparse`, so that the XML with the `<unparsed>` is written too. Without arguments, only `clang` is converted. The results are left in `tests/conv_results.json`.

The numbers shown are the counts for each exit code. 0 means that no `<unparsed>` came out at all. `direct` contains inputs that give `<unparsed>` (exit code 3: `t_b15.ll`, `t_bad_words.ll`, `t_cconv.ll`, `t_global_inline_attr.ll`, `t_global_strattr.ll`, `t_group_legacy_attrs.ll`, `t_gtrail.ll`, `t_header_bad.ll`, `t_inline_attrs.ll`, `t_udigit_align.ll`, `t_unparsed_written.ll`, `t_uspace_inst.ll`, `t_uspace_lead.ll`), inputs that are aborted as invalid input (exit code 1: `t_bad_memory.ll`, `t_bad_unwind.ll`, `t_named_md_value.ll`, `t_no_initializer.ll`, `t_nonstruct.ll`, `t_target_bad.ll`, `t_typed_ptr.ll`; specification section 18.5), and inputs that are aborted for breaking the delimiter check (specification section 3.2) (exit code 2: `t_delimiter.ll`, `t_uspace_ideographic.ll`). The results above are the expected results.

### 4.3 The round-trip test (`roundtrip.py`)

```
$ python3 tests/roundtrip.py tests/ll/clang/*.ll
Counter({'same': 1791})
$ python3 tests/roundtrip.py tests/ll/direct/*.ll
Counter({'same': 83, 'orig-invalid': 17, 'fwd-error': 9, 'differ': 5, 'rev-error': 1})
$ python3 tests/roundtrip.py tests/ll/cxx/*.ll
Counter({'same': 114})
```

A `.ll` is converted to XML (with `--allow-unparse`, so that inputs with `<unparsed>` are also brought back and compared), turned back into `.ll`, and then the original `.ll` and the `.ll` brought back are each passed through `llvm-as` and `llvm-dis` and compared. This checks the reversibility that specification section 1.1 defines (the IR brought back and the original IR give the same result when passed through `llvm-as` and `llvm-dis`). The results are left in `tests/rt_results.json`.

| Result | Meaning |
|---|---|
| `same` | They were equal |
| `differ` | They were not equal (the beginning of the difference is shown) |
| `orig-invalid` | The original `.ll` does not pass `llvm-as` |
| `back-invalid` | The `.ll` brought back does not pass `llvm-as` |
| `fwd-error`, `rev-error` | The conversion or the reverse conversion ended with an error |

Every input of `ll/direct/` is accepted by `llvm-as` 18.1.3, except those in syntax later than LLVM 18.1 and those made invalid on purpose to try the reports. Converting what `llvm-as` and `llvm-dis` write for them gives no `<unparsed>`. `ll/direct/` contains inputs that do not pass `llvm-as` (syntax later than LLVM 18.1, and inputs made invalid on purpose to try the reports) and inputs that are aborted with an error (`t_nonstruct.ll`, `t_target_bad.ll`, `t_typed_ptr.ll`, `t_bad_memory.ll`, `t_bad_unwind.ll`, `t_no_initializer.ll`, `t_named_md_value.ll`, `t_delimiter.ll`, `t_uspace_ideographic.ll`). For these, `orig-invalid` and `fwd-error` are the expected results. Also, `t_inline_attrs.ll`, `t_global_strattr.ll` and `t_global_inline_attr.ll` are inputs whose directly written function attributes (specification section 6.3, section 10.7, chapter 11) are reported as `<unparsed>`, `t_group_legacy_attrs.ll` is an input whose old spellings inside an attribute group (`readnone`, `argmemonly` and so on; specification section 18.6) are reported as `<unparsed>`, and `t_unparsed_written.ll` is an input that tries that `<unparsed>` holds the text before rewriting (specification section 18.2). In all of them the reported part does not come back in the reverse conversion, so `differ` is the expected result.

### 4.4 Checking

```
$ python3 schema/validate.py schema/LLVM-IRML.xsd tests/xml/*/*.xml
$ python3 schema/check_sch.py schema/LLVM-IRML.sch tests/xml/*/*.xml
```

With XML Schema all 2,011 files are valid. With Schematron, too, none of the 2,011 files has an error. This is the expected result.

### 4.5 Checking the comments (`check_comments.py`)

```
$ python3 tests/check_comments.py tests/ll/clang/*.ll tests/ll/cxx/*.ll tests/ll/direct/*.ll
Counter({'same': 1994, 'code-differs': 14, 'fwd-error': 9, 'position': 2, 'rev-error': 1})
```

This checks that the IR comments are kept in LLVM-IRML (specification section 3.1). The round-trip test (section 4.3) compares after passing through `llvm-as` and `llvm-dis`, and `llvm-as` drops the IR comments, so the round-trip test does not show how comments are handled. XML Schema and Schematron only look at whether a `<comment>` is in a place where it may be. So the comments are checked separately by this script. It checks the following two things.

- **Content**: every comment of the `.ll` is in the XML, and the XML has no other comment. On the XML side, the contents of `<comment>`, the comments inside a `<line>` kept as a line, the `ModuleID` attribute of `<header>` (`; ModuleID = '...'`), and the `description` attribute of `<Function_Attrs>` (`; Function Attrs: ...`) are taken together and compared with the comments of the `.ll`: the same strings must occur the same number of times.
- **Position**: in the reverse-converted `.ll` (not passed through `llvm-as`), the comments are in the same order and at the same positions as in the original. A comment at the end of a line of code must be at the end of the same code, and a line that is only a comment must be before the same next line of code. `; Function Attrs: ...` before `define` and `declare` (the reverse conversion does not write it; `llvm-dis` puts it back) and the lines of the module summary with the comment-only lines before them (LLVM-IRML gathers them at the end) are left out of the comparison of positions.

The result of each file is as follows.

| Result | Meaning |
|---|---|
| `same` | Both the content and the positions are the same |
| `content` | The content differs |
| `position` | The order of the comments differs, or whether one is at the end of a line or a comment-only line differs |
| `code-differs` | The content and order of the comments, and whether each is at the end of a line, are the same, but the code beside a comment is written differently in the reverse-converted `.ll`. This is because an input not in the form of the IR printer comes back from the reverse conversion in the form of the IR printer |
| `fwd-error` | An input that cannot be converted (an invalid input) |
| `rev-error` | An input whose converted XML cannot be reverse-converted |

The 1,905 files of `ll/clang/` and `ll/cxx/` are all `same`. Of the 115 files of `ll/direct/`, 89 are `same`, 14 are `code-differs` (inputs that try ways of writing not in the form of the IR printer), 2 are `position` (`t_comments.ll` and `t_comments_all.ll`: the reverse conversion writes a comment in the middle of a `switch` spanning several lines outside the instruction), 9 are `fwd-error` (invalid inputs), and 1 is `rev-error` (`t_uspace_inst.ll`: an input that `llvm-as` does not accept, whose XML with `<unparsed>` cannot be reverse-converted). How the comments of `ll/direct/` are handled is also checked by the comparison with the XML of `tests/xml/direct/` (`conv` in section 8.1).

### 4.6 Comparing with the IR as LLVM reads it (`check_semantics.py`)

```
$ sh tests/irdump/build.sh
$ python3 tests/check_semantics.py tests/ll/clang/*.ll tests/ll/cxx/*.ll tests/ll/direct/*.ll
2020 files: as-error 25, fwd-error 1, same 1994
```

This checks, by looking at the XML alone, that the converted XML has the form the specification gives and says the same as the original IR. The round-trip test (section 4.3) compares the result of passing through the converter and then the reverse converter, so it cannot detect a case where both are wrong in the same direction (for example, the converter puts the two operands of `sub` in each other's element and the reverse converter reads them the other way round too). This check uses neither the reverse converter nor the code of the converter, and proceeds as follows.

1. The `.ll` is passed through `llvm-as` and `llvm-dis` and so normalized to the form of the IR printer (specification section 1.1)
2. The normalized `.ll` is converted to XML with `llvmir2xml.py`
3. The same normalized `.ll` is read by `irdump`. `irdump` reads the `.ll` with the LLVM 18.1 libraries and writes out what LLVM holds as JSON. The operands are taken not from the text of the `.ll` but from the LLVM API, by role (for `store`, the value written and where it is written; for `select`, the condition, the true value and the false value; and so on). The flags, types, attributes, `align`, linkage, initializers, metadata and so on are taken the same way
4. `check_semantics.py` reads the XML as the specification prescribes, builds a description of the same shape, and compares it with the JSON of step 3

The XML is read strictly. The child elements of each element must be the ones the specification gives, in the order the specification gives, and any extra child element is an error. So an XML whose values are right but which does not have the form of the specification is detected too.

What LLVM does not keep when it reads a `.ll` is not part of the meaning of the IR, so it is not compared: the comments (checked in section 4.5), `; ModuleID`, `; Function Attrs:`, the lines of the module summary (specification chapter 17), and the `uselistorder` lines. The lines of the summary are removed before the file is given to `irdump`, because LLVM 18.1.3 cannot read back some of the summary lines it writes itself (`typeidCompatibleVTable`).

The result of each file is as follows.

| Result | Meaning |
|---|---|
| `same` | The XML says the same as what LLVM reads |
| `differs` | There are places that differ (the places are shown) |
| `xml-error` | The XML does not have the form of the specification (the reason is shown) |
| `fwd-error` | `llvmir2xml.py` cannot convert the normalized `.ll` |
| `as-error` | An input that `llvm-as` does not accept |
| `llvm-error` | `irdump` cannot read it |

The 1,905 files of `ll/clang/` and `ll/cxx/` are all `same`. Of the 115 files of `ll/direct/`, 89 are `same`, 25 are `as-error` (inputs in syntax later than LLVM 18.1, and inputs made invalid on purpose), and 1 is `fwd-error` (`t_target.ll`: the IR printer writes a target extension type that has a named type as a parameter in a form the IR parser does not accept; specification section 7.3).

What the specification of LLVM-IRML gives is a syntax on XML, not the semantics of the IR. That syntax is defined not only as the form that is decided by looking at the XML alone (which elements there are and how they nest) but also as the correspondence with the original IR. The elements are in the order in which they are written in the line of the IR, apart from the exceptions (specification section 2.5), and each section defines which part of the IR goes into which element. XML Schema and Schematron look only at the XML, so they cannot check the correspondence with the original IR. For example, if the contents of `<input1>` and `<input2>` are swapped in the XML converted from `sub i32 %a, %b`, the XML is still valid as XML. So the check of the syntax of LLVM-IRML is needed apart from the check of the XML. The comparison of this section is that check.

The range for which the specification guarantees the conversion is the IR in the form of the IR printer (specification section 1.1). For a `.ll` in this range, the following checks together confirm, entirely mechanically and without using earlier conversion results, that the converted XML is as the specification says.

| What is checked | Check |
|---|---|
| The XML has the form of the specification (elements and order) and expresses the content of the IR (operands, types, flags, attributes, metadata and so on) as LLVM reads it | The comparison with the IR as LLVM reads it (this section) |
| The structure of the XML follows the rules of XML Schema and Schematron | section 4.4 |
| The XML can be turned back into an IR of the same meaning (reversibility; specification section 2.6) | The round-trip test (section 4.3) |
| The IR comments are kept (specification section 3.1) | The check of the comments (section 4.5) |

The comparison with earlier XML that the `conv` step makes (section 8.2) is not required as a check of this range; it is there to make the checks redundant.

Building `irdump` needs the development files of LLVM 18.1 (`llvm-18-dev` on Ubuntu) and a C++ compiler. `llvm-config` can be given with the environment variable `IRML_LLVM_CONFIG` (default `llvm-config-18`), and the place of `irdump` with `IRML_IRDUMP` (default `tests/irdump/irdump`).

## 5. The `.ll` written by Clang: what they are and how to reproduce them

### 5.1 The 1,791 files of `ll/clang/`

The 1,791 files of `ll/clang/` in the working environment were made from the following sources. All can be made with `gen.py`.

| Source | Count | What is needed |
|---|---|---|
| `tests/gen_tests/src_variants/` | 1,236 | Clang only |
| `tests/gen_tests/src_features/` | 20 | Clang only |
| The sources of the required software (table below) | 535 | The software in the table below |

A `.ll` holds the path of its source (`ModuleID`, `source_filename`, and for those made with `-g`, `DIFile` and so on). `gen.py` gives Clang the sources inside the repository as paths relative to the top folder of the repository (for the names that begin with `x_`, relative to the folder of the source). It also adds `-fdebug-compilation-dir=.` and `-fcoverage-compilation-dir=.` to every command, which makes the working folder that goes into the debug information and the like `.`. So every path inside the repository that goes into a `.ll` or a `.cmd` is a relative path.

For the sources of the required software, `gen.py` moves to the folder of the place (the table of section 5.2) and gives relative paths. In addition, `-ffile-prefix-map` replaces the path of that place in the debug information and the like with the name of the environment variable (example: `IRML_PYTHON_INCLUDE/object.h`). In a `.cmd`, the place is written as the environment variable. So neither a `.ll` nor a `.cmd` holds where the software was in the environment that made it.

The paths of the system headers (`/usr/include/...` and so on) and of Clang's own headers (`/usr/lib/llvm-18/lib/clang/18/include/...` and so on) go in as absolute paths.

So that the same `.ll` come out however many times it is run, `gen.py` runs Clang with the following two settings. These two are not written in the `.cmd` files.

- The environment variable `SOURCE_DATE_EPOCH` is set to `1767225600`. The 4 files made with `--target=systemz-ibm-zos` hold the time of compilation as `zos_translation_time`. This setting fixes the time.
- Where the `setarch` command can be used, Clang is run with address space layout randomization (ASLR) turned off (`setarch x86_64 -R` and so on). In 14 of the `.ll` made with `-fsanitize=memory`, the numbers in the names that Clang gives to some local variables change from run to run because of the randomization. With the randomization off, the content is the same. Where there is no `setarch`, or turning the randomization off is not permitted, Clang is run without turning it off. In that case these 14 files may differ from the record.

When the 1,791 files of the repository were rebuilt twice with these settings, the `.ll` of the two runs were all identical byte for byte.

The folders of the sources are divided into the following two by how `gen.py` uses them.

| | `src_variants/` | `src_features/` |
|---|---|---|
| Content | The 11 basic sources in C, C++, Objective-C, OpenCL and so on (`c_basic.c`, `cpp_feat.cpp`, `omp.c`, `objc.m`, `ocl.cl` and so on) | The 4 small sources for trying particular features (`extra.c`: asm goto and gather, `sve.c`: SVE of AArch64, `vgep.c`: GEP of vectors, `tmpl.cpp`: templates) |
| How `gen.py` uses them | The function `jobs` compiles them with many combinations of optimization levels, options and targets. They are given as paths relative to the top folder of the repository (`tests/gen_tests/src_variants/...`) | The function `named_jobs` compiles them in the folder of the source, giving only the file name. The output has a name like `x_tmpl-O2.ll`, and `ModuleID` and `source_filename` are short, like `tmpl.cpp` (section 5.3) |
| Number of `.ll` | 1,236 | 20 |

`gen.py` chooses the sources it uses by name, so putting other files in `src_variants/` or `src_features/` does not change the `.ll` of `ll/clang/`.

### 5.2 Required software

Besides `src_variants/` and `src_features/`, `gen.py` also uses the sources of the following software as the origin of `.ll`. What is not at hand is skipped without an error, and the `.ll` generated are fewer by that much.

The places to look in are given with options. Without the option the environment variable is used, and without that the default (the path in the working environment).

| Software | Option | Environment variable | Default | Count |
|---|---|---|---|---|
| mypy (the C sources of the runtime library of mypyc) | `--mypyc-dir` | `IRML_MYPYC_DIR` | `/root/.local/share/uv/tools/mypy/lib/python3.13/site-packages/mypyc/lib-rt` | 240 |
| The headers of Python 3.13 (used with mypyc and greenlet) | `--python-include` | `IRML_PYTHON_INCLUDE` | `/usr/include/python3.13` | - |
| greenlet (the C++ sources of the Python package) | `--greenlet-dir` | `IRML_GREENLET_DIR` | `/usr/local/lib/python3.13/dist-packages/greenlet` | 55 |
| Go 1.25.1 (the C sources of cgo; looked for under `src/`) | `--go-root` | `IRML_GO_ROOT` | `/usr/local/go1.25.1` | 195 |
| Ruby 3.3.6 and the gem of rbs 3.4.0 (the C sources of the extension) | `--ruby-root` | `IRML_RUBY_ROOT` | `/opt/ruby-3.3.6` | 45 |

Example:

```
$ python3 tests/gen_tests/gen.py --go-root /usr/lib/go-1.25
$ IRML_GO_ROOT=/usr/lib/go-1.25 python3 tests/gen_tests/gen.py
```

The list is shown with `python3 tests/gen_tests/gen.py --help`.

To make the same `.ll` as the 1,791 files of `ll/clang/`, use the following versions. The record of `tests/expected/digests.json` was confirmed on December 15, 2026 by running `gen.py` with this combination of versions.

| Software | Version |
|---|---|
| Clang | 18.1.3 (the Ubuntu package `1ubuntu1`) |
| mypy | 2.3.1 |
| Python headers | 3.13.18 |
| greenlet | 3.5.6 |
| Go | 1.25.1 |
| Ruby and rbs | 3.3.6 and 3.4.0 |
| System headers (glibc) | 2.39 (Ubuntu 24.04, x86_64) |
| Headers of the C++ standard library (libstdc++) | 13.3.0 |

The 1,791 files made with this combination of versions are all identical byte for byte to the `.ll` recorded in `tests/expected/digests.json`.

With other versions, some `.ll` differ from the record. For example, in the 12 files made from `cpp_coro.cpp` and `cpp_feat.cpp` with `-fprofile-instr-generate -fcoverage-mapping`, the values of the coverage records (the variables that begin with `__covrec_`) change when the contents of the headers of the C++ standard library differ. For a `.ll` that differs from the record, the hash of the XML is not compared (section 8.2).

### 5.3 The 24 files whose names begin with `x_`

The following 24 files are compiled in the folder of the source with a relative path given. So `ModuleID` and `source_filename` of the `.ll` are relative paths. They are made by the function `named_jobs` of `gen.py`.

| Files | Count | Source | Main options |
|---|---|---|---|
| `x_tmpl-*` | 6 | `src_features/tmpl.cpp` | `-std=c++20` |
| `x_extra-*` | 6 | `src_features/extra.c` | `-march=skylake-avx512` |
| `x_sve-*` | 6 | `src_features/sve.c` | `--target=aarch64-linux-gnu -march=armv8-a+sve -ffreestanding` |
| `x_vgep-*` | 2 | `src_features/vgep.c` (run in `gen_tests/`) | `-march=skylake-avx512` |
| `x_ul_c_basic-*` | 2 | `src_variants/c_basic.c` | `-Xclang -emit-llvm-uselists` (writes the order of the use lists) |
| `x_ul_cpp_feat-*` | 2 | `src_variants/cpp_feat.cpp` | `-std=c++20 -Xclang -emit-llvm-uselists` |

These were first made without `gen.py`, and their commands were not kept. The commands were inferred later, and added to `gen.py` after confirming that the rebuilt files were identical byte for byte to the 24 first made. Whether they are exactly the first commands is not known. The present `gen.py` adds the options that make the working folder `.` as described above, so in the 9 files made with `-g` only the `directory` of `DIFile` differs from the files first made.

### 5.4 The `.ll` from the C++ sources (the 114 files of `ll/cxx/`)

The 114 files of `ll/cxx/` are C++ sources compiled with the following one command (`$1` is the name of the source without `.cpp`). `gen_cxx.py` compiles every `.cpp` in `src_c++/`, `src_variants/` and `src_features/` with this command in the folder of the source, and moves the `.ll` made to `ll/cxx/`.

```
clang-18 -march=skylake-avx512 -O3 -mprefer-vector-width=256 -fno-math-errno -fvectorize -mllvm -force-vector-interleave=1 -S -emit-llvm -Rpass-analysis=loop-vectorize -Rpass=loop-vectorize -stdlib=libc++ -fdebug-compilation-dir=. $1.cpp
```

`-fdebug-compilation-dir=.` is, as with `gen.py` (section 5.1), there to make the working folder of the debug information that goes into the positions of the `-Rpass` reports `.`, so that the path of where the repository is kept does not go into the `.ll`. The result of the compilation itself does not change.

The following 9 files, which use features of C++20 (coroutines, concepts, `<=>`, `consteval`, `<ranges>`, `<span>`), have `-std=c++20` added after this command. The other 105 are compiled with the command as it is (C++17, the default of Clang 18).

`cpp_coro`, `cpp_feat`, `l07_coroutines`, `l11_constexpr_consteval`, `l15_concepts_requires`, `l16_three_way_comparison`, `s07_ranges_views`, `s08_span_ops`, `t12_concepts`

The command of each `.ll` is kept in `NAME.ll.cmd`, and the vectorization reports that Clang wrote to standard error (`-Rpass`, `-Rpass-analysis`) in `NAME.ll.remarks`. Clang can be changed with `--clang` or the environment variable `IRML_CLANG` (the default is `clang-18`).

| Source | Count | Content |
|---|---|---|
| `src_c++/v01` to `v12` | 12 | The basics of vectorization (saxpy, sums, `std::vector`, conditional assignment, interleaving, math functions, integers, matrix product, complex numbers, classes, templates, aliasing) |
| `src_c++/n01` to `n20` | 20 | Various shapes of vectorization (8- and 16-bit integers, sums and inner products, accumulation, gather and scatter, masks, strides, reverse order, type conversion, bit operations, variable shifts, early exit, histograms, double loops, math functions, `#pragma` and `__restrict`) |
| `src_c++/s01` to `s22` | 22 | The standard library (containers, `<ranges>`, `<span>`, `optional`, `variant`, `tuple`, algorithms, `<numeric>`, `bitset`, smart pointers, `function`, `<chrono>`, `<random>`, streams, `<regex>`, `any`) |
| `src_c++/l01` to `l25` | 25 | Language features (virtual functions, multiple inheritance and thunks, virtual inheritance, RTTI, exceptions, RAII, coroutines, template specialization, variadic templates, CRTP, `constexpr` and `consteval`, lambdas, operator overloading, moves, concepts, `<=>`, atomics, `thread_local`, threads, inline assembly, unions and bit-fields, `__int128` and `long double`, variadic arguments, `goto` and builtins, linkage and placement new) |
| `src_c++/t01` to `t12` | 12 | Templates (SFINAE, tag dispatch, type lists, expression templates, policies, non-type template arguments, a variadic tuple, `if constexpr`, CTAD, dependent names, a fixed-size matrix, concepts) |
| `src_c++/p01` to `p18` | 18 | Small programs (sorting, Dijkstra's algorithm, graph search, union-find, hashing, Base64, the KMP algorithm, expression evaluation, a bytecode VM, an LRU cache, big integers, the sieve of Eratosthenes, Gaussian elimination, FFT, blur, a JSON tree, N queens and sudoku, a ring buffer, RLE and matrix power) |
| The `.cpp` of `src_variants/` and `src_features/` | 5 | `cpp_coro.cpp`, `cpp_feat.cpp`, `cuda_like.cpp`, `winex.cpp`, `tmpl.cpp` (section 5.1) |

#### The headers of libc++

`-stdlib=libc++` needs the headers of libc++. Ubuntu 24.04 of the working environment did not have the libc++ package (`libc++-18-dev`), and the package source could not be reached, so the headers were made from the official sources of LLVM (the tag `llvmorg-18.1.3`) and put where Clang looks. The procedure is as follows. It was written down from the CMake configuration (`CMakeCache.txt`) and the record of the installation, and is not itself a record of the commands typed.

```
$ git clone --depth 1 --branch llvmorg-18.1.3 --filter=blob:none --sparse https://github.com/llvm/llvm-project.git lp18
$ git -C lp18 sparse-checkout add runtimes libcxx libcxxabi libunwind
$ cmake -G Ninja -S lp18/runtimes -B libcxx-build \
    -DLLVM_ENABLE_RUNTIMES="libcxx;libcxxabi;libunwind" \
    -DCMAKE_C_COMPILER=clang-18 -DCMAKE_CXX_COMPILER=clang++-18 \
    -DCMAKE_INSTALL_PREFIX=$PWD/libcxx-18.1.3
$ ninja -C libcxx-build install-cxx-headers install-cxxabi-headers
$ mkdir -p /usr/lib/llvm-18/include/c++
$ ln -s $PWD/libcxx-18.1.3/include/c++/v1 /usr/lib/llvm-18/include/c++/v1
```

Of the headers made, 1,012 are the files of `libcxx/include` copied as they are, `cxxabi.h` and `__cxxabi_config.h` are copied from `libcxxabi/include`, and `__assertion_handler` is copied from `libcxx/vendor/llvm/default_assertion_handler.in`. `__config_site` and `module.modulemap` are made by CMake. The content of `__config_site` depends on the CMake configuration, so whether it is the same as that of the Ubuntu package is not known. Where the package (`libc++-18-dev`) can be installed, use it. Compiling needs only the headers, and `-S -emit-llvm` does not link, so the library of libc++ is not needed.

#### Results

For all 114 files, `runconv.py cxx` gave the exit code 0 (no `<unparsed>`), `roundtrip.py` gave `same`, and the checks with XML Schema (lxml and `xmllint`) and Schematron gave no errors. When `neg_tests.py` was run on each of the 114, every one of the 31 rewrites was detected in at least one file. `spacing.py` gave `same` for all 114 with each of `ins`, `del` and `del2` (the `.ll` are as Clang wrote them, in the form of the IR printer).

`roundtrip.py` compares after passing through `llvm-as` and `llvm-dis`. Comparing the reverse-converted `.ll` with the original `.ll` as text does not give equality. The reverse conversion does not write the `; Function Attrs:` comments, the empty lines, or the aligning white space before the comment of a label line (`; preds = ...`). Also, the converter joins an `invoke` or a `landingpad` written over several lines into one statement (specification section 18.6), and the reverse conversion writes it on one line. The content of `; Function Attrs:` is kept in the `description` of `<Function_Attrs>` in the XML.

## 6. Checks with the tests of LLVM (`llvm/test`)

The `.ll` in `llvm/test` of the sources of LLVM 18.1.3 (34,847 files) are used for checking too. `llvm/test` is not included in the repository, so the sources of LLVM 18.1.3 (the tag `llvmorg-18.1.3`) are to be prepared separately.

What is tested is the `.ll` in the form the IR printer writes (specification section 1.1). The `.ll` of `llvm/test` are inputs written by people, and they include ways of writing that the IR printer does not write (directly written function attributes, old spellings and so on; specification section 18.6) and IR made invalid on purpose. So only the `.ll` that `llvm-as` accepts are passed through `llvm-as` and `llvm-dis` to normalize them to the form of the IR printer, and the normalized `.ll` are tested. In addition, the original `.ll` are also given to the converter as they are (section 6.5): not all of them need to convert, but what converts must be XML as specified and must come back to the same IR. Each file is given to the converter whole, as one input. A `; RUN:` line is just a comment to the converter.

### 6.1 Making the `.ll` normalized to the form of the IR printer (`mknorm.py`)

```
$ python3 tests/llvmtest/mknorm.py --test-dir llvm-project-llvmorg-18.1.3/llvm/test --out out/norm-ll
```

`mknorm.py` passes every `.ll` under `--test-dir` through `llvm-as`, turns those accepted (33,784 files) back into `.ll` with `llvm-dis`, and writes them to `out/norm-ll/` under the same relative paths. Those that `llvm-as` does not accept (1,063 files) are not written. With `--list FILE`, only the files written in `FILE` (paths relative to `--test-dir`) are handled.

The normalized `.ll` are in the form that the IR printer of LLVM 18.1 writes. The IR printer writes one statement on one line, but writes the list of destinations of `switch`, the clauses of `landingpad`, and what follows `to label` of `invoke` and `callbr` on continuation lines [verified in the 18.1 source: `printInstruction` of `AsmWriter.cpp`].

### 6.2 Checks with the normalized `.ll` (`run_suite.py`)

```
$ python3 tests/llvmtest/run_suite.py out/norm --test-dir out/norm-ll
$ python3 tests/llvmtest/summarize.py out/norm
$ python3 tests/llvmtest/check_schema.py out/norm
```

`run_suite.py` does the following for each file and appends the result to `out/norm/results.jsonl`, one line each. The converted XML is left in `out/norm/xml/`.

1. Pass the file through `llvm-as` and record whether it is correct as IR of LLVM 18.1 (`as_ok`; true for every normalized `.ll`). With `--as-ok FILE KEY`, for a file in the record of `tests/expected/llvm_test.json.gz` (`norm` or `orig`), `llvm-as` is not run and the recorded value is used (section 7.3)
2. Convert with `llvmir2xml.py` and record the exit code (`fwd_rc`; [IMPL-llvmir2xml.md](IMPL-llvmir2xml.md) section 1.3). The converter is called not as a command but inside the worker process (`irml_inproc.py`; section 7.3)
3. A correct IR whose exit code is 0 is turned back into `.ll` with `xml2llvmir.py`, and the original `.ll` and the `.ll` brought back are each passed through `llvm-as | llvm-dis` and then compared (`rt`: `same`, `differ`, `back-invalid`, `rev-error`). Both the original and the restored one are passed from standard input (item 3 of section 7.3)

The expected result is that every normalized `.ll` gives the exit code 0 and `same`. If the run stops partway, running it again with the same arguments skips the files already in `results.jsonl` and continues.

`summarize.py` shows the number of files, the number of correct IR, the breakdown of the exit codes, and the breakdown of the results of the round-trip test. `check_schema.py` checks the XML of `out/norm/xml/` with XML Schema and Schematron, and writes the files that had errors to `out/norm/xsd_bad.json` and `out/norm/sch_bad.json`. The expected result is 0 errors.

### 6.3 Checking the white space between tokens (`spacing.py`)

```
$ find out/norm-ll -name '*.ll' | shuf -n 1000 > list.txt
$ python3 tests/llvmtest/spacing.py list.txt
$ python3 tests/llvmtest/spacing.py list.txt --tab
```

From a `.ll`, a `.ll` with the white space between tokens changed outside strings and comments (a variant) is made, and it is checked that it becomes the same XML as the original `.ll` (specification section 18.6). A difference in the white space between tokens is a form the specification says is handled, so a variant too must become the same XML without an error. The white space is changed in the following ways.

| `--mode` | How it is changed |
|---|---|
| `ins` | White space is put on both sides of `, ( ) [ ] { } < > =` |
| `del` | The white space on both sides of `, ( ) [ ] { } < > =` is removed |
| `del2` | In addition to `del`, the white space between a word and a following `% @ ! # "` is removed (except the `c` before a string) |
| `keep` | Not changed (used together with `--tab`) |

With `--tab`, after the change is applied, all the white space outside strings and comments (including indentation) is turned into tabs (`LLLexer` skips a tab just as it skips a space). With `--check-llvm`, the variant and the original `.ll` are each passed through `llvm-as` and `llvm-dis` (both reading from standard input, so that the module ID and the GUIDs of the summary do not depend on the path) and the results are compared, counted as `llvm-same` and `llvm-diff` apart from the comparison of the XML. This confirms that LLVM 18.1 reads the variant as the same IR (the ground of specification section 18.6) and is not a test of the converter, so `ci_check.py` does not use it. When `--mode` is omitted, the three ways `ins`, `del` and `del2` are tried without `--tab`, and with `--tab` the four ways including `keep`. Strings, including those that span several lines, are not changed.

The original `.ll` is converted first, and for one that does not give the exit code 0 (a form outside the range of the specification, or an invalid IR) the variants are not compared (`orig-err`). A variant that `llvm-as` does not accept is not compared either (`skip`). Any other variant must convert with the exit code 0 (otherwise `err`) and its XML must equal the XML of the original `.ll` (otherwise `diff`). The XML are compared without the comments and without the white space between elements. The white space inside text (the number of spaces, and tabs) is compared too. The expected result is neither `diff` nor `err`; if there is either, the exit code is 1.

With all the `.ll` of tests (2,002 files), the three ways with spaces and the four ways with tabs were tried, and for the 1,984 whose originals convert without an error it was confirmed that all are `same`, except 2 files of `ll/direct/` whose variants `llvm-as` does not accept.

`--check-llvm` was run once on the 994 files of section 6.4 (one in every 34 of the normalized `.ll`) with the three ways with spaces and the four ways with tabs, and all 6,958 cases were `llvm-same` (the results of `llvm-as | llvm-dis` of the variant and of the original `.ll` were equal).

### 6.4 The results of the last run

| Target | Correct IR | Exit code 0 (all `same`) | Exit codes 1 to 3 | Errors in the XML |
|---|---|---|---|---|
| The `.ll` normalized to the form of the IR printer (33,784 files) | 33,784 | 33,784 | 0 | 0 |
| The original `.ll` (34,847 files; section 6.5) | 33,784 | 22,931 (the 22,423 correct IR are all `same`) | 11,916 | 40 (all incorrect IR) |

The table is the result of a run with as many parallel processes as logical cores (2), and there were 0 timeouts.

The check of the white space between tokens (section 6.3) was tried on one in every 34 of the normalized `.ll` in order of name (994 files), with the three ways with spaces and the four ways with tabs. All 6,958 are `same`.

### 6.5 Checks with the original `.ll` (`llvm-orig`)

The `.ll` of `llvm/test` are given to the converter as they are, without normalizing. They are inputs written by people, so they include ways of writing that the IR printer does not write (specification section 18.6), markers that are replaced with `sed` before the file is given to `llvm-as` (`iXLen` and so on), and IR made invalid on purpose, and not all of them need to convert. What is checked is the following.

1. If a correct IR (one `llvm-as` accepts) converts with the exit code 0, its XML passes XML Schema and Schematron (specification chapter 22), and the result of reverse-converting it and passing it through `llvm-as | llvm-dis` is the same as for the original (`same`). A correct IR never gives the exit code 2 (a violation of the delimiter check, specification section 3.2)
2. An incorrect IR (one `llvm-as` does not accept) may give the exit code 0 (the converter does not detect every error of the IR; specification section 18.5). Its XML is well-formed and has no delimiter violation, but may not pass XML Schema or Schematron (the schema side detects the error of the IR). That set is recorded as the expected result, and a change is detected
3. The converter does not die with a Traceback

`run_suite.py` is run with the original `llvm/test` given to `--test-dir`, and then `check_schema.py`. `llvm-as | llvm-dis` is used only for the round-trip comparison; the input to the converter is not processed. The results of the last run:

| `llvm-as` | Exit code | Round trip | Count |
|---|---|---|---|
| accepts | 0 | `same` | 22,423 |
| accepts | 3 (there is an `<unparsed>`) | — | 10,263 |
| accepts | 1 (aborted as invalid input) | — | 1,098 |
| does not accept | 0 | — (not compared) | 508 |
| does not accept | 2 (delimiter violation) | — | 241 |
| does not accept | 3 | — | 188 |
| does not accept | 1 | — | 126 |

In 1,777 of the files with the exit code 3, the only `<unparsed>` came from `readnone`, `readonly` or `writeonly` inside an attribute group (old spellings; the IR parser of LLVM 18.1 accepts them, replacing them with `memory(...)`, but the IR printer does not write them). As specification section 18.6 says, these are to be passed through `llvm-as` and `llvm-dis` before conversion (with the normalized `.ll`, all 33,784 give the exit code 0 and `same`).

Of the 22,931 XML with the exit code 0, 6 have errors with XML Schema and 34 with Schematron (no overlap), all from incorrect IR (duplicate definition of the same global name 12, double definition of metadata 7, reference to undefined metadata 11, no type on `byref`, `byval` and the like 6, undefined struct type 3, a storage word other than `distinct` 1, double definition of a type 1; `Linker/intrinsics-with-unnamed-types.ll` has both the duplicate global name and the double definition of a type, so the breakdown adds up to 41). There are 0 Tracebacks.

## 7. Rough running times

These are times measured in the following working environment.

| Item | Content |
|---|---|
| Environment | A container inside a virtual machine (KVM) in the cloud |
| CPU | `Intel(R) Xeon(R) Processor @ 2.10GHz` (family 6, model 207) |
| CPUs assigned | 2 virtual CPUs (1 thread per core) |
| Cache | L1d 48 KiB, L1i 32 KiB, L2 2 MiB (each per virtual CPU), L3 260 MiB (shared) |
| Memory | 7.8 GiB (no swap) |
| OS | Ubuntu 24.04.5 LTS (Linux 6.18) |
| Software | Python 3.13.16, lxml 6.1.3 (libxml2 2.14.6), LLVM and Clang 18.1.3 |

The container itself has no limit set on CPU or memory (both the CPU limit and the memory limit of the cgroup are unlimited), and can use the virtual CPUs and memory above as they are.

| Processing | Time |
|---|---|
| Generating the `.ll` (`gen.py`: 2,239 commands, of which 1,791 succeed) | about 1 minute 50 seconds |
| Converting the 1,791 files (`runconv.py clang`) | about 1 minute |
| Generating the C++ `.ll` (`gen_cxx.py`: 114 files) | about 32 seconds |
| The round-trip test of the 1,791 files (`roundtrip.py`) | about 2 minutes 20 seconds |
| The 33,784 normalized `.ll` (`run_suite.py`) | about 12 minutes |

The scripts of tests (`gen.py`, `gen_cxx.py`, `runconv.py`, `roundtrip.py`, the scripts of `llvmtest/`) process each `.ll` independently and by default run as many processes in parallel as there are logical cores of the CPU (`os.cpu_count()` of Python) (`gen_cxx.py`, `conv_times.py`, `rev_times.py` and the scripts of `llvmtest/` can change this with `--jobs`; the default of `conv_times.py` and `rev_times.py` is 1). The times above were measured with as many parallel processes as logical cores (2) for `gen.py` and `gen_cxx.py`, 4 for `runconv.py` and `roundtrip.py`, and 3 for `run_suite.py` (`--jobs 3`). The time of `run_suite.py` was measured with a script of the working environment that does the same processing. The times of the checks of the XML are given in [SCHEMA.md](SCHEMA.md) chapter 6.

### 7.1 Conversion time of each `.ll` (`conv_times.py`) and reverse conversion time of each XML (`rev_times.py`)

```
$ python3 tests/conv_times.py
2002 files, total 398.0 s, median 0.160 s, max 3.086 s -> tests/conv-times.csv
```

`conv_times.py` passes the `.ll` of `ll/clang/`, `ll/cxx/` and `ll/direct/` one at a time (by default not in parallel) through `llvmir2xml.py --allow-unparse`, and writes the time each took (including the startup of Python) to `tests/conv-times.csv`. The columns are as follows.

| Column | Content |
|---|---|
| `ll_file` | The path relative to `tests/` |
| `source` | The source from which that `.ll` was made, taken from the command of the `.cmd` file (the argument with the extension of a source; with the folder in front if there is a `cd`; a source of the required software is left with the environment variable, as in `$IRML_GO_ROOT/...`). Empty for `ll/direct/` |
| `source_lines` | The number of lines of the source. Empty when the source is not found (when the environment variable is not set and it is not in the default place of `gen.py` either) |
| `ll_lines`, `ll_bytes` | The number of lines and of bytes of the `.ll` |
| `seconds` | The seconds the conversion took (to three decimal places) |

`tests/conv-times.csv` is the result measured in the working environment above with nothing else running. The total for the 2,002 files is 398.0 seconds, with a median of 0.160 seconds, a mean of 0.199 seconds, a 90th percentile of 0.290 seconds, and a maximum of 3.086 seconds (`greenlet.greenlet_O2_g.ll`, 48,078 lines). 74 files take more than 0.5 seconds and 15 more than 1 second. Even for a nearly empty file, starting Python and lxml and loading the converter takes about 0.11 seconds. For the 88 files of 5,000 lines or more, about 14,800 lines are processed per second (the median; 9,200 to 23,000 lines). Scaled to a `.ll` of 15,000 lines, that is 0.65 to 1.62 seconds (median 1.01 seconds).

The time measured as a command changes by 10 % or more from day to day (30 % depending on what the working environment is assigned), even with the same converter and the same file. To compare before and after a change of the converter, do not measure twice in a row; run the two versions alternately for each file and compare the minimum values (the ratio for one file varies by about ±8 %, so look at the total and at the median of the per-file ratios). The time of the conversion processing alone, measured alternately in the same process, is 0.66 seconds for `parser_O0_g.ll` (14,536 lines) (on the same day as above). Loading the converter (running the module) takes 1.5 ms, and no regular expression is compiled at startup.

The times of the reverse converter are written to another file.

```
$ python3 tests/rev_times.py
1994 files, total 203.3 s, median 0.081 s, max 1.277 s -> tests/rev-times.csv
```

`rev_times.py` passes the XML of `xml/clang/`, `xml/cxx/` and `xml/direct/` one at a time (by default not in parallel) through `xml2llvmir.py`, and writes the time each took (including the startup of Python) to `tests/rev-times.csv`. The columns are `xml_file` (the path relative to `tests/`), `xml_lines`, `xml_bytes`, `ll_lines` (the number of lines of the `.ll` written) and `seconds`.

`tests/rev-times.csv` is the result measured in the working environment above with nothing else running. The total for the 1,994 files is 203.3 seconds, with a median of 0.081 seconds, a mean of 0.102 seconds, a 90th percentile of 0.144 seconds, and a maximum of 1.277 seconds (`greenlet.greenlet_O2_g.xml`, 637,534 lines). Even for a nearly empty file, starting Python and lxml takes about 0.06 seconds. For the 76 files whose `.ll` is 5,000 lines or more, about 28,900 lines of `.ll` are written per second (the median; 10,700 to 42,000 lines).

### 7.2 Time of each step of `ci_check.py`

`ci_check.py` shows the seconds of each step (as in `PASS conv (333 s)`). These are the times of the last run in the working environment above. The number of parallel processes is the default of each script (the number of logical cores, 2).

| Step | Time |
|---|---|
| `tools` | 0 seconds |
| `conv` (converting 2,020 files) | 36 seconds |
| `roundtrip` (round trip of 2,020 files) | 98 seconds |
| `comments` (checking the comments of 2,020 files) | 59 seconds |
| `semantics` (comparing 2,020 files with the IR as LLVM reads it) | 121 seconds |
| `xsd` | 23 seconds |
| `xmllint` | 30 seconds |
| `schematron` | 229 seconds |
| `neg-tests` | 5 seconds |
| `exit-codes` | 1 second |
| `spacing` (114 files × 7 ways) | 63 seconds |
| `llvm-norm` (`mknorm.py`, and conversion and round trip of 33,784 files) | 1,333 seconds |
| `llvm-schema` | 278 seconds |
| `llvm-spacing` (994 files × 7 ways) | 90 seconds |
| `llvm-orig` (conversion and round trip of 34,847 files, and the checks of 22,931 XML) | 857 seconds |

The tests with the files of `tests/` (from `tools` to `spacing`) take about 11 minutes in total, and the tests with `llvm/test` about 43 minutes in total.

### 7.3 How the time of the tests is kept short

The time of the tests is decided less by the conversion itself than by the number of files × the process startups per file. Items 1, 2 and 4 below reduce that (item 3 was considered but not adopted).

1. **The converter is called in-process** (`tests/irml_inproc.py`): instead of starting `python3 llvmir2xml.py` for each file, `runconv.py`, `roundtrip.py`, `run_suite.py` and `spacing.py` load the converter and the reverse converter once when each worker process (as many as logical cores) is initialized, and call their `main` with arguments for each file. The exit code and the content of standard error returned are the same as those of the command (`irml_inproc.fwd(argv)`, `irml_inproc.rev(argv)`). Two startups of Python and lxml (about 0.1 seconds each) per file go away. The results (exit code, XML, `.ll`) are the same as when run as commands.
2. **Whether `llvm-as` accepts a file is taken from the record** (`run_suite.py --as-ok`): `llvm-as` 18.1.3 is fixed, so whether it accepts each file does not change. For a file recorded in `tests/expected/llvm_test.json.gz`, `ci_check.py` does not run `llvm-as` and uses the record (it runs it only for files not in the record).
3. **The normalization of the original `.ll` is not omitted**: in the round-trip comparison, passing the original `.ll` through `llvm-as | llvm-dis` looks as if it could be omitted, but it cannot. If the normalized `.ll` is used as it is, the `; preds = ...` comments that `llvm-dis` writes in use-list order may change when read again by `llvm-as` (8 of the 33,784 files); and if the output of `mknorm.py` is used, the numbering of the local symbols of the summary (`^N`) differs between `llvm-as` given a file name and `llvm-as` reading from standard input (the GUID includes the path of the module; `Assembler/index-value-order.ll`). Both were tried and gave differences, so both the original and the restored one are passed again from standard input.
4. **Schematron is run in parallel** (`schema/check_sch.py`): the XML are checked in parallel by as many workers as logical cores (the XSLT of Schematron is compiled only once per worker). The results are shown in the same order as when checked one after another.

These do not change the results. Compared with a run without them, the per-file results of the 33,784 files of llvm-norm and the 34,847 files of llvm-orig, the byte content of the XML left, and the lists of XSD/Schematron errors were all matched and confirmed equal. On GitHub Actions, the normalized `.ll` that `mknorm.py` makes are also saved in `actions/cache` and reused (section 8.3).

## 8. The list of expected results and the automatic test (`ci_check.py`)

### 8.1 The list of expected results

The table below gives the correct (expected) result of each test. "Step" is the name in `ci_check.py`. `ci_check.py` compares not only the counts but the result of each file with the record of `tests/expected/` (section 8.4).

#### Tests with the files of `tests/`

| Step | What is run | Target | Expected result |
|---|---|---|---|
| `tools` | `llvm-as --version`, `llvm-dis --version` | - | Both are LLVM 18.1.3, and `xmllint` is there |
| `conv` | `runconv.py clang direct cxx` (section 4.2) | The 1,791 files of `ll/clang/` | All exit code 0 |
| (same) | (same) | The 114 files of `ll/cxx/` | All exit code 0 |
| (same) | (same) | The 115 files of `ll/direct/` | Exit code 3 (report of `<unparsed>`) for 13: `t_b15`, `t_bad_words`, `t_cconv`, `t_global_inline_attr`, `t_global_strattr`, `t_group_legacy_attrs`, `t_gtrail`, `t_header_bad`, `t_inline_attrs`, `t_udigit_align`, `t_unparsed_written`, `t_uspace_inst`, `t_uspace_lead`. Exit code 1 (invalid input) for 7: `t_bad_memory`, `t_bad_unwind`, `t_named_md_value`, `t_no_initializer`, `t_nonstruct`, `t_target_bad`, `t_typed_ptr`. Exit code 2 (violation of the delimiter check) for 2: `t_delimiter`, `t_uspace_ideographic`. Exit code 0 for the other 93 |
| (same) | (same) | The XML converted from `ll/direct/` | Identical byte for byte to the XML in `tests/xml/direct/`, with none added and none missing |
| (same) | (same) | The XML converted from `ll/clang/` and `ll/cxx/` | For each `.ll` whose hash is the same as the record of `tests/expected/digests.json`, the hash of the XML is the same as the record too. FAIL if even one `.ll` of the record is missing |
| `roundtrip` | `roundtrip.py` (section 4.3) | The 1,791 files of `ll/clang/`, the 114 files of `ll/cxx/` | All `same` |
| (same) | (same) | The 115 files of `ll/direct/` | `orig-invalid` for 17: `t_b15`, `t_bad_words`, `t_cconv`, `t_dbgrec`, `t_flag`, `t_gtrail`, `t_header_bad`, `t_udigit_align`, `t_udigit_superscript`, `t_udigit_value`, `t_uname_global`, `t_uname_local`, `t_uspace_lead`, `t_uspace_line_separator`, `t_uspace_nel`, `t_uspace_trail`, `t_uspace_value`. `fwd-error` for 9 (the 7 with exit code 1 and the 2 with exit code 2). `rev-error` for 1: `t_uspace_inst`. `differ` for 5: `t_global_inline_attr`, `t_global_strattr`, `t_group_legacy_attrs`, `t_inline_attrs`, `t_unparsed_written`. `same` for the other 83 |
| `comments` | `check_comments.py` (section 4.5) | The 1,791 files of `ll/clang/`, the 114 files of `ll/cxx/` | All `same` |
| (same) | (same) | The 115 files of `ll/direct/` | The result of each file is as recorded (`same` 89, `code-differs` 14, `position` 2, `fwd-error` 9, `rev-error` 1) |
| `semantics` | `check_semantics.py` (section 4.6) | The 1,791 files of `ll/clang/`, the 114 files of `ll/cxx/` | All `same` |
| (same) | (same) | The 115 files of `ll/direct/` | The result of each file is as recorded (`same` 89, `as-error` 25, `fwd-error` 1) |
| `xsd` | `validate.py` (section 4.4) | 2,011 XML | All valid (`2011/2011 valid`, exit code 0) |
| `xmllint` | The XML without `<comment>` checked with `xmllint --schema` | 2,011 XML | All valid (exit code 0) |
| `schematron` | `check_sch.py` (section 4.4) | 2,011 XML | 0 errors, exit code 0. The only warnings are the 27 (the 25 kinds recorded in `tests/expected/tests.json`) that come from the 14 inputs of `ll/direct/` that try the reports of `<unparsed>` and the like |
| `neg-tests` | `neg_tests.py` ([SCHEMA.md](SCHEMA.md) chapter 4) | `xml/clang/c_basic_O2_fprofile-generate.xml` | `31/31 mutations detected` (no FAIL and no SKIP), exit code 0 |
| `exit-codes` | `llvmir2xml.py` and `xml2llvmir.py` run directly | The 15 calls of section 8.5 and the 2 calls without `-o` | Each ends with the exit code of section 8.5. `llvmir2xml.py` writes the XML only when the exit code is 0. Without `-o`, the output goes to the file whose name is the input with its extension replaced |
| `spacing` | `spacing.py` (section 6.3) with spaces and with `--tab` | The 114 files of `ll/cxx/` | All 114 are `same` with each of `ins`, `del`, `del2` with spaces and `keep`, `ins`, `del`, `del2` with tabs (`err`, `diff`, `skip`, `orig-err` are 0), exit code 0 |

#### Tests with `llvm/test` (chapter 6; only with `--llvm-test`)

| Step | What is run | Target | Expected result |
|---|---|---|---|
| `llvm-norm` | `mknorm.py` and `run_suite.py` (sections 6.1 and 6.2) | The `.ll` normalized from the 33,784 of the 34,847 files of `llvm/test` that `llvm-as` accepts | All 33,784 are written, and all give the exit code 0 and `same` |
| `llvm-schema` | `check_schema.py` (section 6.2) | The XML of the normalized `.ll` | 0 files with errors, with XML Schema and with Schematron |
| `llvm-orig` | `run_suite.py` and `check_schema.py` (section 6.5) | The 34,847 files of `llvm/test` as they are | The per-file (whether `llvm-as` accepts, exit code, round trip) and the list of XML with errors are as recorded. In addition, a correct IR with the exit code 0 has no error and is `same`, no correct IR has the exit code 2, and there are 0 Tracebacks |
| `llvm-spacing` | `spacing.py` (section 6.3) with spaces and with `--tab` | One in every 34 of the normalized `.ll` in order of name (994 files) | All 994 are `same` with each of the three ways with spaces and the four ways with tabs (`err`, `diff`, `skip`, `orig-err` are 0), exit code 0 |

### 8.2 How to use `ci_check.py`

```
$ python3 tests/ci_check.py
$ python3 tests/ci_check.py --llvm-test llvm-project-llvmorg-18.1.3/llvm/test
$ python3 tests/ci_check.py --only conv roundtrip
```

Without arguments, the tests of section 8.1 with the files of `tests/` (from `tools` to `spacing`) are run. When the folder of `llvm/test` of LLVM 18.1.3 is given to `--llvm-test`, the tests with `llvm/test` are run too. `--only` runs only the steps given. `--work` is the folder where the results and XML of `llvm/test` are written; when omitted, a new temporary folder is made. Even when the folder of an earlier run is given to `--work`, the earlier results are not used: `run_suite.py` is made to skip the files in `results.jsonl` (section 6.2), but `ci_check.py`, in order to convert every file again with the present converter, deletes the results of that folder (`norm/`, `orig/`) before running `run_suite.py`. The normalized `.ll` (`norm-ll/`) are also rebuilt by `mknorm.py` every time, but with `--keep-norm` the `norm-ll/` of the earlier run is used as it is (the normalized `.ll` are decided by `llvm/test` and `llvm-as` 18.1.3 alone and do not depend on the converter; GitHub Actions uses this; section 8.3). When a list of some of the files in `llvm/test` (paths relative to `llvm/test`) is given to `--llvm-test-list`, only those files are checked (`llvm-spacing` is skipped).

Each step is run after `== conv` is shown; if all its results are right, `PASS conv` is shown, and if even one differs, the results that differed are shown (`exit code of ll/direct/t_b15.ll: expected 1, got 0` and so on; at most 50 lines) and then `FAIL conv`. At the end the list of PASS/FAIL of all the steps is shown, and only when all are PASS is `PASS` shown and the exit code 0. If there is even one FAIL, the names of the FAIL steps are shown, as in `FAIL: conv, xsd`, and the exit code is 1. When run inside GitHub Actions, the FAIL steps are also written as annotations (`::error`) on the page of the run.

`conv` rewrites the XML of `tests/xml/`. When the converter has been changed and the XML changes, `conv` is FAIL and the rewritten XML remain.

The XML of `ll/clang/` and `ll/cxx/` are not in the repository, so `conv` compares hashes, not the XML themselves. If the hash of a `.ll` is the same as the record of `tests/expected/digests.json`, that `.ll` is the same input as when the record was taken, so the hash of the converted XML must be the same as the record too. If it is not, it is shown, as in `xml/clang/c_basic_O2.xml differs from the recorded XML`, and the step is FAIL. With the `.ll` made with the versions of section 5.2, all 1,905 are the same as the record, and every XML is compared. The number compared is shown on the `note:` line.

The comparison with previously converted XML that `conv` makes (the comparison with the XML of `xml/direct/` and the comparison by the hashes above) is not required as a check for IR normalized to the form of the IR printer. That the XML converted from normalized IR is as the specification says can be confirmed, without using earlier conversion results, by the comparison with the IR as LLVM reads it (section 4.6) and the checks with XML Schema and Schematron (section 4.4). The comparison with earlier XML is there to make the checks redundant.

```
== conv
   note: XML of ll/clang and ll/cxx: 1905 compared with the recorded digests
PASS conv (37 s)
```

A `.ll` whose hash differs from the record, because of different versions or for other reasons (sections 5.1 and 5.2), does not have its XML compared, and the number of such files is shown on the `note:` line (`30 .ll of ll/clang and ll/cxx differ from the recorded ones ...; their XML is not compared`). For a `.ll` that was not compared, the exit code, the round trip and the schema checks are still done as for the other `.ll`. To compare with the `.ll` of your environment, run `conv` with `--write-expected` before changing the converter, to record the hashes of the `.ll` and XML of that environment (section 8.4).

### 8.3 GitHub Actions

`.github/workflows/tests.yml` runs the following two jobs on every branch, each time a commit is pushed. Both run on `ubuntu-24.04` and use the Ubuntu packages `llvm-18` (18.1.3) and `libxml2-utils` (`xmllint`), `lxml` 6.1.3 from pip, and Python 3.13.

| Job | What is run |
|---|---|
| `tests` | `python tests/ci_check.py` (the tests with the files of `tests/`) |
| `llvm-test` | Only `llvm/test` of the tag `llvmorg-18.1.3` of the official LLVM repository is checked out, and `ci_check.py --only tools llvm-norm llvm-schema llvm-spacing llvm-orig --llvm-test ... --keep-norm` is run. The normalized `.ll` that `mknorm.py` makes (`norm-ll/`) are saved in `actions/cache` (key `norm-ll-llvmorg-18.1.3-v1`) and are not rebuilt from the second run on |

A job succeeds only when the exit code of `ci_check.py` is 0. The `llvm-test` job takes time (about 43 minutes for the 4 steps in this working environment; section 7.2). The time on the GitHub runners has not been measured.

The `tests` job runs `gen.py` and `gen_cxx.py` before `ci_check.py` to make the `.ll` of `ll/clang/` and `ll/cxx/`. For that it installs the software of the versions of section 5.2 (mypy 2.3.1, greenlet 3.5.6, Go 1.25.1, Ruby 3.3.6, Python 3.13.18) and the Ubuntu packages `llvm-18-dev` (to build `irdump`), `clang-18`, `libobjc-13-dev`, `libc++-18-dev` and `libc++abi-18-dev`. When the contents of the headers of the runner differ from the environment where the record was taken, those `.ll` differ from the record, and the hashes of their XML are not compared (section 8.2).

### 8.4 The record of the expected results (`tests/expected/`)

`tests/expected/tests.json` records, for the tests with the files of `tests/`, the exit code and the round-trip result of each file, the results of the check of the comments, the results of the comparison with the IR as LLVM reads it, the errors and warnings of Schematron, and the results of `neg_tests.py` and `spacing.py`. `tests/expected/digests.json` records the hash of each `.ll` of `ll/clang/` and `ll/cxx/` (`ll`) and the hash of the XML converted from it (`xml`). The hashes are SHA-256 and do not contain the content of the `.ll` or the XML itself. Running `conv` with `--write-expected` rewrites them with the hashes of the `.ll` and XML of that time. `tests/expected/llvm_test.json.gz` records `as_ok`, the exit code and the round-trip result of each file of the normalized `.ll` and of the original `.ll`, the lists of the files with errors, and the results of `spacing.py`.

When a test is added, or when the converter is changed and the expected results change, confirm that the new results are right and then run with `--write-expected` to rewrite the record. Nothing is compared in that run, so each step shows WROTE instead of PASS.

```
$ python3 tests/ci_check.py --write-expected
$ python3 tests/ci_check.py --llvm-test llvm-project-llvmorg-18.1.3/llvm/test --only llvm-norm llvm-schema llvm-spacing llvm-orig --write-expected
```

The present `llvm_test.json.gz` was made from the results of the run of section 6.4 (`mknorm.py`, `run_suite.py` and `check_schema.py` run with the present converter). The results of `llvm-spacing` were recorded by running `spacing.py` on the files chosen from the normalized `.ll` as in section 8.1.

### 8.5 Checking the exit codes (`exit-codes`)

The `exit-codes` step of `ci_check.py` runs the converter and the reverse converter directly in the following 15 ways and checks that each ends with the exit code of the design ([IMPL-llvmir2xml.md](IMPL-llvmir2xml.md) section 1.3, [IMPL-xml2llvmir.md](IMPL-xml2llvmir.md) section 1.3). The `conv` step compares the exit code of each file, but the exit codes that have no input in `ll/` (a wrong argument, a missing file) and the exit codes of the reverse converter cannot be checked there, so this step covers them. It also checks that `llvmir2xml.py` writes the XML only when the exit code is 0 (not with 1, 2 or 3). Where an XML is written, it is written to standard output with `-o -` and checked.

| What is run | Input | Exit code | Case |
|---|---|---|---|
| `llvmir2xml.py` | `ll/direct/t_comments_all.ll -o -` | 0 | Converted |
| (same) | `ll/direct/t_typed_ptr.ll` | 1 | Invalid input (a typed pointer) |
| (same) | `ll/direct/t_no_initializer.ll` | 1 | Invalid input (a global variable without an initializer) |
| (same) | `ll/direct/t_named_md_value.ll` | 1 | Invalid input (a named metadata whose value is not `!{...}`) |
| (same) | `ll/direct/t_delimiter.ll` | 2 | Violation of the delimiter check (specification section 3.2) |
| (same) | `ll/direct/t_delimiter.ll --allow-unparse` | 2 | The same (2 even with `--allow-unparse`) |
| (same) | a file that does not exist | 2 | No input file |
| (same) | `--no-such-option ll/direct/t_comments_all.ll` | 2 | Unknown option |
| (same) | `ll/direct/t_b15.ll` | 3 | Report of `<unparsed>` (no XML is written) |
| (same) | `ll/direct/t_b15.ll --allow-unparse -o -` | 0 | The XML with `<unparsed>` is written |
| `xml2llvmir.py` | `xml/direct/t_comments_all.xml -o -` | 0 | Restored |
| (same) | `ll/direct/t_comments_all.ll` | 1 | An input that is not XML |
| (same) | a file that does not exist | 2 | No input file |
| (same) | `--no-such-option xml/direct/t_comments_all.xml` | 2 | Unknown option |
| (same) | `xml/direct/t_b15.xml -o -` | 3 | A fragment of `<unparsed>` cannot be restored |

In addition, where the output goes when `-o` is omitted ([IMPL-llvmir2xml.md](IMPL-llvmir2xml.md) section 1.2, [IMPL-xml2llvmir.md](IMPL-xml2llvmir.md) section 1.2) is checked in 2 ways. `t_comments_all.ll` copied into a working folder is given to `llvmir2xml.py`, and `t_comments_all.xml` to `xml2llvmir.py`, without `-o`, and it is checked that the exit code is 0, nothing is written to standard output, and `t_comments_all.xml` and `t_comments_all.ll` are written in the same folder.

`t_uspace_*.ll`, `t_udigit_*.ll` and `t_uname_*.ll` are inputs that check how the separation of tokens and letters and digits are decided. The white space that separates tokens is only the four characters space, tab, line feed and carriage return (specification section 3.2), and the letters and digits of LLVM 18.1 are ASCII only. These inputs have Unicode white space (U+00A0, U+3000, U+0085, U+2028, U+2003) between tokens, digits outside ASCII (U+0663, U+00B2, U+0664) written as numbers, or characters outside ASCII used in names without quotes. Except `t_uspace_kept.ll`, `llvm-as` 18.1.3 does not accept them. The converter does not treat these characters as white space or digits. Unicode white space between tokens is not removed and stays together with the tokens around it. The result depends on the input: a report of `<unparsed>` (exit code 3), a violation of the delimiter check (exit code 2), or an XML with the character put into the content of an element as it is (exit code 0; `llvm-as` does not accept the reverse-converted `.ll`). With none of the inputs does an invalid input turn into the XML of another, correct IR. `t_uspace_kept.ll` checks that Unicode white space inside strings, quoted names and comments is kept without being treated as a separator of tokens (inside strings and names it takes the same `\XX` form as the IR printer writes; inside comments it stays as it is).

`t_nonascii_string.ll` checks that characters outside ASCII inside strings (`c"…"`, `section`, `partition`, `gc`, the module-level assembly, the strings of metadata) are written, as the IR printer writes them, as `\XX` for each byte of UTF-8 (specification section 18.6). Characters outside ASCII inside comments are not rewritten.

`t_backslash_name.ll` checks that a `\` in a name is written as `\\`, as the IR printer writes it (an input written with `\5C` also becomes `\\`).

`t_delimiter.ll` is an input that uses the word `iXLen`, which is used in `llvm/test` (`iXLen` is a marker that the RISC-V tests of `llvm/test` (`CodeGen/RISCV/rvv/`) replace with `i32` or `i64` using `sed` before giving the file to `llvm-as`; it is not a type). The word `iXLen`, which cannot be read as a type, goes into the text of one `<value>` together with the value after it, and the white space between them is caught by the delimiter check. It is an example of "the case where it ends up inside the text of an existing element" of specification section 1.1, and `llvm-as` does not accept it.

### 8.6 The kinds of checks

The steps of `ci_check.py` divide into checks of whether the specification is met and checks of the implementation.

What the specification of LLVM-IRML gives is a syntax on XML, not the semantics of the IR. What the specification guarantees is two things: that the XML follows that syntax, and that it is reversible (specification section 2.6). The checks of these two are the checks of whether the specification is met, and they cannot be left out. The syntax includes, besides the form decided by looking at the XML alone, the correspondence with the original IR (the elements are in the order written in the IR, apart from the exceptions; specification section 2.5) (section 4.6).

Of the results that go against the specification, one for which the round-trip test does not pass is an error of reversibility, and one for which the round-trip test passes is an error of syntax.

| Step | What of the specification is checked |
|---|---|
| `roundtrip`, `llvm-norm` | Reversibility |
| `xsd`, `xmllint`, `schematron`, `llvm-schema` | Syntax (the form decided by looking at the XML alone) |
| `semantics` | Syntax (the correspondence with the original IR) |
| `comments` | Syntax (the content and position of comments; specification section 3.1) |
| `neg-tests` | Syntax (that the schema and Schematron, which are part of the specification, detect XML that goes against the syntax as errors) |
| The comparison of exit codes in `conv` | That every input in the range for which the specification guarantees the conversion converts (specification section 1.1), and the classification of invalid inputs and inputs that give `<unparsed>` (specification chapter 18). The exit code is the form in which that classification shows in the implementation |

The rest are checks of the implementation. The specification does not depend on an implementation, so things such as the form of the results not changing with the implementation are checked on the implementation side.

| Step | What is checked |
|---|---|
| The comparison with earlier XML in `conv` | That the XML has not changed from what was converted before. It is there to make the checks redundant (section 8.2) |
| `exit-codes` | The exit codes as commands, and where the output goes (section 8.5) |
| `spacing`, `llvm-spacing`, `llvm-orig` | How the ways of writing that the IR printer does not write are handled. The specification gives these as a reference for implementations (specification section 18.6) |
| `tools` | The versions of the tools used for the checks |

The results for the inputs of `tests/ll/direct/` that are not in the form of the IR printer are checks of the implementation for the same reason.

Even among the checks of whether the specification is met, the importance is not uniform. For example, among errors of syntax, one that does not break the XML, keeps the correspondence with the IR, and passes the round-trip test (writing a `\\` in a name as `\5C`, say) is of low importance among errors of syntax.
