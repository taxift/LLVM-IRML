# スキーマと Schematron による検査（`schema/`）

変換器が出力した XML を、XML Schema と ISO Schematron で検査する道具である。必要なものは Python 3 と lxml である。ファイルの置き方は [README_ja.md](../README_ja.md) を参照。

## 1. ファイル

| ファイル | 内容 |
|---|---|
| `LLVM-IRML.xsd` | XML Schema 1.0。`<comment>` を取り除いた XML の構造を定める |
| `LLVM-IRML.sch` | ISO Schematron の規則。フェーズ `structure` とフェーズ `comments` からなる |
| `irml_strip.py` | XML から `<comment>` を取り除く補助モジュール |
| `validate.py` | XML Schema で検査する |
| `check_sch.py` | Schematron で検査する |
| `neg_tests.py` | Schematron の規則が誤りを検出するか確かめる |
| `gen_xsd.py` | 変換器のキーワードの定数から `LLVM-IRML.xsd` を生成する |

`validate.py`・`check_sch.py`・`neg_tests.py` は `irml_strip.py` を読み込むため、同じフォルダに置く。

## 2. XML Schema（`validate.py`）

```
$ python3 schema/validate.py schema/LLVM-IRML.xsd out.xml
1/1 valid
```

IR のコメントの `<comment>` 要素を取り除いてから検査する（仕様書 22 章）。妥当でないファイルがあれば終了コード 1 を返す。`<body>` の子は任意の要素（`xs:any`、`processContents="lax"`）として受け付け、既知の opcode とデバッグレコードはグローバルな要素宣言に対して検査する。これは、仕様書 10.15 節の未定義の命令（opcode がそのまま要素名になるので、名前を列挙できない）を XML Schema 1.0 で受け付けるためである。`<metadata_def>` の子も同じ方式で、`<name>`・`<mdtuple>`・`<value>`・`<unparsed>` はグローバルな要素宣言に対して検査し、特殊なメタデータノード（仕様書 14.2 節。`!` の後の識別子がそのまま要素名になるので、名前を列挙できない）はそのまま受け付ける。そのため、宣言の無い名前の要素は XSD では中身を検査されず、未定義の命令の形は Schematron の規則 `undefined-instruction`（3 章）で、`<metadata_def>` の定義要素が 1 つだけであることは Schematron の規則（`metadata`）で検査する。変換器の出力をそのまま `xmllint --schema` で検査すると、`<comment>` がある場合は失敗する。

## 3. Schematron（`check_sch.py`）

```
$ python3 schema/check_sch.py schema/LLVM-IRML.sch out.xml
1/1 files without errors
```

フェーズ `structure`（`<comment>` を除いた XML の構造の規則）と、フェーズ `comments`（`<comment>` 自体の規則）の両方を検査する（仕様書 22.1 節）。誤りがあれば終了コード 1 を返す。規則 `undefined-instruction` は、`<body>` の子のうち既知の opcode でもデバッグレコードでもない要素（未定義の命令、仕様書 10.15 節）について、子要素が `<output>`・`<input>` または `<input1>`〜`<inputN>`（欠番と重複なし。1 つなら `<input>`）・`<align>`（10 進の数 1 つ）・`<metadata>` だけで、各オペランドが `<type>` と `<value>` を持つことを検査する（XSD はこれらの要素の中身を検査しないため）。`<unparsed>` などは誤りではなく警告として表示する。

## 4. Schematron の規則のテスト（`neg_tests.py`）

```
$ python3 schema/neg_tests.py out.xml
...
31/31 mutations detected
```

誤りの無い XML ファイルを 1 つ渡すと、それを 31 通りに書き換え、それぞれ該当する規則が誤りを報告するか確かめる。渡す XML ファイルには、分岐や大域変数などを含むものを使う。たとえば `tests/xml/clang/c_basic_O2_fprofile-generate.xml`（`c_basic.c` を `-O2 -fprofile-generate` でコンパイルした `.ll` を変換したもの）では 31 個すべてを試せる。含まない要素を書き換える項目は SKIP と表示され、その分、検出数は 31 より少なくなる。検出されなかった項目（FAIL）があれば終了コード 1 を返す。SKIP は FAIL として扱わない。

## 5. XSD の生成（`gen_xsd.py`）

```
$ python3 schema/gen_xsd.py
written
```

変換器のキーワードの定数（opcode、属性名など）から `schema/LLVM-IRML.xsd` を作り直す。変換器のキーワードを変えたときに実行する。出力先を変える場合は、引数にファイル名を渡す。

## 6. 実行時間の目安

テスト用の XML 1,994 個（`tests/xml/clang/`、`tests/xml/cxx/`、`tests/xml/direct/`）を検査した時間である。[TESTS_ja.md](TESTS_ja.md) 7 章の作業環境で測った。

| 検査 | 時間 |
|---|---|
| `validate.py` | 約 28 秒 |
| `check_sch.py` | 約 4 分 40 秒 |
