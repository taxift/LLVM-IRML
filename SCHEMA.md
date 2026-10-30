# スキーマと Schematron による検査（`schema/`）

変換器が出力した XML を、XML Schema と ISO Schematron で検査する道具である。必要なものとファイルの置き方は [README.md](README.md) を参照。

## 1. ファイル

| ファイル | 内容 |
|---|---|
| `LLVM-IRML.xsd` | XML Schema 1.0。`<comment>` を取り除いた文書の構造を定める |
| `LLVM-IRML.sch` | ISO Schematron の規則。フェーズ `structure` とフェーズ `comments` からなる |
| `irml_strip.py` | 文書から `<comment>` を取り除く補助モジュール |
| `validate.py` | XML Schema で検査する |
| `check_sch.py` | Schematron で検査する |
| `neg_tests.py` | Schematron の規則が誤りを検出するか確かめる |
| `gen_xsd.py` | 変換器の語彙から `LLVM-IRML.xsd` を生成する |

`validate.py`・`check_sch.py`・`neg_tests.py` は `irml_strip.py` を読み込むため、同じフォルダに置く。

## 2. XML Schema（`validate.py`）

```
$ python3 schema/validate.py schema/LLVM-IRML.xsd out.xml
1/1 valid
```

IR のコメントの `<comment>` 要素を取り除いてから検査する（仕様書 18 章）。妥当でないファイルがあれば終了コード 1 を返す。変換器の出力をそのまま `xmllint --schema` で検査すると、`<comment>` がある場合は失敗する。

## 3. Schematron（`check_sch.py`）

```
$ python3 schema/check_sch.py schema/LLVM-IRML.sch out.xml
1/1 files without errors
```

フェーズ `structure`（`<comment>` を除いた文書の構造の規則）と、フェーズ `comments`（`<comment>` 自体の規則）の両方を検査する（仕様書 18.1 節）。誤りがあれば終了コード 1 を返す。`<unparsed>` などは誤りではなく警告として表示する。

## 4. Schematron の規則のテスト（`neg_tests.py`）

```
$ python3 schema/neg_tests.py out.xml
...
28/28 mutations detected
```

誤りの無い文書を 1 つ渡すと、それを 28 通りに書き換え、それぞれ該当する規則が誤りを報告するか確かめる。渡す文書には、分岐や大域変数などを含むものを使う。たとえば `tests/xml/clang/c_basic_O2_fprofile-generate.xml`（`c_basic.c` を `-O2 -fprofile-generate` でコンパイルした `.ll` を変換したもの）では 28 個すべてを試せる。含まない要素を書き換える項目は SKIP と表示され、その分、検出数は 28 より少なくなる。検出されなかった項目（FAIL）があれば終了コード 1 を返す。SKIP は FAIL として扱わない。

## 5. XSD の生成（`gen_xsd.py`）

```
$ python3 schema/gen_xsd.py
written
```

変換器の語彙（opcode、属性名など）から `schema/LLVM-IRML.xsd` を作り直す。変換器の語彙を変えたときに実行する。出力先を変える場合は、引数にファイル名を渡す。

## 6. 実行時間の目安

テスト用の XML 1,875 個（`tests/xml/clang/` と `tests/xml/direct/`。`tests/xml/cxx/` を加える前）を検査した時間である。[TESTS.md](TESTS.md) 6 章の作業環境で測った。

| 検査 | 時間 |
|---|---|
| `validate.py` | 約 25 秒 |
| `check_sch.py` | 約 7 分 |
