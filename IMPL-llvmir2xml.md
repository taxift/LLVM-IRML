# llvmir2xml.py 実装解説

- 対象: `llvmir2xml.py`（LLVM 18.1 のテキスト形式 IR から LLVM-IRML への変換器）
- 対応する仕様: `LLVM-IRML-spec.md`（版 `18.1_irml1`）
- 本書の位置づけ: 変換器のファイル構成、処理の流れ、データ構造、すべての関数の役割と処理内容を記す。仕様書が「何を出力するか」を定めるのに対し、本書は「どのように出力しているか」を述べる

本書の記述は、`llvmir2xml.py` のコードを読んで確かめた内容である。コメントや docstring とコードの動作が食い違う箇所では、コードの動作を記す。一部の動作は、小さな入力を実際に変換して確かめた（本書の IR と XML の例は、注記の無いかぎり変換器の実際の出力である。XML は字下げを詰めて示すことがある）。仕様書の節を挙げるときは「仕様書 9.2 節」のように書く。節番号は `LLVM-IRML-spec.md` の見出しで確かめたものである。行番号は変わるため用いず、関数の位置はファイル中の区切りの見出し（`# lexical helpers` など）で示す。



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
    - [2.3 第 1 パス：型定義の収集と型付きポインタの検査](#23-第-1-パス型定義の収集と型付きポインタの検査)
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
    - [3.6 モジュール変数 `_TABLE`、`_PHYSICAL`、`_LINES`、`_WRITTEN`、`_CTX`、`_NORMALIZED_COUNT`、`_HANDLERS`](#36-モジュール変数-_table_physical_lines_written_ctx_normalized_count_handlers)
    - [3.7 語彙の定数表](#37-語彙の定数表)
    - [3.8 正規表現の定数](#38-正規表現の定数)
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
- [5. 実装（`llvmir2xml.py`）の未対応箇所](#5-実装llvmir2xmlpyの未対応箇所)
- [6. 保守上の注意](#6-保守上の注意)

---

## 1. 概要

### 1.1 目的

`llvmir2xml.py` は、LLVM 18.1 のテキスト形式 IR（`.ll`）を読み、仕様書が定める XML の語彙 LLVM-IRML の文書を出力する変換器である。Python だけで書かれており、LLVM のライブラリや llvmlite は使わない。外部のライブラリは XML の木を作る `lxml`（`from lxml import etree`）だけである。標準ライブラリからは `argparse`、`re`、`sys` を使う。

変換は `.ll` のテキストを正規表現と括弧の対応で読み分けて行う。LLVM の IRパーサのような字句解析器と構文木は持たない。その代わり、出力した XML が入力のどの部分にも対応していることを、変換の後で文字列の照合によって確かめる（残余の検査、2.8 節）。対応の取れない部分は `<unparsed>` として出力に残る（仕様書 14 章）。

### 1.2 コマンドラインからの使い方

`main` が `argparse.ArgumentParser` で受け付ける引数は次のとおりである。

| 引数 | 意味 |
|---|---|
| `input`（位置引数、必須） | 入力の `.ll` のパス。`-` なら標準入力から読む |
| `-o`, `--output` | 出力先のパス。省略すると標準出力に書く |
| `--compact` | 字下げをせずに出力する（`xml_to_string` の `pretty=False`） |
| `--allow-unparse` | `<unparsed>` があっても報告せず、`<unparsed>` を含む XML を出力して終了コード 0 を返す。付けなければ、`<unparsed>` が 1 つでもあれば XML を出力せず、その一覧を標準エラーに書いて終了コード 3 を返す |

```
python3 llvmir2xml.py input.ll -o output.xml
cat input.ll | python3 llvmir2xml.py -
python3 llvmir2xml.py input.ll --allow-unparse -o out.xml
```

ファイルは UTF-8 として読み書きする（`open(..., encoding="utf-8")`）。

`<unparsed>` の報告は次の形である（仕様書 14.4 節）。モジュールレベルの `<unparsed>` は `<line>` ごとに `unparsed: line: 行` を書く。要素レベルの `<unparsed>` は、親要素の名前と、親要素の `<name>`・`<output>`・`<func_name>` のうち最初に見つかったものを添えて `unparsed: <親要素名> 名前: 断片` と書く。最後に `N unparsed fragment(s)` を書く。`<unparsed>` が 1 つも無ければ何も書かない。

```llvm
@a = global i32 0 align 4
define void @f() {
  call void @h() readonly
  ret void
}
attributes #0 = { argmemonly }
```

```
unparsed: <global> @a: align 4
unparsed: <call> @h: readonly
unparsed: <attribute_group> : { argmemonly }
3 unparsed fragment(s)
```

`<call>` は `<name>` も `<output>` も持たないため、`<func_name>` の `@h` が書かれる。`<attribute_group>` は 3 つのいずれも持たないため空になる。`{ argmemonly }` の括弧が残るのは、`{` と `}` の両方が消費されずに残り、`_clean_span` は対応の取れない括弧だけを落とすためである（4.7 節）。

### 1.3 終了コード

終了コードは定数 `EXIT_OK`（0）、`EXIT_INPUT_ERROR`（1）、`EXIT_OTHER_ERROR`（2）、`EXIT_UNPARSED`（3）で表す（仕様書 14.5 節）。

| 状況 | XML の出力 | 終了コード | コード上の箇所 |
|---|---|---|---|
| 正常に変換した | する | 0 | `_run` の最後の `return EXIT_OK` |
| 入力が誤った IR で `IRMLError` が送出された（仕様書 14.5 節） | しない（`-o` のファイルも作らない） | 1 | `main` の `except IRMLError` |
| それ以外のエラー：コマンドラインの誤り、入力を読めない（ファイルが無い、UTF-8 でない）、出力を書けない、変換器の内部の誤り（要素の内容に区切り文字が入る XML になりそうになった場合の `IRMLInternalError` を含む） | しない | 2 | `argparse` の既定、`main` の `except Exception` |
| `<unparsed>` があった | しない（`--allow-unparse` を付けたときは出力し、終了コードは 0） | 3 | `_run` の `if leftovers and not args.allow_unparse:` |

`IRMLError` の場合は `error: 理由` を、終了コード 2 の例外の場合は `error: 例外の型名: 理由` を標準エラーに書く。

```
$ python3 llvmir2xml.py nope.ll
error: FileNotFoundError: [Errno 2] No such file or directory: 'nope.ll'
```

コマンドラインの誤りでは、`argparse` の既定のとおり使い方と `llvmir2xml.py: error: 理由` を標準エラーに書いて終了コード 2 で終わる。`-h` は使い方を書いて 0 で終わる。

`main` の `except Exception` は `Exception` の派生クラスだけを捕捉するので、`KeyboardInterrupt` などは捕捉されない。命令ごとの変換関数の中で起きた一部の例外は、ここに届く前に `emit_instruction` が捕捉して `<unparsed>` に変える（4.7 節の `emit_instruction`）。

### 1.4 ライブラリとしての使い方

```python
from llvmir2xml import irml_parse_module, xml_to_string
root = irml_parse_module(open("input.ll").read())
print(xml_to_string(root))
```

`irml_parse_module(text)` は `.ll` の全文を受け取り、ルート要素 `<LLVM-IRML>` を `lxml.etree._Element` として返す。誤った入力では `IRMLError` を送出する（仕様書 14.5 節）。要素の内容に、仕様書 3.2 節の例外の外で区切り文字が入る木になった場合は、木を返さずに `IRMLInternalError` を送出する（4.8.54）。`xml_to_string(root, pretty=True)` は XML 宣言付きの文字列を返す。

`irml_parse_module` はモジュール変数 `_TABLE`、`_LINES`、`_CTX` を書き換え、`logical_lines` を通じて `_PHYSICAL`、`_WRITTEN`、`_NORMALIZED_COUNT` を、`emit_function_body` を通じて `_CTX` を書き換える（3.6 節）。そのため、同じプロセスの複数のスレッドから同時に呼ぶことは想定されていない。

### 1.5 ファイルの構成

ファイルは次の区切りの見出し（`# -----` に挟まれたコメント）で分かれている。4 章はこの区切りに従って関数を並べる。

| 見出し | 内容 | 本書 |
|---|---|---|
| `# lexical helpers` | 文字列・括弧・カンマの扱い、型の読み取り、引数属性の切り出し | 4.1 節 |
| `# named-type resolution` | `WrittenInt`、`IRMLError`、`TypeTable`、構造体のフィールドの切り出し | 4.2 節 |
| `# XML helpers` | 要素名の生成と要素の追加 | 4.3 節 |
| `# attributes whose argument is decomposed (6.3 節、6.4 節、13 章)` | 属性の要素化に加え、型の記述（コア型要素）と初期化子の配置 | 4.4 節 |
| `# values: aggregate constants and constant expressions in a value slot` | 値の位置の記述（定数式、キーワードを持つ定数、集約定数、`metadata` 型の値） | 4.5 節 |
| `# instruction parsing` | メタデータ添付の切り出し（`metadata_tail`）だけ | 4.6 節 |
| `# residual check: surface source text the converter did not consume` | 残余の検査に加え、命令の分解（`Instruction`、`parse_instruction`）、フラグ、命令の要素の生成、opcode ごとの変換関数（小見出し `# -- individual opcode handlers`） | 4.7 節 |
| `# function / module level` | 関数・グローバル変数・メタデータなどモジュールレベルの行、行の整形、`irml_parse_module`、終了コードの定数、`main`、`_run` | 4.8 節 |

見出しの名前と中身は必ずしも一致しない。`# attributes whose argument is decomposed` の下には型の記述の関数が、`# residual check` の下には命令の解析と命令ごとの変換関数が置かれている。

ファイルにはトップレベルの関数・クラスとクラスのメソッドが合わせて 166 個ある（クラス 5 個、メソッド 9 個、関数 152 個）。4 章はこの 166 個をすべて取り上げる。

---

## 2. 全体の処理の流れ

### 2.1 処理の段階

`main` から XML の出力までの処理を、呼び出しの順に示す。`main` は引数を解析して `_run` を呼び、`_run` が読み込み・変換・書き出し・報告を行う。

1. **入力の読み込み**（`_run`）：ファイルか標準入力から全文を読む
2. **行の整形**（`irml_parse_module` → `logical_lines`）：物理的な行を、1 文 1 行の論理的な行に組み直し、名前や空白の書き方を IR出力処理の形にそろえる（2.2 節）
3. **第 1 パス**（`irml_parse_module`）：全行について型付きポインタを検査し（見つかれば `IRMLError`）、`%名前 = type ...` の型定義を `TypeTable` に登録する（2.3 節）
4. **主ループ**（`irml_parse_module`）：論理的な行を 1 行ずつ、行の形で振り分けて `emit_*` 関数に渡し、XML の木を作る。関数定義は `{` から `}` までをまとめて `emit_signature` と `emit_function_body` に渡す（2.4 節、2.5 節）
5. **残余の検査**：各行（命令は 1 命令、関数定義はヘッダ）を変換した直後に `report_unparsed` / `report_unparsed_header` を呼び、出力に反映されなかった入力の部分を `<unparsed>` として付け加える（2.8 節）
6. **コメントの配置**：各行を変換した直後に `place_comments` などで `<comment>` を置く（2.7 節）
7. **後処理**（`irml_parse_module` の末尾）：モジュールのサマリーの行を `<summary>` にまとめ、ファイル末尾のコメントを置き、検査用の XML 属性 `irml-implied` をすべての要素から取り除く（2.9 節）
8. **出力**（`_run` → `xml_to_string`）：`<unparsed>` があり `--allow-unparse` が無ければ、XML を書き出さずに `<unparsed>` を報告する。それ以外は XML を文字列にして書き出す

### 2.2 入力の行の整形

`logical_lines(text)` は、LLVM 18.1 の IRパーサが改行を空白と同じに扱うことに合わせ、入力を 1 文 1 行に整える（仕様書 14.6 節）。IR出力処理が出力する形の行はそのまま返す。処理は次の順である。

1. `escape_xml_invalid` で、XML 1.0 に書けない制御文字（タブ・改行・復帰を除く `\x00`〜`\x1f`）を全文で `\XX` に書き換える
2. 正規表現 `\r?\n` で物理的な行に分け（末尾の空の要素は除く）、各行に `_escape_in_strings` を適用して、文字列リテラルの中のタブなどの制御文字と `\x7f` を `\XX` に書き換える。LLVM の字句解析器と同じく `\n` だけを行の終わりとし、`str.splitlines()` のように U+0085 や U+2028 で行を分けることはしない
3. 行ごとに `_scan` でコードとコメントに分け、入れ子の関数 `continues` が真である間、次の行をつなぐ。関数の外では、括弧が閉じていない、`,` か `=` で終わるなどの条件に加え、次の行が `,` `[` `(` `<` `{`・関数属性の語・`#N` で始まる場合、初期化子（または型）がまだ無いグローバル変数の定義（`_global_needs_more`。ただし次のコードの行がモジュールレベルの文の始まり（`STATEMENT_START_RE`）でない場合だけ）、名前だけの行（`TOP_LEVEL_NAME_ONLY_RE`）もつなぐ（4.8 節の `logical_lines`）。文字列の途中で行が終わっていれば `\0A` を挟んでつなぎ、それ以外は空白 1 つでつなぐ。つないだ行の途中にあったコメントは、文の前のコメントだけの行として出力する
4. つないだ結果、または 1 行の文を、必要なら複数の文に分ける。`define ... {` の後ろに本体が続く行は `_split_body_text` で、関数の外で 1 行に複数のメタデータ定義やグローバル変数の定義があるものは `_split_metadata_defs` で、関数の中でラベルと命令が同じ行にあるものや 1 行に複数の命令があるものは `CODE_AND_LABEL_RE`・`LABEL_AND_CODE_RE`・`_split_assignments`・`_split_unassigned` で分ける
5. 関数の中かどうか（`in_body`）を、`define ... {` の行と `}` の行で切り替えながら進む
6. 最後に、すべての行に `normalize_line` を適用する。`normalize_line` は `normalize_spacing`（`<16x i16>` → `<16 x i16>` のように字句の間の空白を補い、`< { i32 } >` → `<{ i32 }>`、`memory ( none )` → `memory( none )` のように IR出力処理が空白を入れない箇所の空白を除く）と `normalize_names`（`%"foo"` → `%foo`、`%a$b` → `%"a$b"` など）をこの順に適用し、行が変わった場合は、整形前の行と、整形後の位置から整形前の位置への対応表を `_WRITTEN` に記録する

```llvm
define void @k(ptr %p) { entry: store i32 1, ptr %p, align 4 ret void }
```

この 1 行は、`define void @k(ptr %p) {`、`entry:`、`  store i32 1, ptr %p, align 4`、`  ret void`、`}` の 5 行になる。

`logical_lines` は、つなぎも分けもしなかった論理的な行について、手順 1〜2 の後、手順 6 の前の物理的な行を、モジュール変数 `_PHYSICAL` に論理的な行の番号をキーとして記録する（3.6 節）。`irml_parse_module` は、モジュールレベルの `<unparsed>` の `<line>` と `<summary>` の `<line>` に、この記録があれば手順 6 の整形をする前の行を入れる（仕様書 14.1 節、13.5 節）。つないだ行や分けた行には記録が無いので、整形後の論理的な行が入る。

これとは別に、手順 6 で整形によって変わった論理的な行は、整形前の行（手順 3〜5 でつないだり分けたりした後の行）と位置の対応表が、モジュール変数 `_WRITTEN` に論理的な行の番号をキーとして記録される（3.6 節）。残余の検査の `written_slices` は、これを使って `<unparsed>` に整形前のテキストを入れる（2.8 節、仕様書 14.2 節）。

### 2.3 第 1 パス：型定義の収集と型付きポインタの検査

`irml_parse_module` は主ループの前に全行を 1 度走査する。各行について次を行う。

1. `strip_comment` でコメントを除く
2. `typed_pointer_spans` で型付きポインタ（`i8*` など）を探し、1 つでもあれば `IRMLError("typed pointer ... is not LLVM 18.1 IR (use ptr): ...")` を送出する（仕様書 7.3 節、14.5 節）。この検査は全行を変換する前に行うため、どの行に型付きポインタがあっても XML は出力されない
3. `TYPE_DEF_RE` に一致する行（`%名前 = type ...`）を `TypeTable.add` で登録する

型定義を先に集めるのは、パック構造体の型名を参照する箇所で `<packed_structure>` を選ぶため（`TypeTable.is_packed`）と、名前付きの構造体の初期化子を型定義と照合するため（`_attach_initializer`）である。型定義の中身が参照の時点で必要になるのはこの 2 つである。

### 2.4 主ループ：行の振り分け

主ループは論理的な行を先頭から順に読み、コード部分の形で次のように振り分ける。上から順に判定し、最初に当てはまったものを使う。

| 行の形 | 判定 | 処理 | 出力先 |
|---|---|---|---|
| コメントだけの行 | コード部分が空 | `; ModuleID = '...'` なら `<header>` の `ModuleID` 属性、`; Function Attrs: ...` なら次の関数の `description` として保留、それ以外は `carry` に溜める | （仕様書 3.1 節、4 章、6.1 節） |
| `source_filename = "..."`、`target 名前 = "..."` | `HEADER_LINE_RE` | `<header>` の属性にする | `<header>`（仕様書 4 章） |
| `^N = ...` | `SUMMARY_ENTRY_RE` | 行のまま `summary` に溜める | `<summary>`（仕様書 13.5 節） |
| `module asm "..."` | `MODULE_ASM_RE` | `<module_asm>` | `<module_asms>`（仕様書 13.3 節） |
| `$名前 = comdat 種別` | `COMDAT_DEF_RE` | `<comdat>` | `<comdats>`（仕様書 13.4 節） |
| `%名前 = type ...` | `TYPE_DEF_RE` | `emit_type_definition` | ルート直下の `<ident_struct>` など（仕様書 5 章） |
| `define ...` | `code.startswith("define")` | `{` までをヘッダ、`}` の行までを本体として集め、`emit_signature` と `emit_function_body` | ルート直下の `<define>`（仕様書 6 章） |
| `declare ...` | `code.startswith("declare")` | `emit_signature` | `<declarations>`（仕様書 12 章） |
| `uselistorder ...` | `USELISTORDER_RE` | `emit_uselistorder` | `<uselistorders>`（仕様書 6.5 節） |
| `attributes #N = { ... }` | 正規表現 `^attributes\s+(#\d+)\s*=\s*\{(.*)\}\s*$` | `emit_attribute_group` | `<attribute_groups>`（仕様書 13 章） |
| `!...` | `code.startswith("!")` | 名前付きなら `<named_metadata>`、番号付きなら `emit_metadata_value` | `<metadata_defs>`（仕様書 13.1 節、13.2 節） |
| `@...` | `code.startswith("@")` | `emit_global` | `<globals>`（仕様書 11 章） |
| それ以外 | | 行のまま `<line>` にする | `<unparsed>`（仕様書 14.1 節） |

セクション要素（`<globals>` など）は入れ子の関数 `section(name)` で得る。ルートの最後の子が同じ名前のセクション要素ならそれを返し、そうでなければ新しく作る。これにより、同じ種類の項目が連続する間は同じセクション要素にまとまり、別の種類の行を挟むと新しいセクション要素ができる（仕様書 3 章）。

### 2.5 関数本体と命令

`define` の行が来ると、`irml_parse_module` は `}` だけの行までを本体として集め、次の順に処理する。

1. `emit_signature(define, ヘッダ)`：戻り値型、関数名、引数、修飾、`<attrs>`、`<metadata>` を作る
2. `emit_function_body(define, 本体の行, table, 本体の行の番号)`：本体の行を命令ごとにまとめ、`<block>` と命令の要素を作る。命令ごとに `parse_instruction` で `Instruction` に分解し、`emit_instruction` で要素にする。`emit_instruction` は `_HANDLERS` から opcode ごとの変換関数（`_emit_load` など）を選んで呼び、フラグ・順序・`<attrs>`・`<metadata>` を加え、`report_unparsed` で命令を検査する
3. `<Function_Attrs>` を最後に加える
4. `_CTX` をヘッダの行の番号に戻し、`report_unparsed_header` でヘッダだけを検査する（本体の命令は手順 2 で個別に検査済み）
5. コメントを置く

`emit_function_body` は、名前の無い値の番号を数える（`counter`）。名前の無い引数、ラベルの無い entry ブロック、`%x =` を書かずに値を作る命令、ラベル行の無いブロックに、LLVM 18.1 の IR出力処理と同じ番号を与える（仕様書 6.4 節、8 章、9.1 節）。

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
| 複数行にまたがる命令の途中のコメントだけの行 | `emit_function_body` の `pending_mid` → `lead_comments`（命令の要素の最初の子の前） |
| ラベルの行の末尾のコメント | `emit_function_body` → `place_comments(block, ..., after=<label>)` |
| `define` のヘッダの行の末尾のコメント | `irml_parse_module` → `place_comments(define, ..., after=<metadata>)` |
| 最後の命令と `}` の間のコメントだけの行 | `emit_function_body` の戻り値 → `<Function_Attrs>` の直前 |
| `}` の行の末尾のコメント | `irml_parse_module` → `attach_comments(define, ...)`（`<Function_Attrs>` の後） |
| `source_filename` と `target` の行 | `header_comments` で `line` 属性を付ける |
| サマリーの行とその前のコメントだけの行 | `<comment>` にせず、`<summary>` の `<line>` |
| ファイルの末尾のコメントだけの行 | ルートの最後。最後のコードの行がサマリーなら `<summary>` の `<line>` |

### 2.8 残余の検査

残余の検査は、入力の文（命令 1 つ、`define` のヘッダ、グローバル変数の行など）のテキストのうち、出力した部分木のどこにも現れない部分を探す（仕様書 14.3 節）。中心は `unconsumed_spans(node, source, table, implied)` である。`source` は整形（2.2 節の手順 6）の後の文のテキストである。まず `_fully_covered` で、`source` のトークンの多重集合が、部分木の断片・`implied`・型名のトークンの多重集合で覆われているかを調べ、覆われていれば残りは無いとしてそこで終える（変換した文の大半はここで済む。4.7.6 節）。覆われていなければ、次の順に入力の文字に「消費済み」の印を付ける。

1. `TypeTable` に登録された型名を、長いものから、入力に現れるすべての位置で消費する（名前付きの型は `<ident_struct>` に記録されているため）
2. 引数 `implied` の文字列（グローバル変数の構造体の初期化子で 2 回書かれる型など）を消費する
3. 部分木の要素名・テキスト・XML 属性値（`_emitted_pieces`）を、長いものから 1 つずつ、入力のまだ消費されていない位置に対応付けて消費する（`_consume`）。対応付けはトークンの境界でのみ行う

消費されなかった文字の連続した範囲を `_clean_span` で整え（端の `,` `=` や空の括弧、構造語を落とす）、意味のある語が残れば、その範囲（`source` の中の位置の組）を返す。`report_unparsed` は、`written_slices` でそれぞれの範囲を整形前の入力のテキストに戻し（仕様書 14.2 節）、断片ごとに `<unparsed>` を加える。`written_slices` が参照する文の行の番号は、変換する文ごとに `irml_parse_module` と `emit_function_body` が `_CTX` に入れる（3.6 節）。

```llvm
declare i32 @k() memory ( none )
```

この行は整形で `declare i32 @k() memory( none )` になり、残余の検査は整形後の `memory( none )` を見つけるが、`<unparsed>` には書かれたとおりの `memory ( none )` が入る。

検査の単位と呼び出し箇所は次のとおりである。

| 単位 | 検査する関数 | 呼び出し箇所 |
|---|---|---|
| 命令（複数行のものは結合後） | `report_unparsed(node, ins.source, table)` | `emit_instruction` |
| デバッグレコード | `report_unparsed` | `emit_debug_record` |
| `uselistorder` | `report_unparsed` | `emit_uselistorder` |
| `define` のヘッダ | `report_unparsed_header` | `irml_parse_module` |
| `declare`、型定義、属性グループ、メタデータ、`module asm`、comdat | `report_unparsed` | `irml_parse_module` |
| グローバル変数 | `report_unparsed(..., implied)`（`emit_global` が返す `implied` を渡す） | `irml_parse_module` |

ヘッダ・サマリー・モジュールレベルの `<unparsed>` の行は検査しない。ヘッダの行は正規表現が値全体を取り出すため、サマリーとモジュールレベルの `<unparsed>` は行をそのまま残すためである。

### 2.9 後処理と出力

主ループの後、`irml_parse_module` は次を行う。

1. 最後のコードの行がサマリーの行だった場合（`last_was_summary`）、ファイル末尾のコメントだけの行（`carry_raw`）を `summary` に加え、`carry` を空にする
2. `summary` が空でなければ、ルートの最後に `<summary>` を作り、各行を `<line>` にする
3. 残った `carry`（ファイル末尾のコメントだけの行）を `<comment>` としてルートの最後に加える
4. すべての要素から XML 属性 `irml-implied`（`IMPLIED_ATTR`、3.5 節）を削除する
5. `missing_initializers`（4.8.56）で初期化子の無いグローバル変数の定義を探し、あれば `IRMLError` を送出する（仕様書 11 章、14.5 節）
6. `normalize_metadata_spacing`（4.9.2）で、文字列のまま入れたメタデータの中身の空白を IR出力処理の形にそろえる（仕様書 14.6 節）
7. `check_delimiters` で、要素の内容に仕様書 3.2 節の例外の外で区切り文字が無いかを確かめる。あれば `IRMLInternalError` を送出し、木は返さない（4.8.54）

`_run` は `xml_to_string` で文字列にして書き出したあと、`root.findall(".//unparsed")` で `<unparsed>` を集める。

### 2.10 呼び出しの木

主な関数の呼び出し関係を示す。同じ関数は 2 回目以降は詳細を省く。`(入れ子)` は関数の中で定義された関数を表す。

```
main（argparse の parse_args）
└─ _run
   ├─ irml_parse_module
   │  ├─ logical_lines
   │  │  ├─ escape_xml_invalid
   │  │  ├─ _escape_in_strings
   │  │  ├─ _scan
   │  │  ├─ continues (入れ子) ── _brace_depth, _body_brace, _depth, _top_level_has, _mask_strings, _scan,
   │  │  │                       _global_needs_more ── _mask_strings, read_type,
   │  │  │                       STATEMENT_START_RE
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
   │  ├─ (第 1 パス) strip_comment, typed_pointer_spans, TypeTable.add
   │  ├─ (主ループ)
   │  │  ├─ section (入れ子)
   │  │  ├─ ヘッダの行 ── _unquote, header_comments, place_comments
   │  │  ├─ module asm / comdat ── el, report_unparsed, place_comments
   │  │  ├─ 型定義 ── emit_type_definition ── struct_fields, render_type
   │  │  ├─ define
   │  │  │  ├─ emit_signature ── read_calling_conv, printed_calling_conv, _add_implied,
   │  │  │  │                    _signature_starts, _reaches_signature, strip_param_attributes,
   │  │  │  │                    read_type, describe_type, emit_param_attrs, emit_value,
   │  │  │  │                    _read_constant, _skip_token, emit_attrs, emit_metadata
   │  │  │  ├─ emit_function_body（行の番号 body_index を渡す）
   │  │  │  │  ├─ open_block / note_number / starts_instruction / flush (入れ子。flush が _CTX を設定)
   │  │  │  │  ├─ parse_instruction ── metadata_tail, _mask_strings
   │  │  │  │  ├─ _yields_value
   │  │  │  │  ├─ emit_instruction
   │  │  │  │  │  ├─ _HANDLERS[opcode] / _emit_binary / _emit_cast / _emit_generic
   │  │  │  │  │  ├─ build_flag_nodes ── optimization_flag_order
   │  │  │  │  │  ├─ emit_attrs, emit_metadata
   │  │  │  │  │  └─ report_unparsed
   │  │  │  │  ├─ emit_debug_record ── fill_metadata_value, report_unparsed
   │  │  │  │  ├─ emit_uselistorder ── describe_type, emit_value, report_unparsed
   │  │  │  │  └─ place_comments, lead_comments
   │  │  │  ├─ report_unparsed_header ── unconsumed_spans, written_slices, _append_unparsed
   │  │  │  └─ comment_element, place_comments, attach_comments
   │  │  ├─ declare ── emit_signature, report_unparsed
   │  │  ├─ uselistorder ── emit_uselistorder
   │  │  ├─ attributes ── emit_attribute_group ── attr_element, emit_string_attr, el
   │  │  ├─ メタデータ ── emit_metadata_value ── emit_mdtuple_elem, split_key_value
   │  │  └─ グローバル変数 ── emit_global ── render_type, render_value_type, describe_type,
   │  │                                    emit_value, emit_attrs, emit_metadata
   │  ├─ (後処理) comment_element
   │  ├─ missing_initializers（MISSING_INITIALIZER_XPATH。あれば IRMLError）
   │  ├─ normalize_metadata_spacing ── content_kind, canonical_metadata
   │  └─ check_delimiters ── delimiter_allowed ── content_kind（違反があれば IRMLInternalError）
   └─ xml_to_string
```

型と値の記述の関数は互いに再帰的に呼び合う。

```
render_type
├─ TypeTable.peel
├─ _render_core ── VECTOR_RE / struct_fields, emit_scalar_type, render_type（メンバーごと）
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

名前付きの型の定義を保持するクラスである（区切り `# named-type resolution`）。属性は `defs: dict[str, str]` の 1 つだけで、型名（`%struct.P` など、引用符を含めて書かれたとおり）から定義の右辺のテキスト（`{ i32, double }`、`<{ i8, i32 }>`、`opaque`）への辞書である。

| メソッド | 用途 | 使われている箇所 |
|---|---|---|
| `add(name, definition)` | 登録 | `irml_parse_module` の第 1 パス |
| `is_packed(name)` | パック構造体の型名か | `_render_core`、`_attach_initializer` |
| `peel(type_text)` | 配列の次元を剥がしてコア型を得る | `render_type`、`_render_core` |
| `dimension_steps(type_text)` | 次元と、各段で残る要素型を得る | `emit_len_info`、`_is_nested_array`、`_fill_value_info` |

インスタンスは `irml_parse_module` が 1 つ作り、ほぼすべての `emit_*` 関数と型・値の関数に引数 `table` として渡す。同じインスタンスはモジュール変数 `_TABLE` にも入る（3.6 節）。残余の検査の `unconsumed_spans` は `table.defs` の型名を消費済みとする。

### 3.2 `WrittenInt`

配列・ベクトルの要素数を表す `int` の派生クラスである（区切り `# named-type resolution`）。値は数としての値で、`text` 属性に書かれたとおりの文字列を持ち、`str()` は `text` を返す。`[u0x10 x i8]` の要素数は値 16 だが、XML には `u0x10` と書かれる（仕様書 14.6 節、7.2 節）。

`TypeTable.peel` と `dimension_steps` が `LEN_LITERAL` に一致した文字列から作る。`el()` は内容を `str(text)` で書くため、`<len>` には書かれたとおりの文字列が入る。`WrittenInt` 同士の演算の結果は通常の `int` になる。

### 3.3 `IRMLError`

`Exception` の派生クラスで、本仕様で誤りと定めた入力を受け取ったときに送出する（仕様書 14.5 節）。中身は無い。送出する箇所は次のとおりである。

| 送出する関数 | 条件 | 仕様書 |
|---|---|---|
| `irml_parse_module` | 型付きポインタがある | 7.3 節 |
| `emit_type_definition` | 型定義の右辺が構造体でも `opaque` でもない | 5.4 節 |
| `_check_struct_initializer` | 構造体の初期化子・定数の要素数、パックかどうか、要素の型が型と一致しない | 11 章、9.5 節 |
| `_attach_initializer` | 名前付きの構造体の初期化子だが、型定義が無いか不透明型 | 11 章 |
| `_drop_second_type` | 比較・二項演算の定数式の 2 つのオペランドの型が異なる | 9.5 節 |
| `_emit_unwind` | `unwind` の後が `to caller` でも `label %bb` でもない | 10.14 節 |
| `emit_target_ext` | ターゲット拡張型の名前が引用符で囲まれていない、型の引数が整数の引数より後にある、引数が型でも符号なし整数でもない | 7.3 節 |
| `attr_element`、`_uint` | `memory`、`nofpclass`、`allocsize`、`vscale_range`、`allockind` の引数の形が誤っている | 6.3 節 |
| `irml_parse_module` | ほかの文より後にある `source_filename`・`target` の行 | 4 章 |
| `irml_parse_module` | `}` の無い関数 | 8 章 |
| `emit_function_body` | 終端命令で終わらないブロック、ブロックの無い関数、関数内の `uselistorder` の後の命令・ラベル | 8 章 |
| `irml_parse_module`（`missing_initializers`） | 初期化子の無いグローバル変数の定義 | 11 章 |

`main` が捕捉して終了コード 1（`EXIT_INPUT_ERROR`）にする。

これとは別に、`IRMLInternalError`（`Exception` の派生クラスで、`IRMLError` の派生クラスではない）は、変換器が仕様書 3.2 節に反する XML を出力しそうになったときに `check_delimiters` が送出する（4.8.52〜4.8.54）。入力の誤りではなく変換器の誤りとして扱うため、`main` の `except Exception` が捕捉して終了コード 3（`EXIT_OTHER_ERROR`）にする。

### 3.4 `Instruction`

1 つの命令を分解した結果を入れるクラスである（区切り `# residual check`）。`__slots__` で属性を固定している。`parse_instruction` が作って埋め、`emit_instruction` と各変換関数が読む。`emit_constexpr` も、定数式を命令の変換関数に渡すためにこのクラスを作る。

| 属性 | 型 | 内容 | 設定する箇所 | 読む箇所 |
|---|---|---|---|---|
| `source` | `str` | コメントを除いた命令のテキスト。残余の検査の対象 | `parse_instruction`、`emit_constexpr` | `emit_instruction` |
| `result` | `str \| None` | `%x =` の `%x`。`%x =` が無く値を作る命令には `emit_function_body` が番号を入れる | `parse_instruction`、`emit_function_body` | 各変換関数（`<output>`） |
| `opcode` | `str` | opcode | `parse_instruction`、`emit_constexpr` | `emit_instruction`、`build_flag_nodes` など |
| `flags` | `list[str]` | 呼び出しの接頭辞（`tail` など）と、opcode の直後のフラグ（`nsw`、`volatile` など）。書かれた順 | `parse_instruction`、`emit_constexpr` | `build_flag_nodes` |
| `rest` | `str` | opcode とフラグ・順序・`syncscope`・`#N`・メタデータ添付を除いた残り。変換関数が読むオペランドの部分 | `parse_instruction`、`emit_constexpr` | 各変換関数 |
| `attrs` | `list[str]` | 属性グループ参照 `#N` | `parse_instruction`（行末）、`_emit_call_tail`（引数リストの後） | `emit_instruction`（`call` `invoke` `callbr` のときだけ `<attrs>` にする） |
| `metadata` | `list[tuple[str, str]]` | メタデータ添付 `(名前, 値)` の並び | `parse_instruction` | `emit_instruction` |
| `ordering` | `list[str]` | アトミック順序（`cmpxchg` では 2 つ） | `parse_instruction` | `emit_instruction` |
| `syncscope` | `str \| None` | `syncscope("...")` の中身 | `parse_instruction` | `emit_instruction` |

### 3.5 `IMPLIED_ATTR` と「暗黙に消費されたテキスト」

`IMPLIED_ATTR = "irml-implied"` は、残余の検査のためだけに要素に付ける XML 属性の名前である（区切り `# values`）。入力に書かれているが、出力の要素名やテキストには現れないテキストを、要素に記録する。`_emitted_pieces` はこの属性の値を改行で分け、それぞれを入力の消費に使う。属性は `irml_parse_module` の最後ですべて削除されるので、出力の XML には現れない。

属性を付ける箇所と値は次のとおりである。

| 付ける関数 | 付ける要素 | 値 | 理由 |
|---|---|---|---|
| `attr_element` | 引数を分解する属性（`memory` など、型を取る属性を除く） | 括弧の中の引数のテキスト | 引数が別の形の子要素に変わるため（`memory(read)` → 3 つの子要素） |
| `emit_constexpr` | 比較・二項演算の定数式の要素 | 2 つ目のオペランドの型 | 型を 1 回だけ出力するため（`_drop_second_type`） |
| `fill_value` | 集約定数を入れた値の要素 | 集約定数の中で 2 回書かれたメンバーの型（改行区切り） | 型と定数の両方に書かれる型を 1 回だけ出力するため |
| `build_flag_nodes` | `<flag>` | 他のフラグで表したフラグ（`fast` に含めた 7 つの fast-math フラグ、`inbounds` があるときの `nusw`） | IR出力処理と同じ形にまとめるため（仕様書 9.2 節） |
| `_emit_call`、`emit_signature`（`_add_implied` 経由） | 呼び出し・関数の要素 | 出力と異なる形で書かれた呼び出し規約（`ccc`、`cc 10` など） | `ccc` は出力せず、`cc 10` は `ghccc` と出力するため（仕様書 6.3 節） |
| `emit_inline_asm` | `<inline_asm>` | `asm` | キーワードが要素名で表されるため |
| `irml_parse_module` | `<module_asm>` | `module` と `asm` | 同上 |
| `emit_function_body` | 名前の無い引数に加えた `<value>` | 空文字列 | 空文字列は何も消費しないため、検査には影響しない。付ける目的はコードからは判断できない |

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

### 3.6 モジュール変数 `_TABLE`、`_PHYSICAL`、`_LINES`、`_WRITTEN`、`_CTX`、`_NORMALIZED_COUNT`、`_HANDLERS`

**`_TABLE`**（区切り `# attributes whose argument is decomposed`）：`TypeTable | None` で、初期値は `None`。`irml_parse_module` が冒頭で、そのモジュールの `TypeTable` を代入する（`global _TABLE`）。読むのは `attr_element` だけで、引数 `table` が与えられなかったときに使う。`attr_element` の呼び出し元（`emit_param_attrs` と `emit_attribute_group`）はいずれも `table` を渡さないため、型を取る属性（`byval(%struct.P)` など）の型の記述は常に `_TABLE` を使う。`_TABLE` も `None` のとき（`irml_parse_module` を経ずに呼んだ場合）は空の `TypeTable` を使う。

**`_PHYSICAL`**（区切り `# function / module level`、`logical_lines` の後）：`dict[int, str]`。`logical_lines` が呼ばれるたびに空にしてから埋める。キーは `logical_lines` が返すリストの添字、値は、その論理的な行がつながれも分けられもしなかった場合の物理的な行（`escape_xml_invalid` と `_escape_in_strings` の後、`normalize_spacing` と `normalize_names` の前）である。空行とコメントだけの行も記録される。読むのは `irml_parse_module` だけで、変数 `written` として、モジュールレベルの `<unparsed>` の `<line>`、`<summary>` の `<line>`、サマリーの前のコメントだけの行（`carry_raw`）に使う。記録が無い行では整形後の行を使う。`_TABLE` と同じく、同時に複数の変換を行うことは想定されていない。

**`_LINES`、`_WRITTEN`、`_CTX`**（区切り `# residual check`、`typed_pointer_spans` の後）：残余の検査で、`<unparsed>` に整形前のテキストを入れるための変数である（`written_slices`、仕様書 14.2 節）。いずれも同じオブジェクトの中身を書き換えて使う（`global` 宣言は無い）。

| 変数 | 型 | 内容 | 書き換える箇所 | 読む箇所 |
|---|---|---|---|---|
| `_LINES` | `list[str]` | `logical_lines` が返した論理的な行（整形後） | `irml_parse_module`（`_LINES[:] = lines`） | `written_slices` |
| `_WRITTEN` | `dict[int, tuple[str, list[int], list[int]]]` | 整形で変わった論理的な行の番号から、`(整形前の行, 位置の対応表 lo, 位置の対応表 hi)` への辞書。対応表は整形後の行の位置 0〜長さのそれぞれについて、それが表す整形前の行の位置の最小と最大を持つ。整形前の行とは `logical_lines` がつないだり分けたりした後、`normalize_line` に渡す前の行である | `logical_lines`（空にする）、`normalize_line`（記録する） | `written_slices` |
| `_CTX` | `list[int]` | いま変換している文を構成する論理的な行の番号（順に） | `irml_parse_module`（行ごとに `[i]`、`define` のヘッダの検査の前にヘッダの行の番号）、`emit_function_body`（命令ごとの `flush` と `uselistorder` の行） | `written_slices` |

**`_NORMALIZED_COUNT`**（区切り `# function / module level`、`normalize_line` の後）：`[int]` の 1 要素のリストで、`normalize_line` が次に処理する行の番号（`logical_lines` の結果の中の添字）を持つ。`logical_lines` が `normalize_line` を呼ぶ前に 0 に戻し、`normalize_line` が呼ばれるたびに 1 増やす。`_WRITTEN` のキーはこの値である。

**`_HANDLERS`**（区切り `# residual check` の末尾）：opcode から変換関数への辞書である。

| opcode | 変換関数 |
|---|---|
| `alloca` | `_emit_alloca` |
| `load` / `store` | `_emit_load` / `_emit_store` |
| `getelementptr` | `_emit_gep` |
| `call` `invoke` `callbr` | `_emit_call` |
| `ret` / `br` / `switch` / `indirectbr` | `_emit_ret` / `_emit_br` / `_emit_switch` / `_emit_indirectbr` |
| `icmp` `fcmp` | `_emit_cmp` |
| `phi` / `select` / `fneg` | `_emit_phi` / `_emit_select` / `_emit_fneg` |
| `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` | `_emit_aggregate` |
| `atomicrmw` / `cmpxchg` | `_emit_atomicrmw` / `_emit_cmpxchg` |
| `landingpad` | `_emit_landingpad` |
| `unreachable` | `_emit_unreachable` |
| `va_arg` | `_emit_va_arg` |
| `catchswitch` | `_emit_catchswitch` |
| `catchpad` `cleanuppad` | `_emit_funclet_pad` |
| `catchret` / `cleanupret` | `_emit_catchret` / `_emit_cleanupret` |

表に無い opcode は、`emit_instruction` では `BINARY_OPS` なら `_emit_binary`、`CAST_OPS` なら `_emit_cast`、それ以外（`fence`、`freeze`、`resume`、未知の opcode）は `_emit_generic` で変換する。`emit_constexpr` では、表に無ければ `BINARY_OPS` なら `_emit_binary`、それ以外は `_emit_cast` を使う。

### 3.7 語彙の定数表

IR のキーワードの集合である。いずれも `set`（一部は `frozenset` か `tuple`）で、モジュールの読み込み時に作られて変わらない。

**命令の分類**（区切り `# lexical helpers`）

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `CALL_PREFIXES` | `tail` `musttail` `notail` | `parse_instruction`（opcode の前の語を `flags` に入れる）、`build_flag_nodes`、`KNOWN_OPCODES`、`_STMT_START_RE` |
| `INSTR_FLAGS` | opcode の直後に書かれうる語：`nuw` `nsw` `exact` `inbounds` `inrange` `volatile` `atomic` `weak`、fast-math フラグ、`disjoint` `nneg` `samesign` `nusw` `inalloca` `swifterror` | `parse_instruction` |
| `BINARY_OPS` | 二項演算 18 個（仕様書 10.1 節） | `KNOWN_OPCODES`、`emit_instruction`・`emit_constexpr` の変換関数の選択 |
| `CAST_OPS` | キャスト 14 個（`ptrtoaddr` を含む、仕様書 10.2 節） | `KNOWN_OPCODES`、`emit_instruction` |
| `TERMINATORS` | 終端命令 11 個 | `KNOWN_OPCODES` だけ（ブロックの終わりの判定には別の `TERMINATOR_OPCODES` を使う） |
| `MEMORY_OPS` | `alloca` `load` `store` `fence` `cmpxchg` `atomicrmw` `getelementptr` | `KNOWN_OPCODES` だけ |
| `OTHER_OPS` | `icmp` `fcmp` `phi` `select` `call` `va_arg` `landingpad` `catchpad` `cleanuppad` 集約操作 `freeze` `fneg` | `KNOWN_OPCODES` だけ |
| `KNOWN_OPCODES` | 上の 5 つと `CALL_PREFIXES` の和 | `emit_function_body` の `starts_instruction`（行が新しい命令を始めるか）、`_STMT_START_RE` |
| `ATOMIC_ORDERINGS` | `unordered` `monotonic` `acquire` `release` `acq_rel` `seq_cst` | `parse_instruction` |
| `ATTRS_CARRIERS` | `call` `invoke` `callbr` | `emit_instruction`（空でも `<attrs>` を付ける命令、仕様書 9.3 節） |

**関数・グローバル変数の修飾と属性**

| 定数 | 区切り | 内容 | 使う箇所 |
|---|---|---|---|
| `LINKAGE_KEYWORDS` | lexical helpers | リンケージ、`dso_local` `dso_preemptable`、可視性、`dllimport` `dllexport`、`thread_local`、`unnamed_addr` `local_unnamed_addr`、`externally_initialized` | `emit_signature`（値を持たない修飾）、`emit_global`（`global` の前の修飾）、`MODIFIER_KEYWORDS` |
| `CCONV_KEYWORDS` | lexical helpers | 名前を持つ呼び出し規約（`preserve_nonecc` を含む） | `read_calling_conv`、`MODIFIER_KEYWORDS` |
| `PARAM_ATTR_KEYWORDS` | lexical helpers | 引数・戻り値の属性名 | `strip_param_attributes`、`GLOBAL_INLINE_ATTR_WORDS`、`GROUP_ATTR_KEYWORDS` |
| `FN_ATTR_KEYWORDS` | function / module level | 関数属性名（引数を取る `memory` `allocsize` `allockind` `alignstack` `vscale_range` を含む） | `inline_fn_attrs`、`emit_signature`、`logical_lines`（次の行が関数属性の語で始まるか）、`GLOBAL_INLINE_ATTR_WORDS`、`MODIFIER_KEYWORDS`、`GROUP_ATTR_KEYWORDS` |
| `LEGACY_FN_ATTRS` | attributes ... | LLVM 18.1 の IRパーサが `memory(...)` に置き換える古い関数属性（`readnone` `argmemonly` など） | `inline_fn_attrs`、`emit_signature`、`logical_lines`（同上）、`GLOBAL_INLINE_ATTR_WORDS` |
| `MODIFIER_KEYWORDS` | function / module level | `LINKAGE_KEYWORDS \| CCONV_KEYWORDS \| FN_ATTR_KEYWORDS` | `emit_signature`（引数リストの後の値を持たない修飾） |
| `GLOBAL_INLINE_ATTR_WORDS` | function / module level | `FN_ATTR_KEYWORDS \| PARAM_ATTR_KEYWORDS \| LEGACY_FN_ATTRS \| {align, alignstack}` | `emit_global`（初期化子の後にカンマ無しで書かれた属性の語） |
| `GROUP_ATTR_KEYWORDS` | function / module level | `FN_ATTR_KEYWORDS \| {allocsize, allockind, uwtable} \| PARAM_ATTR_KEYWORDS` | `emit_attribute_group`（空要素にする語） |
| `STRING_VALUED` | function / module level | `section` `partition` `gc` | `emit_signature` |
| `CONSTANT_VALUED` | function / module level | `prefix` `prologue` `personality` | `emit_signature` |
| `GLOBAL_SANITIZER_KEYWORDS` | function / module level | `no_sanitize_address` `no_sanitize_hwaddress` `sanitize_memtag` `sanitize_address_dyninit` | `emit_global` |
| `INLINE_ASM_FLAGS` | residual check | `sideeffect` `alignstack` `inteldialect` `unwind` | `emit_inline_asm` |
| `COMDAT_SELECTION_KINDS` | function / module level | `any` `exactmatch` `largest` `nodeduplicate` `samesize` | `COMDAT_DEF_RE` |
| `_GLUED_PAREN_WORDS` | function / module level | `(` を空白無しで続けて出力する語：`syncscope` `addrspace` `blockaddress` `comdat` `target` `alignstack` `uwtable` `dereferenceable` `dereferenceable_or_null` と `STRUCTURED_ATTRS` の語（長いものから並べる） | `SPACED_PAREN_RE` |
| `EXIT_OK` `EXIT_INPUT_ERROR` `EXIT_OTHER_ERROR` `EXIT_UNPARSED` | function / module level | 終了コード 0、1、2、3（本書 1.3 節） | `main`、`_run` |
| `DELIMITERS` | function / module level | 要素の内容の区切り文字：空白、タブ、改行、復帰、`,`、`;`、`\|`（仕様書 3.2 節） | `check_delimiters` |
| `UNQUOTED_STRING_TAGS` `METADATA_ANCESTORS` `FREE_TAGS` | function / module level | 区切り文字があってよい要素の名前：引用符を除いて文字列を入れる要素、祖先にあればメタデータの中身とする要素、入力を書かれたとおりに残す要素（`unparsed` `comment`） | `delimiter_allowed` |
| `MISSING_INITIALIZER_XPATH` | function / module level | 初期化子の無いグローバル変数の定義を選ぶ XPath（正規表現ではない）：`/LLVM-IRML/globals/global` のうち、`<kind>` が `global` か `constant`、子に `<external>` も `<extern_weak>` も無く、`<metadata>` と `<attrs>` の中を除いて子孫に `<value>` も `<value_info>` も無いもの | `missing_initializers` |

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
| `VALUE_OPCODES` | function / module level | `%x =` が無くても値を作る命令 | `_yields_value` |
| `TERMINATOR_OPCODES` | function / module level | 終端命令（内容は `TERMINATORS` と同じ） | `emit_function_body`（ラベル行の無いブロックの始まりの判定） |
| `CORE_TAGS` | attributes ... | コア型要素の名前 `var` `array` `vector` `structure` `packed_structure` | `_attach_initializer` |

**残余の検査**（区切り `# residual check`、仕様書 14.3 節）

| 定数 | 内容 | 使う箇所 |
|---|---|---|
| `STRUCTURAL_TOKENS` | 構造語 `x` `to` `label` `type` `attributes` `...` | `_clean_span` |
| `SEPARATORS` | `,=:*` | `_clean_span`（範囲の両端から落とす） |
| `BOOLEAN_ATTRS` | `vscale` `dynamic` | `_emitted_pieces`（値が `true` なら属性名を消費に使う） |
| `QUOTED_TEXT_TAGS` | `asm_string` `constraints` `module_asm` | `_emitted_pieces`（内容を引用符付きで消費に使う） |
| `QUOTED_CHILD_PARENTS` | `string_attr` | `_emitted_pieces`（この要素の子の内容を引用符付きで消費に使う） |

### 3.8 正規表現の定数

主な正規表現を示す。`LOCAL_RE`・`GLOBAL_RE`・`META_RE` は文字列で、他の正規表現に埋め込んで使う。

| 定数 | パターン（要旨） | 使う箇所 |
|---|---|---|
| `LOCAL_RE` / `GLOBAL_RE` / `META_RE` | `%名前` / `@名前` / `!名前`。名前は `[-a-zA-Z0-9_.$]+` か `"..."` | 各所 |
| `PRIMITIVE_TYPE_RE` | `void` `iN` `half` `bfloat` `float` `double` `fp128` `x86_fp80` `x86_mmx` `x86_amx` `ppc_fp128` `label` `metadata` `token` `ptr` `opaque` | `read_type` |
| `LEN_LITERAL` | 要素数：`\d+` か `u0x[0-9A-Fa-f]+` | `ARRAY_RE` `ARRAY_ONLY_RE` `VECTOR_RE` |
| `ARRAY_RE` | `[N x T]` と `<N x T>` | どこからも使われない（6 章） |
| `ARRAY_ONLY_RE` | `[N x T]` だけ | `TypeTable.peel`、`dimension_steps`、`is_aggregate_type` |
| `VECTOR_RE` | `<[vscale x] N x T>`（名前付きのグループ `vscale` `len` `elem`） | `_render_core`、`is_aggregate_type`、`_pointer_node` |
| `INT_LITERAL_RE` | `[-+]?\d+` か `[us]0x...` | `render_type`（`alloca` の要素数が整数リテラルか） |
| `STRING_ATTR_RE` / `ATTR_STRING_RE` | `"key"` か `"key"="value"`（前者は先頭に固定） | `strip_param_attributes` / `inline_fn_attrs`、`emit_signature`、`emit_global`、`emit_attribute_group` |
| `TAG_SAFE_RE` | XML の名前に使えない文字 `[^A-Za-z0-9_.\-]` | `sanitize_tag` |
| `PTR_ADDRSPACE_RE` | `ptr addrspace(N)` | `emit_scalar_type` |
| `TARGET_EXT_RE` | `target(...)` | `emit_target_ext`、`emit_scalar_type` |
| `BLOCKADDRESS_RE` / `GLOBAL_REF_RE` | `blockaddress(@f, %bb)` / `dso_local_equivalent @f`・`no_cfi @f` | `emit_special_constant` |
| `RESULT_RE` | 行頭の `%x =`（`%x` は名前か数字） | `parse_instruction`、`emit_function_body` |
| `ALIGN_RE` | `align N`（カンマで区切った 1 項目全体） | 各変換関数、`emit_global` |
| `METADATA_TAIL_RE` / `MD_ATTACH_NAME_RE` | 行末の `, !名前 値` / `, !名前 `（名前の後の空白は無くてもよい） | `metadata_tail` |
| `ATTR_GROUP_TAIL_RE` | 末尾の `#N` の並び | `parse_instruction`、`emit_global` |
| `COVERAGE_TOKEN_RE` | 残余の検査のトークン：文字列、`%@!#$` で始まる名前、語 | `coverage_tokens` |
| `LOCAL_PAT` | `LOCAL_RE` をコンパイルしたもの | `read_type`、`is_aggregate_type` |
| `GLOBAL_DEF_RE` | `@名前 =`（グローバル変数の定義の先頭） | `emit_global` |
| `IDENT_RE` | 識別子 `[A-Za-z_][A-Za-z0-9_]*` | `parse_instruction` |
| `LOWER_WORD_RE` | 小文字の語 `[a-z_][a-z_0-9]*` | `strip_param_attributes` |
| `TARGET_TYPE_RE` | `target(` | `read_type` |
| `EMPTY_ARRAY_RE` / `EMPTY_STRUCT_RE` | `[ ]` / `{ }`・`<{ }>` | `empty_aggregate` |
| `SPLAT_RE` | `splat(...)` | `emit_special_constant` |
| `CONSTEXPR_OP_RE` | 定数式の演算子の語（後ろに名前の文字が続かない小文字の語） | `_constexpr_parts` |
| `MD_STORAGE_WORD_RE` | `!` の前の語（`distinct`、`DIFile` などの型の語） | `irml_parse_module` |
| `MD_NODE_START_RE` | `!名前(`（メタデータノードの始まり） | `emit_metadata_value` |
| `TYPED_POINTER_RE` | 型の後の `*`（`addrspace(N)` を挟んでもよい） | `typed_pointer_spans` |
| `INLINE_ASM_RE` | `asm 語... "文字列", "文字列"` | `emit_inline_asm` |
| `LABEL_RE` | `名前:` だけの行 | `emit_function_body` |
| `MODULE_ID_RE` / `FUNC_ATTRS_RE` | `ModuleID = '...'` / `Function Attrs: ...`（コメントの中身） | `irml_parse_module` |
| `HEADER_LINE_RE` | `source_filename = "..."` / `target 名前 = "..."` | `irml_parse_module` |
| `WORD_AT_RE` / `TOKEN_AT_RE` | 語 `[A-Za-z_][-A-Za-z0-9_.]*` / 空白・カンマ・括弧以外の連続 | 各所 / `_read_constant`、`_skip_token` |
| `CC_NUMBER_RE` | `ccN` | `read_calling_conv` |
| `DEBUG_RECORD_RE` / `USELISTORDER_RE` | `#dbg_名前(` / `uselistorder` `uselistorder_bb` | `emit_function_body` ほか |
| `GLOBAL_INLINE_ATTR_TAIL_RE` / `GLOBAL_STRING_ATTR_TAIL_RE` | 末尾の属性の語（` align 4`、` memory(...)`）/ 末尾の文字列属性 | `emit_global` |
| `MODULE_ASM_RE` / `COMDAT_DEF_RE` / `SUMMARY_ENTRY_RE` / `TYPE_DEF_RE` | `module asm "..."`（`asm` と `"` の間の空白は無くてもよい） / `$c = comdat 種別` / `^N =` / `%名前 = type ...` | `irml_parse_module` |
| `XML_INVALID_RE` | XML 1.0 に書けない制御文字 | `escape_xml_invalid` |
| `ASSIGN_SPLIT_RE` / `CODE_AND_LABEL_RE` / `LABEL_AND_CODE_RE` | 行の途中の `%x =`（空白は無くてもよい） / `命令 ラベル:` / `ラベル: 命令` | `_split_assignments` / `logical_lines`、`_split_body_text` |
| `_STMT_START_RE` | 名前の文字などの直後でない opcode の語（`tail call` などを含む） | `_split_unassigned` |
| `METADATA_DEF_SPLIT_RE` / `GLOBAL_DEF_SPLIT_RE` | 行の途中の `!名前 =` / `@名前 =`（`=` の後の空白は無くてもよい） | `_split_metadata_defs` / `_split_global_defs` |
| `NAME_CHAR_RE` / `BARE_NAME_RE` | 引用符の要らない名前の文字（バイト列用）/ 引用符無しの名前 | `printed_name` / `_name_segments` |
| `GLUED_X_RE` / `GLUED_INT_RE` / `GLUED_KW_RE` | `16x ` / `i16-1` / `fmul<`・`inbounds%T` のように空白の無い字句の境目（`GLUED_KW_RE` は語の直後の `<` `[` `{` `%` `@` `!`）。前に名前の一部の文字が無いこと（`_NOT_AFTER`）を条件とする | `normalize_spacing`、`_spacing_segments` |
| `GLUED_STR_RE` | 語の直後の `"`（`asm"nop"`、`section".x"`。`c"` は除く） | `normalize_spacing`、`_spacing_segments` |
| `SPACED_PACKED_RE` | `< {` と `} >` の間の空白 | `normalize_spacing`、`_spacing_segments` |
| `SPACED_PAREN_RE` | `_GLUED_PAREN_WORDS` の語か `!大文字...`（`!DIExpression` など）と `(` の間の空白 | `normalize_spacing`、`_spacing_segments` |
| `_KW_BEFORE` / `_KW_AFTER` | 語の前後の否定の先読み・後読み（前が名前の文字か `%` `@` `!` `#` `^` `"` でない / 後ろが名前の文字でない）。語が 1 つの字句であることを表し、`=` `,` `(` などに続けて書かれた語にも一致する | `logical_lines`（入れ子の `continues`）、`_global_needs_more`、`emit_global`、`_yields_value` |
| `TOP_LEVEL_NAME_ONLY_RE` | `%` `@` `$` `!` `^` に続く名前（`"..."` か `[-A-Za-z$._0-9\\]+`。`\` を含むのは、メタデータの名前に `\XX` のエスケープが書けるため）。`fullmatch` で、行全体が名前だけかを調べる | `logical_lines`（入れ子の `continues`） |
| `STATEMENT_START_RE` | 先頭の空白の後の、モジュールレベルの文の始まり：`declare` `define` `module` `attributes` `uselistorder_bb` `uselistorder` `target` `source_filename` の語（後ろが名前の文字でない）、または `%` `@` `$` `!` `^` に続く名前（`"..."` か `[-A-Za-z$._0-9\\]+`）と、空白を挟んでもよい `=`。コードのコメントは根拠として LLVM 18.1.3 の `LLParser.cpp` の `parseTopLevelEntities` と `parseTargetDefinitions` を挙げる | `logical_lines`（入れ子の `continues`。`_global_needs_more` の文につなぐかの判定） |

---

## 4. 関数ごとの解説

各関数について、シグネチャ、役割、処理内容、呼び出し元と呼び出し先を記す。呼び出し元と呼び出し先には、このファイルの関数・クラスだけを挙げる（`re` や `etree` の関数、`str` のメソッドは挙げない）。`_HANDLERS` を通じた呼び出しは「`emit_instruction`（`_HANDLERS` 経由）」のように書く。入れ子の関数は、それを含む関数の項で述べる。

### 4.1 lexical helpers

文字列リテラル・括弧・カンマを扱う低水準の関数と、型と引数属性の読み取りである。ほとんどの関数が `skip_string` を使って文字列リテラルの中を読み飛ばす。これにより、文字列の中の `;` `,` `(` などが構文の記号と取り違えられない。

#### 4.1.1 `skip_string(s: str, i: int) -> int`

**役割**　`s[i]` の `"` から始まる文字列リテラルの終わりの次の位置を返す。

**処理内容**　`i + 1` から次の `"` を探し、その次の位置を返す。`"` が見つからなければ `len(s)` を返す。`\` は `"` を打ち消さない。LLVM 18.1 の `LLLexer::ReadString` と同じく、文字列は最初に現れる `"` で終わる（仕様書 14.6 節の最後の段落）。

**呼び出し元**　`strip_comment`、`match_bracket`、`split_top_level`、`top_level_paren_spans`、`bracket_delta`、`find_top_level_word`、`emit_target_ext`、`_mask_strings`、`emit_signature`、`_read_constant`、`_skip_token`、`split_key_value`、`_depth`、`_brace_depth`、`_top_level_has`、`_in_string`、`_body_brace`、`_closing_brace`、`_name_segments`　**呼び出し先**　なし

#### 4.1.2 `strip_comment(line: str) -> tuple[str, str]`

**役割**　1 行をコード部分とコメント部分に分ける。

**処理内容**　`;` が無ければ `(line, "")` を返し、`"` が無ければ最初の `;` で分けて返す（走査しない）。それ以外は先頭から走査し、`"` なら `skip_string` で文字列を飛ばす。文字列の外の最初の `;` で分け、`(line[:i], line[i+1:])` を返す。コメント部分は `;` を含まない。`;` が無ければ `(line, "")` を返す。呼び出し元は、コメントがあったかどうかを `len(code) < len(line)` で判定する（コメントが空文字列の `;` だけの行も区別するため）。

**呼び出し元**　`typed_pointer_spans`、`written_slices`、`emit_function_body`、`normalize_spacing`、`_spacing_segments`、`_name_segments`、`irml_parse_module`　**呼び出し先**　`skip_string`

#### 4.1.3 `match_bracket(s: str, i: int) -> int`

**役割**　`s[i]` の開き括弧に対応する閉じ括弧の次の位置を返す。

**処理内容**　`s[i]` の種類（`(` `[` `{` `<` のいずれか）に対応する閉じ括弧を `CLOSE_BRACKETS` から求め、同じ種類の括弧だけを数えて深さが 0 に戻った位置の次を返す。他の種類の括弧は数えない。文字列は `skip_string` で飛ばす。閉じなければ `len(s)` を返す。`s[i]` が開き括弧でなければ `OPEN_BRACKETS.index` が `ValueError` を送出する。

**呼び出し元**　`read_type`、`strip_param_attributes`、`top_level_paren_spans`、`attr_element`、`inline_fn_attrs`、`_constexpr_parts`、`_split_callee`、`_emit_call_tail`、`_emit_catchswitch`、`_emit_funclet_pad`、`_read_constant`、`_skip_token`、`emit_signature`、`emit_debug_record`、`emit_metadata_value`、`render_value_type`、`emit_global`、`emit_attribute_group`、`_body_brace`　**呼び出し先**　`skip_string`

#### 4.1.4 `split_top_level(s: str, sep: str = ",") -> list[str]`

**役割**　括弧と文字列の外にある区切り文字で文字列を分ける。

**処理内容**　`(` `[` `{` `<` で深さを 1 増やし、`)` `]` `}` `>` で 1 減らす（種類を区別しない）。深さ 0 の `sep` で区切り、各部分を `strip()` して返す。文字列リテラルは `skip_string` でまとめて 1 部分に入れる。末尾の部分は、空でないか、それまでに 1 つ以上の部分があれば加える。したがって空文字列は `[]`、`"a,"` は `["a", ""]` になる。呼び出し元の多くは空の部分を読み飛ばす。

`<` `>` も括弧として数えるため、ベクトル型 `<4 x i32>` やパック構造体 `<{ ... }>` の中のカンマでは区切らない。LLVM 18.1 の IR には比較の演算子としての `<` `>` は無い。

**呼び出し元**　37 の関数（`struct_fields`、`attr_element`、`emit_target_ext`、`_struct_literal_items`、`_attach_initializer`、`_drop_second_type`、`fill_metadata_value`、`_fill_value_info`、命令の変換関数の多く、`emit_func_type`、`_emit_bundles`、`emit_signature`、`emit_debug_record`、`emit_uselistorder`、`emit_metadata_value`、`render_value_type`、`emit_global`、`irml_parse_module` など）　**呼び出し先**　`skip_string`

#### 4.1.5 `top_level_paren_spans(s: str) -> list[tuple[int, int]]`

**役割**　`[ ]` と `{ }` の中に無い `( ... )` の組の位置をすべて返す。呼び出しの引数リストを探すために使う。

**処理内容**　走査中に `"` は `skip_string`、`[` と `{` は `match_bracket` で丸ごと飛ばす。`(` が来たら `match_bracket` で閉じ括弧を求め、`(開始, 終了の次)` を記録してその先へ進む。したがって入れ子の `( )` は外側の組だけが返る。operand bundle `[ "tag"(...) ]` や集約定数の中の括弧は返らない。`<` は飛ばさないが、`<{` の `{` が飛ばされる。

**呼び出し元**　`_split_callee`　**呼び出し先**　`match_bracket`、`skip_string`

#### 4.1.6 `bracket_delta(code: str) -> int`

**役割**　文字列の中の括弧の開きと閉じの差を返す。

**処理内容**　文字列リテラルを飛ばし、`(` `[` `{` を +1、`)` `]` `}` を −1 として数える。`<` `>` は数えない（後述の `_depth` は数える）。

**呼び出し元**　`emit_function_body`（集めている命令の括弧が閉じているか）　**呼び出し先**　`skip_string`

#### 4.1.7 `_is_name_char(c: str) -> bool`

**役割**　1 文字が、キーワードや名前の一部になれる文字（英数字と `-` `$` `.` `_`）かを返す。LLVM の字句解析器はこれ以外の文字で語を終えるので、語の前後がこれ以外の文字なら、その語は 1 つの字句である。docstring は LLVM の `isLabelChar` を挙げる。

**呼び出し元**　`find_top_level_word`　**呼び出し先**　なし

#### 4.1.8 `find_top_level_word(s: str, word: str) -> int`

**役割**　括弧と文字列の外に 1 つの字句として現れる `word` のうち、最後のものの位置を返す。無ければ −1。

**処理内容**　すべての種類の括弧で深さを数え、深さ 0 で `word` が始まる位置のうち、前の文字が名前の文字（`_is_name_char`）でも `%` `@` `!` `#` `^` `"` でもなく、後ろの文字が名前の文字でないものを探す。文字列の端は条件を満たす。したがって `)to i64` のように空白を挟まない `to` も見つかり、`%to` や `@x.to` の中の `to` は見つからない。見つかるたびに位置を更新するので、最後のものが返る。キャストの `to` を探すのに使う。定数式のオペランドの中の `to`（`inttoptr (i64 add (i64 ptrtoint (ptr @g to i64), i64 8) to ptr)` の内側の `to`）は括弧の中にあるため対象にならない。

**呼び出し元**　`_emit_cast`　**呼び出し先**　`skip_string`、`_is_name_char`

#### 4.1.9 `read_type(s: str, i: int = 0) -> tuple[str | None, int]`

**役割**　`s[i]` から始まる 1 つの型を読み、`(型のテキスト, 次の位置)` を返す。オペランドの型、戻り値型、要素の型など、型と値を分けるすべての箇所で使う。

**処理内容**

1. 空白を飛ばす。文字列の終わりなら `(None, i)` を返す
2. 先頭の文字で型の始まりを読む
    - `{` `[` `<`：`match_bracket` で括弧の終わりまで（構造体・配列・ベクトル・パック構造体）
    - `%`：`LOCAL_RE` に一致する名前（名前付きの型）。一致しなければ `(None, 開始位置)`
    - `target(`：ターゲット拡張型。`(` から `match_bracket` で終わりまで
    - それ以外：`PRIMITIVE_TYPE_RE`（`void` `i32` `ptr` など）。一致しなければ `(None, 開始位置)`
3. 続く接尾辞を繰り返し読む
    - `*`：型付きポインタ（`i8*`）
    - `addrspace(N)` の後に `*`：型付きポインタ（`i32 addrspace(1)*`）
    - 読んだ型が `ptr` で、`addrspace(N)` が続く：`ptr addrspace(N)`（`*` は続かない）
    - `( ... )` の後に `*` か `addrspace` が続く：関数型へのポインタ（`void (i32)*`）
4. 読んだ範囲を `strip()` して返す

関数型 `void (i32)` は、後ろに `*` が無いため `void` だけを読み、次の位置は `(` の前になる。呼び出し元（`render_value_type`、`attr_element`）は、残りが `( ... )` だけであることで関数型を見分ける。型付きポインタを読めるのは型を正しく区切るためであり、型付きポインタは第 1 パスで `IRMLError` になる（2.3 節）。

型として読めないもの（`0`、`true`、`%x` を値として読んだ場合など）では、`%x` は名前付きの型として読まれる点に注意する。呼び出し元は、型と値の両方が書かれる位置でだけ使う。

**呼び出し元**　38 の関数（`attr_element`、`emit_target_ext`、`_attach_initializer`、`_check_struct_initializer`、`_drop_second_type`、`emit_special_constant`、`fill_metadata_value`、`_is_nested_array`、`_fill_value_info`、`emit_typed_value`、命令の変換関数の多く、`_call_head_starts`、`_split_callee`、`_signature_starts`、`emit_signature`、`emit_uselistorder`、`emit_mdtuple_elem`、`render_value_type`、`emit_global`、`_global_needs_more` など）　**呼び出し先**　`match_bracket`

#### 4.1.10 `strip_param_attributes(text: str) -> tuple[list[tuple[str, object]], str]`

**役割**　`noundef align 8 %p` のような文字列の先頭から引数属性（戻り値属性）を取り出し、`(属性の並び, 残り)` を返す（仕様書 6.4 節）。

**処理内容**　先頭から次を繰り返す。

1. `STRING_ATTR_RE` に一致すれば（`"foo"` か `"k"="v"`）、`(STRING_ATTR, (キー, 値または None))` を加える
2. 先頭の語（`[a-z_][a-z_0-9]*`）が `PARAM_ATTR_KEYWORDS` に無ければ終わる
3. 語の後に `(` があれば、括弧の中身を値として `(語, 中身)` を加える（`dereferenceable(4)`、`byval(%struct.P)`、`align(8)`）
4. 語が `align` `alignstack` `dereferenceable` `dereferenceable_or_null` で、空白と数字が続けば、`(語, 数字)` を加える（`align 8`）
5. それ以外は値の無い属性 `(語, "")` を加える

属性の並びは書かれた順のままである。値（`%p` など）が `%` や `@` で始まれば 2 の条件で止まるので、値の名前が属性名と取り違えられることはない。

**呼び出し元**　`emit_typed_value`、`_pointer_node`、`_call_head_starts`、`_split_callee`、`_signature_starts`、`emit_signature`　**呼び出し先**　`match_bracket`

---

### 4.2 named-type resolution

#### 4.2.1 `class WrittenInt(int)`

**役割**　書かれたとおりの文字列を保つ要素数（3.2 節）。

**呼び出し元（生成する箇所）**　`TypeTable.peel`、`TypeTable.dimension_steps`

#### 4.2.2 `WrittenInt.__new__(cls, text: str)`

**役割**　要素数の文字列から作る。

**処理内容**　`text` が `u0x` で始まれば 4 文字目以降を 16 進として、それ以外は 10 進として値を求め、`int` として作ったうえで `text` 属性に元の文字列を入れる。`s0x` の形は扱わない（要素数は符号なし整数なので `LEN_LITERAL` が `u0x` だけを受け付けるため、この形が渡されることはない）。

**呼び出し元**　`WrittenInt(...)` の形で上記の 3 メソッド　**呼び出し先**　なし

#### 4.2.3 `WrittenInt.__str__(self) -> str`

**役割**　書かれたとおりの文字列 `self.text` を返す。`el()` が内容を `str()` で書くため、`<len>u0x10</len>` のように出力される（仕様書 14.6 節）。

**呼び出し元**　`str()` を通じて `el` など　**呼び出し先**　なし

#### 4.2.4 `struct_fields(type_text: str) -> list[str] | None`

**役割**　構造体型のテキストからフィールドの型の並びを返す。構造体でなければ `None`。

**処理内容**　`<{ ... }>` なら外側の `<` `>` を除く。`{ ... }` でなければ `None` を返す。`{` `}` の中を `split_top_level` で分け、空でない部分を返す。`{}` は空のリストになり、`None` とは区別される。名前付きの型（`%struct.P`）は展開しないので `None` になる。

**呼び出し元**　`is_aggregate_type`、`_render_core`、`_attach_initializer`、`emit_type_definition`　**呼び出し先**　`split_top_level`

#### 4.2.5 `class IRMLError(Exception)`

**役割**　変換を中止する入力の誤り（3.3 節、仕様書 14.5 節）。メソッドを持たない。

**呼び出し元（送出する箇所）**　`_uint`、`attr_element`、`emit_target_ext`、`_check_struct_initializer`、`_attach_initializer`、`_drop_second_type`、`_emit_unwind`、`emit_type_definition`、`irml_parse_module`。捕捉するのは `main`

#### 4.2.6 `class TypeTable`

**役割**　名前付きの型の定義の表（3.1 節）。

**呼び出し元（生成する箇所）**　`irml_parse_module`（モジュールごとに 1 つ）。`attr_element`、`emit_target_ext`、`emit_metadata_value` は、`table` が与えられないときに空の `TypeTable()` を作る

#### 4.2.7 `TypeTable.__init__(self) -> None`

**役割**　空の辞書 `self.defs` を作る。

#### 4.2.8 `TypeTable.add(self, name: str, definition: str) -> None`

**役割**　型名と定義の右辺を、それぞれ `strip()` して登録する。同じ名前が 2 回あれば後のもので上書きする。

**呼び出し元**　`irml_parse_module`（第 1 パス）　**呼び出し先**　なし

#### 4.2.9 `TypeTable.is_packed(self, name: str) -> bool`

**役割**　`name` がパック構造体 `<{ ... }>` として定義されているかを返す（仕様書 5.2 節、5.5 節）。

**処理内容**　定義の右辺が `<{` で始まれば真。登録されていない名前は偽。

**呼び出し元**　`_render_core`、`_attach_initializer`　**呼び出し先**　なし

#### 4.2.10 `TypeTable.peel(self, type_text: str | None) -> tuple[list[int], str]`

**役割**　配列の次元を外側から剥がし、`(次元の並び, コア型)` を返す（仕様書 7.1 節）。

**処理内容**　`ARRAY_ONLY_RE`（`[N x T]`）に一致する間、`N` を `WrittenInt` にして加え、`T` に進む（最大 64 段）。ベクトル・構造体・名前付きの型では止まり、名前付きの型も展開しない。`[2 x %class.bm1]` は `([2], "%class.bm1")` になる。

**呼び出し元**　`render_type`、`_render_core`（ベクトルの要素型）　**呼び出し先**　`WrittenInt`

#### 4.2.11 `TypeTable.dimension_steps(self, type_text: str | None) -> tuple[list[tuple[int, str]], str]`

**役割**　`peel` と同じく配列の次元を剥がし、各段で残る要素型も返す。

**処理内容**　`[10 x [6 x double]]` は `([(10, "[6 x double]"), (6, "double")], "double")` になる。剥がし方は `peel` と同じ。

**呼び出し元**　`emit_len_info`、`_is_nested_array`、`_fill_value_info`　**呼び出し先**　`WrittenInt`

---

### 4.3 XML helpers

#### 4.3.1 `sanitize_tag(name: str) -> str`

**役割**　文字列を XML の要素名として使える形にする（仕様書 15 章）。

**処理内容**　前後の空白を除き、`TAG_SAFE_RE`（英数字・`_` `.` `-` 以外）を `_` に置き換える。結果が空か、先頭が英字か `_` でなければ、先頭に `_` を付ける。

**呼び出し元**　`el`、`attr_element`、`emit_value`、`emit_typed_value`、`build_flag_nodes`、`emit_instruction`、`emit_signature`、`emit_debug_record`、`emit_metadata_value`　**呼び出し先**　なし

#### 4.3.2 `el(parent: etree._Element, tag: str, text=None) -> etree._Element`

**役割**　`parent` に子要素を加えて返す。ほぼすべての要素はこの関数で作る。

**処理内容**　`sanitize_tag(tag)` を名前とする子要素を `etree.SubElement` で加える。`text` が `None` でなく、`str(text)` が空でなければ、それを内容とする。空文字列を渡すと空要素になる（`<constraints/>` など）。

**呼び出し元**　約 50 の関数（型・値・命令・モジュールレベルの要素を作る関数のほとんど）　**呼び出し先**　`sanitize_tag`

---

### 4.4 attributes whose argument is decomposed

区切りの見出しは属性についてのものだが、この区切りには、属性の要素化（4.4.1〜4.4.7）に続いて、型の記述（4.4.8〜4.4.15）と、グローバル変数の初期化子の配置（4.4.16〜4.4.20）の関数も置かれている。

#### 4.4.1 `_uint(text: str, what: str) -> str`

**役割**　属性の引数が符号なし整数であることを確かめ、10 進の文字列にして返す。

**処理内容**　前後の空白を除いた `text` が `\d+` でなければ、`what` を添えて `IRMLError` を送出する。そうであれば `str(int(t))` を返すので、先頭の 0 は落ちる（`007` → `7`）。

**呼び出し元**　`attr_element`（`allocsize`、`vscale_range`）　**呼び出し先**　`IRMLError`

#### 4.4.2 `attr_element(name: str, content: str | None, table: TypeTable | None = None) -> etree._Element`

**役割**　1 つの属性を、親を持たない要素として作る。`STRUCTURED_ATTRS` の属性は引数を子要素に分解する（仕様書 6.3 節「引数を分解する属性」、6.4 節、13 章）。

**処理内容**　要素名は `sanitize_tag(name)`。`c` は `content` の前後の空白を除いたもの。

- `name` が `STRUCTURED_ATTRS` に無いか、`c` が空：`c` を内容とする（空なら空要素）。`uwtable(sync)` → `<uwtable>sync</uwtable>`、`align 8` → `<align>8</align>`、`noundef` → `<noundef/>`
- `TYPE_ATTRS`（`byval` など）：`c` が `型 ( ... )` の形、すなわち関数型なら、子要素 `<type>` を作って `render_value_type` で `<function>` を置く。それ以外は `describe_type(node, c, tbl)` で `<type>` を置く（仕様書 6.4 節、7.10 節）。`tbl` は `table`、なければ `_TABLE`、それもなければ空の `TypeTable`
- `memory`：`split_top_level` で項目に分け、各項目を `(?:(argmem|inaccessiblemem)\s*:\s*)?(\w+)` で読む。種類が `MOD_REF_KINDS` に無ければ `IRMLError`。場所の無い項目（既定の種類）は 3 つの場所すべてをその種類にする。場所のある項目の後に場所の無い項目が来れば `IRMLError`。最後に `<default>` `<argmem>` `<inaccessiblemem>` をこの順にすべて出力する（初期値は `none`）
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

**呼び出し元**　`emit_typed_value`、`_pointer_node`、`_emit_call`（`<ret_attrs>`）、`emit_signature`（`<ret_attrs>` と `<arg>`）　**呼び出し先**　`emit_string_attr`、`attr_element`

#### 4.4.4 `inline_fn_attrs(text: str) -> tuple[list[str], str]`

**役割**　呼び出しの引数リストの後に書かれた部分（`tail`）の先頭から、属性グループ参照 `#N` と、直接書かれた関数属性を読み進める（仕様書 10.7 節「引数の後の関数属性」）。

**処理内容**　空白を飛ばしながら次を繰り返し、どれにも当てはまらないもの（operand bundle の `[`、`to label` など）で止まる。

- `#\d+`：`groups` に加える
- `"`：`ATTR_STRING_RE` に一致する文字列属性を読み飛ばす
- 語：`FN_ATTR_KEYWORDS` か `LEGACY_FN_ATTRS` にあれば読み飛ばす。直後に `(` があれば括弧の終わりまで飛ばす

`(groups, 残り)` を返す。直接書かれた関数属性は LLVM 18.1 の IR出力処理が出力しない形なので、要素を作らずに読み飛ばすだけである。読み飛ばしたテキストは出力のどこにも現れないため、残余の検査で `<unparsed>` として報告される（仕様書 6.3 節、10.7 節、14 章）。

**呼び出し元**　`_emit_call_tail`　**呼び出し先**　`_skip_ws`、`match_bracket`

#### 4.4.5 `emit_string_attr(parent: etree._Element, key: str, value: str | None) -> etree._Element`

**役割**　文字列属性を `<string_attr><key>..</key>[<value>..</value>]</string_attr>` として加える（仕様書 13 章、6.4 節）。

**処理内容**　`<key>` の内容は `key`（空なら空要素）。`value` が `None` でなければ `<value>` を加える（空文字列なら空要素 `<value/>`）。`"key"` と `"key"=""` はこの違いで区別される。キーと値は `el` を通さずに `etree.SubElement` で作るので、要素名の変換は無い。

**呼び出し元**　`emit_param_attrs`、`emit_attribute_group`　**呼び出し先**　なし

#### 4.4.6 `emit_metadata(parent: etree._Element, items: list[tuple[str, str]]) -> etree._Element`

**役割**　メタデータ添付の並びを `<metadata>` にする（仕様書 9.4 節）。項目が無くても `<metadata/>` を作る。

**処理内容**　項目ごとに `<data><name>名前</name><value>値</value></data>` を加える。値はその場に書かれたノード（`!{...}`、`!DILocation(...)`）でも書かれたとおりの文字列である。

**呼び出し元**　`emit_instruction`、`emit_signature`、`emit_global`　**呼び出し先**　`el`

#### 4.4.7 `emit_attrs(parent: etree._Element, groups: list[str]) -> etree._Element`

**役割**　属性グループ参照の並びを `<attrs><attribute>#N</attribute>...</attrs>` にする（仕様書 9.3 節）。空でも `<attrs/>` を作る。

**呼び出し元**　`emit_instruction`、`emit_signature`、`emit_global`　**呼び出し先**　`el`

#### 4.4.8 `emit_len_info(node, type_text, table, leading=None) -> etree._Element`

シグネチャ：`emit_len_info(node: etree._Element, type_text: str | None, table: TypeTable, leading: int | None = None) -> etree._Element`

**役割**　型の次元ごとに `<len>` を並べた `<len_info>` を加える（仕様書 7.2 節、11.1 節）。要素型は呼び出し元が `<len_info>` の兄弟として加える。

**処理内容**　`table.dimension_steps(type_text)` の次元を並べる。`leading` があれば先頭に加える。次元が 1 つも無ければ `[1]` とする。引数 `leading` を渡す呼び出しは無い。

**呼び出し元**　`_fill_value_info`　**呼び出し先**　`TypeTable.dimension_steps`、`el`

#### 4.4.9 `emit_target_ext(parent: etree._Element, text: str, table: TypeTable | None) -> etree._Element`

**役割**　ターゲット拡張型 `target("名前", 型..., 整数...)` を `<target_ext>` にする（仕様書 7.3 節）。

**処理内容**

1. `TARGET_EXT_RE` で括弧の中を取り出し、`split_top_level` で引数に分ける
2. 最初の引数が `"..."` の 1 つの文字列でなければ `IRMLError`
3. `<target_ext>` を作り、`<name>` に引用符を除いた名前を入れる
4. 残りの引数のうち `\d+` は整数の引数とする。整数の引数の後に整数でない引数が来れば `IRMLError`。整数でない引数は `read_type` で読み、型として読めないか型の後ろに何か残れば `IRMLError`
5. 型の引数があれば `<type_params>` を作り、引数ごとに `render_type` でコア型要素を置く。整数の引数があれば `<int_params>` を作り、`<int>` を並べる

**呼び出し元**　`emit_scalar_type`　**呼び出し先**　`split_top_level`、`skip_string`、`IRMLError`、`el`、`read_type`、`render_type`、`TypeTable`

#### 4.4.10 `emit_scalar_type(parent, text, tag="type", table=None) -> etree._Element`

シグネチャ：`emit_scalar_type(parent: etree._Element, text: str | None, tag: str = "type", table: TypeTable | None = None) -> etree._Element`

**役割**　スカラ型を `<type>` の文字列として加える（仕様書 7.3 節、7.10 節）。

**処理内容**

- `ptr addrspace(N)`（`PTR_ADDRSPACE_RE`）：`<type>ptr</type>` を加え、その兄弟として `<addrspace>N</addrspace>` を加える
- `target(...)`：`<type>` を作り、その中に `emit_target_ext` で `<target_ext>` を置く
- それ以外：テキストを内容とする `<type>`（空なら空要素）

要素名は `tag` で変えられるが、`tag` に既定値以外を渡す呼び出しは無い。返すのは `<type>` の要素である（`<addrspace>` ではない）。

**呼び出し元**　`describe_type`、`_element_type`、`_render_core`　**呼び出し先**　`el`、`emit_target_ext`

#### 4.4.11 `is_aggregate_type(text: str | None) -> bool`

**役割**　型が配列・ベクトル・名前の無い構造体（パック構造体を含む）・名前付きの型のいずれかであるかを返す。

**処理内容**　`ARRAY_ONLY_RE`、`VECTOR_RE`、`struct_fields(t) is not None`、`LOCAL_RE` の全体一致のいずれかが成り立てば真。名前付きの型はすべて構造体とみなす（LLVM 18.1 の型定義は構造体だけであるため、仕様書 5.4 節）。

**呼び出し元**　`describe_type`、`_element_type`、`fill_value`　**呼び出し先**　`struct_fields`

#### 4.4.12 `describe_type(parent, type_text, table, tag="type") -> etree._Element`

シグネチャ：`describe_type(parent: etree._Element, type_text: str | None, table: TypeTable, tag: str = "type") -> etree._Element`

**役割**　`<type>` の位置の型を書く（仕様書 7.10 節）。命令のオペランドの型、戻り値型、引数の型など、コア型要素を直接置く位置（仕様書 7.7 節）以外のすべての型で使う。

**処理内容**　`is_aggregate_type` が偽（スカラ）なら `emit_scalar_type` で `<type>文字列</type>`（`ptr addrspace(N)` なら後ろに `<addrspace>`）。真なら `<type>` を作り、その中に `render_type` でコア型要素を置く。`tag` に既定値以外を渡す呼び出しは無い。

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

**呼び出し元**　23 の関数（`attr_element`、`emit_typed_value`、`_pointer_node`、命令の変換関数の多く、`emit_func_type`、`emit_signature`、`emit_uselistorder`、`emit_mdtuple_elem`、`render_value_type`、`emit_global`）　**呼び出し先**　`is_aggregate_type`、`emit_scalar_type`、`render_type`

#### 4.4.13 `_element_type(parent, core, fallback, table) -> etree._Element`

シグネチャ：`_element_type(parent: etree._Element, core: str | None, fallback: str | None, table: TypeTable) -> etree._Element`

**役割**　`<len_info>` の後ろに置く要素型を、常に `<type>` として加える（仕様書 7.2 節）。

**処理内容**　`core` がスカラなら `emit_scalar_type(parent, core or fallback)`。それ以外は `<type>` を作り、その中に `_render_core(..., wrap_scalar=False)` でベクトル・構造体の要素を置く。

**呼び出し元**　`render_type`、`_fill_value_info`　**呼び出し先**　`is_aggregate_type`、`emit_scalar_type`、`_render_core`

#### 4.4.14 `_render_core(parent, core, fallback, table, wrap_scalar) -> etree._Element`

シグネチャ：`_render_core(parent: etree._Element, core: str, fallback: str | None, table: TypeTable, wrap_scalar: bool) -> etree._Element`

**役割**　次元を剥がした後のコア型を、コア型要素として加える（仕様書 7.1 節、7.3〜7.5 節、5.5 節）。

**処理内容**　次の順に判定する。

1. ベクトル（`VECTOR_RE`）：`<vector>` を作り、`<len>` に要素数を書かれたとおりに入れる。`vscale x` があれば `<len>` に `vscale="true"` を付ける。要素型を `table.peel` に通したうえで `emit_scalar_type` で `<type>` を加える（`ptr addrspace(N)` なら `<addrspace>` も）
2. `%` で始まる名前付きの型：`table.is_packed` が真なら `<packed_structure>`、偽なら `<structure>` を作り、その中に `<type>型名</type>` を入れる。定義は展開しない
3. 名前の無い構造体（`struct_fields` が `None` でない）：`<{` で始まれば `<packed_structure>`、それ以外は `<structure>` を作り、フィールドごとに `render_type` でコア型要素を置く
4. スカラで `wrap_scalar` が真：`<var>` を作り、その中に `emit_scalar_type` で `<type>` を置く
5. スカラで `wrap_scalar` が偽：`emit_scalar_type` で `<type>` を直接置く

返すのは作ったコア型要素（5 では `<type>`）である。

**呼び出し元**　`render_type`、`_element_type`　**呼び出し先**　`el`、`TypeTable.peel`、`TypeTable.is_packed`、`emit_scalar_type`、`render_type`、`struct_fields`

#### 4.4.15 `render_type(parent, type_text, table, leading=None, leading_type=None, initializer=None, top=True, implied=None) -> etree._Element`

シグネチャ：`render_type(parent: etree._Element, type_text: str | None, table: TypeTable, leading: str | int | None = None, leading_type: str | None = None, initializer: str | None = None, top: bool = True, implied: list[str] | None = None) -> etree._Element`

**役割**　型を 1 つのコア型要素として加える。型の記述の中心となる関数である（仕様書 7 章）。グローバル変数の初期化子や、値の位置の集約定数の値もこの関数を通じて置く。

**処理内容**

1. `table.peel(type_text)` で次元の並びとコア型を得る。`leading`（`alloca` の要素数）があれば次元の先頭に加える
2. 次元があれば `<array>` を作り、`<len_info>` に次元ごとの `<len>` を並べる
    - 先頭の次元が `leading` で `leading_type` があれば、その `<len>` に `type` 属性を付ける（仕様書 7.2 節、10.3 節）
    - 次元が `INT_LITERAL_RE` に全体一致しなければ `dynamic="true"` を付ける。それが `leading` なら、`<len>` のテキストを消して `fill_value` で値として書き直す。要素数が定数式なら `<len>` の中に定数式の要素が入る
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

**呼び出し元**　`emit_target_ext`、`describe_type`、`_render_core`、`_attach_initializer`、`emit_special_constant`、`fill_metadata_value`、`fill_value`、`_fill_value_info`、`_emit_alloca`、`_emit_load`、`_emit_store`、`_emit_gep`、`emit_type_definition`、`render_value_type`、`emit_global`　**呼び出し先**　`TypeTable.peel`、`el`、`fill_value`、`_element_type`、`_render_core`、`_attach_initializer`

#### 4.4.16 `_struct_literal_items(text: str) -> list[str] | None`

**役割**　構造体の定数 `{ T v, ... }` / `<{ T v, ... }>` の要素の並びを返す。構造体の定数でなければ `None`。

**処理内容**　外側の括弧（`<{` `}>` なら 2 文字ずつ、`{` `}` なら 1 文字ずつ）を除き、`split_top_level` で分けて空でない要素を返す。

**呼び出し元**　`_attach_initializer`　**呼び出し先**　`split_top_level`

#### 4.4.17 `_same_type(a: str | None, b: str | None) -> bool`

**役割**　2 つの型のテキストを、空白をすべて除いて比べる。

**呼び出し元**　`_check_struct_initializer`、`_drop_second_type`　**呼び出し先**　なし

#### 4.4.18 `_check_struct_initializer(fields, packed, init, items, what) -> None`

シグネチャ：`_check_struct_initializer(fields: list[str], packed: bool, init: str, items: list[str], what: str) -> None`

**役割**　構造体の初期化子（または定数）を構造体の型と照合し、一致しなければ `IRMLError` を送出する（仕様書 11 章「構造体の初期化子」、14.5 節）。LLVM 18.1.3 の IRパーサが行う確認と同じ 3 点を調べる。

**処理内容**　(1) 要素の数とフィールドの数が等しいこと、(2) 初期化子が `<{` で始まるかどうかと `packed` が一致すること、(3) 各要素の先頭の型（`read_type`）とフィールドの型が `_same_type` で等しいこと。エラーの文言には `what`（型名か型のテキスト）を入れる。

**呼び出し元**　`_attach_initializer`　**呼び出し先**　`read_type`、`_same_type`、`IRMLError`

#### 4.4.19 `empty_aggregate(value: str) -> str`

**役割**　要素の無い集約定数を、LLVM 18.1 の IR出力処理が出力する形に置き換える（仕様書 7.6 節）。

**処理内容**　`[ ]` は `undef`、`{ }` と `<{ }>` は `zeroinitializer` を返す（括弧の中の空白は問わない）。それ以外は `value` をそのまま返す。正規表現 `<?\{\s*\}>?` は `<{ }` や `{ }>` にも一致するが、そのような入力は LLVM 18.1 の IR に無い。

**呼び出し元**　`_attach_initializer`、`fill_value`　**呼び出し先**　なし

#### 4.4.20 `_attach_initializer(node, init, table, implied, type_text=None) -> None`

シグネチャ：`_attach_initializer(node: etree._Element, init: str, table: TypeTable, implied: list[str] | None, type_text: str | None = None) -> None`

**役割**　グローバル変数の初期化子（および値の位置の集約定数）を、型を表すコア型要素 `node` の中に置く（仕様書 7.6 節、11 章、11.1 節）。

**処理内容**　`init` を `empty_aggregate` に通し、空なら何もしない。次の順に判定する。

1. `node` が `<structure>` か `<packed_structure>` で、`init` が構造体の定数（`_struct_literal_items` が `None` でない）の場合
    - **名前付きの型**（`node` の子に `<type>` があり、コア型要素の子が無い）：`table.defs` から定義を引き、`struct_fields` でフィールドを得る。定義が無いか構造体でなければ（`opaque` など）`IRMLError`。`_check_struct_initializer` で照合した後、初期化子の各要素について、その要素の型で `render_type(node, 型, initializer=値, implied=implied)` を呼び、メンバーの要素を `<type>` の後に作る
    - **名前の無い構造体**（`type_text` が構造体）：`_check_struct_initializer` で照合した後、既にあるメンバーの要素（`render_type` が型から作ったもの）とフィールドと初期化子の要素を組にして、メンバーごとに `_attach_initializer` を再帰的に呼ぶ。初期化子の要素の型は出力に 2 回目が現れないので、`implied` が与えられていれば型のテキストを加える（`*` を含む型は加えない）
2. `init` が `[ ... ]`：`emit_value_info` で `<value_info>` を置く（仕様書 11.1 節）
3. `node` が `<vector>` で、`init` が `<...>`（`<{` ではない）：`<value_info>` を作り、要素ごとに `render_type(value_info, 要素の型, initializer=値)` で `<var>` などを置く（仕様書 7.6 節）
4. それ以外：`<value>` を作り、`fill_value(<value>, None, init, table)` で入れる。`zeroinitializer` などは文字列、定数式は定数式の要素になる。型を渡さないので、ここで集約定数が分解されることは無い

1 の判定で、`node` が構造体でも `init` が `zeroinitializer` なら 4 に進む。名前の無い構造体の場合に `type_text` が構造体でなければ（呼び出し元が配列の型を渡さない場合など）2 以降に進む。

**呼び出し元**　`render_type`、自分自身（再帰）　**呼び出し先**　`empty_aggregate`、`_struct_literal_items`、`struct_fields`、`IRMLError`、`_check_struct_initializer`、`TypeTable.is_packed`、`read_type`、`render_type`、`emit_value_info`、`split_top_level`、`fill_value`

---

### 4.5 values: aggregate constants and constant expressions in a value slot

値の位置（`<value>`、`<input>`、`<input1>`、`<ptr>`、`<func_name>` など）の中身を書く関数である（仕様書 9.5 節）。中心は `fill_value` で、値の形によって他の関数に振り分ける。

#### 4.5.1 `_constexpr_parts(text: str) -> tuple[str, list[str], str] | None`

**役割**　`op [語...] ( 中身 )` の形の定数式を `(op, 語の並び, 中身)` に分ける。定数式でなければ `None`。

**処理内容**　先頭の英小文字の語（直後が名前の文字でないもの）が `CONSTEXPR_OPS` に無ければ `None`。語の後の最初の `(` までを空白で分けて語の並びとし、すべてが `[a-z_]+` でなければ `None`。`(` に対応する `)` の後に何か残れば `None`。`getelementptr inbounds (i8, ptr @g, i64 1)` は `("getelementptr", ["inbounds"], "i8, ptr @g, i64 1")`、`icmp eq (ptr @a, ptr @b)` は `("icmp", ["eq"], "ptr @a, ptr @b")` になる。

**呼び出し元**　`emit_constexpr`　**呼び出し先**　`match_bracket`

#### 4.5.2 `_drop_second_type(inner: str, text: str) -> tuple[str, str]`

**役割**　比較・二項演算の定数式の 2 つのオペランド `T a, T b` から 2 つ目の型を除き、`("T a, b", "T")` を返す（仕様書 9.5 節）。

**処理内容**　`inner` を `split_top_level` で分け、2 つでなければ `(inner, "")` をそのまま返す。2 つのオペランドの先頭の型を `read_type` で読み、`_same_type` で異なれば `IRMLError` を送出する（仕様書 14.5 節）。等しければ、2 つ目の型を除いた文字列と、除いた型を返す。除いた型は呼び出し元が `IMPLIED_ATTR` に入れる。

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

- `BLOCKADDRESS_RE`（`blockaddress(@f, %bb)`）：`<blockaddress><func_name>@f</func_name><block_ref>%bb</block_ref></blockaddress>`
- `GLOBAL_REF_RE`（`dso_local_equivalent @f` / `no_cfi @f`）：キーワードの名前の要素の中に、`dso_local_equivalent` なら `<func_name>`、`no_cfi` なら `<name>`
- `splat (T v)`：中身を `read_type` で型と値に分け、両方あれば `<splat>` を作り、その中に `render_type(..., initializer=v)` で値を入れたコア型要素を置く。`splat` は準備としての定義である（仕様書 1.1 節）

**呼び出し元**　`fill_value`　**呼び出し先**　`el`、`read_type`、`render_type`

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

**処理内容**　`value` を `empty_aggregate` に通し、空なら何もしない。次の順に判定する。

1. `type_text` が `metadata`：`fill_metadata_value`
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

**役割**　`parent` に `sanitize_tag(tag)` の要素を加え、`fill_value` で値を入れて返す。値の位置の要素を作るときの共通の入口である。

**呼び出し元**　21 の関数（`emit_typed_value`、`_pointer_node`、命令の変換関数の多く、`emit_signature`、`emit_uselistorder`、`emit_mdtuple_elem`、`emit_global`）　**呼び出し先**　`sanitize_tag`、`fill_value`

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

**呼び出し元**　`fill_metadata_value`、`_emit_generic`、`_emit_gep`、`_emit_bundles`、`_emit_call`、`_emit_select`、`_emit_aggregate`、`_emit_atomicrmw`、`_emit_cmpxchg`、`_emit_funclet_pad`　**呼び出し先**　`sanitize_tag`、`read_type`、`strip_param_attributes`、`describe_type`、`emit_value`、`emit_param_attrs`

---

### 4.6 instruction parsing

この区切りに置かれた関数は `metadata_tail` だけである。命令の分解の本体（`parse_instruction`）は次の区切りに置かれている（4.7 節）。

#### 4.6.1 `metadata_tail(body: str) -> tuple[int, str, str] | None`

**役割**　命令の末尾のメタデータ添付 `, !名前 値` を 1 つ見つけ、`(カンマの位置, 名前, 値)` を返す（仕様書 9.4 節）。無ければ `None`。

**処理内容**

1. まず `METADATA_TAIL_RE` で探す。値は参照（`!7`、`!"s"`）、入れ子の無い `!{...}`、括弧の入れ子が 1 段までの `!名前(...)` に一致する。名前と値の間の空白は無くてもよい（`, !dbg!5`）
2. 一致しなければ、その場に書かれた入れ子のノードを扱う。`_mask_strings` で文字列の中を空白にし、末尾が `}` か `)` なら、後ろから括弧の対応をたどって開き括弧を探す。開き括弧の直前が `!` か `!名前` であり、さらにその前が `, !名前 ` であれば、その位置と名前と値を返す

`parse_instruction` はこれを繰り返し呼び、末尾から添付を 1 つずつ取り除く。

**呼び出し元**　`parse_instruction`　**呼び出し先**　`_mask_strings`

---

### 4.7 residual check: surface source text the converter did not consume

この区切りには、残余の検査（4.7.1〜4.7.13）に続いて、命令の分解と要素の生成（4.7.14〜4.7.19）と、opcode ごとの変換関数（4.7.20 以降、小見出し `# -- individual opcode handlers` の下）が置かれている。

#### 4.7.1 `coverage_tokens(text: str | None) -> list[str]`

**役割**　残余の検査のトークンに分ける。`COVERAGE_TOKEN_RE` で、文字列リテラル、`%` `@` `!` `#` `$` で始まる名前、名前の文字の連続を取り出す。

**呼び出し元**　`_clean_span`、`_fully_covered`、`unconsumed_spans`　**呼び出し先**　なし

#### 4.7.2 `_is_word_char(c: str) -> bool`

**役割**　1 文字が名前の文字（`[-A-Za-z0-9_.$]`）かを返す。

**呼び出し元**　`_consume`　**呼び出し先**　なし

#### 4.7.3 `_consume(source, consumed, piece, in_string=None, starts=None) -> bool`

シグネチャ：`_consume(source: str, consumed: list[bool], piece: str, in_string: list[bool] | None = None, starts: dict | None = None) -> bool`

**役割**　`source` の中の `piece` の出現のうち、まだ消費されていない最も左のものを消費済みにする（仕様書 14.3 節の手順 2、3）。

**処理内容**　`piece` が空なら `False`。`source.find` で出現を順に調べ、次の条件をすべて満たす最初の出現の範囲を `consumed` で真にして `True` を返す。

- `in_string` が与えられていれば、出現が文字列リテラルの中に掛からない
- 左の境界：出現の前の文字が名前の文字か `%` `@` `^` `$` であり、かつ `piece` の先頭が名前の文字である、ということが無い（`%4` の中の `4` に一致しない）
- 右の境界：出現の後の文字と `piece` の末尾がどちらも名前の文字、ということが無い（`@foo_i32_bar` の中の `i32` に一致しない）
- 範囲の中に消費済みの文字が無い

見つからなければ `False` を返す。1 回の呼び出しで 1 つの出現だけを消費するので、同じ語が入力に 2 回あって出力に 1 回しか無ければ 1 つが残る。

`starts` には、`piece` と `in_string` の有無の組ごとに、次に探し始める位置を記録する（成功すればその出現の先頭の 1 つ後の位置、見つからなければ `source` の長さ）。`source` は変わらず、`consumed` は真になる一方なので、一度条件を満たさなかった出現は後でも満たさない。そのため、記録した位置から探しても先頭から探した場合と結果は同じである。記録が無いと、`i8, i8, ...` のように同じ字句が多数並ぶ長い行で、呼び出しのたびに消費済みの出現を先頭からたどり直し、時間が行の長さの 2 乗に比例する（`llvm/test` の `CodeGen/SystemZ/Large/branch-01.ll` で 3 分 36 秒が 6 秒になった）。

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　`_is_word_char`

#### 4.7.4 `_emitted_pieces(node: etree._Element) -> list[str]`

**役割**　部分木 `node` に変換器が書いたものを、残余の検査で消費に使う文字列の並びとして集める（仕様書 14.3 節の手順 1）。

**処理内容**　`node.iter()` の各要素について次を集める。`<unparsed>`、`<comment>`、`<Function_Attrs>` の要素自身と、コメントのノード（タグが文字列でないもの）は飛ばす（`<Function_Attrs>` は `; Function Attrs:` のコメントを持つため、`<comment>` はコメントであるため）。飛ばすのは要素自身だけで、子孫は `iter()` によって個別に調べられる。

- 要素名
- `<vararg>` なら `...`、`<target_ext>` なら `target`
- `<target_ext>` の子の `<name>`、`QUOTED_TEXT_TAGS` の要素、`QUOTED_CHILD_PARENTS`（`<string_attr>`）の子は、内容を `"` で囲んだもの
- それ以外で内容があれば、前後の空白を除いた内容
- XML 属性：`IMPLIED_ATTR` は値を改行で分けたもの、`BOOLEAN_ATTRS`（`vscale` `dynamic`）で値が `true` なら属性名、それ以外は空でない値（`<len type="i32">` の `i32` など）

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　なし

#### 4.7.5 `_clean_span(text: str) -> tuple[int, int]`

**役割**　消費されなかった範囲 `text` の両端から、消費済みの構文の端の残り（区切り記号、空の括弧、対応の取れない括弧、構造語）を落とし、残る部分の位置 `(lo, hi)` を返す（仕様書 14.3 節の手順 4、5）。`text[lo:hi]` は `text` をそのまま切り出したもので、落とすのは両端だけである。

**処理内容**　`lo = 0`、`hi = len(text)` から始め、入れ子の関数 `strip(chars)` で `text[lo:hi]` の両端から `chars`（`None` なら空白）を落とした分だけ `lo` と `hi` を動かす。まず空白を落とし、`(lo, hi)` が変わらなくなるまで次を繰り返す。

1. 空白、`SEPARATORS`（`,=:*`）、空白の順に両端から落とす
2. 先頭が同じ種類の空の括弧の組（`()`、`[ ]`、`{}`、`<>` など。間の空白は問わない）なら落とす
3. 先頭が閉じ括弧なら 1 文字落とす。末尾が開き括弧なら 1 文字落とす
4. 先頭が開き括弧で、その種類の開き括弧の数が閉じ括弧の数より多ければ 1 文字落とす。末尾が閉じ括弧で、その種類の閉じ括弧の数が開き括弧の数より多ければ 1 文字落とす
5. 先頭の構造語（`STRUCTURAL_WORD_RE`：`x` `to` `label` `type` `attributes` `...` の後ろが名前の文字でないもの、と続く空白）を 1 つ落とす。末尾の構造語（`TRAILING_STRUCTURAL_RE`：前が名前の文字でないもの、と続く空白）を 1 つ落とす

最後に、`text[lo:hi]` の `coverage_tokens` のトークンのうち `STRUCTURAL_TOKENS` に無いものがあれば `(lo, hi)` を、無ければ空の範囲 `(lo, lo)` を返す。

対応の取れた括弧は落とさないので、`{ argmemonly }` のように括弧ごと消費されずに残った場合は括弧が残る（1.2 節の例）。

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　`coverage_tokens`

#### 4.7.6 `_fully_covered(pieces, source, table, implied) -> bool`

シグネチャ：`_fully_covered(pieces: list[str], source: str, table: TypeTable | None, implied: list[str] | None) -> bool`

**役割**　残余の検査の速い道。`source` の意味のあるトークンがすべて、出力した部分木の断片 `pieces`（`_emitted_pieces` の結果）・`implied`・`table.defs` の型名のどれかで説明できるとき真を返す。真なら `unconsumed_spans` は何も残らないと分かるので、文字ごとに消費する処理（4.7.7 の手順 1〜6）を飛ばす。偽は「残りがあるかもしれない」というだけで、その判定は従来どおり `unconsumed_spans` が行う（十分条件であり、必要条件ではない）。変換した文の大半は残りが無いので、この道で済む。

**処理内容**

1. `pieces` と `implied` の各文字列を `coverage_tokens` でトークンに分け、トークンごとの個数を数える（使える断片の多重集合）
2. `source` の `coverage_tokens` のトークンを順に見る。`STRUCTURAL_TOKENS` の語と `table.defs` の型名は飛ばす
3. それ以外のトークンは、トークンそのもの、`"` で囲んだもの、先頭と末尾の `"` を `removeprefix('"')`・`removesuffix('"')` で除いたもの、先頭の `!` か `#` を `removeprefix` で除いたもの、の順に多重集合から探し、見つかれば 1 つ減らす。4 つとも無ければ偽を返す。引用符の有無を問わないのと、`!` `#` を除くのは、`_consume`（4.7.3）がトークンの先頭で断片を対応付けるときの扱い（`!DIExpression` のうち `DIExpression` を消費する。`!` と `#` は名前の文字ではないため）に合わせるためである
4. すべて見つかれば真を返す

**呼び出し元**　`unconsumed_spans`　**呼び出し先**　`coverage_tokens`

#### 4.7.7 `unconsumed_spans(node, source, table=None, implied=None) -> list[tuple[int, int]]`

シグネチャ：`unconsumed_spans(node: etree._Element, source: str, table: TypeTable | None = None, implied: list[str] | None = None) -> list[tuple[int, int]]`

**役割**　`source` のうち、部分木 `node` のどこにも対応しない連続した範囲の位置 `(開始, 終了)` を、`source` の中の順に返す（仕様書 14.3 節）。

**処理内容**

0. `_emitted_pieces` の結果を `pieces` に取り、`_fully_covered(pieces, source, table, implied)` が真なら、空のリストを返す（4.7.6 節）
1. `consumed` を `source` と同じ長さの偽の並びで用意し、`_consume` に渡す `starts` を空の辞書で用意する
2. `table` があれば、`table.defs` の型名を長いものから、`_consume` が成功する限り繰り返し消費する（すべての出現を消費する）
3. `implied` の各文字列を消費する。失敗すれば（一部が 2 で消費済みの場合など）、`coverage_tokens` でトークンに分けて 1 つずつ消費する
4. `_mask_strings` で文字列の中の位置 `in_string` を求める
5. `pieces` の文字列を長いものから順に処理する
    - 要素名であって、どの要素の内容にも現れない文字列：文字列リテラルの外でだけ消費する（`<value>` という要素名が `"value"` の中の語を消費しないように）
    - それ以外：まず `"文字列"` として消費を試み、次に文字列そのもの、最後にトークンごと（トークンが失敗すれば、`removeprefix('"')` と `removesuffix('"')` で先頭と末尾の `"` を 1 つずつ除いたもの）に消費する
6. 消費されなかった文字の連続した範囲 `source[i:j]` ごとに `_clean_span` を通し、空でない範囲を `source` の中の位置 `(i + lo, i + hi)` に直して返す

**呼び出し元**　`report_unparsed`、`report_unparsed_header`　**呼び出し先**　`_emitted_pieces`、`_fully_covered`、`_consume`、`coverage_tokens`、`_mask_strings`、`_clean_span`

#### 4.7.8 `_mask_strings(code: str) -> str`

**役割**　文字列リテラルの中身を空白に置き換えた、同じ長さの文字列を返す。引用符は残す。

**処理内容**　`"` が無ければ `code` をそのまま返す。あれば `skip_string` で文字列の範囲を求め、`"` + 空白 + `"` に置き換える。閉じていない文字列は開きの `"` と空白になる。結果は元と同じ長さに切りそろえるので、位置をそのまま元の文字列に当てはめられる。

**呼び出し元**　`metadata_tail`、`unconsumed_spans`、`typed_pointer_spans`、`parse_instruction`、`_emit_switch`、`emit_global`、`_split_unassigned`、`_split_global_defs`、`normalize_spacing`、`_spacing_segments`、`_global_needs_more`、`logical_lines`　**呼び出し先**　`skip_string`

#### 4.7.9 `typed_pointer_spans(source: str) -> list[tuple[int, int]]`

**役割**　1 行の中の型付きポインタ（`i8*`、`%T addrspace(1)*`、`[2 x i8]*`、`void (i32)*`）の範囲を返す（仕様書 7.3 節、14.5 節）。

**処理内容**　コメントを除き、`_mask_strings` で文字列の中を消す。`*` が無ければ空のリストを返す。`TYPED_POINTER_RE`（名前・語・閉じ括弧の後に、`addrspace(N)` を挟んでもよい `*` の並び）の一致ごとに範囲を求める。一致の先頭が閉じ括弧なら、後ろから対応する開き括弧までさかのぼって型全体を範囲とする。`)` の場合は関数型なので、さらに戻り値型までさかのぼる。`}>` の場合は直前の `<` を含める。重なる範囲はまとめる。

LLVM 18.1 の IR で文字列とコメントの外に `*` が現れるのは型付きポインタだけである、という仕様書 7.3 節の判断に基づく。範囲は `irml_parse_module` のエラーの文言に使う。

**呼び出し元**　`irml_parse_module`（第 1 パス）　**呼び出し先**　`strip_comment`、`_mask_strings`

#### 4.7.10 `written_slices(source: str, spans: list[tuple[int, int]]) -> list[str]`

**役割**　`source` の中の範囲 `spans` を、整形（`normalize_spacing` と `normalize_names`、仕様書 14.6 節）の前の、入力に書かれたとおりのテキストに戻して返す（仕様書 14.2 節）。`source` は変換している文のテキストで、`_CTX` に挙げた論理的な行のコードを、コメントを除き前後の空白を除いて空白 1 つでつないだもの（またはその一部）である。整形前の行と位置の対応はモジュール変数 `_LINES`、`_WRITTEN`、`_CTX` から得る（3.6 節）。

**処理内容**

1. まず `source[a:b]`（整形後のテキスト）のリストを作る。`spans` が空か、`_CTX` のどの行も `_WRITTEN` に無ければ、それを返す
2. `_CTX` の行の番号 `k` ごとに次を行う。`k` が `_LINES` の範囲外なら 1 のリストを返す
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

**呼び出し元**　`report_unparsed`、`report_unparsed_header`　**呼び出し先**　`strip_comment`

#### 4.7.11 `_append_unparsed(node: etree._Element, fragments: list[str]) -> None`

**役割**　断片ごとに `<unparsed>` を `node` の最後に加える（仕様書 14.2 節）。1 つでも加えた場合、`<Function_Attrs>` があれば取り外して最後に付け直し、`<Function_Attrs>` を最後の子に保つ（仕様書 6.1 節）。

**呼び出し元**　`report_unparsed`、`report_unparsed_header`　**呼び出し先**　`el`

#### 4.7.12 `report_unparsed(node, source, table=None, implied=None) -> list[str]`

シグネチャ：`report_unparsed(node: etree._Element, source: str, table: TypeTable | None = None, implied: list[str] | None = None) -> list[str]`

**役割**　`unconsumed_spans` で残った範囲を求め、`written_slices` で範囲ごとに整形前のテキスト（断片）に戻し、`_append_unparsed` で `<unparsed>` を加え、断片を返す。戻り値を使う呼び出し元は無い。`written_slices` が使う文の行の番号（`_CTX`）は、呼び出し元の側で設定されている（3.6 節）。

**呼び出し元**　`emit_instruction`、`emit_debug_record`、`emit_uselistorder`、`irml_parse_module`　**呼び出し先**　`unconsumed_spans`、`written_slices`、`_append_unparsed`

#### 4.7.13 `report_unparsed_header(node, source, table=None) -> list[str]`

シグネチャ：`report_unparsed_header(node: etree._Element, source: str, table: TypeTable | None = None) -> list[str]`

**役割**　`<define>` のヘッダだけを検査する（仕様書 14.2 節「`<define>` はヘッダだけを検査する」）。

**処理内容**

1. `<Function_Attrs>` を除いた直下の子のうち、最初の `<block>` か `<uselistorders>` の位置を求める。その直前に `<comment>` が続いていれば、それらの位置まで戻る（最初のブロックの前のコメントだけの行の `<comment>`）
2. その位置から後ろの子（ブロック、ブロックの間の `<comment>`、`<uselistorders>` など）をすべて一時的に取り外す。本体の命令のテキストがヘッダの残りを隠さないためである
3. 残りの部分木で `unconsumed_spans` を求め、`written_slices` で整形前のテキストに戻す
4. 取り外した子を元の順で `<Function_Attrs>` の直前（無ければ最後）に戻し、`_append_unparsed` で `<unparsed>` を加える

ブロックの間の `<comment>` もブロックと一緒に戻すので、ラベルの前のコメントだけの行は、そのブロックの直前に留まる（仕様書 3.1 節）。

```llvm
define void @f() {
  br label %a
; before a
a:
  ret void
}
```

```xml
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <attrs/>
  <metadata/>
  <block><label/><body><br><dest>%a</dest><metadata/></br></body></block>
  <comment> before a</comment>
  <block><label><name>a</name></label><body><ret><type>void</type><metadata/></ret></body></block>
  <Function_Attrs/>
</define>
```

`irml_parse_module` はこの関数を `emit_function_body` と `<Function_Attrs>` の追加の後、ヘッダの行のコメントと `}` の前後のコメントを置く前に呼ぶ。したがって取り外される `<comment>` は、`emit_function_body` が置いたもの（ブロックの直前のコメントだけの行）である。`emit_function_body` は命令ごとに `_CTX` を書き換えるので、`irml_parse_module` は呼ぶ前に `_CTX` をヘッダの行の番号（`head_ctx`）に戻す。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`unconsumed_spans`、`written_slices`、`_append_unparsed`

#### 4.7.14 `class Instruction`

**役割**　1 つの命令の分解結果（3.4 節）。

**呼び出し元（生成する箇所）**　`parse_instruction`、`emit_constexpr`

#### 4.7.15 `Instruction.__init__(self) -> None`

**役割**　すべての属性を空の値（空文字列、`None`、空のリスト）で初期化する（3.4 節の表）。

#### 4.7.16 `parse_instruction(text: str) -> Instruction`

**役割**　1 つの命令のテキスト（複数行のものは結合済み、コメントを除いたもの）を `Instruction` に分解する（仕様書 9 章）。

**処理内容**

1. `text` の前後の空白を除いて `source` に入れる
2. `RESULT_RE` に一致すれば、`%x` を `result` に入れて残りを `body` とする
3. `metadata_tail` が見つける限り、末尾のメタデータ添付を取り除いて `metadata` の先頭に加える（結果は書かれた順になる）
4. `ATTR_GROUP_TAIL_RE` で末尾の `#N` の並びを取り除いて `attrs` に入れる。残りの前後の空白を除き、末尾がカンマなら `removesuffix(",")` でカンマを 1 つだけ除く（2 つ以上並んでいれば残りは `body` に残る）。条件の `not body.strip().endswith(",")` は、`#N` で終わる `body` では常に真である
5. 先頭の `tail` `musttail` `notail` を `flags` に移す
6. opcode を読む。英字で始まる語の直後が空白・`<` `{` `[` `(` `,` `"` のいずれかか文字列の終わりなら、その語を opcode とする（`fmul<4 x float>` や `ret{ i32 }` のように空白が無くても読む、仕様書 14.6 節）。そうでなければ空白までを opcode とする
7. opcode の後の `INSTR_FLAGS` の語を `flags` に移す
8. `load` `store` `atomicrmw` `cmpxchg` `fence` では、`syncscope("...")` を取り出して `syncscope` に入れ、順序のキーワード（`ATOMIC_ORDERINGS`）を、名前や文字列の一部でないものに限ってすべて取り出して `ordering` に入れる。取り出した跡の空白は 1 つにまとめる
9. 残りを `rest` に入れる

`#N` は行末のものだけをここで取り出す。`invoke` と `callbr` の `#N` は `to label` の前にあるため、`_emit_call_tail` が取り出す（仕様書 10.7 節）。4 の処理は opcode に関係なく行うが、`emit_instruction` が `<attrs>` を作るのは `call` `invoke` `callbr` だけである。行末に `#N` を書いた `add` などでは、`#N` はどの要素にも現れないので、残余の検査で `<unparsed>` になる（仕様書 9.3 節）。

**呼び出し元**　`emit_function_body`　**呼び出し先**　`Instruction`、`metadata_tail`、`_mask_strings`

#### 4.7.17 `optimization_flag_order(flags: list[str], opcode: str) -> list[str]`

**役割**　フラグのうち最適化の情報のものを、IR出力処理の出力順に並べて返す（仕様書 9.2 節）。

**処理内容**　`OPTIMIZATION_FLAGS` に含まれるものだけを集める。`fast` があるか 7 つの fast-math フラグがすべてあれば `fast` 1 つ、そうでなければ fast-math フラグを `FAST_MATH_FLAGS` の順に並べる。続けて、`getelementptr` なら `inbounds`（無ければ `nusw`）、`nuw` の順、それ以外の命令なら `nuw` `nsw` `exact` `disjoint` `inbounds` `nusw` `nneg` `samesign` の順に、あるものを並べる。

**呼び出し元**　`build_flag_nodes`　**呼び出し先**　なし

#### 4.7.18 `build_flag_nodes(flags: list[str], opcode: str) -> list[etree._Element]`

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

**呼び出し元**　`emit_instruction`、`emit_constexpr`　**呼び出し先**　`optimization_flag_order`、`sanitize_tag`

#### 4.7.19 `emit_instruction(body_el: etree._Element, ins: Instruction, table: TypeTable) -> etree._Element`

**役割**　`Instruction` を命令の要素にして `body_el`（`<body>`）に加え、検査まで行う（仕様書 9 章）。

**処理内容**

1. opcode を要素名とする要素を加える（opcode が空なら `unknown`）
2. 変換関数を選ぶ：`_HANDLERS` にあればそれ、無ければ `BINARY_OPS` なら `_emit_binary`、`CAST_OPS` なら `_emit_cast`、それ以外は `_emit_generic`
3. 変換関数を呼ぶ。`IndexError` `ValueError` `KeyError` `AttributeError` `TypeError` が起きたら（変換関数が想定しない形の入力）、作りかけの子要素をすべて消し、`result` があれば `<output>` だけを作り、空の `<metadata/>` を加えて、`report_unparsed` で命令全体を検査して返す。この場合、`<output>` 以外の命令のテキスト（メタデータ添付を含む）はすべて `<unparsed>` になる（仕様書 14 章）
4. `build_flag_nodes` のフラグの要素を、`<output>` があればその直後、無ければ先頭に挿入する
5. `syncscope` があれば `<syncscope>`、続けて順序の空要素を作る。`cmpxchg` で順序が 2 つなら `<success>` と `<failure>` に包む。これらを、命令の要素の直下に `<align>` があればその直前に、無ければ最後に加える（仕様書 10.13 節）。`load` と `store` の `<align>` はポインタの要素の中にあるため、これらは最後に加わる
6. opcode が `ATTRS_CARRIERS`（`call` `invoke` `callbr`）にあれば、`emit_attrs` で `<attrs>` を加える（`attrs` が空でも `<attrs/>` を作る。仕様書 9.3 節）。それ以外の命令に書かれた `#N` は要素にならず、残余の検査で `<unparsed>` になる
7. `emit_metadata` で `<metadata>` を加える（仕様書 9.4 節）
8. `report_unparsed(node, ins.source, table)` で検査する

```llvm
br i1 %c, label %a
```

```xml
<br>
  <metadata/>
  <unparsed>i1 %c, label %a</unparsed>
</br>
```

この例は 3 つ目のオペランドが無いため、`_emit_br` が `IndexError` を起こし、手順 3 の扱いになったものである。

**呼び出し元**　`emit_function_body`　**呼び出し先**　`sanitize_tag`、`_HANDLERS` の変換関数、`_emit_binary`、`_emit_cast`、`_emit_generic`、`el`、`report_unparsed`、`build_flag_nodes`、`emit_attrs`、`emit_metadata`

#### 4.7.20 opcode ごとの変換関数の共通事項

以下の `_emit_*` 関数（`_emit_unwind` と `_emit_within` を除く）は、どれも `(node, ins, table)` を引数とし、`emit_instruction` が作った命令の要素 `node` に、`ins.rest` を読んで子要素を加える。戻り値は無い。フラグ、順序、`<attrs>`、`<metadata>` は呼び出し元の `emit_instruction` が加えるので、変換関数は加えない。定数式のときは `emit_constexpr` から呼ばれ、作った `<output>` は呼び出し元が取り除く。型の注記は無い（`node`、`ins`、`table` の型はそれぞれ `etree._Element`、`Instruction`、`TypeTable` である）。

変換関数の多くは `split_top_level(ins.rest)` でオペランドに分け、`read_type` で型と値に分け、型を `describe_type` か `render_type`、値を `emit_value` で書く。オペランドが足りない場合、`parts[2]` などの参照で `IndexError` が起き、`emit_instruction` の手順 3 の扱いになる。オペランドが多すぎる場合は、読まなかった部分が残余の検査で `<unparsed>` になる。

#### 4.7.21 `_emit_generic(node, ins, table) -> None`

**役割**　`_HANDLERS` にも二項演算・キャストにも当たらない命令（`fence`、`freeze`、`resume`、未知の opcode）を変換する（仕様書 10.15 節）。

**処理内容**　`result` があれば `<output>`。`rest` をカンマで分けて空の部分を除き、`align N` は `<align>`、それ以外は `emit_typed_value` で `<input1>` `<input2>` …にする。オペランド（`align N` を除いた部分）が 1 つだけなら `<input>` とする（仕様書 10.15 節）。`fence` は順序と `syncscope` が `parse_instruction` で取り除かれ、`rest` が空になるので、子要素を作らない。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`split_top_level`、`emit_typed_value`

#### 4.7.22 `_emit_binary(node, ins, table) -> None`

**役割**　二項演算を `<output>` `<type>` `<input1>` `<input2>` にする（仕様書 10.1 節）。

**処理内容**　先頭の型を `describe_type` で `<type>` にし、残りをカンマで分けて、その型を値の型として `emit_value` で `<input1>` `<input2>` にする。定数式の `add (i32 1, 2)`（2 つ目の型は `emit_constexpr` が除いたもの）にも使う。

**呼び出し元**　`emit_instruction`、`emit_constexpr`　**呼び出し先**　`el`、`read_type`、`describe_type`、`split_top_level`、`emit_value`

#### 4.7.23 `_emit_cast(node, ins, table) -> None`

**役割**　キャストを `<output>` `<type>` `<input>` `<to>` にする（仕様書 10.2 節）。

**処理内容**　`find_top_level_word(ins.rest, "to")` で括弧の外の最後の `to` を探し、その前を変換元（型と値）、後を変換先の型とする。変換元の型を `describe_type`、値を `emit_value`、変換先を `<to>` の中に `describe_type` で書く。`to` が無ければ `<to>` を作らない。`emit_constexpr` では、`_HANDLERS` に無い定数式（`trunc` `bitcast` `addrspacecast` `inttoptr` `ptrtoint`）にもこの関数を使う。

**呼び出し元**　`emit_instruction`、`emit_constexpr`　**呼び出し先**　`el`、`find_top_level_word`、`read_type`、`describe_type`、`emit_value`

#### 4.7.24 `_emit_alloca(node, ins, table) -> None`

**役割**　`alloca` を変換する（仕様書 10.3 節）。

**処理内容**　`rest` をカンマで分ける。最初の部分の型が確保する型である。残りの部分のうち `align N` は `<align>`、`addrspace(N)` は `<addrspace>`、それ以外は要素数（型と値）とする。`render_type(node, 型, leading=要素数, leading_type=要素数の型)` で、要素数があれば `<array>` の最も外側の次元として書く。`inalloca` と `swifterror` は `parse_instruction` がフラグとして取り出す。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`split_top_level`、`read_type`、`render_type`

#### 4.7.25 `_pointer_node(node, tag, text, table) -> etree._Element`

**役割**　ポインタオペランド（`load` の `<input>`、`store` の `<output>`、`getelementptr` `atomicrmw` `cmpxchg` の `<input>`）を `<tag>[<addrspace>N</addrspace>]<ptr>値</ptr>` にして返す（仕様書 10.4 節「ポインタオペランドのアドレス空間」）。

**処理内容**　`text` の型を読む。型がベクトル（ポインタのベクトル）なら、型は省略できないので `describe_type` で `<type>` を書く。そうでなければ型 `ptr` は書かず、型に `addrspace(N)` があれば `<addrspace>` だけを書く。残りを `strip_param_attributes` で属性と値に分け、値を `<ptr>` に書き、属性を加える。`<align>` は呼び出し元がこの要素の中に加える。

**呼び出し元**　`_emit_load`、`_emit_store`、`_emit_gep`、`_emit_atomicrmw`、`_emit_cmpxchg`　**呼び出し先**　`read_type`、`describe_type`、`el`、`strip_param_attributes`、`emit_value`、`emit_param_attrs`

#### 4.7.26 `_emit_load(node, ins, table) -> None`

**役割**　`load` を `<output>`、型のコア型要素、`<input>`（ポインタ）にする（仕様書 10.4 節）。

**処理内容**　最初の部分の型を `render_type` でコア型要素にする。残りの部分のうち `align N` 以外の最後のものをポインタとして `_pointer_node(node, "input", ...)` で書き、`align` があればその中に `<align>` を加える。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`split_top_level`、`read_type`、`render_type`、`_pointer_node`

#### 4.7.27 `_emit_store(node, ins, table) -> None`

**役割**　`store` を、値の型のコア型要素、`<input>`（書き込む値）、`<output>`（書き込み先のポインタ）にする（仕様書 10.5 節、9.1 節）。

**処理内容**　最初の部分を値とし、型を `render_type`、値を `emit_value` で `<input>` に書く。残りの部分のうち `align N` 以外の最後のものをポインタとして `_pointer_node(node, "output", ...)` で書き、`<align>` をその中に加える。`<output>` を作らない（`store` は結果を持たない）。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`split_top_level`、`read_type`、`render_type`、`emit_value`、`_pointer_node`、`el`

#### 4.7.28 `_emit_gep(node, ins, table) -> None`

**役割**　`getelementptr` を `<output>`、型のコア型要素、`<input>`（ポインタ）、`<indices>` にする（仕様書 10.6 節）。定数式の `getelementptr` にも使う。

**処理内容**　最初の部分の型を `render_type`、2 つ目の部分を `_pointer_node` で `<input>` にする。3 つ目以降の部分を添字とし、`emit_typed_value` で `<index>` を作る。添字の前に `inrange` があれば、それを除いて `<index>` を作り、`<index>` の先頭に `<inrange/>` を挿入する（仕様書 9.5 節）。

**呼び出し元**　`emit_instruction`、`emit_constexpr`　**呼び出し先**　`el`、`split_top_level`、`read_type`、`render_type`、`_pointer_node`、`emit_typed_value`

#### 4.7.29 `_call_head_starts(t: str) -> bool`

**役割**　`t` が `[戻り値属性] [addrspace(N)] 型 呼び出し先...` の形で始まるかを返す。

**処理内容**　`strip_param_attributes` で属性を除き、`addrspace(N)` を除いて `read_type` で型を読み、型が読めて後ろに何か残れば真。

**呼び出し元**　`_split_callee`　**呼び出し先**　`strip_param_attributes`、`read_type`

#### 4.7.30 `_split_callee(rest: str)`

**役割**　呼び出し命令の opcode より後ろを、`(戻り値型, 関数型, 呼び出し先, 引数のテキスト, 残り, 戻り値属性, 修飾)` に分ける（仕様書 10.7 節）。戻り値の型の注記は無い。

**処理内容**

1. `top_level_paren_spans` で `[ ]` `{ }` の外の `( )` を探す。無ければ `rest` 全体を呼び出し先として返す
2. 引数リストの括弧を選ぶ。既定は最後の組である。先頭から見て、直前のテキストが `@名前` か `%名前` で終わる組、`)` で終わる組（呼び出し先が定数式）、インラインアセンブリの `asm ... "...", "..."` で終わる組（`asm` と文字列の間の空白は無くてもよい）があれば、最初のそれを選ぶ。これにより `call i32 (ptr, ...) @printf(...)` の関数型の括弧や、定数式の呼び出し先の中の括弧を引数リストと取り違えない
3. 括弧の前をヘッダ、中を引数、後を残りとする
4. ヘッダの先頭の呼び出し規約を `read_calling_conv` で読む。`printed_calling_conv` の形が `None` でなければ `("callingconv", 形)` を修飾に加え、書かれた形と異なれば `(IMPLIED_ATTR, 書かれた形)` も加える
5. ヘッダが `_call_head_starts` を満たさなければ、先頭の語を最大 8 個まで 1 つずつ飛ばし、満たした位置からを新しいヘッダとする。飛ばした語は出力に現れないため `<unparsed>` になる（仕様書 10.7 節「型より前の修飾」）
6. `strip_param_attributes` で戻り値属性を取り出し、`addrspace(N)` があれば `("addrspace", N)` を修飾に加える
7. `read_type` で戻り値型を読む。残りが `(` で始まれば、その括弧を関数型とする。さらに残ったものを呼び出し先とする（空ならヘッダ全体）

**呼び出し元**　`_emit_call`　**呼び出し先**　`top_level_paren_spans`、`read_calling_conv`、`printed_calling_conv`、`_call_head_starts`、`strip_param_attributes`、`read_type`、`match_bracket`

#### 4.7.31 `emit_func_type(node: etree._Element, fn_type: str, table: TypeTable) -> etree._Element`

**役割**　呼び出しの明示的な関数型 `(ptr, ...)` を `<func_type><args><arg><type>..</type></arg>...<vararg/></args></func_type>` にする（仕様書 10.7 節、7.10 節）。戻り値型は呼び出しの `<type>` にあるので含めない。

**処理内容**　外側の括弧を除いてカンマで分け、`...` は `<vararg/>`、それ以外は `<arg>` の中に `describe_type` で型を書く。

**呼び出し元**　`_emit_call`　**呼び出し先**　`split_top_level`、`describe_type`

#### 4.7.32 `emit_inline_asm(node: etree._Element, callee: str) -> bool`

**役割**　呼び出し先がインラインアセンブリなら、`<func_name>` の代わりに `<inline_asm>` を作って真を返す（仕様書 10.7 節）。

**処理内容**　`INLINE_ASM_RE`（`asm 語... "文字列", "文字列"`）に一致しなければ偽。一致すれば `<inline_asm>` を作って `IMPLIED_ATTR` に `asm` を入れ、語のうち `INLINE_ASM_FLAGS` にあるものを空要素にし、2 つの文字列を引用符を除いて `<asm_string>` と `<constraints>` に入れる。`INLINE_ASM_FLAGS` に無い語は要素にせず、残余の検査で報告される。`INLINE_ASM_RE` は `asm`（と語）と最初の文字列の間に空白を要求するが、`asm"nop", ""` のように空白の無い形は `normalize_spacing`（`GLUED_STR_RE`）が先に `asm "nop", ""` にしている。

**呼び出し元**　`_emit_call`　**呼び出し先**　`el`

#### 4.7.33 `_emit_bundles(node: etree._Element, text: str, table: TypeTable) -> None`

**役割**　operand bundle の並び（`[` `]` の中）を `<bundles><bundle><tag>..</tag><args>..</args></bundle>...</bundles>` にする（仕様書 10.7 節「operand bundle」）。

**処理内容**　カンマで分けた各項目が `"tag"(...)` の形なら、`<bundle>` を作って `<tag>` に引用符を除いたタグを入れ、括弧の中の引数ごとに `emit_typed_value` で `<arg>` を作る。形が違う項目は要素にせず、残余の検査に任せる。

**呼び出し元**　`_emit_call_tail`　**呼び出し先**　`split_top_level`、`el`、`emit_typed_value`

#### 4.7.34 `_emit_call(node, ins, table) -> None`

**役割**　`call` `invoke` `callbr` を変換する（仕様書 10.7 節）。

**処理内容**

1. `result` があれば `<output>`
2. `_split_callee` で分ける
3. 戻り値型を `describe_type` で `<type>` にする。戻り値属性があれば `<ret_attrs>` に `emit_param_attrs` で入れる。関数型があれば `emit_func_type`
4. 呼び出し先が `emit_inline_asm` で処理されなければ、`emit_value` で `<func_name>` を作る（定数式なら中に定数式の要素）
5. `<args>` を作り、引数ごとに `emit_typed_value` で `<arg>` を作る。`...` は `<vararg/>`（`musttail` の呼び出し）
6. 残りがあれば `_emit_call_tail` で `#N`、operand bundle、`invoke` / `callbr` の行き先を処理する
7. 修飾（`<callingconv>`、`<addrspace>`）を加える。修飾が `IMPLIED_ATTR` の組なら、`_add_implied` で要素に記録するだけにする（`ccc` は出力しない、仕様書 6.3 節）

```llvm
%u = call cc 11 i32 @g()
```

```xml
<call>
  <output>%u</output>
  <type>i32</type>
  <func_name>@g</func_name>
  <args/>
  <callingconv>cc11</callingconv>
  <attrs/>
  <metadata/>
</call>
```

**呼び出し元**　`emit_instruction`（`_HANDLERS` 経由）　**呼び出し先**　`el`、`_split_callee`、`describe_type`、`emit_param_attrs`、`emit_func_type`、`emit_inline_asm`、`emit_value`、`split_top_level`、`emit_typed_value`、`_emit_call_tail`、`_add_implied`

#### 4.7.35 `_emit_call_tail(node, ins, tail: str, table) -> None`

**役割**　呼び出しの引数リストより後ろの部分を処理する。

**処理内容**

1. `inline_fn_attrs` で `#N` と直接書かれた関数属性を読み進め、`(#N の並び, 残り)` を受け取る。`#N` は `ins.attrs` に加える（`invoke` の `#N` は行末に無いため、ここで取り出す。仕様書 10.7 節）。直接書かれた関数属性は読み飛ばされるだけなので、残余の検査で `<unparsed>` になる
2. 残りが `[` で始まれば、括弧の中を `_emit_bundles` で `<bundles>` にする
3. 残りが `to label %a unwind label %b` なら（`label` と `%a` の間の空白は無くてもよい。4 も同じ） `<normal>` と `<unwind>`（`invoke`）
4. 残りが `to label %a [ ... ]` なら `<fallthrough>` と `<indirects>`。`[ ]` の中の各項目から最初の `label` を除いて `<indirect>` にする（`callbr`）

どれにも当てはまらない部分は、残余の検査で報告される。

**呼び出し元**　`_emit_call`　**呼び出し先**　`inline_fn_attrs`、`match_bracket`、`_emit_bundles`、`el`、`split_top_level`

#### 4.7.36 `_emit_ret(node, ins, table) -> None`

**役割**　`ret` を変換する（仕様書 10.8 節）。

**処理内容**　`rest` が空か `void` なら `<type>void</type>` だけを作る。それ以外は型を `describe_type`、値を `emit_value` で `<input>` にする。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`read_type`、`describe_type`、`emit_value`

#### 4.7.37 `_emit_br(node, ins, table) -> None`

**役割**　`br` を変換する（仕様書 10.8 節）。

**処理内容**　部分が 1 つなら、最初の `label` を除いて `<dest>` にする。そうでなければ、条件の型を `<type>`、値を `<input>`、2 つ目と 3 つ目の部分から `label` を除いて `<iftrue>` と `<iffalse>` にする。3 つ目が無ければ `IndexError` になる（4.7.19 の例）。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`split_top_level`、`el`、`read_type`、`describe_type`、`emit_value`

#### 4.7.38 `_emit_switch(node, ins, table) -> None`

**役割**　`switch` を変換する（仕様書 10.8 節）。

**処理内容**　文字列の外の最初の `[` を表の始まり、最後の `]` を表の終わりとする（ラベルの名前が引用符で囲まれ、`[` などを含む場合があるため `_mask_strings` を使う）。`[` の前をカンマで分け、条件の型を `<type>`、値を `<input>`、2 つ目の部分から `label` を除いて `<default>` にする。表の中を正規表現 `\s*(.+?,\s*label\s+%名前)` で `値, label %bb` の組に分け、組ごとに `<case>` を作って、型を `<type>`、値を `<value>`、行き先を `<dest>` にする。

表の各行は `emit_function_body` が 1 つの命令に結合してから渡す（仕様書 8 章）。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`_mask_strings`、`split_top_level`、`read_type`、`describe_type`、`emit_value`、`el`

#### 4.7.39 `_emit_cmp(node, ins, table) -> None`

**役割**　`icmp` と `fcmp` を `<output>` `<cond>` `<type>` `<input1>` `<input2>` にする（仕様書 10.9 節）。定数式の比較にも使う。

**処理内容**　`rest` の最初の語を `<cond>` にし、残りの先頭の型を `<type>`、カンマで分けた値を `<input1>` `<input2>` にする。

**呼び出し元**　`emit_instruction`、`emit_constexpr`　**呼び出し先**　`el`、`read_type`、`describe_type`、`split_top_level`、`emit_value`

#### 4.7.40 `_emit_phi(node, ins, table) -> None`

**役割**　`phi` を `<output>` `<type>` `<incomings>` にする（仕様書 10.10 節）。

**処理内容**　型の後ろをカンマで分け、`[ ... ]` の各組の中をさらにカンマで分けて、1 つ目を `<value>`（型を値の型として渡す）、2 つ目を `<label>` にした `<incoming>` を作る。`[ ]` で囲まれていない部分は飛ばす。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`read_type`、`describe_type`、`split_top_level`、`emit_value`

#### 4.7.41 `_emit_select(node, ins, table) -> None`

**役割**　`select` を `<output>` `<type>`（条件の型）`<input>` `<iftrue>` `<iffalse>` にする（仕様書 10.11 節）。

**処理内容**　1 つ目の部分を条件として型と値に分ける。部分が 3 つ以上あれば、2 つ目と 3 つ目を `emit_typed_value` で `<iftrue>` と `<iffalse>` にする。2 つ以下なら作らず、残りは残余の検査で報告される。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`split_top_level`、`read_type`、`describe_type`、`emit_value`、`emit_typed_value`

#### 4.7.42 `_emit_fneg(node, ins, table) -> None`

**役割**　単項の `fneg` を `<output>` `<type>` `<input>` にする（仕様書 10.1 節）。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`read_type`、`describe_type`、`emit_value`

#### 4.7.43 `_emit_aggregate(node, ins, table) -> None`

**役割**　`extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` を変換する（仕様書 10.12 節）。定数式の `extractelement` `insertelement` `shufflevector` にも使う。

**処理内容**　1 つ目の部分の型を `<type>`、値を `<input>` にする。2 つ目以降の部分は、型が読めれば `emit_typed_value` で `<operandN>`、読めなければ（`0` などの定数の添字）テキストの `<index>` にする。`N` は 2 つ目の部分を 1 とする部分の番号で、`<index>` になった部分も番号を使うため、`<operandN>` の番号は飛ぶことがある。

**呼び出し元**　`emit_instruction`、`emit_constexpr`　**呼び出し先**　`el`、`split_top_level`、`read_type`、`describe_type`、`emit_value`、`emit_typed_value`

#### 4.7.44 `_emit_atomicrmw(node, ins, table) -> None`

**役割**　`atomicrmw` を `<output>` `<operation>` `<input>`（ポインタ）`<value>` `<align>` にする（仕様書 10.13 節）。

**処理内容**　最初の語が `%` `@` で始まらず型でもなければ、演算名として `<operation>` にする。残りをカンマで分け、1 つ目を `_pointer_node` で `<input>`、`align N` を `<align>`、それ以外を `emit_typed_value` で `<value>` にする。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`read_type`、`split_top_level`、`_pointer_node`、`emit_typed_value`

#### 4.7.45 `_emit_cmpxchg(node, ins, table) -> None`

**役割**　`cmpxchg` を `<output>` `<input>`（ポインタ）`<cmp>` `<new>` `<align>` にする（仕様書 10.13 節）。

**処理内容**　`align N` を除いた部分を順にポインタ（`_pointer_node`）、比較する値 `<cmp>`、新しい値 `<new>`（いずれも `emit_typed_value`）とする。4 つ目以降は無視し、残余の検査に任せる。最後に `<align>` を加える。2 つの順序は `emit_instruction` が `<success>` と `<failure>` にして `<align>` の前に入れる。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`split_top_level`、`_pointer_node`、`emit_typed_value`

#### 4.7.46 `_emit_landingpad(node, ins, table) -> None`

**役割**　`landingpad` を `<output>` `<type>` `<clauses>` にする（仕様書 10.14 節）。

**処理内容**　型を `<type>` にした後、正規表現 `\s*(cleanup|catch|filter)\b` で句を順に読む。句ごとに `<clause><kind>..</kind>` を作り、`cleanup` 以外は型を `read_type`、値を `_read_constant` で読んで `<type>` と `<value>` を加える。`filter` の値は配列定数なので、カンマで分けずに `_read_constant` で 1 つの定数として読む。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`read_type`、`describe_type`、`_read_constant`、`emit_value`

#### 4.7.47 `_emit_indirectbr(node, ins, table) -> None`

**役割**　`indirectbr` を `<type>` `<input>` `<dests>` にする（仕様書 10.8 節）。

**処理内容**　1 つ目の部分を型と値に分ける。2 つ目の部分が `[ ... ]` なら、中の各項目の型（`label`）を `read_type` で除き、値を `<dest>` にする。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`split_top_level`、`read_type`、`describe_type`、`emit_value`、`el`

#### 4.7.48 `_emit_va_arg(node, ins, table) -> None`

**役割**　`va_arg` を `<output>` `<type>` `<input>` `<result_type>` にする（仕様書 10.17 節）。

**処理内容**　1 つ目の部分を型と値に分け、2 つ目の部分（結果の型）を `<result_type>` の中に `describe_type` で書く。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`split_top_level`、`read_type`、`describe_type`、`emit_value`

#### 4.7.49 `_emit_unreachable(node, ins, table) -> None`

**役割**　`unreachable` の変換関数。何もしない（`<metadata>` は `emit_instruction` が加える）。

**呼び出し元**　`emit_instruction`　**呼び出し先**　なし

#### 4.7.50 `_strip_label(text: str) -> str`

**役割**　先頭の `label ` を除く（`label %bb` → `%bb`）。

**呼び出し元**　`_emit_catchswitch`、`_emit_catchret`　**呼び出し先**　なし

#### 4.7.51 `_emit_unwind(node, text: str) -> None`

**役割**　`unwind label %bb` を `<unwind>%bb</unwind>`、`unwind to caller` を `<unwind><caller/></unwind>` にする（仕様書 10.14 節）。

**処理内容**　`text` が `unwind` で始まらなければ何もしない。続きが `to caller` なら `<caller/>`、`label %名前` なら名前を入れる。どちらでもなければ `IRMLError` を送出する（仕様書 14.5 節）。

**呼び出し元**　`_emit_catchswitch`、`_emit_cleanupret`　**呼び出し先**　`el`、`IRMLError`

#### 4.7.52 `_emit_within(node, text: str) -> str`

**役割**　`within 親 ...` の親を `<within>` にし、残りを返す（仕様書 10.14 節）。`within` で始まらなければ `text` をそのまま返す。親は `none` か `%名前`。`within` と `%名前` の間の空白は無くてもよい（`within%p`）が、`within none` には空白が要る。

**呼び出し元**　`_emit_catchswitch`、`_emit_funclet_pad`　**呼び出し先**　`el`

#### 4.7.53 `_emit_catchswitch(node, ins, table) -> None`

**役割**　`catchswitch within 親 [label %h, ...] unwind ...` を `<output>` `<within>` `<handlers>` `<unwind>` にする（仕様書 10.14 節）。

**処理内容**　`_emit_within` の後、`[ ... ]` があれば各項目を `_strip_label` して `<handler>` にする。残りを `_emit_unwind` に渡す。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`_emit_within`、`match_bracket`、`split_top_level`、`_strip_label`、`_emit_unwind`

#### 4.7.54 `_emit_funclet_pad(node, ins, table) -> None`

**役割**　`catchpad` / `cleanuppad within 親 [引数...]` を `<output>` `<within>` `<args>` にする（仕様書 10.14 節）。

**処理内容**　`_emit_within` の後、`<args>` を作り、`[ ... ]` があれば各引数を `emit_typed_value` で `<arg>` にする。`[]` なら `<args/>`。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`_emit_within`、`match_bracket`、`split_top_level`、`emit_typed_value`

#### 4.7.55 `_emit_catchret(node, ins, table) -> None`

**役割**　`catchret from %pad to label %bb` を `<from>` と `<dest>` にする（仕様書 10.14 節）。`from` と `%pad` の間の空白は無くてもよい。形が合わなければ何も作らず、残余の検査に任せる。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`_strip_label`

#### 4.7.56 `_emit_cleanupret(node, ins, table) -> None`

**役割**　`cleanupret from %pad unwind ...` を `<from>` と `<unwind>` にする（仕様書 10.14 節）。`from` と `%pad` の間の空白は無くてもよい。形が合わなければ何も作らない。

**呼び出し元**　`emit_instruction`　**呼び出し先**　`el`、`_emit_unwind`

---

### 4.8 function / module level

関数の署名と本体、モジュールレベルの行（グローバル変数、メタデータ、属性グループなど）、コメントの配置、入力の行の整形、`irml_parse_module`、`main` と `_run` である。

#### 4.8.1 `_unquote(text: str) -> str`

**役割**　前後の空白を除き、両端が `"` なら取り除いて返す。

**呼び出し元**　`emit_global`（`section` など）、`irml_parse_module`（ヘッダの値）　**呼び出し先**　なし

#### 4.8.2 `_skip_ws(t: str, i: int) -> int`

**役割**　`t[i]` から空白を飛ばした位置を返す。

**呼び出し元**　`inline_fn_attrs`、`_read_constant`、`emit_signature`、`emit_attribute_group`　**呼び出し先**　なし

#### 4.8.3 `_read_constant(t: str, i: int) -> tuple[str, int]`

**役割**　型の後ろの定数を 1 つ読み、`(定数のテキスト, 次の位置)` を返す。`prefix` / `prologue` / `personality` の値と、`landingpad` の句の値に使う。

**処理内容**　空白を飛ばし、次のいずれかとして読む。

- `{` `[` `<` `(` で始まる：`match_bracket` で括弧の終わりまで
- `c"`：文字列の終わりまで
- `"`：文字列の終わりまで
- `@名前` か `%名前`（引用符で囲んだ名前を含む）：名前に使えない最初の文字の手前までを 1 つの値とする（`@f!dbg !5` は `@f` まで）
- それ以外：`TOKEN_AT_RE`（空白・カンマ・括弧以外の連続）を 1 つ読み、その語によって次のように続きを読む
    - `dso_local_equivalent` か `no_cfi`：続く 1 字句（`@f`）までを含める（仕様書 9.5 節）。続く字句が無ければ語だけ
    - `CONSTEXPR_OPCODES` の語か `splat`：語と `(` の間にある英小文字の語（`getelementptr inbounds (...)` の `inbounds`、`icmp eq (...)` の `eq`）を読み飛ばす
    - そのうえで、語が `[a-z_]+` で、空白の後に `(` が続けば、括弧の終わりまでを含める（`bitcast (ptr @f to ptr)`、`getelementptr inbounds (i8, ptr @g, i64 1)` などの定数式）

```llvm
define void @f() personality ptr getelementptr inbounds (i8, ptr @g, i64 1) {
```

この行の `personality` の値は `getelementptr inbounds (i8, ptr @g, i64 1)` 全体として読まれ、`<personality>` の `<value>` の中の `<getelementptr>` になる。

**呼び出し元**　`_emit_landingpad`、`emit_signature`　**呼び出し先**　`_skip_ws`、`match_bracket`、`skip_string`

#### 4.8.4 `_skip_token(t: str, i: int) -> int`

**役割**　意味を解釈せずに 1 つの字句を飛ばした位置を返す。文字列なら文字列の終わり、開き括弧なら括弧の終わり、それ以外は `TOKEN_AT_RE` の 1 字句（一致しなければ 1 文字）。

**呼び出し元**　`emit_signature`、`emit_attribute_group`（解釈できない部分を読み飛ばすため。飛ばした部分は残余の検査で報告される）　**呼び出し先**　`skip_string`、`match_bracket`

#### 4.8.5 `printed_calling_conv(written: str) -> str | None`

**役割**　書かれた呼び出し規約を、LLVM 18.1 の IR出力処理が出力する形にして返す（仕様書 6.3 節）。C の呼び出し規約なら `None`。

**処理内容**　`cc N` か `ccN` なら `N`、`CALLING_CONV_NUMBERS` にある名前ならその番号を求める。どちらでもない名前はそのまま返す。`read_calling_conv` が返す名前は `CCONV_KEYWORDS` の語か `ccN` / `cc N` に限られ、`CCONV_KEYWORDS` のうち `PRINTED_CALLING_CONVS` にも `CALLING_CONV_NUMBERS` にも無いのは `preserve_nonecc`（準備としての定義、仕様書 1.1 節）だけなので、実際にそのまま返るのはこの語である。番号が 0 なら `None`、`PRINTED_CALLING_CONVS` にあればその名前、無ければ `ccN` を返す。`cc 10` → `ghccc`、`cc 11` → `cc11`、`ccc` → `None`。

**呼び出し元**　`_split_callee`、`emit_signature`　**呼び出し先**　なし

#### 4.8.6 `_add_implied(node: etree._Element, text: str) -> None`

**役割**　`node` の `IMPLIED_ATTR` に `text` を追加する。既に値があれば改行で区切って後ろに足す（3.5 節）。

**呼び出し元**　`_emit_call`、`emit_signature`　**呼び出し先**　なし

#### 4.8.7 `read_calling_conv(text: str) -> tuple[str | None, str]`

**役割**　`text` の先頭の呼び出し規約を 1 つ読み、`(書かれた形, 残り)` を返す。無ければ `(None, text)`。

**処理内容**　先頭の語が `cc` で、空白と数字が続けば `cc N` として読む。語が `CCONV_KEYWORDS` にあるか `CC_NUMBER_RE`（`ccN`）に一致すれば、その語を返す。返す書かれた形は `cc 10` のように空白を含むことがある。

**呼び出し元**　`_split_callee`、`emit_signature`　**呼び出し先**　なし

#### 4.8.8 `_signature_starts(t: str) -> bool`

**役割**　`t` の先頭が `[戻り値属性] 型 @名前` の形かを返す。

**処理内容**　`strip_param_attributes` で属性を除き、`read_type` で型を読み、続きが `GLOBAL_RE` で始まれば真。

**呼び出し元**　`emit_signature`、`_reaches_signature`　**呼び出し先**　`strip_param_attributes`、`read_type`

#### 4.8.9 `_reaches_signature(t: str, limit: int = 8) -> bool`

**役割**　先頭の語を最大 `limit` 個飛ばすうちに `_signature_starts` が成り立つかを返す。

**呼び出し元**　`emit_signature`　**呼び出し先**　`_signature_starts`

#### 4.8.10 `emit_signature(node: etree._Element, header: str, table: TypeTable) -> None`

**役割**　`define` / `declare` のキーワードより後ろ（`define` は `{` を除いたヘッダ）から、`<define>` / `<declare>` の子要素を作る（仕様書 6.2〜6.4 節、12 章）。

**処理内容**　子要素は `<type>`、`<ret_attrs>`、`<func_name>`、`<args>`、修飾（書かれた順）、`<attrs>`、`<metadata>` の順になる。修飾は入れ子の関数 `modifier(name, value)` で、親を持たない要素としてリスト `modifiers` に溜め、最後にまとめて加える。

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
    - `prefix` `prologue` `personality` に型と定数が続く：修飾の中に `describe_type` で `<type>`、`emit_value` で `<value>` を置く（定数は `_read_constant` で読む）
    - `comdat`：`comdat(...)` なら括弧の中身を内容とする修飾、括弧が無ければ空の `<comdat/>`
    - `align N`：内容が `N` の修飾
    - `addrspace(N)`：内容が `N` の修飾。`addrspace (N)` のように `(` の前に空白があってもよい
    - 呼び出し規約：2 と同じ扱い
    - `FN_ATTR_KEYWORDS` か `LEGACY_FN_ATTRS` の語：直接書かれた関数属性なので、要素にせず読み飛ばす（後に `(` があれば括弧ごと）
    - `MODIFIER_KEYWORDS` の語：値の無い修飾（実際には、この位置に来るのは `unnamed_addr` などの `LINKAGE_KEYWORDS` の語である）
    - それ以外：`_skip_token` で飛ばす
5. 修飾を加え、`emit_attrs` で `<attrs>`、`emit_metadata` で `<metadata>` を加える

要素にせずに飛ばした部分は、呼び出し元の `report_unparsed_header`（`define`）や `report_unparsed`（`declare`）が `<unparsed>` として報告する。

```llvm
define dso_local newcc_2030 noundef i32 @d() {
```

この行では、`dso_local` が修飾、`newcc_2030` は 2 の未知の語、`noundef` は戻り値属性になり、`newcc_2030` だけが `<unparsed>` になる（仕様書 14.4 節の例）。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`read_calling_conv`、`printed_calling_conv`、`_add_implied`、`_skip_ws`、`_signature_starts`、`_reaches_signature`、`strip_param_attributes`、`read_type`、`describe_type`、`emit_param_attrs`、`el`、`split_top_level`、`match_bracket`、`skip_string`、`_skip_token`、`_read_constant`、`emit_value`、`sanitize_tag`、`emit_attrs`、`emit_metadata`

#### 4.8.11 `emit_debug_record(body_el: etree._Element, code: str, table: TypeTable) -> etree._Element`

**役割**　デバッグレコード `#dbg_value(...)` などを、`#` を除いた名前の要素にする（仕様書 10.16 節）。準備としての定義である。

**処理内容**　`DEBUG_RECORD_RE` で名前を読み、括弧の中をカンマで分けて、引数ごとに `<value>` を作り `fill_metadata_value` で中身を書く。引数の位置に役割は付けない。最後に `report_unparsed` で検査する。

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

**呼び出し元**　`emit_function_body`　**呼び出し先**　`sanitize_tag`、`match_bracket`、`split_top_level`、`fill_metadata_value`、`report_unparsed`

#### 4.8.12 `emit_uselistorder(parent: etree._Element, code: str, table: TypeTable) -> etree._Element`

**役割**　`uselistorder 型 値, { 番号, ... }` と `uselistorder_bb @f, %bb, { 番号, ... }` を要素にする（仕様書 6.5 節）。

**処理内容**　`USELISTORDER_RE` でキーワードと残りに分け（キーワードの後は空白か、空白無しの `@` `%`。`uselistorder_bb@f` も読む）、キーワードを要素名とする。残りをカンマで分け、最後の部分を `{ ... }` の番号の並び、それより前をオペランドとする。`uselistorder_bb` ではオペランドを `<func_name>` と `<block_ref>` に、`uselistorder` では型を `describe_type`、値を `emit_value` で `<value>` にする。番号を `<indices>` の中の `<index>` に並べ、`report_unparsed` で検査する。

**呼び出し元**　`emit_function_body`（関数内）、`irml_parse_module`（モジュールレベル）　**呼び出し先**　`split_top_level`、`el`、`read_type`、`describe_type`、`emit_value`、`report_unparsed`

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

**呼び出し元**　`emit_function_body`　**呼び出し先**　`comment_element`

#### 4.8.17 `place_comments(node, before, inside, after=None) -> None`

シグネチャ：`place_comments(node: etree._Element, before: list[str], inside: list[str], after: etree._Element | None = None) -> None`

**役割**　1 つの行（または文）に対応するコメントをまとめて置く。

**処理内容**　`before`（前のコメントだけの行）を `node` の直前に兄弟として、入力の順に `addprevious` で置く。`inside`（行の末尾のコメント）を `attach_comments(node, inside, after)` で置く。

`<header>` に対して呼ばれた場合、`before` のコメントは `<header>` の直前、すなわちルートの先頭寄りに置かれる。`<header>` は最初に作られるので、ヘッダの行がファイルの途中にあっても、その前のコメントだけの行は `<header>` の直前に移る。

**呼び出し元**　`emit_function_body`、`irml_parse_module`　**呼び出し先**　`comment_element`、`attach_comments`

#### 4.8.18 `_yields_value(ins: Instruction) -> bool`

**役割**　`%x =` が書かれていなくても結果の値を持つ命令かを返す（仕様書 9.1 節）。

**処理内容**　opcode が `VALUE_OPCODES` にあれば真。`call` `invoke` `callbr` は、`rest` の最初の `@` か `%` より前に `void` が 1 つの字句として（`_KW_BEFORE` と `_KW_AFTER` で前後を確かめて）あれば偽、無ければ真。`call addrspace(1)void @f()` のように空白を挟まない `void` も見つかる。呼び出し先がインラインアセンブリの場合は `@` も `%` も無いので、`rest` 全体（アセンブリ文字列を含む）で `void` を探す。

**呼び出し元**　`emit_function_body`（入れ子の `flush`）　**呼び出し先**　なし

#### 4.8.19 `emit_function_body(define_el, body_lines, table, line_index=None) -> list[str]`

シグネチャ：`emit_function_body(define_el: etree._Element, body_lines: list[str], table: TypeTable, line_index: list[int] | None = None) -> list[str]`

**役割**　関数の本体の行（`{` と `}` の間）から `<block>` と命令の要素を作り、`define_el` の直下に加える（仕様書 8 章）。最後の命令と `}` の間のコメントだけの行を返す。

`line_index` は `body_lines` の各行の、論理的な行（`_LINES`）の中での番号である。残余の検査で `<unparsed>` に整形前のテキストを入れる（`written_slices`）ため、命令ごとに `_CTX` に入れる。`irml_parse_module` は常に渡す。`None` のときは `_CTX` を空にするので、`<unparsed>` には整形後のテキストが入る。

**処理内容**

**名前の無い値の番号**　`counter["next"]` に次の番号を持つ。まず `<args>` の各 `<arg>` を見て、`<value>` が無ければ `%番号` の `<value>` を加え（`IMPLIED_ATTR` に空文字列を入れる）、番号を進める。`<value>` が `%N` なら次の番号を `N + 1` にする（仕様書 6.4 節）。

**入れ子の関数**

- `note_number(name)`：`name` が `N` か `%N` なら、`removeprefix("%")` で `%` を除いて数にし、次の番号を `N + 1` にする
- `open_block(name, comment)`：`<block>`、`<label>`（`name` があれば `<name>`）、`<body>` を作り、`state["body"]` を新しい `<body>` にし、`state["terminated"]` を偽にする。`note_number(name)` を呼ぶ。引数 `comment` は使われない
- `starts_instruction(code)`：行が新しい命令を始めるかを返す。`%x =` で始まる、デバッグレコード、`KNOWN_OPCODES` の語で始まる（直後がカンマでもよい）のいずれかなら真
- `flush()`：溜めた行（`pending_code` など）を 1 つの命令として処理する。空でないコードを空白 1 つでつないで前後の空白を除く。`_CTX` を溜めた行の番号（`pending_index`。`line_index` が `None` なら空のリスト）にし、溜めた内容を空に戻す。コードが空なら何もしない。`<body>` がまだ無ければ（ラベルの無い entry ブロック）、番号を 1 つ進めてから名前の無いブロックを開く。直前が終端命令なら（`state["terminated"]`）、次の番号を名前とするブロックを開く（仕様書 8 章）。デバッグレコードなら `emit_debug_record`、それ以外は `parse_instruction` で分解し、`result` が無く `_yields_value` が真なら `%番号` を `result` にして（仕様書 9.1 節）、`note_number` で番号を進め、`emit_instruction` で要素にする。opcode が `TERMINATOR_OPCODES` にあれば `state["terminated"]` を真にする。最後に `place_comments`（前のコメントだけの行と行の末尾のコメント）と `lead_comments`（途中のコメントだけの行）を呼ぶ

**行ごとの処理**

1. 行の番号 `index` を `line_index` から得る（`None` なら −1）。`strip_comment` でコードとコメントに分ける
2. コードが空でコメントがあれば、`carry` に溜める。古い形式の `; <label>:N` もただのコメントである
3. `uselistorder` の行：`flush()` の後、`state["uselistorder"]` を真にし、`_CTX` をこの行の番号だけ（`line_index` が `None` なら空）にし、`define_el` の直下の `<uselistorders>`（無ければ作る）に `emit_uselistorder` で加え、コメントを置く
4. ラベルの行（`LABEL_RE`）：`flush()` の後、`open_block` でブロックを開き、ラベルの行の末尾のコメントを `<label>` の直後に、前のコメントだけの行を `<block>` の直前に置く。開いているブロックが終端命令で終わっていなければ（`state["body"]` があり `state["terminated"]` が偽）、`IRMLError`（`expected instruction opcode`）を送出する
5. 溜めている命令があり、その括弧が閉じていない（`bracket_delta` の和が 0 でない）か、この行が新しい命令を始めない場合：継続行として溜める（行の番号は `pending_index` に加える）。この行の前のコメントだけの行は `pending_mid` に、末尾のコメントは `pending_comments` に加える。`switch` の表の行、`invoke` の `to label ...` の行、`landingpad` の句の行がこれに当たる
6. それ以外：`flush()` の後、この行（と行の番号）を新しい命令として溜め始める。`carry` を `pending_before` にする

最後に `flush()` を呼ぶ。ブロックが 1 つも無ければ `IRMLError`（`function body requires at least one basic block`）を、最後のブロックが終端命令で終わっていなければ `IRMLError`（`expected instruction opcode`）を送出する。`carry` に残ったコメントだけの行を返す。

**関数の構文の検査**（仕様書 8 章、14.5 節）　`state["uselistorder"]` は、関数内の `uselistorder` を読んだ後に真になる。真になった後に命令（`flush` の中）かラベルが来れば `IRMLError`（`expected uselistorder directive`）を送出する。これらは LLVM 18.1.3 の `LLParser::parseFunctionBody` と `parseBasicBlock` と同じ条件である。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`el`、`strip_comment`、`emit_uselistorder`、`place_comments`、`bracket_delta`、`emit_debug_record`、`parse_instruction`、`_yields_value`、`emit_instruction`、`lead_comments`、`IRMLError`

#### 4.8.20 `split_key_value(text: str) -> tuple[str | None, str]`

**役割**　`key: value` を括弧と文字列の外の最初の `:` で分ける。`:` が無ければ `(None, text)`。

**呼び出し元**　`emit_metadata_value`（特殊ノードのフィールド）　**呼び出し先**　`skip_string`

#### 4.8.21 `emit_mdtuple_elem(mdtuple: etree._Element, entry: str, table: TypeTable) -> etree._Element`

**役割**　`!{ ... }` の 1 つの要素を `<elem>` にする（仕様書 13.2 節）。

**処理内容**　`!DIExpression(...)` なら `emit_metadata_value` で中に `<DIExpression>` を置く。`!` で始まらず `null` でもなく、型と値に分けられるもの（`i32 7`）なら、`describe_type` で `<type>`、`emit_value` で `<value>` を置く。それ以外（`!N`、`!"s"`、`null`、その場に書かれた `!{...}`）は書かれたとおりの文字列を内容とする。

**呼び出し元**　`emit_metadata_value`　**呼び出し先**　`emit_metadata_value`、`read_type`、`describe_type`、`emit_value`

#### 4.8.22 `emit_metadata_value(node, value, table=None) -> None`

シグネチャ：`emit_metadata_value(node: etree._Element, value: str, table: TypeTable | None = None) -> None`

**役割**　`!N = ...` の右辺（`storage` のキーワードを除いたもの）を書く（仕様書 13.2 節）。`metadata` 型の値の `!DIExpression(...)` にも使う（仕様書 9.5 節）。

**処理内容**

- `!{ ... }`：`<mdtuple>` を作り、要素ごとに `emit_mdtuple_elem` で `<elem>` を加える。`table` が無ければ空の `TypeTable` を使う
- `!名前( ... )`：`名前` を要素名とする要素を作り、括弧の中をカンマで分ける。各項目を `split_key_value` で分け、キーがあればキーを要素名、値を内容とする要素、無ければ `<value>` にする。値は分解しない（仕様書 19 章の 1）
- それ以外（`!7`、`!"..."`）：`<value>` に書かれたとおり入れる

**呼び出し元**　`fill_metadata_value`、`emit_mdtuple_elem`、`irml_parse_module`　**呼び出し先**　`TypeTable`、`emit_mdtuple_elem`、`match_bracket`、`sanitize_tag`、`split_top_level`、`split_key_value`、`el`

#### 4.8.23 `emit_type_definition(root: etree._Element, name: str, definition: str, table: TypeTable) -> None`

**役割**　型定義 `%名前 = type ...` を `<ident_struct>` か `<ident_packed_struct>` にしてルートに加える（仕様書 5 章）。

**処理内容**　右辺が `opaque` でも構造体（`struct_fields` が `None` でない）でもなければ `IRMLError` を送出する（仕様書 5.4 節）。`<{ ... }>` なら `<ident_packed_struct>`、それ以外は `<ident_struct>` を作り、`<name>` に型名を入れる。`opaque` なら `<opaque/>` を加えて終わる。構造体なら `<members>` を作り、フィールドごとに `render_type` でコア型要素を置く（仕様書 5.1 節、5.2 節）。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`struct_fields`、`IRMLError`、`el`、`render_type`

#### 4.8.24 `render_value_type(parent: etree._Element, type_text: str, table: TypeTable) -> etree._Element`

**役割**　`alias` と `ifunc` の値の型を 1 つの要素として加える（仕様書 11 章「`alias` と `ifunc` の値の型」）。型を取る属性の関数型にも使う（仕様書 6.4 節）。

**処理内容**　`read_type` で読んだ型の後ろが `( ... )` だけなら関数型として、`<function>` を作り、戻り値型を `describe_type` で `<type>`、引数を `<args>` の中の `<arg>`（型は `describe_type`）と `<vararg/>` にする。それ以外は `render_type` でコア型要素にする。

**呼び出し元**　`attr_element`、`emit_global`　**呼び出し先**　`read_type`、`match_bracket`、`describe_type`、`split_top_level`、`render_type`

#### 4.8.25 `emit_global(parent: etree._Element, line: str, table: TypeTable) -> list[str]`

**役割**　グローバル変数・`alias`・`ifunc` の行を `<global>` にして `parent`（`<globals>`）に加え、残余の検査に渡す `implied` のリストを返す（仕様書 11 章）。

**処理内容**

1. `@名前 =` の名前を `<name>` にする
2. **`global` などより前の修飾**：語が `global` `constant` `alias` `ifunc` なら、それを種類として止まる。`addrspace` か `LINKAGE_KEYWORDS` の語なら修飾として溜める。`addrspace` と `thread_local` に限り、後ろに `(...)` があれば（`(` の前の空白は問わない）中身を値とする（`thread_local(initialexec)`、`addrspace ( 1 )`）。それ以外の語は、その後ろ（文字列の中を除く）に `global` `constant` `alias` `ifunc` の語が 1 つの字句として（`_KW_BEFORE`・`_KW_AFTER`）あれば、未知の語として要素にせずに飛ばす（`<unparsed>` で報告される、仕様書 14 章）。無ければ止まる。`<kind>` に種類を入れる
3. **末尾の `#N`**：`ATTR_GROUP_TAIL_RE` で取り除いて属性グループ参照として溜める。その後、末尾がカンマなら `removesuffix(",")` でカンマを 1 つだけ除く
4. **末尾の文字列属性**：`GLOBAL_STRING_ATTR_TAIL_RE` で末尾の `"k"="v"` を繰り返し取り除く（直前が `section` などのキーワードなら値なので取り除かない）。取り除くたびに、残りの末尾のカンマを 1 つだけ除く。取り除いた文字列属性は要素にしない（仕様書 11 章）。その前に `#N` があれば、それも取り除き、同じく末尾のカンマを 1 つだけ除く
5. 残りをカンマで分ける
    - `alias` / `ifunc`：1 つ目を `render_value_type` で値の型にする。2 つ目を `<aliasee>` / `<resolver>` にし、型と値に分けられれば `<type>` と `<value>`、分けられなければ（定数式）`<value>` だけにする。3 つ目以降を後続の項目とする
    - グローバル変数：1 つ目を型と初期化子に分ける。修飾に `external` か `extern_weak` があれば宣言なので初期化子を空にする。そうでなければ、初期化子の末尾にカンマ無しで書かれた属性の語（`GLOBAL_INLINE_ATTR_TAIL_RE` に一致し、語が `GLOBAL_INLINE_ATTR_WORDS` にあるもの）を繰り返し除く。`render_type(node, 型, initializer=初期化子, implied=implied)` で型と初期化子を書く。2 つ目以降を後続の項目とする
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

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`el`、`match_bracket`、`_mask_strings`、`split_top_level`、`render_value_type`、`read_type`、`describe_type`、`emit_value`、`render_type`、`_unquote`、`emit_attrs`、`emit_metadata`

#### 4.8.26 `emit_attribute_group(node: etree._Element, body: str) -> None`

**役割**　`attributes #N = { ... }` の `{ }` の中の属性を、書かれた順に 1 つずつ要素にする（仕様書 13 章）。

**処理内容**　先頭から次を繰り返す。

- `"key"` / `"key"="value"`：`emit_string_attr` で `<string_attr>`
- 語に `(` が続く（間の空白は問わない。`memory ( none )`）：`attr_element(語, 括弧の中)` で要素にする（`memory` などは分解される）
- 語に `= 値` が続く：値を内容とする要素（`alignstack=16` → `<alignstack>16</alignstack>`）
- 語が `GROUP_ATTR_KEYWORDS` にある：空要素
- それ以外の語：要素にしない（`argmemonly` などの古い書き方。仕様書 14.6 節）
- 語でないもの：`_skip_token` で飛ばす

要素にしなかったものは、`irml_parse_module` の `report_unparsed` で報告される。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`_skip_ws`、`emit_string_attr`、`match_bracket`、`attr_element`、`el`、`_skip_token`

#### 4.8.27 `escape_xml_invalid(text: str) -> str`

**役割**　XML 1.0 に書けない制御文字（`\x00`〜`\x08`、`\x0b`、`\x0c`、`\x0e`〜`\x1f`）を `\XX`（16 進 2 桁、大文字）に置き換える（仕様書 14.6 節）。コメントの中のものも置き換える。

**呼び出し元**　`logical_lines`　**呼び出し先**　なし

#### 4.8.28 `_scan(line: str, in_string: bool) -> tuple[str, str | None, bool]`

**役割**　1 つの物理的な行を、`(コード, コメントまたは None, 行末が文字列の中か)` に分ける。文字列が行をまたぐ場合に対応するため、行の始まりが文字列の中かを `in_string` で受け取る。

**処理内容**　`"` が無い行は走査しない：`in_string` なら行全体が文字列の中なので `(line, None, True)`、そうでなければ最初の `;` で分けて返す。`"` がある行は、`"` で文字列の内外を切り替え、文字列の外の最初の `;` で分ける。`;` があれば行末は文字列の外である。

**呼び出し元**　`logical_lines`（入れ子の `continues` を含む）　**呼び出し先**　なし

#### 4.8.29 `_escape_in_strings(line: str, in_str: bool = False) -> tuple[str, bool]`

**役割**　1 つの物理的な行の、文字列リテラルの中の制御文字（`\x00`〜`\x1f` と `\x7f`）を `\XX` に置き換え（仕様書 14.6 節）、置き換えた行と、行の終わりで文字列の中にいるかを返す。

**処理内容**　`"` が無く `in_str` も偽の行は、置き換える文字が無いのでそのまま返す。それ以外は `in_str`（前の行から続く文字列の中で始まるか）から始めて、`"` で文字列の内外を切り替えながら 1 文字ずつ見る。文字列の外の `;` から行末まではコメントなので、そのまま残す。`logical_lines` は、各行の戻り値の 2 つ目を次の行の `in_str` に渡すので、複数の行にまたがる文字列の 2 行目以降でも内外を正しく判定する（2 行目の文字列の後ろのタブを書き換えない）。前段の `escape_xml_invalid` が XML に書けない文字を既に置き換えているので、ここで実際に置き換わるのは主にタブ、`\x7f`、`\n` を伴わない単独の復帰（`\r`）である。

**呼び出し元**　`logical_lines`　**呼び出し先**　なし

#### 4.8.30 `_depth(code: str) -> int`

**役割**　文字列の外の括弧の開きと閉じの差を返す。`(` `[` `{` `<` を +1、閉じ括弧を −1 とする（`bracket_delta` と異なり `<` `>` も数える）。

**呼び出し元**　`_split_assignments`、`_split_unassigned`、`_split_global_defs`、`_split_metadata_defs`、`_split_body_text`、`logical_lines`　**呼び出し先**　`skip_string`

#### 4.8.31 `_brace_depth(code: str, pair: str = "{}") -> int`

**役割**　文字列の外の、`pair` の 1 種類の括弧の開きと閉じの差を返す。

**処理内容**　`pair` のどちらの括弧も無ければ走査せずに 0 を返す。あれば先頭から走査し、`"` は `skip_string` で飛ばす。

**呼び出し元**　`logical_lines`（`{}`、`()`、`[]` について）　**呼び出し先**　`skip_string`

#### 4.8.32 `_top_level_has(code: str, ch: str) -> bool`

**役割**　括弧と文字列の外に文字 `ch` があるかを返す。

**呼び出し元**　`logical_lines`（`declare` の行に `@` があるか）　**呼び出し先**　`skip_string`

#### 4.8.33 `_split_assignments(code: str) -> list[str]`

**役割**　1 行に `%a = ... %b = ...` のように複数の命令が書かれているとき、2 つ目以降の `%x =` の前で分ける（仕様書 14.6 節）。

**処理内容**　`ASSIGN_SPLIT_RE`（`%名前` か `%番号` の後に `=` が続く位置。前の空白と `=` の前後の空白は無くてもよい：`%x%z=fsub`）の一致のうち、行の先頭でなく、それより前の括弧が閉じていて（`_depth` が 0）、文字列の中でないものの位置で分ける。空の部分は除く。`=` の後の空白を前提にしないのは、`LLLexer` が `=` を 1 つの字句として読み、名前は名前の文字の並びで終わるからである（仕様書 14.6 節）。

**呼び出し元**　`_split_body_text`、`logical_lines`　**呼び出し先**　`_depth`、`_in_string`

#### 4.8.34 `_split_unassigned(code: str) -> list[str]`

**役割**　1 行に `%x =` の無い 2 つ目の命令がある場合（`store i32 %v, ptr %p, align 4 ret void`）、その opcode の前で分ける（仕様書 14.6 節）。

**処理内容**　文字列の中を消した行で `_STMT_START_RE`（名前の文字・`%` `@` `!` `#` `^` `"` の直後でない位置にあり、後ろに名前の文字が続かない opcode の語。空白の後に限らず `)` の直後なども含む：`call void @g()ret void`）を探し、次のいずれかに当たる一致は除く：行の先頭、直前が `=` で終わる、直前の語（`=` に続けて書かれた語も含む。`%x=tail call` の `tail`）が `atomicrmw` `volatile` `tail` `musttail` `notail`、括弧の中、`CONSTEXPR_OPCODES` の語の後に（語を挟んで）`(` が続くもの。残った位置で分け、2 つ目以降の部分に元の行の字下げを付ける。

**呼び出し元**　`_split_body_text`、`logical_lines`　**呼び出し先**　`_mask_strings`、`_depth`

#### 4.8.35 `_split_global_defs(code: str) -> list[str]`

**役割**　モジュールレベルの 1 行に複数のグローバル変数の定義がある場合（`... align 1@"b" = internal global ptr @a`）、2 つ目以降の `@名前 =` の前で分ける。

**処理内容**　文字列の中を消した行で `GLOBAL_DEF_SPLIT_RE`（`@名前` の後に `=` が続く位置。`=` の前後の空白は無くてもよい：`align 1@b=internal`）の一致を探し、行の先頭でなく、一致の終わりまでの括弧が閉じているものの位置で分ける。

**呼び出し元**　`_split_metadata_defs`　**呼び出し先**　`_mask_strings`、`_depth`

#### 4.8.36 `_split_metadata_defs(code: str) -> list[str]`

**役割**　モジュールレベルの 1 行を、複数の定義に分ける（仕様書 14.6 節）。

**処理内容**　行が `@` で始まれば `_split_global_defs` に任せる。`!` で始まらなければそのまま返す。`!` で始まれば、`METADATA_DEF_SPLIT_RE`（`!名前 =` の前）の一致のうち、括弧の外で文字列の中でなく、行の先頭でないものの位置で分ける（`!9 = !{null}!10 = ...`）。関数名に反して、グローバル変数の行も扱う。

**呼び出し元**　`logical_lines`　**呼び出し先**　`_split_global_defs`、`_depth`、`_in_string`

#### 4.8.37 `_in_string(code: str, pos: int) -> bool`

**役割**　位置 `pos` が文字列リテラルの中かを返す。

**呼び出し元**　`_split_assignments`、`_split_metadata_defs`、`logical_lines`　**呼び出し先**　`skip_string`

#### 4.8.38 `_body_brace(code: str) -> int | None`

**役割**　`define` の文で、関数の本体を開く `{` の位置を返す。無ければ `None`。

**処理内容**　最初の `@名前` か `@N` の後の最初の `(` から `match_bracket` で引数リストを飛ばし、その後ろで括弧の外にある `{` のうち最後のものの位置を返す。`prologue <{ ... }>` などの括弧の中の `{` は除かれる。

**呼び出し元**　`logical_lines`（入れ子の `continues` を含む）　**呼び出し先**　`match_bracket`、`skip_string`

#### 4.8.39 `_closing_brace(text: str) -> int | None`

**役割**　本体を開く `{` の直後から始まる `text` の中で、本体を閉じる `}`（深さ 0 の `}`）の位置を返す。無ければ `None`。

**呼び出し元**　`logical_lines`　**呼び出し先**　`skip_string`

#### 4.8.40 `_split_body_text(text: str) -> list[str]`

**役割**　1 行に書かれた関数の本体のコードを、ラベルと命令の行に分ける（仕様書 14.6 節）。

**処理内容**　`_split_assignments` で分けた各部分について、先頭の `ラベル:`（`LABEL_AND_CODE_RE`、`%` `@` `!` `#` で始まらないもの）を切り出す、ラベルだけの部分はそのまま、末尾の `ラベル:`（`CODE_AND_LABEL_RE`、括弧の外）を切り出す、という処理を繰り返す。命令の行には字下げ 2 つを付ける。最後に、ラベルでない行を `_split_unassigned` で分ける。

**呼び出し元**　`logical_lines`　**呼び出し先**　`_split_assignments`、`_depth`、`_split_unassigned`

#### 4.8.41 `_unescape_lexed(body: str) -> bytes`

**役割**　引用符の中の `\\` と `\XX` を 1 バイトに戻したバイト列を返す（LLVM の `UnEscapeLexed` と同じ。仕様書 14.6 節）。

**処理内容**　文字列を UTF-8（`surrogateescape`）でバイト列にし、`\\` を `\`、`\` と 16 進 2 桁を 1 バイトにする。それ以外の `\` はそのまま残す。

**呼び出し元**　`_name_segments`　**呼び出し先**　なし

#### 4.8.42 `printed_name(prefix: str, name: bytes) -> str`

**役割**　名前を、LLVM 18.1 の IR出力処理が出力する形にして返す（仕様書 14.6 節）。

**処理内容**　名前が空でなく、数字で始まらず、すべてのバイトが `[-a-zA-Z0-9._]` なら、`prefix` を付けて引用符無しで返す。そうでなければ引用符で囲み、表示できる ASCII 文字（`\` と `"` を除く）はそのまま、それ以外のバイトは `\XX` として返す。`$` は引用符の要る文字である。

**呼び出し元**　`_name_segments`　**呼び出し先**　なし

#### 4.8.43 `normalize_spacing(line: str) -> str`

**役割**　字句の間の空白を、IR出力処理が出力する形にそろえる（仕様書 14.6 節）。IR出力処理が空白を入れる箇所には空白を補い、空白を入れない箇所の空白は除く。LLVM 18.1 の IRパーサはどちらの形も同じ字句に分けて読む。

**処理内容**　コメントを除き、文字列の中を消したコード（`_mask_strings`）で、次の一致を探す。どれも無ければ行をそのまま返す。

| 正規表現 | 対象 | 編集 |
|---|---|---|
| `GLUED_X_RE` | 数の直後の `x`（`16x i16`） | 数の後に空白を入れる（`16 x i16`） |
| `GLUED_INT_RE` | 整数型の直後の負の数（`i16-1`）。ラベルの名前の一部は除く | 型の後に空白を入れる（`i16 -1`） |
| `GLUED_KW_RE` | 語の直後の `<` `[` `{` `%` `@` `!`（`fmul<4 x float>`、`inbounds%T`） | 語の後に空白を入れる（`fmul <4 x float>`、`inbounds %T`） |
| `SPACED_PAREN_RE` | `_GLUED_PAREN_WORDS` の語、または `!` と大文字で始まる特殊なメタデータの名前（`!DIExpression` など）と `(` の間の空白（`memory ( none )`、`addrspace (1)`、`!DIExpression ()`） | 空白を除く（`memory( none )`） |
| `GLUED_STR_RE` | 語の直後の `"`（`asm"nop"`、`asm sideeffect"nop"`、`section".x"`）。文字列定数の `c"` は除く | 語の後に空白を入れる（`asm "nop"`） |
| `SPACED_PACKED_RE` | パック構造体の `<` と `{` の間、`}` と `>` の間の空白（`< { i32 } >`） | 空白を除く（`<{ i32 }>`） |

`GLUED_X_RE`・`GLUED_INT_RE`・`GLUED_KW_RE`・`GLUED_STR_RE`・`SPACED_PAREN_RE` の語は、名前の途中（直前が名前の文字か `%` `@` `!` `#` `^` `"`、`_NOT_AFTER`）にあるものを除く。編集は `(位置, 挿入する文字列, 削除する文字数)` の組として集め、位置の大きいものから順に適用するので、前の編集が後の編集の位置をずらさない。最後にコメントを元のまま付け直す。括弧の中の空白（`( none )`）は変えない。

この整形によって字句の間の空白の違いが XML に影響しないことは、テストのスクリプト `tests/llvmtest/spacing.py` で検査されている。

```llvm
%T = type < { i32 } >
attributes #0 = { memory ( none ) }
```

この 2 行は、`%T = type <{ i32 }>` と `attributes #0 = { memory( none ) }` として変換される（前者は `<ident_packed_struct>`、後者は 3 つの子を持つ `<memory>` になる）。

**呼び出し元**　`normalize_line`　**呼び出し先**　`strip_comment`、`_mask_strings`

#### 4.8.44 `_spacing_segments(line: str) -> list[tuple[str, int, int]] | None`

**役割**　`normalize_spacing(line)` の結果を、区間 `(テキスト, 開始, 終了)` の並びとして返す。各区間は、結果の一部分のテキストと、それが表す `line` の範囲 `line[開始:終了]` の組である。編集が重なる場合は `None` を返す（その行には位置の対応表を作らない。`normalize_line`、`written_slices`）。

**処理内容**　`normalize_spacing` と同じく、コメントを除いて文字列の中を消したコードで、同じ 6 つの正規表現から編集 `(位置, 挿入する文字列, 削除する文字数)` を集める。編集を位置の小さい順（同じ位置では挿入する文字列の順）に見て、前の編集の終わり `cur` より前から始まる編集があれば `None` を返す。そうでなければ、変えない部分 `(code[cur:位置], cur, 位置)` と編集の部分 `(挿入する文字列, 位置, 位置 + 削除する文字数)` を交互に並べ、最後に残りの部分（コメントを含む）`(line[cur:], cur, len(line))` を加える。編集が無ければ、行全体の 1 区間になる。

`normalize_spacing` は編集を位置の大きい順に適用し、重なりを調べない。重なる編集が無い場合、区間のテキストをつないだものは `normalize_spacing(line)` と同じになる。

**呼び出し元**　`normalize_line`　**呼び出し先**　`strip_comment`、`_mask_strings`

#### 4.8.45 `_segment_maps(line: str, segs: list[tuple[str, int, int]]) -> tuple[str, list[int], list[int]]`

**役割**　区間の並び `segs` から、区間のテキストをつないだ文字列 `new` と、`new` の各位置（0 から `len(new)` まで）が表す `line` の位置の最小 `lo` と最大 `hi` の対応表を作って返す。

**処理内容**　`lo` を `len(line)`、`hi` を 0 で初期化し、区間ごとに、`new` の位置と `line` の位置の組を作って `lo` は最小、`hi` は最大を取る。

- テキストが `line[開始:終了]` と同じ区間：区間の中の各位置を 1 対 1 に対応させる
- 異なる区間（挿入、削除、名前の書き換え）：区間の始まりの位置は `開始`（テキストが空なら最大を `終了`）、区間の中の位置は `開始`〜`終了`、テキストが空でなければ区間の終わりの位置は `終了` に対応させる

削除（テキストが空）では、`new` の 1 つの位置が `line` の削除した範囲全体に対応する。

**呼び出し元**　`normalize_line`　**呼び出し先**　なし

#### 4.8.46 `normalize_line(line: str) -> str`

**役割**　`normalize_names(normalize_spacing(line))` を返す。行が変わった場合は、整形前の行と、整形後の位置から整形前の位置への対応表を `_WRITTEN` に記録する（3.6 節）。`logical_lines` が、返す行のそれぞれに対して順に呼ぶ。

**処理内容**

1. `new = normalize_names(normalize_spacing(line))` を求める
2. `new` が `line` と異なれば、キー `k` を `_NORMALIZED_COUNT[0]`（この行の、`logical_lines` の結果の中の添字）とし、次を行う
    - `_spacing_segments(line)` が `None` なら記録しない
    - そうでなければ、`_segment_maps` で空白の整形後の行 `mid` と対応表を作る。`_name_segments(mid)`（`None` なら `mid` 全体の 1 区間）から `_segment_maps` で最終の行と対応表を作る。最終の行が `new` と一致すれば、2 つの対応表を合成して（名前の整形後の位置 → 空白の整形後の位置 → 整形前の位置）、`_WRITTEN[k] = (line, lo, hi)` とする。一致しなければ記録しない
3. 行が変わったかどうかによらず、`_NORMALIZED_COUNT[0]` を 1 増やし、`new` を返す

```llvm
declare i32 @k() memory ( none )
```

この行は `declare i32 @k() memory( none )` になり、`_WRITTEN` には、整形後の `(` の直前の位置（23）が、整形前の 23（最小）と 24（最大）、すなわち削除した空白の前後に対応する表が記録される。それ以外の位置は、`(` より前は同じ位置、後ろは 1 つ後ろの位置に対応する。

**呼び出し元**　`logical_lines`　**呼び出し先**　`normalize_spacing`、`normalize_names`、`_spacing_segments`、`_segment_maps`、`_name_segments`

#### 4.8.47 `normalize_names(line: str) -> str`

**役割**　`%` `@` `$` の名前とラベルを、IR出力処理が出力する形に書き換える（仕様書 14.6 節）。`%"foo"` → `%foo`、`%a$b` → `%"a$b"`、`"entry":` → `entry:`。

**処理内容**　`_name_segments(line)` が `None` なら `line` をそのまま返す。そうでなければ区間のテキストをつないで返す。

**呼び出し元**　`normalize_line`　**呼び出し先**　`_name_segments`

#### 4.8.48 `_name_segments(line: str) -> list[tuple[str, int, int]] | None`

**役割**　`normalize_names` の書き換えを、`_spacing_segments` と同じ形の区間 `(テキスト, 開始, 終了)` の並びとして返す。コードに `"` も `$` も無ければ `None` を返す。

**処理内容**　`strip_comment` でコードを取り出し、`"` も `$` も無ければ `None` を返す。そうでなければ先頭から次のように区間を作る。

1. 行頭の `$` を含む引用符無しのラベル（`a$b:`）は、その前の空白を 1 区間とし、ラベルの名前を `printed_name` で書き換えた区間を加える
2. 文字列リテラルごとに、直前の文字があってそれが `%` `@` `$`（さらにその前が英数字か `_` `.` `-` でない）なら名前、行頭（字下げの後）にあって `:` と空白・タブか行末が続くならラベルとし、中身を `_unescape_lexed` でバイト列にして `printed_name` で書き換える。名前の場合は、直前の `%` などの 1 文字の区間を、`%` と書き換えた名前を合わせた 1 つの区間に置き換える。中身が空の名前（`%""`）、閉じていない文字列、それ以外の文字列（`c"..."`、`!"..."`、属性の文字列など）は、そのままの 1 区間にする
3. 引用符の無い `%` `@` `$` の名前（直前が英数字か `_` `.` `-` `$` でないもの）で、`BARE_NAME_RE` に一致する部分が `$` を含み数字で始まらなければ、`printed_name` で引用符付きにした区間を加える
4. それ以外の文字は 1 文字ずつ区間にする

最後に、コードの後ろの部分（`;` から始まるコメント）をそのままの区間として加える。

直前の文字が無い位置（字下げの無い行の先頭）の文字列は名前とみなさない。そのような文字列は、ラベルの条件を満たせば（`"entry":` → `entry:`）ラベルとして書き換え、満たさなければ書かれたとおりに残す（`"abc" x` は変わらない）。

`"` を含むが書き換えるものが無い行（`call void @f(ptr "x")` など）でも、`None` ではなく、書き換えの無い区間の並びを返す。

**呼び出し元**　`normalize_names`、`normalize_line`　**呼び出し先**　`strip_comment`、`skip_string`、`printed_name`、`_unescape_lexed`

#### 4.8.49 `_global_needs_more(a: str) -> bool`

**役割**　`a` が、`global` か `constant` の語はあるが初期化子より前で終わっているグローバル変数の定義かを返す。`logical_lines` は、真の文に次の行をつなぐ。

**処理内容**

1. `a` が `@名前 =`（`GLOBAL_RE` と `=`）で始まらなければ偽
2. 文字列の中を消したテキスト（`_mask_strings`）で、1 つの字句としての `global` か `constant`（`_KW_BEFORE`・`_KW_AFTER`）を探す。無ければ偽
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

`logical_lines` は、真であっても次のコードの行が `STATEMENT_START_RE` に一致すればつながない（4.8.50）。

**呼び出し元**　`logical_lines`（入れ子の `continues`）　**呼び出し先**　`_mask_strings`、`read_type`

#### 4.8.50 `logical_lines(text: str) -> list[str]`

**役割**　入力の全文を、1 文 1 行の論理的な行のリストにする（仕様書 14.6 節、本書 2.2 節）。

**処理内容**　2.2 節の手順で行う。まず全文を `escape_xml_invalid` に通し、正規表現 `\r?\n` で物理的な行に分けて（最後が空なら除く）、各行に `_escape_in_strings` を適用する。`_PHYSICAL` を空にする。物理的な行ごとに次を行う。

1. `_scan` でコードとコメントに分ける。コードが空の行（空行・コメントだけの行）はそのまま出力し、`_PHYSICAL` に記録する
2. 入れ子の関数 `continues(acc, in_str)` が真の間、次の物理的な行をつなぐ。`continues` は次の場合に真を返す
    - 文字列の途中である
    - **関数の中**（`in_body`）：`{` か `(` が閉じていない、`,` で終わる、`[` が閉じていない（ただし `switch` の表は除く。表は `emit_function_body` が後でつなぐ）、次の行が `(` か `,` で始まる
    - **関数の外**：`define` の文で本体の `{` がまだ無い（`_body_brace` が `None`）、括弧が閉じていない（`_depth`）、`,` か `=` で終わる、`section` `partition` `code_model` `gc` `align` `prefix` `prologue` `personality` の語で終わる、`@名前 =` の文で `global` `constant` `alias` `ifunc` の語がまだ無い（語は `_KW_BEFORE`・`_KW_AFTER` で 1 つの字句であることを確かめるので、`@g=global i32 0` の `global` も語として見つかり、この条件ではつながない）、`declare` の文で括弧の外に `@` がまだ無い、次の行が `,` `[` `(` `<` `{` で始まる、次の行が `FN_ATTR_KEYWORDS` か `LEGACY_FN_ATTRS` の語か `#` と数字で始まる、`_global_needs_more` が真（`global` か `constant` の語の後に型が無いか、`external`・`extern_weak` でない定義で型だけがある）で、かつ次のコードの行（`_scan` でコードが空白だけの行、すなわち空行とコメントだけの行を飛ばした最初の行）があり、それが `STATEMENT_START_RE` に一致しない、文全体が名前だけ（`TOP_LEVEL_NAME_ONLY_RE` に `fullmatch`）。上から順に調べ、最初に当てはまったもので真を返す。ただし `define` の文では、本体の `{` の有無だけで結果が決まり、後の条件は調べない

    名前だけの文の例は `@q` の次の行が `= global i32 3` の場合で、`@q = global i32 3` になる。`_global_needs_more` の条件で次の行がモジュールレベルの文を始める場合はつながない。たとえば `@dllimport.var = dllimport global i32`（初期化子も `external` のリンケージも無く、LLVM 18.1 では誤り）の後にコメントだけの行と `define private void @private() {` が続く入力（`llvm/test` の `Bitcode/linkage-types-3.2.ll`）では、グローバル変数は初期化子の無いまま 1 行で残り、`define` は通常どおり変換される。このグローバル変数は `<var><type>i32</type></var>` だけになり、`<unparsed>` は出ない。初期化子が無いことは、`irml_parse_module` の後処理で `missing_initializers` が見つけ、`IRMLError` になる（4.8.56、仕様書 11 章）。つなぐ場合、間のコメントだけの行も 1 行ずつつながれ（コードは空）、そのコメントは手順 3 の扱いになる。`TOP_LEVEL_NAME_ONLY_RE` の名前の文字に `\` を含むので、`!llvm.named.register.r1\3A0` のような `\` を含むメタデータの名前も 1 つの名前として扱う。`@anInt = global i32 1` の次の行が `alias i32 @anAlias` のような、どの条件にも当たらない行は、つながずに別の行のままにする（`irml_parse_module` でモジュールレベルの `<unparsed>` になる）
3. つないだ場合、途中の行のコメントは `;コメント` の行として文の前に出力し、最後の行のコメントを文の末尾に付ける
4. 文を分ける
    - 関数の外の `define` の文で、本体の `{` の後ろにコードがある：`_closing_brace` で `}` が見つかれば、ヘッダ、`_split_body_text` の結果、`}` に分ける（1 行の関数）。見つからなければ、ヘッダと `_split_body_text` の結果に分け、関数の中に入る
    - 関数の外のそれ以外：`_split_metadata_defs` で分ける
    - 関数の中で、`}` で終わり `{` の差が負：最後の命令と `}` が同じ行にある（`ret void}`）。`_split_body_text` の結果と `}` に分ける
    - 関数の中のそれ以外：`CODE_AND_LABEL_RE`（命令の後ろのラベル）か `LABEL_AND_CODE_RE`（ラベルの後ろの命令）で分け、さらに各文を `_split_assignments` と `_split_unassigned` で分ける
5. `define ... {` の文で関数の中に入り、`}` の文で関数の外に出る

手順 2〜4 でつなぎも分けもしなかった行は、物理的な行をそのまま出力し、出力の添字をキーとして `_PHYSICAL` に記録する（3.6 節）。最後に、`_WRITTEN` を空にして `_NORMALIZED_COUNT[0]` を 0 に戻し、`[normalize_line(x) for x in out]` を返す。`normalize_line` が、整形で変わった行の整形前の行と位置の対応表を `_WRITTEN` に記録する。`_PHYSICAL` の値には整形は適用されない。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`escape_xml_invalid`、`_escape_in_strings`、`_scan`、`_brace_depth`、`_body_brace`、`_depth`、`_mask_strings`、`_top_level_has`、`_global_needs_more`、`_closing_brace`、`_split_body_text`、`_split_metadata_defs`、`_in_string`、`_split_assignments`、`_split_unassigned`、`normalize_line`

#### 4.8.51 `irml_parse_module(text: str) -> etree._Element`

**役割**　`.ll` の全文を LLVM-IRML の木にして、ルート要素を返す。ライブラリとしての入口である（本書 1.4 節）。

**処理内容**　2.1〜2.9 節の流れのとおりである。要点を補う。

- **準備**：ルート `<LLVM-IRML>` と `<header>` を作る。`TypeTable` を作って `_TABLE` に入れる。`logical_lines` で行を得て、`_LINES[:] = lines` で `_LINES` に入れる。主ループでは各行の始めに `_CTX[:] = [i]`（その行の番号）とする（残余の検査の `written_slices` のため、3.6 節）。各行について、`_PHYSICAL` に記録があればその物理的な行を、無ければ論理的な行を、変数 `written` とする（書かれたとおりの行を残す要素のため、仕様書 14.1 節）
- **第 1 パス**：2.3 節
- **入れ子の関数 `section(name)`**：2.4 節
- **状態の変数**：`pending_func_attrs`（`; Function Attrs:` の内容。次の `define` / `declare` の `<Function_Attrs>` の `description` になり、使うと `None` に戻る。仕様書 6.1 節）、`summary`（`<summary>` の行）、`carry`（まだ置いていないコメントだけの行の中身）、`carry_raw`（同じ行の `written`。サマリー用）、`last_was_summary`
- **コメントだけの行**：`; ModuleID = '...'` と `; Function Attrs: ...` は要素の属性になり、`<comment>` にはならない。それ以外は `carry` と `carry_raw` に溜める
- **ヘッダの行**：`HEADER_LINE_RE` に一致すれば、`source_filename` か `target_名前` を属性名として値を入れる（仕様書 4 章）。一致しない形（`=` の無い行など）は最後の分岐まで進んでモジュールレベルの `<unparsed>` になる（仕様書 14.1 節）。変数 `header_done` は、ヘッダの行でもコメントだけの行でもない最初の行を読んだときに真にする。真になった後に `HEADER_LINE_RE` に一致する行があれば、`IRMLError`（`expected top-level entity`）を送出する（仕様書 4 章、14.5 節。LLVM 18.1.3 の `LLParser::Run` は `parseTargetDefinitions` で先頭のこれらの行だけを読む）
- **サマリーの行**：前のコメントだけの行（`carry_raw` の内容）と行の `written` を `summary` に加える。`carry` は捨てる（仕様書 13.5 節）
- **`define`**：ヘッダが `{` で終わるまで次の行のコードを空白 1 つでつなぎ（`logical_lines` の後では通常すでにつながっている）、ヘッダの行の番号を `head_ctx` に集める。`}` だけの行までを本体として集め、本体の行の番号を `body_index` に集める。`}` の行が無いままファイルの末尾に達すれば、`IRMLError`（`found end of file when expecting more instructions`）を送出する（仕様書 8 章、14.5 節）。2.5 節の手順で処理する。`emit_signature` には `head.removeprefix("define").rstrip().removesuffix("{")` を渡す。`removesuffix` なので、末尾の `{` は 1 つだけ除かれる（`{{` で終われば 1 つ残る）。`emit_function_body` には `body_index` を渡す。`report_unparsed_header` の前に `_CTX[:] = head_ctx` とし、`head.rstrip().removesuffix("{")`（`define` を含む）を検査する。ヘッダの行のコメントは `<metadata>` の直後、`}` の行のコメントは `<define>` の最後に置く
- **`declare`**：`<declarations>` に `<declare>` を作り、`emit_signature`（`code.removeprefix("declare")` を渡す）、`<Function_Attrs>`、`report_unparsed`（行のコード全体）を行う
- **番号付きメタデータ**：右辺の `!` より前の語（`distinct`。`distinct!{...}` のように空白が無くてもよい）を `storage` 属性に入れ（複数可）、`emit_metadata_value` を呼ぶ（仕様書 13.2 節）
- **名前付きメタデータ**：`!{...}` なら `<nodes>` の中に要素ごとの `<node>`、それ以外は `<value>` にする（仕様書 13.1 節）
- **どれにも当たらない行**：`<unparsed>` の `<line>` に `written`（コメントを含む）を入れる。前のコメントだけの行は `<unparsed>` の中の `<line>` の直前に `<comment>` として置かれる
- **後処理**：2.9 節

**呼び出し元**　`_run`　**呼び出し先**　`missing_initializers`、`normalize_metadata_spacing`、`check_delimiters`、`TypeTable`、`TypeTable.add`、`logical_lines`、`strip_comment`、`typed_pointer_spans`、`IRMLError`、`_unquote`、`header_comments`、`place_comments`、`el`、`report_unparsed`、`emit_type_definition`、`emit_signature`、`emit_function_body`、`report_unparsed_header`、`comment_element`、`attach_comments`、`emit_uselistorder`、`emit_attribute_group`、`split_top_level`、`emit_metadata_value`、`emit_global`

#### 4.8.52 `class IRMLInternalError(Exception)`

**役割**　変換器が、仕様書で変換器が守ると定めた規則に反する XML を出力しそうになったことを表す例外である（今は仕様書 3.2 節の区切り文字の規則だけ）。`IRMLError` と違い、入力の誤りではなく変換器の誤りを表すため、`IRMLError` の派生クラスにしない。`main` が終了コード 2 にする（本書 1.3 節、仕様書 14.5 節）。中身は無い。

**呼び出し元（送出する箇所）**　`check_delimiters`

#### 4.8.53 `delimiter_allowed(e: etree._Element, text: str) -> bool`

**役割**　子要素の無い要素 `e` の内容 `text` に、区切り文字があってよいかを返す（仕様書 3.2 節の表の 4 つの場合）。Schematron のパターン `delimiters`（`LLVM-IRML.sch`）と同じ条件である。

**処理内容**　`content_kind(e, text)` が `None` でなければ真を返す。`content_kind` は、次のどれに当たるかを `"quoted"`、`"string"`、`"metadata"`、`"free"` で返し、どれにも当たらなければ `None` を返す。4 の判定は 3 より先に行う（`<unparsed>` の中の `!` で始まる内容は `"free"`）。

1. 引用符で囲まれた文字列・名前：`"` がちょうど 2 つで、`text` が `"` で終わり、`"` で始まるか、`% @ $ ! c` の 1 文字の後に `"` が続く
2. 引用符を除いて文字列を入れる要素：要素名が `UNQUOTED_STRING_TAGS`（`asm_string`、`constraints`、`module_asm`、`section`、`partition`、`gc`、`code_model`、`syncscope`）にある、親が `<string_attr>`、親が `<bundle>` の `<tag>`、親が `<target_ext>` の `<name>`
3. メタデータの中身：`text` が `!` で始まる、`<metadata>` の `<data>` の `<value>`、祖先に `METADATA_ANCESTORS`（`metadata_def`、`named_metadata`、`summary`）か名前が `DI` で始まる要素がある
4. 入力を書かれたとおりに残す要素：要素自身か祖先が `<unparsed>` か `<comment>`（`FREE_TAGS`）

**呼び出し元**　`check_delimiters`　**呼び出し先**　`content_kind`

#### 4.8.54 `check_delimiters(root: etree._Element) -> None`

**役割**　木 `root` の、子要素の無い要素の内容に、仕様書 3.2 節の例外の外で区切り文字（空白・タブ・改行・復帰、`,`、`;`、`|`。`DELIMITERS`）が無いかを確かめる。`irml_parse_module` の最後に呼ばれる（2.9 節）。

**処理内容**　`root.iter()` のうち、タグが文字列で（lxml のコメントなどを除く）子要素の無い要素について、内容が空白だけでなく、`DELIMITERS` の文字を含み、`delimiter_allowed` が偽であるものを集める。1 つでもあれば、最初のものの要素名・内容・XPath の位置と、ほかの件数を添えて `IRMLInternalError` を送出する。内容が空白だけの要素は対象にしない（仕様書 3.2 節）。木は変えない。

```
$ python3 llvmir2xml.py v.ll -o v.xml
error: IRMLInternalError: 3.2: the content of an element holds a delimiter: <input2> '%x    %z=fsub <4 x float>%y' at /LLVM-IRML/define[1]/block/body/fadd/input2
```

**呼び出し元**　`irml_parse_module`　**呼び出し先**　`delimiter_allowed`、`IRMLInternalError`

#### 4.8.55 `xml_to_string(root: etree._Element, pretty: bool = True) -> str`

**役割**　木を XML の文字列にする。`etree.tostring` に `pretty_print=pretty`、`xml_declaration=True`、`encoding="UTF-8"` を渡し、バイト列を UTF-8 で文字列に戻して返す。XML 宣言は `<?xml version='1.0' encoding='UTF-8'?>` になる。

**呼び出し元**　`_run`　**呼び出し先**　なし

#### 4.8.56 `missing_initializers(root: etree._Element) -> list[etree._Element]`

**役割**　木 `root` の `<global>` のうち、初期化子が必要なのに無いものを返す（仕様書 11 章、14.5 節）。`irml_parse_module` が後処理で呼び、1 つでもあれば `IRMLError` を送出する。LLVM の LangRef はグローバル変数の定義に初期化子を求め、LLVM 18.1.3 の `LLParser::parseGlobal` は、リンケージが `external` か `extern_weak`（`GlobalValue::isValidDeclarationLinkage`）でない限り初期化子を読む（コードのコメントによる）。`logical_lines` が初期化子の無いまま残した定義（4.8.50 の `@dllimport.var = dllimport global i32` の例）などがこれに当たる。

**処理内容**　`root.xpath(MISSING_INITIALIZER_XPATH)` を返す。選ばれるのは、`/LLVM-IRML/globals/global` のうち、`<kind>` が `global` か `constant` で、子に `<external>` も `<extern_weak>` も無く、`<metadata>` と `<attrs>` の中のものを除いて子孫に `<value>` も `<value_info>` も無いものである。`alias` と `ifunc` は対象にならない。木は変えない。

```llvm
@v = dllimport global i32
@e = external global i32
```

`@v` だけが返る。`@e` は宣言なので返らない。

**呼び出し元**　`irml_parse_module`　**呼び出し先**　なし

#### 4.8.57 `main(argv: list[str] | None = None) -> int`

**役割**　コマンドラインの入口（本書 1.2 節、1.3 節、仕様書 14.4 節、14.5 節）。引数を解析し、処理の本体を `_run` に任せ、例外を終了コードに変える。

**処理内容**　`argparse.ArgumentParser` に `input`、`-o`/`--output`、`--compact`、`--allow-unparse`（ヘルプは `<unparsed>` があっても XML を書いて終了コード 0 にする、という説明）を登録して `parse_args(argv)` で解析する（誤りなら `argparse` が終了コード 2 で終える）。`_run(args)` を呼んでその戻り値を返す。`IRMLError` が送出されれば `error: 理由` を標準エラーに書いて `EXIT_INPUT_ERROR`（1）を返す。それ以外の `Exception` の派生クラスの例外（`FileNotFoundError`、`UnicodeDecodeError`、出力先に書けない場合の `OSError` の派生クラス、変換器の内部の誤りなど）なら `error: 例外の型名: 理由` を書いて `EXIT_OTHER_ERROR`（2）を返す。ファイルの最後の `if __name__ == "__main__": raise SystemExit(main())` が、戻り値を終了コードにする。

**呼び出し元**　なし（スクリプトとして実行したとき）　**呼び出し先**　`_run`

#### 4.8.58 `_run(args) -> int`

**役割**　`main` のために、入力の読み込み、変換、`<unparsed>` の報告、書き出しを行い、終了コードを返す。

**処理内容**　`args.input` が `-` なら標準入力、それ以外はファイルを UTF-8 として読む。`irml_parse_module` で変換し、`root.findall(".//unparsed")` で `<unparsed>` を集める。1 つ以上あり、`--allow-unparse` が無ければ、XML を書き出さずに次を標準エラーに書き、`EXIT_UNPARSED`（3）を返す（本書 1.2 節）。

1. `<unparsed>` ごとの報告：`<line>` を持つもの（モジュールレベル）は `<line>` ごとに、それ以外は親要素の名前と識別名を添えて書く
2. 件数 `N unparsed fragment(s)`

```llvm
@a = global i32 0 align 4
```

```
$ python3 llvmir2xml.py m.ll -o m.xml
unparsed: <global> @a: align 4
1 unparsed fragment(s)
```

それ以外（`<unparsed>` が無いか、`--allow-unparse` がある）は、`xml_to_string` で文字列にして（`--compact` なら字下げ無し）、`-o` があればファイル、無ければ標準出力に書き、`EXIT_OK`（0）を返す。例外は捕捉せず、`main` に任せる。変換が終わる前の例外では何も書き出さないので、終了コード 1 と 2 でも XML は出力されない。

**呼び出し元**　`main`　**呼び出し先**　`irml_parse_module`、`xml_to_string`

### 4.9 normalization of metadata spacing

文字列のまま入れるメタデータの中身の空白を、IR出力処理の形にそろえる関数である（仕様書 14.6 節）。

#### 4.9.1 `content_kind(e: etree._Element, text: str) -> str | None`

**役割**　子要素の無い要素 `e` の内容 `text` が、仕様書 3.2 節の例外のどれに当たるかを返す（4.8.53 を参照）。`delimiter_allowed` と `normalize_metadata_spacing` が使う。

**呼び出し元**　`delimiter_allowed`、`normalize_metadata_spacing`　**呼び出し先**　なし

#### 4.9.2 `canonical_metadata(text: str, md_brace: bool = False) -> str`、`normalize_metadata_spacing(root) -> None`

**役割**　`canonical_metadata` は、文字列のまま入れるメタデータの中身 `text` の字句の間の空白を、IR出力処理の形にして返す（仕様書 14.6 節）。`normalize_metadata_spacing` は、木の中の、`content_kind` が `"metadata"` の要素の内容をこの形にする。

**処理内容**（`canonical_metadata`）　`MD_TOKEN_RE` で文字列（接頭辞を含む）、語、1 文字の記号に分ける。分けた字句をつないだものが、文字列の外の空白を除いた `text`（`_without_spaces`）と一致しなければ、`text` をそのまま返す。字句の間には次の空白を入れる：`,` と `:` の前は無し・後は 1 つ、`|` と `=` の前後は 1 つ、メタデータのノードの `{`（`!` の直後の `{`、`md_brace` なら先頭の `{`）の内側は無し、構造体の `{` の内側は 1 つ（空の `{}` は無し）、`(` `[` `<` の後と `)` `]` `>` の前は無し、`(` の前は `!` で始まる語・`MD_GLUED_PAREN` の語・開き括弧の後なら無し、それ以外は 1 つ。

**処理内容**（`normalize_metadata_spacing`）　`MD_SPACING_CHARS_RE`（空白、`,` `|` `:` `=` `(` `{` `[` `<` `;`）を含む内容だけを扱う。`<summary>` の `<line>` は、コメントの前のコードを `canonical_metadata` でそろえ、コメントがあれば ` ;` とコメントを続ける。行頭の空白は除き、コメントだけの行は `;` からにする。`<GenericDINode>` の `<operands>` は `md_brace=True` で扱う。

この形が IR出力処理の形を変えないことは、tests の XML の 54,035 個と、`llvm/test` をそろえた `.ll` の XML の 3,195 個のメタデータの中身で確かめた。

**呼び出し元**　`irml_parse_module`（後処理）　**呼び出し先**　`content_kind`、`strip_comment`

---

## 5. 実装（`llvmir2xml.py`）の未対応箇所

この節には、LLVM 18.1 の IR出力処理が出力する形であることを LLVM 18.1 のソースで確認したが、現在の実装が正しく扱えないものを挙げる。

現在、これに該当するものは無い。ただし本仕様の確認は、仕様書（LLVM-IRML-spec.md）1.3 節に記した資料の範囲に限られる。また Clang 18.1.3 の実際の出力で試したのは、さまざまな C / C++ / Objective-C / OpenCL のソースを、最適化レベル・デバッグ情報・LTO・サニタイザなどのオプションと約 30 のターゲットの組み合わせで変換した 1,791 個の `.ll` であり［Clang 18.1.3 で確認済み：いずれも `<unparsed>` が出ず、逆変換して `llvm-as` と `llvm-dis` に通した結果が元の `.ll` と一致する］、Clang が出力し得るすべての形を網羅したものではない。

---

## 6. 保守上の注意

コードを読んで気づいた点を挙げる。いずれも現在の動作をそのまま記したもので、修正の要否は判断していない。

**使われていない定数・引数・条件**

| 対象 | 状態 |
|---|---|
| `ARRAY_RE` | 定義だけで使われない（使っていた `TypeTable.count` と `TypeTable.scalar` が削除されたため） |
| `render_type` の引数 `top`、`emit_len_info` の引数 `leading`、`describe_type` と `emit_scalar_type` の引数 `tag`、`emit_function_body` の入れ子の `open_block` の引数 `comment` | 既定値以外で渡されない、または使われない |
| `parse_instruction` の条件 `not body.strip().endswith(",")` | `#N` で終わる文字列に対しては常に真 |
| `_attach_initializer` の条件 `"*" not in itype` | 型付きポインタは第 1 パスで誤りになるため、常に真 |
| 名前の無い引数の `<value>` に付ける `IMPLIED_ATTR` の空文字列 | 残余の検査に影響しない |

**似た役割の定数・関数**

- `TERMINATORS` と `TERMINATOR_OPCODES` は同じ内容である。前者は `KNOWN_OPCODES` に、後者はブロックの終わりの判定に使われる
- `CONSTEXPR_OPS`（定数式として変換する opcode）と `CONSTEXPR_OPCODES`（行を分けるとき、および `_read_constant` で定数式の始まりとみなす語）は内容が異なる
- `bracket_delta` は `<` `>` を数えず、`_depth` は数える。`_brace_depth` は 1 種類の括弧だけを数える
- `_split_metadata_defs` はグローバル変数の行も扱う（`_split_global_defs` に任せる）
- `MODIFIER_KEYWORDS` は `FN_ATTR_KEYWORDS` と `CCONV_KEYWORDS` を含むが、`emit_signature` ではこれらの語はそれより前の分岐で処理されるため、`MODIFIER_KEYWORDS` の分岐に来るのは `LINKAGE_KEYWORDS` の語だけである

**動作の特徴**

- `_PHYSICAL` に記録される物理的な行は、`escape_xml_invalid` と `_escape_in_strings` を通した後のものである。そのため、XML に書けない制御文字や文字列の中のタブを含む行では、モジュールレベルの `<unparsed>` と `<summary>` の `<line>` は `\XX` に書き換えた形になる（XML に書けない文字はそのままでは出力できない）。また、つないだ行や分けた行には記録が無いので、これらの `<line>` には整形後の論理的な行が入る。いずれも仕様書 14.1 節が定める例外である
- 残余の検査は整形後の行（`normalize_spacing` と `normalize_names` の後）に対して行い、見つかった範囲を `written_slices` が整形前の行の範囲に戻して `<unparsed>` に入れる。たとえば `declare i32 @k() memory ( none )` の報告は `<unparsed>memory ( none )</unparsed>` である（仕様書 14.2 節）。整形の編集が重なって位置の対応が作れない行（`_spacing_segments` が None を返す行。区間から作った行が整形後の行と一致しない行も同じ）と、文の中に `source` が見つからない場合は、整形後のテキストのまま入れる
- 未知の opcode の命令（`%q = frob i32 1, i32 2`）は `_emit_generic` で変換され、opcode が要素名になるので `<unparsed>` は出ない。これは仕様書 10.15 節のとおりの動作である
- `irml_parse_module`（と、そこから呼ぶ `logical_lines`）はモジュール変数 `_TABLE`、`_PHYSICAL`、`_LINES`、`_WRITTEN`、`_CTX`、`_NORMALIZED_COUNT` を書き換えるため、複数のスレッドから同時に呼ぶと、`attr_element` が別のモジュールの型定義を参照したり、`<line>` や `<unparsed>` に別の入力の行が入ったりするおそれがある
- `define` のヘッダから末尾の `{` を除く処理（`irml_parse_module`）と、`parse_instruction`・`emit_global` で `#N` や文字列属性を除いた後に末尾のカンマを除く処理は、`removesuffix` によるので 1 文字だけを除く。`{{` や `,,` で終わる場合、残りの 1 文字はそのまま後の処理に渡る。たとえば `define void @f() {{` では `emit_signature` に `void @f() {` が渡るが、残った `{` は `_clean_span` が対応の取れない括弧として落とすので、`<unparsed>` は出ない
- 初期化子の無いグローバル変数の定義（`@v = dllimport global i32` のように、`external`・`extern_weak` でないのに型で終わるもの）は、次のコードの行が文の始まりならつながれずにそのまま変換され、`<var>` に `<value>` が無いだけで `<unparsed>` は出ない。残余の検査では見つからないため、`irml_parse_module` の後処理で `missing_initializers` が XML を見て見つけ、`IRMLError` にする（仕様書 11 章、14.5 節）
- 正規表現の一部は関数の中で呼び出しのたびにコンパイルされる（`read_type` の `re.compile(LOCAL_RE)`、`parse_instruction` の順序の正規表現など）。`re` のキャッシュが効くため動作には影響しない

**仕様書との対応**

- 仕様書 2.5 節の例外の表は、`<define>` の `<dso_local/>` の位置を `<args>` の後（6.3 節）としている。これは `emit_signature` が修飾を `<args>` の後、`<attrs>` の前に置く動作と一致する
