# llvmir2xml.py 実装解説

- 対象: `llvmir2xml.py`（LLVM 18.1 のテキスト形式 IR から LLVM-IRML への変換器）
- 対応する仕様: `LLVM-IRML-spec_ja.md`（版 `18.1_irml4`）
- 本書の位置づけ: 変換器のファイル構成、処理の流れ、データ構造、すべての関数の役割と処理内容を記す。仕様書が「何を出力するか」を定めるのに対し、本書は「どのように出力しているか」を述べる

本書は変換器 `llvmir2xml.py` の処理の流れと、各関数の役割と処理内容を記す。記述はすべてコードを読んで確かめたものであり、本書の IR と XML の例は、注記の無いかぎり変換器の実際の出力である（XML は字下げを詰めて示すことがある）。本書で「仕様書 N 節」と書くのは `LLVM-IRML-spec_ja.md` の節である。関数の位置は、行番号は変わるため用いず、ファイル中の区切りの見出し（`# lexical helpers` など）で示す。



## 目次

- [1. 概要](#1-概要)
    - [1.1 目的](#11-目的)
    - [1.2 コマンドラインからの使い方](#12-コマンドラインからの使い方)
    - [1.3 終了コード](#13-終了コード)
    - [1.4 ライブラリとしての使い方](#14-ライブラリとしての使い方)
    - [1.5 ファイルの構成](#15-ファイルの構成)
- [2. 全体の処理の流れ](#2-全体の処理の流れ)
    - [2.1 処理の段階](#21-処理の段階)
    - [2.2 入力の行の整形](#22-入力の行の整形)
    - [2.3 1 回だけの読み込みと、定義より前の型名](#23-1-回だけの読み込みと定義より前の型名)
    - [2.4 主ループ：行の振り分け](#24-主ループ行の振り分け)
    - [2.5 関数本体と命令](#25-関数本体と命令)
    - [2.6 型と値の記述](#26-型と値の記述)
    - [2.7 コメントの配置](#27-コメントの配置)
    - [2.8 残余の検査](#28-残余の検査)
    - [2.9 後処理と出力](#29-後処理と出力)
    - [2.10 呼び出しの木](#210-呼び出しの木)
- [3. 主要なデータ構造](#3-主要なデータ構造)
    - [3.1 `TypeTable`](#31-typetable)
    - [3.2 `WrittenInt`](#32-writtenint)
    - [3.3 `IRMLError`](#33-irmlerror)
    - [3.4 `Instruction`](#34-instruction)
    - [3.5 `IMPLIED_ATTR` と「暗黙に消費されたテキスト」](#35-implied_attr-と暗黙に消費されたテキスト)
    - [3.6 モジュール変数 `_TABLE`、`_LINES`、`_WRITTEN`、`_CTX`、`_NORMALIZED_COUNT`、`_UNPARSED`、`_HANDLERS`、`_TAGS`、`_PIECE_TOKENS`](#36-モジュール変数-_table_lines_written_ctx_normalized_count_unparsed_handlers_tags_piece_tokens)
    - [3.7 キーワードの定数表](#37-キーワードの定数表)
    - [3.8 字句の補助関数と文字集合](#38-字句の補助関数と文字集合)
- [4. 関数ごとの解説](#4-関数ごとの解説)
    - [4.1 lexical helpers](#41-lexical-helpers)
    - [4.2 named-type resolution](#42-named-type-resolution)
    - [4.3 XML helpers](#43-xml-helpers)
    - [4.4 attributes whose argument is decomposed](#44-attributes-whose-argument-is-decomposed)
    - [4.5 values: aggregate constants and constant expressions in a value slot](#45-values-aggregate-constants-and-constant-expressions-in-a-value-slot)
    - [4.6 instruction parsing](#46-instruction-parsing)
    - [4.7 residual check: surface source text the converter did not consume](#47-residual-check-surface-source-text-the-converter-did-not-consume)
    - [4.8 function / module level](#48-function--module-level)
    - [4.9 normalization of metadata spacing](#49-normalization-of-metadata-spacing)
    - [4.10 字句による構文解析（token parser）](#410-字句による構文解析token-parser)
- [5. 実装（`llvmir2xml.py`）の未対応箇所](#5-実装llvmir2xmlpyの未対応箇所)
- [6. 保守上の注意](#6-保守上の注意)

---

## 1. 概要

### 1.1 目的

`llvmir2xml.py` は、LLVM 18.1 のテキスト形式 IR（`.ll`）を LLVM-IRML に変換する変換器である。Python だけで書かれており、LLVM のライブラリや llvmlite は使わない。外部のライブラリは XML の木を作る `lxml`（`from lxml import etree`）だけである。標準ライブラリからは `argparse`、`os`、`sys`、`itertools.islice` を使う（`re` は使わない）。

変換は `.ll` を先頭から 1 回読み、行を文に切り（2.2 節）、関数本体の命令とメタデータの定義は文を字句の列に分けて（`tokenize`：`str.replace` と `str.split`。4.10.3 節）先頭から読む構文解析で（4.10 節）、それ以外の行は `str` のメソッドと括弧の対応で読み分けて行う（正規表現は使わない。3.8 節）。構文木は持たず、読みながら XML の要素を作る。字句をすべて読み終えた文はそれ自体が検査になり、それ以外の文は、出力した XML が入力のどの部分にも対応していることを、変換の直後に文字列の照合によって確かめる（残余の検査、2.8 節）。対応の取れない部分は `<unparsed>` として出力に残る（仕様書 18 章）。

### 1.2 コマンドラインからの使い方

`main` が `argparse.ArgumentParser` で受け付ける引数は次のとおりである。

| 引数 | 意味 |
|---|---|
| `input`（位置引数、必須） | 入力の `.ll` のパス。`-` なら標準入力から読む |
| `-o`, `--output` | 出力先のパス。省略すると、入力のパスの拡張子を `.xml` に置き換えたパス（`a/b.ll` → `a/b.xml`。拡張子が無ければ付け足す）に書く。`-` を指定するか、入力が標準入力（`-`）で省略したときは標準出力に書く。省略時のパスが入力そのものになる場合は終了コード 2 のエラー（`output_path`） |
| `--compact` | 字下げをせずに出力する（`xml_to_string` の `pretty=False`） |
| `--allow-unparse` | `<unparsed>` があっても報告せず、`<unparsed>` を含む XML を出力して終了コード 0 を返す。付けなければ、`<unparsed>` が 1 つでもあれば XML を出力せず、その一覧を標準エラーに書いて終了コード 3 を返す |

```
python3 llvmir2xml.py input.ll                      # input.xml に書く
python3 llvmir2xml.py input.ll -o output.xml
python3 llvmir2xml.py input.ll -o -                 # 標準出力に書く
cat input.ll | python3 llvmir2xml.py -              # 標準入力から読み、標準出力に書く
python3 llvmir2xml.py input.ll --allow-unparse -o out.xml
```

ファイルは UTF-8 として読み書きする（`open(..., encoding="utf-8")`）。

`<unparsed>` の報告の形式は本書が定める（仕様書 18.4 節は、報告することだけを定め、形式を実装の文書に委ねている）。報告は次の形である。モジュールレベルの `<unparsed>` は `<line>` ごとに `unparsed: line: 行` を書く。要素レベルの `<unparsed>` は、親要素の名前と、親要素の `<name>`・`<output>`・`<func_name>` のうち最初に見つかったものを添えて `unparsed: <親要素名> 名前: 断片` と書く。最後に `N unparsed fragment(s)` を書く。`<unparsed>` が 1 つも無ければ何も書かない。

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

1 行目は、`=` が欠けているために `<header>` にならない行で、モジュールレベルの `<unparsed>`（仕様書 18.1 節）として `line:` の形で報告される。`<call>` は `<name>` も `<output>` も持たないため、`<func_name>` の `@h` が書かれる。`<attribute_group>` は 3 つのいずれも持たないため空になる。`{ argmemonly }` の括弧が残るのは、`{` と `}` の両方が消費されずに残り、`_clean_span` は対応の取れない括弧だけを落とすためである（4.7 節）。

### 1.3 終了コード

終了コードは定数 `EXIT_OK`（0）、`EXIT_INPUT_ERROR`（1）、`EXIT_OTHER_ERROR`（2）、`EXIT_UNPARSED`（3）で表す。仕様書は、誤った入力（仕様書 18.5 節）と `<unparsed>`（仕様書 18.4 節）のときに XML を出力せずに中止することだけを定め、終了コードとメッセージの形式は本書が定める。

| 状況 | XML の出力 | 終了コード | コード上の箇所 |
|---|---|---|---|
| 正常に変換した | する | 0 | `_run` の最後の `return EXIT_OK` |
| 誤った入力でエラーになった（仕様書 18.5 節で誤りと定めた入力。`IRMLError` が送出される） | しない（`-o` のファイルも作らない） | 1 | `main` の `except IRMLError` |
| それ以外のエラー（コマンドラインの誤り、入力を読めない（ファイルが無い、UTF-8 でない）、出力を書けない、変換器の内部の誤り。変換の結果の要素の内容に、仕様書 3.2 節の例外の外で区切り文字が入ることになった場合（`IRMLInternalError`）を含む） | しない | 2 | `argparse` の既定、`main` の `except Exception` |
| `<unparsed>` があった（仕様書 18.4 節） | しない（`--allow-unparse` を付けたときは出力） | 3（`--allow-unparse` を付けたときは 0） | `_run` の `if _UNPARSED and not args.allow_unparse:` |

終了コード 1 は仕様書 18.5 節で誤りと定めた入力に限り、コマンドラインの誤りは 2 とする。エラーの場合は、`error:` で始まる理由を標準エラーに書く。終了コード 2 では、理由の前に例外の型名を書く（`error: FileNotFoundError: ...`）。

```
$ python3 llvmir2xml.py input.ll -o out.xml
error: named type %int is not a struct type: %int = type i64
$ python3 llvmir2xml.py nope.ll
error: FileNotFoundError: [Errno 2] No such file or directory: 'nope.ll'
```

コマンドラインの誤りでは、`argparse` の既定のとおり使い方と `llvmir2xml.py: error: 理由` を標準エラーに書いて終了コード 2 で終わる。`-h` は使い方を書いて 0 で終わる。

`main` の `except Exception` は `Exception` の派生クラスだけを捕捉するので、`KeyboardInterrupt` などは捕捉されない。命令ごとの変換関数の中で起きた一部の例外は、ここに届く前に `emit_instruction` が捕捉して `<unparsed>` に変える（4.10.6 節の `emit_instruction`）。

### 1.4 ライブラリとしての使い方

```python
from llvmir2xml import irml_parse_module, xml_to_string
root = irml_parse_module(open("input.ll"))
print(xml_to_string(root))
```

`irml_parse_module(lines)` は `.ll` の物理的な行の反復子（開いたファイル、`io.StringIO`、行のリストなど。各行は末尾の `\n` を含んでよい）を受け取り、先頭から 1 回だけ読んで、ルート要素 `<LLVM-IRML>` を `lxml.etree._Element` として返す。誤った入力では `IRMLError` を送出する（仕様書 18.5 節）。要素の内容に、仕様書 3.2 節の例外の外で区切り文字が入る木になった場合は、木を返さずに `IRMLInternalError` を送出する（4.8.53）。`xml_to_string(root, pretty=True)` は XML 宣言付きの文字列を返す。

`irml_parse_module` はモジュール変数 `_TABLE`、`_LINES`、`_CTX`、`_UNPARSED` を書き換え、`statements` を通じて `_WRITTEN`、`_NORMALIZED_COUNT` を、`FunctionBody` を通じて `_CTX` を書き換える（3.6 節）。そのため、同じプロセスの複数のスレッドから同時に呼ぶことは想定されていない。

### 1.5 ファイルの構成

ファイルは次の区切りの見出し（`# -----` に挟まれたコメント）で分かれている。4 章はこの区切りに従って関数を並べる。

| 見出し | 内容 | 本書 |
|---|---|---|
| `# lexical helpers` | 文字列・括弧・カンマの扱い、型の読み取り、引数属性の切り出し | 4.1 節 |
| `# named-type resolution` | `WrittenInt`、`IRMLError`、`TypeTable`、構造体のフィールドの切り出し | 4.2 節 |
| `# XML helpers` | 要素名の生成と要素の追加 | 4.3 節 |
| `# attributes whose argument is decomposed (sections 6.3, 6.4, chapter 13)` | 属性の要素化に加え、型の記述（コア型要素）と初期化子の配置 | 4.4 節 |
| `# values: aggregate constants and constant expressions in a value slot` | 値の位置の記述（定数式、キーワードを持つ定数、集約定数、`metadata` 型の値） | 4.5 節 |
| `# instruction parsing` | `cut_attr_groups`（末尾の `#N` の切り離し）だけ | 4.6 節 |
| `# residual check: surface source text the converter did not consume` | 残余の検査に加え、定数式の分解結果（`Instruction`）、フラグ、定数式の演算子ごとの変換関数（小見出し `# -- constant-expression operators`） | 4.7 節 |
| `# function / module level` | 関数・グローバル変数・メタデータなどモジュールレベルの行 | 4.8 節 |
| `# token parser for the instructions of a function body (chapter 10)` | 字句の構文解析（`Toks`、`h_*`、`emit_instruction`、`metadata_def`）。この見出しの下に続けて、`FunctionBody`、行の整形（`statements`）、`irml_parse_module`、終了コードの定数、`main`、`_run` も置かれている（本書では 4.8 節の後半として扱う） | 4.10 節、4.8 節 |

見出しの名前と中身は必ずしも一致しない。`# attributes whose argument is decomposed` の下には型の記述の関数が、`# residual check` の下には命令の解析と命令ごとの変換関数が置かれている。

ファイルにはトップレベルの関数・クラスとクラスのメソッドが合わせて 293 個ある（クラス 8 個、メソッド 29 個、関数 256 個）。4 章はこれらを取り上げる（字句の構文解析の関数 `h_*` と読み取りの補助関数は 4.10 節の表にまとめる）。

---

## 2. 全体の処理の流れ

### 2.1 処理の段階

`main` から XML の出力までの処理を、呼び出しの順に示す。`main` は引数を解析して `_run` を呼び、`_run` が読み込み・変換・書き出し・報告を行う。

1. **入力**（`_run`）：ファイルか標準入力を開き、その行の反復子を `irml_parse_module` に渡す。全文を先に読むことはしない
2. **行の整形**（`irml_parse_module` → `statements`）：物理的な行を先頭から順に読み、1 文 1 行の論理的な行に組み直して、名前や空白の書き方を IR出力処理の形にそろえる。1 文ごとに主ループに渡す（2.2 節）。`read_ahead` が 64 行ずつまとめて取り出す（2.3 節）
3. **主ループ**（`irml_parse_module`）：論理的な行を 1 行ずつ、行の形で振り分けて `emit_*` 関数に渡し、XML の木を作る。`.ll` を先頭から 1 回読むだけで、どの行も 2 度見ない。関数定義は、ヘッダを `emit_signature` に渡し、本体の行は `}` まで、来るたびに `FunctionBody` に渡す（2.4 節、2.5 節）。関数本体の命令とメタデータの定義は、字句の列を先頭から読む構文解析（`emit_instruction`、`metadata_def`。4.10 節）で変換する（メタデータの定義で読めない形だけ `emit_metadata_value` に回す）。型定義より前に使われた型名は、定義が来た時点で `TypeTable` が要素名を付け替え、検査を行う（2.3 節）
4. **残余の検査**：字句の構文解析で読み終えた文は、字句をすべて読んだこと自体が検査になるので、検査を行わない。語を読み飛ばした・読み残した・読めなかった命令と、それ以外の行（関数定義のヘッダ、グローバル変数など）は、変換した直後に `report_unparsed`（ヘッダは `unconsumed_spans` と `written_slices`）を呼び、出力に反映されなかった入力の部分を `<unparsed>` として付け加える（2.8 節）。`<unparsed>` は作るたびに `_UNPARSED` に記録する
5. **コメントの配置**：各行を変換した直後に `place_comments` などで `<comment>` を置く（2.7 節）
6. **後処理**（`irml_parse_module` の末尾）：定義の無いまま残った型名の検査、モジュールのサマリーの行の `<summary>` へのまとめ、ファイル末尾のコメントの配置、検査用の XML 属性 `irml-implied` の除去（2.9 節）
7. **出力**（`_run` → `xml_to_string`）：`<unparsed>` が 1 つでも記録されていて `--allow-unparse` が無ければ、XML を書き出さずに `<unparsed>` を一覧する。それ以外は XML を文字列にして書き出す

### 2.2 入力の行の整形

`statements(lines)` は、LLVM 18.1 の IRパーサが改行を空白と同じに扱うことに合わせ、入力を 1 文 1 行に整えるジェネレータである（仕様書 18.6 節）。物理的な行を先頭から順に読み、`(番号, 論理的な行, 書かれたとおりの行または None)` を 1 文ずつ返す。IR出力処理が出力する形の行はそのまま返す。読んだ行のうち手元に持つのは、いま切っている文の行と、`continues` が見る次の 1〜2 行だけである（バッファ `phys` と `scans`。文を返すたびに捨てる）。処理は次の順である。

1. 入れ子の関数 `fill(k)` が、バッファに `k` 番目の行が入るまで物理的な行を読む。各行について、末尾の `\n` を除き、`escape_xml_invalid` で XML 1.0 に書けない制御文字（タブ・改行・復帰を除く `\x00`〜`\x1f`）を `\XX` に書き換え（`str.isprintable` が真の行、すなわちほとんどの行では呼ばない）、`"` があるか文字列の途中から始まる行には `_escape_in_strings` を適用して、文字列リテラルの中のタブなどの制御文字と `\x7f` を `\XX` に書き換える。LLVM の字句解析器と同じく `\n` だけを行の終わりとする（`str.splitlines()` のように U+0085 や U+2028 で行を分けることはしない。`_run` が開くファイルは Python の標準の改行の扱いで、`\r\n` と単独の `\r` は読むときに `\n` になる）
2. 各行を `_scan` でコードとコメントに分ける（`;` も `"` も無い行は分けずにそのまま）
3. 入れ子の関数 `continues` が真である間、次の行をつなぐ。関数の外では、括弧が閉じていない、`,` か `=` で終わるなどの条件に加え、次の行が `,` `[` `(` `<` `{`・関数属性の語・`#N` で始まる場合、初期化子（または型）がまだ無いグローバル変数の定義（`_global_needs_more`。ただし次のコードの行がモジュールレベルの文の始まり（`statement_starts`）でない場合だけ）、名前だけの行（`top_level_name_only`）もつなぐ（4.8 節の `statements`）。文字列の途中で行が終わっていれば `\0A` を挟んでつなぎ、それ以外は空白 1 つでつなぐ。つないだ行の途中にあったコメントは、文の前のコメントだけの行として出力する
4. つないだ結果、または 1 行の文を、必要なら複数の文に分ける。`define ... {` の後ろに本体が続く行は `_split_body_text` で、関数の外で 1 行に複数のメタデータ定義やグローバル変数の定義があるものは `_split_metadata_defs` で、関数の中でラベルと命令が同じ行にあるものや 1 行に複数の命令があるものは `label_at_end`・`label_at_start`・`_split_assignments`・`_split_unassigned` で分ける
5. 関数の中かどうか（`in_body`）を、`define ... {` の行と `}` の行で切り替えながら進む
6. 返す前に、各行に `normalize_line` を適用する。`normalize_line` は `normalize_spacing`（`<16x i16>` → `<16 x i16>` のように字句の間の空白を補い、`< { i32 } >` → `<{ i32 }>`、`memory ( none )` → `memory( none )` のように IR出力処理が空白を入れない箇所の空白を除く）と `normalize_names`（`%"foo"` → `%foo`、`%a$b` → `%"a$b"` など）をこの順に適用し、行が変わった場合は、整形前の行と、整形後の位置から整形前の位置への対応表を `_WRITTEN` に記録する

```llvm
define void @k(ptr %p) { entry: store i32 1, ptr %p, align 4 ret void }
```

この 1 行は、`define void @k(ptr %p) {`、`entry:`、`  store i32 1, ptr %p, align 4`、`  ret void`、`}` の 5 行になる。

`statements` は、つなぎも分けもしなかった論理的な行について、手順 1〜2 の後、手順 6 の前の物理的な行を、返す組の 3 つ目として一緒に返す（つないだ行や分けた行では `None`）。`irml_parse_module` は、モジュールレベルの `<unparsed>` の `<line>` と `<summary>` の `<line>` に、この行があれば手順 6 の整形をする前の行を入れる（仕様書 18.1 節、17 章）。無ければ整形後の論理的な行が入る。

これとは別に、手順 6 で整形によって変わった論理的な行は、整形前の行（手順 3〜5 でつないだり分けたりした後の行）と位置の対応表が、モジュール変数 `_WRITTEN` に論理的な行の番号をキーとして記録される（3.6 節）。残余の検査の `written_slices` は、これを使って `<unparsed>` に整形前のテキストを入れる（2.8 節、仕様書 18.2 節）。

### 2.3 1 回だけの読み込みと、定義より前の型名

`.ll` は先頭から 1 回だけ読む。主ループの前に全行を走査することはせず、次の 2 つも主ループの中で行う。こうするのは、全行をメモリに持たず（持つのは変換中の文の行と、先読みの 64 行だけ）、行を 2 度走査しないためである。

- **型付きポインタの検査**：`*` を含む行（コード部分）について（`*` は LLVM 18.1 の IR では文字列とコメントの外には型付きポインタにしか現れないので、`*` の無い行は走査しない）、`check_typed_pointer` が `typed_pointer_spans` で型付きポインタ（`i8*` など）を探し、1 つでもあれば `IRMLError("typed pointer ... is not LLVM 18.1 IR (use ptr): ...")` を送出する（仕様書 7.3 節、18.5 節）。主ループの各行、`define` のヘッダの続きの行、関数本体の各行で行う。先に全行を見ないので、型付きポインタより前の行に別の誤りがあればそちらの `IRMLError` が先になる（どちらでも XML は出力されない）
- **型定義の登録**：`%名前 = type ...` の行が来た時点で `emit_type_definition` が `TypeTable.add` で登録する。型名は定義より前に使われることがある（LLVM の IRパーサは前方参照を許す）ので、`TypeTable` は次の 2 つを遅らせる（3.1 節）
    - パック構造体の型名の参照は `<packed_structure>` になる（仕様書 7 章）。定義がまだ無い型名の参照は `<structure>` として作って `TypeTable.pending` に記録し、後で `<{ ... }>` の定義が来れば `add` がその要素の名前を `packed_structure` に付け替える（lxml の要素は名前を書き換えられる）。定義が来なければ `<structure>` のまま
    - 名前付きの構造体の初期化子を型定義と照合する検査（`_attach_initializer`）は、定義があればその場で、無ければ `TypeTable.when_defined` に預けて定義が来た時点で行う。モジュールの最後まで定義が来なければ `TypeTable.finish` が検査を行い、定義が無いので `IRMLError`（`struct initializer for %T, whose definition is missing or opaque`）になる

残余の検査が `table.defs` の型名を消費済みとする（2.8 節）のも、その文までに定義された型名についてである。

行を切る処理（`statements`）と要素を作る処理（主ループ）は、1 行ごとに交互に行うと、まとめて行うより全体で 15 % ほど遅い（parser_O0_g で 0.597 s と 0.516 s。2 種類の処理の間を行ごとに行き来するため）。そこで `read_ahead` が `statements` から 64 行ずつまとめて取り出してから主ループに渡す（64 行で 0.513 s。先に全行を切るのと同じ速さで、持つのは 64 行分だけ）。

### 2.4 主ループ：行の振り分け

主ループは論理的な行を先頭から順に読み、コード部分の形で次のように振り分ける。上から順に判定し、最初に当てはまったものを使う。

| 行の形 | 判定 | 処理 | 出力先 |
|---|---|---|---|
| コメントだけの行 | コード部分が空 | `; ModuleID = '...'` なら `<header>` の `ModuleID` 属性、`; Function Attrs: ...` なら次の関数の `description` として保留、それ以外は `carry` に溜める | （仕様書 3.1 節、4 章、6.1 節） |
| `source_filename = "..."`、`target 名前 = "..."` | `header_line` | `<header>` の属性にする | `<header>`（仕様書 4 章） |
| `^N = ...` | `is_summary_entry` | 行のまま `summary` に溜める | `<summary>`（仕様書 17 章） |
| `module asm "..."` | `module_asm_string` | `<module_asm>` | `<module_asms>`（仕様書 15 章） |
| `$名前 = comdat 種別` | `comdat_def` | `<comdat>` | `<comdats>`（仕様書 16 章） |
| `%名前 = type ...` | `type_def` | `emit_type_definition` | ルート直下の `<ident_struct>` など（仕様書 5 章） |
| `define ...` | `code.startswith("define")` | `{` までをヘッダとして `emit_signature`、`}` の行までの各行を来るたびに `FunctionBody.line` | ルート直下の `<define>`（仕様書 6 章） |
| `declare ...` | `code.startswith("declare")` | `emit_signature` | `<declarations>`（仕様書 12 章） |
| `uselistorder ...` | `uselistorder_parts` | `emit_uselistorder` | `<uselistorders>`（仕様書 6.5 節） |
| `attributes #N = { ... }` | `attributes_line` | `emit_attribute_group` | `<attribute_groups>`（仕様書 13 章） |
| `!...` | `code.startswith("!")` | 名前付きなら `<named_metadata>`、番号付きなら `metadata_def`（読めない形は `emit_metadata_value`） | `<metadata_defs>`（仕様書 14.1 節、14.2 節） |
| `@...` | `code.startswith("@")` | `emit_global` | `<globals>`（仕様書 11 章） |
| それ以外 | | 行のまま `<line>` にする | `<unparsed>`（仕様書 18.1 節） |

セクション要素（`<globals>` など）は入れ子の関数 `section(name)` で得る。ルートの最後の子が同じ名前のセクション要素ならそれを返し、そうでなければ新しく作る。これにより、同じ種類の項目が連続する間は同じセクション要素にまとまり、別の種類の行を挟むと新しいセクション要素ができる（仕様書 3 章）。

### 2.5 関数本体と命令

`define` の行が来ると、`irml_parse_module` は次の順に処理する。

1. ヘッダが `{` で終わるまで次の行をつなぎ、`emit_signature(define, ヘッダ)` で戻り値型、関数名、引数、修飾、`<attrs>`、`<metadata>` を作る
2. ヘッダだけの残余の検査：`_CTX` をヘッダの行の番号にし、`unconsumed_spans` と `written_slices` で `<unparsed>` にする断片を求める（本体はまだ無いので、本体のテキストがヘッダの残りを隠すことはない）。断片は手順 5 で加える
3. `FunctionBody(define, table)` を作り、`}` だけの行が来るまで、本体の各行を `FunctionBody.line` に渡す。`FunctionBody` は行を命令ごとにまとめ、`<block>` と命令の要素を作る。命令ごとに `emit_instruction`（4.10.6）が、字句の列を命令の文法に沿って読みながら要素を作り、フラグ・順序・`<attrs>`・`<metadata>` を加える。読み飛ばした語や読み残しのある命令と、文法で読めない命令（結果の名前と `<metadata>` だけを残す）は `report_unparsed` で検査し、`<unparsed>` を加える（2.8 節）。`}` が来ないままファイルが終われば `IRMLError`
4. `FunctionBody.finish` で最後の命令を確定し、`irml_parse_module` が `<Function_Attrs>` を最後に加える
5. 手順 2 の断片を `_append_unparsed` で加える（`<Function_Attrs>` の後ろ）
6. コメントを置く

`FunctionBody` は、名前の無い値の番号を数える（`counter`）。名前の無い引数、ラベルの無い entry ブロック、`%x =` を書かずに値を作る命令、ラベル行の無いブロックに、LLVM 18.1 の IR出力処理と同じ番号を与える（仕様書 6.4 節、8 章、9.1 節）。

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

この関数では、名前の無い 2 番目の引数が `<value>%0</value>`、`%x =` の無い `add` が `<output>%1</output>`、`br` の後のラベル行の無いブロックが `<label><name>2</name></label>` になる。

### 2.6 型と値の記述

型は 2 つの関数で記述する。

- `render_type`：型を 1 つのコア型要素（`<var>`、`<array>`、`<vector>`、`<structure>`、`<packed_structure>`）にする（仕様書 7 章）。`alloca`・`load`・`store`・`getelementptr` の型、グローバル変数の型、型定義のメンバーで使う（仕様書 7.7 節）。グローバル変数では初期化子をコア型要素の中に入れる（`_attach_initializer`）
- `describe_type`：`<type>` の位置の型を書く（仕様書 7.10 節）。スカラなら `<type>` の文字列、それ以外は `<type>` の中にコア型要素を置く

値の位置（`<value>`、`<input>`、`<ptr>` など）は `emit_value` / `fill_value` で書く（仕様書 9.5 節）。`fill_value` は、`metadata` 型の値、定数式、キーワードを持つ定数、集約定数、それ以外の文字列を見分ける。定数式は `emit_constexpr` が、同じ名前の命令の変換関数を流用して要素にする。

### 2.7 コメントの配置

IR のコメントは `<comment>` 要素にする（仕様書 3.1 節）。どの関数でも、コメントは 2 種類に分けて扱う。

- **行の末尾のコメント**：その行を変換した要素の最後（`attach_comments`）。行が要素の一部の子にだけ対応する場合は、その子の直後（`after` 引数）
- **コメントだけの行**：次のコードの行を変換した要素の直前に兄弟として置く（`place_comments` の `before`）。変数 `carry` に溜めておき、次のコードの行で使う

例外は次のとおりで、それぞれ別の関数・分岐が扱う。

| 場合 | 扱う箇所 |
|---|---|
| 複数行にまたがる命令の途中のコメントだけの行 | `FunctionBody` の `pending_mid` → `lead_comments`（命令の要素の最初の子の前） |
| ラベルの行の末尾のコメント | `FunctionBody.line` → `place_comments(block, ..., after=<label>)` |
| `define` のヘッダの行の末尾のコメント | `irml_parse_module` → `place_comments(define, ..., after=<metadata>)` |
| 最後の命令と `}` の間のコメントだけの行 | `FunctionBody.finish` の戻り値 → `<Function_Attrs>` の直前 |
| `}` の行の末尾のコメント | `irml_parse_module` → `attach_comments(define, ...)`（`<Function_Attrs>` の後） |
| `source_filename` と `target` の行 | `header_comments` で `line` 属性を付ける |
| サマリーの行とその前のコメントだけの行 | `<comment>` にせず、`<summary>` の `<line>` |
| ファイルの末尾のコメントだけの行 | ルートの最後。最後のコードの行がサマリーなら `<summary>` の `<line>` |

### 2.8 残余の検査

残余の検査は、入力の文（命令 1 つ、`define` のヘッダ、グローバル変数の行など）のテキストのうち、出力した部分木のどこにも現れない部分を探す（仕様書 18.3 節）。字句の構文解析（4.10 節）で字句をすべて読み終えた命令とメタデータの定義では、字句をすべて読んだことが同じ保証になるので、この検査は行わない。命令で検査するのは、変換関数が語を読み飛ばした（呼び出しに直接書かれた関数属性、非呼び出し命令の `#N`、未知の先頭の語）か読み残した場合と、文法で読めなかった場合（結果の名前と `<metadata>` だけを残す）だけである。以下は検査の手順である。

`unconsumed_spans` は、まず速い道 `_fully_covered` を試す：入力の意味のあるトークン（`coverage_tokens` から構造語を除いたもの）がすべて、出力した断片・`implied`・登録された型名のトークンに含まれていれば、残りは無いとして以下の 3 段階を省く（IR出力処理の形の文のほとんどはここで終わる）。以下の 3 段階は、それで決まらない文だけが通る。

1. `TypeTable` に登録された型名を、長いものから、入力に現れるすべての位置で消費する（名前付きの型は `<ident_struct>` に記録されているため）
2. 引数 `implied` の文字列（グローバル変数の構造体の初期化子で 2 回書かれる型など）を消費する
3. 部分木の要素名・テキスト・XML 属性値（`_emitted_pieces`）を、長いものから 1 つずつ、入力のまだ消費されていない位置に対応付けて消費する（`_consume`）。対応付けはトークンの境界でのみ行う

消費されなかった文字の連続した範囲を `_clean_span` で整え（端の `,` `=` や空の括弧、構造語を落とす）、意味のある語が残れば、その範囲（`source` の中の位置の組）を返す。`report_unparsed` は、`written_slices` でそれぞれの範囲を整形前の入力のテキストに戻し（仕様書 18.2 節）、断片ごとに `<unparsed>` を加える。`written_slices` が参照する文の行の番号は、変換する文ごとに `irml_parse_module` と `FunctionBody` が `_CTX` に入れる（3.6 節）。

```llvm
declare i32 @k() memory ( none )
```

この行は整形で `declare i32 @k() memory( none )` になり、残余の検査は整形後の `memory( none )` を見つけるが、`<unparsed>` には書かれたとおりの `memory ( none )` が入る。

検査の単位と呼び出し箇所は次のとおりである。

| 単位 | 検査する関数 | 呼び出し箇所 |
|---|---|---|
| 命令（複数行のものは結合後。読み飛ばし・読み残し・読めない命令だけ） | `report_unparsed(node, code, table[, implied, known])` | `emit_instruction`（4.10.6） |
| デバッグレコード | `report_unparsed` | `emit_debug_record` |
| `uselistorder` | `report_unparsed` | `emit_uselistorder` |
| `define` のヘッダ（本体を作る前に検査し、断片は本体の後に加える） | `unconsumed_spans` → `written_slices` → `_append_unparsed` | `irml_parse_module` |
| `declare`、型定義、属性グループ、メタデータ、`module asm`、comdat | `report_unparsed` | `irml_parse_module` |
| グローバル変数 | `report_unparsed(..., implied)`（`emit_global` が返す `implied` を渡す） | `irml_parse_module` |

ヘッダ・サマリー・モジュールレベルの `<unparsed>` の行は検査しない。ヘッダの行は `header_line` が値全体を取り出すため、サマリーとモジュールレベルの `<unparsed>` は行をそのまま残すためである。

### 2.9 後処理と出力

主ループの後、`irml_parse_module` は次を行う。

0. `_LINES` と `_WRITTEN` を空にし、`TypeTable.finish` で、定義の来なかった型名に預けられていた初期化子の検査を行う（2.3 節。定義が無いので `IRMLError`）
1. 最後のコードの行がサマリーの行だった場合（`last_was_summary`）、ファイル末尾のコメントだけの行（`carry_raw`）を `summary` に加え、`carry` を空にする
2. `summary` が空でなければ、ルートの最後に `<summary>` を作り、各行を `<line>` にする
3. 残った `carry`（ファイル末尾のコメントだけの行）を `<comment>` としてルートの最後に加える
4. `missing_initializers`（4.8.55）で初期化子の無いグローバル変数の定義を探し、あれば `IRMLError` を送出する（仕様書 11 章、18.5 節）
5. XML 属性 `irml-implied`（`IMPLIED_ATTR`、3.5 節）を `etree.strip_attributes` で木全体から削除し、木を 1 回だけ歩いて、要素ごとに次の 2 つを行う：子要素の無い要素の内容が文字列のまま入れたメタデータなら、`canonical_metadata_text`（4.9.2）で空白を IR出力処理の形にそろえる（仕様書 18.6 節）；そろえた後の内容に、仕様書 3.2 節の例外の外で区切り文字が無いかを `delimiter_violation`（4.8.53）で確かめ、違反を集める。1 つでもあれば `raise_delimiter_violations` が `IRMLInternalError` を送出し、木は返さない

`_run` は、`<unparsed>` が 1 つでも `_UNPARSED` に記録されていれば（木は歩かない）それを一覧して終了コード 3 で終え、そうでなければ `xml_to_string` で文字列にして書き出す。

### 2.10 呼び出しの木

主な関数の呼び出し関係を示す。同じ関数は 2 回目以降は詳細を省く。`(入れ子)` は関数の中で定義された関数を表す。

```
main（argparse の parse_args）
└─ _run
   ├─ irml_parse_module
   │  ├─ read_ahead ── statements（ジェネレータ。64 行ずつ）
   │  │  ├─ fill (入れ子) ── escape_xml_invalid, _escape_in_strings, _scan
   │  │  ├─ continues (入れ子) ── _bracket_depths, _body_brace, _depth, _top_level_has, _mask_strings, fill,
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
   │  ├─ (主ループ。文ごとに forget_lines; `*` のある行は check_typed_pointer ── typed_pointer_spans)
   │  │  ├─ section (入れ子)
   │  │  ├─ ヘッダの行 ── _unquote, header_comments, place_comments
   │  │  ├─ module asm / comdat ── el, report_unparsed, place_comments
   │  │  ├─ 型定義 ── emit_type_definition ── TypeTable.add（pending の付け替え、checks の実行）, struct_fields, render_type
   │  │  ├─ define
   │  │  │  ├─ emit_signature ── read_calling_conv, printed_calling_conv, _add_implied,
   │  │  │  │                    _signature_starts, _reaches_signature, strip_param_attributes,
   │  │  │  │                    read_type, describe_type, emit_param_attrs, emit_value,
   │  │  │  │                    _read_constant, _skip_token, emit_attrs, emit_metadata
   │  │  │  ├─ （ヘッダの残余の検査）unconsumed_spans, written_slices
   │  │  │  ├─ FunctionBody（行ごとに line、最後に finish）
   │  │  │  │  ├─ open_block / note_number / flush（flush が _CTX を設定）, _starts_instruction, bracket_delta
   │  │  │  │  ├─ emit_instruction ── Toks, cut_tail, h_*（read_type_text, typed_value, pointer_node,
   │  │  │  │  │                     value_to_sep, read_param_attrs, atomic_suffix, _call_head_at ──
   │  │  │  │  │                     describe_type, render_type, emit_value, emit_param_attrs,
   │  │  │  │  │                     emit_func_type, emit_inline_asm, _emit_bundles）,
   │  │  │  │  │                     build_flag_nodes ── optimization_flag_order, emit_attrs,
   │  │  │  │  │                     emit_metadata, report_unparsed（読み飛ばし・読み残し・Fallback のとき）（4.10 節）
   │  │  │  │  ├─ emit_debug_record ── fill_metadata_value, report_unparsed
   │  │  │  │  ├─ emit_uselistorder ── describe_type, emit_value, report_unparsed
   │  │  │  │  └─ place_comments, lead_comments
   │  │  │  └─ _append_unparsed（ヘッダの断片）, comment_element, place_comments, attach_comments
   │  │  ├─ declare ── emit_signature, report_unparsed
   │  │  ├─ uselistorder ── emit_uselistorder
   │  │  ├─ attributes ── emit_attribute_group ── attr_element, emit_string_attr, el
   │  │  ├─ メタデータ ── metadata_def ── Toks, emit_mdtuple_elem, el（4.10.7。Fallback なら次）
   │  │  │             └─ emit_metadata_value ── emit_mdtuple_elem, split_key_value; report_unparsed
   │  │  └─ グローバル変数 ── emit_global ── render_type, render_value_type, describe_type,
   │  │                                    emit_value, emit_attrs, emit_metadata
   │  ├─ (後処理) TypeTable.finish, comment_element
   │  ├─ missing_initializers（MISSING_INITIALIZER_XPATH。あれば IRMLError）
   │  ├─ （最後の走査）canonical_metadata_text ── content_kind, canonical_metadata
   │  └─ （最後の走査）delimiter_violation ── delimiter_allowed ── content_kind; raise_delimiter_violations（違反があれば IRMLInternalError）
   └─ xml_to_string
```

型と値の記述の関数は互いに再帰的に呼び合う。

```
render_type
├─ TypeTable.peel
├─ _render_core ── vector_type / struct_fields, TypeTable.structure, emit_scalar_type, render_type（メンバーごと）
├─ _element_type ── is_aggregate_type, emit_scalar_type, _render_core
├─ fill_value（alloca の要素数が定数式のとき）
└─ _attach_initializer
   ├─ empty_aggregate, _struct_literal_items, _check_struct_initializer
   ├─ render_type（名前付きの構造体のメンバー、ベクトル定数の要素）
   ├─ _attach_initializer（名前の無い構造体のメンバーごと）
   ├─ emit_value_info ── _fill_value_info ── _is_nested_array, emit_len_info,
   │                                          _element_type, render_type, _fill_value_info
   └─ fill_value

describe_type ── is_aggregate_type, emit_scalar_type（── emit_target_ext ── render_type）, render_type

emit_value ── fill_value
              ├─ empty_aggregate
              ├─ fill_metadata_value ── emit_typed_value, emit_metadata_value, render_type
              ├─ emit_constexpr ── _constexpr_parts, _drop_second_type, Instruction,
              │                    _HANDLERS[op] / _emit_binary / _emit_cast, build_flag_nodes
              ├─ emit_special_constant ── render_type
              └─ render_type（集約定数）

emit_typed_value ── read_type, strip_param_attributes, describe_type, emit_value, emit_param_attrs
emit_param_attrs ── attr_element（── describe_type, render_value_type）, emit_string_attr

report_unparsed ── unconsumed_spans ── _emitted_pieces
                │                    ├─ _fully_covered ── coverage_tokens
                │                    ├─ _consume ── _is_word_char
                │                    ├─ _mask_strings, coverage_tokens
                │                    └─ _clean_span ── coverage_tokens
                ├─ written_slices ── strip_comment（_LINES、_WRITTEN、_CTX を読む）
                └─ _append_unparsed ── el
```

---

## 3. 主要なデータ構造

### 3.1 `TypeTable`

名前付きの型の定義を保持するクラスである（区切り `# named-type resolution`）。属性は 3 つある。`defs: dict[str, str]` は、型名（`%struct.P` など、引用符を含めて書かれたとおり）から定義の右辺のテキスト（`{ i32, double }`、`<{ i8, i32 }>`、`opaque`）への辞書である。`.ll` は先頭から 1 回だけ読むので、型名が定義より前に使われることがある（2.3 節）。`pending: dict[str, list[etree._Element]]` は、定義のまだ無い型名から、その参照として作った `<structure>` 要素の並びへの辞書で、定義がパック構造体なら `add` がそれらの要素名を `packed_structure` に付け替える。`checks: dict[str, list]` は、定義のまだ無い型名から、定義が来たら実行する検査（引数の無い関数）の並びへの辞書である。

| メソッド | 用途 | 使われている箇所 |
|---|---|---|
| `add(name, definition)` | 登録。その名前の `pending` の要素を付け替え、`checks` の検査を実行する | `emit_type_definition` |
| `is_packed(name)` | パック構造体の型名か（登録済みの名前について） | `_attach_initializer`（預けた検査の中） |
| `structure(parent, name)` | 型名の参照の要素 `<structure>`／`<packed_structure>` を作る。定義が無ければ `<structure>` にして `pending` に記録する | `_render_core` |
| `when_defined(name, check)` | `name` が登録済みなら `check()` をすぐ実行、そうでなければ `checks` に預ける | `_attach_initializer` |
| `finish()` | 預けられたまま残った検査をすべて実行する（定義が無いので `IRMLError` になる） | `irml_parse_module`（主ループの後） |
| `peel(type_text)` | 配列の次元を剥がしてコア型を得る | `render_type`、`_render_core` |
| `dimension_steps(type_text)` | 次元と、各段で残る要素型を得る | `emit_len_info`、`_is_nested_array`、`_fill_value_info` |

インスタンスは `irml_parse_module` が 1 つ作り、ほぼすべての `emit_*` 関数と型・値の関数に引数 `table` として渡す。同じインスタンスはモジュール変数 `_TABLE` にも入る（3.6 節）。残余の検査の `unconsumed_spans` は `table.defs` の型名（その文までに定義されたもの）を消費済みとする。

### 3.2 `WrittenInt`

配列・ベクトルの要素数を表す `int` の派生クラスである（区切り `# named-type resolution`）。値は数としての値で、`text` 属性に書かれたとおりの文字列を持ち、`str()` は `text` を返す。`[u0x10 x i8]` の要素数は値 16 だが、XML には `u0x10` と書かれる（仕様書 18.6 節、7.2 節）。

`TypeTable.peel` と `dimension_steps` が、`array_type`（要素数は `len_literal_at` が切り出す）の返した文字列から作る。`el()` は内容を `str(text)` で書くため、`<len>` には書かれたとおりの文字列が入る。`WrittenInt` 同士の演算の結果は通常の `int` になる。

### 3.3 `IRMLError`

`Exception` の派生クラスで、仕様書で誤りと定めた入力を受け取ったときに送出する（仕様書 18.5 節）。中身は無い。送出する箇所は次のとおりである。

| 送出する関数 | 条件 | 仕様書 |
|---|---|---|
| `check_typed_pointer`（`irml_parse_module` から） | 型付きポインタがある | 7.3 節 |
| `emit_type_definition` | 型定義の右辺が構造体でも `opaque` でもない | 5.4 節 |
| `_check_struct_initializer` | 構造体の初期化子・定数の要素数、パックかどうか、要素の型が型と一致しない | 11 章、9.5 節 |
| `_attach_initializer`（`TypeTable.when_defined` に預けた検査。定義が来た時点か、来なければ `TypeTable.finish` で） | 名前付きの構造体の初期化子だが、型定義が無いか不透明型 | 11 章 |
| `_drop_second_type` | 比較・二項演算の定数式の 2 つのオペランドの型が異なる | 9.5 節 |
| `emit_target_ext` | ターゲット拡張型の名前が引用符で囲まれていない、型の引数が整数の引数より後にある、引数が型でも符号なし整数でもない | 7.3 節 |
| `attr_element`、`_uint` | `memory`、`nofpclass`、`allocsize`、`vscale_range`、`allockind` の引数の形が誤っている | 6.3 節 |
| `irml_parse_module` | ほかの文より後にある `source_filename`・`target` の行 | 4 章 |
| `irml_parse_module` | `}` の無い関数 | 8 章 |
| `FunctionBody` | 終端命令で終わらないブロック、ブロックの無い関数、関数内の `uselistorder` の後の命令・ラベル | 8 章 |
| `irml_parse_module`（`missing_initializers`） | 初期化子の無いグローバル変数の定義 | 11 章 |
| `irml_parse_module` | 値が `!{...}` の形でない名前付きメタデータ | 14.1 節 |
| `h_unwind` | `catchswitch`・`cleanupret` の `unwind` の後が `to caller` でも `label %bb` でもない | 10.14 節 |

`main` が捕捉して終了コード 1（`EXIT_INPUT_ERROR`）にする。

これとは別に、`IRMLInternalError`（`Exception` の派生クラスで、`IRMLError` の派生クラスではない）は、変換器が仕様書 3.2 節に反する XML を出力しそうになったときに `irml_parse_module` の最後の走査が送出する（4.8.51〜4.8.53）。入力の誤りではなく変換器の誤りとして扱うため、`main` の `except Exception` が捕捉して終了コード 2（`EXIT_OTHER_ERROR`）にする。

### 3.4 `Instruction`

定数式（仕様書 9.5 節）を演算子ごとの変換関数に渡すために分解した結果を入れるクラスである（区切り `# residual check`）。`__slots__` で属性を固定している。`emit_constexpr`（4.5.3）が作って埋め、`_emit_gep`・`_emit_cmp`・`_emit_aggregate`・`_emit_binary`・`_emit_cast`（4.7 節）が読む。命令の変換には使わない（命令は字句の列 `Toks` で読む。4.10 節）。

| 属性 | 型 | 内容 | 設定する箇所 | 読む箇所 |
|---|---|---|---|---|
| `source` | `str` | 定数式のテキスト | `emit_constexpr` | （参照用） |
| `result` | `str \| None` | 常に `None`（変換関数が作る `<output>` は `emit_constexpr` が取り除く） | `emit_constexpr` | 各変換関数（`<output>`） |
| `opcode` | `str` | 演算子 | `emit_constexpr` | （参照用。`build_flag_nodes` には `emit_constexpr` が `op` を直接渡す） |
| `flags` | `list[str]` | 演算子の直後のフラグ（`inbounds`、`nsw` など） | `emit_constexpr` | （同上。`flags` を直接渡す） |
| `rest` | `str` | 括弧の中のオペランドの部分 | `emit_constexpr` | 各変換関数 |

### 3.5 `IMPLIED_ATTR` と「暗黙に消費されたテキスト」

`IMPLIED_ATTR = "irml-implied"` は、残余の検査のためだけに要素に付ける XML 属性の名前である（区切り `# values`）。入力に書かれているが、出力の要素名やテキストには現れないテキストを、要素に記録する。`_emitted_pieces` はこの属性の値を改行で分け、それぞれを入力の消費に使う。属性は `irml_parse_module` の最後ですべて削除されるので、出力の XML には現れない。

属性を付ける箇所と値は次のとおりである。

| 付ける関数 | 付ける要素 | 値 | 理由 |
|---|---|---|---|
| `attr_element` | 引数を分解する属性（`memory` など、型を取る属性を除く） | 括弧の中の引数のテキスト | 引数が別の形の子要素に変わるため（`memory(read)` → 3 つの子要素） |
| `emit_constexpr` | 比較・二項演算の定数式の要素 | 2 つ目のオペランドの型 | 型を 1 回だけ出力するため（`_drop_second_type`） |
| `fill_value` | 集約定数を入れた値の要素 | 集約定数の中で 2 回書かれたメンバーの型（改行区切り） | 型と定数の両方に書かれる型を 1 回だけ出力するため |
| `build_flag_nodes` | `<flag>` | 他のフラグで表したフラグ（`fast` に含めた 7 つの fast-math フラグ、`inbounds` があるときの `nusw`） | IR出力処理と同じ形にまとめるため（仕様書 9.2 節） |
| `h_call`、`emit_signature`（`_add_implied` 経由） | 呼び出し・関数の要素 | 出力と異なる形で書かれた呼び出し規約（`ccc`、`cc 10` など） | `ccc` は出力せず、`cc 10` は `ghccc` と出力するため（仕様書 6.3 節） |
| `emit_inline_asm` | `<inline_asm>` | `asm` | キーワードが要素名で表されるため |
| `irml_parse_module` | `<module_asm>` | `module` と `asm` | 同上 |
| `FunctionBody` | 名前の無い引数に加えた `<value>` | 空文字列 | 空文字列は何も消費しないため、検査には影響しない。付ける目的はコードからは判断できない |

グローバル変数の初期化子では、同じ目的の情報を属性ではなく `implied` というリストで受け渡す。`emit_global` が `render_type(..., implied=implied)` を経て `_attach_initializer` にリストを渡し、`_attach_initializer` が名前の無い構造体の初期化子のメンバーの型を追加する。`emit_global` はそのリストを返し、`irml_parse_module` が `report_unparsed(..., implied)` に渡す。命令のオペランドの集約定数では、`fill_value` が同じリストを作り、改行でつないで `IMPLIED_ATTR` に入れる。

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

この行の `i32` と `i8` は 2 回ずつ書かれているが、出力には 1 回ずつしか現れない。2 回目は `implied` によって消費済みとなり、`<unparsed>` にならない。

### 3.6 モジュール変数 `_TABLE`、`_LINES`、`_WRITTEN`、`_CTX`、`_NORMALIZED_COUNT`、`_UNPARSED`、`_HANDLERS`、`_TAGS`、`_PIECE_TOKENS`

**`_TABLE`**（区切り `# attributes whose argument is decomposed`）：`TypeTable | None` で、初期値は `None`。`irml_parse_module` が冒頭で、そのモジュールの `TypeTable` を代入する（`global _TABLE`）。読むのは `attr_element` だけで、引数 `table` が与えられなかったときに使う。`attr_element` の呼び出し元（`emit_param_attrs` と `emit_attribute_group`）はいずれも `table` を渡さないため、型を取る属性（`byval(%struct.P)` など）の型の記述は常に `_TABLE` を使う。`_TABLE` も `None` のとき（`irml_parse_module` を経ずに呼んだ場合）は空の `TypeTable` を使う。

**`_LINES`、`_WRITTEN`、`_CTX`**（区切り `# residual check`、`typed_pointer_spans` の後）：残余の検査で、`<unparsed>` に整形前のテキストを入れるための変数である（`written_slices`、仕様書 18.2 節）。いずれも同じオブジェクトの中身を書き換えて使う（`global` 宣言は無い）。

| 変数 | 型 | 内容 | 書き換える箇所 | 読む箇所 |
|---|---|---|---|---|
| `_LINES` | `dict[int, str]` | いま変換している文の論理的な行（整形後）。番号がキー。`.ll` は 1 回だけ読むので、変換の終わった文の行は `forget_lines` で捨て、全行を持つことはない | `irml_parse_module`（行ごとに入れ、文ごとに `forget_lines`）、`FunctionBody.flush`・`FunctionBody.line`（`forget_lines`） | `written_slices` |
| `_WRITTEN` | `dict[int, tuple[str, list[int], list[int]]]` | 整形で変わった論理的な行の番号から、`(整形前の行, 位置の対応表 lo, 位置の対応表 hi)` への辞書。対応表は整形後の行の位置 0〜長さのそれぞれについて、それが表す整形前の行の位置の最小と最大を持つ。整形前の行とは `statements` がつないだり分けたりした後、`normalize_line` に渡す前の行である。`_LINES` と同じく、変換の終わった文の分は捨てる | `statements`（最初に空にする）、`normalize_line`（記録する）、`forget_lines`、`irml_parse_module`（最後に空にする） | `written_slices` |
| `_CTX` | `list[int]` | いま変換している文を構成する論理的な行の番号（順に） | `irml_parse_module`（行ごとに `[i]`、`define` のヘッダの検査の前にヘッダの行の番号）、`FunctionBody`（命令ごとの `flush` と `uselistorder` の行） | `written_slices` |

**`_NORMALIZED_COUNT`**（区切り `# function / module level`、`normalize_line` の後）：`[int]` の 1 要素のリストで、`normalize_line` が次に処理する行の番号（`statements` が返す行の番号）を持つ。`statements` が最初の行を返す前に 0 に戻し、`normalize_line` が呼ばれるたびに 1 増やす。`_WRITTEN` のキーはこの値である。

**`_UNPARSED`**（区切り `# residual check`、`_append_unparsed` の直前）：`list[etree._Element]`。そのモジュールの変換で作った `<unparsed>` 要素と、モジュールレベルの `<unparsed>` の `<line>` 要素を、作った順（XML での順と同じ）に持つ。`irml_parse_module` が冒頭で空にし、`_append_unparsed` と主ループの最後の分岐が加える。`_run` は、これが空でなく `--allow-unparse` が無いとき、木を歩かずにこれを一覧して終了コード 3 で終える（本書 1.3 節、仕様書 18.4 節）。

**`_HANDLERS`**（区切り `# residual check` の末尾）：定数式の演算子のうち専用の変換関数を持つものから、その関数への辞書である（`emit_constexpr` が引く。無ければ二項演算は `_emit_binary`、それ以外は `_emit_cast`）。

| 演算子 | 変換関数 |
|---|---|
| `getelementptr` | `_emit_gep` |
| `icmp` / `fcmp` | `_emit_cmp` |
| `extractelement` / `insertelement` / `shufflevector` | `_emit_aggregate` |

**`_TAGS`、`_PIECE_TOKENS`**（それぞれ `sanitize_tag` と `_piece_tokens` の直前）：結果を記憶する辞書で、変換の意味には関わらない（4.3.1、4.7.1）。モジュールの間で持ち越されるが、記憶する内容は入力に依らない対応（名前 → 要素名、断片 → トークン列）なので、複数のモジュールを同じプロセスで変換しても結果は変わらない。大きさに上限がある。

### 3.7 キーワードの定数表

IR のキーワードの集合である。いずれも `set`（一部は `frozenset` か `tuple`）で、モジュールの読み込み時に作られて変わらない。`FN_ATTR_KEYWORDS` と `PARAM_ATTR_KEYWORDS` の属性名は、LLVM 18.1.3 の `llvm/include/llvm/IR/Attributes.td` で関数（`FnAttr`）、引数（`ParamAttr`）、戻り値（`RetAttr`）に付くとされる属性と照合してある（仕様書 6.3 節の関数属性・引数属性・戻り値属性の定義）。

**命令の分類**（区切り `# lexical helpers`）

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `CALL_PREFIXES` | `tail` `musttail` `notail` | `emit_instruction`（opcode の前の語を `flags` に入れる）、`build_flag_nodes`、`KNOWN_OPCODES`、`opcode_words`、`_split_unassigned` |
| `INSTR_FLAGS` | opcode の直後に書かれうる語：`nuw` `nsw` `exact` `inbounds` `inrange` `volatile` `atomic` `weak`、fast-math フラグ、`disjoint` `nneg` `samesign` `nusw` `inalloca` `swifterror` | `emit_instruction` |
| `BINARY_OPS` | 二項演算 18 個（仕様書 10.1 節） | `KNOWN_OPCODES`、`emit_instruction`・`emit_constexpr` の変換関数の選択 |
| `CAST_OPS` | キャスト 14 個（`ptrtoaddr` を含む、仕様書 10.2 節） | `KNOWN_OPCODES`、`emit_instruction` |
| `TERMINATORS` | 終端命令 11 個 | `KNOWN_OPCODES` だけ（ブロックの終わりの判定には別の `TERMINATOR_OPCODES` を使う） |
| `MEMORY_OPS` | `alloca` `load` `store` `fence` `cmpxchg` `atomicrmw` `getelementptr` | `KNOWN_OPCODES` だけ |
| `OTHER_OPS` | `icmp` `fcmp` `phi` `select` `call` `va_arg` `landingpad` `catchpad` `cleanuppad` 集約操作 `freeze` `fneg` | `KNOWN_OPCODES` だけ |
| `KNOWN_OPCODES` | 上の 5 つと `CALL_PREFIXES` の和 | `_starts_instruction`（行が新しい命令を始めるか）、`_split_unassigned`（opcode の語が 2 つ以上あるかの前置きの判定）、`opcode_words` |
| `ATOMIC_ORDERINGS` | `unordered` `monotonic` `acquire` `release` `acq_rel` `seq_cst` | `atomic_suffix` |
| `ATTRS_CARRIERS` | `call` `invoke` `callbr` | `emit_instruction`（空でも `<attrs>` を付ける命令、仕様書 9.3 節） |

**関数・グローバル変数の修飾と属性**

| 定数 | 区切り | 内容 | 使う箇所 |
|---|---|---|---|
| `LINKAGE_KEYWORDS` | lexical helpers | リンケージ、`dso_local` `dso_preemptable`、可視性、`dllimport` `dllexport`、`thread_local`、`unnamed_addr` `local_unnamed_addr`、`externally_initialized` | `emit_signature`（値を持たない修飾）、`emit_global`（`global` の前の修飾）、`MODIFIER_KEYWORDS` |
| `CCONV_KEYWORDS` | lexical helpers | 名前を持つ呼び出し規約（`preserve_nonecc` を含む） | `read_calling_conv`、`h_call`、`MODIFIER_KEYWORDS` |
| `PARAM_ATTR_KEYWORDS` | lexical helpers | 引数・戻り値の属性名 | `strip_param_attributes`、`read_param_attrs`・`typed_value`・`_plain`（4.10 節）、`GLOBAL_INLINE_ATTR_WORDS` |
| `FN_ATTR_KEYWORDS` | function / module level | 関数属性名（引数を取る `memory` `allocsize` `allockind` `alignstack` `vscale_range` を含む） | `h_call`（`FN_ATTR_WORDS` 経由）、`emit_signature`、`statements`（次の行が関数属性の語で始まるか）、`GLOBAL_INLINE_ATTR_WORDS`、`MODIFIER_KEYWORDS`、`GROUP_ATTR_KEYWORDS` |
| `LEGACY_FN_ATTRS` | attributes ... | LLVM 18.1 の IRパーサが `memory(...)` に置き換える古い関数属性（`readnone` `argmemonly` など） | `h_call`（`FN_ATTR_WORDS` 経由）、`emit_signature`、`statements`（同上）、`GLOBAL_INLINE_ATTR_WORDS` |
| `MODIFIER_KEYWORDS` | function / module level | `LINKAGE_KEYWORDS \| CCONV_KEYWORDS \| FN_ATTR_KEYWORDS` | `emit_signature`（引数リストの後の値を持たない修飾） |
| `GLOBAL_INLINE_ATTR_WORDS` | function / module level | `FN_ATTR_KEYWORDS \| PARAM_ATTR_KEYWORDS \| LEGACY_FN_ATTRS \| {align, alignstack}` | `emit_global`（初期化子の後にカンマ無しで書かれた属性の語） |
| `GROUP_ATTR_KEYWORDS` | function / module level | `FN_ATTR_KEYWORDS \| {allocsize, allockind, uwtable}`。LLVM 18.1 の IR出力処理が属性グループに書くのは関数属性だけなので、引数属性の語（`readnone` など）は含めない | `emit_attribute_group`（空要素にする語） |
| `STRING_VALUED` | function / module level | `section` `partition` `gc` | `emit_signature` |
| `CONSTANT_VALUED` | function / module level | `prefix` `prologue` `personality` | `emit_signature` |
| `GLOBAL_SANITIZER_KEYWORDS` | function / module level | `no_sanitize_address` `no_sanitize_hwaddress` `sanitize_memtag` `sanitize_address_dyninit` | `emit_global` |
| `INLINE_ASM_FLAGS` | residual check | `sideeffect` `alignstack` `inteldialect` `unwind` | `emit_inline_asm` |
| `COMDAT_SELECTION_KINDS` | function / module level | `any` `exactmatch` `largest` `nodeduplicate` `samesize` | `comdat_def` |
| `_GLUED_PAREN_WORDS` | function / module level | `(` を空白無しで続けて出力する語：`syncscope` `addrspace` `blockaddress` `comdat` `target` `alignstack` `uwtable` `dereferenceable` `dereferenceable_or_null` と `STRUCTURED_ATTRS` の語（`frozenset`） | `_spacing_edits` |
| `EXIT_OK` `EXIT_INPUT_ERROR` `EXIT_OTHER_ERROR` `EXIT_UNPARSED` | function / module level | 終了コード 0、1、2、3（本書 1.3 節） | `main`、`_run` |
| `DELIMITERS` | function / module level | 要素の内容の区切り文字：空白、タブ、改行、復帰、`,`、`;`、`\|`（仕様書 3.2 節） | `delimiter_violation` |
| `UNQUOTED_STRING_TAGS` `METADATA_ANCESTORS` `FREE_TAGS` | function / module level | 区切り文字があってよい要素の名前：引用符を除いて文字列を入れる要素、祖先にあればメタデータの中身とする要素、入力を書かれたとおりに残す要素（`unparsed` `comment`） | `content_kind`（`delimiter_allowed`、`canonical_metadata_text` から） |
| `MISSING_INITIALIZER_XPATH` | function / module level | 初期化子の無いグローバル変数の定義を選ぶ XPath：`/LLVM-IRML/globals/global` のうち、`<kind>` が `global` か `constant`、子に `<external>` も `<extern_weak>` も無く、`<metadata>` と `<attrs>` の中を除いて子孫に `<value>` も `<value_info>` も無いもの | `missing_initializers` |

**属性の引数の分解**（区切り `# attributes whose argument is decomposed`、仕様書 6.3 節）

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `TYPE_ATTRS` | 型を 1 つ取る属性 `byval` `byref` `elementtype` `inalloca` `preallocated` `sret` | `attr_element` |
| `MEMORY_LOCATIONS` | `argmem` `inaccessiblemem` | `attr_element`（`memory`） |
| `MOD_REF_KINDS` | `none` `read` `write` `readwrite` | `attr_element`（`memory`） |
| `FP_CLASS_NAMES` | `nofpclass` の名前とビットの組。IR出力処理がまとめる名前（`all` `nan` `inf` ...）を含み、出力の順に並ぶ | `attr_element`（`nofpclass`） |
| `ALLOC_KINDS` | `allockind` の語。出力の順 | `attr_element`（`allockind`） |
| `STRUCTURED_ATTRS` | 引数を分解する属性：`TYPE_ATTRS` と `memory` `nofpclass` `allocsize` `vscale_range` `allockind` | `attr_element` |

**フラグ**（区切り `# residual check`、仕様書 9.2 節）

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `FAST_MATH_FLAGS` | `reassoc` `nnan` `ninf` `nsz` `arcp` `contract` `afn`（出力の順の `tuple`） | `optimization_flag_order` |
| `OPTIMIZATION_FLAGS` | fast-math フラグと `fast` `nuw` `nsw` `exact` `disjoint` `inbounds` `nusw` `nneg` `samesign` | `optimization_flag_order`、`build_flag_nodes` |

**呼び出し規約**（区切り `# function / module level`、仕様書 6.3 節）

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `PRINTED_CALLING_CONVS` | 番号から、IR出力処理が出力する名前への辞書（8 の `fastcc` から 107 の `graalcc` まで） | `printed_calling_conv` |
| `CALLING_CONV_NUMBERS` | `PRINTED_CALLING_CONVS` の逆引きに `ccc` → 0 を加えたもの | `printed_calling_conv` |

**値と命令の分類**

| 定数 | 区切り | 内容 | 使う箇所 |
|---|---|---|---|
| `CONSTEXPR_OPS` | values | LLVM 18.1.3 の IRパーサが定数式として受け付ける 16 個（仕様書 9.5 節） | `_constexpr_parts` |
| `CONSTEXPR_OPCODES` | function / module level | 定数式を始めうる opcode の語（`CONSTEXPR_OPS` より広く、`zext` `lshr` `select` などを含む） | `_split_unassigned`（`(` が続けば新しい命令とみなさない）、`_read_constant`（opcode と `(` の間の語を読み飛ばす） |
| `VALUE_OPCODES` | function / module level | `%x =` が無くても値を作る命令 | `emit_instruction`（結果の番号付け） |
| `TERMINATOR_OPCODES` | function / module level | 終端命令（内容は `TERMINATORS` と同じ） | `FunctionBody.flush`（ラベル行の無いブロックの始まりの判定） |
| `CORE_TAGS` | attributes ... | コア型要素の名前 `var` `array` `vector` `structure` `packed_structure` | `_attach_initializer` |

**残余の検査**（区切り `# residual check`、仕様書 18.3 節）

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `STRUCTURAL_TOKENS` | 構造語 `x` `to` `label` `type` `attributes` `...` | `_clean_span`、`_fully_covered` |
| `SEPARATORS` | `,=:*` | `_clean_span`（範囲の両端から落とす） |
| `BOOLEAN_ATTRS` | `vscale` `dynamic` | `_emitted_pieces`（値が `true` なら属性名を消費に使う） |
| `QUOTED_TEXT_TAGS` | `asm_string` `constraints` `module_asm` | `_emitted_pieces`（内容を引用符付きで消費に使う） |
| `QUOTED_CHILD_PARENTS` | `string_attr` | `_emitted_pieces`（この要素の子の内容を引用符付きで消費に使う） |

### 3.8 字句の補助関数と文字集合

変換器は正規表現を使わない（`re` を import しない）。字句の切り出しと判定は、`str` のメソッド（`find`、`startswith`、`lstrip(chars)`、`translate`、`split` など）と、ここに挙げる小さな補助関数で行う。空白と英数字の判定には、`str.isspace()`、引数なしの `str.split()`・`str.strip()`・`str.lstrip()`・`str.rstrip()`、`str.isalnum()`・`str.isalpha()`・`str.isdigit()`・`str.isdecimal()` を使わない。これらは Unicode の空白（U+00A0、U+3000 など）や ASCII でない文字・数字、ASCII の制御文字（`\x0b`、`\x0c`、`\x1c`〜`\x1f`）も対象にするが、仕様書 3.2 節と LLVM 18.1 の `LLLexer::LexToken` が字句の区切りとするのは空白・タブ・改行・復帰の 4 文字だけで、LLVM の英数字は ASCII だけだからである。代わりに、4 文字を定義した `WS` と、`is_ws(s)`（`s` が空でなく `WS` の文字だけ）、`ws_split(s)`（`WS` の文字の並びで切る）、`s.strip(WS)`・`s.lstrip(WS)`・`s.rstrip(WS)`、`is_alnum(s)`・`is_alpha(s)`・`is_digit(s)`（ASCII に限った判定）を使う。正規表現を使わないのは、速さを測って選んだ結果である：呼び出し回数の多い判定（1 行に 1 回〜数回）は、`in` や `find` で候補の文字を探してから前後の文字を見る書き方の方が、正規表現の走査より速い（たとえば空白の正規化の判定は 6 本の正規表現で 1 行 15.5 µs、`_spacing_edits` で 2.0 µs。文字列の外の空白を除く `_without_spaces` は 6.7 µs → 0.9 µs）。字句に切る処理も `str.replace` と `str.split` の方が速い（4.10.3 節）。加えて、起動時に正規表現をコンパイルする時間（約 80 個で 8 ms 程度）が無く、各判定が「どの文字を探して前後に何を要求するか」を名前の付いた小さな関数として読めるので、正規表現の読み解きが要らない。文字集合は文字列の定数で、`str.lstrip(chars)` や `in` に渡す。

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `_NAME_CHARS` | 名前の文字 `[-A-Za-z0-9_.$]`（`%` `@` `!` `$` `^` の後の名前、ラベルの名前、識別子の文字） | `word_at`、`name_end`、`is_local_name`、`is_label_name`、`_clean_span`、`_name_segments`、`_type_element_before` ほか |
| `_NAME_CHARS_DEL` | `_NAME_CHARS` を削除する `str.maketrans` の表（`translate` した結果が空なら名前の文字だけ） | `is_local_name`、`is_label_name` |
| `_IDENT_CHARS` | 識別子の文字 `[A-Za-z0-9_]` | `ident_at`、`read_type`、`_starts_instruction`、`_split_unassigned`、`debug_record_kind`、`_ident_before` |
| `_WORD_CHARS` | 語の文字 `[-A-Za-z0-9_.]` | `keyword_at` |
| `_LOWER_CHARS` / `_LOWER_WORD_CHARS` | 小文字と `_` / それに数字 | `_constexpr_parts`、`inline_attr_tail`、`constexpr_paren_follows`、`_read_constant` / `strip_param_attributes`、`_read_constant` |
| `_DIGITS` / `_HEX_CHARS` | 10 進の数字 / 16 進の数字 | `len_literal_at`、`is_int_literal`、`is_summary_entry`、`attributes_line`、`inline_attr_tail` ほか |
| `_TOP_NAME_CHARS` | `_NAME_CHARS` と `\`（メタデータの名前には `\XX` のエスケープが書けるため） | `top_level_name_only`、`statement_starts` |
| `_TAG_SAFE` | XML の名前に使える文字（`_NAME_CHARS` から `$` を除いたもの） | `sanitize_tag` |
| `_XML_INVALID` | XML 1.0 に書けない制御文字を `\XX` にする `translate` の表 | `escape_xml_invalid` |
| `_TOK_WORD_CHARS` / `_TOK_PREFIXES` / `_TOK_OTHERS` / `_TOK_OTHERS_NUL` | 字句の語の文字 `[-+A-Za-z$._0-9\\]` / 名前の接頭辞 `% @ ! # ^ $` / それらと空白と 11 種類の区切り文字を削除する表（残った文字が「その他の文字」）/ 同じく NUL の目印も削除する表 | `_split_plain`、`tokenize`（4.10.1） |
| `_MD_WORD_CHARS` / `_MD_PUNCT` / `_MD_PLAIN_DEL` / `_MD_PLAIN_DEL_NUL` | メタデータの字句の語の文字 / 記号 `{}()[]<>,:=*\|` / 語・記号・空白を削除する表 / 同じく NUL の目印も削除する表 | `_md_split_plain`、`md_tokens`（4.9.2） |
| `_COVERAGE_TO_SPACE` | 名前の文字と `% @ ! #` 以外の ASCII 文字を空白にする表 | `_coverage_words` |
| `_NONWORD_TO_SPACE` / `_WORD_BREAK_TO_SPACE` | 語の文字（と `=`）以外の ASCII 文字を空白にする表 | `_split_unassigned` / `words_with_positions` |
| `_PRINTED_NAME_BYTES` | 引用符の要らない名前のバイト | `printed_name` |
| `STATEMENT_KEYWORDS` | モジュールレベルの文を始める語：`declare` `define` `module` `attributes` `uselistorder_bb` `uselistorder` `target` `source_filename` | `statement_starts` |
| `_VALUE_KEYWORDS` / `_GLOBAL_KINDS` / `_GLOBAL_OR_CONSTANT` / `_EXTERNAL_LINKAGES` | 値を伴う語 `section` `partition` `code_model` `gc` `align` `prefix` `prologue` `personality` / `global` `constant` `alias` `ifunc` / `global` `constant` / `external` `extern_weak` | `statements`（入れ子の `continues`）、`_global_needs_more` |
| `_GLUED_PAREN_WORDS` | `(` を空白無しで続けて出力する語（3.6 節） | `_spacing_edits` |

補助関数は、位置を取って「そこにある字句」を返すもの（`*_at`、`name_end`、`token_end`）、テキスト全体が決まった形かを調べて部品を返すもの（`array_type`、`header_line`、`comdat_def` など。形でなければ `None`）、字句の形を判定するもの（`is_*`）、語が 1 つの字句として立っているかを調べるもの（`_whole_keyword` の仲間）に分かれる。

| 関数 | 読むもの・返すもの | 使う箇所 |
|---|---|---|
| `word_at(s, i, chars)` | `s[i]` から始まる `chars` の連続（無ければ `''`）。`str.lstrip(chars)` で切る | 多数（`ident_at`、`keyword_at`、`len_literal_at`、`_clean_span`、`_name_segments`、`emit_signature` ほか） |
| `ident_at(s, i)` / `keyword_at(s, i)` | `s[i]` の識別子 `[A-Za-z_][A-Za-z0-9_]*` / 語 `[A-Za-z_][-A-Za-z0-9_.]*`（無ければ `''`） | `header_line`、`emit_metadata_value`、`statements`、`irml_parse_module` / `emit_signature`、`emit_global`、`emit_attribute_group`、`read_calling_conv`、`_reaches_signature` |
| `name_end(s, i, chars)` | `s[i]` が名前の接頭辞 `% @ ! $ ^` のとき、続く名前（`"..."` か `chars` の連続）の直後の位置。名前が無ければ −1 | `global_def`、`assignment_at`、`comdat_def`、`type_def`、`md_pair_at`、`_read_constant`、`_body_brace`、`definition_starts`、`emit_signature`、`emit_global` ほか |
| `token_end(t, i)` | `t[i]` の字句の終わり（空白か `, { } ( ) [ ]` の手前） | `_read_constant`、`_skip_token` |
| `digits_after(t, j, space)` | 空白（`space` なら 1 文字以上）の後の数字の並びと終わり | `emit_signature`、`read_calling_conv` |
| `_skip_ws(t, i)` | `t[i]` からの空白を飛ばした位置 | 多数 |
| `global_def(line)` | `@名前 = 残り` を `(@名前, 残り)` に | `emit_global`、`_global_needs_more`、`statements` |
| `whole_name(s, prefix)` | `s` 全体が `prefix` 付きの名前 1 つか | `emit_special_constant`、`emit_global` |
| `is_primitive(tok)` / `is_word(tok)` / `is_ident(tok)` / `is_local_name(s)` / `is_label_name(s)` | 基本型の語（`PRIMITIVE_WORDS` か `iN`）/ 語 `[A-Za-z_][-A-Za-z0-9_.]*` / 識別子 / `%名前` か `%"..."` / ラベルの名前（`_NAME_CHARS` の連続か `"..."`）か（いずれも全体一致） | 4.10 節の各関数、`_starts_instruction`、`_split_assignments`、`is_aggregate_type`、`FunctionBody`、`metadata_def` |
| `is_int_literal(s)` | 整数リテラル（符号付き 10 進か `u0x` `s0x` の 16 進）か | `render_type` |
| `len_literal_at(s)` | 先頭の要素数（10 進か `u0x...`、無ければ `''`） | `array_type`、`vector_type` |
| `array_type(t)` / `vector_type(t)` | `[N x T]` を `(N, T)` に / `<[vscale x] N x T>` を `(vscale か, N, T)` に（形でなければ `None`） | `TypeTable.peel`、`TypeTable.dimension_steps`、`is_aggregate_type` / `_render_core`、`is_aggregate_type`、`_pointer_node`、`pointer_node`、`pointer_node_to` |
| `target_ext_inner(t)` / `addrspace_in(t)` | `target(...)` の `...` / 最初の `addrspace(N)` の `N`（無ければ `None`） | `emit_target_ext`、`emit_scalar_type` / `_pointer_node`、`pointer_node`、`pointer_node_to` |
| `string_attr_at(text, i)` / `string_attr_tail(text)` | `text[i]` の `"key"` か `"key"="value"` と終わりの位置 / 末尾のそれと始まりの位置（直前に空白が要る） | `strip_param_attributes`、`emit_signature`、`emit_attribute_group` / `emit_global` |
| `md_node_opens(value)` / `md_pair_at(text, i)` | `!{` `!(` `!DIExpression(` のようにメタデータノードが始まるか / `!名前 !値` の組と終わりの位置 | `emit_signature`、`emit_global` / `emit_signature` |
| `cut_attr_groups(text)` / `inline_attr_tail(init)` | 末尾の `#N` の並びを切り離す / 末尾の小文字の語（`N` か `(...)` の引数付き）とその位置 | `emit_global` |
| `_constexpr_parts(text)` | `op [語...] ( 中身 )` を `(op, 語, 中身)` に（`op` は `CONSTEXPR_OPS` の語で、直後に名前の文字が続かない） | `emit_constexpr` |
| `inline_asm_parts(text)` | `asm [語...] "文字列", "文字列"` を `(語, 2 つの文字列)` に | `emit_inline_asm` |
| `header_line(code)` / `module_id_of(comment)` | `source_filename = "..."` と `target 名前 = "..."` を `(属性名, 値)` に / `ModuleID = '...'` の `...` | `irml_parse_module` |
| `module_asm_string(code)` / `comdat_def(code)` / `is_summary_entry(code)` / `attributes_line(code)` / `type_def(code)` | `module asm "..."` の文字列 / `$名前 = comdat 種別` を `($名前, 種別)` に / `^N = ...` か / `attributes #N = { ... }` を `(#N, ...)` に / `%名前 = type ...` を `(%名前, ...)` に | `irml_parse_module` |
| `debug_record_kind(code)` / `uselistorder_parts(code)` | `#dbg_名前(` の `dbg_名前` / `uselistorder` `uselistorder_bb` と残り | `FunctionBody`、`_starts_instruction`、`emit_debug_record` / `FunctionBody`、`emit_uselistorder`、`irml_parse_module` |
| `_read_constant(t, i)` / `_skip_token(t, i)` | 型の後の定数 1 つ（括弧の組、文字列、名前、`dso_local_equivalent @f`、定数式）とその終わり / 字句 1 つを解釈せずに飛ばした位置 | `emit_signature` / `emit_signature`、`emit_attribute_group` |
| `coverage_tokens(text)` / `_coverage_words(seg)` | 残余の検査のトークン（文字列、`% @ ! #` 付きの名前、名前の文字の語） | `_clean_span`、`_fully_covered`、`unconsumed_spans`、`_piece_tokens` |
| `_type_element_before(masked, k)` | `k` の直前の型の要素（`%"..."`、接頭辞付きの名前か語、閉じ括弧）の始まり | `typed_pointer_spans` |
| `assignment_at(code, p)` / `assignment_starts(code)` | `code[p]` が `%名前 =` の始まりか / その位置の一覧 | `_split_assignments`（`assignment_starts` → `assignment_at`） |
| `label_at_end(code)` / `label_at_start(code)` | `命令 ラベル:` / `ラベル: 命令` の分解 | `statements`、`_split_body_text` |
| `words_with_positions(m)` / `opcode_words(m)` / `constexpr_paren_follows(m, k)` | `m` の語と位置 / 1 つの字句として立つ opcode の語（`tail call` は 1 つ）/ opcode の後の小文字の語と `(` が続くか | `opcode_words`（`words_with_positions`）、`_split_unassigned` |
| `definition_starts(m, prefix, quoted, value)` | 行の途中の `<prefix>名前 =` の位置（前の空白の始まりと名前の位置） | `_split_global_defs`、`_split_metadata_defs` |
| `_whole_keyword(m, i, n)` / `find_keyword(m, words, start, end)` / `has_keyword(m, words)` / `ends_with_keyword(m, words)` | `m[i:i+n]` が 1 つの字句として立つ語か（前が名前の文字か `% @ ! # ^ "` でなく、後ろが名前の文字でない。`=` `,` `(` などに続けて書かれた語にも当たる）/ `words` のうち最初に立つものの位置 / あるか / 末尾がそれか | `statements`（入れ子の `continues`）、`_global_needs_more`、`emit_global` |
| `top_level_name_only(a)` / `statement_starts(line)` / `switch_starts(acc)` | 行全体が `% @ $ ! ^` の名前だけか / 行がモジュールレベルの文の始まり（`STATEMENT_KEYWORDS` の語か、名前と `=`）か / `switch`（`%名前 =` の後でもよい）の文か | `statements`（入れ子の `continues`） |
| `_free_before(m, i)` / `_ident_before(m, k)` / `_digits_before(m, k)` / `_name_run_end(m, k)` / `_glued_int_at(m, i)` / `_glued_int(line)` / `_spacing_edits(m)` | 空白の正規化（4.8.42）の部品：`m[i]` が語の途中でないか / `k` の直前の識別子の文字の連続の始まり / 数字の連続の始まり / `k` からの名前の文字の連続の終わり / `m[i]` が `iN-D` の `-` か / 行にそれがあるか / 6 種類の編集の一覧 | `normalize_spacing`、`_spacing_segments`、`_may_need_spacing` |
| `_digit_before(line, sub)` / `_glued_quote(line)` | `sub` の直前が数字の箇所があるか / 名前の文字に密着した開き引用符があるか | `_may_need_spacing` |
| `_split_plain(src)` / `_with_strings(...)` / `tokenize(src)` | 命令の字句（4.10.1） | `Toks` |
| `_md_split_plain(text)` / `md_tokens(text)` / `_has_md_spacing_chars(text)` | メタデータのテキストの字句（4.9.2）/ 空白か記号を含むか | `canonical_metadata`、`canonical_metadata_text` |

---

## 4. 関数ごとの解説

各関数について、シグネチャ、役割、処理内容、呼び出し元と呼び出し先を記す。呼び出し元と呼び出し先には、このファイルの関数・クラスだけを挙げる（`re` や `etree` の関数、`str` のメソッドは挙げない）。`_HANDLERS` を通じた呼び出しは「`emit_instruction`（`_HANDLERS` 経由）」のように書く。入れ子の関数は、それを含む関数の項で述べる。

### 4.1 lexical helpers

文字列リテラル・括弧・カンマを扱う低水準の関数と、型と引数属性の読み取りである。ほとんどの関数が `skip_string` を使って文字列リテラルの中を読み飛ばす。これにより、文字列の中の `;` `,` `(` などが構文の記号と取り違えられない。走査は 1 文字ずつ Python で見るのではなく、文字列の中を空白で消したテキスト（`_mask_strings`。位置は変わらない）の上で、`str.find` で次の目当ての文字に飛び、飛び越えた区間の括弧の数を `str.count` で数えて深さを保つ形で行う（`_top_level`：括弧の外にある `target` の位置を順に返すジェネレータ。`_depth_change(m, a, b)` が `m[a:b]` の 4 種類の開き括弧の数から閉じ括弧の数を引く。いずれも C で動く）。括弧の数を数えるだけの関数も、消したテキストに対する `str.count` で数える。

#### 4.1.1 `skip_string(s: str, i: int) -> int`

**役割**　`s[i]` の `"` から始まる文字列リテラルの終わりの次の位置を返す。

**処理内容**　`s.find('"', i + 1)` で次の `"` を探し、その次の位置を返す。`"` が見つからなければ `len(s)` を返す。`\` は `"` を打ち消さない。LLVM 18.1 の `LLLexer::ReadString` と同じく、文字列は最初に現れる `"` で終わる（仕様書 18.6 節の最後の段落）。

**呼び出し元**　`strip_comment`、`emit_target_ext`、`_mask_strings`、`emit_signature`、`_read_constant`、`_skip_token`、`_in_string`、`_body_brace`、`_name_segments`　**呼び出し先**　なし

#### 4.1.2 `strip_comment(line: str) -> tuple[str, str]`

**役割**　1 行をコード部分とコメント部分に分ける。

**処理内容**　`find` で次の `;` を探し、その前に `"` が無ければそこで分けて `(line[:i], line[i+1:])` を返す。`"` があれば `skip_string` でその文字列を飛ばし、その先で `;` を探し直す。コメント部分は `;` を含まない。`;` が無ければ `(line, "")` を返す。呼び出し元は、コメントがあったかどうかを `len(code) < len(line)` で判定する（コメントが空文字列の `;` だけの行も区別するため）。

**呼び出し元**　`typed_pointer_spans`、`written_slices`、`normalize_spacing`、`_spacing_segments`、`_may_need_spacing`、`_name_segments`、`irml_parse_module`、`canonical_metadata_text`　**呼び出し先**　`skip_string`

#### 4.1.3 `match_bracket(s: str, i: int) -> int`

**役割**　`s[i]` の開き括弧に対応する閉じ括弧の次の位置を返す。

**処理内容**　`s[i]` の種類（`(` `[` `{` `<` のいずれか）に対応する閉じ括弧を `CLOSE_BRACKETS` から求め、`"` があれば文字列の中を消したテキスト（`_mask_strings`）の上で、`str.find` で次の閉じ括弧に飛びながら、飛び越えた区間の同じ種類の開き括弧を `str.count` で数え、深さが 0 に戻った位置の次を返す。他の種類の括弧は数えない。閉じなければ `len(s)` を返す。`s[i]` が開き括弧でなければ `OPEN_BRACKETS.index` が `ValueError` を送出する。

**呼び出し元**　`read_type`、`strip_param_attributes`、`attr_element`、`_constexpr_parts`、`_read_constant`、`_skip_token`、`emit_signature`、`emit_debug_record`、`emit_metadata_value`、`render_value_type`、`emit_global`、`emit_attribute_group`、`_body_brace`　**呼び出し先**　`_mask_strings`

#### 4.1.4 `split_top_level(s: str, sep: str = ",") -> list[str]`

**役割**　括弧と文字列の外にある区切り文字で文字列を分ける。

**処理内容**　`s` に `"` も括弧も無ければ（`sep` が何であっても）、`s.split(sep)` の各部分を `strip(WS)` して返す（空白だけの `s` は `[]`）。それ以外は、文字列の中を消したテキストの上で `_top_level` が返す深さ 0 の `sep` の位置（`(` `[` `{` `<` で深さが 1 増え、`)` `]` `}` `>` で 1 減る。種類を区別しない）で区切り、各部分を `strip(WS)` して返す。`sep` は空白以外（消した文字列の中は空白になるため）。末尾の部分は、空でないか、それまでに 1 つ以上の部分があれば加える。したがって空文字列は `[]`、`"a,"` は `["a", ""]` になる。呼び出し元の多くは空の部分を読み飛ばす。

`<` `>` も括弧として数えるため、ベクトル型 `<4 x i32>` やパック構造体 `<{ ... }>` の中のカンマでは区切らない。LLVM 18.1 の IR には比較の演算子としての `<` `>` は無い。

**呼び出し元**　21 の関数（`struct_fields`、`attr_element`、`emit_target_ext`、`_struct_literal_items`、`_attach_initializer`、`_drop_second_type`、`fill_metadata_value`、`_fill_value_info`、定数式の変換関数 `_emit_binary`・`_emit_cmp`・`_emit_aggregate`・`_emit_gep`、`emit_func_type`、`_emit_bundles`、`emit_signature`、`emit_debug_record`、`emit_uselistorder`、`emit_metadata_value`、`render_value_type`、`emit_global`、`irml_parse_module` など）　**呼び出し先**　`_has_bracket`、`_mask_strings`、`_top_level`

#### 4.1.5 `bracket_delta(code: str) -> int`

**役割**　文字列の中の括弧の開きと閉じの差を返す。

**処理内容**　`"` も `()[]{}` も無ければ（7 つの `in` の判定）0。あれば、`"` があるときは `_mask_strings` で文字列の中を消したうえで、`str.count` で `(` `[` `{` の数から `)` `]` `}` の数を引く。`<` `>` は数えない（後述の `_depth` は数える）。

**呼び出し元**　`FunctionBody.line`（集めている命令の括弧が閉じているか）　**呼び出し先**　`_mask_strings`

#### 4.1.6 `_is_name_char(c: str) -> bool`

**役割**　1 文字が、キーワードや名前の一部になれる文字（英数字と `-` `$` `.` `_`）かを返す。LLVM の字句解析器はこれ以外の文字で語を終えるので、語の前後がこれ以外の文字なら、その語は 1 つの字句である。docstring は LLVM の `isLabelChar` を挙げる。

**呼び出し元**　`find_top_level_word`　**呼び出し先**　なし

#### 4.1.7 `find_top_level_word(s: str, word: str) -> int`

**役割**　括弧と文字列の外に 1 つの字句として現れる `word` のうち、最後のものの位置を返す。無ければ −1。

**処理内容**　`word` が無ければ −1。あれば、文字列の中を消したテキストの上で `_top_level` が返す深さ 0 の `word` の位置のうち、前の文字が名前の文字（`_is_name_char`）でも `%` `@` `!` `#` `^` `"` でもなく、後ろの文字が名前の文字でないものを探す。文字列の端は条件を満たす。したがって `)to i64` のように空白を挟まない `to` も見つかり、`%to` や `@x.to` の中の `to` は見つからない。見つかるたびに位置を更新するので、最後のものが返る。キャストの `to` を探すのに使う。定数式のオペランドの中の `to`（`inttoptr (i64 add (i64 ptrtoint (ptr @g to i64), i64 8) to ptr)` の内側の `to`）は括弧の中にあるため対象にならない。

**呼び出し元**　`_emit_cast`　**呼び出し先**　`_mask_strings`、`_top_level`、`_is_name_char`

#### 4.1.8 `read_type(s: str, i: int = 0) -> tuple[str | None, int]`

**役割**　`s[i]` から始まる 1 つの型を読み、`(型のテキスト, 次の位置)` を返す。オペランドの型、戻り値型、要素の型など、型と値を分けるすべての箇所で使う。

**処理内容**

1. 空白を飛ばす。文字列の終わりなら `(None, i)` を返す
2. 先頭の文字で型の始まりを読む
    - `{` `[` `<`：`match_bracket` で括弧の終わりまで（構造体・配列・ベクトル・パック構造体）
    - `%`：`%"..."` か `_NAME_CHARS` の連続の名前（名前付きの型）。名前が無ければ `(None, 開始位置)`
    - `target(`：ターゲット拡張型。`(` から `match_bracket` で終わりまで
    - それ以外：識別子の文字の連続を切り出し、`is_primitive`（`void` `i32` `ptr` など）なら型。そうでなければ `(None, 開始位置)`
3. 続く接尾辞を繰り返し読む
    - `*`：型付きポインタ（`i8*`）
    - `addrspace(N)` の後に `*`：型付きポインタ（`i32 addrspace(1)*`）
    - 読んだ型が `ptr` で、`addrspace(N)` が続く：`ptr addrspace(N)`（`*` は続かない）
    - `( ... )` の後に `*` か `addrspace` が続く：関数型へのポインタ（`void (i32)*`）
4. 読んだ範囲を `strip(WS)` して返す

関数型 `void (i32)` は、後ろに `*` が無いため `void` だけを読み、次の位置は `(` の前になる。呼び出し元（`render_value_type`、`attr_element`）は、残りが `( ... )` だけであることで関数型を見分ける。型付きポインタを読めるのは型を正しく区切るためであり、型付きポインタは `check_typed_pointer` で `IRMLError` になる（2.3 節）。

型として読めないもの（`0`、`true`、`%x` を値として読んだ場合など）では、`%x` は名前付きの型として読まれる点に注意する。呼び出し元は、型と値の両方が書かれる位置でだけ使う。

**呼び出し元**　`attr_element`、`emit_target_ext`、`_attach_initializer`、`_check_struct_initializer`、`_drop_second_type`、`emit_special_constant`、`fill_metadata_value`、`_is_nested_array`、`_fill_value_info`、`emit_typed_value`、`_pointer_node`、定数式の変換関数（`_emit_binary`、`_emit_cast`、`_emit_cmp`、`_emit_gep`、`_emit_aggregate`）、`_signature_starts`、`emit_signature`、`emit_uselistorder`、`emit_mdtuple_elem`、`render_value_type`、`emit_global`、`_global_needs_more` など　**呼び出し先**　`match_bracket`、`_skip_ws`、`is_primitive`

#### 4.1.9 `strip_param_attributes(text: str) -> tuple[list[tuple[str, object]], str]`

**役割**　`noundef align 8 %p` のような文字列の先頭から引数属性（戻り値属性）を取り出し、`(属性の並び, 残り)` を返す（仕様書 6.4 節）。

**処理内容**　先頭の文字が `%` `@` `-` 数字 `<` `[` `{` なら、値そのものなので属性は無く、`([], text)` を返す（属性は小文字の語か引用符付きの文字列で始まる）。それ以外は先頭から次を繰り返す。

1. `"` で始まり `string_attr_at` が読めれば（`"foo"` か `"k"="v"`）、`(STRING_ATTR, (キー, 値または None))` を加える
2. 先頭の語（`[a-z_][a-z_0-9]*`）が `PARAM_ATTR_KEYWORDS` に無ければ終わる
3. 語の後に `(` があれば、括弧の中身を値として `(語, 中身)` を加える（`dereferenceable(4)`、`byval(%struct.P)`、`align(8)`）
4. 語が `align` `alignstack` `dereferenceable` `dereferenceable_or_null` で、空白と数字が続けば、`(語, 数字)` を加える（`align 8`）
5. それ以外は値の無い属性 `(語, "")` を加える

属性の並びは書かれた順のままである。値（`%p` など）が `%` や `@` で始まれば 2 の条件で止まるので、値の名前が属性名と取り違えられることはない。

**呼び出し元**　`emit_typed_value`、`_pointer_node`、`_signature_starts`、`emit_signature`　**呼び出し先**　`match_bracket`、`string_attr_at`

---

### 4.2 named-type resolution

#### 4.2.1 `class WrittenInt(int)`

**役割**　書かれたとおりの文字列を保つ要素数（3.2 節）。

**呼び出し元（生成する箇所）**　`TypeTable.peel`、`TypeTable.dimension_steps`

#### 4.2.2 `WrittenInt.__new__(cls, text: str)`

**役割**　要素数の文字列から作る。

**処理内容**　`text` が `u0x` で始まれば 4 文字目以降を 16 進として、それ以外は 10 進として値を求め、`int` として作ったうえで `text` 属性に元の文字列を入れる。`s0x` の形は扱わない（要素数は符号なし整数なので `len_literal_at` が `u0x` だけを受け付けるため、この形が渡されることはない）。

**呼び出し元**　`WrittenInt(...)` の形で上記の 2 メソッド　**呼び出し先**　なし

#### 4.2.3 `WrittenInt.__str__(self) -> str`

**役割**　書かれたとおりの文字列 `self.text` を返す。`el()` が内容を `str()` で書くため、`<len>u0x10</len>` のように出力される（仕様書 18.6 節）。

**呼び出し元**　`str()` を通じて `el` など　**呼び出し先**　なし

#### 4.2.4 `struct_fields(type_text: str) -> list[str] | None`

**役割**　構造体型のテキストからフィールドの型の並びを返す。構造体でなければ `None`。

**処理内容**　`<{ ... }>` なら外側の `<` `>` を除く。`{ ... }` でなければ `None` を返す。`{` `}` の中を `split_top_level` で分け、空でない部分を返す。`{}` は空のリストになり、`None` とは区別される。名前付きの型（`%struct.P`）は展開しないので `None` になる。

**呼び出し元**　`is_aggregate_type`、`_render_core`、`_attach_initializer`、`emit_type_definition`　**呼び出し先**　`split_top_level`

#### 4.2.5 `class IRMLError(Exception)`

**役割**　変換を中止する入力の誤り（3.3 節、仕様書 18.5 節）。メソッドを持たない。

**呼び出し元（送出する箇所）**　`_uint`、`attr_element`、`emit_target_ext`、`_check_struct_initializer`、`_attach_initializer`、`_drop_second_type`、`emit_type_definition`、`FunctionBody.line`、`FunctionBody.flush`、`FunctionBody.finish`、`check_typed_pointer`、`irml_parse_module`、`main`

#### 4.2.6 `class TypeTable`

**役割**　名前付きの型の定義の表（3.1 節）。

**呼び出し元（生成する箇所）**　`irml_parse_module`（モジュールごとに 1 つ）。`attr_element`、`emit_target_ext`、`emit_metadata_value`、`metadata_def` は、`table` が与えられないときに空の `TypeTable()` を作る

#### 4.2.7 `TypeTable.__init__(self) -> None`

**役割**　空の辞書 `self.defs`、`self.pending`、`self.checks` を作る（3.1 節）。

#### 4.2.8 `TypeTable.add(self, name: str, definition: str) -> None`

**役割**　型名と定義の右辺を、それぞれ `strip(WS)` して登録する。同じ名前が 2 回あれば後のもので上書きする。定義がパック構造体（`<{` で始まる）なら、この名前の参照として定義より前に作られ `pending` に記録されている `<structure>` 要素の名前を `packed_structure` に付け替える（そうでなければ記録を捨てる）。この名前に預けられている検査（`checks`）があれば、すべて実行する（2.3 節）。

**呼び出し元**　`emit_type_definition`　**呼び出し先**　なし（`checks` に預けられた検査関数を実行する）

#### 4.2.9 `TypeTable.is_packed(self, name: str) -> bool`、`TypeTable.structure(self, parent, name) -> etree._Element`、`TypeTable.when_defined(self, name, check) -> None`、`TypeTable.finish(self) -> None`

**役割**　`is_packed` は、`name` がパック構造体 `<{ ... }>` として定義されているかを返す（仕様書 5.2 節、5.5 節。定義の右辺が `<{` で始まれば真、登録されていない名前は偽）。`structure` は、型名 `name` の参照の要素を `parent` に作って返す：定義があればそれに応じて `<packed_structure>` か `<structure>`、無ければ `<structure>` にして `pending` に記録する（定義が来れば `add` が付け替える）。`when_defined` は、`name` が登録済みなら `check()` をその場で実行し、未登録なら `checks` に預ける。`finish` は、預けられたまま残った検査をすべて実行する（モジュールの最後に呼ばれ、定義の無い型名の初期化子の検査が `IRMLError` を送出する）。

**呼び出し元**　`is_packed`：`_attach_initializer`（預けた検査の中）。`structure`：`_render_core`。`when_defined`：`_attach_initializer`。`finish`：`irml_parse_module`　**呼び出し先**　なし

#### 4.2.10 `TypeTable.peel(self, type_text: str | None) -> tuple[list[int], str]`

**役割**　配列の次元を外側から剥がし、`(次元の並び, コア型)` を返す（仕様書 7.1 節）。

**処理内容**　`array_type`（`[N x T]`）が読める間、`N` を `WrittenInt` にして加え、`T` に進む（最大 64 段）。ベクトル・構造体・名前付きの型では止まり、名前付きの型も展開しない。`[2 x %class.bm1]` は `([2], "%class.bm1")` になる。

**呼び出し元**　`render_type`、`_render_core`（ベクトルの要素型）　**呼び出し先**　`WrittenInt`、`array_type`

#### 4.2.11 `TypeTable.dimension_steps(self, type_text: str | None) -> tuple[list[tuple[int, str]], str]`

**役割**　`peel` と同じく配列の次元を剥がし、各段で残る要素型も返す。

**処理内容**　`[10 x [6 x double]]` は `([(10, "[6 x double]"), (6, "double")], "double")` になる。剥がし方は `peel` と同じ。

**呼び出し元**　`emit_len_info`、`_is_nested_array`、`_fill_value_info`　**呼び出し先**　`WrittenInt`、`array_type`

---

### 4.3 XML helpers

#### 4.3.1 `sanitize_tag(name: str) -> str`

**役割**　文字列を XML の要素名として使える形にする（仕様書 19 章）。

**処理内容**　結果を辞書 `_TAGS` に記憶し、同じ名前には記憶した結果を返す（名前の種類は数百だが、呼び出しは数万回あるため。名前は入力に由来することもあるので、辞書は 10,000 件までにする）。初めての名前は、前後の空白を除き、`_TAG_SAFE`（英数字・`_` `.` `-`）以外の文字を `_` に置き換える。結果が空か、先頭が英字か `_` でなければ、先頭に `_` を付ける。

**呼び出し元**　`el`、`attr_element`、`describe_type`、`emit_value`、`emit_typed_value`、`build_flag_nodes`、`typed_value`、`typed_value_to`、`emit_instruction`、`emit_debug_record`、`emit_metadata_value`　**呼び出し先**　なし

#### 4.3.2 `el(parent: etree._Element, tag: str, text=None) -> etree._Element`

**役割**　`parent` に子要素を加えて返す。ほぼすべての要素はこの関数で作る。

**処理内容**　`sanitize_tag(tag)` を名前とする子要素を `etree.SubElement` で加える（記憶済みの名前は辞書 `_TAGS` から直接引き、`sanitize_tag` を呼ばない）。`text` が `None` でなく、`str(text)` が空でなければ、それを内容とする。空文字列を渡すと空要素になる（`<constraints/>` など）。

**呼び出し元**　約 50 の関数（型・値・命令・モジュールレベルの要素を作る関数のほとんど）　**呼び出し先**　`sanitize_tag`

---

### 4.4 attributes whose argument is decomposed

区切りの見出しは属性についてのものだが、この区切りには、属性の要素化（4.4.1〜4.4.6）に続いて、型の記述（4.4.7〜4.4.14）と、グローバル変数の初期化子の配置（4.4.15〜4.4.19）の関数も置かれている。

#### 4.4.1 `_uint(text: str, what: str) -> str`

**役割**　属性の引数が符号なし整数であることを確かめ、10 進の文字列にして返す。

**処理内容**　前後の空白を除いた `text` が 10 進の数字だけ（`is_digit`）でなければ、`what` を添えて `IRMLError` を送出する。そうであれば `str(int(t))` を返すので、先頭の 0 は落ちる（`007` → `7`）。

**呼び出し元**　`attr_element`（`allocsize`、`vscale_range`）　**呼び出し先**　`IRMLError`

#### 4.4.2 `attr_element(name: str, content: str | None, table: TypeTable | None = None) -> etree._Element`

**役割**　1 つの属性を、親を持たない要素として作る。`STRUCTURED_ATTRS` の属性は引数を子要素に分解する（仕様書 6.3 節「引数を分解する属性」、6.4 節、13 章）。

**処理内容**　要素名は `sanitize_tag(name)`。`c` は `content` の前後の空白を除いたもの。

- `name` が `STRUCTURED_ATTRS` に無いか、`c` が空：`c` を内容とする（空なら空要素）。`uwtable(sync)` → `<uwtable>sync</uwtable>`、`align 8` → `<align>8</align>`、`noundef` → `<noundef/>`
- `TYPE_ATTRS`（`byval` など）：`c` が `型 ( ... )` の形、すなわち関数型なら、子要素 `<type>` を作って `render_value_type` で `<function>` を置く。それ以外は `describe_type(node, c, tbl)` で `<type>` を置く（仕様書 6.4 節、7.10 節）。`tbl` は `table`、なければ `_TABLE`、それもなければ空の `TypeTable`
- `memory`：`split_top_level` で項目に分け、各項目を `:` で `partition` して場所と種類に分ける（`:` が無ければ全体が種類）。種類が `MOD_REF_KINDS` に無いか、`:` があって場所が `argmem` `inaccessiblemem` のどちらでもなければ `IRMLError`。場所の無い項目（既定の種類）は 3 つの場所すべてをその種類にする。場所のある項目の後に場所の無い項目が来れば `IRMLError`。最後に `<default>` `<argmem>` `<inaccessiblemem>` をこの順にすべて出力する（初期値は `none`）
- `nofpclass`：1 つの数なら、それをビットのマスクとする（0 か `0x3FF` を超えるビットがあれば `IRMLError`）。名前の並びなら、`FP_CLASS_NAMES` で各名前のビットを求めて論理和を取る（未知の名前は `IRMLError`）。次に `FP_CLASS_NAMES` を先頭から見て、ビットがすべてマスクに含まれる名前を空要素として出力し、そのビットをマスクから除く。これにより IR出力処理と同じくまとめた名前（`snan qnan` → `<nan/>`）が出力の順に並ぶ
- `allocsize`：1 つか 2 つの引数を `_uint` で検査して `<elem_size>` と `<num_elems>` にする。数が違えば `IRMLError`
- `vscale_range`：1 つか 2 つの引数を `<min>` と `<max>` にする。1 つなら `<max>` は `<min>` と同じ値
- `allockind`：`"..."` でなければ `IRMLError`。中身をカンマで分け、`ALLOC_KINDS` に無い語があれば `IRMLError`。`ALLOC_KINDS` の順に、含まれる語を空要素として出力する

`TYPE_ATTRS` 以外の `STRUCTURED_ATTRS` の属性では、要素に `IMPLIED_ATTR` として `c` を付ける（3.5 節）。分解した子要素は元の引数と別の形になるため、元の引数を残余の検査で消費済みにするためである。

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

**呼び出し元**　`emit_param_attrs`、`emit_attribute_group`（いずれも `table` を渡さない）　**呼び出し先**　`sanitize_tag`、`TypeTable`、`read_type`、`match_bracket`、`render_value_type`、`describe_type`、`split_top_level`、`el`、`_uint`、`IRMLError`

#### 4.4.3 `emit_param_attrs(parent: etree._Element, attrs: list[tuple[str, object]]) -> None`

**役割**　`strip_param_attributes` が返した属性の並びを、書かれた順に `parent` の子要素として加える（仕様書 6.4 節）。

**処理内容**　`STRING_ATTR` の項目は `emit_string_attr(parent, キー, 値)`、それ以外は `attr_element(名前, 値 or None)` を `parent` に加える。

**呼び出し元**　`emit_typed_value`、`_pointer_node`、`pointer_node`、`pointer_node_to`、`typed_value`、`typed_value_to`、`h_call`（`<ret_attrs>`）、`emit_signature`（`<ret_attrs>` と `<arg>`）　**呼び出し先**　`emit_string_attr`、`attr_element`

#### 4.4.4 `emit_string_attr(parent: etree._Element, key: str, value: str | None) -> etree._Element`

**役割**　文字列属性を `<string_attr><key>..</key>[<value>..</value>]</string_attr>` として加える（仕様書 13 章、6.4 節）。

**処理内容**　`<key>` の内容は `key`（空なら空要素）。`value` が `None` でなければ `<value>` を加える（空文字列なら空要素 `<value/>`）。`"key"` と `"key"=""` はこの違いで区別される。キーと値は `el` を通さずに `etree.SubElement` で作るので、要素名の変換は無い。

**呼び出し元**　`emit_param_attrs`、`emit_attribute_group`　**呼び出し先**　なし

#### 4.4.5 `emit_metadata(parent: etree._Element, items: list[tuple[str, str]]) -> etree._Element`

**役割**　メタデータ添付の並びを `<metadata>` にする（仕様書 9.4 節）。項目が無くても `<metadata/>` を作る。

**処理内容**　項目ごとに `<data><name>名前</name><value>値</value></data>` を加える（要素名は固定なので `sanitize_tag` を通さず `etree.SubElement` で直接作る）。値はその場に書かれたノード（`!{...}`、`!DILocation(...)`）でも書かれたとおりの文字列である。

**呼び出し元**　`emit_instruction`、`emit_signature`、`emit_global`　**呼び出し先**　なし

#### 4.4.6 `emit_attrs(parent: etree._Element, groups: list[str]) -> etree._Element`

**役割**　属性グループ参照の並びを `<attrs><attribute>#N</attribute>...</attrs>` にする（仕様書 9.3 節）。空でも `<attrs/>` を作る。

**呼び出し元**　`emit_instruction`、`emit_signature`、`emit_global`　**呼び出し先**　`el`

#### 4.4.7 `emit_len_info(node, type_text, table, leading=None) -> etree._Element`

シグネチャ：`emit_len_info(node: etree._Element, type_text: str | None, table: TypeTable, leading: int | None = None) -> etree._Element`

**役割**　型の次元ごとに `<len>` を並べた `<len_info>` を加える（仕様書 7.2 節、11.1 節）。要素型は呼び出し元が `<len_info>` の兄弟として加える。

**処理内容**　`table.dimension_steps(type_text)` の次元を並べる。`leading` があれば先頭に加える。次元が 1 つも無ければ `[1]` とする。引数 `leading` を渡す呼び出しは無い。

**呼び出し元**　`_fill_value_info`　**呼び出し先**　`TypeTable.dimension_steps`、`el`

#### 4.4.8 `emit_target_ext(parent: etree._Element, text: str, table: TypeTable | None) -> etree._Element`

**役割**　ターゲット拡張型 `target("名前", 型..., 整数...)` を `<target_ext>` にする（仕様書 7.3 節）。

**処理内容**

1. `target_ext_inner` で括弧の中を取り出し、`split_top_level` で引数に分ける
2. 最初の引数が `"..."` の 1 つの文字列でなければ `IRMLError`
3. `<target_ext>` を作り、`<name>` に引用符を除いた名前を入れる
4. 残りの引数のうち 10 進の数字だけのもの（`is_digit`）は整数の引数とする。整数の引数の後に整数でない引数が来れば `IRMLError`。整数でない引数は `read_type` で読み、型として読めないか型の後ろに何か残れば `IRMLError`
5. 型の引数があれば `<type_params>` を作り、引数ごとに `render_type` でコア型要素を置く。整数の引数があれば `<int_params>` を作り、`<int>` を並べる

**呼び出し元**　`emit_scalar_type`　**呼び出し先**　`split_top_level`、`skip_string`、`IRMLError`、`el`、`read_type`、`render_type`、`TypeTable`、`target_ext_inner`

#### 4.4.9 `emit_scalar_type(parent, text, tag="type", table=None) -> etree._Element`

シグネチャ：`emit_scalar_type(parent: etree._Element, text: str | None, tag: str = "type", table: TypeTable | None = None) -> etree._Element`

**役割**　スカラ型を `<type>` の文字列として加える（仕様書 7.3 節、7.10 節）。

**処理内容**　テキストが `ptr` でも `target` でも始まらなければ、次の 2 つのどちらでもないので、テキストを内容とする `<type>` を加えて返す（スカラ型のほぼすべて。空白の有無で判定しないのは、`ptr` と `addrspace` の間がタブのこともあるからである）。それ以外は次のとおり。

- `ptr addrspace(N)`（`ptr` の後の `addrspace(` と `)` の間の数）：`<type>ptr</type>` を加え、その兄弟として `<addrspace>N</addrspace>` を加える
- `target(...)`：`<type>` を作り、その中に `emit_target_ext` で `<target_ext>` を置く
- それ以外：テキストを内容とする `<type>`（空なら空要素）

要素名は `tag` で変えられるが、`tag` に既定値以外を渡す呼び出しは無い。返すのは `<type>` の要素である（`<addrspace>` ではない）。

**呼び出し元**　`describe_type`、`_element_type`、`_render_core`　**呼び出し先**　`el`、`emit_target_ext`、`target_ext_inner`

#### 4.4.10 `is_aggregate_type(text: str | None) -> bool`

**役割**　型が配列・ベクトル・名前の無い構造体（パック構造体を含む）・名前付きの型のいずれかであるかを返す。

**処理内容**　先頭の文字が `[` `<` `{` `%` のどれでもなければ偽（4 種類ともこれらで始まる）。そうであれば、`array_type`、`vector_type`、`struct_fields(t) is not None`、`is_local_name` のいずれかが成り立てば真。名前付きの型はすべて構造体とみなす（LLVM 18.1 の型定義は構造体だけであるため、仕様書 5.4 節）。

**呼び出し元**　`describe_type`、`_element_type`、`fill_value`　**呼び出し先**　`struct_fields`、`array_type`、`is_local_name`、`vector_type`

#### 4.4.11 `describe_type(parent, type_text, table, tag="type") -> etree._Element`

シグネチャ：`describe_type(parent: etree._Element, type_text: str | None, table: TypeTable, tag: str = "type") -> etree._Element`

**役割**　`<type>` の位置の型を書く（仕様書 7.10 節）。命令のオペランドの型、戻り値型、引数の型など、コア型要素を直接置く位置（仕様書 7.7 節）以外のすべての型で使う。

**処理内容**　基本型の語 1 つ（`is_primitive`：`i32`、`ptr`、`double` など。型のほとんど）なら、`<type>` にその語を入れて返す（`emit_scalar_type` が作るものと同じで、`is_aggregate_type` と `emit_scalar_type` を呼ばない）。それ以外は、`is_aggregate_type` が偽（スカラ）なら `emit_scalar_type` で `<type>文字列</type>`（`ptr addrspace(N)` なら後ろに `<addrspace>`）。真なら `<type>` を作り、その中に `render_type` でコア型要素を置く。`tag` に既定値以外を渡す呼び出しは無い。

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

**呼び出し元**　31 の関数（`attr_element`、`emit_typed_value`、`_pointer_node`、`typed_value`、`pointer_node` など字句の読み取りの関数、命令の変換関数の多く、`emit_func_type`、`emit_signature`、`emit_uselistorder`、`emit_mdtuple_elem`、`render_value_type`、`emit_global`）　**呼び出し先**　`is_aggregate_type`、`emit_scalar_type`、`render_type`、`is_primitive`、`sanitize_tag`

#### 4.4.12 `_element_type(parent, core, fallback, table) -> etree._Element`

シグネチャ：`_element_type(parent: etree._Element, core: str | None, fallback: str | None, table: TypeTable) -> etree._Element`

**役割**　`<len_info>` の後ろに置く要素型を、常に `<type>` として加える（仕様書 7.2 節）。

**処理内容**　`core` がスカラなら `emit_scalar_type(parent, core or fallback)`。それ以外は `<type>` を作り、その中に `_render_core(..., wrap_scalar=False)` でベクトル・構造体の要素を置く。

**呼び出し元**　`render_type`、`_fill_value_info`　**呼び出し先**　`is_aggregate_type`、`emit_scalar_type`、`_render_core`

#### 4.4.13 `_render_core(parent, core, fallback, table, wrap_scalar) -> etree._Element`

シグネチャ：`_render_core(parent: etree._Element, core: str, fallback: str | None, table: TypeTable, wrap_scalar: bool) -> etree._Element`

**役割**　次元を剥がした後のコア型を、コア型要素として加える（仕様書 7.1 節、7.3〜7.5 節、5.5 節）。

**処理内容**　次の順に判定する。

1. ベクトル（`vector_type`）：`<vector>` を作り、`<len>` に要素数を書かれたとおりに入れる。`vscale x` があれば `<len>` に `vscale="true"` を付ける。要素型を `table.peel` に通したうえで `emit_scalar_type` で `<type>` を加える（`ptr addrspace(N)` なら `<addrspace>` も）
2. `%` で始まる名前付きの型：`TypeTable.structure` で、定義がパック構造体なら `<packed_structure>`、それ以外（定義がまだ無い場合を含む。後で `<{ ... }>` の定義が来れば `TypeTable.add` が付け替える。2.3 節）なら `<structure>` を作り、その中に `<type>型名</type>` を入れる。定義は展開しない
3. 名前の無い構造体（`struct_fields` が `None` でない）：`<{` で始まれば `<packed_structure>`、それ以外は `<structure>` を作り、フィールドごとに `render_type` でコア型要素を置く
4. スカラで `wrap_scalar` が真：`<var>` を作り、その中に `emit_scalar_type` で `<type>` を置く
5. スカラで `wrap_scalar` が偽：`emit_scalar_type` で `<type>` を直接置く

返すのは作ったコア型要素（5 では `<type>`）である。

**呼び出し元**　`render_type`、`_element_type`　**呼び出し先**　`el`、`TypeTable.peel`、`TypeTable.structure`、`emit_scalar_type`、`render_type`、`struct_fields`、`vector_type`

#### 4.4.14 `render_type(parent, type_text, table, leading=None, leading_type=None, initializer=None, top=True, implied=None) -> etree._Element`

シグネチャ：`render_type(parent: etree._Element, type_text: str | None, table: TypeTable, leading: str | int | None = None, leading_type: str | None = None, initializer: str | None = None, top: bool = True, implied: list[str] | None = None) -> etree._Element`

**役割**　型を 1 つのコア型要素として加える。型の記述の中心となる関数である（仕様書 7 章）。グローバル変数の初期化子や、値の位置の集約定数の値もこの関数を通じて置く。

**処理内容**

0. `leading` も `initializer` も無く、`type_text` が基本型の語 1 つ（`is_primitive`）なら、`top` が真のとき `<var><type>語</type></var>`、偽のとき `<type>語</type>` を直接作って返す（以下の手順が作るものと同じ。`load`・`store`・`alloca` の型のほとんどがこれに当たる）
1. `table.peel(type_text)` で次元の並びとコア型を得る。`leading`（`alloca` の要素数）があれば次元の先頭に加える
2. 次元があれば `<array>` を作り、`<len_info>` に次元ごとの `<len>` を並べる
    - 先頭の次元が `leading` で `leading_type` があれば、その `<len>` に `type` 属性を付ける（仕様書 7.2 節、10.3 節）
    - 次元が整数リテラル（`is_int_literal`）でなければ `dynamic="true"` を付ける。それが `leading` なら、`<len>` のテキストを消して `fill_value` で値として書き直す。要素数が定数式なら `<len>` の中に定数式の要素が入る
    - 続けて `_element_type` で要素型の `<type>` を加える
3. 次元が無ければ `_render_core(..., wrap_scalar=top)` でコア型要素を加える。`top` を渡す呼び出しは無いので、常に真である。スカラは `<var>` で囲まれる
4. `initializer` が `None` でなければ、作った要素の中に `_attach_initializer` で初期化子を置く。配列の場合は型のテキストを渡さず、そうでなければコア型を渡す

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

**呼び出し元**　`emit_target_ext`、`describe_type`、`_render_core`、`_attach_initializer`、`emit_special_constant`、`fill_metadata_value`、`fill_value`、`_fill_value_info`、`h_alloca`、`h_gep`、`h_load_atomic`、`h_store_atomic`、`_emit_gep`、`emit_type_definition`、`render_value_type`、`emit_global`　**呼び出し先**　`TypeTable.peel`、`el`、`fill_value`、`_element_type`、`_render_core`、`_attach_initializer`、`is_int_literal`、`is_primitive`

#### 4.4.15 `_struct_literal_items(text: str) -> list[str] | None`

**役割**　構造体の定数 `{ T v, ... }` / `<{ T v, ... }>` の要素の並びを返す。構造体の定数でなければ `None`。

**処理内容**　外側の括弧（`<{` `}>` なら 2 文字ずつ、`{` `}` なら 1 文字ずつ）を除き、`split_top_level` で分けて空でない要素を返す。

**呼び出し元**　`_attach_initializer`　**呼び出し先**　`split_top_level`

#### 4.4.16 `_same_type(a: str | None, b: str | None) -> bool`

**役割**　2 つの型のテキストを、空白をすべて除いて比べる。

**呼び出し元**　`_check_struct_initializer`、`_drop_second_type`　**呼び出し先**　なし

#### 4.4.17 `_check_struct_initializer(fields, packed, init, items, what) -> None`

シグネチャ：`_check_struct_initializer(fields: list[str], packed: bool, init: str, items: list[str], what: str) -> None`

**役割**　構造体の初期化子（または定数）を構造体の型と照合し、一致しなければ `IRMLError` を送出する（仕様書 11 章「構造体の初期化子」、18.5 節）。LLVM 18.1.3 の IRパーサが行う確認と同じ 3 点を調べる。

**処理内容**　(1) 要素の数とフィールドの数が等しいこと、(2) 初期化子が `<{` で始まるかどうかと `packed` が一致すること、(3) 各要素の先頭の型（`read_type`）とフィールドの型が `_same_type` で等しいこと。エラーの文言には `what`（型名か型のテキスト）を入れる。

**呼び出し元**　`_attach_initializer`　**呼び出し先**　`read_type`、`_same_type`、`IRMLError`

#### 4.4.18 `empty_aggregate(value: str) -> str`

**役割**　要素の無い集約定数を、LLVM 18.1 の IR出力処理が出力する形に置き換える（仕様書 7.6 節）。

**処理内容**　`[ ]` は `undef`、`{ }` と `<{ }>` は `zeroinitializer` を返す（括弧の中の空白は問わない）。それ以外は `value` をそのまま返す。`<` と `>` は `removeprefix`・`removesuffix` で片方ずつ外すので `<{ }` や `{ }>` も `zeroinitializer` になるが、そのような入力は LLVM 18.1 の IR に無い。

**呼び出し元**　`_attach_initializer`、`fill_value`　**呼び出し先**　なし

#### 4.4.19 `_attach_initializer(node, init, table, implied, type_text=None) -> None`

シグネチャ：`_attach_initializer(node: etree._Element, init: str, table: TypeTable, implied: list[str] | None, type_text: str | None = None) -> None`

**役割**　グローバル変数の初期化子（および値の位置の集約定数）を、型を表すコア型要素 `node` の中に置く（仕様書 7.6 節、11 章、11.1 節）。

**処理内容**　`init` を `empty_aggregate` に通し、空なら何もしない。次の順に判定する。

1. `node` が `<structure>` か `<packed_structure>` で、`init` が構造体の定数（`_struct_literal_items` が `None` でない）の場合
    - **名前付きの型**（`node` の子に `<type>` があり、コア型要素の子が無い）：型定義との照合を `TypeTable.when_defined` に渡す（定義があればその場で、無ければ定義が来た時点で実行される。2.3 節）：`table.defs` から定義を引き、`struct_fields` でフィールドを得る。定義が無いか構造体でなければ（`opaque` など）`IRMLError`。`_check_struct_initializer` で照合する。照合とは別に、初期化子の各要素について、その要素の型で `render_type(node, 型, initializer=値, implied=implied)` を呼び、メンバーの要素を `<type>` の後に作る
    - **名前の無い構造体**（`type_text` が構造体）：`_check_struct_initializer` で照合した後、既にあるメンバーの要素（`render_type` が型から作ったもの）とフィールドと初期化子の要素を組にして、メンバーごとに `_attach_initializer` を再帰的に呼ぶ。初期化子の要素の型は出力に 2 回目が現れないので、`implied` が与えられていれば型のテキストを加える（`*` を含む型は加えない）
2. `init` が `[ ... ]`：`emit_value_info` で `<value_info>` を置く（仕様書 11.1 節）
3. `node` が `<vector>` で、`init` が `<...>`（`<{` ではない）：`<value_info>` を作り、要素ごとに `render_type(value_info, 要素の型, initializer=値, implied=implied)` で `<var>` などを置く（仕様書 7.6 節）
4. それ以外：`<value>` を作り、`fill_value(<value>, None, init, table)` で入れる。`zeroinitializer` などは文字列、定数式は定数式の要素になる。型を渡さないので、ここで集約定数が分解されることは無い

1 の判定で、`node` が構造体でも `init` が `zeroinitializer` なら 4 に進む。名前の無い構造体の場合に `type_text` が構造体でなければ（呼び出し元が配列の型を渡さない場合など）2 以降に進む。

**呼び出し元**　`render_type`、自分自身（再帰）　**呼び出し先**　`empty_aggregate`、`_struct_literal_items`、`struct_fields`、`IRMLError`、`_check_struct_initializer`、`TypeTable.when_defined`、`TypeTable.is_packed`、`read_type`、`render_type`、`emit_value_info`、`split_top_level`、`fill_value`

---

### 4.5 values: aggregate constants and constant expressions in a value slot

値の位置（`<value>`、`<input>`、`<input1>`、`<ptr>`、`<func_name>` など）の中身を書く関数である（仕様書 9.5 節）。中心は `fill_value` で、値の形によって他の関数に振り分ける。

#### 4.5.1 `_constexpr_parts(text: str) -> tuple[str, list[str], str] | None`

**役割**　`op [語...] ( 中身 )` の形の定数式を `(op, 語の並び, 中身)` に分ける。定数式でなければ `None`。

**処理内容**　先頭の英小文字の語（直後が名前の文字でないもの）が `CONSTEXPR_OPS` に無ければ `None`。語の後の最初の `(` までを空白で分けて語の並びとし、すべてが `[a-z_]+` でなければ `None`。`(` に対応する `)` の後に何か残れば `None`。`getelementptr inbounds (i8, ptr @g, i64 1)` は `("getelementptr", ["inbounds"], "i8, ptr @g, i64 1")`、`icmp eq (ptr @a, ptr @b)` は `("icmp", ["eq"], "ptr @a, ptr @b")` になる。

**呼び出し元**　`emit_constexpr`　**呼び出し先**　`match_bracket`、`word_at`

#### 4.5.2 `_drop_second_type(inner: str, text: str) -> tuple[str, str]`

**役割**　比較・二項演算の定数式の 2 つのオペランド `T a, T b` から 2 つ目の型を除き、`("T a, b", "T")` を返す（仕様書 9.5 節）。

**処理内容**　`inner` を `split_top_level` で分け、2 つでなければ `(inner, "")` をそのまま返す。2 つのオペランドの先頭の型を `read_type` で読み、`_same_type` で異なれば `IRMLError` を送出する（仕様書 18.5 節）。等しければ、2 つ目の型を除いた文字列と、除いた型を返す。除いた型は呼び出し元が `IMPLIED_ATTR` に入れる。

**呼び出し元**　`emit_constexpr`　**呼び出し先**　`split_top_level`、`read_type`、`_same_type`、`IRMLError`

#### 4.5.3 `emit_constexpr(parent: etree._Element, text: str, table: TypeTable) -> etree._Element | None`

**役割**　定数式を、同じ名前の命令の要素として `parent` に加える（仕様書 9.5 節）。定数式でなければ何もせず `None` を返す。

**処理内容**

1. `_constexpr_parts` で分ける。`None` なら `None` を返す
2. `icmp` / `fcmp`：フラグは無し。`_drop_second_type` で 2 つ目の型を除き、語の並び（比較の条件 `eq` など）を前に付け直して、命令と同じ `eq ptr @a, @b` の形にする
3. `add` `sub` `mul` `shl` `xor`：語の並びをフラグとし、`_drop_second_type` で 2 つ目の型を除く
4. それ以外：語の並び（`inbounds` など）をフラグとし、中身をそのままオペランドとする
5. `Instruction` を作って `opcode` `source` `flags` `rest` を入れ、`parent` に opcode の名前の要素を加えて、変換関数を呼ぶ。変換関数は `_HANDLERS` から引き、無ければ `BINARY_OPS` なら `_emit_binary`、それ以外は `_emit_cast` を使う
6. 変換関数が作った `<output>` をすべて取り除く（定数式は結果を持たない）。`build_flag_nodes` で作ったフラグの要素を先頭に挿入する
7. 2 つ目の型を除いた場合は、その型を `IMPLIED_ATTR` に入れる

命令と異なり、`emit_instruction` を通らないので、`<metadata>` と `<attrs>` は付かず、残余の検査もこの要素だけでは行わない（定数式を含む文全体の検査に含まれる）。変換関数の中で例外が起きた場合も捕捉しない。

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

**呼び出し元**　`fill_value`　**呼び出し先**　`_constexpr_parts`、`_drop_second_type`、`Instruction`、`_HANDLERS` の変換関数（`_emit_gep`、`_emit_cmp`、`_emit_aggregate`）、`_emit_binary`、`_emit_cast`、`build_flag_nodes`

#### 4.5.4 `emit_special_constant(node: etree._Element, v: str, table: TypeTable) -> bool`

**役割**　キーワードを持つ定数 `blockaddress`、`dso_local_equivalent`、`no_cfi`、`splat` を要素にする（仕様書 9.5 節）。該当しなければ `False` を返す。

**処理内容**

- `blockaddress(@f, %bb)`（括弧の中をカンマで 2 つに分け、`whole_name` で `@` と `%` の名前であることを確かめる）：`<blockaddress><func_name>@f</func_name><block_ref>%bb</block_ref></blockaddress>`
- `dso_local_equivalent @f` / `no_cfi @f`（キーワードの後の空白と、`whole_name` で `@` の名前）：キーワードの名前の要素の中に、`dso_local_equivalent` なら `<func_name>`、`no_cfi` なら `<name>`
- `splat (T v)`：中身を `read_type` で型と値に分け、両方あれば `<splat>` を作り、その中に `render_type(..., initializer=v)` で値を入れたコア型要素を置く。`splat` は準備としての定義である（仕様書 1.1 節）

**呼び出し元**　`fill_value`　**呼び出し先**　`el`、`read_type`、`render_type`、`whole_name`

#### 4.5.5 `fill_metadata_value(node: etree._Element, v: str, table: TypeTable) -> None`

**役割**　`metadata` 型の値（呼び出しの引数などに渡すメタデータ）を `node` の中に書く（仕様書 9.5 節「`metadata` 型の値」）。デバッグレコードの引数にも使う（仕様書 10.16 節）。

**処理内容**

- `!DIArgList(...)`：`<DIArgList>` を作り、引数ごとに `emit_typed_value(..., "arg", ...)` で `<arg>` を置く
- `!DIExpression(...)`：`emit_metadata_value` で `<DIExpression>` を置く（引数ごとの `<value>`）
- `!` で始まらず、型と値に分けられるもの（`i32 %n`）：`render_type(..., initializer=値)` で値を入れたコア型要素を置く
- それ以外（`!3`、`!"s"`、`!{...}` など）：書かれたとおりの文字列を `node` の内容とする

**呼び出し元**　`fill_value`、`emit_debug_record`　**呼び出し先**　`split_top_level`、`emit_typed_value`、`emit_metadata_value`、`read_type`、`render_type`

#### 4.5.6 `fill_value(node: etree._Element, type_text: str | None, value: str, table: TypeTable) -> None`

**役割**　値を値の位置の要素 `node` の中に書く。`type_text` はその値の型（分かっていれば）である（仕様書 9.5 節）。

**処理内容**　`value` の前後の空白を除き、空なら何もしない。`[` `{` `<` で始まるものは `empty_aggregate` に通す（空の集約定数を印字形にする）。次の順に判定する。

1. `type_text` が `metadata`：`fill_metadata_value`
1'. 値が `[` `{` `<` で始まらず、`(` も空白もタブも含まない（名前・数・キーワード・文字列）：書かれたとおりの文字列を `node` の内容として終わる。2〜4 の形はすべて括弧か空白を含むので、ここで終わる値がそれらに当たることはない（5 と同じ結果を先に出す）
2. 定数式：`emit_constexpr` が要素を作れば終わる
3. キーワードを持つ定数：`emit_special_constant` が真を返せば終わる
4. `type_text` が集約型（`is_aggregate_type`）で、値が `{` `[` `<` で始まり `}` `]` `>` で終わる：`render_type(node, type_text, initializer=値, implied=implied)` で、値を入れたコア型要素を置く。メンバーの型が定数の中で 2 回書かれる場合の型（`implied`）は、改行でつないで `node` の `IMPLIED_ATTR` に入れる
5. それ以外：書かれたとおりの文字列を `node` の内容とする（`zeroinitializer`、`undef`、`c"..."`、`%x`、`@g` など）

4 の条件のため、型が分からない位置（`fill_value(..., None, ...)`）では集約定数は分解されず文字列になる。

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

**呼び出し元**　`emit_value`、`render_type`（`alloca` の要素数）、`_attach_initializer`　**呼び出し先**　`empty_aggregate`、`fill_metadata_value`、`emit_constexpr`、`emit_special_constant`、`is_aggregate_type`、`render_type`

#### 4.5.7 `emit_value(parent, tag, type_text, value, table) -> etree._Element`

シグネチャ：`emit_value(parent: etree._Element, tag: str, type_text: str | None, value: str, table: TypeTable) -> etree._Element`

**役割**　`parent` に `sanitize_tag(tag)` の要素を加え、値を入れて返す。値の位置の要素を作るときの共通の入口である。値が名前・数・語の 1 つ（`[` `{` `<` で始まらず、`(` も空白も含まない。`fill_value` の最初の場合）で型が `metadata` でなければ、そのテキストをそのまま内容にする。それ以外は `fill_value` に任せる。

**呼び出し元**　30 の関数（`emit_typed_value`、`_pointer_node`、`typed_value`、`pointer_node` など字句の読み取りの関数、命令の変換関数の多く、`emit_signature`、`emit_uselistorder`、`emit_mdtuple_elem`、`emit_global`）　**呼び出し先**　`sanitize_tag`、`fill_value`

#### 4.5.8 `_is_nested_array(items: list[str], table: TypeTable) -> bool`

**役割**　配列定数の要素のいずれかが、それ自体配列型であるかを返す。

**処理内容**　各要素の先頭の型を `read_type` で読み、`table.dimension_steps` で次元が 1 つ以上あれば真。

**呼び出し元**　`_fill_value_info`　**呼び出し先**　`read_type`、`TypeTable.dimension_steps`

#### 4.5.9 `_fill_value_info(node, text, table, implied=None) -> None`

シグネチャ：`_fill_value_info(node: etree._Element, text: str, table: TypeTable, implied: list[str] | None = None) -> None`

**役割**　配列定数 `[ ... ]` を、`<value_info>` 要素 `node` の中に次元ごとに分解して書く（仕様書 11.1 節の手順）。

**処理内容**　外側の `[ ]` を除いて `split_top_level` で要素に分ける。

- 要素が配列でない（最内の段）：要素ごとに、要素の型で `render_type(node, 型, initializer=値, implied=implied)` を呼び、値を入れたコア型要素（`<var>`、`<structure>` など）を `node` の直下に並べる
- 要素が配列である（外側の段）：要素ごとに、`emit_len_info` で要素の型の次元の `<len_info>` を、`_element_type` で要素型の `<type>` を加える。値の部分が `[ ... ]` なら `<value_info>` を作って再帰的に呼び、そうでなければ（`zeroinitializer`、`c"..."` など）`<value>` に書かれたとおり入れる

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

**呼び出し元**　`emit_value_info`、自分自身（再帰）　**呼び出し先**　`split_top_level`、`_is_nested_array`、`read_type`、`render_type`、`emit_len_info`、`TypeTable.dimension_steps`、`_element_type`、`el`

#### 4.5.10 `emit_value_info(parent, text, table, implied=None) -> etree._Element`

シグネチャ：`emit_value_info(parent: etree._Element, text: str, table: TypeTable, implied: list[str] | None = None) -> etree._Element`

**役割**　`parent` に `<value_info>` を加え、`_fill_value_info` で配列定数を分解して返す。docstring は「繰り返しで剥がす」とするが、実際の入れ子は `_fill_value_info` の再帰による。

**呼び出し元**　`_attach_initializer`　**呼び出し先**　`_fill_value_info`

#### 4.5.11 `emit_typed_value(parent, tag, text, table) -> etree._Element`

シグネチャ：`emit_typed_value(parent: etree._Element, tag: str, text: str, table: TypeTable) -> etree._Element`

**役割**　型付きの値 `型 [属性...] 値` を `<tag><type>..</type><value>..</value>[属性...]</tag>` にする。呼び出しの引数、`getelementptr` の添字、operand bundle の引数など、型と値の組を書く位置で使う（仕様書 6.4 節、10.7 節）。

**処理内容**　`read_type` で型を読み、残りを `strip_param_attributes` で属性と値に分ける。型があれば `describe_type` で `<type>` を加え、`emit_value` で `<value>` を加え（型を値の型として渡す）、最後に `emit_param_attrs` で属性を加える。値が空なら `text` 全体を値とする。要素の順が IR の順（型 → 属性 → 値）と異なり `<type>` `<value>` 属性の順になるのは仕様書 2.5 節の例外である。

**呼び出し元**　`fill_metadata_value`、`_emit_gep`、`_emit_bundles`、`_emit_aggregate`　**呼び出し先**　`sanitize_tag`、`read_type`、`strip_param_attributes`、`describe_type`、`emit_value`、`emit_param_attrs`

---

### 4.6 instruction parsing

この区切りには `cut_attr_groups(text)`（末尾の `#N` の並びを切り離して `(前のテキスト, グループの一覧)` を返す。`emit_global` が使う）だけが置かれている。命令の変換は字句の構文解析器（4.10 節）が行う。

### 4.7 residual check: surface source text the converter did not consume

この区切りには、残余の検査（4.7.1〜4.7.12）に続いて、定数式の変換が使う `Instruction` と最適化フラグの関数、および定数式の演算子ごとの変換関数（小見出し `# -- constant-expression operators` の下。`emit_constexpr`（4.5.3）が呼ぶ）が置かれている。命令そのものは字句の構文解析器（4.10 節）が変換する。

#### 4.7.1 `coverage_tokens(text: str | None) -> list[str]`

**役割**　残余の検査のトークンに分ける。文字列リテラル（`"` の組）、`%` `@` `!` `#` で始まる名前、名前の文字の連続を取り出す（文字列の外は `_coverage_words`：名前の文字と接頭辞以外を空白にする表 `_COVERAGE_TO_SPACE` で `translate` して `split` し、各部分を接頭辞ごとに切る。名前の無い接頭辞は落とす）。`_piece_tokens(piece)` は同じ結果を辞書 `_PIECE_TOKENS` に記憶して返すもので、`_fully_covered` が断片（要素名・型名・語など、同じものが何千回も来る）に使う。記憶するのは 24 文字以下の断片で、20,000 件までである。

**呼び出し元**　`_clean_span`、`_fully_covered`、`unconsumed_spans`、`_piece_tokens`　**呼び出し先**　`_coverage_words`

#### 4.7.2 `_is_word_char(c: str) -> bool`

**役割**　1 文字が名前の文字（`[-A-Za-z0-9_.$]`）かを返す。

**呼び出し元**　`_consume`　**呼び出し先**　なし

#### 4.7.3 `_consume(source, consumed, piece, in_string=None, starts=None) -> bool`

シグネチャ：`_consume(source: str, consumed: list[bool], piece: str, in_string: list[bool] | None = None, starts: dict | None = None) -> bool`

**役割**　`source` の中の `piece` の出現のうち、まだ消費されていない最も左のものを消費済みにする（仕様書 18.3 節の手順 2、3）。

**処理内容**　`piece` が空なら `False`。`source.find` で出現を順に調べ、次の条件をすべて満たす最初の出現の範囲を `consumed` で真にして `True` を返す。

- `in_string` が与えられていれば、出現が文字列リテラルの中に掛からない
- 左の境界：出現の前の文字が名前の文字か `%` `@` `^` `$` であり、かつ `piece` の先頭が名前の文字である、ということが無い（`%4` の中の `4` に一致しない）
- 右の境界：出現の後の文字と `piece` の末尾がどちらも名前の文字、ということが無い（`@foo_i32_bar` の中の `i32` に一致しない）
- 範囲の中に消費済みの文字が無い

見つからなければ `False` を返す。1 回の呼び出しで 1 つの出現だけを消費するので、同じ語が入力に 2 回あって出力に 1 回しか無ければ 1 つが残る。

`starts` には、`piece` と `in_string` の有無の組ごとに、次に探し始める位置を記録する（成功すればその出現の先頭の 1 つ後の位置、見つからなければ `source` の長さ）。`source` は変わらず、`consumed` は真になる一方なので、一度条件を満たさなかった出現は後でも満たさない。そのため、記録した位置から探しても先頭から探した場合と結果は同じである。記録が無いと、`i8, i8, ...` のように同じ字句が多数並ぶ長い行で、呼び出しのたびに消費済みの出現を先頭からたどり直し、時間が行の長さの 2 乗に比例する（`llvm/test` の `CodeGen/SystemZ/Large/branch-01.ll` では記録が無いと 3 分 36 秒、記録があれば 6 秒）。

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　`_is_word_char`

#### 4.7.4 `_emitted_pieces(node: etree._Element) -> list[str]`

**役割**　部分木 `node` に変換器が書いたものを、残余の検査で消費に使う文字列の並びとして集める（仕様書 18.3 節の手順 1）。

**処理内容**　`node.iter()` の各要素について次を集める（XML 属性の無い要素では属性の走査を省く）。`<unparsed>`、`<comment>`、`<Function_Attrs>` の要素自身と、コメントのノード（タグが文字列でないもの）は飛ばす（`<Function_Attrs>` は `; Function Attrs:` のコメントを持つため、`<comment>` はコメントであるため）。飛ばすのは要素自身だけで、子孫は `iter()` によって個別に調べられる。

- 要素名
- `<vararg>` なら `...`、`<target_ext>` なら `target`
- `<target_ext>` の子の `<name>`、`QUOTED_TEXT_TAGS` の要素、`QUOTED_CHILD_PARENTS`（`<string_attr>`）の子は、内容を `"` で囲んだもの
- それ以外で内容があれば、前後の空白を除いた内容
- XML 属性：`IMPLIED_ATTR` は値を改行で分けたもの、`BOOLEAN_ATTRS`（`vscale` `dynamic`）で値が `true` なら属性名、それ以外は空でない値（`<len type="i32">` の `i32` など）

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　なし

#### 4.7.5 `_clean_span(text: str) -> tuple[int, int]`

**役割**　消費されなかった範囲 `text` の両端から、消費済みの構文の端の残り（区切り記号、空の括弧、対応の取れない括弧、構造語）を落とし、残る部分の位置 `(lo, hi)` を返す（仕様書 18.3 節の手順 4、5）。`text[lo:hi]` は `text` をそのまま切り出したもので、落とすのは両端だけである。

**処理内容**　`lo = 0`、`hi = len(text)` から始め、入れ子の関数 `strip(chars)` で `text[lo:hi]` の両端から `chars`（`None` なら空白）を落とした分だけ `lo` と `hi` を動かす。まず空白を落とし、`(lo, hi)` が変わらなくなるまで次を繰り返す。

1. 空白、`SEPARATORS`（`,=:*`）、空白の順に両端から落とす
2. 先頭が同じ種類の空の括弧の組（`()`、`[ ]`、`{}`、`<>` など。間の空白は問わない）なら落とす
3. 先頭が閉じ括弧なら 1 文字落とす。末尾が開き括弧なら 1 文字落とす
4. 先頭が開き括弧で、その種類の開き括弧の数が閉じ括弧の数より多ければ 1 文字落とす。末尾が閉じ括弧で、その種類の閉じ括弧の数が開き括弧の数より多ければ 1 文字落とす
5. 先頭の語（名前の文字の連続）が `STRUCTURAL_TOKENS`（`x` `to` `label` `type` `attributes` `...`）なら、続く空白ごと落とす。末尾の語が `STRUCTURAL_TOKENS` なら落とす

最後に、`text[lo:hi]` の `coverage_tokens` のトークンのうち `STRUCTURAL_TOKENS` に無いものがあれば `(lo, hi)` を、無ければ空の範囲 `(lo, lo)` を返す。

対応の取れた括弧は落とさないので、`{ argmemonly }` のように括弧ごと消費されずに残った場合は括弧が残る（本書 1.2 節の例）。

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　`coverage_tokens`、`_skip_ws`、`word_at`

#### 4.7.6 `_fully_covered(pieces, source, table, implied) -> bool`

シグネチャ：`_fully_covered(pieces: list[str], source: str, table: TypeTable | None, implied: list[str] | None) -> bool`

**役割**　残余の検査の速い道。`source` の意味のあるトークンがすべて、出力した部分木の断片 `pieces`（`_emitted_pieces` の結果）・`implied`・`table.defs` の型名のどれかで説明できるとき真を返す。真なら `unconsumed_spans` は何も残らないと分かるので、文字ごとに消費する処理（4.7.7 の手順 1〜6）を飛ばす。偽は「残りがあるかもしれない」というだけで、その判定は `unconsumed_spans` が行う（十分条件であり、必要条件ではない）。変換した文の大半は残りが無いので、この道で済む。

**処理内容**

1. `pieces` と `implied` の各文字列を `coverage_tokens` でトークンに分け、トークンごとの個数を数える（使える断片の多重集合）
2. `source` の `coverage_tokens` のトークンを順に見る。`STRUCTURAL_TOKENS` の語と `table.defs` の型名は飛ばす
3. それ以外のトークンは、トークンそのもの（大半はここで見つかる）、`"` で囲んだもの、先頭と末尾の `"` を `removeprefix('"')`・`removesuffix('"')` で除いたもの、先頭の `!` か `#` を `removeprefix` で除いたもの、の順に多重集合から探し、見つかれば 1 つ減らす。4 つとも無ければ偽を返す。引用符の有無を問わないのと、`!` `#` を除くのは、`_consume`（4.7.3）がトークンの先頭で断片を対応付けるときの扱い（`!DIExpression` のうち `DIExpression` を消費する。`!` と `#` は名前の文字ではないため）に合わせるためである
4. すべて見つかれば真を返す

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　`coverage_tokens`、`_piece_tokens`

#### 4.7.7 `unconsumed_spans(node, source, table=None, implied=None, known=None) -> list[tuple[int, int]]`

シグネチャ：`unconsumed_spans(node: etree._Element, source: str, table: TypeTable | None = None, implied: list[str] | None = None, known: list[str] | None = None) -> list[tuple[int, int]]`

**役割**　`source` のうち、部分木 `node` のどこにも対応しない連続した範囲の位置 `(開始, 終了)` を、`source` の中の順に返す（仕様書 18.3 節）。

**処理内容**

0. `known` が渡されていればそれを、無ければ `_emitted_pieces` の結果を `pieces` に取り、`_fully_covered(pieces, source, table, implied)` が真なら、空のリストを返す（4.7.6 節）。真でなければ、`known` が渡されていた場合も `_emitted_pieces` の結果を `pieces` に取り直す（残りの判定は部分木そのものに対して行う）
1. `consumed` を `source` と同じ長さの偽の並びで用意し、`_consume` に渡す `starts` を空の辞書で用意する
2. `table` があれば、`table.defs` の型名を長いものから、`_consume` が成功する限り繰り返し消費する（すべての出現を消費する）
3. `implied` の各文字列を消費する。失敗すれば（一部が 2 で消費済みの場合など）、`coverage_tokens` でトークンに分けて 1 つずつ消費する
4. `_mask_strings` で文字列の中の位置 `in_string` を求める
5. `pieces` の文字列を長いものから順に処理する
    - 要素名であって、どの要素の内容にも現れない文字列：文字列リテラルの外でだけ消費する（`<value>` という要素名が `"value"` の中の語を消費しないように）
    - それ以外：まず `"文字列"` として消費を試み、次に文字列そのもの、最後にトークンごと（トークンが失敗すれば、`removeprefix('"')` と `removesuffix('"')` で先頭と末尾の `"` を 1 つずつ除いたもの）に消費する
6. 消費されなかった文字の連続した範囲 `source[i:j]` ごとに `_clean_span` を通し、空でない範囲を `source` の中の位置 `(i + lo, i + hi)` に直して返す

**呼び出し元**　`report_unparsed`、`irml_parse_module`（`define` のヘッダ）　**呼び出し先**　`_emitted_pieces`、`_fully_covered`、`_consume`、`coverage_tokens`、`_mask_strings`、`_clean_span`

#### 4.7.8 `_mask_strings(code: str) -> str`

**役割**　文字列リテラルの中身を空白に置き換えた、同じ長さの文字列を返す。引用符は残す。

**処理内容**　`"` が無ければ `code` をそのまま返す。あれば `find` と `skip_string` で文字列の範囲を順に求め、文字列と同じ長さの `"` + 空白 + `"` に置き換える（長さ 1 の閉じていない `"` は `"` のまま。閉じていない文字列は最後の文字が `"` に置き換わる）。結果は元と同じ長さなので、位置をそのまま元の文字列に当てはめられる。

**呼び出し元**　`match_bracket`、`split_top_level`、`bracket_delta`、`find_top_level_word`、`unconsumed_spans`、`typed_pointer_spans`、`split_key_value`、`emit_global`、`_bracket_depths`、`_brace_depth`、`_top_level_has`、`_split_unassigned`、`_split_global_defs`、`_closing_brace`、`normalize_spacing`、`_spacing_segments`、`_global_needs_more`、`statements`　**呼び出し先**　`skip_string`

#### 4.7.9 `typed_pointer_spans(source: str) -> list[tuple[int, int]]`

**役割**　1 行の中の型付きポインタ（`i8*`、`%T addrspace(1)*`、`[2 x i8]*`、`void (i32)*`）の範囲を返す（仕様書 7.3 節、18.5 節）。

**処理内容**　コメントを除き、`_mask_strings` で文字列の中を消す。`*` が無ければ空のリストを返す。`*` の並びごとに、その前の `addrspace(N)`（あれば）と型の要素（`_type_element_before`：`%"..."`、`%` `@` 付きの名前か語、閉じ括弧）をさかのぼって範囲を求める（`addrspace(N)` の前に要素が無ければ、その `)` を閉じ括弧として扱う）。要素が閉じ括弧なら、後ろから対応する開き括弧までさかのぼって型全体を範囲とする。`)` の場合は関数型なので、さらに戻り値型までさかのぼる。閉じ括弧が `}` か `>` で、その型の直前が `<` なら、それを含める（パック構造体 `<{ ... }>`）。重なる範囲はまとめる。

LLVM 18.1 の IR で文字列とコメントの外に `*` が現れるのは型付きポインタだけである、という仕様書 7.3 節の判断に基づく。範囲は `irml_parse_module` のエラーの文言に使う。

**呼び出し元**　`check_typed_pointer`　**呼び出し先**　`strip_comment`、`_mask_strings`、`_type_element_before`、`word_at`

#### 4.7.10 `written_slices(source: str, spans: list[tuple[int, int]]) -> list[str]`

**役割**　`source` の中の範囲 `spans` を、整形（`normalize_spacing` と `normalize_names`、仕様書 18.6 節）の前の、入力に書かれたとおりのテキストに戻して返す（仕様書 18.2 節）。`source` は変換している文のテキストで、`_CTX` に挙げた論理的な行のコードを、コメントを除き前後の空白を除いて空白 1 つでつないだもの（またはその一部）である。整形前の行と位置の対応はモジュール変数 `_LINES`、`_WRITTEN`、`_CTX` から得る（3.6 節）。

**処理内容**

1. まず `source[a:b]`（整形後のテキスト）のリストを作る。`spans` が空か、`_CTX` のどの行も `_WRITTEN` に無ければ、それを返す
2. `_CTX` の行の番号 `k` ごとに次を行う。`k` が `_LINES` に無ければ 1 のリストを返す
    - `_LINES[k]` を `strip_comment` でコードとコメントに分け、コードの前後の空白を除いた範囲 `[s, e)` を求める（コードが空白だけなら `s = e = 0`）
    - `_WRITTEN[k]` があれば `(整形前の行, lo, hi)` を使う。無ければ整形前の行を `_LINES[k]` とし、位置はそのまま対応させる
    - 整形前の行の中の範囲を `base = hi[s]`、`end = lo[e]` とする。`end < base` なら 1 のリストを返す
    - 2 つ目以降の行の前には、整形後と整形前の両方に空白 1 つを挟む。整形後の各位置について、整形前のつないだテキストの中の位置の最小（`lo_map`）と最大（`hi_map`）を、`[base, end]` に収めて記録する
3. 整形後の行をつないだテキストの中で `source` を `find` で探す。見つからなければ 1 のリストを返す
4. 各範囲 `(a, b)` について、整形前のテキストの `hi_map[at + a]` から `lo_map[at + b]` までを切り出す（`at` は 3 で見つけた位置）。開始が終了より前でなければ、整形後のテキストのままにする

範囲の始まりに最大の位置、終わりに最小の位置を使うので、整形で除いた空白が範囲の両端に掛かる場合、その空白は切り出したテキストに含まれない。`_WRITTEN` に記録が無い行（整形で変わらなかった行と、`normalize_line` が対応表を作れなかった行）は、整形後の行がそのまま整形前の行として使われる。

```llvm
declare <16x i16> @"k"() memory ( none ) "a$b"
```

この行は整形で `declare <16 x i16> @k() memory( none ) "a$b"` になる。残余の検査が見つけた範囲 `memory( none ) "a$b"` は、`<unparsed>memory ( none ) "a$b"</unparsed>` として書かれたとおりに出力される。

**呼び出し元**　`report_unparsed`、`irml_parse_module`（`define` のヘッダ）　**呼び出し先**　`strip_comment`

#### 4.7.11 `_append_unparsed(node: etree._Element, fragments: list[str]) -> None`

（作った `<unparsed>` 要素は `_UNPARSED` に加える。3.6 節）

**役割**　断片ごとに `<unparsed>` を `node` の最後に加える（仕様書 18.2 節）。1 つでも加えた場合、`<Function_Attrs>` があれば取り外して最後に付け直し、`<Function_Attrs>` を最後の子に保つ（仕様書 6.1 節）。

**呼び出し元**　`report_unparsed`、`irml_parse_module`（`define` のヘッダ）　**呼び出し先**　`el`

#### 4.7.12 `report_unparsed(node, source, table=None, implied=None, known=None) -> list[str]`

シグネチャ：`report_unparsed(node: etree._Element, source: str, table: TypeTable | None = None, implied: list[str] | None = None, known: list[str] | None = None) -> list[str]`

**役割**　`unconsumed_spans` で残った範囲を求め、`written_slices` で範囲ごとに整形前のテキスト（断片）に戻し、`_append_unparsed` で `<unparsed>` を加え、断片を返す。戻り値を使う呼び出し元は無い。`written_slices` が使う文の行の番号（`_CTX`）は、呼び出し元の側で設定されている（3.6 節）。`known` は、呼び出し元がこの文に書いた断片（`_emitted_pieces` が集めるもの）を自分で知っているときに渡すもので、`unconsumed_spans` の速い道がそれを使う（4.7.7）。今渡すのは `irml_parse_module` のメタデータの定義（`<metadata_def>` の要素名・`<name>`・`storage` の語に、`emit_metadata_value` が返す断片を足したもの）だけである。

**呼び出し元**　`emit_instruction`、`emit_debug_record`、`emit_uselistorder`、`irml_parse_module`　**呼び出し先**　`unconsumed_spans`、`written_slices`、`_append_unparsed`

#### 4.7.13 `class Instruction`

**役割**　1 つの定数式の分解結果（3.4 節）。命令の変換には使わない。

**呼び出し元（生成する箇所）**　`emit_constexpr`

#### 4.7.14 `Instruction.__init__(self) -> None`

**役割**　すべての属性を空の値（空文字列、`None`、空のリスト）で初期化する（3.4 節の表）。

#### 4.7.15 `optimization_flag_order(flags: list[str], opcode: str) -> list[str]`

**役割**　フラグのうち最適化の情報のものを、IR出力処理の出力順に並べて返す（仕様書 9.2 節）。

**処理内容**　`OPTIMIZATION_FLAGS` に含まれるものだけを集める。`fast` があるか 7 つの fast-math フラグがすべてあれば `fast` 1 つ、そうでなければ fast-math フラグを `FAST_MATH_FLAGS` の順に並べる。続けて、`getelementptr` なら `inbounds`（無ければ `nusw`）、`nuw` の順、それ以外の命令なら `nuw` `nsw` `exact` `disjoint` `inbounds` `nusw` `nneg` `samesign` の順に、あるものを並べる。

**呼び出し元**　`build_flag_nodes`　**呼び出し先**　なし

#### 4.7.16 `build_flag_nodes(flags: list[str], opcode: str) -> list[etree._Element]`

**役割**　命令のフラグの要素の並びを、IR出力処理の出力順に作る（仕様書 9.2 節）。

**処理内容**　次の順に、親を持たない要素を作る。同じ語は 1 回だけにする。

1. 呼び出しの接頭辞（`tail` など）の空要素
2. `atomic` `weak` `volatile` の空要素（書かれた順）
3. 最適化の情報のフラグがあれば、`<flag>` を作り、`optimization_flag_order` の順に空要素を入れる。書かれていたが他のフラグで表したもの（`fast` に含めた fast-math フラグ、`inbounds` があるときの `nusw`）は、`<flag>` の `IMPLIED_ATTR` に入れる
4. その他のフラグ（`inalloca`、`swifterror`、`inrange` など）の空要素（書かれた順）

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

フラグが無ければ空のリストを返す（`optimization_flag_order` を呼ばない）。

**呼び出し元**　`emit_instruction`、`emit_constexpr`　**呼び出し先**　`optimization_flag_order`、`sanitize_tag`

#### 4.7.17 定数式の演算子ごとの変換関数の共通事項

以下の `_emit_*` 関数は、どれも `(node, ins, table)` を引数とし、`emit_constexpr`（4.5.3）が作った演算子の要素 `node` に、`ins.rest` を読んで子要素を加える。戻り値は無い。フラグは呼び出し元が加え、変換関数が作った `<output>` は呼び出し元が取り除く。型の注記は無い（`node`、`ins`、`table` の型はそれぞれ `etree._Element`、`Instruction`、`TypeTable` である）。命令の変換はこれらを使わず、字句の構文解析器の `h_*`（4.10.5）が行う。

変換関数は `split_top_level(ins.rest)` でオペランドに分け、`read_type` で型と値に分け、型を `describe_type` か `render_type`、値を `emit_value` で書く。

#### 4.7.18 `_emit_binary(node, ins, table) -> None`

**役割**　二項演算を `<output>` `<type>` `<input1>` `<input2>` にする（仕様書 10.1 節）。

**処理内容**　先頭の型を `describe_type` で `<type>` にし、残りをカンマで分けて、その型を値の型として `emit_value` で `<input1>` `<input2>` にする。定数式の `add (i32 1, 2)`（2 つ目の型は `emit_constexpr` が除いたもの）にも使う。

**呼び出し元**　`emit_constexpr`　**呼び出し先**　`el`、`read_type`、`describe_type`、`split_top_level`、`emit_value`

#### 4.7.19 `_emit_cast(node, ins, table) -> None`

**役割**　キャストを `<output>` `<type>` `<input>` `<to>` にする（仕様書 10.2 節）。

**処理内容**　`find_top_level_word(ins.rest, "to")` で括弧の外の最後の `to` を探し、その前を変換元（型と値）、後を変換先の型とする。変換元の型を `describe_type`、値を `emit_value`、変換先を `<to>` の中に `describe_type` で書く。`to` が無ければ `<to>` を作らない。`emit_constexpr` では、`_HANDLERS` に無い定数式（`trunc` `bitcast` `addrspacecast` `inttoptr` `ptrtoint`）にもこの関数を使う。

**呼び出し元**　`emit_constexpr`　**呼び出し先**　`el`、`find_top_level_word`、`read_type`、`describe_type`、`emit_value`

#### 4.7.20 `_pointer_node(node, tag, text, table) -> etree._Element`

**役割**　定数式 `getelementptr` のポインタオペランド（`<input>`）を `<tag>[<addrspace>N</addrspace>]<ptr>値</ptr>` にして返す（仕様書 10.4 節「ポインタオペランドのアドレス空間」）。命令のポインタオペランド（`load` の `<input>`、`store` の `<output>`、`getelementptr` `atomicrmw` `cmpxchg` の `<input>`）は、字句の列から読む `pointer_node`・`pointer_node_to`（4.10 節）が同じ形に書く。

**処理内容**　`text` の型を読む。型がベクトル（ポインタのベクトル）なら、型は省略できないので `describe_type` で `<type>` を書く。そうでなければ型 `ptr` は書かず、型に `addrspace(N)` があれば `<addrspace>` だけを書く。残りを `strip_param_attributes` で属性と値に分け、値を `<ptr>` に書き、属性を加える。`<align>` は呼び出し元がこの要素の中に加える。

**呼び出し元**　`_emit_gep`　**呼び出し先**　`read_type`、`describe_type`、`el`、`strip_param_attributes`、`emit_value`、`emit_param_attrs`、`addrspace_in`、`vector_type`

#### 4.7.21 `_emit_gep(node, ins, table) -> None`

**役割**　`getelementptr` を `<output>`、型のコア型要素、`<input>`（ポインタ）、`<indices>` にする（仕様書 10.6 節）。定数式の `getelementptr` にも使う。

**処理内容**　最初の部分の型を `render_type`、2 つ目の部分を `_pointer_node` で `<input>` にする。3 つ目以降の部分を添字とし、`emit_typed_value` で `<index>` を作る。添字の前に `inrange` があれば、それを除いて `<index>` を作り、`<index>` の先頭に `<inrange/>` を挿入する（仕様書 9.5 節）。

**呼び出し元**　`emit_constexpr`（`_HANDLERS` 経由）　**呼び出し先**　`el`、`split_top_level`、`read_type`、`render_type`、`_pointer_node`、`emit_typed_value`

#### 4.7.22 `emit_func_type(node: etree._Element, fn_type: str, table: TypeTable) -> etree._Element`

**役割**　呼び出しの明示的な関数型 `(ptr, ...)` を `<func_type><args><arg><type>..</type></arg>...<vararg/></args></func_type>` にする（仕様書 10.7 節、7.10 節）。戻り値型は呼び出しの `<type>` にあるので含めない。

**処理内容**　外側の括弧を除いてカンマで分け、`...` は `<vararg/>`、それ以外は `<arg>` の中に `describe_type` で型を書く。

**呼び出し元**　`h_call`　**呼び出し先**　`split_top_level`、`describe_type`

#### 4.7.23 `emit_inline_asm(node: etree._Element, callee: str) -> bool`

**役割**　呼び出し先がインラインアセンブリなら、`<func_name>` の代わりに `<inline_asm>` を作って真を返す（仕様書 10.7 節）。

**処理内容**　`inline_asm_parts`（`asm 語... "文字列", "文字列"`。`asm` と語の後は空白、2 つの文字列の間は `,`）が読めなければ偽。読めれば `<inline_asm>` を作って `IMPLIED_ATTR` に `asm` を入れ、語のうち `INLINE_ASM_FLAGS` にあるものを空要素にし、2 つの文字列を引用符を除いて `<asm_string>` と `<constraints>` に入れる。`INLINE_ASM_FLAGS` に無い語は要素にせず、残余の検査で報告される。`inline_asm_parts` は `asm`（と語）と最初の文字列の間に空白を要求するが、`asm"nop", ""` のように空白の無い形は `normalize_spacing`（語に密着した `"` の編集）が先に `asm "nop", ""` にしている。

**呼び出し元**　`h_call`　**呼び出し先**　`el`、`inline_asm_parts`

#### 4.7.24 `_emit_bundles(node: etree._Element, text: str, table: TypeTable) -> None`

**役割**　operand bundle の並び（`[` `]` の中）を `<bundles><bundle><tag>..</tag><args>..</args></bundle>...</bundles>` にする（仕様書 10.7 節「operand bundle」）。

**処理内容**　カンマで分けた各項目が `"tag"(...)` の形なら、`<bundle>` を作って `<tag>` に引用符を除いたタグを入れ、括弧の中の引数ごとに `emit_typed_value` で `<arg>` を作る。形が違う項目は要素にせず、残余の検査に任せる。

**呼び出し元**　`h_call`　**呼び出し先**　`split_top_level`、`el`、`emit_typed_value`

#### 4.7.25 `_emit_cmp(node, ins, table) -> None`

**役割**　`icmp` と `fcmp` を `<output>` `<cond>` `<type>` `<input1>` `<input2>` にする（仕様書 10.9 節）。定数式の比較にも使う。

**処理内容**　`rest` の最初の語を `<cond>` にし、残りの先頭の型を `<type>`、カンマで分けた値を `<input1>` `<input2>` にする。

**呼び出し元**　`emit_constexpr`（`_HANDLERS` 経由）　**呼び出し先**　`el`、`read_type`、`describe_type`、`split_top_level`、`emit_value`

#### 4.7.26 `_emit_aggregate(node, ins, table) -> None`

**役割**　定数式の `extractelement` `insertelement` `shufflevector` を変換する（仕様書 10.12 節）。命令の `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` は `h_aggregate`（4.10.5）が変換する。

**処理内容**　1 つ目の部分の型を `<type>`、値を `<input>` にする。2 つ目以降の部分は、型が読めれば `emit_typed_value` で `<operandN>`、読めなければ（`0` などの定数の添字）テキストの `<index>` にする。`N` は 2 つ目の部分を 1 とする部分の番号で、`<index>` になった部分も番号を使うため、`<operandN>` の番号は飛ぶことがある。

**呼び出し元**　`emit_constexpr`（`_HANDLERS` 経由）　**呼び出し先**　`el`、`split_top_level`、`read_type`、`describe_type`、`emit_value`、`emit_typed_value`

### 4.8 function / module level

関数の署名と本体、モジュールレベルの行（グローバル変数、メタデータ、属性グループなど）、コメントの配置、入力の行の整形、`irml_parse_module`、`main` と `_run` である。

#### 4.8.1 `_unquote(text: str) -> str`

**役割**　前後の空白を除き、両端が `"` なら取り除いて返す。

**呼び出し元**　`emit_global`（`section` など）、`irml_parse_module`（ヘッダの値）　**呼び出し先**　なし

#### 4.8.2 `_skip_ws(t: str, i: int) -> int`

**役割**　`t[i]` から空白を飛ばした位置を返す。

**呼び出し元**　多数（`_read_constant`、`emit_signature`、`emit_attribute_group`、`emit_metadata_value`、`_starts_instruction`、`_split_assignments`、`_clean_span`、`read_type` と、3.8 節の補助関数の多く）　**呼び出し先**　なし

#### 4.8.3 `_read_constant(t: str, i: int) -> tuple[str, int]`

**役割**　型の後ろの定数を 1 つ読み、`(定数のテキスト, 次の位置)` を返す。`prefix` / `prologue` / `personality` の値に使う。

**処理内容**　空白を飛ばし、次のいずれかとして読む。

- `{` `[` `<` `(` で始まる：`match_bracket` で括弧の終わりまで
- `c"`：文字列の終わりまで
- `"`：文字列の終わりまで
- `@名前` か `%名前`（引用符で囲んだ名前を含む）：名前に使えない最初の文字の手前までを 1 つの値とする（`@f!dbg !5` は `@f` まで）
- それ以外：字句（`token_end`：空白・カンマ・括弧以外の連続）を 1 つ読み、その語によって次のように続きを読む
    - `dso_local_equivalent` か `no_cfi`：続く 1 字句（`@f`）までを含める（仕様書 9.5 節）。続く字句が無ければ語だけ
    - `CONSTEXPR_OPCODES` の語か `splat`：語と `(` の間にある英小文字の語（`getelementptr inbounds (...)` の `inbounds`、`icmp eq (...)` の `eq`）を読み飛ばす
    - そのうえで、語が `[a-z_]+` で、（空白をはさんでもよく）`(` が続けば、括弧の終わりまでを含める（`bitcast (ptr @f to ptr)`、`getelementptr inbounds (i8, ptr @g, i64 1)` などの定数式）

```llvm
define void @f() personality ptr getelementptr inbounds (i8, ptr @g, i64 1) {
```

この行の `personality` の値は `getelementptr inbounds (i8, ptr @g, i64 1)` 全体として読まれ、`<personality>` の `<value>` の中の `<getelementptr>` になる。

**呼び出し元**　`emit_signature`　**呼び出し先**　`_skip_ws`、`match_bracket`、`skip_string`、`name_end`、`token_end`、`word_at`

#### 4.8.4 `_skip_token(t: str, i: int) -> int`

**役割**　意味を解釈せずに 1 つの字句を飛ばした位置を返す。文字列なら文字列の終わり、開き括弧なら括弧の終わり、それ以外は `token_end` の 1 字句（空なら 1 文字）。

**呼び出し元**　`emit_signature`、`emit_attribute_group`（解釈できない部分を読み飛ばすため。飛ばした部分は残余の検査で報告される）　**呼び出し先**　`skip_string`、`match_bracket`、`token_end`

#### 4.8.5 `printed_calling_conv(written: str) -> str | None`

**役割**　書かれた呼び出し規約を、LLVM 18.1 の IR出力処理が出力する形にして返す（仕様書 6.3 節）。C の呼び出し規約なら `None`。

**処理内容**　`cc N` か `ccN` なら `N`、`CALLING_CONV_NUMBERS` にある名前ならその番号を求める。どちらでもない名前はそのまま返す。`read_calling_conv` が返す名前は `CCONV_KEYWORDS` の語か `ccN` / `cc N` に限られ、`CCONV_KEYWORDS` のうち `PRINTED_CALLING_CONVS` にも `CALLING_CONV_NUMBERS` にも無いのは `preserve_nonecc`（準備としての定義、仕様書 1.1 節）だけなので、実際にそのまま返るのはこの語である。番号が 0 なら `None`、`PRINTED_CALLING_CONVS` にあればその名前、無ければ `ccN` を返す。`cc 10` → `ghccc`、`cc 11` → `cc11`、`ccc` → `None`。

**呼び出し元**　`h_call`、`emit_signature`　**呼び出し先**　なし

#### 4.8.6 `_add_implied(node: etree._Element, text: str) -> None`

**役割**　`node` の `IMPLIED_ATTR` に `text` を追加する。既に値があれば改行で区切って後ろに足す（3.5 節）。

**呼び出し元**　`h_call`、`emit_signature`　**呼び出し先**　なし

#### 4.8.7 `read_calling_conv(text: str) -> tuple[str | None, str]`

**役割**　`text` の先頭の呼び出し規約を 1 つ読み、`(書かれた形, 残り)` を返す。無ければ `(None, text)`。

**処理内容**　先頭の語が `cc` で、空白と数字が続けば `cc N` として読む。語が `CCONV_KEYWORDS` にあるか `ccN`（`cc` の後が数字だけ）なら、その語を返す。返す書かれた形は `cc 10` のように空白を含むことがある。

**呼び出し元**　`emit_signature`　**呼び出し先**　`digits_after`、`keyword_at`

#### 4.8.8 `_signature_starts(t: str) -> bool`

**役割**　`t` の先頭が `[戻り値属性] 型 @名前` の形かを返す。

**処理内容**　`strip_param_attributes` で属性を除き、`read_type` で型を読み、続きが `@` の名前（`name_end`）で始まれば真。

**呼び出し元**　`emit_signature`、`_reaches_signature`　**呼び出し先**　`strip_param_attributes`、`read_type`、`_skip_ws`、`name_end`

#### 4.8.9 `_reaches_signature(t: str, limit: int = 8) -> bool`

**役割**　先頭の語を最大 `limit` 個飛ばすうちに `_signature_starts` が成り立つかを返す。

**呼び出し元**　`emit_signature`　**呼び出し先**　`_signature_starts`、`keyword_at`

#### 4.8.10 `emit_signature(node: etree._Element, header: str, table: TypeTable) -> None`

**役割**　`define` / `declare` のキーワードより後ろ（`define` は `{` を除いたヘッダ）から、`<define>` / `<declare>` の子要素を作る（仕様書 6.2〜6.4 節、12 章）。

**処理内容**　子要素は `<type>`、`<ret_attrs>`、`<func_name>`、`<args>`、修飾（書かれた順）、`<attrs>`、`<metadata>` の順になる。修飾は入れ子の関数 `modifier(name, value)` で `(名前, 値)` の組としてリスト `pending` に溜め、入れ子の関数 `flush()` が `el` で要素にして `node` に加える。`flush()` は `prefix` `prologue` `personality` の要素を作る直前と、最後（`<attrs>` の前）に呼ばれるので、修飾は書かれた順に並ぶ。

1. **先頭のメタデータ添付**：`declare !dbg !5 void @f()` のように、キーワードの直後の `!名前 !値` の組を取り出す（2 つの間の空白は無くてもよい。仕様書 6.3 節）
2. **戻り値型より前**：先頭の語について、次を繰り返す
    - 呼び出し規約（`read_calling_conv`）：`printed_calling_conv` の形が `None` でなければ `<callingconv>` の修飾にする。書かれた形と異なれば `_add_implied` で記録する
    - `LINKAGE_KEYWORDS` の語：値の無い修飾にする
    - `_signature_starts` が成り立てば、戻り値属性か戻り値型が始まったので止まる
    - その語の後ろで `_reaches_signature` が成り立てば、未知の語としてその語だけを飛ばす（要素にしないので `<unparsed>` で報告される。仕様書 6.3 節）
    - それ以外なら止まる
3. **戻り値・名前・引数**：`strip_param_attributes` で戻り値属性を、`read_type` で戻り値型を読む。`describe_type` で `<type>` を、戻り値属性があれば `<ret_attrs>` を作る。`@名前` を `<func_name>` にする。`( ... )` をカンマで分け、`...` は `<vararg/>`、それ以外は `<arg>` を作って型を `describe_type`、属性を `strip_param_attributes` と `emit_param_attrs`、名前があれば `<value>` にする（仕様書 6.4 節）。`<value>` は `emit_value` ではなく `el` で書く
4. **引数リストの後**：`{` か文字列の終わりまで、次を繰り返す
    - `#N`：属性グループ参照として溜める
    - `!`：`!名前 !値`（間の空白は無くてもよい）ならメタデータ添付として溜める。`!名前 !{...}` や `!名前 !DILocation(...)` のようにその場に書かれたノードなら、括弧の終わりまでを値とする。どちらでもなければ `_skip_token` で飛ばす
    - `"`：文字列属性は要素にせず読み飛ばす（仕様書 6.3 節）
    - `section` `partition` `gc` に文字列が続く：引用符を除いた文字列を内容とする修飾
    - `prefix` `prologue` `personality` に型と定数が続く：溜めた修飾を `flush()` で加えてから、その名前の要素を `el` で作り、中に `describe_type` で `<type>`、`emit_value` で `<value>` を置く（定数は `_read_constant` で読む）
    - `comdat`：`comdat(...)` なら括弧の中身を内容とする修飾、括弧が無ければ空の `<comdat/>`
    - `align N`：内容が `N` の修飾
    - `addrspace(N)`：内容が `N` の修飾。`addrspace (N)` のように `(` の前に空白があってもよい
    - 呼び出し規約：2 と同じ扱い
    - `FN_ATTR_KEYWORDS` か `LEGACY_FN_ATTRS` の語：直接書かれた関数属性なので、要素にせず読み飛ばす（後に `(` があれば括弧ごと）
    - `MODIFIER_KEYWORDS` の語：値の無い修飾（実際には、この位置に来るのは `unnamed_addr` などの `LINKAGE_KEYWORDS` の語である）
    - それ以外：`_skip_token` で飛ばす
5. 修飾を加え、`emit_attrs` で `<attrs>`、`emit_metadata` で `<metadata>` を加える

要素にせずに飛ばした部分は、呼び出し元のヘッダの残余の検査（`define`。2.5 節）や `report_unparsed`（`declare`）が `<unparsed>` として報告する。

```llvm
define dso_local newcc_2030 noundef i32 @d() {
```

この行では、`dso_local` が修飾、`newcc_2030` は 2 の未知の語、`noundef` は戻り値属性になり、`newcc_2030` だけが `<unparsed>` になる（未知の呼び出し規約。仕様書 6.3 節）。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`read_calling_conv`、`printed_calling_conv`、`_add_implied`、`_skip_ws`、`_signature_starts`、`_reaches_signature`、`strip_param_attributes`、`read_type`、`describe_type`、`emit_param_attrs`、`el`、`split_top_level`、`match_bracket`、`skip_string`、`_skip_token`、`_read_constant`、`emit_value`、`emit_attrs`、`emit_metadata`、`digits_after`、`keyword_at`、`md_node_opens`、`md_pair_at`、`name_end`、`string_attr_at`、`word_at`

#### 4.8.11 `emit_debug_record(body_el: etree._Element, code: str, table: TypeTable) -> etree._Element`

**役割**　デバッグレコード `#dbg_value(...)` などを、`#` を除いた名前の要素にする（仕様書 10.16 節）。準備としての定義である。

**処理内容**　`debug_record_kind` で名前を読み、括弧の中をカンマで分けて、引数ごとに `<value>` を作り `fill_metadata_value` で中身を書く。引数の位置に役割は付けない。最後に `report_unparsed` で検査する。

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

**呼び出し元**　`FunctionBody`　**呼び出し先**　`sanitize_tag`、`match_bracket`、`split_top_level`、`fill_metadata_value`、`report_unparsed`、`debug_record_kind`

#### 4.8.12 `emit_uselistorder(parent: etree._Element, code: str, table: TypeTable) -> etree._Element`

**役割**　`uselistorder 型 値, { 番号, ... }` と `uselistorder_bb @f, %bb, { 番号, ... }` を要素にする（仕様書 6.5 節）。

**処理内容**　`uselistorder_parts` でキーワードと残りに分け（キーワードの後は空白か、空白無しの `@` `%`。`uselistorder_bb@f` も読む）、キーワードを要素名とする。残りをカンマで分け、最後の部分を `{ ... }` の番号の並び、それより前をオペランドとする。`uselistorder_bb` ではオペランドを `<func_name>` と `<block_ref>` に、`uselistorder` では型を `describe_type`、値を `emit_value` で `<value>` にする。番号を `<indices>` の中の `<index>` に並べ、`report_unparsed` で検査する。

**呼び出し元**　`FunctionBody`（関数内）、`irml_parse_module`（モジュールレベル）　**呼び出し先**　`split_top_level`、`el`、`read_type`、`describe_type`、`emit_value`、`report_unparsed`、`uselistorder_parts`

#### 4.8.13 `comment_element(item) -> etree._Element`

**役割**　親を持たない `<comment>` 要素を作る（仕様書 3.1 節）。

**処理内容**　`item` が文字列なら、それ（`;` の後ろのテキスト、空白を含めて書かれたとおり）を内容とする。`(テキスト, 行の名前)` の組なら、テキストを内容とし、`line` 属性に行の名前（`source_filename`、`target_triple` など）を入れる。

**呼び出し元**　`attach_comments`、`lead_comments`、`place_comments`、`irml_parse_module`　**呼び出し先**　なし

#### 4.8.14 `attach_comments(node, texts, after=None) -> None`

シグネチャ：`attach_comments(node: etree._Element, texts: list[str], after: etree._Element | None = None) -> None`

**役割**　行の末尾のコメントを置く（仕様書 3.1 節「行の末尾のコメントの位置」）。

**処理内容**　`after` が無ければ `node` の最後に順に加える。`after` があれば、その直後に、入力の順になるよう逆順に `addnext` で挿入する。

**呼び出し元**　`place_comments`、`irml_parse_module`（`}` の行のコメント）　**呼び出し先**　`comment_element`

#### 4.8.15 `header_comments(attribute: str, texts: list[str]) -> list[tuple]`

**役割**　`<header>` の属性になる行のコメントに、その属性名を組にして返す（`[(テキスト, 属性名), ...]`）。`comment_element` がこれを `line` 属性にする（仕様書 3.1 節）。配置は呼び出し元の `place_comments` が行う。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　なし

#### 4.8.16 `lead_comments(node: etree._Element, texts: list[str]) -> None`

**役割**　複数行にまたがる命令の途中のコメントだけの行を、命令の要素の最初の子の前に、入力の順で置く（仕様書 3.1 節）。

**呼び出し元**　`FunctionBody`　**呼び出し先**　`comment_element`

#### 4.8.17 `place_comments(node, before, inside, after=None) -> None`

シグネチャ：`place_comments(node: etree._Element, before: list[str], inside: list[str], after: etree._Element | None = None) -> None`

**役割**　1 つの行（または文）に対応するコメントをまとめて置く。

**処理内容**　`before`（前のコメントだけの行）を `node` の直前に兄弟として、入力の順に `addprevious` で置く。`inside`（行の末尾のコメント）を `attach_comments(node, inside, after)` で置く。

`<header>` に対して呼ばれた場合、`before` のコメントは `<header>` の直前、すなわちルートの先頭寄りに置かれる。`<header>` は最初に作られるので、ヘッダの行がファイルの途中にあっても、その前のコメントだけの行は `<header>` の直前に移る。

**呼び出し元**　`FunctionBody`、`irml_parse_module`　**呼び出し先**　`comment_element`、`attach_comments`

#### 4.8.18 `class FunctionBody`

シグネチャ：`FunctionBody(define_el: etree._Element, table: TypeTable)`、`line(index: int, code: str, comment: str, has_comment: bool) -> None`、`finish() -> list[str]`

**役割**　関数の本体の行（`{` と `}` の間）を、`irml_parse_module` が読んだそばから 1 行ずつ受け取り、`<block>` と命令の要素を作って `define_el` の直下に加える（仕様書 8 章）。本体の行をまとめて持つことはしない。`finish` は、最後の命令を確定し、最後の命令と `}` の間のコメントだけの行を返す。

`line` の `index` は、その行の論理的な行の番号である。残余の検査で `<unparsed>` に整形前のテキストを入れる（`written_slices`）ため、命令ごとに `_CTX` に入れる。`code` はコメントを除いて前後の空白を除いた行、`comment` はその後ろのコメント、`has_comment` はコメントがあったか（空のコメント `;` も数える）で、`irml_parse_module` が `strip_comment` で分けたものをそのまま渡す（同じ行を 2 度分けない）。

**処理内容**

**名前の無い値の番号**　`counter["next"]` に次の番号を持つ。生成時に `<args>` の各 `<arg>` を見て、`<value>` が無ければ `%番号` の `<value>` を加え（`IMPLIED_ATTR` に空文字列を入れる）、番号を進める。`<value>` が `%N` なら次の番号を `N + 1` にする（仕様書 6.4 節）。

**メソッド**

- `note_number(name)`：`name` が `N` か `%N` なら、`removeprefix("%")` で `%` を除いて数にし、次の番号を `N + 1` にする
- `open_block(name)`：`<block>`、`<label>`（`name` があれば `<name>`）、`<body>` を作り、`self.body` を新しい `<body>` にし、`self.terminated` を偽にする。`note_number(name)` を呼ぶ。`<block>` を返す
- `flush()`：溜めた行（`pending_code` など）を 1 つの命令として処理する。空でないコードを空白 1 つでつないで前後の空白を除く。`_CTX` を溜めた行の番号（`pending_index`）にし、溜めた内容を空に戻す。コードが空なら何もしない。`<body>` がまだ無ければ（ラベルの無い entry ブロック）、番号を 1 つ進めてから名前の無いブロックを開く。直前が終端命令なら（`self.terminated`）、次の番号を名前とするブロックを開く（仕様書 8 章）。デバッグレコードなら `emit_debug_record`、それ以外は `emit_instruction`（4.10.6）で要素にし（結果の名前が無く値を作る命令には `%番号` が付く。仕様書 9.1 節）、返された結果の名前で `note_number` の番号を進める。opcode が `TERMINATOR_OPCODES` にあれば `self.terminated` を真にする。`place_comments`（前のコメントだけの行と行の末尾のコメント）と `lead_comments`（途中のコメントだけの行）を呼び、最後に `forget_lines` でこの命令までの行を `_LINES` から捨てる

**`line` の処理**

1. コードが空でコメントがあれば、`carry` に溜める。古い形式の `; <label>:N` もただのコメントである
2. `uselistorder` の行：`flush()` の後、`self.uselistorder` を真にし、`_CTX` をこの行の番号だけにし、`define_el` の直下の `<uselistorders>`（無ければ作る）に `emit_uselistorder` で加え、コメントを置く
3. ラベルの行（`:` で終わり、その前が `is_label_name`）：`flush()` の後、開いているブロックが終端命令で終わっていなければ（`self.body` があり `self.terminated` が偽）`IRMLError`（`expected instruction opcode`）を送出し、そうでなければ `open_block` でブロックを開き、ラベルの行の末尾のコメントを `<label>` の直後に、前のコメントだけの行を `<block>` の直前に置く
4. 溜めている命令があり、その括弧が閉じていない（`bracket_delta` の和が 0 でない）か、この行が新しい命令を始めない（`_starts_instruction` が偽）場合：継続行として溜める（行の番号は `pending_index` に加える）。この行の前のコメントだけの行は `pending_mid` に、末尾のコメントは `pending_comments` に加える。`switch` の表の行、`invoke` の `to label ...` の行、`landingpad` の句の行がこれに当たる
5. それ以外：`flush()` の後、この行（と行の番号）を新しい命令として溜め始める。`carry` を `pending_before` にする

`finish()` は `flush()` を呼び、ブロックが 1 つも無ければ `IRMLError`（`function body requires at least one basic block`）を、最後のブロックが終端命令で終わっていなければ `IRMLError`（`expected instruction opcode`）を送出する。`carry` に残ったコメントだけの行を返す。

**関数の構文の検査**（仕様書 8 章、18.5 節）　`self.uselistorder` は、関数内の `uselistorder` を読んだ後に真になる。真になった後に命令（`flush` の中）かラベルが来れば `IRMLError`（`expected uselistorder directive`）を送出する。これらは LLVM 18.1.3 の `LLParser::parseFunctionBody` と `parseBasicBlock` と同じ条件である。

行ごとの判定は、当てはまりうる行だけで行う：`uselistorder` は `u` で始まる行、ラベルは `:` で終わる行、デバッグレコードは `#` で始まる行。コメントの配置（`place_comments`、`lead_comments`）はコメントがあるときだけ呼ぶ。

`_starts_instruction(code)` は、行が新しい命令を始めるかを返すモジュール関数である：`%x =` か `N =` で始まる（`%` か数字で始まる行について、最初の `=` の前が `is_local_name` か `is_digit`。名前が `%"..."` のときは `name_end` の後の `=`）、デバッグレコード（`debug_record_kind`）、`KNOWN_OPCODES` の語で始まる（先頭の識別子を `str.lstrip` で切り出す。直後がカンマでもよい）のいずれかなら真。

**呼び出し元**　`irml_parse_module`（生成、`line`、`finish`）　**呼び出し先**　`el`、`emit_uselistorder`、`place_comments`、`bracket_delta`、`_starts_instruction`、`emit_debug_record`、`emit_instruction`、`lead_comments`、`forget_lines`、`IRMLError`、`uselistorder_parts`、`is_label_name`、`debug_record_kind`

#### 4.8.19 `split_key_value(text: str) -> tuple[str | None, str]`

**役割**　`key: value` を括弧と文字列の外の最初の `:` で分ける。`:` が無ければ `(None, text)`。

**処理内容**　`:` が無ければ走査しない。あれば、文字列の中を消したテキストの上で `_top_level` が返す最初の深さ 0 の `:` で分ける。

**呼び出し元**　`emit_metadata_value`（特殊ノードのフィールド）　**呼び出し先**　`_mask_strings`、`_top_level`

#### 4.8.20 `emit_mdtuple_elem(mdtuple: etree._Element, entry: str, table: TypeTable) -> etree._Element`

**役割**　`!{ ... }` の 1 つの要素を `<elem>` にする（仕様書 14.2 節）。

**処理内容**　`!DIExpression(...)` なら `emit_metadata_value` で中に `<DIExpression>` を置く。`!` で始まらず `null` でもなく、型と値に分けられるもの（`i32 7`）なら、`describe_type` で `<type>`、`emit_value` で `<value>` を置く。それ以外（`!N`、`!"s"`、`null`、その場に書かれた `!{...}`）は書かれたとおりの文字列を内容とする。

**呼び出し元**　`emit_metadata_value`、`metadata_def`　**呼び出し先**　`emit_metadata_value`、`read_type`、`describe_type`、`emit_value`

#### 4.8.21 `emit_metadata_value(node, value, table=None) -> list[str] | None`

シグネチャ：`emit_metadata_value(node: etree._Element, value: str, table: TypeTable | None = None) -> list[str] | None`

**役割**　`!N = ...` の右辺（`storage` のキーワードを除いたもの）を書く（仕様書 14.2 節）。`metadata` 型の値の `!DIExpression(...)` にも使う（仕様書 9.5 節）。

**処理内容**

- `!{ ... }`：`<mdtuple>` を作り、要素ごとに `emit_mdtuple_elem` で `<elem>` を加える。`table` が無ければ空の `TypeTable` を使う
- `!名前( ... )`：`名前` を要素名とする要素を作り、括弧の中をカンマで分ける。各項目を `split_key_value` で分け、キーがあればキーを要素名、値を内容とする要素、無ければ `<value>` にする。値は分解しない（仕様書 23 章の 1）
- それ以外（`!7`、`!"..."`）：`<value>` に書かれたとおり入れる

戻り値は、書いた要素名と内容の並び（`_emitted_pieces` が集める形）で、`irml_parse_module` が残余の検査の速い道に渡す（4.7.12 の `known`）。`<mdtuple>` の場合は、要素を他の関数が作るので `None` を返す。

**呼び出し元**　`fill_metadata_value`、`emit_mdtuple_elem`、`irml_parse_module`　**呼び出し先**　`TypeTable`、`emit_mdtuple_elem`、`match_bracket`、`sanitize_tag`、`split_top_level`、`split_key_value`、`el`、`_skip_ws`、`ident_at`

#### 4.8.22 `emit_type_definition(root: etree._Element, name: str, definition: str, table: TypeTable) -> None`

**役割**　型定義 `%名前 = type ...` を `<ident_struct>` か `<ident_packed_struct>` にしてルートに加える（仕様書 5 章）。

**処理内容**　まず `TypeTable.add` で型名と右辺を登録する（定義より前のこの型名の参照の付け替えと、預けられた検査の実行はそこで行われる。2.3 節）。右辺が `opaque` でも構造体（`struct_fields` が `None` でない）でもなければ `IRMLError` を送出する（仕様書 5.4 節）。`<{ ... }>` なら `<ident_packed_struct>`、それ以外は `<ident_struct>` を作り、`<name>` に型名を入れる。`opaque` なら `<opaque/>` を加えて終わる。構造体なら `<members>` を作り、フィールドごとに `render_type` でコア型要素を置く（仕様書 5.1 節、5.2 節）。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`TypeTable.add`、`struct_fields`、`IRMLError`、`el`、`render_type`

#### 4.8.23 `render_value_type(parent: etree._Element, type_text: str, table: TypeTable) -> etree._Element`

**役割**　`alias` と `ifunc` の値の型を 1 つの要素として加える（仕様書 11 章「`alias` と `ifunc` の値の型」）。型を取る属性の関数型にも使う（仕様書 6.4 節）。

**処理内容**　`read_type` で読んだ型の後ろが `( ... )` だけなら関数型として、`<function>` を作り、戻り値型を `describe_type` で `<type>`、引数を `<args>` の中の `<arg>`（型は `describe_type`）と `<vararg/>` にする。それ以外は `render_type` でコア型要素にする。

**呼び出し元**　`attr_element`、`emit_global`　**呼び出し先**　`read_type`、`match_bracket`、`describe_type`、`split_top_level`、`render_type`

#### 4.8.24 `emit_global(parent: etree._Element, line: str, table: TypeTable) -> list[str]`

**役割**　グローバル変数・`alias`・`ifunc` の行を `<global>` にして `parent`（`<globals>`）に加え、残余の検査に渡す `implied` のリストを返す（仕様書 11 章）。

**処理内容**

1. `@名前 =` の名前を `<name>` にする
2. **`global` などより前の修飾**：語が `global` `constant` `alias` `ifunc` なら、それを種類として止まる。`addrspace` か `LINKAGE_KEYWORDS` の語なら修飾として溜める。`addrspace` と `thread_local` に限り、後ろに `(...)` があれば（`(` の前の空白は問わない）中身を値とする（`thread_local(initialexec)`、`addrspace ( 1 )`）。それ以外の語は、その後ろ（文字列の中を除く）に `global` `constant` `alias` `ifunc` の語が 1 つの字句として（`has_keyword`）あれば、未知の語として要素にせずに飛ばす（`<unparsed>` で報告される、仕様書 18 章）。無ければ止まる。`<kind>` に種類を入れる
3. **末尾の `#N`**：`cut_attr_groups` で取り除いて属性グループ参照として溜める。その後、末尾がカンマなら `removesuffix(",")` でカンマを 1 つだけ除く
4. **末尾の文字列属性**：`string_attr_tail` で末尾の `"k"="v"` を繰り返し取り除く（直前が `section` などのキーワードなら値なので取り除かない）。取り除くたびに、残りの末尾のカンマを 1 つだけ除く。取り除いた文字列属性は要素にしない（仕様書 11 章）。その前に `#N` があれば、それも取り除き、同じく末尾のカンマを 1 つだけ除く
5. 残りをカンマで分ける
    - `alias` / `ifunc`：1 つ目を `render_value_type` で値の型にする。2 つ目を `<aliasee>` / `<resolver>` にし、型と値に分けられれば `<type>` と `<value>`、分けられなければ（定数式）`<value>` だけにする。3 つ目以降を後続の項目とする
    - グローバル変数：1 つ目を型と初期化子に分ける。修飾に `external` か `extern_weak` があれば宣言なので初期化子を空にする。そうでなければ、初期化子の末尾にカンマ無しで書かれた属性の語（`inline_attr_tail` が読め、語が `GLOBAL_INLINE_ATTR_WORDS` にあるもの）を繰り返し除く。`render_type(node, 型, initializer=初期化子, implied=implied)` で型と初期化子を書く。2 つ目以降を後続の項目とする
6. **後続の項目**：`align N` は `<align>`、`section` `partition` `code_model` は引用符を除いた文字列の要素（`section"x"` のように空白が無くてもよい）、`GLOBAL_SANITIZER_KEYWORDS` は空要素、`comdat(...)` / `comdat` は `<comdat>`、`!名前 値`（間の空白は無くてもよい）はメタデータ添付として溜める。それ以外は要素にしない
7. 溜めた修飾を要素にして加え、`emit_attrs` で `<attrs>`、`emit_metadata` で `<metadata>` を加える

除いた属性の語、文字列属性、要素にしなかった後続の項目、宣言の型の後の語は、出力に現れないので残余の検査で報告される。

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

呼び出し規約の語は修飾として扱わないので、`@g = fastcc global i32 0`（`llvm-as` 18.1.3 が `expected 'global' or 'constant'` のエラーにする行）では、`fastcc` が 2 の未知の語として飛ばされる。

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

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`el`、`match_bracket`、`_mask_strings`、`split_top_level`、`render_value_type`、`read_type`、`describe_type`、`emit_value`、`render_type`、`_unquote`、`emit_attrs`、`emit_metadata`、`cut_attr_groups`、`global_def`、`has_keyword`、`inline_attr_tail`、`keyword_at`、`md_node_opens`、`name_end`、`string_attr_tail`、`whole_name`

#### 4.8.25 `emit_attribute_group(node: etree._Element, body: str) -> None`

**役割**　`attributes #N = { ... }` の `{ }` の中の属性を、書かれた順に 1 つずつ要素にする（仕様書 13 章）。

**処理内容**　先頭から次を繰り返す。

- `"key"` / `"key"="value"`：`emit_string_attr` で `<string_attr>`
- 語に `(` が続く（間の空白は問わない。`memory ( none )`）：`attr_element(語, 括弧の中)` で要素にする（`memory` などは分解される）
- 語に `= 値` が続く：値を内容とする要素（`alignstack=16` → `<alignstack>16</alignstack>`）
- 語が `GROUP_ATTR_KEYWORDS`（関数属性の語）にある：空要素
- それ以外の語：要素にしない（残余の検査で `<unparsed>` になる）。`argmemonly` のほか、属性グループの中に書かれた `readnone`・`readonly`・`writeonly` もここに入る。LLVM 18.1 の IRパーサはこれらを `memory(...)` に置き換えて受け付けるが、IR出力処理が属性グループに書くのは関数属性だけで、これらの古い書き方は書かないため（仕様書 18.6 節）。`llvm/test` の元の `.ll` にはこの形が多く残っているが、仕様書 1.1 節の基準は IR出力処理の形であり、`llvm-as` と `llvm-dis` に通せば `memory(...)` になる
- 語でないもの：`_skip_token` で飛ばす

要素にしなかったものは、`irml_parse_module` の `report_unparsed` で報告される。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`_skip_ws`、`emit_string_attr`、`match_bracket`、`attr_element`、`el`、`_skip_token`、`keyword_at`、`string_attr_at`

#### 4.8.26 `escape_xml_invalid(text: str) -> str`

**役割**　XML 1.0 に書けない制御文字（`\x00`〜`\x08`、`\x0b`、`\x0c`、`\x0e`〜`\x1f`）を `\XX`（16 進 2 桁、大文字）に置き換える（仕様書 18.6 節）。コメントの中のものも置き換える。`str.isprintable` が真の行（ほとんどの行）はそのまま返し、それ以外を `_XML_INVALID` の表で `translate` する。

**呼び出し元**　`statements`（`fill`）　**呼び出し先**　なし

#### 4.8.27 `_scan(line: str, in_string: bool) -> tuple[str, str | None, bool]`

**役割**　1 つの物理的な行を、`(コード, コメントまたは None, 行末が文字列の中か)` に分ける。文字列が行をまたぐ場合に対応するため、行の始まりが文字列の中かを `in_string` で受け取る。

**処理内容**　`find` で次の `;` と `"` を探し、`;` の前に `"` が無ければそこで分ける。`"` があれば文字列の内外を切り替えて先へ進む（文字列の中では次の `"` に飛ぶ）。`;` があれば行末は文字列の外である。

**呼び出し元**　`statements`（`fill` が読んだ各物理的な行について 1 回ずつ呼んでバッファ `scans` に持ち、行自身と `continues` の次の行の参照はそれを使う。`;` も `"` も無い行は呼ばずに `(行, None, False)` とする。文字列の中から始まる行だけ `in_string` を真にして呼び直す）　**呼び出し先**　なし

#### 4.8.28 `_escape_in_strings(line: str, in_str: bool = False) -> tuple[str, bool]`

**役割**　1 つの物理的な行の、文字列リテラルの中の制御文字（`\x00`〜`\x1f` と `\x7f`）と ASCII でない文字を `\XX` に置き換え（仕様書 18.6 節。ASCII でない文字は UTF-8 の各バイトを `\XX` にする。IR出力処理の `printEscapedString` と同じ）、置き換えた行と、行の終わりで文字列の中にいるかを返す。

**処理内容**　`"` が無く `in_str` も偽の行は、置き換える文字が無いのでそのまま返す。それ以外は `in_str`（前の行から続く文字列の中で始まるか）から始めて、`"` で文字列の内外を切り替えながら 1 文字ずつ見る。文字列の外の `;` から行末まではコメントなので、そのまま残す。`statements` の `fill` は、各行の戻り値の 2 つ目を次の行の `in_str` に渡すので（`"` の無い行で文字列の途中でもないものには呼ばない）、複数の行にまたがる文字列の 2 行目以降でも内外を正しく判定する（2 行目の文字列の後ろのタブを書き換えない）。前段の `escape_xml_invalid` が XML に書けない文字を既に置き換えているので、ここで実際に置き換わるのは主にタブ、`\x7f`、`\n` を伴わない単独の復帰（`\r`）である。

`;` が無く、制御文字も ASCII でない文字も無い行（`str.isascii` と `str.isprintable`）は走査せず、行をそのまま返し、`"` の数の偶奇で行末の状態を決める（置き換える文字が無く、コメントが無ければ `"` はすべて文字列の境目である）。

**呼び出し元**　`statements`（`fill`）　**呼び出し先**　なし

#### 4.8.29 `_bracket_depths(code: str) -> tuple[int, int, int, int]`、`_depth(code: str) -> int`

**役割**　`_bracket_depths` は、文字列の外の括弧の開きと閉じの差を、`()` `[]` `{}` `<>` の順の 4 つ組で返す。`_depth` はその合計（`bracket_delta` と異なり `<` `>` も数える）。

**処理内容**　8 種類の括弧がどれも無ければ（8 つの `in` の判定）`(0, 0, 0, 0)`。あれば、`"` があるときは `_mask_strings` で文字列の中を消したうえで、`str.count` で開きと閉じの数の差を取る。1 文字ずつ見るループは無い。

**呼び出し元**　`_depth`：`_split_assignments`、`_split_unassigned`、`_split_global_defs`、`_split_metadata_defs`、`_split_body_text`、`statements`。`_bracket_depths`：`statements`（入れ子の `continues` で、関数の中の `"` を含む行の `()` `[]` `{}` の深さを 1 回で得る。`"` の無い行は `str.count` の差をその場で取る）、`_depth`　**呼び出し先**　`_mask_strings`

#### 4.8.30 `_brace_depth(code: str, pair: str = "{}") -> int`

**役割**　文字列の外の、`pair` の 1 種類の括弧の開きと閉じの差を返す。

**処理内容**　`pair` のどちらの括弧も無ければ 0。あれば、`"` があるときは `_mask_strings` で文字列の中を消したうえで、`str.count` の差を返す。

**呼び出し元**　`statements`、`_split_body_text`　**呼び出し先**　`_mask_strings`

#### 4.8.31 `_top_level_has(code: str, ch: str) -> bool`

**役割**　括弧と文字列の外に文字 `ch` があるかを返す。

**処理内容**　`ch` が無ければ偽。あれば、文字列の中を消したテキストの上で `_top_level` が深さ 0 の `ch` を 1 つでも返せば真。

**呼び出し元**　`statements`（`declare` の行に `@` があるか）　**呼び出し先**　`_mask_strings`、`_top_level`

#### 4.8.32 `_split_assignments(code: str) -> list[str]`

**役割**　1 行に `%a = ... %b = ...` のように複数の命令が書かれているとき、2 つ目以降の `%x =` の前で分ける（仕様書 18.6 節）。

**処理内容**　`assignment_starts`（`%名前` か `%番号` の後に `=` が続く位置。前の空白と `=` の前後の空白は無くてもよい：`%x%z=fsub`。`%` ごとに `assignment_at` で調べる）の位置のうち、行の先頭でなく、それより前の括弧が閉じていて（`_depth` が 0）、文字列の中でないものの位置で分ける。空の部分は除く。`=` の後の空白を前提にしないのは、`LLLexer` が `=` を 1 つの字句として読み、名前は名前の文字の並びで終わるからである（仕様書 18.6 節）。

`=` の無い行は分けない（2 つ目の `%x =` には `=` が要る）。`=` が 1 つだけで、それが行頭の `%x =` のもの（`=` の前が `is_local_name`。名前が `%"..."` のときは行頭の `assignment_at`）なら、それも分けない。

**呼び出し元**　`_split_body_text`、`statements`　**呼び出し先**　`_depth`、`_in_string`、`is_local_name`、`_skip_ws`、`assignment_at`、`assignment_starts`

#### 4.8.33 `_split_unassigned(code: str) -> list[str]`

**役割**　1 行に `%x =` の無い 2 つ目の命令がある場合（`store i32 %v, ptr %p, align 4 ret void`）、その opcode の前で分ける（仕様書 18.6 節）。

**処理内容**　文字列の中を消した行の opcode の語（`opcode_words`：行を語に分け（`words_with_positions`：語の文字以外を空白にする表 `_WORD_BREAK_TO_SPACE` で `translate` して `split`）、`%` `@` `!` `#` `^` `"` の直後でない `KNOWN_OPCODES` の語。`tail call` などは `call` 1 つに数え、位置は接頭の語から。空白の後に限らず `)` の直後なども含む：`call void @g()ret void`）を探し、次のいずれかに当たる一致は除く：行の先頭、直前が `=` で終わる、直前の語（`=` に続けて書かれた語も含む。`%x=tail call` の `tail`）が `atomicrmw` `volatile` `tail` `musttail` `notail`、括弧の中、`CONSTEXPR_OPCODES` の語の後に（小文字の語を挟んで）`(` が続くもの（`constexpr_paren_follows`）。残った位置で分け、2 つ目以降の部分に元の行の字下げを付ける。

ほとんどの行は命令 1 つなので、その前に str の処理だけで行を除外する：ASCII だけの行について、語の文字（`[-A-Za-z0-9_.$]`。`=` は語として残す）以外の文字をすべて空白にした表 `_NONWORD_TO_SPACE` で `str.translate` し、`split` で語に分け、行自身の opcode（最初の語、または `%x =` の `=` に続く語。`tail` などの接頭の語は次の opcode の語まで飛ばす）が `KNOWN_OPCODES` にあり、その後ろに `KNOWN_OPCODES` の語が無ければ分けずに返す。先頭にも `=` の直後にも opcode の語が無い行は、この判定を飛ばして後ろの本来の検査に進む。opcode の語を含む名前（`%add`）は語 `add` に見えるが、それは行を後ろの本来の検査に送るだけで、結果は変わらない。

**呼び出し元**　`_split_body_text`、`statements`　**呼び出し先**　`_mask_strings`、`_depth`、`constexpr_paren_follows`、`opcode_words`

#### 4.8.34 `_split_global_defs(code: str) -> list[str]`

**役割**　モジュールレベルの 1 行に複数のグローバル変数の定義がある場合（`... align 1@"b" = internal global ptr @a`）、2 つ目以降の `@名前 =` の前で分ける。

**処理内容**　`=` が 2 つ未満なら分けない。文字列の中を消した行で `definition_starts(masked, "@", quoted=True, value=False)`（行の途中の `@名前` の後に `=` が続く位置。名前は `"..."` でもよく、`=` の前後の空白は無くてもよい：`align 1@b=internal`）の位置を探し、行の先頭でなく、名前までの括弧が閉じているものの位置で分ける。

`=` が 2 つ未満の行は分けない（2 つ目の `@名前 =` には 2 つ目の `=` が要る）。

**呼び出し元**　`_split_metadata_defs`　**呼び出し先**　`_mask_strings`、`_depth`、`definition_starts`

#### 4.8.35 `_split_metadata_defs(code: str) -> list[str]`

**役割**　モジュールレベルの 1 行を、複数の定義に分ける（仕様書 18.6 節）。

**処理内容**　行が `@` で始まれば `_split_global_defs` に任せる。`!` で始まらなければそのまま返す。`!` で始まれば（`=` が 2 つ以上あるとき）、`definition_starts(code, "!", quoted=False, value=True)`（行の途中の `!名前 =` で、`=` の後に何かが続くもの）の位置のうち、括弧の外で文字列の中でなく、行の先頭でないものの位置で分ける（`!9 = !{null}!10 = ...`）。関数名に反して、グローバル変数の行も扱う。

`=` が 2 つ未満の行は分けない（2 つ目の `!名前 =` には 2 つ目の `=` が要る）。

**呼び出し元**　`statements`　**呼び出し先**　`_split_global_defs`、`_depth`、`_in_string`、`definition_starts`

#### 4.8.36 `_in_string(code: str, pos: int) -> bool`

**役割**　位置 `pos` が文字列リテラルの中かを返す。

**処理内容**　`find` で `"` を順に探し、`skip_string` で求めた文字列の終わりが `pos` を越えれば真。

**呼び出し元**　`_split_assignments`、`_split_metadata_defs`、`statements`　**呼び出し先**　`skip_string`

#### 4.8.37 `_body_brace(code: str) -> int | None`

**役割**　`define` の文で、関数の本体を開く `{` の位置を返す。無ければ `None`。

**処理内容**　最初の `@名前` か `@N` の後の最初の `(` から `match_bracket` で引数リストを飛ばし、その後ろで括弧の外にある `{` のうち最後のものの位置を返す。`prologue <{ ... }>` などの括弧の中の `{` は除かれる。

**呼び出し元**　`statements`（入れ子の `continues` を含む）　**呼び出し先**　`match_bracket`、`skip_string`、`name_end`

#### 4.8.38 `_closing_brace(text: str) -> int | None`

**役割**　本体を開く `{` の直後から始まる `text` の中で、本体を閉じる `}`（深さ 0 の `}`）の位置を返す。無ければ `None`。

**処理内容**　文字列の中を消したテキストの上で、`str.find` で次の `}` に飛びながら、飛び越えた区間の括弧の数（`_depth_change`）で深さを保つ。

**呼び出し元**　`statements`　**呼び出し先**　`_depth_change`、`_mask_strings`

#### 4.8.39 `_split_body_text(text: str) -> list[str]`

**役割**　1 行に書かれた関数の本体のコードを、ラベルと命令の行に分ける（仕様書 18.6 節）。

**処理内容**　`_split_assignments` で分けた各部分について、先頭の `ラベル:`（`label_at_start`、`%` `@` `!` `#` で始まらないもの）を切り出す、ラベルだけの部分はそのまま、末尾の `ラベル:`（`label_at_end`、括弧の外）を切り出す、という処理を繰り返す。命令の行には字下げ 2 つを付ける。最後に、ラベルでない行を `_split_unassigned` で分ける。

**呼び出し元**　`statements`　**呼び出し先**　`_split_assignments`、`_depth`、`_split_unassigned`、`is_label_name`、`label_at_end`、`label_at_start`

#### 4.8.40 `_unescape_lexed(body: str) -> bytes`

**役割**　引用符の中の `\\` と `\XX` を 1 バイトに戻したバイト列を返す（LLVM の `UnEscapeLexed` と同じ。仕様書 18.6 節）。

**処理内容**　文字列を UTF-8（`surrogateescape`）でバイト列にし、`\\` を `\`、`\` と 16 進 2 桁を 1 バイトにする。それ以外の `\` はそのまま残す。

**呼び出し元**　`_name_segments`　**呼び出し先**　なし

#### 4.8.41 `printed_name(prefix: str, name: bytes) -> str`

**役割**　名前を、LLVM 18.1 の IR出力処理が出力する形にして返す（仕様書 18.6 節）。

**処理内容**　名前が空でなく、数字で始まらず、すべてのバイトが `[-a-zA-Z0-9._]` なら、`prefix` を付けて引用符無しで返す。そうでなければ引用符で囲み、`\` は `\\`、表示できる ASCII 文字（`"` を除く）はそのまま、それ以外のバイトは `\XX` として返す（IR出力処理の `printEscapedString` と同じ）。`$` は引用符の要る文字である。

**呼び出し元**　`_name_segments`　**呼び出し先**　なし

#### 4.8.42 `normalize_spacing(line: str) -> str`

**役割**　字句の間の空白を、IR出力処理が出力する形にそろえる（仕様書 18.6 節）。IR出力処理が空白を入れる箇所には空白を補い、空白を入れない箇所の空白は除く。LLVM 18.1 の IRパーサはどちらの形も同じ字句に分けて読む。

**処理内容**　まず `_may_need_spacing` で、次の 6 つのどれかが当たりうる行かを生の行で判定し、当たりえなければ行をそのまま返す（IR出力処理の形の行の 9 割以上はここで終わる。生の行は文字列の中を消したコードを含むので、取りこぼしは無い）。`_may_need_spacing` は行を走査せず、各編集に欠かせない 2 文字の並びを `in` で探す：` (`、`x `（直前が数字のもの、`_digit_before`）、`< ` か `} `、`-` があれば `_glued_int`、`"` があれば名前の文字に接した開きの引用符（`_glued_quote`：コメントの無い行では `"` は左から対になるので、奇数番目の `"` の直前の文字を見る）、最後に名前の文字の直後の `<` `[` `{` `%` `@` `!`（`str.find` で順に見る）。タブ・ASCII でない文字を含む行（コメントを含む生の行で判定）はここで判定せず、次へ進む。それ以外の行は、`;` があればコメントを除いてから 2 文字の並びを探す。当たりうる行は、コメントを除き、文字列の中を消したコード（`_mask_strings`）で、`_spacing_edits` が次の編集を集める。1 つも無ければ行をそのまま返す。

| 編集（`_spacing_edits` の順） | 対象 | 編集 |
|---|---|---|
| 数と `x` | 空白の前の `x` で、直前に数字の連続（`_digits_before`）があるもの（`16x i16`。数字の連続が名前の途中なら除く） | 数の後に空白を入れる（`16 x i16`） |
| 整数型と負の数 | `-` の前が `i` と数字、後ろが数字で、後ろの名前の文字の連続に `:` が続かないもの（`_glued_int_at`。`i16-1`。ラベルの名前 `i8-1:` は除く） | 型の後に空白を入れる（`i16 -1`） |
| 語と `<` `[` `{` `%` `@` `!` | その直前に識別子の文字の連続（`_ident_before`。数字で始まらない）があるもの（`fmul<4 x float>`、`inbounds%T`） | 語の後に空白を入れる（`fmul <4 x float>`、`inbounds %T`） |
| 語と `"` | 同上で、語が `c` でないもの（`asm"nop"`、`asm sideeffect"nop"`、`section".x"`。文字列定数の `c"` は除く） | 語の後に空白を入れる（`asm "nop"`） |
| 語と `(` | `(` の前の空白の前の識別子が `_GLUED_PAREN_WORDS` の語、または `!` と大文字で始まり `_` を含まない名前（`!DIExpression` など）のもの（`memory ( none )`、`addrspace (1)`、`!DIExpression ()`） | 空白を除く（`memory( none )`） |
| パック構造体の括弧 | `<` と `{` の間、`}` と `>` の間の空白（`< { i32 } >`） | 空白を除く（`<{ i32 }>`） |

パック構造体の括弧を除く 5 つの編集は、語（数字の連続、`i` と数字も同様）が名前の途中（直前が名前の文字か `%` `@` `!` `#` `^` `"`：`_free_before` が偽）にあるものを除く。

行を字句に切って IR出力処理の空白でつなぎ直すのではなく、元のテキストへの編集として行うのは、2 つの理由による。1 つは、`<unparsed>` に書かれたとおりのテキストを入れる（仕様書 18.2 節）ために、整形後の位置から整形前の位置への対応（`_spacing_segments`、`written_slices`）が要ることで、つなぎ直すと対応が失われる。もう 1 つは速さで、IR出力処理の形の行では編集が 1 つも無く、`_may_need_spacing` の `in` の判定だけで行をそのまま返せる（字句に切ってつなぎ直すと、全行で切る時間と文字列を作り直す時間がかかる）。空白の個数はそろえない（`i32  %x` はそのまま）：字句の切り出し（`split` と `strip`）が個数の違いを吸収するので XML は変わらず、そろえようとすると空白を含むほぼ全行を書き換えることになる。編集は `(位置, 挿入する文字列, 削除する文字数)` の組として集め、位置の大きいものから順に適用するので、前の編集が後の編集の位置をずらさない。最後にコメントを元のまま付け直す。括弧の中の空白（`( none )`）は変えない。

この整形によって字句の間の空白の違いが XML に影響しないことは、テストのスクリプト `tests/llvmtest/spacing.py` で検査されている。

```llvm
%T = type < { i32 } >
attributes #0 = { memory ( none ) }
```

この 2 行は、`%T = type <{ i32 }>` と `attributes #0 = { memory( none ) }` として変換される（前者は `<ident_packed_struct>`、後者は 3 つの子を持つ `<memory>` になる）。

**呼び出し元**　`normalize_line`　**呼び出し先**　`_may_need_spacing`（→ `_glued_quote`、`_digit_before`、`_glued_int`）、`strip_comment`、`_mask_strings`、`_spacing_edits`

#### 4.8.43 `_spacing_segments(line: str) -> list[tuple[str, int, int]] | None`

**役割**　`normalize_spacing(line)` の結果を、区間 `(テキスト, 開始, 終了)` の並びとして返す。各区間は、結果の一部分のテキストと、それが表す `line` の範囲 `line[開始:終了]` の組である。編集が重なる場合は `None` を返す（その行には位置の対応表を作らない。`normalize_line`、`written_slices`）。

**処理内容**　`normalize_spacing` と同じく、コメントを除いて文字列の中を消したコードで、同じ `_spacing_edits` で編集 `(位置, 挿入する文字列, 削除する文字数)` を集める。編集を位置の小さい順（同じ位置では挿入する文字列の順）に見て、前の編集の終わり `cur` より前から始まる編集があれば `None` を返す。そうでなければ、変えない部分 `(code[cur:位置], cur, 位置)` と編集の部分 `(挿入する文字列, 位置, 位置 + 削除する文字数)` を交互に並べ、最後に残りの部分（コメントを含む）`(line[cur:], cur, len(line))` を加える。編集が無ければ、行全体の 1 区間になる。

`normalize_spacing` は編集を位置の大きい順に適用し、重なりを調べない。重なる編集が無い場合、区間のテキストをつないだものは `normalize_spacing(line)` と同じになる。

**呼び出し元**　`normalize_line`　**呼び出し先**　`strip_comment`、`_mask_strings`、`_spacing_edits`

#### 4.8.44 `_segment_maps(line: str, segs: list[tuple[str, int, int]]) -> tuple[str, list[int], list[int]]`

**役割**　区間の並び `segs` から、区間のテキストをつないだ文字列 `new` と、`new` の各位置（0 から `len(new)` まで）が表す `line` の位置の最小 `lo` と最大 `hi` の対応表を作って返す。

**処理内容**　`lo` を `len(line)`、`hi` を 0 で初期化し、区間ごとに、`new` の位置と `line` の位置の組を作って `lo` は最小、`hi` は最大を取る。

- テキストが `line[開始:終了]` と同じ区間：区間の中の各位置を 1 対 1 に対応させる
- 異なる区間（挿入、削除、名前の書き換え）：区間の始まりの位置は `開始`（テキストが空なら最大を `終了`）、区間の中の位置は `開始`〜`終了`、テキストが空でなければ区間の終わりの位置は `終了` に対応させる

削除（テキストが空）では、`new` の 1 つの位置が `line` の削除した範囲全体に対応する。

**呼び出し元**　`normalize_line`　**呼び出し先**　なし

#### 4.8.45 `normalize_line(line: str) -> str`

**役割**　`normalize_names(normalize_spacing(line))` を返す。行が変わった場合は、整形前の行と、整形後の位置から整形前の位置への対応表を `_WRITTEN` に記録する（3.6 節）。`statements` が、返す行のそれぞれに対して順に呼ぶ。

**処理内容**

1. `new = normalize_names(normalize_spacing(line))` を求める
2. `new` が `line` と異なれば、キー `k` を `_NORMALIZED_COUNT[0]`（この行の番号）とし、次を行う
    - `_spacing_segments(line)` が `None` なら記録しない
    - そうでなければ、`_segment_maps` で空白の整形後の行 `mid` と対応表を作る。`_name_segments(mid)`（`None` なら `mid` 全体の 1 区間）から `_segment_maps` で最終の行と対応表を作る。最終の行が `new` と一致すれば、2 つの対応表を合成して（名前の整形後の位置 → 空白の整形後の位置 → 整形前の位置）、`_WRITTEN[k] = (line, lo, hi)` とする。一致しなければ記録しない
3. 行が変わったかどうかによらず、`_NORMALIZED_COUNT[0]` を 1 増やし、`new` を返す

```llvm
declare i32 @k() memory ( none )
```

この行は `declare i32 @k() memory( none )` になり、`_WRITTEN` には、整形後の `(` の直前の位置（23）が、整形前の 23（最小）と 24（最大）、すなわち削除した空白の前後に対応する表が記録される。それ以外の位置は、`(` より前は同じ位置、後ろは 1 つ後ろの位置に対応する。

**呼び出し元**　`statements`　**呼び出し先**　`normalize_spacing`、`normalize_names`、`_spacing_segments`、`_segment_maps`、`_name_segments`

#### 4.8.46 `normalize_names(line: str) -> str`

**役割**　`%` `@` `$` の名前とラベルを、IR出力処理が出力する形に書き換える（仕様書 18.6 節）。`%"foo"` → `%foo`、`%a$b` → `%"a$b"`、`"entry":` → `entry:`。

**処理内容**　`_name_segments(line)` が `None` なら `line` をそのまま返す。そうでなければ区間のテキストをつないで返す。

**呼び出し元**　`normalize_line`　**呼び出し先**　`_name_segments`

#### 4.8.47 `_name_segments(line: str) -> list[tuple[str, int, int]] | None`

**役割**　`normalize_names` の書き換えを、`_spacing_segments` と同じ形の区間 `(テキスト, 開始, 終了)` の並びとして返す。コードに `"` も `$` も無ければ `None` を返す。

**処理内容**　生の行（コメントを含む）に `$`、`%"`、`@"` が無く、行頭が `"` でもなければ `None` を返す（コードは行の先頭部分なので、行に無いものはコードにも無い）。そうでなければ `strip_comment` でコードを取り出し、先頭から次のように区間を作る。

1. 行頭の `$` を含む引用符無しのラベル（`a$b:`）は、その前の空白を 1 区間とし、ラベルの名前を `printed_name` で書き換えた区間を加える
2. 文字列リテラルごとに、直前の文字があってそれが `%` `@` `$`（さらにその前が英数字か `_` `.` `-` でない）なら名前、行頭（字下げの後）にあって `:` と空白・タブか行末が続くならラベルとし、中身を `_unescape_lexed` でバイト列にして `printed_name` で書き換える。名前の場合は、直前の `%` などの 1 文字の区間を、`%` と書き換えた名前を合わせた 1 つの区間に置き換える。中身が空の名前（`%""`）、閉じていない文字列、それ以外の文字列（`c"..."`、`!"..."`、属性の文字列など）は、そのままの 1 区間にする
3. 引用符の無い `%` `@` `$` の名前（直前が英数字か `_` `.` `-` `$` でないもの）で、接頭辞の後の名前の文字の連続（`word_at`）が `$` を含み数字で始まらなければ、`printed_name` で引用符付きにした区間を加える
4. それ以外の文字は 1 文字ずつ区間にする

最後に、コードの後ろの部分（`;` から始まるコメント）をそのままの区間として加える。

直前の文字が無い位置（字下げの無い行の先頭）の文字列は名前とみなさない。そのような文字列は、ラベルの条件を満たせば（`"entry":` → `entry:`）ラベルとして書き換え、満たさなければ書かれたとおりに残す（`"abc" x` は変わらない）。

`"` を含むが書き換えるものが無い行（`call void @f(ptr "x")` など）でも、`None` ではなく、書き換えの無い区間の並びを返す。

コードに `$`、`%"`、`@"` が無く、行頭が `"` でもなければ `None` を返す（書き換えが起きうるのは、引用符付きの名前、`$` を含む名前、行頭の引用符付きのラベルだけである）。

**呼び出し元**　`normalize_names`、`normalize_line`　**呼び出し先**　`strip_comment`、`skip_string`、`printed_name`、`_unescape_lexed`、`word_at`

#### 4.8.48 `_global_needs_more(a: str) -> bool`

**役割**　`a` が、`global` か `constant` の語はあるが初期化子より前で終わっているグローバル変数の定義かを返す。`statements` は、真の文に次の行をつなぐ。

**処理内容**

1. `a` が `@名前 =`（`global_def`）で始まらなければ偽
2. 文字列の中を消したテキスト（`_mask_strings`）で、1 つの字句としての `global` か `constant`（`find_keyword`）を探す。無ければ偽
3. その語の後ろが空白だけなら真（型はいつも必要であるため）
4. 語より前に `external` か `extern_weak` が 1 つの字句としてあれば偽
5. 語の後ろを `read_type` で読む。例外が起きれば偽。型の後ろが空白だけなら真、何かあれば偽

docstring は根拠として、LLVM 18.1.3 の `LLParser::parseGlobal` が、リンケージが `external` か `extern_weak`（`isValidDeclarationLinkage`）でない限り初期化子を読むことを挙げる。したがって、型だけで終わる `external` の宣言（`@e = external global i32`）は次の行とつながない。

```llvm
@g = global i32
  0, align 4
@h = global %T
  zeroinitializer
```

この 4 行は `@g = global i32 0, align 4` と `@h = global %T zeroinitializer` の 2 行になる。

`statements` は、真であっても次のコードの行が文の始まり（`statement_starts`）ならつながない（4.8.49）。

**呼び出し元**　`statements`（入れ子の `continues`）　**呼び出し先**　`_mask_strings`、`read_type`、`find_keyword`、`global_def`

#### 4.8.49 `statements(lines)`、`read_ahead(gen, n=64)`、`check_typed_pointer(code: str) -> None`、`forget_lines(upto: int) -> None`

**役割**　`statements` は、入力の物理的な行の反復子 `lines` を先頭から読み、1 文 1 行の論理的な行を `(番号, 行, 書かれたとおりの行または None)` の組で 1 つずつ返すジェネレータである（仕様書 18.6 節、本書 2.2 節）。番号は 0 から順に付ける。3 つ目は、つなぎも分けもしなかった行について整形前の物理的な行（モジュールレベルの `<unparsed>` と `<summary>` の `<line>` に使う）、それ以外は `None`。

`read_ahead(gen, n)` は、ジェネレータ `gen` の要素を `n` 個ずつ（`itertools.islice`）まとめて取り出して順に返す。`irml_parse_module` は `read_ahead(statements(lines))` を使い、64 行分を切ってから主ループに渡す（2.3 節）。`check_typed_pointer(code)` は、`*` を含む行のコードについて `typed_pointer_spans` を呼び、型付きポインタがあれば `IRMLError` を送出する（2.3 節）。`forget_lines(upto)` は、番号が `upto` 以下の行を `_LINES` と `_WRITTEN` から捨てる（変換の終わった文の行。3.6 節）。

**処理内容**（`statements`）　2.2 節の手順で行う。読んだ行はバッファ `phys`（行）と `scans`（`_scan` の結果）に持ち、文を 1 つ返すたびにその文の行を捨てる。入れ子の関数 `fill(k)` は、バッファに `k` 番目の行が入るまで `next(it)` で読み（入力が尽きれば偽）、各行の末尾の `\n` を除いて `escape_xml_invalid`（`str.isprintable` でない行だけ）と `_escape_in_strings`（`"` のある行か文字列の途中から始まる行だけ。行末の文字列の状態を次の行に引き継ぐ）を適用し、`_scan` の結果（`;` も `"` も無い行は `(行, None, False)`）を `scans` に加える。最初に `_WRITTEN` を空にして `_NORMALIZED_COUNT[0]` を 0 に戻す。バッファの先頭の行ごとに次を行う。

1. コードが空の行（空行・コメントだけの行）は、`normalize_line` を適用して、その物理的な行とともに返す
2. 入れ子の関数 `continues(acc, in_str, in_body, i)` が真の間、次の物理的な行（バッファの `i` 番目。無ければ `fill(i)` で読む）をつなぐ。`continues` は次の場合に真を返す
    - 文字列の途中である
    - **関数の中**（`in_body`）：`{` か `(` が閉じていない、`,` で終わる、`[` が閉じていない（ただし `switch` の表は除く。表は `FunctionBody` が後でつなぐ）、次の行が `(` か `,` で始まる
    - **関数の外**：`define` の文で本体の `{` がまだ無い（`_body_brace` が `None`）、括弧が閉じていない（`_depth`）、`,` か `=` で終わる、`section` `partition` `code_model` `gc` `align` `prefix` `prologue` `personality` の語で終わる、`@名前 =` の文で `global` `constant` `alias` `ifunc` の語がまだ無い（語は `has_keyword`・`ends_with_keyword` で 1 つの字句であることを確かめるので、`@g=global i32 0` の `global` も語として見つかり、この条件ではつながない）、`declare` の文で括弧の外に `@` がまだ無い、次の行が `,` `[` `(` `<` `{` で始まる、次の行が `FN_ATTR_KEYWORDS` か `LEGACY_FN_ATTRS` の語か `#` と数字で始まる、`_global_needs_more` が真（`global` か `constant` の語の後に型が無いか、`external`・`extern_weak` でない定義で型だけがある）で、かつ次のコードの行（`_scan` でコードが空白だけの行、すなわち空行とコメントだけの行を飛ばした最初の行）があり、それが文の始まり（`statement_starts`）でない、文全体が名前だけ（`top_level_name_only`）。上から順に調べ、最初に当てはまったもので真を返す。ただし `define` の文では、本体の `{` の有無だけで結果が決まり、後の条件は調べない

    名前だけの文の例は `@q` の次の行が `= global i32 3` の場合で、`@q = global i32 3` になる。`_global_needs_more` の条件で次の行がモジュールレベルの文を始める場合はつながない。たとえば `@dllimport.var = dllimport global i32`（初期化子も `external` のリンケージも無く、LLVM 18.1 では誤り）の後にコメントだけの行と `define private void @private() {` が続く入力（`llvm/test` の `Bitcode/linkage-types-3.2.ll`）では、グローバル変数は初期化子の無いまま 1 行で残り、`define` は通常どおり変換される。このグローバル変数は `<var><type>i32</type></var>` だけになり、`<unparsed>` は出ない。初期化子が無いことは、`irml_parse_module` の後処理で `missing_initializers` が見つけ、`IRMLError` になる（4.8.55、仕様書 11 章）。つなぐ場合、間のコメントだけの行も 1 行ずつつながれ（コードは空）、そのコメントは手順 3 の扱いになる。`top_level_name_only` の名前の文字（`_TOP_NAME_CHARS`）に `\` を含むので、`!llvm.named.register.r1\3A0` のような `\` を含むメタデータの名前も 1 つの名前として扱う。`@anInt = global i32 1` の次の行が `alias i32 @anAlias` のような、どの条件にも当たらない行は、つながずに別の行のままにする（`irml_parse_module` でモジュールレベルの `<unparsed>` になる）
3. つないだ場合、つないだ行のコメントのうち最後のもの（コメントのある行の最後のもの）を文の末尾に付け、それより前のものは `;コメント` の行として文の前に出力する。文字列の途中で行が終わっていれば、行の切れ目を `\0A` として空白を入れずにつなぐ
4. 文を分ける
    - 関数の外の `define` の文で、本体の `{` の後ろにコードがある：`_closing_brace` で `}` が見つかれば、ヘッダ、`_split_body_text` の結果、`}` に分ける（1 行の関数）。見つからなければ、ヘッダと `_split_body_text` の結果に分け、関数の中に入る
    - 関数の外のそれ以外：`_split_metadata_defs` で分ける
    - 関数の中で、`}` で終わり `{` の差が負：最後の命令と `}` が同じ行にある（`ret void}`）。`_split_body_text` の結果と `}` に分ける
    - 関数の中のそれ以外：`label_at_end`（命令の後ろのラベル）か `label_at_start`（ラベルの後ろの命令）で分け、さらに各文を `_split_assignments` と `_split_unassigned` で分ける
5. `define ... {` の文で関数の中に入り、`}` の文で関数の外に出る

各文は `normalize_line` を適用して返す。手順 2〜4 でつなぎも分けもしなかった行は、整形前の物理的な行を 3 つ目として一緒に返す（整形は適用しない）。`normalize_line` が、整形で変わった行の整形前の行と位置の対応表を `_WRITTEN` に記録する。返した後、バッファからその文の行を捨てる（`del phys[:i], scans[:i]`）。

入れ子の `continues` の各判定は、当てはまりうる行だけで行う：関数の中の括弧の深さは `(` `{` `[` のどれかを含む行だけ数え（`"` の無い行は `str.count` の差、ある行は `_bracket_depths`）、値の語で終わる判定は英字で終わる行、グローバル変数の判定は `@` で始まる行、`declare` の判定は `d` で始まる行、次の行の関数属性の語の判定は次の行が英字・`_`・`#` で始まるとき、名前だけの行の判定は `%` `@` `$` `!` `^` で始まり空白を含まない（または `"` の名前の）行。関数の中の行で `:` を含まないものには、ラベルの判定（`label_at_end`、`label_at_start`）をしない。`continues` はループの外で 1 度だけ定義し（行ごとに閉包を作らない）、`in_body` と `i` を引数で受け取る。

**呼び出し元**　`irml_parse_module`（`read_ahead` を通じて）　**呼び出し先**　`escape_xml_invalid`、`_escape_in_strings`、`_scan`、`_brace_depth`、`_body_brace`、`_depth`、`_bracket_depths`、`_mask_strings`、`_top_level_has`、`_global_needs_more`、`_closing_brace`、`_split_body_text`、`_split_metadata_defs`、`_in_string`、`_split_assignments`、`_split_unassigned`、`normalize_line`、`ends_with_keyword`、`global_def`、`has_keyword`、`ident_at`、`label_at_end`、`label_at_start`、`statement_starts`、`switch_starts`、`top_level_name_only`

#### 4.8.50 `irml_parse_module(lines) -> etree._Element`

**役割**　`.ll` の物理的な行の反復子を先頭から 1 回読んで LLVM-IRML の木にし、ルート要素を返す。ライブラリとしての入口である（本書 1.4 節）。

**処理内容**　2.1〜2.9 節の流れのとおりである。要点を補う。

- **準備**：ルート `<LLVM-IRML>` と `<header>` を作る。`TypeTable` を作って `_TABLE` に入れ、`_UNPARSED` を空にする。`stream = read_ahead(statements(lines))` を作り、主ループは `for i, raw, physical in stream` で文を 1 つずつ取り出す。各行の始めに `_LINES` を空にしてその行だけを入れ（`_WRITTEN` があれば `forget_lines(i - 1)`）、`_CTX[:] = [i]`（その行の番号）とする（残余の検査の `written_slices` のため、3.6 節）。`physical` があればその物理的な行を、無ければ論理的な行を、変数 `written` とする（書かれたとおりの行を残す要素のため、仕様書 18.1 節）。コードのある行で `*` を含むものは `check_typed_pointer` にかける（2.3 節）
- **文の種類の振り分け**：各文の種類を読む関数（`header_line`、`is_summary_entry`、`module_asm_string`、`comdat_def`、`type_def`、`uselistorder_parts`、`attributes_line`）は、コードの先頭の文字がその種類の文の始まり（`s`/`t`、`^`、`m`、`$`、`%`、`u`、`a`）であるときだけ呼ぶ。モジュールの行の大半は `!` と `@` で始まるので、ほとんどの行ではどれも呼ばずに分岐する
- **入れ子の関数 `section(name)`**：2.4 節
- **状態の変数**：`pending_func_attrs`（`; Function Attrs:` の内容。次の `define` / `declare` の `<Function_Attrs>` の `description` になり、使うと `None` に戻る。仕様書 6.1 節）、`summary`（`<summary>` の行）、`carry`（まだ置いていないコメントだけの行の中身）、`carry_raw`（同じ行の `written`。サマリー用）、`last_was_summary`
- **コメントだけの行**：`; ModuleID = '...'` と `; Function Attrs: ...` は要素の属性になり、`<comment>` にはならない。それ以外は `carry` と `carry_raw` に溜める
- **ヘッダの行**：`header_line` が読めれば、`source_filename` か `target_名前` を属性名として値を入れる（仕様書 4 章）。一致しない形（`=` の無い行など）は最後の分岐まで進んでモジュールレベルの `<unparsed>` になる（仕様書 18.1 節）。変数 `header_done` は、ヘッダの行でもコメントだけの行でもない最初の行を読んだときに真にする。真になった後に `header_line` が読める行があれば、`IRMLError`（`expected top-level entity`）を送出する（仕様書 4 章、18.5 節。LLVM 18.1.3 の `LLParser::Run` は `parseTargetDefinitions` で先頭のこれらの行だけを読む）
- **サマリーの行**：前のコメントだけの行（`carry_raw` の内容）と行の `written` を `summary` に加える。`carry` は捨てる（仕様書 17 章）
- **`define`**：ヘッダが `{` で終わるまで `next(stream)` で次の行を取り出してコードを空白 1 つでつなぎ（`statements` の後では通常すでにつながっている）、ヘッダの行の番号を `head_ctx` に集める。`emit_signature` には `head.removeprefix("define").rstrip().removesuffix("{")` を渡す。`removesuffix` なので、末尾の `{` は 1 つだけ除かれる（`{{` で終われば 1 つ残る）。次に `_CTX[:] = head_ctx` とし、`head.rstrip().removesuffix("{")`（`define` を含む）について `unconsumed_spans` と `written_slices` でヘッダの `<unparsed>` の断片を求め（本体はまだ無い）、`forget_lines` でヘッダの行を捨てる。`FunctionBody` を作り、`}` だけの行が来るまで `stream` から本体の行を取り出して、`strip_comment` で分けた `(番号, コード, コメント, コメントの有無)` を `FunctionBody.line` に渡す（`*` を含むコードは先に `check_typed_pointer`）。`}` の行が無いままファイルの末尾に達すれば、`IRMLError`（`found end of file when expecting more instructions`）を送出する（仕様書 8 章、18.5 節）。`FunctionBody.finish` の後、`<Function_Attrs>` を加え、ヘッダの断片を `_append_unparsed` で加える（2.5 節）。ヘッダの行のコメントは `<metadata>` の直後、`}` の行のコメントは `<define>` の最後に置く
- **`declare`**：`<declarations>` に `<declare>` を作り、`emit_signature`（`code.removeprefix("declare")` を渡す）、`<Function_Attrs>`、`report_unparsed`（行のコード全体）を行う
- **番号付きメタデータ**（`!` の後が数字だけでない名前は名前付き。`is_digit` で判定）：まず `metadata_def` で文全体を字句の文法で読む（残余の検査は行わない）。`Fallback` が送出された形だけ、右辺の `!` より前の語（`distinct`。`distinct!{...}` のように空白が無くてもよい）を `storage` 属性に入れ（複数可）、`emit_metadata_value` を呼び、その戻り値を `known` として `report_unparsed` に渡す（仕様書 14.2 節）
- **名前付きメタデータ**：`!{...}` なら `<nodes>` の中に要素ごとの `<node>` にする（仕様書 14.1 節）。それ以外の値は、名前付きメタデータの値が必ず `!{...}` であることから、誤った入力として `IRMLError`（`named metadata !名前: the value must be !{...}: 値`）を送出する（仕様書 18.5 節）
- **どれにも当たらない行**：`<unparsed>` の `<line>` に `written`（コメントを含む）を入れ、`_UNPARSED` に加える。前のコメントだけの行は `<unparsed>` の中の `<line>` の直前に `<comment>` として置かれる
- **後処理**：2.9 節。主ループの後に `_LINES` と `_WRITTEN` を空にし、`TypeTable.finish` を呼ぶ

最後の走査では、まず `etree.strip_attributes` で `IMPLIED_ATTR` を木全体から除き（C で処理される）、`root.iter(etree.Element)` で要素だけ（コメントを除く）を回る。内容が無い要素（子を持つ要素は整形前なので内容が `None`）と、内容が `MD_SPACING_CHARS`（空白、`,` `|` `:` `=` `(` `{` `[` `<` `;`）を含まない要素（名前・数・語がほとんど）は、空白の整形も区切り文字の検査も対象にならないので、集合の判定 1 つで飛ばす（判定は `_has_md_spacing_chars`）。

**呼び出し元**　`_run`　**呼び出し先**　`missing_initializers`、`canonical_metadata_text`、`delimiter_violation`、`raise_delimiter_violations`、`TypeTable`、`TypeTable.finish`、`read_ahead`、`statements`、`forget_lines`、`strip_comment`、`check_typed_pointer`、`IRMLError`、`_unquote`、`header_comments`、`place_comments`、`el`、`report_unparsed`、`emit_type_definition`、`emit_signature`、`unconsumed_spans`、`written_slices`、`FunctionBody`、`_append_unparsed`、`comment_element`、`attach_comments`、`emit_uselistorder`、`emit_attribute_group`、`split_top_level`、`metadata_def`、`emit_metadata_value`、`emit_global`、`attributes_line`、`comdat_def`、`header_line`、`ident_at`、`is_summary_entry`、`module_asm_string`、`module_id_of`、`type_def`、`uselistorder_parts`

#### 4.8.51 `class IRMLInternalError(Exception)`

**役割**　変換器が、仕様書で変換器が守ると定めた規則に反する XML を出力しそうになったことを表す例外である（今は仕様書 3.2 節の区切り文字の規則だけ）。`IRMLError` と違い、入力の誤りではなく変換器の誤りを表すため、`IRMLError` の派生クラスにしない。`main` が終了コード 2 にする（本書 1.3 節、仕様書 18.5 節）。中身は無い。

**呼び出し元（送出する箇所）**　`raise_delimiter_violations`（`irml_parse_module` の最後の走査から）

#### 4.8.52 `delimiter_allowed(e: etree._Element, text: str) -> bool`

**役割**　子要素の無い要素 `e` の内容 `text` に、区切り文字があってよいかを返す（仕様書 3.2 節の表の 4 つの場合）。Schematron のパターン `delimiters`（`LLVM-IRML.sch`）と同じ条件である。

**処理内容**　`content_kind(e, text)` が `None` でなければ真を返す。`content_kind` は、次のどれに当たるかを `"quoted"`、`"string"`、`"metadata"`、`"free"` で返し、どれにも当たらなければ `None` を返す。4 の判定は 3 より先に行う（`<unparsed>` の中の `!` で始まる内容は `"free"`）。

1. 引用符で囲まれた文字列・名前：`"` がちょうど 2 つで、`text` が `"` で終わり、`"` で始まるか、`% @ $ ! c` の 1 文字の後に `"` が続く
2. 引用符を除いて文字列を入れる要素：要素名が `UNQUOTED_STRING_TAGS`（`asm_string`、`constraints`、`module_asm`、`section`、`partition`、`gc`、`code_model`、`syncscope`）にある、親が `<string_attr>`、親が `<bundle>` の `<tag>`、親が `<target_ext>` の `<name>`
3. メタデータの中身：`text` が `!` で始まる、`<metadata>` の `<data>` の `<value>`、祖先に `METADATA_ANCESTORS`（`metadata_def`、`named_metadata`、`summary`）か名前が `DI` で始まる要素がある
4. 入力を書かれたとおりに残す要素：要素自身か祖先が `<unparsed>` か `<comment>`（`FREE_TAGS`）

**呼び出し元**　`delimiter_violation`　**呼び出し先**　`content_kind`

#### 4.8.53 `delimiter_violation(e, text) -> str | None`、`raise_delimiter_violations(bad: list[str]) -> None`

**役割**　`delimiter_violation` は、子要素の無い要素 `e` の内容 `text` に、仕様書 3.2 節の例外の外で区切り文字（空白・タブ・改行・復帰、`,`、`;`、`|`。`DELIMITERS`）があれば、要素名・内容・XPath の位置を書いた文字列を、無ければ `None` を返す。`raise_delimiter_violations` は、集めた違反が 1 つでもあれば、最初のものとほかの件数を添えて `IRMLInternalError` を送出する。`irml_parse_module` の最後の走査（2.9 節）が、タグが文字列で（lxml のコメントなどを除く）子要素の無いすべての要素に対して呼ぶ。

**処理内容**（`delimiter_violation`）　内容が空白だけ、`DELIMITERS` の文字を含まない、`delimiter_allowed` が真、のいずれかなら `None`。内容が空白だけの要素は対象にしない（仕様書 3.2 節）。木は変えない。

```
$ python3 llvmir2xml.py v.ll -o v.xml
error: IRMLInternalError: 3.2: the content of an element holds a delimiter: <input2> '%x    %z=fsub <4 x float>%y' at /LLVM-IRML/define[1]/block/body/fadd/input2
```

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`delimiter_allowed`、`IRMLInternalError`

テストの入力 `tests/ll/direct/t_delimiter.ll`（型として読めない語 `iXLen` が値と一緒に `<value>` の内容に入る）がこの終了を試す（TESTS_ja.md 8.5 節）。

#### 4.8.54 `xml_to_string(root: etree._Element, pretty: bool = True) -> str`

**役割**　木を XML の文字列にする。`etree.tostring` に `pretty_print=pretty`、`xml_declaration=True`、`encoding="UTF-8"` を渡し、バイト列を UTF-8 で文字列に戻して返す。XML 宣言は `<?xml version='1.0' encoding='UTF-8'?>` になる。

**呼び出し元**　`_run`　**呼び出し先**　なし

#### 4.8.55 `missing_initializers(root: etree._Element) -> list[etree._Element]`

**役割**　木 `root` の `<global>` のうち、初期化子が必要なのに無いものを返す（仕様書 11 章、18.5 節）。`irml_parse_module` が後処理で呼び、1 つでもあれば `IRMLError` を送出する。LLVM の LangRef はグローバル変数の定義に初期化子を求め、LLVM 18.1.3 の `LLParser::parseGlobal` は、リンケージが `external` か `extern_weak`（`GlobalValue::isValidDeclarationLinkage`）でない限り初期化子を読む（コードのコメントによる）。`statements` が初期化子の無いまま残した定義（4.8.49 の `@dllimport.var = dllimport global i32` の例）などがこれに当たる。

**処理内容**　`root.xpath(MISSING_INITIALIZER_XPATH)` を返す。選ばれるのは、`/LLVM-IRML/globals/global` のうち、`<kind>` が `global` か `constant` で、子に `<external>` も `<extern_weak>` も無く、`<metadata>` と `<attrs>` の中のものを除いて子孫に `<value>` も `<value_info>` も無いものである。`alias` と `ifunc` は対象にならない。木は変えない。

```llvm
@v = dllimport global i32
@e = external global i32
```

`@v` だけが返る。`@e` は宣言なので返らない。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　なし

#### 4.8.56 `main(argv: list[str] | None = None) -> int`

**役割**　コマンドラインの入口（本書 1.2 節、1.3 節、仕様書 18.4 節、18.5 節）。引数を解析し、処理の本体を `_run` に任せ、例外を終了コードに変える。

**処理内容**　`argparse.ArgumentParser` に `input`、`-o`/`--output`、`--compact`、`--allow-unparse`（ヘルプは `<unparsed>` があっても XML を書いて終了コード 0 にする、という説明）を登録して `parse_args(argv)` で解析する（誤りなら `argparse` が終了コード 2 で終える）。`_run(args)` を呼んでその戻り値を返す。`IRMLError` が送出されれば `error: 理由` を標準エラーに書いて `EXIT_INPUT_ERROR`（1）を返す。それ以外の `Exception` の派生クラスの例外（`FileNotFoundError`、`UnicodeDecodeError`、出力先に書けない場合の `OSError` の派生クラス、変換器の内部の誤りなど）なら `error: 例外の型名: 理由` を書いて `EXIT_OTHER_ERROR`（2）を返す。ファイルの最後の `if __name__ == "__main__": raise SystemExit(main())` が、戻り値を終了コードにする。

**呼び出し元**　なし（スクリプトとして実行したとき）　**呼び出し先**　`_run`

#### 4.8.57 `_run(args) -> int`

**役割**　`main` のために、入力の読み込み、変換、`<unparsed>` の報告、書き出しを行い、終了コードを返す。

**処理内容**　`args.input` が `-` なら標準入力、それ以外は UTF-8 として開いたファイルを、行の反復子として `irml_parse_module` に渡す（全文を先に読まない）。変換の間に作られた `<unparsed>` は `_UNPARSED` に記録されている（3.6 節）。1 つ以上あり、`--allow-unparse` が無ければ、XML を書き出さずに次を標準エラーに書き、`EXIT_UNPARSED`（3）を返す（本書 1.2 節）。

1. `<unparsed>` ごとの報告（記録された順＝XML での順）：モジュールレベルの `<line>` はその行を、それ以外は親要素の名前と識別名を添えて書く
2. 件数 `N unparsed fragment(s)`

```llvm
@a = global i32 0 align 4
```

```
$ python3 llvmir2xml.py m.ll -o m.xml
unparsed: <global> @a: align 4
1 unparsed fragment(s)
```

それ以外（`<unparsed>` が無いか、`--allow-unparse` がある）は、`xml_to_string` で文字列にして（`--compact` なら字下げ無し）、`output_path` が返すパスのファイルに書き（`None` なら標準出力）、`EXIT_OK`（0）を返す。例外は捕捉せず、`main` に任せる。変換が終わる前の例外では何も書き出さないので、終了コード 1 と 2 でも XML は出力されない。

**呼び出し元**　`main`　**呼び出し先**　`irml_parse_module`、`xml_to_string`、`output_path`

#### 4.8.58 `output_path(input_path: str, output: str | None, ext: str) -> str | None`

**役割**　書き出し先のパスを決める（1.2 節）。`None` は標準出力を表す。

**処理内容**　`-o -` が指定されたか、`-o` が無く入力が標準入力（`-`）なら `None`。`-o` があればそのまま返す。どちらでもなければ、`os.path.splitext(input_path)[0] + ext` を返す（`a/b.ll` → `a/b.xml`。拡張子の無い `a/b` は `a/b.xml`）。そのパスが既に存在し、入力と同じファイル（`os.path.samefile`）なら、入力を上書きしないよう `ValueError` を送出する（`main` が終了コード 2 にする）。`xml2llvmir.py` にも同じ関数があり、`ext` に `.ll` を渡す。

出力先の既定を標準出力でなく入力に対応するファイルにしているのは、`.ll` と XML を同じ場所に対で置く使い方が普通で、`-o` を毎回書かずに済むようにするためである。標準出力が要るときは `-o -` で選べる。

**呼び出し元**　`_run`　**呼び出し先**　なし

### 4.9 normalization of metadata spacing

文字列のまま入れるメタデータの中身の空白を、IR出力処理の形にそろえる関数である（仕様書 18.6 節）。

#### 4.9.1 `content_kind(e: etree._Element, text: str) -> str | None`

**役割**　子要素の無い要素 `e` の内容 `text` が、仕様書 3.2 節の例外のどれに当たるかを返す（4.8.52 を参照）。`delimiter_allowed` と `canonical_metadata_text` が使う。

**呼び出し元**　`delimiter_allowed`、`canonical_metadata_text`　**呼び出し先**　なし

#### 4.9.2 `canonical_metadata(text: str, md_brace: bool = False) -> str`、`canonical_metadata_text(e, text) -> str`

**役割**　`canonical_metadata` は、文字列のまま入れるメタデータの中身 `text` の字句の間の空白を、IR出力処理の形にして返す（仕様書 18.6 節）。`canonical_metadata_text` は、子要素の無い要素 `e` の内容 `text` が `content_kind` で `"metadata"` なら、この形にした内容を返し、そうでなければ `text` をそのまま返す。`irml_parse_module` の最後の走査が、すべての該当する要素に対して呼ぶ（2.9 節）。

**処理内容**（`canonical_metadata`）　`md_tokens` で文字列（`!` `c` `%` `@` `$` の接頭辞を含む）、語（`_MD_WORD_CHARS` の連続）、1 文字の記号（`_MD_PUNCT`）に分ける（それ以外の文字は字句にならない。`tokenize` と同じ `_with_strings` の仕組み：4.10.3）。こちらは `normalize_spacing`（4.8.42）と違って字句に切ってつなぎ直す。要素の内容として残す文字列の全体を IR出力処理の形にそろえる必要があり（空白の個数も含めて XML の内容になる）、要素に入った後なので位置の対応は要らないからである。対象は、内容に空白か記号（`MD_SPACING_CHARS`）があるメタデータの要素だけで、それ以外（名前・数・語だけの内容がほとんど）は最後の走査の集合の判定 1 つで飛ばす。分けた字句をつないだものが、文字列の外の空白を除いた `text`（`_without_spaces`）と一致しなければ、`text` をそのまま返す。字句の間には次の空白を入れる：`,` と `:` の前は無し・後は 1 つ、`|` と `=` の前後は 1 つ、メタデータのノードの `{`（`!` の直後の `{`、`md_brace` なら先頭の `{`）の内側は無し、構造体の `{` の内側は 1 つ（空の `{}` は無し）、`(` `[` `<` の後と `)` `]` `>` の前は無し、`(` の前は `!` で始まる語・`MD_GLUED_PAREN` の語・開き括弧の後なら無し、それ以外は 1 つ。

**処理内容**（`canonical_metadata_text`）　`MD_SPACING_CHARS`（空白、`,` `|` `:` `=` `(` `{` `[` `<` `;`）のどれかを含む内容だけを扱う（`_has_md_spacing_chars`）。`<summary>` の `<line>` は、コメントの前のコードを `canonical_metadata` でそろえ、コメントがあれば ` ;` とコメントを続ける。行頭の空白は除き、コメントだけの行は `;` からにする。`<GenericDINode>` の `<operands>` は `md_brace=True` で扱う。

この形が IR出力処理の形を変えないことは、tests の XML の 54,035 個と、`llvm/test` をそろえた `.ll` の XML の 3,195 個のメタデータの中身で確かめた。

**呼び出し元**　`irml_parse_module`（最後の走査）　**呼び出し先**　`content_kind`、`strip_comment`、`canonical_metadata`、`_without_spaces`、`md_tokens`

---

### 4.10 字句による構文解析（token parser）

区切り `# token parser for the instructions of a function body` に置かれた関数群である。関数本体の命令（仕様書 10 章）とメタデータの定義（仕様書 14.2 節）を、文のテキストを 1 回だけ字句（トークン）の列に分け、その列を先頭から読み進めながら要素にする。読む順は命令の文法（LangRef、LLParser）そのものなので、字句をすべて読み終えた文には読み残しが無く、残余の検査（4.7 節）を行う必要が無い。文法に無い語（直接書かれた関数属性、呼び出しでない命令に付いた `#N`、未知の先頭の語など、仕様書 18.6 節が `<unparsed>` とする入力）は読み飛ばし、読み飛ばしや読み残しのあった文だけ残余の検査にかけて `<unparsed>` を作る。文法でまったく読めない文は例外 `Fallback` で知らせ、`emit_instruction` は結果の名前と `<metadata>` だけを残して残余の検査にかける。メタデータの定義で読めない形は `emit_metadata_value` と残余の検査に回す。

型と値は、字句の範囲を元のテキストから切り出して、型と値の記述の関数（`describe_type`、`render_type`、`emit_value`、`emit_param_attrs`。2.6 節）に渡す。

#### 4.10.1 定数

| 定数 | 内容 |
|---|---|
| `_TOK_WORD_CHARS`、`_TOK_PREFIXES` | 字句の語の文字 `[-+a-zA-Z$._0-9\\]` と、名前の接頭辞 `% @ ! # ^ $`。字句は、接頭辞付きの文字列（`c"..."`、`%"..."`、`@"..."`、`!"..."`、`$"..."`）、名前・語・数（`%x`、`@f`、`!7`、`#3`、`^2`、`i32`、`1.0e+10`、`-1`）、それ以外の 1 文字（括弧、`,`、`=`、`:`、`*`、`!` だけなど）のいずれかで、LLVM の字句解析器（LLLexer）と同じ境目で切れる |
| `_TOK_OTHERS`、`_TOK_OTHERS_NUL` | `str.maketrans` の表：語の文字、空白、`( ) , [ ] { } < > = * :`、接頭辞 `% @ ! # ^` を削除する（後者は NUL も）。`src.translate(_TOK_OTHERS)` に残った文字（`'`、`|` など）は、それぞれ 1 文字の字句になる |
| `OPEN`、`CLOSE`、`PAIR`、`PAIR_REV` | 括弧の文字と、開きと閉じの対応 |
| `PRIMITIVE_WORDS` | 基本型の語（`iN` を除く） |
| `_NAME_CHARS_DEL`、`_IDENT_CHARS`（字句の補助の区切りで定義。3.8 節） | `is_local_name`・`is_label_name` が `str.translate` で名前の文字を消すための表と、`_starts_instruction` が `str.lstrip` で識別子を切り出すための文字 |
| `FN_ATTR_WORDS` | `FN_ATTR_KEYWORDS | LEGACY_FN_ATTRS`（直接書かれた関数属性の語） |
| `HANDLERS` | opcode → 変換関数（`h_*`）。二項演算と変換命令は `BINARY_OPS`・`CAST_OPS` で、呼び出し（`call`、`invoke`、`callbr`）は `h_call` で扱うので表に無い |
| `ATOMIC_HANDLERS` | アトミックの 5 命令（`load`、`store`、`fence`、`atomicrmw`、`cmpxchg`）の変換関数。`load`・`store` はアトミックでなくても同じ関数で扱う（`emit_instruction` は `ATOMIC_HANDLERS` にある opcode を無条件にこちらに回す） |
| `SubElement` | `etree.SubElement` の別名（要素を直接作る所で使う。属性参照 1 回分だけ速い） |

#### 4.10.2 `class Fallback(Exception)`

**役割**　字句の文法で読めない文であることを表す。中身は無い。`Toks` のメソッドと `h_*` が送出し、`emit_instruction` が捕捉して、作りかけの子要素を取り除き、結果の名前と `<metadata>` だけを残して残余の検査にかける（4.10.6）。`metadata_def` の送出は `irml_parse_module` が捕捉して `emit_metadata_value` と残余の検査に回す。

#### 4.10.3 `class Toks`

**役割**　1 文の字句の列と、その上の読み取り位置。`src`（文のテキスト）、`t`（字句の列。`tokenize`）、`i`（読み取り位置）、`n`（字句の数）、`end`（読む範囲の終わり。末尾のメタデータと `#N` を切り離すと `n` より小さくなる）、`sp_i`・`sp_pos`（位置の探索の続き：字句 `sp_i` は `src` の `sp_pos` 以降にある）、`skipped`（変換関数が要素を作らずに飛ばした語や読み残しがあったか。立っていれば `emit_instruction` が文を残余の検査にかける）を持つ。

| メソッド | 内容 |
|---|---|
| `start_of(a)` | 字句 `a` の `src` の中の位置。字句は空白だけを挟んで順に並ぶので、`str.find` で前の字句の終わりから次の字句を順に探し、探した所まで（`sp_i`・`sp_pos`）を覚えて次の呼び出しはそこから続ける（求める位置が戻ったら先頭からやり直す）。全字句の位置の表は作らない |
| `peek(k=0)` | 位置 `i + k` の字句。範囲の外なら `None` |
| `take()` | 位置の字句を返して 1 つ進む。範囲の外なら `Fallback` |
| `expect(tok)` | 位置の字句が `tok` なら 1 つ進む。違えば `Fallback` |
| `accept(tok)` | 位置の字句が `tok` なら 1 つ進んで真。違えば偽 |
| `text(a, b)` | 字句 `a`〜`b-1` の元のテキスト（`src` の切り出し。`start_of(a)` から字句 `b-1` の終わりまで）。1 字句ならその字句そのもの（位置を探さない） |
| `close_of(j)` | 位置 `j` の開き括弧に対応する閉じ括弧の位置（同じ種類の括弧だけを数える。`match_bracket` と同じ）。閉じなければ `Fallback` |
| `skip_group()` | 位置の開き括弧の組を飛ばす |
| `next_sep()`、`next_sep_from(j)` | 位置（または `j`）から、括弧の深さ 0 の次の `,` の位置。無ければ `end` |
| `done()` | 位置が範囲の終わりか |

`tokenize(src)` が字句の列を作る。`"` を含まない文は `_split_plain`：`_TOK_OTHERS` で消して残った文字（`'`、`|` など。命令のほとんどでは無い）があればその前後に空白を入れ、12 種類の区切り文字（`( ) , [ ] { } < > = * :`）の前後に空白を入れ（`str.replace`）、名前の接頭辞 `% @ ! # ^` の前にも空白を入れて（`i32%x` や `!m!0` のように前の語に密着した名前も別の字句になる）、`str.split` で空白で分ける。`"` を含む文は `_with_strings`：`"` を左から対にして文字列リテラルを切り出し（直前の `%` `@` `!` は接頭辞。`$` と `c` は語の文字なので、その前が語の文字や接頭辞でないときだけ接頭辞：`cc"x"` は `cc` と `"x"`）、文字列の外のテキストを NUL の目印（` \0 `）でつないで `_split_plain` に 1 回で掛け、目印の字句をそれぞれの文字列に置き換える（文に NUL がある場合だけ、外のテキストを 1 つずつ `_split_plain` に掛ける）。目印でつないで 1 回で切るのは、文字列の外のテキストを 1 つずつ `_split_plain` に掛けると `replace` の連鎖を文字列の数だけ繰り返すことになり、文字列を 1 つ含む典型的な文（`!DILocalVariable(name: "x", ...)`）で 3 割ほど遅かったためである。この「区切り文字の前後に空白を入れてから `str.split` する」書き方は、速さを測って選んだものである。`parser_O0_g.ll` の命令 11,563 文を同じプロセスで交互に測ると、この書き方が 26.7 ms、同じ字句に切る正規表現の `findall` が 28.8 ms、空白で `split` してから区切り文字を含む断片だけを Python で切る書き方が 67.7 ms、1 文字ずつ見るループが 73.0 ms だった。Python の `str` には複数の区切り文字で一度に分けるメソッドが無いため、区切り文字で直接切ろうとすると Python のループになって遅く、`str.replace` の連鎖と `str.split` は全部が C の中で動くので最も速い。`str.translate` で区切り文字を ` ( ` のような複数文字に写す書き方も、1 文字への写しと違って C の高速な経路から外れ、`replace` の連鎖の 5 倍遅かった。

#### 4.10.4 型と値の読み取り

字句の形の判定は str のメソッドで行う。

| 関数 | 内容 |
|---|---|
| `is_primitive(tok)` | 基本型の語か：`PRIMITIVE_WORDS` にあるか、`i` の後が数字だけ（`is_digit`） |
| `is_ident(tok)` | 識別子 `[A-Za-z_][A-Za-z0-9_]*` か（`str.isascii` と `str.isidentifier`） |
| `is_word(tok)` | `[A-Za-z_][-A-Za-z0-9_.]*` か（`h_call` が飛ばしてよい未知の語） |
| `is_local_name(s)` | `%名前` か `%"..."` か（名前の文字以外を `_NAME_CHARS_DEL` で消して空になるか） |
| `is_label_name(s)` | ラベルの名前 `[-a-zA-Z0-9_.$]+` か `"..."` か |
| `_plain(v)` | 1 字句の値をそのまま内容にしてよいか（`( [ { <` で始まらず、引数属性の語でない。`emit_value` がそのまま書く値） |
| `read_type_text(tk)` | 位置の型を読み、その元のテキストを返す（`read_type` と同じ範囲）。括弧で始まる型は組ごと、`%名前`、`target(...)`、基本型（`ptr` の後の `addrspace(N)` を含む）。型でなければ位置を戻さず `None`。型の後の `*` は型付きポインタなので `Fallback` |
| `read_type_or_fail(tk)` | 同上。型でなければ `Fallback` |
| `value_to_sep(tk)` | 位置から次のトップレベルの `,` までの元のテキスト（値）。空なら `Fallback` |
| `value_to(tk, j)` | 位置から `j` までの元のテキスト。空なら `Fallback` |
| `value_to_sep_or_close(tk)` | 位置から次のトップレベルの `,` か閉じ括弧まで（`indirectbr` の行き先の表の中） |
| `read_param_attrs(tk)` | 位置から続く引数属性を `strip_param_attributes` と同じ形の並びで返す：`"key"="value"`／`"key"`（`STRING_ATTR`）、`PARAM_ATTR_KEYWORDS` の語（`(...)` の中身、または `align` などの後の数、または空） |
| `_call_head_at(tk, i)` | 位置 `i` から `[引数属性] [addrspace(N)] 型 呼び出し先` と読めるか（位置は戻す）。`h_call` が未知の先頭の語を飛ばしてよいかの判定に使う（`is_word` の語を最大 8 個まで） |
| `read_align(tk)` | `align N` が位置にあり、`N` の後が `,` か範囲の終わりなら `N`（進む）。そうでなければ `None` |
| `label_ref(tk)` | `label %bb` の `%bb`（`label` は省かれていてもよい） |
| `typed_value(parent, tag, tk, table)` | `型 [属性] 値`（次のトップレベルの `,` まで）を `<tag><type/><value/>[属性]</tag>` にする（`emit_typed_value`）。基本型で始まる次の形は、`describe_type`・`emit_value` を呼ばずに要素を直接作る（両者が作るものと同じ）：値 1 字句（`i32 %x`、`ptr @g`、`i64 0`）は `<type>` と `<value>`；`metadata T v`（`T` は基本型、`v` は 1 字句）は `<type>metadata</type><value><var><type>T</type><value>v</value></var></value>`（`fill_metadata_value` → `render_type` の形）；`metadata !DIExpression(a, b)`（引数がそれぞれ 1 字句）は `<value><DIExpression>` に `<value>` を引数ごとに；基本型・引数属性・値 1 字句（`ptr noundef nonnull align 8 %p`）は `<type>`、`<value>`、属性の要素（`emit_param_attrs`）。それ以外は `read_type_text`・`read_param_attrs`・`describe_type`・`emit_value` で作る |
| `typed_value_to(parent, tag, tk, j, table)` | 同上、`j` まで。`typed_value` の近道は無く、常に一般の経路で作る |
| `pointer_node(parent, tag, tk, table)`、`pointer_node_to(...)` | ポインタのオペランドを `_pointer_node` と同じ形にする（ベクトルの型は `<type>`、アドレス空間は `<addrspace>`、値は `<ptr>`、引数属性） |
| `md_name(tok)` | `!名前`（メタデータ添付の名前。LLLexer::LexExclaim の名前の文字）か |
| `pointer_node`、`describe_type`、`render_type`、`emit_value` の近道 | 基本型（`is_primitive`）や 1 字句の値は、一般の経路（`is_aggregate_type`、`peel`、`_render_core`、`fill_value`）を通らずに要素を直接作る（4.4.11、4.4.14、4.5.7） |
| `cut_tail(tk)` | 文の末尾の `, !名前 値` の添付（値は `!7`、`!"s"`、その場の `!{...}`、`!名前(...)`）と `#N` の並び（直前が `,` でない場合）を、後ろから順に切り離して返し、`tk.end` をその前にする |
| `atomic_suffix(tk, j, atomic)` | オペランドの終わり `j` から後ろへ、順序の語（`ATOMIC_ORDERINGS`）と `syncscope("...")` を `atomic` に集め（書かれた順）、オペランドの実際の終わりを返す |

#### 4.10.5 命令ごとの変換関数 `h_*`

`h_名前(node, tk, result, table)`（アトミックの命令は `atomic` も、`h_call` は `opcode` も受け取る。`h_call` だけは読んだ `#N` の並びを返す）。`node` は命令の要素、`result` は `%x =` の名前（無い命令は `None`。値を作る命令で書かれていなければ、`emit_instruction` が番号を与えたもの）。各関数は、仕様書 10 章の各命令の要素を、字句を読みながら作る（2.6 節の型と値の記述の関数を使う）。読めない形では `Fallback` を送出する（4.10.6）。

LLVM 18.1 が最も多く出力する形（基本型と 1 字句のオペランド。`_plain`）は、字句の数と並びを確かめたうえで、型と値の記述の関数を通さずに要素を直接作る（一般の経路が作るものと同じ）：`h_binary`・`h_cmp`（`型 v1 , v2`）、`h_ret`（`型 v`）、`h_br`（`i1 v , label a , label b`）、`h_alloca`（`型 [, align N]`）、`h_gep`（`型 , ptr p , 型 v ...`）。`load`・`store` は `h_load_atomic`・`h_store_atomic` が扱い、近道は無い（一般の経路で読む）。それ以外の形は以下の一般の経路で読む。

| 関数 | opcode | 読む順 |
|---|---|---|
| `h_binary` | `BINARY_OPS` | 型、値 `, ` 値 … |
| `h_cast` | `CAST_OPS` | 型、値（括弧の外の最後の `to` まで）、`to`、型 |
| `h_cmp` | `icmp` `fcmp` | 条件、型、値 `, ` 値 |
| `h_ret` | `ret` | `void`、または型と値 |
| `h_br` | `br` | `label %bb`、または型・値・`, label %t, label %f` |
| `h_switch` | `switch` | 型・値 `, label %default [ 型 値, label %bb ... ]` |
| `h_indirectbr` | `indirectbr` | 型・値 `, [ label %a, ... ]` |
| `h_load_atomic` | `load` | 型 `, ` ポインタ（順序の語と `syncscope` を除く）`, align N` |
| `h_store_atomic` | `store` | 型・値 `, ` ポインタ `, align N` |
| `h_fence` | `fence` | 順序の語と `syncscope` だけ |
| `h_atomicrmw` | `atomicrmw` | 演算の語、ポインタ `, ` 型・値 `, align N` |
| `h_cmpxchg` | `cmpxchg` | ポインタ `, ` 型・値（cmp）`, ` 型・値（new）、順序の語 2 つ `, align N` |
| `h_alloca` | `alloca` | 型 `, ` 型・個数 `, align N` `, addrspace(N)` |
| `h_gep` | `getelementptr` | 型 `, ` ポインタ `, ` [`inrange`] 型・添字 … |
| `h_phi` | `phi` | 型、`[ 値, %bb ]` …。組が 1 つも無ければ空の `<incomings/>`（仕様書 10.10 節） |
| `h_select` | `select` | 型・値 `, ` 型・値 `, ` 型・値 |
| `h_fneg` | `fneg` | 型・値 |
| `h_aggregate` | `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` | 型・値、以降は型があれば型・値（`<operandN>`）、無ければ添字（`<index>`） |
| `h_landingpad` | `landingpad` | 型、`cleanup` ／ `catch 型 定数` ／ `filter 型 定数` … |
| `h_va_arg` | `va_arg` | 型・値 `, ` 型 |
| `h_catchswitch`、`h_funclet_pad`、`h_catchret`、`h_cleanupret` | 例外処理の 5 命令 | `within`、`[ ... ]`、`unwind`（`h_within`、`h_unwind`。`unwind` の後が `to caller` でも `label %bb` でもなければ `IRMLError`。3.3 節）、`from`、`to` |
| `h_generic` | `resume` `freeze` と表に無い opcode（要素名は `sanitize_tag` を通す） | `型 [属性] 値` をカンマごとに（`align N` は別） |
| `h_unreachable` | `unreachable` | 何も読まない |
| `h_call` | `call` `invoke` `callbr` | 呼び出し規約、戻り値の属性、`addrspace(N)`、戻り値型、関数型 `(...)`、呼び出し先（名前・定数式・インラインアセンブリ。引数リストは、名前・`)`・アセンブリの文字列の直後の `(` の組、無ければ最後の組。1 字句の `@名前`／`%名前` は `<func_name>` に直接書く）、引数（`typed_value`、`...`）、`#N`（`<attrs>` に）、operand bundle `[ ... ]`、`to label %n unwind label %u`（invoke）／`to label %f [ ... ]`（callbr）、最後に修飾（呼び出し規約、`<addrspace>`）。呼び出し規約の後の未知の語は、その後が `[戻り値属性] [addrspace(N)] 型 呼び出し先` と読めるときだけ飛ばす（`_call_head_at`）。引数リストの後に直接書かれた関数属性（`FN_ATTR_WORDS` の語とその `(...)`、`"key"[="value"]`）は飛ばす。飛ばした文は残余の検査にかけられ、飛ばした語が `<unparsed>` になる |

#### 4.10.6 `emit_instruction(body_el, code, table, counter) -> tuple[etree._Element, str | None, str]`

**役割**　命令 `code` を `body_el` の下の要素にし、`(要素, 結果の名前, opcode)` を返す。

**処理内容**

1. `Toks(code)`。先頭が `%名前 =` か `N =` なら結果の名前
2. `cut_tail` で末尾のメタデータ添付と `#N` を切り離す
3. 呼び出しの前置き（`tail` など）、opcode（無ければ `""`：要素名は `unknown`）、命令のフラグ（`INSTR_FLAGS`）を読む
4. `#N` があって呼び出しの命令でなければ、要素は作らず `tk.skipped` を立てる（残余の検査が `<unparsed>` にする。仕様書 9.3 節）
5. 結果の名前が無く、値を作る命令（`VALUE_OPCODES`、または戻り値型が `void` でない呼び出し）なら、`counter["next"]` の番号を名前にする
6. opcode の要素を作り（`HANDLERS`・`ATOMIC_HANDLERS`・二項演算・キャスト・呼び出し以外の opcode は `h_generic`。要素名は `sanitize_tag` を通す）、`h_*` を呼ぶ。読み終えた位置が範囲の終わりでなければ `tk.skipped` を立てる（読み残しを残余の検査が報告する）。`h_*` が `Fallback` を送出したら（文法でまったく読めない形：未知の型の語、足りないオペランドなど）、作りかけの子要素を取り除き、`<output>`（結果の名前があれば）と `<metadata>` だけを置いて `report_unparsed` にかけ、返す
7. `build_flag_nodes` のフラグの要素を `<output>` の後に入れる。アトミックの `syncscope`・順序（`cmpxchg` は `<success>`／`<failure>`）を、直接の子 `<align>` の前（無ければ末尾）に入れる。呼び出しなら `<attrs>`、最後に `<metadata>`
8. `tk.skipped` が立っていれば `report_unparsed(node, code, table)` で残余の検査にかけ、`<unparsed>` を加える（仕様書 18.3 節）

**呼び出し元**　`FunctionBody`（`flush`）　**呼び出し先**　`Toks`、`cut_tail`、`h_*`、`build_flag_nodes`、`emit_attrs`、`emit_metadata`、`sanitize_tag`、`report_unparsed`、`el`

#### 4.10.7 `metadata_def(node, code, table) -> None`

**役割**　`!N = [storage] 値` の文を、`<metadata_def>` の要素 `node` の下に `emit_metadata_value` と同じ形で書く（`storage` 属性、`<mdtuple>`／`!名前(...)` の要素／`<value>`）。文全体を字句で読むので残余の検査は要らない。読めない形（`storage` の語の後に `!` が続かない、`!{...}` や `!名前(...)` の閉じ括弧の後に何かある、`key: value` のキーが語でない、など）は要素を作る前に `Fallback`。

`!名前(...)` の要素とそのフィールドの要素は `etree.SubElement` で直接作る（名前とキーは語と確かめてあるので `sanitize_tag` は要らない）。`!{...}` の要素のうち `!N`・`!"s"`・`null`（`!D` で始まらない `!` の字句と `null`）は `<elem>` にそのまま書き、それ以外（`T v`、`!DIExpression(...)`）だけ `emit_mdtuple_elem` に渡す。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`Toks`、`emit_mdtuple_elem`、`el`、`is_ident`

---

## 5. 実装（`llvmir2xml.py`）の未対応箇所

この節には、LLVM 18.1 の IR出力処理が出力する形であることを LLVM 18.1 のソースで確認したが、現在の実装が正しく扱えないものを挙げる。

現在、これに該当するものは無い。ただしこの確認は、仕様書（LLVM-IRML-spec_ja.md）1.3 節に記した資料の範囲に限られる。また Clang 18.1.3 の実際の出力で試したのは、さまざまな C / C++ / Objective-C / OpenCL のソースを、最適化レベル・デバッグ情報・LTO・サニタイザなどのオプションと約 30 のターゲットの組み合わせで変換した 1,791 個の `.ll` であり［Clang 18.1.3 で確認済み：いずれも `<unparsed>` が出ず、逆変換して `llvm-as` と `llvm-dis` に通した結果が元の `.ll` と一致する］、Clang が出力し得るすべての形を網羅したものではない。

---

## 6. 保守上の注意

コードを読んで気づいた点を挙げる。いずれも現在の動作をそのまま記したもので、修正の要否は判断していない。

**使われていない定数・引数・条件**

| 対象 | 状態 |
|---|---|
| `render_type` の引数 `top`、`emit_len_info` の引数 `leading`、`describe_type` と `emit_scalar_type` の引数 `tag` | 既定値以外で渡されない |
| `_attach_initializer` の条件 `"*" not in itype` | 型付きポインタはその行の `check_typed_pointer` で誤りになるため、常に真 |
| 名前の無い引数の `<value>` に付ける `IMPLIED_ATTR` の空文字列 | 残余の検査に影響しない |
| `h_call` の引数 `opcode` | 受け取るが使わない |

**似た役割の定数・関数**

- `TERMINATORS` と `TERMINATOR_OPCODES` は同じ内容である。前者は `KNOWN_OPCODES` に、後者はブロックの終わりの判定に使われる
- `CONSTEXPR_OPS`（定数式として変換する opcode）と `CONSTEXPR_OPCODES`（行を分けるとき、および `_read_constant` で定数式の始まりとみなす語）は内容が異なる
- `bracket_delta` は `<` `>` を数えず、`_depth` は数える。`_brace_depth` は 1 種類の括弧だけを数える
- `OPEN`・`CLOSE`（字句の構文解析）と `OPEN_BRACKETS`・`CLOSE_BRACKETS`（字句の補助）は同じ内容である
- `_split_metadata_defs` はグローバル変数の行も扱う（`_split_global_defs` に任せる）
- `MODIFIER_KEYWORDS` は `FN_ATTR_KEYWORDS` と `CCONV_KEYWORDS` を含むが、`emit_signature` ではこれらの語はそれより前の分岐で処理されるため、`MODIFIER_KEYWORDS` の分岐に来るのは `LINKAGE_KEYWORDS` の語だけである

**動作の特徴**

- `statements` が「書かれたとおりの行」として返す物理的な行は、`escape_xml_invalid` と `_escape_in_strings` を通した後のものである。そのため、XML に書けない制御文字や文字列の中のタブを含む行では、モジュールレベルの `<unparsed>` と `<summary>` の `<line>` は `\XX` に書き換えた形になる（XML に書けない文字はそのままでは出力できない）。また、つないだ行や分けた行では `None` なので、これらの `<line>` には整形後の論理的な行が入る。いずれも仕様書 18.1 節が定める例外である
- 残余の検査は整形後の行（`normalize_spacing` と `normalize_names` の後）に対して行い、見つかった範囲を `written_slices` が整形前の行の範囲に戻して `<unparsed>` に入れる。たとえば `declare i32 @k() memory ( none )` の報告は `<unparsed>memory ( none )</unparsed>` である（仕様書 18.2 節）。整形の編集が重なって位置の対応が作れない行（`_spacing_segments` が None を返す行。区間から作った行が整形後の行と一致しない行も同じ）と、文の中に `source` が見つからない場合は、整形後のテキストのまま入れる
- 未知の opcode の命令（`%q = frob i32 1, i32 2`）は `h_generic` で変換され、opcode が要素名になるので `<unparsed>` は出ない。これは仕様書 10.15 節のとおりの動作である
- `irml_parse_module`（と、そこから呼ぶ `statements`、`FunctionBody`）はモジュール変数 `_TABLE`、`_LINES`、`_WRITTEN`、`_CTX`、`_NORMALIZED_COUNT`、`_UNPARSED` を書き換えるため、複数のスレッドから同時に呼ぶと、`attr_element` が別のモジュールの型定義を参照したり、`<line>` や `<unparsed>` に別の入力の行が入ったりするおそれがある
- `define` のヘッダから末尾の `{` を除く処理（`irml_parse_module`）と、`emit_global` で `#N` や文字列属性を除いた後に末尾のカンマを除く処理は、`removesuffix` によるので 1 文字だけを除く。`{{` や `,,` で終わる場合、残りの 1 文字はそのまま後の処理に渡る。たとえば `define void @f() {{` では `emit_signature` に `void @f() {` が渡るが、残った `{` は `_clean_span` が対応の取れない括弧として落とすので、`<unparsed>` は出ない
- 初期化子の無いグローバル変数の定義（`@v = dllimport global i32` のように、`external`・`extern_weak` でないのに型で終わるもの）は、次のコードの行が文の始まりならつながれずにそのまま変換され、`<var>` に `<value>` が無いだけで `<unparsed>` は出ない。残余の検査では見つからないため、`irml_parse_module` の後処理で `missing_initializers` が XML を見て見つけ、`IRMLError` にする（仕様書 11 章、18.5 節）

**仕様書との対応**

- 仕様書 2.5 節の例外の表は、`<define>` の `<dso_local/>` の位置を `<args>` の後（仕様書 6.3 節）としている。これは `emit_signature` が修飾を `<args>` の後、`<attrs>` の前に置く動作と一致する
