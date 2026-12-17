# Checking with the schema and Schematron (`schema/`)

These are the tools that check the XML written by the converter with XML Schema and ISO Schematron. What is needed is Python 3 and lxml. For how the files are laid out, see [README.md](../README.md).

## 1. Files

| File | Content |
|---|---|
| `LLVM-IRML.xsd` | XML Schema 1.0. Defines the structure of the XML with `<comment>` removed |
| `LLVM-IRML.sch` | The ISO Schematron rules. Made of the phase `structure` and the phase `comments` |
| `irml_strip.py` | A helper module that removes `<comment>` from the XML |
| `validate.py` | Checks with XML Schema |
| `check_sch.py` | Checks with Schematron |
| `neg_tests.py` | Checks that the Schematron rules detect errors |
| `gen_xsd.py` | Generates `LLVM-IRML.xsd` from the keyword constants of the converter |

`validate.py`, `check_sch.py` and `neg_tests.py` import `irml_strip.py`, so they are kept in the same folder.

## 2. XML Schema (`validate.py`)

```
$ python3 schema/validate.py schema/LLVM-IRML.xsd out.xml
1/1 valid
```

The `<comment>` elements of the IR comments are removed before the check (specification chapter 22). If any file is not valid, the exit code is 1. A child of `<body>` is accepted as any element (`xs:any`, `processContents="lax"`), and the known opcodes and the debug records are checked against their global element declarations. This is so that XML Schema 1.0 accepts the undefined instructions of specification section 10.15 (the opcode itself becomes the element name, so the names cannot be listed). The children of `<metadata_def>` are handled the same way: `<name>`, `<mdtuple>`, `<value>` and `<unparsed>` are checked against their global element declarations, and the specialized metadata nodes (specification section 14.2; the identifier after `!` itself becomes the element name, so the names cannot be listed) are accepted as they are. So the XSD does not check the inside of an element whose name has no declaration; the form of an undefined instruction is checked by the Schematron rule `undefined-instruction` (chapter 3), and that `<metadata_def>` has exactly one defining element is checked by a Schematron rule (`metadata`). Checking the output of the converter directly with `xmllint --schema` fails when it has a `<comment>`.

## 3. Schematron (`check_sch.py`)

```
$ python3 schema/check_sch.py schema/LLVM-IRML.sch out.xml
1/1 files without errors
```

Both the phase `structure` (the rules on the structure of the XML without `<comment>`) and the phase `comments` (the rules on `<comment>` itself) are checked (specification section 22.1). If there is an error, the exit code is 1. The rule `undefined-instruction` checks, for a child of `<body>` that is neither a known opcode nor a debug record (an undefined instruction, specification section 10.15), that its child elements are only `<output>`, `<input>` or `<input1>` to `<inputN>` (with no gap and no duplicate; `<input>` when there is one), `<align>` (one decimal number) and `<metadata>`, and that each operand has `<type>` and `<value>` (because the XSD does not check the inside of these elements). `<unparsed>` and the like are shown as warnings, not as errors.

## 4. Testing the Schematron rules (`neg_tests.py`)

```
$ python3 schema/neg_tests.py out.xml
...
31/31 mutations detected
```

Given one XML file without errors, it rewrites the file in 31 ways and checks that the rule for each reports an error. Use an XML file that has branches, global variables and so on. For example, with `tests/xml/clang/c_basic_O2_fprofile-generate.xml` (the conversion of the `.ll` made by compiling `c_basic.c` with `-O2 -fprofile-generate`) all 31 can be tried. An item that rewrites an element the file does not have is shown as SKIP, and the number detected is then less than 31 by that much. If any item is not detected (FAIL), the exit code is 1. SKIP is not treated as FAIL.

## 5. Generating the XSD (`gen_xsd.py`)

```
$ python3 schema/gen_xsd.py
written
```

Rebuilds `schema/LLVM-IRML.xsd` from the keyword constants of the converter (opcodes, attribute names and so on). Run it when the keywords of the converter are changed. To write somewhere else, give the file name as the argument.

## 6. Rough running times

These are the times to check the 1,994 XML files for the tests (`tests/xml/clang/`, `tests/xml/cxx/`, `tests/xml/direct/`), measured in the working environment of [TESTS.md](TESTS.md) chapter 7.

| Check | Time |
|---|---|
| `validate.py` | about 28 seconds |
| `check_sch.py` | about 4 minutes 40 seconds |
