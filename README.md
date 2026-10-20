# LLVM-IRML 変換器

LLVM 18.1 のテキスト形式 IR（`.ll`）を、XML の中間言語 LLVM-IRML に変換する変換器である。仕様は `LLVM-IRML-spec.md` に定める。

- スキーマと Schematron による検査：[SCHEMA.md](SCHEMA.md)
- テスト：[TESTS.md](TESTS.md)

## 1. 必要なもの

| もの | 用途 | 作業環境で使った版 |
|---|---|---|
| Python 3 | すべてのスクリプト | 3.13 |
| lxml | 変換器、スキーマと Schematron の検査 | 6.1.3 |
| LLVM 18.1 の `llvm-as` と `llvm-dis` | 往復テスト（`roundtrip.py`）、`llvm/test` での確認（`tests/llvmtest/`） | 18.1.3 |
| Clang 18.1 の `clang` と `clang++` | テスト用の `.ll` の生成（`gen.py`） | 18.1.3 |

変換器だけを使う場合に必要なのは、Python 3 と lxml だけである。テスト用の `.ll` の生成で使う追加のソフトウェアは、[TESTS.md](TESTS.md) に記す。LLVM と Clang は、ローカルでビルドしたものなども、オプションか環境変数で指定して使える（[TESTS.md](TESTS.md) 2 章）。

## 2. ファイルの置き方

ファイルは次のように置かれている。この配置のままであれば、パスを書き換えずに、どのフォルダからでも実行できる。

```
LLVM-IRML/
  LLVM-IRML-spec.md
  IMPL-llvmir2xml.md
  IMPL-xml2llvmir.md
  README.md
  SCHEMA.md
  TESTS.md
  llvmir2xml.py
  xml2llvmir.py
  schema/
    LLVM-IRML.xsd
    LLVM-IRML.sch
    gen_xsd.py
    validate.py
    check_sch.py
    neg_tests.py
    irml_strip.py
  tests/
    runconv.py
    roundtrip.py
    llvmtest/
      run_suite.py
      mknorm.py
      summarize.py
      check_schema.py
      spacing.py
    gen_tests/
      gen.py
      src/
      src2/
    ll/
      clang/
      direct/
    xml/
      clang/
      direct/
```

`tests/` と `schema/` のスクリプトは、1 つ上のフォルダにある変換器（`llvmir2xml.py`、`xml2llvmir.py`）を使う。変換器を別の場所に置く場合は、環境変数 `IRML_HOME` にそのフォルダを指定する。

各ファイルの説明は 5 章に記す。

## 3. `.ll` から XML へ（`llvmir2xml.py`）

```
$ python3 llvmir2xml.py input.ll -o out.xml
```

| オプション | 意味 |
|---|---|
| `input` | 入力の `.ll`。`-` で標準入力 |
| `-o`、`--output` | 出力先。省略すると標準出力 |
| `--compact` | 字下げをせずに出力する |
| `--strict` | `<unparsed>` が出力された場合か、初期化子の無いグローバル変数があった場合に、終了コード 1 を返し、箇所の一覧を標準エラーに書く（仕様書 14.4 節） |

終了コードは、正常が 0、`--strict` で `<unparsed>` か初期化子の無いグローバル変数があった場合が 1、誤った入力でエラーになった場合が 2、それ以外のエラー（コマンドラインの誤り、入力を読めない、出力を書けない、変換器の内部の誤り）が 3 である（仕様書 14.5 節）。

## 4. XML から `.ll` へ（`xml2llvmir.py`）

```
$ python3 xml2llvmir.py out.xml -o back.ll
```

| オプション | 意味 |
|---|---|
| `input` | 入力の XML |
| `-o`、`--output` | 出力先。省略すると標準出力 |

終了コードは、正常が 0、要素レベルの `<unparsed>` を戻せなかった場合が 1、XML が整形式でないか、逆変換器が理解できない XML の場合が 2、それ以外のエラー（コマンドラインの誤り、入力を読めない、出力を書けない、逆変換器の内部の誤り）が 3 である。

逆変換は仕様の対象外で、往復テストのための道具である。

## 5. ファイルの説明

### 5.1 仕様書と文書

| ファイル | 内容 |
|---|---|
| `LLVM-IRML-spec.md` | LLVM-IRML の仕様書（版 18.1_irml1） |
| `IMPL-llvmir2xml.md` | 変換器 `llvmir2xml.py` の実装の解説（処理の流れ、各関数の役割と処理内容、未対応箇所） |
| `IMPL-xml2llvmir.md` | 逆変換器 `xml2llvmir.py` の実装の解説 |
| `README.md` | この文書。変換器の使い方、必要なもの、ファイルの置き方 |
| `SCHEMA.md` | スキーマと Schematron による検査の使い方 |
| `TESTS.md` | テストの使い方 |

### 5.2 変換器

| ファイル | 内容 |
|---|---|
| `llvmir2xml.py` | `.ll` を LLVM-IRML の XML に変換する変換器（lxml を使用）。使い方は 3 章 |
| `xml2llvmir.py` | XML を `.ll` に戻す逆変換。仕様の対象外で、往復テストのための道具。使い方は 4 章 |

### 5.3 スキーマと検査（`schema/`）

| ファイル | 内容 |
|---|---|
| `LLVM-IRML.xsd` | XML Schema 1.0。`<comment>` を取り除いた文書の構造を定める |
| `gen_xsd.py` | 変換器の語彙（opcode、属性名など）から `LLVM-IRML.xsd` を生成する |
| `LLVM-IRML.sch` | ISO Schematron の規則。フェーズ `structure`（構造の規則）とフェーズ `comments`（`<comment>` の規則）の 2 つがある |
| `irml_strip.py` | 文書から `<comment>` を取り除く補助モジュール。下の 3 つから使う |
| `validate.py` | `<comment>` を除いてから XSD で検査する |
| `check_sch.py` | Schematron の 2 つのフェーズで検査する |
| `neg_tests.py` | 正しい文書をわざと 27 通りに壊し、Schematron が誤りを検出するか確かめる |

使い方は [SCHEMA.md](SCHEMA.md) に記す。

### 5.4 テスト（`tests/`）

| ファイル | 内容 |
|---|---|
| `runconv.py` | `ll/clang/`・`ll/direct/` の `.ll` を XML に変換し、`xml/` に書き出す |
| `roundtrip.py` | 変換・逆変換して、`llvm-as`／`llvm-dis` に通した結果が元と一致するか比べる |
| `llvmtest/run_suite.py`、`llvmtest/mknorm.py`、`llvmtest/summarize.py`、`llvmtest/check_schema.py`、`llvmtest/spacing.py` | LLVM 18.1.3 のテスト（`llvm/test`）の `.ll` での確認。元の `.ll` と、`llvm-as`／`llvm-dis` で IR出力処理の形にそろえた `.ll` で、変換・往復・XML の検査を行う（[TESTS.md](TESTS.md) 5 章） |
| `gen_tests/gen.py` | `src/`・`src2/` などのソースを、さまざまなオプションとターゲットで Clang 18.1.3 に通し、`ll/clang/` に `.ll` を書き出す |
| `gen_tests/src/`、`gen_tests/src2/` | `gen.py` が使う C / C++ / Objective-C / OpenCL などのソース |
| `ll/clang/` | Clang の出力の `.ll` 1,791 個と、それぞれを作ったコマンドの `.cmd` ファイル。作業環境で `gen.py` が作ったもの |
| `ll/direct/` | 機能ごとのテスト入力の `.ll` 91 個。Clang の出力ではなく、1 つのファイルで 1 つの機能を試すように直接書いたもの。コメント（`t_comments*.ll`）、header の誤った行（`t_header_bad.ll`）、サマリー（`t_summary.ll`）などがある |
| `xml/clang/`、`xml/direct/` | `ll/clang/`・`ll/direct/` の `.ll` を `runconv.py` で変換した XML（1,791 個と 87 個）。変換の例として参照できる。`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll` はエラーで止まる入力のため、XML は無い |

`conv_results.json`、`rt_results.json`、`gen_tests/gen_failures.txt` は、スクリプトを実行すると作られる。`xml/` は `runconv.py` を実行すると作り直される。`roundtrip.py` には今は使っていない関数 `regroup` が残っているが、動作には影響しない。使い方は [TESTS.md](TESTS.md) に記す。
