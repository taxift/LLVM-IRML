# LLVM-IRML

LLVM-IRML is an intermediate language for expressing the textual IR of LLVM (`.ll`) in XML form. From the XML, an IR of the same meaning as the original IR can be brought back.

This repository holds the specification of LLVM-IRML and its reference implementation.

- The specification: [LLVM-IRML-spec.md](docs/LLVM-IRML-spec.md) (version 18.1_irml4, for LLVM 18.1)
- The converter `llvmir2xml.py`: converts `.ll` to LLVM-IRML
- The reverse converter `xml2llvmir.py`: turns LLVM-IRML back into `.ll`
- The schemas (XML Schema and ISO Schematron): `schema/`
- The tests: `tests/`

## 1. Requirements

| Item | Used for | Version used in the development environment |
|---|---|---|
| Python 3 | the converter and the reverse converter | 3.13 |
| lxml | the converter and the reverse converter | 6.1.3 |

There is nothing to install for LLVM-IRML itself. With lxml installed, the converter and the reverse converter can be run (chapters 3 and 4). One way to install lxml is as follows.

```
$ python3 -m pip install lxml
```

What is needed for the tests is given in [TESTS.md](docs/TESTS.md) chapter 1.

## 2. Layout of the files

The files are laid out as follows. With this layout kept, the scripts run from any folder without rewriting paths.

```
LLVM-IRML/
  README.md
  README_ja.md
  llvmir2xml.py
  xml2llvmir.py
  docs/
    LLVM-IRML-spec.md
    LLVM-IRML-spec_ja.md
    IMPL-llvmir2xml.md
    IMPL-llvmir2xml_ja.md
    IMPL-xml2llvmir.md
    IMPL-xml2llvmir_ja.md
    SCHEMA.md
    SCHEMA_ja.md
    TESTS.md
    TESTS_ja.md
  schema/
    LLVM-IRML.xsd
    LLVM-IRML.sch
    gen_xsd.py
    validate.py
    check_sch.py
    neg_tests.py
    irml_strip.py
  .github/
    workflows/
      tests.yml
  tests/
    runconv.py
    roundtrip.py
    check_comments.py
    check_semantics.py
    irdump/
      irdump.cpp
      build.sh
    ci_check.py
    irml_inproc.py
    conv_times.py
    conv-times.csv
    rev_times.py
    rev-times.csv
    expected/
      tests.json
      llvm_test.json.gz
    llvmtest/
      run_suite.py
      mknorm.py
      summarize.py
      check_schema.py
      spacing.py
    gen_tests/
      gen.py
      gen_cxx.py
      src_variants/
      src_features/
      src_c++/
    ll/
      clang/
      direct/
      cxx/
    xml/
      clang/
      direct/
      cxx/
```

The scripts in `tests/` and `schema/` use the converters in the folder one level up (`llvmir2xml.py`, `xml2llvmir.py`). To keep the converters somewhere else, set the environment variable `IRML_HOME` to that folder.

Each file is described in chapter 5.

## 3. From `.ll` to XML (`llvmir2xml.py`)

```
$ python3 llvmir2xml.py input.ll            # writes input.xml
$ python3 llvmir2xml.py input.ll -o out.xml
```

| Option | Meaning |
|---|---|
| `input` | The input `.ll`. `-` for standard input |
| `-o`, `--output` | Where to write. When omitted, the file whose name is the input with its extension replaced by `.xml`. `-` for standard output (the default when the input is standard input) |
| `--compact` | Write without indentation |
| `--allow-unparse` | Do not report `<unparsed>`: write the XML with the `<unparsed>` and return the exit code 0. Without it, when there is an `<unparsed>`, no XML is written, the list of the places is written to standard error, and the exit code is 3 (specification section 18.4, [IMPL-llvmir2xml.md](docs/IMPL-llvmir2xml.md) section 1.2) |

The exit code is 0 for success, 1 when an invalid input caused an error, 2 for any other error (a wrong command line, an input that cannot be read, an output that cannot be written, an internal error of the converter), and 3 when there was an `<unparsed>` (without `--allow-unparse`; no XML is written) ([IMPL-llvmir2xml.md](docs/IMPL-llvmir2xml.md) section 1.3; which inputs are invalid is given in specification section 18.5).

## 4. From XML to `.ll` (`xml2llvmir.py`)

```
$ python3 xml2llvmir.py out.xml                # writes out.ll
$ python3 xml2llvmir.py out.xml -o back.ll
```

| Option | Meaning |
|---|---|
| `input` | The input XML. `-` for standard input |
| `-o`, `--output` | Where to write. When omitted, the file whose name is the input with its extension replaced by `.ll`. `-` for standard output (the default when the input is standard input) |

The exit code is 0 for success, 1 when the XML is not well-formed or is an XML the reverse converter cannot understand, 2 for any other error (a wrong command line, an input that cannot be read, an output that cannot be written, an internal error of the reverse converter), and 3 when an element-level `<unparsed>` could not be restored.

The reverse conversion is a tool for the round-trip test, which checks the reversibility that the specification defines (specification sections 1.1 and 2.6: the IR brought back and the original IR give the same result when passed through `llvm-as` and `llvm-dis`).

## 5. Description of the files

### 5.1 Specification and documents (in `docs/`, except `README.md` and `README_ja.md`)

| File | Content |
|---|---|
| [`LLVM-IRML-spec.md`](docs/LLVM-IRML-spec.md), [`LLVM-IRML-spec_ja.md`](docs/LLVM-IRML-spec_ja.md) | The specification of LLVM-IRML (version 18.1_irml4), in English and in Japanese |
| [`IMPL-llvmir2xml.md`](docs/IMPL-llvmir2xml.md), [`IMPL-llvmir2xml_ja.md`](docs/IMPL-llvmir2xml_ja.md) | The description of the implementation of the converter `llvmir2xml.py` (the flow of the processing, the role and processing of each function, what is not supported), in English and in Japanese |
| [`IMPL-xml2llvmir.md`](docs/IMPL-xml2llvmir.md), [`IMPL-xml2llvmir_ja.md`](docs/IMPL-xml2llvmir_ja.md) | The description of the implementation of the reverse converter `xml2llvmir.py`, in English and in Japanese |
| [`README.md`](README.md), [`README_ja.md`](README_ja.md) | This document (in English and in Japanese). How to use the converters, the requirements, the layout of the files |
| [`SCHEMA.md`](docs/SCHEMA.md), [`SCHEMA_ja.md`](docs/SCHEMA_ja.md) | How to use the checks with the schema and Schematron, in English and in Japanese |
| [`TESTS.md`](docs/TESTS.md), [`TESTS_ja.md`](docs/TESTS_ja.md) | How to use the tests, in English and in Japanese |

### 5.2 Converters

| File | Content |
|---|---|
| `llvmir2xml.py` | The converter that converts `.ll` to LLVM-IRML (uses lxml). Usage in chapter 3 |
| `xml2llvmir.py` | The reverse conversion that turns XML back into `.ll`. A tool for the round-trip test, which checks the reversibility that the specification defines. Usage in chapter 4 |

### 5.3 Schema and checks (`schema/`)

| File | Content |
|---|---|
| `LLVM-IRML.xsd` | XML Schema 1.0. Defines the structure of the XML with `<comment>` removed |
| `gen_xsd.py` | Generates `LLVM-IRML.xsd` from the keyword constants of the converter (opcodes, attribute names and so on) |
| `LLVM-IRML.sch` | The ISO Schematron rules. There are two phases: `structure` (the rules on the structure) and `comments` (the rules on `<comment>`) |
| `irml_strip.py` | A helper module that removes `<comment>` from the XML. Used by the three below |
| `validate.py` | Checks with the XSD after removing `<comment>` |
| `check_sch.py` | Checks with the two phases of Schematron |
| `neg_tests.py` | Breaks a correct XML file on purpose in 31 ways and checks that Schematron detects the errors |

Usage is given in [SCHEMA.md](docs/SCHEMA.md).

### 5.4 Tests (`tests/`)

| File | Content |
|---|---|
| `runconv.py` | Converts the `.ll` of `ll/clang/`, `ll/direct/` and `ll/cxx/` to XML and writes them to `xml/` |
| `roundtrip.py` | Converts and reverse-converts, and compares the result of passing through `llvm-as`/`llvm-dis` with the original |
| `check_comments.py` | Checks that the IR comments are kept in the XML and are at the same positions in the reverse-converted `.ll` |
| `check_semantics.py` | Checks that the XML converted from a `.ll` normalized to the form of the IR printer says the same as what LLVM reads from that `.ll` ([TESTS.md](docs/TESTS.md) section 4.6) |
| `irdump/` | The program that reads a `.ll` with the LLVM 18.1 libraries and writes out what LLVM holds (used by `check_semantics.py`) |
| `irml_inproc.py` | The common part with which the test scripts call the converter and the reverse converter inside the process ([TESTS.md](docs/TESTS.md) section 7.3) |
| `ci_check.py` | Runs every test and checks that the results equal the expected results recorded in `expected/`. It is PASS (exit code 0) only when all are equal; on FAIL it shows which file of which test differed ([TESTS.md](docs/TESTS.md) chapter 8) |
| `expected/tests.json`, `expected/llvm_test.json.gz` | The expected results that `ci_check.py` compares with |
| `expected/digests.json` | The SHA-256 hashes of each `.ll` of `ll/clang/` and `ll/cxx/` and of the XML converted from it. `ci_check.py` uses them to check the regenerated `.ll` and XML |
| `conv_times.py`, `conv-times.csv` | Passes the `.ll` of `ll/` through the converter one at a time, measures the time, and writes it to a CSV with the number of lines of the source and of the `.ll` ([TESTS.md](docs/TESTS.md) chapter 7). `conv-times.csv` is the result measured in the working environment |
| `rev_times.py`, `rev-times.csv` | Passes the XML of `xml/` through the reverse converter one at a time, measures the time, and writes it to a CSV ([TESTS.md](docs/TESTS.md) chapter 7). `rev-times.csv` is the result measured in the working environment |
| `llvmtest/run_suite.py`, `llvmtest/mknorm.py`, `llvmtest/summarize.py`, `llvmtest/check_schema.py`, `llvmtest/spacing.py` | The checks with the `.ll` of the tests of LLVM 18.1.3 (`llvm/test`). The `.ll` that `llvm-as` accepts are normalized to the form of the IR printer with `llvm-as`/`llvm-dis`, then converted, round-tripped, and their XML checked. The original `.ll` are also converted as they are (to check that what is converted is XML as specified and comes back to the same IR) ([TESTS.md](docs/TESTS.md) chapter 6) |
| `gen_tests/gen.py` | Passes the sources in `src_variants/`, `src_features/` and so on through Clang 18.1.3 with various options and targets, and writes the `.ll` to `ll/clang/`. The name of a `.ll` is made from the name of the source and the options (`c_basic_O2_fprofile-generate.ll` and so on) |
| `gen_tests/gen_cxx.py` | Passes the C++ sources in `src_c++/`, `src_variants/` and `src_features/` through Clang 18.1.3 with one fixed command (`-O3 -march=skylake-avx512 -stdlib=libc++` and so on), and writes the `.ll` to `ll/cxx/` |
| `gen_tests/src_variants/` | The basic sources in C / C++ / Objective-C / OpenCL and so on that `gen.py` compiles with many combinations of options and targets (11 files) |
| `gen_tests/src_features/` | Small sources that `gen.py` uses to try particular features (4 files) |
| `gen_tests/src_c++/` | The C++ sources that `gen_cxx.py` uses (109 files). They try vectorization, the standard library, language features, templates, and small programs |
| `ll/clang/` | The 1,791 `.ll` written by Clang, and the `.cmd` file of the command that made each. Not kept in the repository. Made with `gen.py` ([TESTS.md](docs/TESTS.md) section 4.1) |
| `ll/cxx/` | The 114 `.ll` from the C++ sources, the `.cmd` file of the command that made each, and the `.remarks` files of the vectorization reports. Not kept in the repository. Made with `gen_cxx.py` ([TESTS.md](docs/TESTS.md) section 4.1) |
| `ll/direct/` | The 115 `.ll` that are test inputs for single features. They are not output of Clang but written directly so that one file tries one feature. There are comments (`t_comments*.ll`), invalid header lines (`t_header_bad.ll`), the summary (`t_summary.ll`) and so on |
| `xml/clang/`, `xml/cxx/` | The XML converted with `runconv.py` from the `.ll` of `ll/clang/` and `ll/cxx/` (1,791 and 114 files). Not kept in the repository. Made by `runconv.py` |
| `xml/direct/` | The XML converted with `runconv.py` from the `.ll` of `ll/direct/` (106 files). They can be read as examples of the conversion. `t_nonstruct.ll`, `t_target_bad.ll`, `t_typed_ptr.ll`, `t_bad_memory.ll`, `t_no_initializer.ll`, `t_named_md_value.ll` and `t_delimiter.ll` are inputs that stop with an error, so they have no XML |

`conv_results.json`, `rt_results.json` and `gen_tests/gen_failures.txt` are made when the scripts are run. `xml/` is rebuilt when `runconv.py` is run. Usage is given in [TESTS.md](docs/TESTS.md).

### 5.5 GitHub Actions (`.github/workflows/tests.yml`)

On every branch, each time a commit is pushed, `tests/ci_check.py` is run on `ubuntu-24.04`. There are two jobs: the tests with the files in `tests/`, and the tests with `llvm/test` of LLVM 18.1.3 ([TESTS.md](docs/TESTS.md) section 8.3).

## 6. About the development

The developer designed LLVM-IRML and defined its specification. As the first commit shows, the developer wrote the initial implementation; for the implementation after that and for writing the documents, an LLM (in chat form, not a coding agent) is used. Only what the developer has checked, and approved or revised, is reflected in the commits.
