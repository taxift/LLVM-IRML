# LLVM-IRML

LLVM-IRML は、LLVM のテキスト形式 IR（`.ll`）を XML形式で表現するための中間言語である。XML から、元の IR と同じ意味の IR に戻すことができる。

このリポジトリには、LLVM-IRML の仕様書と、そのリファレンス実装が入っている。

- 仕様書：[LLVM-IRML-spec_ja.md](docs/LLVM-IRML-spec_ja.md)（版 18.1_irml4、対象は LLVM 18.1）
- 変換器 `llvmir2xml.py`：`.ll` を LLVM-IRML に変換する
- 逆変換器 `xml2llvmir.py`：LLVM-IRML を `.ll` に戻す
- スキーマ（XML Schema と ISO Schematron）：`schema/`
- テスト：`tests/`

## 1. 必要なもの

| もの | 用途 | 開発環境で使った版 |
|---|---|---|
| Python 3 | 変換器と逆変換器 | 3.13 |
| lxml | 変換器と逆変換器 | 6.1.3 |

インストールの作業は無い。lxml を入れれば、変換器と逆変換器を実行できる（3 章、4 章）。lxml の入れ方の一例を示す。

```
$ python3 -m pip install lxml
```

テストに必要なものは [TESTS_ja.md](docs/TESTS_ja.md) 1 章に記す。

## 2. ファイルの置き方

ファイルは次のように置かれている。この配置のままであれば、パスを書き換えずに、どのフォルダからでも実行できる。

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

`tests/` と `schema/` のスクリプトは、1 つ上のフォルダにある変換器（`llvmir2xml.py`、`xml2llvmir.py`）を使う。変換器を別の場所に置く場合は、環境変数 `IRML_HOME` にそのフォルダを指定する。

各ファイルの説明は 5 章に記す。

## 3. `.ll` から XML へ（`llvmir2xml.py`）

```
$ python3 llvmir2xml.py input.ll            # input.xml に書く
$ python3 llvmir2xml.py input.ll -o out.xml
```

| オプション | 意味 |
|---|---|
| `input` | 入力の `.ll`。`-` で標準入力 |
| `-o`、`--output` | 出力先。省略すると、入力の拡張子を `.xml` に置き換えた名前のファイル。`-` で標準出力（入力が標準入力のときの既定） |
| `--compact` | 字下げをせずに出力する |
| `--allow-unparse` | `<unparsed>` があっても報告せず、`<unparsed>` を含む XML を出力して終了コード 0 を返す。付けなければ、`<unparsed>` があれば XML を出力せず、箇所の一覧を標準エラーに書いて終了コード 3 を返す（仕様書 18.4 節、[IMPL-llvmir2xml_ja.md](docs/IMPL-llvmir2xml_ja.md) 1.2 節） |

終了コードは、正常が 0、誤った入力でエラーになった場合が 1、それ以外のエラー（コマンドラインの誤り、入力を読めない、出力を書けない、変換器の内部の誤り）が 2、`<unparsed>` があった場合（`--allow-unparse` が無いとき。XML は出力しない）が 3 である（[IMPL-llvmir2xml_ja.md](docs/IMPL-llvmir2xml_ja.md) 1.3 節。どの入力を誤りとするかは仕様書 18.5 節）。

## 4. XML から `.ll` へ（`xml2llvmir.py`）

```
$ python3 xml2llvmir.py out.xml                # out.ll に書く
$ python3 xml2llvmir.py out.xml -o back.ll
```

| オプション | 意味 |
|---|---|
| `input` | 入力の XML。`-` で標準入力 |
| `-o`、`--output` | 出力先。省略すると、入力の拡張子を `.ll` に置き換えた名前のファイル。`-` で標準出力（入力が標準入力のときの既定） |

終了コードは、正常が 0、XML が整形式でないか、逆変換器が理解できない XML の場合が 1、それ以外のエラー（コマンドラインの誤り、入力を読めない、出力を書けない、逆変換器の内部の誤り）が 2、要素レベルの `<unparsed>` を戻せなかった場合が 3 である。

逆変換は、仕様書が定める可逆性（仕様書 1.1 節、2.6 節。戻した IR と元の IR を `llvm-as` と `llvm-dis` に通した結果が一致すること）を確かめる往復テストのための道具である。

## 5. ファイルの説明

### 5.1 仕様書と文書（`README.md`・`README_ja.md` 以外は `docs/`）

| ファイル | 内容 |
|---|---|
| [`LLVM-IRML-spec.md`](docs/LLVM-IRML-spec.md)、[`LLVM-IRML-spec_ja.md`](docs/LLVM-IRML-spec_ja.md) | LLVM-IRML の仕様書（版 18.1_irml4）。英語版と日本語版 |
| [`IMPL-llvmir2xml.md`](docs/IMPL-llvmir2xml.md)、[`IMPL-llvmir2xml_ja.md`](docs/IMPL-llvmir2xml_ja.md) | 変換器 `llvmir2xml.py` の実装の解説（処理の流れ、各関数の役割と処理内容、未対応箇所）。英語版と日本語版 |
| [`IMPL-xml2llvmir.md`](docs/IMPL-xml2llvmir.md)、[`IMPL-xml2llvmir_ja.md`](docs/IMPL-xml2llvmir_ja.md) | 逆変換器 `xml2llvmir.py` の実装の解説。英語版と日本語版 |
| [`README.md`](README.md)、[`README_ja.md`](README_ja.md) | この文書（英語版と日本語版）。変換器の使い方、必要なもの、ファイルの置き方 |
| [`SCHEMA.md`](docs/SCHEMA.md)、[`SCHEMA_ja.md`](docs/SCHEMA_ja.md) | スキーマと Schematron による検査の使い方。英語版と日本語版 |
| [`TESTS.md`](docs/TESTS.md)、[`TESTS_ja.md`](docs/TESTS_ja.md) | テストの使い方。英語版と日本語版 |

### 5.2 変換器

| ファイル | 内容 |
|---|---|
| `llvmir2xml.py` | `.ll` を LLVM-IRML に変換する変換器（lxml を使用）。使い方は 3 章 |
| `xml2llvmir.py` | XML を `.ll` に戻す逆変換。仕様書が定める可逆性を確かめる往復テストのための道具。使い方は 4 章 |

### 5.3 スキーマと検査（`schema/`）

| ファイル | 内容 |
|---|---|
| `LLVM-IRML.xsd` | XML Schema 1.0。`<comment>` を取り除いた XML の構造を定める |
| `gen_xsd.py` | 変換器のキーワードの定数（opcode、属性名など）から `LLVM-IRML.xsd` を生成する |
| `LLVM-IRML.sch` | ISO Schematron の規則。フェーズ `structure`（構造の規則）とフェーズ `comments`（`<comment>` の規則）の 2 つがある |
| `irml_strip.py` | XML から `<comment>` を取り除く補助モジュール。下の 3 つから使う |
| `validate.py` | `<comment>` を除いてから XSD で検査する |
| `check_sch.py` | Schematron の 2 つのフェーズで検査する |
| `neg_tests.py` | 正しい XML ファイルをわざと 31 通りに壊し、Schematron が誤りを検出するか確かめる |

使い方は [SCHEMA_ja.md](docs/SCHEMA_ja.md) に記す。

### 5.4 テスト（`tests/`）

| ファイル | 内容 |
|---|---|
| `runconv.py` | `ll/clang/`・`ll/direct/`・`ll/cxx/` の `.ll` を XML に変換し、`xml/` に書き出す |
| `roundtrip.py` | 変換・逆変換して、`llvm-as`／`llvm-dis` に通した結果が元と一致するか比べる |
| `check_comments.py` | IR のコメントが XML に残っているか、逆変換した `.ll` で同じ位置にあるかを確かめる |
| `check_semantics.py` | IR出力処理の形にそろえた `.ll` を変換した XML が、LLVM がその `.ll` を読んだ結果と同じことを表しているかを確かめる（[TESTS_ja.md](docs/TESTS_ja.md) 4.6 節） |
| `irdump/` | LLVM 18.1 のライブラリで `.ll` を読み、LLVM が保持している内容を書き出すプログラム（`check_semantics.py` が使う） |
| `irml_inproc.py` | テストのスクリプトが変換器と逆変換器をプロセスの中で呼ぶための共通部分（[TESTS_ja.md](docs/TESTS_ja.md) 7.3 節） |
| `ci_check.py` | すべてのテストを実行し、結果が `expected/` に記録した正しい結果と一致するか確かめる。すべて一致したときだけ PASS（終了コード 0）になり、FAIL のときは、どのテストのどのファイルが違ったかを表示する（[TESTS_ja.md](docs/TESTS_ja.md) 8 章） |
| `expected/tests.json`、`expected/llvm_test.json.gz` | `ci_check.py` が比べる正しい結果 |
| `expected/digests.json` | `ll/clang/`・`ll/cxx/` の各 `.ll` と、それを変換した XML の SHA-256 のハッシュ。`ci_check.py` が、作り直した `.ll` と XML を確かめるのに使う |
| `conv_times.py`、`conv-times.csv` | `ll/` の `.ll` を 1 つずつ変換器に通して時間を測り、ソースの行数・`.ll` の行数とともに CSV に書く（[TESTS_ja.md](docs/TESTS_ja.md) 7 章）。`conv-times.csv` は作業環境で測った結果 |
| `rev_times.py`、`rev-times.csv` | `xml/` の XML を 1 つずつ逆変換器に通して時間を測り、CSV に書く（[TESTS_ja.md](docs/TESTS_ja.md) 7 章）。`rev-times.csv` は作業環境で測った結果 |
| `llvmtest/run_suite.py`、`llvmtest/mknorm.py`、`llvmtest/summarize.py`、`llvmtest/check_schema.py`、`llvmtest/spacing.py` | LLVM 18.1.3 のテスト（`llvm/test`）の `.ll` での確認。`llvm-as` が受け付ける `.ll` を `llvm-as`／`llvm-dis` で IR出力処理の形にそろえ、変換・往復・XML の検査を行う。元の `.ll` をそのまま変換する確認（変換できたものが仕様どおりの XML で、同じ IR に戻ること）も行う（[TESTS_ja.md](docs/TESTS_ja.md) 6 章） |
| `gen_tests/gen.py` | `src_variants/`・`src_features/` などのソースを、さまざまなオプションとターゲットで Clang 18.1.3 に通し、`ll/clang/` に `.ll` を書き出す。`.ll` の名前は、ソースの名前とオプションから付ける（`c_basic_O2_fprofile-generate.ll` など） |
| `gen_tests/gen_cxx.py` | `src_c++/`・`src_variants/`・`src_features/` の C++ のソースを、1 つの決まったコマンド（`-O3 -march=skylake-avx512 -stdlib=libc++` など）で Clang 18.1.3 に通し、`ll/cxx/` に `.ll` を書き出す |
| `gen_tests/src_variants/` | `gen.py` が多くのオプションとターゲットの組み合わせでコンパイルする、C / C++ / Objective-C / OpenCL などの基本のソース（11 個） |
| `gen_tests/src_features/` | `gen.py` が特定の機能を試すために使う小さなソース（4 個） |
| `gen_tests/src_c++/` | `gen_cxx.py` が使う C++ のソース（109 個）。ベクトル化、標準ライブラリ、言語の機能、テンプレート、小さなプログラムを試す |
| `ll/clang/` | Clang の出力の `.ll` 1,791 個と、それぞれを作ったコマンドの `.cmd` ファイル。リポジトリには入れていない。`gen.py` で作る（[TESTS_ja.md](docs/TESTS_ja.md) 4.1 節） |
| `ll/cxx/` | C++ のソースからの `.ll` 114 個と、それぞれを作ったコマンドの `.cmd` ファイル、ベクトル化の報告の `.remarks` ファイル。リポジトリには入れていない。`gen_cxx.py` で作る（[TESTS_ja.md](docs/TESTS_ja.md) 4.1 節） |
| `ll/direct/` | 機能ごとのテスト入力の `.ll` 115 個。Clang の出力ではなく、1 つのファイルで 1 つの機能を試すように直接書いたもの。コメント（`t_comments*.ll`）、header の誤った行（`t_header_bad.ll`）、サマリー（`t_summary.ll`）などがある |
| `xml/clang/`、`xml/cxx/` | `ll/clang/`・`ll/cxx/` の `.ll` を `runconv.py` で変換した XML（1,791 個、114 個）。リポジトリには入れていない。`runconv.py` が作る |
| `xml/direct/` | `ll/direct/` の `.ll` を `runconv.py` で変換した XML（106 個）。変換の例として参照できる。`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll`、`t_no_initializer.ll`、`t_named_md_value.ll`、`t_delimiter.ll` はエラーで止まる入力のため、XML は無い |

`conv_results.json`、`rt_results.json`、`gen_tests/gen_failures.txt` は、スクリプトを実行すると作られる。`xml/` は `runconv.py` を実行すると作り直される。使い方は [TESTS_ja.md](docs/TESTS_ja.md) に記す。

### 5.5 GitHub Actions（`.github/workflows/tests.yml`）

どのブランチでも、コミットを push するたびに `tests/ci_check.py` を `ubuntu-24.04` で実行する。`tests/` のファイルでのテストと、LLVM 18.1.3 の `llvm/test` でのテストの 2 つのジョブがある（[TESTS_ja.md](docs/TESTS_ja.md) 8.3 節）。

## 6. 開発について

LLVM-IRMLの設計、仕様の定義は開発者が行った。最初のコミットの通り、最初の実装は開発者が行い、それ以降の実装と文書の作成にはLLM（チャット形式。コーディングエージェントではない）を用いている。内容を確認し、開発者が承認、修正したもののみがコミットに反映されている。
