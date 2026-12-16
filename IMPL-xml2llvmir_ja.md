# 逆変換器 xml2llvmir.py の実装

- 対象実装: `xml2llvmir.py`
- 入力: LLVM-IRML（`llvmir2xml.py` の出力）
- 出力: LLVM 18.1 のテキスト形式 IR（`.ll`）
- 関係する仕様: `LLVM-IRML-spec_ja.md`（版 18.1_irml4）

本書は逆変換器 `xml2llvmir.py` の処理の流れと、各関数の役割と処理内容を記す。記述はすべてコードを読んで確かめたものである。「実行して確認した」と書いた箇所は、小さな `.ll` を `llvmir2xml.py` で XML にし、それを `xml2llvmir.py` に通して確かめたものである。本書で「仕様書 N 節」と書くのは `LLVM-IRML-spec_ja.md` の節である。

## 目次

- [1. 概要](#1-概要)
    - [1.1 目的と位置付け](#11-目的と位置付け)
    - [1.2 使い方](#12-使い方)
    - [1.3 終了コードとエラー](#13-終了コードとエラー)
    - [1.4 復元するものとしないもの](#14-復元するものとしないもの)
- [2. 全体の処理の流れ](#2-全体の処理の流れ)
    - [2.1 処理の段階](#21-処理の段階)
    - [2.2 呼び出しの木](#22-呼び出しの木)
    - [2.3 ルート直下の要素の振り分け](#23-ルート直下の要素の振り分け)
    - [2.4 コメントの書き戻し](#24-コメントの書き戻し)
    - [2.5 命令の組み立て](#25-命令の組み立て)
    - [2.6 空行と字下げ](#26-空行と字下げ)
- [3. 主要なデータ構造と定数](#3-主要なデータ構造と定数)
    - [3.1 木の読み方の約束](#31-木の読み方の約束)
    - [3.2 定数の表](#32-定数の表)
    - [3.3 コメントの退避領域](#33-コメントの退避領域)
- [4. 関数ごとの解説](#4-関数ごとの解説)
    - [4.1 例外と木の補助関数](#41-例外と木の補助関数)
    - [4.2 型](#42-型)
    - [4.3 値](#43-値)
    - [4.4 属性](#44-属性)
    - [4.5 命令の共通部分](#45-命令の共通部分)
    - [4.6 オペランドと定数式](#46-オペランドと定数式)
    - [4.7 命令](#47-命令)
    - [4.8 関数](#48-関数)
    - [4.9 グローバル変数](#49-グローバル変数)
    - [4.10 メタデータ](#410-メタデータ)
    - [4.11 コメント](#411-コメント)
    - [4.12 モジュール](#412-モジュール)
    - [4.13 コマンドライン](#413-コマンドライン)
- [5. 未対応箇所と制限](#5-未対応箇所と制限)
    - [5.1 復元しないもの](#51-復元しないもの)
    - [5.2 形を変えて復元するもの](#52-形を変えて復元するもの)
    - [5.3 XML の検査](#53-xml-の検査)
    - [5.4 エラー処理](#54-エラー処理)
    - [5.5 その他](#55-その他)

---

## 1. 概要

### 1.1 目的と位置付け

`xml2llvmir.py` は、LLVM-IRML を、LLVM 18.1 のテキスト形式 IR（`.ll`）に戻す逆変換器である。

LLVM-IRML の仕様は変換が可逆であることを定める（仕様書 1.1 節、2.6 節）。可逆とは、XML から戻した IR と元の IR を、それぞれ `llvm-as` と `llvm-dis` に通した結果が一致することであり、`xml2llvmir.py` はその逆変換を行い、往復テストで可逆性を確かめるための道具である（README 4 章、5.2 節）。往復テスト `tests/roundtrip.py` は、元の `.ll` と、`llvmir2xml.py` と `xml2llvmir.py` を通して戻した `.ll` を、それぞれ `llvm-as` と `llvm-dis` に通してから比べる。したがって逆変換が目指すのは、元の IR と**意味が同じ** IR を出すことであり、元のテキストと文字単位で同じにすることではない。

実装は 1 つのファイルで、外部のライブラリは lxml（`from lxml import etree`）だけを使う。トップレベルの定義は関数 61 個とクラス 1 個（`ReverseError`）である。入れ子の関数は無い。

### 1.2 使い方

```
$ python3 xml2llvmir.py input.xml                 # input.ll に書く
$ python3 xml2llvmir.py input.xml -o output.ll
$ python3 llvmir2xml.py a.ll -o - | python3 xml2llvmir.py -   # パイプ：標準入力から読み、標準出力に書く
```

| 引数 | 意味 |
|---|---|
| `input` | 入力の XML のパス。`-` なら標準入力から読む |
| `-o`、`--output` | 出力先のパス。省略すると、入力のパスの拡張子を `.ll` に置き換えたパス（`a/b.xml` → `a/b.ll`）に書く。`-` を指定するか、入力が標準入力（`-`）で省略したときは標準出力に書く。省略時のパスが入力そのものになる場合は終了コード 2 のエラー（`output_path`） |

`main` は `argparse.ArgumentParser` でこの 2 つと `-h`（`--help`）だけを受け付ける。引数が足りない場合や知らないオプションがある場合は、`argparse` が使い方と `xml2llvmir.py: error: 理由` を標準エラーに書いて終了コード 2 で終わる（`argparse` の既定の 2 で、`EXIT_OTHER_ERROR` と同じ値。1.3 節）。`-h` は使い方を書いて 0 で終わる。いずれも実行して確認した。

入力に `-` を与えると標準入力から読む（`etree.parse(sys.stdin.buffer)`）。`llvmir2xml.py -o - | xml2llvmir.py -` のようにパイプでつなげる。出力ファイルは UTF-8 で書く。

### 1.3 終了コードとエラー

終了コードは定数 `EXIT_OK`（0）、`EXIT_INPUT_ERROR`（1）、`EXIT_OTHER_ERROR`（2）、`EXIT_UNRESTORED`（3）として定義されている（3.2 節）。README 4 章も同じ 4 つを挙げている。

| 状況 | 出力 | 標準エラー | 終了コード |
|---|---|---|---|
| 正常に変換した | 書く | なし | 0 |
| 要素レベルの `<unparsed>` があった | 書く | `warning: N element-level <unparsed> fragment(s) could not be restored` | 3 |
| XML が整形式でない、または逆変換器が理解できない LLVM-IRML でない | 書かない | `error: ` に続けて理由 | 1 |
| それ以外のエラー（コマンドラインの誤り、入力を読めない、出力を書けない、逆変換器の内部の誤り） | 書かない | `error: 例外の型名: 理由`（コマンドラインの誤りは使い方と `xml2llvmir.py: error: 理由`） | 2 |

終了コード 1 になるのは、XML の読み込みと `convert` の間に `etree.XMLSyntaxError`、`ReverseError`、`IndexError`、`AttributeError`、`TypeError` のいずれかが送出された場合である。`XMLSyntaxError` は lxml が整形式でない XML に送出する。`ReverseError` は、知らない要素や必要な子要素の欠けを見つけたときに各関数が送出する例外である（4.1 節）。残りの 3 つは、想定しない形の XML で `None` の要素を読んだり、子要素の無い要素の先頭を読んだりしたときに Python が送出するもので、`main` がまとめて受け止める。たとえば `<args>` の無い `<define>` は `error: 'NoneType' object is not iterable`、閉じていない `<LLVM-IRML><header/>` は `error: Premature end of data in tag LLVM-IRML …` となり、どちらも終了コード 1 になる（実行して確認した）。この場合は出力先に何も書かない。`convert` が文字列をすべて作り終えてから書き出すためである。

終了コード 2 になるのは、上の 5 つ以外の `Exception` が、XML の読み込みから出力の書き出しまでの間に送出された場合である。存在しない入力ファイルは `error: OSError: Error reading file 'nofile.xml': …`、書けない出力先は `error: FileNotFoundError: [Errno 2] No such file or directory: '…'` となる（実行して確認した）。コマンドラインの誤りも 2 になる（1.2 節）。出力の書き出しで失敗した場合は、`<unparsed>` があっても警告は書かずに 2 を返す。

### 1.4 復元するものとしないもの

仕様書 3 章の XML の構造のうち、ルート直下に現れるすべての要素（`<header>`、`<module_asms>`、`<comdats>`、`<ident_struct>`、`<ident_packed_struct>`、`<define>`、`<globals>`、`<declarations>`、`<attribute_groups>`、`<metadata_defs>`、`<uselistorders>`、`<unparsed>`、`<summary>`）を IR の行に戻す。`<comment>`（仕様書 3.1 節）も IR のコメントとして書き戻す。モジュールレベルの `<unparsed>`（仕様書 18.1 節）と `<summary>`（仕様書 17 章）の `<line>` は、元の行がそのまま入っているので、そのまま書き出す。

戻せないのは、**要素レベルの `<unparsed>`**（仕様書 18.2 節）である。要素レベルの `<unparsed>` には、変換器が要素にできなかった入力の断片が入っているが、断片が元の行のどこにあったかは XML に残らない。そこで逆変換器はこれを読み飛ばし、数だけを数えて警告し、終了コード 3 を返す（`main` の警告文は「could not be restored」）。

```xml
<!-- 入力の XML（%3 = call i32 @f(i32 %2) nounwind から変換したもの） -->
<call>
  <output>%3</output>
  <type>i32</type>
  <func_name>@f</func_name>
  <args>
    <arg><type>i32</type><value>%2</value></arg>
  </args>
  <attrs/>
  <metadata/>
  <unparsed>nounwind</unparsed>
</call>
```

```llvm
  %3 = call i32 @f(i32 %2)
```

`nounwind` は失われる（実行して確認した）。

このほか、`; Function Attrs:` のコメント（`<Function_Attrs>` の `description` 属性、仕様書 6.1 節）は出力しない。元の空行も戻さない。詳しくは 5 章に記す。

---

## 2. 全体の処理の流れ

### 2.1 処理の段階

1. `main` が `argparse.ArgumentParser` で引数を解析し、`etree.parse` で XML を読み、ルート要素を `convert` に渡す
2. `convert` は最初に `_comments_to_placeholders` を呼び、入力にあった XML のコメントを取り除いてから、木の中のすべての `<comment>` 要素を、番号だけを持つ XML のコメントノードに置き換える。コメントの文字列は `_CTEXT` に退避する（2.4 節、3.3 節）
3. `convert` は `<header>` の直前にある header の行のコメントを取り出しておく（2.4 節）
4. `convert` はルートの子を先頭から順に見て、要素の種類ごとに IR の行を作り、行の一覧 `lines` に加える（2.3 節）
5. ルート以外を親とする `<unparsed>` の数を数える
6. `lines` を改行でつなぎ、末尾に改行を 1 つ付けた文字列と、`<unparsed>` の数を返す
7. `main` が文字列を出力先に書き、`<unparsed>` があれば警告して 3 を、無ければ 0 を返す。途中で例外が送出されれば 1 か 2 を返す（1.3 節）

XML の要素の並びは、ルート直下でも各要素の中でも、IR の行の順序と行内の順序を保っている（仕様書 3 章、2.5 節）。逆変換器はこれに頼っており、行を並べ替えない。

### 2.2 呼び出しの木

主な関数の呼び出し関係を次に示す。`kids`、`text`、`child` はほぼすべての関数が呼ぶので省いた。`[...]` は呼び出しの条件である。

```
main
├── （引数の誤りでは argparse が終了コード 2 で終える）
└── convert
    ├── _comments_to_placeholders
    ├── ctext, cmt, emit, trail_comments, comments_after, close_cmts_nodes   （コメント）
    ├── [<header>]               emit
    ├── [<module_asms>]          emit
    ├── [<comdats>]              emit
    ├── [<ident_struct>]         core_type, emit
    ├── [<define>]
    │   ├── signature
    │   │   ├── type_slot, param_attr, param_attrs
    │   │   ├── modifier_text ── type_slot, value
    │   │   └── metadata_attachments, attr_refs
    │   ├── block_lines
    │   │   ├── comments_after, lead_comments, trail_comments, cmt, emit
    │   │   └── instruction        （2.5 節）
    │   └── uselistorder ── type_slot, value
    ├── [<globals>]              global_line ── core_type, initializer, type_slot, value,
    │                                           metadata_attachments, attr_refs
    ├── [<declarations>]         signature
    ├── [<attribute_groups>]     attribute_group ── structured_attr, param_attr
    ├── [<metadata_defs>]        metadata_line ── mdtuple_elem ── typed_value, md_specialized
    │                                         └── md_specialized
    └── [<uselistorders>]        uselistorder

instruction
├── operands_binary ── type_slot, value
├── operands_cast ── type_slot, value, slot_type_of, child_list
├── operands_gep ── core_type, pointer, typed_value, _without_first, child_list
├── operands_aggregate ── type_slot, value, typed_value, child_list
├── operands_cmp ── operands_binary, child_list
├── call_like ── first_by_tag, type_slot, param_attrs, arg_types, value, typed_value, attr_refs
├── pointer ── slot_type_of_items, value, param_attr
├── core_type, _lens, slot_type_of, typed_value, value, unwind_text
└── metadata_operand        （デバッグレコード）

value
├── constexpr ── flag_words, body_items, type_slot, value,
│                operands_gep, operands_cast, operands_aggregate, child_list
├── metadata_operand ── typed_value, md_specialized, core_type, initializer
├── initializer ── value, value_info, core_type, initializer（再帰）
│   └── value_info ── type_slot, _array, value, initializer, core_type, value_info（再帰）
└── core_type ── type_slot, _lens, _array, _elem_after, arg_types, core_type（再帰）

typed_value ── type_slot, value, param_attr
param_attr ── structured_attr
```

`type_slot` と `core_type` は互いに呼び合い、入れ子の型を再帰的にたどる。`value`、`initializer`、`value_info`、`constexpr` も互いに呼び合い、入れ子の定数をたどる。

### 2.3 ルート直下の要素の振り分け

`convert` はルートの子を順に次のように処理する。セクション要素（仕様書 3 章）では、中の子を順に処理し、子 1 つから IR の 1 行を作る。

| 要素 | 作る行 | 行を作る関数 | 仕様書 |
|---|---|---|---|
| コメントの置き換え | `;コメント` | `cmt` | 3.1 節 |
| `<header>` | `; ModuleID = '…'`、`source_filename = "…"`、`target … = "…"` | `convert` | 4 章 |
| `<module_asms>` の `<module_asm>` | `module asm "…"` | `convert` | 15 章 |
| `<comdats>` の `<comdat>` | `$名前 = comdat 種別` | `convert` | 16 章 |
| `<ident_struct>`、`<ident_packed_struct>` | `%名前 = type { … }`、`<{ … }>`、`opaque` | `convert`（メンバーは `core_type`） | 5 章 |
| `<define>` | `define … {`、ブロック、`}` | `signature`、`block_lines`、`uselistorder` | 6 章、8 章 |
| `<globals>` の `<global>` | `@名前 = …` | `global_line` | 11 章 |
| `<declarations>` の `<declare>` | `declare …` | `signature` | 12 章 |
| `<attribute_groups>` の `<attribute_group>` | `attributes #N = { … }` | `attribute_group` | 13 章 |
| `<metadata_defs>` の子 | `!N = …`、`!名前 = !{…}` | `metadata_line` | 14.1 節、14.2 節 |
| `<uselistorders>` の子 | `uselistorder …`、`uselistorder_bb …` | `uselistorder` | 6.5 節 |
| `<unparsed>`、`<summary>` の `<line>` | `<line>` の内容そのまま | `convert` | 18.1 節、17 章 |
| それ以外 | なし。`ReverseError` を送出する | | |

### 2.4 コメントの書き戻し

仕様書 3.1 節は、IR のコメントを `<comment>` 要素とし、その位置で「行の末尾のコメント」と「コメントだけの行」を区別する。逆変換器はこの規則を逆にたどる。

**前処理**　まず `_comments_to_placeholders` は、入力の XML にもともとある XML のコメント（`<!-- … -->`）を取り除く。これは LLVM-IRML の一部ではないためである（コードのコメントによる）。次に、`<comment>` は要素であるため、そのままでは `kids` などが子要素として数えてしまう。そこで `_comments_to_placeholders` が、各 `<comment>` を、退避領域 `_CTEXT` の番号だけを内容とする XML のコメントノード（`etree.Comment`）に置き換える。以後、XML のコメントノードは IR のコメントの「置き換え」であり、`kids` は要素だけを返すので置き換えを数えない（3.1 節）。文字列を XML のコメントノードの中に直接入れないのは、XML のコメントには `--` を書けないためである（コードのコメントによる）。`<header>` の中と直前の `<comment>` は `line` 属性を持つので（仕様書 3.1 節）、退避するときに ` 属性名 ;` を前に付け、後で `convert` がこれを分ける。

**位置の読み方**　置き換えの位置と、書き戻す位置の対応は次のとおりである。

| 置き換えの位置 | 意味（仕様書 3.1 節） | 書き戻し | 関数 |
|---|---|---|---|
| 要素の最後の子要素の後 | その要素の行の末尾のコメント | 行の後ろに ` ;コメント` | `trail_comments`、`emit` |
| 命令の要素の最初の子要素の前 | 複数行の命令の途中のコメントだけの行 | 命令の行の前に `;コメント` の行 | `lead_comments`、`emit` |
| 要素の兄弟の位置 | 次の行の前のコメントだけの行 | その位置に `;コメント` の行 | `cmt` |
| `<block>` の `<label>` の直後 | ラベルの行の末尾のコメント | `名前: ;コメント` | `comments_after`、`emit` |
| `<define>` の `<metadata>` の直後 | `define` のヘッダの行の末尾のコメント | `define … { ;コメント` | `comments_after`、`emit` |
| `<define>` の `<Function_Attrs>` の後 | `}` の行の末尾のコメント | `} ;コメント` | `comments_after`、`emit` |
| `<header>` の中 | `source_filename` や `target` の行の末尾のコメント | `line` 属性の行の後ろ | `convert` |
| `<header>` の直前で `line` 属性を持つもの | header の行の前のコメントだけの行 | `line` 属性の行の前 | `convert` |

1 つの要素の後ろに置き換えが複数ある場合（複数行の命令の各行の末尾のコメント）、`emit` は最初のものを行の末尾に付け、残りを次の行からコメントだけの行として書く。

`<header>` の直前のコメントは、`convert` が最初に取り出す。`<header>` の前の兄弟をさかのぼって、連続する置き換えを集め、内容が ` 属性名 ;` で始まり、属性名が `source_filename` であるか、`target_` で始まりそれより長く空白を含まないものを木から取り除いて、属性名ごとの一覧 `before_header` に入れる。一致しないものは木に残り、ルートの子を順に処理するときに、`<header>` より前のコメントだけの行として書かれる。

`<define>` のヘッダの行の末尾のコメントと、ヘッダと最初のブロックの間のコメントだけの行は、どちらも `<metadata>` の直後に並び、XML では区別できない（仕様書 3.1 節）。逆変換器は `<metadata>` の直後に連続するものをすべてヘッダの行のコメントとして扱い、最初のものをヘッダの行の末尾に、残りを次の行からのコメントだけの行として書く。

```xml
<!-- 入力の XML の一部 -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <attrs/>
  <metadata/>
  <comment> hdr</comment>
  <comment> between header and label</comment>
  <block>
    <label><name>entry</name></label>
    ...
```

```llvm
define void @f() { ; hdr
; between header and label
entry:
```

（実行して確認した。）

### 2.5 命令の組み立て

`block_lines` は `<body>` の子を順に `instruction` に渡す。`instruction` は 1 つの命令の要素から、`%x = ` を除く命令の文字列を次の順で組み立て、左辺を前に付ける。

1. 左辺：`<output>` があり、内容が空でなく、opcode が `store` でなければ `内容 = `（仕様書 9.1 節）
2. 頭部：呼び出しの接頭辞（`tail` など）、opcode（要素名）、opcode の後のフラグ（`<flag>` の中身と `volatile` などの空要素）を空白でつなぐ（`flag_words` と同じ規則。`instruction` は子要素を 1 回走査する中で集める。仕様書 9.2 節）
3. オペランド：opcode ごとの分岐で作る（4.7 節の表）。分岐が使う子要素は、`<output>`、フラグ、アトミック順序、`<attrs>`、`<metadata>` を除いたもの（`body_items` と同じ規則）である
4. 属性グループ参照：`<attrs>` の中身を ` #0 #1` のように付ける（`attr_refs` と同じ形、仕様書 9.3 節）。呼び出し命令では `call_like` が引数の直後に付けるので、ここでは付けない
5. メタデータ添付：`<metadata>` の中身を `, !dbg !11` のように付ける（`metadata_attachments` と同じ形、仕様書 9.4 節）

オペランドの値は `value` が、型は `type_slot` と `core_type` が文字列にする。値と型は入れ子になりうるので、これらの関数は再帰する。例を示す。

```xml
<!-- 入力の XML -->
<call>
  <output>%r</output>
  <tail/>
  <flag>
    <fast/>
  </flag>
  <type>float</type>
  <func_name>@h</func_name>
  <args>
    <arg>
      <type>float</type>
      <value>%x</value>
    </arg>
  </args>
  <attrs/>
  <metadata/>
</call>
```

```llvm
  %r = tail call fast float @h(float %x)
```

（実行して確認した。）

### 2.6 空行と字下げ

逆変換器が出す空行と字下げは固定であり、元の `.ll` の空行は戻さない。

- `<header>` の行の後に空行を 1 つ書く。`<header>` が属性もコメントも持たない場合も書くので、出力は空行から始まる（実行して確認した）
- `<define>` の前と後に空行を 1 つずつ書く。`<define>` が続くと、その間は空行 2 つになる（実行して確認した）
- それ以外の行の間には空行を書かない
- 命令、関数内の `uselistorder`、関数内のコメントだけの行には、行頭に空白 2 つを付ける。ラベルの行と `}` の行には付けない

---

## 3. 主要なデータ構造と定数

### 3.1 木の読み方の約束

逆変換器は lxml の要素の木を直接読み、独自のデータ構造を作らない。木を読むときの約束は次のとおりである。

- **子要素の一覧** `kids(node)` は、`node` の子のうち要素であり、かつ `<unparsed>` でないものを返す。XML のコメントノード（IR のコメントの置き換え）と処理命令は、`tag` が文字列でないので除かれる。したがって要素レベルの `<unparsed>` は、ほぼすべての処理から見えない
- **テキスト** `text(node)` は `node.text` を返し、`None` なら空文字列を返す。`node` 自体が `None` でも空文字列を返す。多くの呼び出し元は `.strip(WS)` で前後の空白（空白・タブ・改行・復帰の 4 文字。`WS`）を除く。引数なしの `str.strip()` と `str.isspace()` は Unicode の空白も対象にするので使わず、`WS` と `is_ws` を使う。除かないのは、文字列を中身とする要素（`<section>`、`<partition>`、`<gc>`、`<code_model>`、`<string_attr>` の `<key>` と `<value>`、`<module_asm>`、`<asm_string>`、`<constraints>`、`<syncscope>`、bundle の `<tag>`、`<target_ext>` の `<name>`、`<line>`）であり、仕様書 3.2 節で区切り文字を含めてよいとされる要素にあたる
- **子要素 1 つ** `child(node, tag)` は、`node` の子を順に見て名前が `tag` の最初の要素を返し、無ければ `None` を返す（`kids` の一覧は作らない。コメントノードの `tag` は文字列でないので一致しない）。`first_by_tag(items)` は要素の一覧から名前 → 最初の要素の辞書を作る（`call_like` が子要素を 1 回で引くために使う）。一覧から探す `child_list(items, tag)` は、無ければ `ReverseError` を送出する
- **型の位置の読み方** 型を読む関数 `type_slot(items, i)` は、子要素の一覧 `items` と位置 `i` を受け取り、型の文字列と、型の次の位置を返す。`ptr` の直後の `<addrspace>` も型の一部として読み進める（仕様書 7.3 節、7.10 節）。呼び出し元は返された位置から残りの子要素を読む

関数の多くは文字列を返す。行の一覧 `lines` を受け取って行を加えるのは、`emit` と `cmt` だけである。

### 3.2 定数の表

モジュールの先頭に、IR のキーワードと、それに対応する XML の要素名を表す定数がある。コメントには「mirrors llvmir2xml.py」とあり、`llvmir2xml.py` のキーワードの定数に合わせたものである。

| 名前 | 中身 | 使う関数 | 用途 |
|---|---|---|---|
| `CORE_TAGS` | `var` `array` `vector` `structure` `packed_structure` | `value`、`metadata_operand`、`initializer`、`core_type`、`global_line` | コア型要素（仕様書 7 章）かどうかの判定 |
| `CONSTEXPR_OPS` | `getelementptr` `trunc` `bitcast` `addrspacecast` `inttoptr` `ptrtoint` `icmp` `fcmp` `add` `sub` `mul` `shl` `xor` `extractelement` `insertelement` `shufflevector` | `value` | 値の中の要素が定数式（仕様書 9.5 節）かどうかの判定 |
| `BINARY_OPS` | 二項演算 18 個（`add` から `xor` まで） | `instruction`、`constexpr` | 二項演算（仕様書 10.1 節）の判定 |
| `CAST_OPS` | キャスト 14 個（`ptrtoaddr` を含む） | `instruction`、`constexpr` | キャスト（仕様書 10.2 節）の判定 |
| `CALL_PREFIXES` | `tail` `musttail` `notail` | `flag_words` | opcode の前に書く語 |
| `INSTR_FLAGS` | `nuw` `nsw` `exact` `inbounds` `inrange` `volatile` `atomic` `weak` fast-math フラグ `disjoint` `nneg` `samesign` `nusw` `inalloca` `swifterror` | `flag_words` | opcode の後に書くフラグ（仕様書 9.2 節） |
| `FLAG_TAGS` | `INSTR_FLAGS` と `CALL_PREFIXES` と `flag` | `body_items` | オペランドから除く要素 |
| `ATOMIC_ORDERINGS` | `unordered` `monotonic` `acquire` `release` `acq_rel` `seq_cst` | `instruction` | アトミック順序（仕様書 10.13 節） |
| `ATOMIC_TAGS` | `ATOMIC_ORDERINGS` と `syncscope` `success` `failure` | `body_items` | オペランドから除く要素 |
| `PRE_MODIFIERS` | リンケージ、`dso_local` `dso_preemptable`、可視性、DLL 記憶クラス、`callingconv` | `signature` | 関数の戻り値型より前に書く修飾（仕様書 6.3 節） |
| `ADDR_MODIFIERS` | `unnamed_addr` `local_unnamed_addr` `addrspace` | `signature` | 関数の引数リストの直後に書く修飾 |
| `TRAIL_MODIFIERS` | `section` `partition` `comdat` `align` `gc` `prefix` `prologue` `personality` | `signature` | 関数の `#N` の後に書く修飾 |
| `SPACE_VALUED_PARAM_ATTRS` | `align` | `param_attr` | `名前 N` の形で書く引数属性。それ以外の値を持つ属性は `名前(N)` |
| `EQ_VALUED_GROUP_ATTRS` | `align` `alignstack` | `attribute_group` | 属性グループの中で `名前=N` の形で書く属性 |
| `POSITIONAL_MD_NODES` | `DIExpression` `DIArgList` | `md_specialized` | `<value>` を位置引数として書く特殊ノード（仕様書 14.2 節） |
| `TYPE_ATTRS` | `byval` `byref` `elementtype` `inalloca` `preallocated` `sret` | `structured_attr` | 型を 1 つ取る属性（仕様書 6.4 節） |
| `EXIT_OK` `EXIT_INPUT_ERROR` `EXIT_OTHER_ERROR` `EXIT_UNRESTORED` | 0、1、2、3 | `main` | 終了コード（1.3 節） |

`TYPE_ATTRS` だけは、属性の関数群の前（`typed_value` の後）に定義されている。終了コードの 4 つの定数は、`convert` の後、`main` の前に 1 行で定義されている。その前のコメントは、終了コードの意味と、番号付けが `llvmir2xml.py` と同じであること（本書 1.3 節）を記している。

`TRAIL_MODIFIERS` は名前の上ではタプルで順序を持つが、`signature` は所属の判定にしか使わない。出力の順序は XML の順序であり、この順に並べ替えはしない（5.2 節）。

### 3.3 コメントの退避領域

`_CTEXT` はモジュールのグローバル変数で、文字列のリストである。`_comments_to_placeholders` が `convert` の始めに空にしてから、`<comment>` の文字列を XML での順に入れる。置き換えのコメントノードの内容は、このリストの添字を 10 進で書いたものである。`ctext` がこれを `int` に直して文字列を引く。

---

## 4. 関数ごとの解説

各関数について、シグネチャ、役割、処理内容、呼び出し元と呼び出し先を記す。呼び出し先には、このモジュールで定義された関数だけを挙げる。`kids`、`text`、`child` は多くの関数が呼ぶので、呼び出し先から省く。

### 4.1 例外と木の補助関数

#### `class ReverseError(Exception)`

- **役割**：逆変換器が理解できない XML を見つけたことを表す例外。中身は `pass` だけである
- **送出する関数**：`_elem_after`、`child_list`、`constexpr`、`convert`、`core_type`、`initializer`、`mdtuple_elem`、`metadata_line`、`metadata_operand`、`modifier_text`、`slot_type_of_items`、`value`、`value_info`
- **受け止める関数**：`main`。`error: 理由` を標準エラーに書いて終了コード 1（`EXIT_INPUT_ERROR`）を返す

#### `kids(node) -> list`

- **役割**：要素の子のうち、要素であって `<unparsed>` でないものの一覧を返す（3.1 節）
- **処理**：`isinstance(c.tag, str) and c.tag != "unparsed"` で選ぶ
- **呼び出し元**：28 の関数（`core_type`、`instruction`、`convert` など。`child` とコメントの関数は呼ばない）
- **呼び出し先**：なし

#### `text(node) -> str`

- **役割**：要素のテキストを返す。テキストが無い場合と、要素が `None` の場合は空文字列を返す
- **処理**：`(node.text or "") if node is not None else ""`。`node.text` は最初の子より前のテキストだけである。`<module_asm>` のようにテキストの後に置き換えが続く要素では、アセンブリ文字列だけが返る（仕様書 3.1 節）
- **呼び出し元**：28 の関数
- **呼び出し先**：なし

#### `child(node, tag)`

- **役割**：`node` の子を順に見て、名前が `tag` の最初の要素を返す。無ければ `None`。`kids` の一覧は作らない（コメントノードの `tag` は文字列でないので一致しない）
- **呼び出し元**：20 の関数
- **呼び出し先**：なし

#### `first_by_tag(items) -> dict`

- **役割**：要素の一覧 `items` から、名前 → その名前の最初の要素、の辞書を作る
- **処理**：一覧を 1 回走査し、まだ無い名前だけを入れる
- **呼び出し元**：`call_like`（`<ret_attrs>`、`<func_type>`、`<inline_asm>`、`<func_name>`、`<args>`、`<bundles>`、`<normal>`、`<unwind>`、`<fallthrough>`、`<indirects>` を 1 回の走査で引く）
- **呼び出し先**：なし

#### `child_list(items, tag)`

- **役割**：要素の一覧 `items` から名前が `tag` の最初の要素を返す。無ければ `ReverseError("missing <tag>")` を送出する
- **処理**：`child` と異なり、要素ではなく一覧を受け取る。`body_items` などで絞った一覧から探すのに使う
- **呼び出し元**：`constexpr`、`instruction`、`operands_aggregate`、`operands_cast`、`operands_cmp`、`operands_gep`
- **呼び出し先**：`ReverseError`

#### `_without_first(node)`

- **役割**：要素の最初の子要素を除いた写しを作る。`getelementptr` の添字の `<inrange/>`（仕様書 9.5 節）を除いてから `typed_value` に渡すのに使う
- **処理**：同じ名前の新しい要素を作り、`kids(node)[1:]` の各要素を `etree.tostring` と `etree.fromstring` で深く写して加える。`kids` を使うので、置き換えのコメントと `<unparsed>` は写されない
- **呼び出し元**：`operands_gep`
- **呼び出し先**：`kids`

### 4.2 型

型の XML は仕様書 7 章に定められる。型を表す位置は 2 種類ある。メモリ上の形を表す位置（`alloca`、`load` など）ではコア型要素を直接置き（仕様書 7.7 節）、それ以外では `<type>` などの要素の中に置く（仕様書 7.10 節）。前者は `core_type` が、後者は `type_slot` と `slot_type_of` が読む。

#### `type_slot(items: list, i: int) -> tuple[str, int]`

- **役割**：一覧 `items` の位置 `i` にある型の要素（`<type>`、`<to>` など）を型の文字列にし、型の次の位置とともに返す
- **処理**：
    1. `items[i]` が子要素を持てば、最初の子要素をコア型要素として `core_type` に渡す（`<type><structure>…</structure></type>` など）。持たなければテキストを型とする（`<type>i32</type>`）
    2. 位置を 1 つ進める
    3. 型が `ptr` で、次の要素が `<addrspace>` であれば、型を `ptr addrspace(N)` とし、位置をもう 1 つ進める（仕様書 7.3 節、7.10 節）
- `items[i]` の要素名は確かめない。呼び出し元が型の位置を渡す
- **呼び出し元**：`_elem_after`、`arg_types`、`call_like`、`constexpr`、`core_type`、`global_line`、`instruction`、`modifier_text`、`operands_aggregate`、`operands_binary`、`operands_cast`、`signature`、`slot_type_of`、`slot_type_of_items`、`structured_attr`、`typed_value`、`uselistorder`、`value_info`
- **呼び出し先**：`core_type`

```xml
<type>ptr</type>
<addrspace>1</addrspace>
```

```llvm
ptr addrspace(1)
```

#### `slot_type_of(node) -> str`

- **役割**：キャストの `<to>`（仕様書 10.2 節）や `va_arg` の `<result_type>`（仕様書 10.17 節）のように、型を中に持つ要素から型の文字列を返す
- **処理**：子要素が無ければテキストを返す。最初の子要素が `<type>` なら `type_slot(items, 0)` の型を返す。それ以外ならその子要素を `core_type` に渡す
- **呼び出し元**：`instruction`（`va_arg`）、`operands_cast`
- **呼び出し先**：`core_type`、`type_slot`

#### `slot_type_of_items(items) -> str`

- **役割**：一覧の中の最初の `<type>` から型を読む
- **処理**：最初の `<type>` の位置で `type_slot` を呼ぶ。`<type>` が無ければ `ReverseError("no <type>")`
- **呼び出し元**：`pointer`（ポインタのベクトル、仕様書 10.4 節）
- **呼び出し先**：`type_slot`、`ReverseError`

#### `_array(lens: list[str], elem: str) -> str`

- **役割**：次元列と要素の型から配列型の文字列を作る（仕様書 7.2 節）
- **処理**：次元列を後ろから順に `[N x 型]` で包む。`_array(["10", "6"], "double")` は `[10 x [6 x double]]` になる
- **呼び出し元**：`core_type`、`value_info`
- **呼び出し先**：なし

#### `_lens(node) -> list`

- **役割**：`<len_info>` の子要素（`<len>`）の一覧を返す。`<len_info>` が無ければ空の一覧
- **呼び出し元**：`core_type`、`instruction`（`alloca`）
- **呼び出し先**：`child`、`kids`

#### `_elem_after(items: list, tag_before: str) -> str`

- **役割**：配列とベクトルの要素の型を読む
- **処理**：一覧の中の最初の `<type>` の位置で `type_slot` を呼ぶ。`<type>` が無ければ `ReverseError("no element type after <tag_before>")`。`tag_before` は誤りの文の中でだけ使い、`<len_info>` や `<len>` より後にあるかは確かめない
- **呼び出し元**：`core_type`
- **呼び出し先**：`type_slot`、`ReverseError`

#### `core_type(node, skip_count: bool = False) -> str`

- **役割**：コア型要素（仕様書 7 章）と、`<type>` の中に置かれる `<target_ext>`（仕様書 7.3 節）と `<function>`（仕様書 11 章）から、型の文字列を作る
- **処理**：要素名で分ける。

| 要素 | 処理 | 結果の例 | 仕様書 |
|---|---|---|---|
| `<var>` | `type_slot(items, 0)` | `i32`、`ptr addrspace(1)` | 7.3 節 |
| `<array>` | `<len_info>` の各 `<len>` のテキストを次元列とし、`_elem_after` で要素の型を読み、`_array` で包む。`skip_count` が真で、最初の `<len>` が `type` 属性を持てば、その次元を除く | `[2 x [3 x i32]]` | 7.2 節 |
| `<vector>` | `<len>` のテキストと要素の型。`<len>` に `vscale="true"` があれば `vscale x ` を付ける | `<vscale x 4 x i32>` | 7.4 節 |
| `<structure>`、`<packed_structure>` | 最初の子要素が `%` で始まるテキストの `<type>` なら型名を返す。そうでなければ、コア型要素の子をメンバーとして `core_type` で文字列にし、`{ … }` か `<{ … }>` で包む。メンバーが無ければ `{}` か `<{}>` | `%struct.P`、`{ i32, i8 }` | 7.5 節、5.5 節 |
| `<target_ext>` | `<name>` を引用符で囲み、`<type_params>` の子を `core_type` で、`<int_params>` の `<int>` をテキストで続けて、`target(…)` で包む。`<int_params>` が子要素を持たなければ、そのテキストを 1 つの整数とする | `target("spirv.Image", i8, 1)` | 7.3 節 |
| `<function>` | 戻り値型を `type_slot` で、引数の型を `arg_types` で読む | `i32 (ptr, ...)` | 11 章 |
| それ以外 | `ReverseError("not a core-type element: <…>")` | | |

`skip_count` は `alloca` のためのものである。`alloca` の要素数オペランドは `<len_info>` の先頭の `<len type="…">` に入る（仕様書 7.2 節、10.3 節）ので、確保する型を作るときにはこれを除く。

- **呼び出し元**：`convert`（`<ident_struct>` のメンバー）、`core_type`、`global_line`、`initializer`、`instruction`、`metadata_operand`、`operands_gep`、`slot_type_of`、`type_slot`、`value`、`value_info`
- **呼び出し先**：`_array`、`_elem_after`、`_lens`、`arg_types`、`core_type`、`type_slot`、`ReverseError`

#### `arg_types(args) -> str`

- **役割**：`<args>` の中の `<arg>` の型と `<vararg/>` を `, ` でつないだ引数の型の並びを作る。関数型（`<function>`）と呼び出しの明示的な関数型（`<func_type>`、仕様書 10.7 節）に使う
- **処理**：`<vararg>` は `...`、それ以外は `<arg>` の子の一覧で `type_slot(…, 0)` を呼ぶ。`args` が `None` なら空文字列を返す
- **呼び出し元**：`call_like`、`core_type`
- **呼び出し先**：`type_slot`

### 4.3 値

値の XML は仕様書 9.5 節に、初期化子の XML は仕様書 7.6 節、11 章、11.1 節に定められる。

#### `value(node, slot_type: str | None = None) -> str`

- **役割**：値を入れる要素（`<value>`、`<input>`、`<ptr>`、`<func_name>` など）から値の文字列を作る
- **処理**：
    1. 子要素が無ければテキストを返す（`%x`、`0`、`zeroinitializer`、`c"…"` など）
    2. `slot_type` が `metadata` なら `metadata_operand` に任せる（仕様書 9.5 節の `metadata` 型の値）
    3. 最初の子要素で分ける

| 最初の子要素 | 結果 | 仕様書 |
|---|---|---|
| `CONSTEXPR_OPS` の要素 | `constexpr` の結果 | 9.5 節 |
| `<blockaddress>` | `blockaddress(@f, %bb)`（`<func_name>` と `<block_ref>`） | 9.5 節 |
| `<dso_local_equivalent>` | `dso_local_equivalent @f`（`<func_name>`） | 9.5 節 |
| `<no_cfi>` | `no_cfi @f`（`<name>`） | 9.5 節 |
| `<splat>` | `splat (T v)`。中のコア型要素を `core_type` と `initializer` で読む | 9.5 節 |
| コア型要素 | `initializer` の結果。値が無ければ `ReverseError("aggregate value without contents …")` | 9.5 節、7.6 節 |
| それ以外 | `ReverseError("unknown value element …")` | |

コア型要素の場合に返すのは値だけで、型は付けない。型は呼び出し元がオペランドの `<type>` から付ける。

- **呼び出し元**：`call_like`、`constexpr`、`global_line`、`initializer`、`instruction`、`modifier_text`、`operands_aggregate`、`operands_binary`、`operands_cast`、`pointer`、`typed_value`、`uselistorder`、`value_info`
- **呼び出し先**：`constexpr`、`core_type`、`initializer`、`metadata_operand`、`ReverseError`

#### `metadata_operand(node) -> str`

- **役割**：`metadata` 型の値（仕様書 9.5 節）とデバッグレコードの引数（仕様書 10.16 節）を文字列にする
- **処理**：

| 中身 | 結果 |
|---|---|
| テキストだけ | テキスト（`!3`、`!"…"` など） |
| `<DIArgList>` | `!DIArgList(` に、各 `<arg>` を `typed_value` で読んだものを `, ` でつないで `)` |
| `<DIExpression>` | `md_specialized` の結果 |
| コア型要素 | `core_type` と `initializer` で `型 値`（`i32 %n`） |
| それ以外 | `ReverseError("unknown metadata operand …")` |

- **呼び出し元**：`instruction`（`dbg_` で始まる要素）、`value`
- **呼び出し先**：`core_type`、`initializer`、`md_specialized`、`typed_value`、`ReverseError`

```xml
<value>
  <DIExpression>
    <value>DW_OP_plus_uconst</value>
    <value>4</value>
  </DIExpression>
</value>
```

```llvm
!DIExpression(DW_OP_plus_uconst, 4)
```

#### `initializer(node) -> str | None`

- **役割**：コア型要素の中に置かれた定数（グローバル変数の初期化子、集約定数のオペランド）を、型を付けずに文字列にする。定数が無ければ `None` を返す（仕様書 7.6 節）
- **処理**：
    1. 直下に `<value>` があれば `value` の結果を返す（`zeroinitializer` や定数式もここに入る）
    2. 要素名で分ける

| 要素 | 処理 |
|---|---|
| `<var>` | `None`（値は 1 で読み終えている） |
| `<array>` | `<value_info>` があれば `[` `value_info` の結果 `]`、無ければ `None` |
| `<vector>` | `<value_info>` があれば `<` `value_info` の結果 `>`、無ければ `None` |
| `<structure>`、`<packed_structure>` | 下記 |
| それ以外 | `None` |

構造体では、コア型要素の子をメンバーとし、各メンバーについて `core_type` の型と `initializer` の値を `型 値` としてつなぎ、`{ … }` か `<{ … }>` で包む（仕様書 11 章の「構造体の初期化子」）。メンバーが無ければ `None` を返す。値の無いメンバーがあれば、名前付きの構造体（最初の子が `%` で始まる `<type>`）では `ReverseError("struct initializer element without value")` を送出し、名前の無い構造体では `None` を返す。名前の無い構造体のメンバーは型も表すため、`external` の宣言のように値を持たないことがあるからである。

- **呼び出し元**：`global_line`、`initializer`、`metadata_operand`、`value`、`value_info`
- **呼び出し先**：`core_type`、`initializer`、`value`、`value_info`、`ReverseError`

```xml
<structure>
  <type>%struct.P</type>
  <var><type>i32</type><value>1</value></var>
  <var><type>double</type><value>2.0</value></var>
</structure>
```

```llvm
{ i32 1, double 2.0 }
```

型の `%struct.P` は、呼び出し元が `core_type` で別に作って前に付ける。

#### `value_info(vi) -> str`

- **役割**：`<value_info>`（仕様書 11.1 節）の要素を `型 値, 型 値, …` の形にする。括弧は呼び出し元が付ける
- **処理**：子に `<len_info>` があるかどうかで 2 通りに分ける。
    - **`<len_info>` がある段**（最内でない段）：子を `<len_info>`、型、`<value_info>` または `<value>` の 3 つ組として読む。`<len_info>` の `<len>` を次元列とし、続く型を `type_slot` で読んで `_array` で配列型にする。値が `<value_info>` なら再帰して `[ … ]` で包み、`<value>` なら `value` で読む。3 つ組の先頭が `<len_info>` でない場合、値の位置が `<value_info>` でも `<value>` でもない場合は `ReverseError("unexpected <…> in <value_info>")`
    - **`<len_info>` が無い段**（最内の段）：子の各コア型要素について `core_type` と `initializer` で `型 値` を作る。`initializer` が `None` を返す要素（値の無い要素）があれば `ReverseError("<value_info> entry <…> without a value")` を送出する。値の無い `<var>` を並べた `<value_info>` は `error: <value_info> entry <var> without a value` となり、終了コード 1 になる（実行して確認した）
- **呼び出し元**：`initializer`、`value_info`
- **呼び出し先**：`_array`、`core_type`、`initializer`、`type_slot`、`value`、`value_info`、`ReverseError`

```xml
<value_info>
  <len_info><len>3</len></len_info>
  <type>i8</type>
  <value>c"ab\00"</value>
  <len_info><len>3</len></len_info>
  <type>i8</type>
  <value>zeroinitializer</value>
</value_info>
```

```llvm
[3 x i8] c"ab\00", [3 x i8] zeroinitializer
```

#### `typed_value(node) -> str`

- **役割**：`<type>`、省略できる `<addrspace>`、`<value>`、属性を子に持つ要素を `型 属性 値` の形にする。呼び出しの引数（仕様書 10.7 節）、`getelementptr` の添字（仕様書 10.6 節）、`select` の `<iftrue>` `<iffalse>`（仕様書 10.11 節）、`cmpxchg` の `<cmp>` `<new>`（仕様書 10.13 節）などに使う
- **処理**：最初の子が `<type>` なら `type_slot` で型を読む。残りの子のうち `<value>` は `value(c, 型)` で値に、それ以外は `param_attr` で属性にする。型、属性、値の順に、空でないものを空白でつなぐ。XML では属性が `<value>` の後にある（仕様書 6.4 節）が、出力では IR の順に従い値の前に書く
- **呼び出し元**：`call_like`、`instruction`、`mdtuple_elem`、`metadata_operand`、`operands_aggregate`、`operands_gep`
- **呼び出し先**：`param_attr`、`type_slot`、`value`

```xml
<arg>
  <type>ptr</type>
  <value>%4</value>
  <nonnull/>
</arg>
```

```llvm
ptr nonnull %4
```

### 4.4 属性

#### `structured_attr(node) -> str | None`

- **役割**：引数を子要素に分解した属性（仕様書 6.3 節の「引数を分解する属性」）と型を 1 つ取る属性（仕様書 6.4 節）を、IR の形に戻す。それ以外の要素には `None` を返す
- **処理**：

| 要素と条件 | 結果 |
|---|---|
| `TYPE_ATTRS` の要素で `<type>` を持つ | `名前(型)`。型は `type_slot` で読む |
| `<memory>` で `<default>` を持つ | 下記 |
| `<nofpclass>` で子要素を持つ | 子要素の名前を空白でつないで `nofpclass(…)` |
| `<allocsize>` で `<elem_size>` を持つ | `allocsize(N)`、`<num_elems>` があれば `allocsize(N,M)` |
| `<vscale_range>` で `<min>` を持つ | `vscale_range(min,max)`。最小値と最大値は常に両方書く |
| `<allockind>` で子要素を持つ | 子要素の名前を `,` でつないで `allockind("…")` |

`memory` は、仕様書 6.3 節のとおり XML では 3 つの場所をすべて書くので、IR出力処理と同じく既定の種類と同じ場所を省いて書く。既定の種類は、`none` でないか、2 つの場所（`argmem`、`inaccessiblemem`）がどちらも既定と同じ場合に書く。続けて、既定と異なる場所を `場所: 種類` として書く。

```xml
<memory>
  <default>read</default>
  <argmem>readwrite</argmem>
  <inaccessiblemem>read</inaccessiblemem>
</memory>
```

```llvm
memory(read, argmem: readwrite)
```

`memory(none)`、`memory(argmem: read, inaccessiblemem: write)`、`memory(readwrite, argmem: none)` も元の形に戻ることを実行して確認した。

- **呼び出し元**：`attribute_group`、`param_attr`
- **呼び出し先**：`type_slot`

#### `param_attr(node) -> str`

- **役割**：引数・戻り値・呼び出しの引数の属性の要素を 1 つ、IR の形にする（仕様書 6.2 節、6.4 節）
- **処理**：
    1. `structured_attr` が文字列を返せばそれを返す
    2. `<string_attr>` なら、`<value>` が無ければ `"キー"`、あれば `"キー"="値"`。キーと値は前後の空白を除かない
    3. テキストが空なら要素名（`noundef` など）
    4. `align` なら `align N`
    5. それ以外は `名前(値)`（`dereferenceable(4)` など）
- **呼び出し元**：`attribute_group`、`param_attrs`、`pointer`、`signature`、`typed_value`
- **呼び出し先**：`structured_attr`

#### `param_attrs(nodes) -> str`

- **役割**：属性の要素の並びを `param_attr` で文字列にし、空白でつなぐ。`<ret_attrs>` の中身に使う
- **呼び出し元**：`call_like`、`signature`
- **呼び出し先**：`param_attr`

#### `attr_refs(node) -> str`

- **役割**：`<attrs>` の中の `<attribute>` のテキスト（`#0` など）を空白でつなぐ（仕様書 9.3 節）。`<attrs>` が無ければ空文字列
- **呼び出し元**：`call_like`、`global_line`、`signature`
- **呼び出し先**：なし（`child`、`kids`、`text` のみ）

#### `attribute_group(node) -> str`

- **役割**：`<attribute_group>`（仕様書 13 章）から `attributes #N = { … }` の行を作る
- **処理**：`<id>` を除く子要素を順に次のように文字列にし、空白でつなぐ。
    1. `<string_attr>` か、`structured_attr` が文字列を返す要素は `param_attr` の結果
    2. テキストが空なら要素名
    3. `EQ_VALUED_GROUP_ATTRS`（`align`、`alignstack`）なら `名前=値`
    4. それ以外は `名前(値)`（`uwtable(sync)` など）
- 仕様書 13 章は、IR出力処理が属性グループの中で `名前=値` の形で出力するものとして `align`、`alignstack`、`dereferenceable`、`dereferenceable_or_null` の 4 つを挙げるが、`EQ_VALUED_GROUP_ATTRS` は前の 2 つだけである。後の 2 つは `dereferenceable(N)` の形で書く。ただし正しい入力ではこの違いは結果に影響しない（5.2 節）
- **呼び出し元**：`convert`
- **呼び出し先**：`param_attr`、`structured_attr`

```xml
<attribute_group>
  <id>#0</id>
  <alignstack>16</alignstack>
  <uwtable>sync</uwtable>
  <vscale_range><min>1</min><max>16</max></vscale_range>
  <string_attr><key>k</key></string_attr>
</attribute_group>
```

```llvm
attributes #0 = { alignstack=16 uwtable(sync) vscale_range(1,16) "k" }
```

### 4.5 命令の共通部分

命令の共通構造は仕様書 9 章に定められる。

#### `flag_words(node) -> tuple[list[str], list[str]]`

- **役割**：命令または定数式の要素から、opcode の前に書く語と、opcode の後に書くフラグを、XML の順に取り出す（仕様書 9.2 節）
- **処理**：子要素を順に見て、`<flag>` の中の子要素の名前と `INSTR_FLAGS` の空要素を後ろの一覧に、`CALL_PREFIXES` の要素を前の一覧に入れる
- **呼び出し元**：`constexpr`
- **呼び出し先**：なし

#### `body_items(node) -> list`

- **役割**：命令の子要素のうち、オペランドを表すものだけを返す
- **処理**：`FLAG_TAGS`、`ATOMIC_TAGS`、`output`、`attrs`、`metadata` を除く。`<align>` や `<callingconv>` などは残る
- **呼び出し元**：`constexpr`
- **呼び出し先**：なし

#### `pointer(node) -> tuple[str, str]`

- **役割**：ポインタオペランドの要素（`load` の `<input>`、`store` の `<output>` など、仕様書 10.4 節）から、`ptr [addrspace(N)] 値` の文字列と、`<align>` の値を返す
- **処理**：
    1. `<type>` があれば、ポインタのベクトル（`<4 x ptr>`）として `slot_type_of_items` で型を読む。無ければ、`<addrspace>` の有無により `ptr addrspace(N)` か `ptr` とする
    2. 子要素を順に見て、`<addrspace>` と `<type>` は飛ばし、`<ptr>` は `value(c, 型)` で値に、`<align>` は配置の値にし、それ以外は `param_attr` で属性にする
    3. 型、属性、値を空白でつないだ文字列と、配置の値（無ければ空文字列）を返す
- 配置は呼び出し元が `, align N` として命令の後ろに付ける
- **呼び出し元**：`instruction`（`load`、`store`、`atomicrmw`、`cmpxchg`）、`operands_gep`
- **呼び出し先**：`param_attr`、`slot_type_of_items`、`value`

#### `metadata_attachments(node, sep: str = ", ") -> str`

- **役割**：`<metadata>` の中の `<data>` を `名前 値` にし、`sep` でつなぐ（仕様書 9.4 節）。`<metadata>` が無ければ空文字列
- **処理**：グローバル変数では既定の `, ` で、関数の署名では `" "` でつなぐ（命令では `instruction` が同じ形を自分で作る）。`define` と `declare` のメタデータ添付は IR で空白区切りに書かれるためである
- **呼び出し元**：`global_line`、`signature`
- **呼び出し先**：なし

#### `unwind_text(node) -> str`

- **役割**：`catchswitch` と `cleanupret` の `<unwind>`（仕様書 10.14 節）を IR の形にする
- **処理**：`<unwind>` が無ければ空文字列、`<caller/>` を持てば `unwind to caller`、それ以外は `unwind label 内容`
- **呼び出し元**：`instruction`
- **呼び出し先**：なし

### 4.6 オペランドと定数式

以下の `operands_` で始まる関数は、`body_items` で絞った一覧 `items` を受け取り、opcode より後の部分を作る。

#### `operands_binary(items) -> str`

- **役割**：二項演算（仕様書 10.1 節）と比較のオペランドを `型 値1, 値2` にする
- **処理**：先頭の型を `type_slot` で読み、残りのうち名前が `input` で始まる要素（`<input1>`、`<input2>`）を `value(c, 型)` で読んで `, ` でつなぐ
- **呼び出し元**：`instruction`、`operands_cmp`
- **呼び出し先**：`type_slot`、`value`

#### `operands_cast(items) -> tuple[str, str]`

- **役割**：キャスト（仕様書 10.2 節）のオペランドを `(型 値, 変換先の型)` の組にする
- **処理**：先頭の型を `type_slot` で、`<input>` を `value` で、`<to>` を `slot_type_of` で読む
- **呼び出し元**：`constexpr`、`instruction`
- **呼び出し先**：`child_list`、`slot_type_of`、`type_slot`、`value`

#### `operands_gep(items) -> str`

- **役割**：`getelementptr`（仕様書 10.6 節、9.5 節）のオペランドを `型, ポインタ, 添字, …` にする
- **処理**：
    1. 先頭の要素をコア型要素として `core_type` で読む（source element type、仕様書 7.7 節）
    2. `<input>` を `pointer` で読む。配置の値は使わない
    3. `<indices>` の各 `<index>` を `typed_value` で読む。最初の子要素が `<inrange/>` なら、`_without_first` でそれを除いた写しを読み、前に `inrange ` を付ける
- **呼び出し元**：`constexpr`、`instruction`
- **呼び出し先**：`_without_first`、`child_list`、`core_type`、`pointer`、`typed_value`

#### `operands_aggregate(items) -> str`

- **役割**：集約操作（仕様書 10.12 節）のオペランドを `型 値, …` にする
- **処理**：先頭の型を `type_slot` で読み、`<input>` を `value` で読んで最初のオペランドとする。残りのうち `operand` で始まる要素は `typed_value` で、`<index>` はテキストで加え、`, ` でつなぐ
- **呼び出し元**：`constexpr`、`instruction`
- **呼び出し先**：`child_list`、`type_slot`、`typed_value`、`value`

#### `operands_cmp(items) -> str`

- **役割**：比較命令（仕様書 10.9 節）のオペランドを `条件 型 値1, 値2` にする
- **処理**：`<cond>` のテキストを前に置き、`<cond>` を除いた一覧を `operands_binary` に渡す
- **呼び出し元**：`instruction`
- **呼び出し先**：`child_list`、`operands_binary`

#### `constexpr(node) -> str`

- **役割**：定数式の要素（仕様書 9.5 節）を IR の定数式にする
- **処理**：要素名を opcode とし、`flag_words` の後ろの一覧のフラグを続けたものを頭部とする。命令と異なり、オペランドを括弧で囲み、二項演算と比較では各オペランドに型を付ける（仕様書 9.5 節）。

| opcode | 結果 |
|---|---|
| `getelementptr` | `getelementptr フラグ (operands_gep の結果)` |
| `icmp`、`fcmp` | `icmp 条件 (型 値1, 型 値2)` |
| `BINARY_OPS` | `add (型 値1, 型 値2)` |
| `CAST_OPS` | `ptrtoint (型 値 to 型)` |
| `extractelement`、`insertelement`、`shufflevector` | `opcode (operands_aggregate の結果)` |
| それ以外 | `ReverseError("unknown constant expression …")` |

`value` は `CONSTEXPR_OPS` の要素だけを `constexpr` に渡すので、`BINARY_OPS` と `CAST_OPS` のうち定数式にならないもの（`fadd`、`zext` など）がここに来ることは無い。

- **呼び出し元**：`value`
- **呼び出し先**：`body_items`、`child_list`、`flag_words`、`operands_aggregate`、`operands_cast`、`operands_gep`、`type_slot`、`value`、`ReverseError`

```xml
<value>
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
</value>
```

```llvm
getelementptr inbounds ([4 x i32], ptr @g, i64 0, i64 1)
```

（実行して確認した。）

### 4.7 命令

#### `call_like(node, items) -> str`

- **役割**：`call`、`invoke`、`callbr`（仕様書 10.7 節）の、opcode より後の部分を作る
- **処理**：IR出力処理の順 `[呼び出し規約] [戻り値属性] [addrspace(N)] 型 [(関数型)] 呼び出し先(引数)` に従って組み立てる（仕様書 10.7 節の「型より前の修飾」）。
    1. 戻り値型を `type_slot(items, 0)` で読む。`ptr` の直後の `<addrspace>` はここで戻り値型の一部として読まれる
    2. 戻り値型より後の `<callingconv>` と `<addrspace>` を取り出す。この `<addrspace>` は呼び出し先のアドレス空間である
    3. 呼び出し規約、`<ret_attrs>`（`param_attrs`）、`addrspace(N)`、戻り値型、`<func_type>` があれば `(arg_types の結果)` を並べる
    4. 呼び出し先は、`<inline_asm>` があれば `asm` に続けて `<asm_string>` と `<constraints>` 以外の子要素の名前（`sideeffect` など）、`"アセンブリ文字列",` と `"制約文字列"` とする。無ければ `<func_name>` を `value` で読む（定数式も読める）
    5. `<args>` の子を、`<vararg>` は `...`、それ以外は `typed_value` で読み、`(` `)` で囲む
    6. `attr_refs` の結果を空白に続けて付ける（仕様書 10.7 節。`invoke` と `callbr` でも引数リストの直後）
    7. `<bundles>` があれば、各 `<bundle>` を `"タグ"(引数, …)` とし、` [ … ]` で囲んで付ける（仕様書 10.7 節の operand bundle）
    8. `<normal>` があれば ` to label 通常先 unwind label 巻き戻し先`、`<fallthrough>` があれば ` to label 継続先 [label 分岐先, …]` を付ける
- 引数の後に直接書かれた関数属性は、XML では `<unparsed>` になる（仕様書 10.7 節）ので、ここでは書かない（1.4 節）
- **呼び出し元**：`instruction`
- **呼び出し先**：`arg_types`、`attr_refs`、`param_attrs`、`type_slot`、`typed_value`、`value`

```xml
<invoke>
  <output>%i</output>
  <type>i32</type>
  <func_type>
    <args><arg><type>i32</type></arg><vararg/></args>
  </func_type>
  <func_name>@v</func_name>
  <args>
    <arg><type>i32</type><value>%a</value></arg>
  </args>
  <bundles>
    <bundle><tag>deopt</tag><args/></bundle>
  </bundles>
  <normal>%ok</normal>
  <unwind>%lp</unwind>
  <attrs><attribute>#0</attribute></attrs>
  <metadata/>
</invoke>
```

```llvm
  %i = invoke i32 (i32, ...) @v(i32 %a) #0 [ "deopt"() ] to label %ok unwind label %lp
```

（実行して確認した。）

#### `instruction(node) -> str`

- **役割**：命令の要素 1 つから IR の 1 行（字下げを除く）を作る
- **処理**：2.5 節の順で組み立てる。子要素を 1 回だけ走査して、呼び出しの接頭辞とフラグ（`flag_words` と同じ規則）、`<output>`、オペランドの一覧（`body_items` と同じ規則）、アトミックの語（`<syncscope>` は `syncscope("名前")`、順序の空要素は名前、`<success>` と `<failure>` は中の最初の子要素の名前）、`<metadata>`、`<attrs>` に分け、左辺、頭部、アトミックの語、メタデータ添付（`metadata_attachments` と同じ形）、属性グループ参照（`attr_refs` と同じ形）の文字列を先に作ってから、opcode ごとに次の表のとおりオペランドを作る。表の「頭部」は呼び出しの接頭辞・opcode・フラグである。

| opcode | 作る形 | 仕様書 |
|---|---|---|
| `BINARY_OPS` | `頭部 型 値1, 値2`（`operands_binary`） | 10.1 節 |
| `CAST_OPS` | `頭部 型 値 to 型`（`operands_cast`） | 10.2 節 |
| `alloca` | `頭部 型[, 型 要素数][, align N][, addrspace(N)]`。型は `core_type(…, skip_count=True)`。最初の `<len>` が `type` 属性を持てば、その型と、`<len>` を `value` で読んだ要素数を加える（要素数が定数式でもよい、仕様書 7.2 節） | 10.3 節 |
| `load` | `頭部 型, ptr 値[ 順序][, align N]`。型はコア型要素、ポインタは `<input>` を `pointer` で読む | 10.4 節 |
| `store` | `頭部 型 値, ptr 値[ 順序][, align N]`。値は `<input>`、ポインタは `<output>` を `pointer` で読む | 10.5 節 |
| `getelementptr` | `頭部 operands_gep の結果` | 10.6 節 |
| `call`、`invoke`、`callbr` | `頭部 call_like の結果` | 10.7 節 |
| `ret` | `頭部 型[ 値]` | 10.8 節 |
| `br` | `<dest>` があれば `頭部 label 先`、無ければ `頭部 型 値, label 真, label 偽` | 10.8 節 |
| `switch` | `頭部 型 値, label 既定 [型 値, label 先 …]`。case は空白で区切って 1 行に書く | 10.8 節 |
| `icmp`、`fcmp` | `頭部 operands_cmp の結果` | 10.9 節 |
| `phi` | `頭部 型 [ 値, ラベル ], …` | 10.10 節 |
| `select` | `頭部 型 値, 型 値, 型 値`。条件は `<type>` と `<input>`、選択肢は `<iftrue>` と `<iffalse>` を `typed_value` で読む | 10.11 節 |
| `fneg` | `頭部 型 値` | 10.1 節 |
| `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector` | `頭部 operands_aggregate の結果` | 10.12 節 |
| `atomicrmw` | `頭部 演算 ptr 値, 型 値[ 順序][, align N]`。演算は `<operation>`、値は `<value>` を `typed_value` で読む | 10.13 節 |
| `cmpxchg` | `頭部 ptr 値, 型 値, 型 値[ 順序][, align N]` | 10.13 節 |
| `landingpad` | `頭部 型 句 …`。`<clause>` が `<type>` を持てば `種類 型 値`、持たなければ `種類`（`cleanup`）。句は空白で区切って 1 行に書く | 10.14 節 |
| `indirectbr` | `頭部 型 値, [label 先, …]` | 10.8 節 |
| `va_arg` | `頭部 型 値, 結果の型`。結果の型は `<result_type>` を `slot_type_of` で読む | 10.17 節 |
| `unreachable` | `頭部` | 10.8 節 |
| `catchswitch` | `頭部 within 親 [label 先, …] unwind …` | 10.14 節 |
| `catchpad`、`cleanuppad` | `頭部 within 親 [引数, …]` | 10.14 節 |
| `catchret` | `頭部 from パッド to label 先` | 10.14 節 |
| `cleanupret` | `頭部 from パッド unwind …` | 10.14 節 |
| `dbg_` で始まるもの | `#名前(引数, …)`。各子要素を `metadata_operand` で読む。左辺とメタデータ添付は付けず、ここで返す | 10.16 節 |
| それ以外 | 名前が `input` で始まる子要素を `typed_value` で、`<align>` を `align N` で読み、`, ` でつないで頭部の後に置く。続けて順序を付ける | 10.15 節 |

最後の「それ以外」は、仕様書 10.15 節の未定義の命令の形を読むもので、`fence`、`freeze`、`resume` などはここで処理される（`fence seq_cst`、`freeze i32 %n`、`resume { ptr, i32 } %lpad` を実行して確認した）。表の各形の後に、属性グループ参照（呼び出し命令以外）と、`, ` に続けたメタデータ添付を付け、左辺を前に付けて返す。

- 順序（アトミックの語）を付けるのは `load`、`store`、`atomicrmw`、`cmpxchg` と「それ以外」の分岐だけである
- **呼び出し元**：`block_lines`
- **呼び出し先**：`_lens`、`call_like`、`child_list`、`core_type`、`metadata_operand`、`operands_aggregate`、`operands_binary`、`operands_cast`、`operands_cmp`、`operands_gep`、`pointer`、`slot_type_of`、`type_slot`、`typed_value`、`unwind_text`、`value`

```xml
<alloca>
  <output>%a</output>
  <array>
    <len_info>
      <len type="i32" dynamic="true">%n</len>
      <len>3</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <metadata/>
</alloca>
```

```llvm
  %a = alloca [3 x i32], i32 %n, align 4
```

（実行して確認した。）

### 4.8 関数

#### `signature(node, is_define: bool) -> str`

- **役割**：`<define>`（仕様書 6.2 節）と `<declare>`（仕様書 12 章）から、`define` または `declare` の語と `{` を除いた署名を作る
- **処理**：
    1. 戻り値型を `type_slot(items, 0)` で読む
    2. 子要素を順に見て、修飾を 4 つの一覧に分ける（仕様書 6.3 節）。`type` `ret_attrs` `func_name` `args` `attrs` `metadata` `block` `uselistorders` `Function_Attrs` は飛ばす。戻り値型より前にある `<addrspace>`（戻り値型 `ptr addrspace(N)` の一部）も飛ばす

    | 要素 | 一覧 | 書く形 |
    |---|---|---|
    | `PRE_MODIFIERS` | 型より前 | 要素名。`<callingconv>` だけはテキスト（`fastcc` など） |
    | `ADDR_MODIFIERS` | 引数の直後 | 要素名。`<addrspace>` は `addrspace(N)` |
    | `TRAIL_MODIFIERS` | `#N` の後 | `modifier_text` の結果 |
    | それ以外 | 関数属性 | テキストがあれば `名前(値)`、無ければ要素名 |

    3. 引数を作る。`<arg>` ごとに型を `type_slot` で読み、`<value>` はテキストを仮引数名に、それ以外の子は `param_attr` で属性にして、`型 属性 名前` とする。`<vararg>` は `...`（仕様書 6.4 節）
    4. 次の順に並べて空白でつなぐ：`declare` ならメタデータ添付、型より前の修飾、`<ret_attrs>`、戻り値型、`関数名(引数)`、引数の直後の修飾、関数属性、`#N`、`#N` の後の修飾、`define` ならメタデータ添付
- メタデータ添付の位置が `define` と `declare` で異なるのは、仕様書 6.3 節のとおり IR出力処理の出力の位置が異なるためである。`declare !dbg !0 dso_local i32 @k(i32 signext) local_unnamed_addr` の形を実行して確認した
- 「関数属性」の一覧は、仕様書の上では空になる。仕様書 6.3 節は、直接書かれた関数属性を要素にせず `<unparsed>` とするためである。この分岐は、仕様書に無い要素が来た場合にも、それを属性として書く（5.3 節）
- 修飾は XML の順に書き、`TRAIL_MODIFIERS` の順には並べ替えない（5.2 節）
- **呼び出し元**：`convert`
- **呼び出し先**：`attr_refs`、`metadata_attachments`、`modifier_text`、`param_attr`、`param_attrs`、`type_slot`

#### `modifier_text(c) -> str`

- **役割**：関数の `#N` の後の修飾（仕様書 6.3 節）を 1 つ IR の形にする
- **処理**：

| 要素 | 結果 |
|---|---|
| `<section>`、`<partition>`、`<gc>` | `名前 "テキスト"`。テキストの空白は除かない |
| `<comdat>` | テキストがあれば `comdat($名前)`、無ければ `comdat` |
| `<align>` | `align N` |
| `<prefix>`、`<prologue>`、`<personality>` | `名前 型 値`。型は `type_slot`、値は `<value>` を `value` で読む（集約定数も定数式も読める） |
| それ以外 | `ReverseError("unknown modifier …")` |

- **呼び出し元**：`signature`
- **呼び出し先**：`type_slot`、`value`、`ReverseError`

#### `block_lines(block) -> list[str]`

- **役割**：`<block>`（仕様書 8 章）から、ラベルの行と命令の行の一覧を作る
- **処理**：
    1. `<label>` が `<name>` を持てば `名前:` の行を作り、`<label>` の直後の置き換えを行の末尾のコメントとする（`; preds = …` など、仕様書 8 章）。`<label/>` が空ならラベルの行を書かない
    2. `<body>` の子を順に見る。置き換えは `cmt` で字下げ付きのコメントだけの行にし、`<unparsed>` は飛ばす。命令の要素は `instruction` で行にし、`lead_comments` の結果を前に、`trail_comments` の結果を後ろに付けて、空白 2 つの字下げで `emit` する
- `<body>` が無いと `None` を反復して `TypeError` になり、終了コード 1 になる
- **呼び出し元**：`convert`
- **呼び出し先**：`cmt`、`comments_after`、`emit`、`instruction`、`lead_comments`、`trail_comments`

#### `uselistorder(node) -> str`

- **役割**：`<uselistorder>` と `<uselistorder_bb>`（仕様書 6.5 節）から行を作る
- **処理**：`<indices>` の `<index>` のテキストを `, ` でつなぐ。`<uselistorder_bb>` なら `uselistorder_bb 関数, ブロック, { 番号 }`、それ以外は型を `type_slot` で、値を `value` で読んで `uselistorder 型 値, { 番号 }` とする。`value` で読むので、`<value>` の中の定数式の要素（仕様書 6.5 節、9.5 節）も定数式に戻る
- **呼び出し元**：`convert`（関数内とモジュールレベルの両方）
- **呼び出し先**：`type_slot`、`value`

### 4.9 グローバル変数

#### `global_line(node) -> str`

- **役割**：`<global>`（仕様書 11 章）から、グローバル変数・`alias`・`ifunc` の行を作る
- **処理**：`<name>` と `<kind>` を読み、残りの子要素を順に次のように分ける。`<attrs>` と `<metadata>` は後で読む。

| 子要素 | 処理 |
|---|---|
| コア型要素、`<function>` | 本体。`<kind>` が `alias` か `ifunc` なら `core_type` の型だけ、それ以外は `core_type` の型と `initializer` の値（`None` なら型だけ、宣言の場合、仕様書 7.6 節） |
| `<aliasee>`、`<resolver>` | 本体の後に `, 型 値`。`<type>` が無ければ（定数式）`, 値` |
| `<align>` | 後置の項目 `align N` |
| `<section>`、`<partition>`、`<code_model>` | 後置の項目 `名前 "テキスト"` |
| `no_sanitize_address` など 4 種 | 後置の項目 `名前` |
| `<comdat>` | 後置の項目 `comdat($名前)` か `comdat` |
| それ以外 | 前置の修飾。テキストがあれば `名前(値)`（`thread_local(initialexec)`、`addrspace(1)`）、無ければ要素名（`dso_local`、`internal` など） |

組み立ては `名前 = 前置の修飾 種類 本体` に、後置の項目を `, ` でつないで付け、続けて `, メタデータ添付`、空白と `#N` を付ける。XML では前置の修飾が型より後ろにあるが（仕様書 11 章）、ここで種類より前に移す。後置の項目は XML の順に書く。

- **呼び出し元**：`convert`
- **呼び出し先**：`attr_refs`、`core_type`、`initializer`、`metadata_attachments`、`type_slot`、`value`

```xml
<global>
  <name>@t</name>
  <kind>global</kind>
  <array>
    <len_info><len>2</len></len_info>
    <type>i32</type>
    <value_info>…</value_info>
  </array>
  <section>.data.x</section>
  <comdat>$cd</comdat>
  <align>16</align>
  <attrs/>
  <metadata/>
</global>
```

```llvm
@t = global [2 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4]], section ".data.x", comdat($cd), align 16
```

（実行して確認した。`<value_info>` の中身は省略した。）

### 4.10 メタデータ

#### `md_specialized(node) -> str`

- **役割**：特殊ノードの要素（`<DISubprogram>`、`<DIExpression>` など、仕様書 14.2 節）を `!名前(…)` にする
- **処理**：要素名が `POSITIONAL_MD_NODES`（`DIExpression`、`DIArgList`）なら、`<value>` の子をテキストのまま位置引数とする。それ以外の子と、他のノードの子はすべて `キー: テキスト` とする。仕様書 14.2 節のとおり、`DIEnumerator` の `<value>` は `value: 0` のようにキー付きで書かれる
- **呼び出し元**：`mdtuple_elem`、`metadata_line`、`metadata_operand`
- **呼び出し先**：なし

#### `mdtuple_elem(node) -> str`

- **役割**：`<mdtuple>` の `<elem>`（仕様書 14.2 節）を文字列にする
- **処理**：子要素が無ければテキスト（`!N`、`!"…"`、`null`）。最初の子が `<type>` なら `typed_value`（`i32 7`）。`<DIExpression>` なら `md_specialized`。それ以外は `ReverseError("unknown <elem> content …")`
- **呼び出し元**：`metadata_line`
- **呼び出し先**：`md_specialized`、`typed_value`、`ReverseError`

#### `metadata_line(node) -> str`

- **役割**：`<named_metadata>`（仕様書 14.1 節）と `<metadata_def>`（仕様書 14.2 節）から行を作る
- **処理**：
    - `<named_metadata>`：`名前 = !{` 各 `<node>` を `, ` でつないで `}`。`<nodes>` が無ければ `ReverseError("<named_metadata> 名前 without <nodes>")`（名前付きメタデータの値は必ず `!{...}`。仕様書 14.1 節）
    - `<metadata_def>`：`<name>` 以外の最初の子で右辺を作る。`<mdtuple>` なら `!{` 各 `<elem>` を `mdtuple_elem` で読んで `, ` でつないで `}`、`<value>` ならテキスト、それ以外は `md_specialized`。`storage` 属性があれば（`distinct`）右辺の前に付ける。右辺の子が無ければ `ReverseError("empty metadata definition …")`
- **呼び出し元**：`convert`
- **呼び出し先**：`md_specialized`、`mdtuple_elem`、`ReverseError`

```xml
<metadata_def>
  <name>!0</name>
  <mdtuple>
    <elem><type>i32</type><value>7</value></elem>
    <elem>!"Dwarf Version"</elem>
    <elem><type>i32</type><value>5</value></elem>
  </mdtuple>
</metadata_def>
```

```llvm
!0 = !{i32 7, !"Dwarf Version", i32 5}
```

（実行して確認した。）

### 4.11 コメント

コメントの扱いの全体は 2.4 節に記した。

#### `ctext(c) -> str`

- **役割**：置き換えのコメントノードから、退避した IR のコメントの文字列を返す
- **処理**：`_CTEXT[int(c.text)]`。入力の XML にもともとあった XML のコメントは `_comments_to_placeholders` が先に取り除くので、ここに来るコメントノードはすべて置き換えである
- **呼び出し元**：`cmt`、`comments_after`、`convert`、`lead_comments`、`trail_comments`
- **呼び出し先**：なし

#### `_comments_to_placeholders(root) -> None`

- **役割**：木の中のすべての `<comment>` 要素を置き換えのコメントノードにする（3.3 節）
- **処理**：
    1. `_CTEXT` を空にする
    2. 入力にある XML のコメントノード（`root.iter(etree.Comment)`）をすべて取り除く。親を持たないもの（ルートの外のもの）は飛ばす。取り除くノードの `tail`（後ろのテキスト）は、前の兄弟の `tail` か、前の兄弟が無ければ親の `text` に付け足し、XML のテキストを失わないようにする
    3. `root.iter("comment")` の一覧を先に作ってから順に処理する。各 `<comment>` の文字列（`line` 属性があれば ` 属性値 ;` を前に付けたもの）を `_CTEXT` に加え、その添字を内容とする `etree.Comment` を作り、元の要素の `tail`（後ろのテキスト）を写してから、親の中で元の要素と入れ替える
- **呼び出し元**：`convert`
- **呼び出し先**：なし

#### `lead_comments(node) -> list[str]`

- **役割**：要素の最初の子要素より前にある置き換えの文字列を返す。複数行の命令の途中のコメントだけの行にあたる（仕様書 3.1 節）
- **処理**：子を先頭から見て、コメントノードを集め、最初の要素で止まる
- **呼び出し元**：`block_lines`
- **呼び出し先**：`ctext`

#### `trail_comments(node) -> list[str]`

- **役割**：要素の最後の子要素より後にある置き換えの文字列を、元の順で返す。その要素の行の末尾のコメントにあたる（仕様書 3.1 節）。子要素を持たない要素（`<module_asm>`、`<header>`）では、すべての置き換えを返す
- **処理**：子を末尾から見て、コメントノードを集め、最初の要素で止まり、順を戻して返す
- **呼び出し元**：`block_lines`、`convert`
- **呼び出し先**：`ctext`

#### `comments_after(anchor) -> list[str]`

- **役割**：要素の直後の兄弟に続く置き換えの文字列を返す。`<label>`、`<metadata>`、`<Function_Attrs>` の直後のコメント（仕様書 3.1 節の表）を読むのに使う
- **処理**：`getnext()` で兄弟をたどり、コメントノードでなくなるまで集める
- **呼び出し元**：`block_lines`、`convert`
- **呼び出し先**：`ctext`

#### `close_cmts_nodes(anchor) -> list`

- **役割**：`comments_after` と同じ範囲の、置き換えのコメントノードそのものを返す
- **処理**：`convert` が `<define>` の子を見るとき、`}` の行のコメント（`<Function_Attrs>` の後）をコメントだけの行として二重に書かないよう、ノードの所属を調べるのに使う
- **呼び出し元**：`convert`
- **呼び出し先**：なし

#### `cmt(node, lines: list[str], indent: str = "") -> bool`

- **役割**：子の 1 つがコメントだけの行の置き換えであれば、`;文字列` の行を `lines` に加えて真を返す
- **処理**：コメントノードなら `字下げ;文字列` を加えて `True`。それ以外は、要素でない（処理命令など）なら `True`、要素なら `False` を返す。呼び出し元は真なら次の子に進む
- **呼び出し元**：`block_lines`、`convert`
- **呼び出し先**：`ctext`

#### `emit(lines: list[str], code: str, trailing: list[str], indent: str = "", lead: list[str] | None = None) -> None`

- **役割**：コードの行を、前のコメントだけの行と行の末尾のコメントとともに `lines` に加える
- **処理**：`lead` の各文字列を `字下げ;文字列` の行として加える。続けて、`trailing` があれば最初のものを `字下げコード ;文字列` とし、残りを `字下げ;文字列` の行として加える。無ければ `字下げコード` を加える
- **呼び出し元**：`block_lines`、`convert`
- **呼び出し先**：なし

### 4.12 モジュール

#### `convert(root) -> tuple[str, int]`

- **役割**：ルート要素 `<LLVM-IRML>` から `.ll` の全文を作り、要素レベルの `<unparsed>` の数とともに返す
- **処理**：2.1 節の段階で処理する。ルートの子ごとの処理は次のとおりである（2.3 節の表を参照）。
    - **置き換え**：`cmt` でコメントだけの行にする
    - **`<header>`**（仕様書 4 章）：`ModuleID` 属性があれば `; ModuleID = '値'` の行を書く。`source_filename` 属性があれば `source_filename = "値"` を、続けて `target_` で始まる属性を属性の順に `target 名前 = "値"` として作る。`trail_comments` で得た `<header>` の中のコメントを、` 属性名 ;` の前置きで行ごとに分け、`before_header` とともに `emit` で該当する行の後ろと前に付ける。どの行にも当たらなかったコメントは、header の行の後にコメントだけの行として書く。最後に空行を書く
    - **`<module_asms>`**（仕様書 15 章）：`<module_asm>` ごとに `module asm "テキスト"` を、`trail_comments` を付けて書く
    - **`<comdats>`**（仕様書 16 章）：`<comdat>` ごとに `名前 = comdat 種別` を書く
    - **`<ident_struct>`、`<ident_packed_struct>`**（仕様書 5 章）：`<opaque>` があれば `名前 = type opaque`、無ければ `<members>` の子を `core_type` で読み、`{ … }` か `<{ … }>`（メンバーが無ければ `{}` か `<{}>`）で `名前 = type 本体` を書く
    - **`<define>`**（仕様書 6.2 節）：空行を書き、`define ` と `signature(node, True)` と ` {` の行を、`<metadata>` の直後のコメントを末尾に付けて書く。続けて子を順に見る。`<metadata>` より前のコメントは書かずに捨てる。`<metadata>` より後のコメントは、ヘッダの行に付けた数だけ飛ばし、`<Function_Attrs>` の後のもの（`close_cmts_nodes` で判定）も飛ばし、残りを字下げ付きのコメントだけの行にする。`<block>` は `block_lines` の行を加え、`<uselistorders>` は子ごとに `uselistorder` の行を字下げ付きで書く。最後に `}` の行を `<Function_Attrs>` の後のコメントを付けて書き、空行を書く。`<Function_Attrs>` の `description` 属性は読まない
    - **`<globals>`、`<declarations>`、`<attribute_groups>`、`<metadata_defs>`、`<uselistorders>`**：子ごとにそれぞれ `global_line`、`declare ` と `signature(d, False)`、`attribute_group`、`metadata_line`、`uselistorder` で行を作り、`trail_comments` を付けて書く
    - **`<unparsed>`、`<summary>`**（仕様書 18.1 節、17 章）：`<line>` のテキストを、前後の空白も除かずにそのまま 1 行として書く
    - **それ以外**：`ReverseError("unknown top-level element …")`
    
    最後に `root.iter("unparsed")` のうち親がルートでないものを数える。
- **呼び出し元**：`main`
- **呼び出し先**：`_comments_to_placeholders`、`attribute_group`、`block_lines`、`close_cmts_nodes`、`cmt`、`comments_after`、`core_type`、`ctext`、`emit`、`global_line`、`metadata_line`、`signature`、`trail_comments`、`uselistorder`、`ReverseError`

header のコメントの例を示す。

```xml
<comment line="source_filename"> first</comment>
<comment line="target_datalayout"> about datalayout</comment>
<header source_filename="a.c" target_datalayout="e-m:e-i64:64-n8:16:32:64-S128">
  <comment line="source_filename"> comment A</comment>
  <comment line="target_datalayout"> comment B</comment>
</header>
```

```llvm
; first
source_filename = "a.c" ; comment A
; about datalayout
target datalayout = "e-m:e-i64:64-n8:16:32:64-S128" ; comment B

```

（実行して確認した。最後の空行は `<header>` の後の空行である。）

### 4.13 コマンドライン

引数の誤りは `argparse` が報告する：

```
$ python3 xml2llvmir.py
usage: xml2llvmir.py [-h] [-o OUTPUT] input
xml2llvmir.py: error: the following arguments are required: input
```

（終了コードは `argparse` の既定の 2。実行して確認した。）

#### `output_path(input_path, output, ext)`

- **役割**：書き出し先のパスを決める（1.2 節）。`llvmir2xml.py` の同名の関数と同じ規則
- **処理**：`-o -` か、`-o` 無しで入力が `-` なら `None`（標準出力）。`-o` があればそのまま。どちらでもなければ入力の拡張子を `ext`（`.ll`）に置き換えたパス。それが既に存在し入力と同じファイルなら `ValueError`
- **呼び出し元**：`main`

#### `main(argv=None) -> int`

- **役割**：コマンドラインの入口。終了コードを返す
- **処理**：
    1. `argparse.ArgumentParser` で `input` と `-o`/`--output` を解析する（1.2 節）。誤りがあれば `argparse` が終了コード 2 で終える
    2. 外側の `try` の中で、内側の `try` により `etree.parse(...)` で XML を読み（`args.input` が `-` なら `sys.stdin.buffer`、それ以外はパス）、ルート要素を `convert` に渡す。内側の `try` は `ReverseError`、`etree.XMLSyntaxError`、`IndexError`、`AttributeError`、`TypeError` を受け止め、`error: 理由` を標準エラーに書いて `EXIT_INPUT_ERROR`（1）を返す
    3. `output_path(args.input, args.output, ".ll")` が返すパスに UTF-8 で書く。`None`（`-o -`、または入力が `-` で `-o` 無し）なら標準出力に書く。既定のパスは入力の拡張子を `.ll` に置き換えたもので、それが入力そのものなら `ValueError`（4 の経路で終了コード 2）
    4. 2 と 3 の間に送出されたそれ以外の `Exception`（入力ファイルを開けない `OSError`、出力先を書けない `OSError`、上の 5 つ以外の内部の例外）は外側の `try` が受け止め、`error: 例外の型名: 理由` を標準エラーに書いて `EXIT_OTHER_ERROR`（2）を返す
    5. `<unparsed>` の数が 0 でなければ警告を標準エラーに書いて `EXIT_UNRESTORED`（3）を、0 なら `EXIT_OK`（0）を返す
- モジュールの最後の `raise SystemExit(main())` が、スクリプトとして実行されたときにこの値を終了コードにする
- **呼び出し元**：なし（スクリプトとして実行したとき）
- **呼び出し先**：`convert`

---

## 5. 未対応箇所と制限

本章には、コードを読んで確かめたこと、または実行して確かめたことだけを記す。

### 5.1 復元しないもの

- **要素レベルの `<unparsed>`**：中身を書かない（1.4 節）。`<define>` や `<global>` に直接書かれた属性、呼び出しの引数の後に直接書かれた関数属性（仕様書 6.3 節、10.7 節、11 章）などがこれにあたり、出力の IR から失われる。`@g = global i32 7, align 4 "key"="value"` は `@g = global i32 7, align 4` に、`call i32 @f(i32 %2) nounwind` は `call i32 @f(i32 %2)` になる（実行して確認した）。終了コードは 3 になる
- **`; Function Attrs:` のコメント**：`<Function_Attrs>` の `description` 属性を読まないので、このコメントの行を書かない（実行して確認した）。このコメントは IR の意味に関わらない（仕様書 6.1 節）
- **元の空行**：XML に残らないため戻さない。空行は 2.6 節の規則で書く
- **`<define>` の中の `<metadata>` より前のコメント**：書かずに捨てる。`llvmir2xml.py` がこの位置に `<comment>` を置くことがあるかは確認していない
- **命令の要素の子要素の間にあるコメント**：`lead_comments` は最初の子要素より前、`trail_comments` は最後の子要素より後だけを読むので、その間にある置き換えは書かれない。仕様書 3.1 節の配置では、命令の中のコメントはこの 2 か所にしか置かれない

### 5.2 形を変えて復元するもの

以下は、意味は同じだが、元の `.ll` とテキストが異なりうるものである。

- **複数行の命令**：`switch` の表、`landingpad` の句、`invoke` の `to label …` を 1 行に書く。`switch i32 %3, label %4 [i32 0, label %4]` のように case の間は空白 1 つになる（実行して確認した）
- **複数行の命令の中のコメント**：途中のコメントだけの行は命令の行の前に移る。各行の末尾のコメントは、最初のものが 1 行にした命令の末尾に、残りがその次の行からのコメントだけの行になる（2.4 節）
- **`define` のヘッダと最初のブロックの間のコメントだけの行**：XML で区別できないので、ヘッダの行の末尾のコメントとして扱う（2.4 節）。ヘッダの行の末尾のコメントが無い場合は、最初のコメントだけの行がヘッダの行の末尾に付く。`define void @f() {` の次の行の `; only line` は `define void @f() { ; only line` になる（実行して確認した）
- **空白と字下げ**：ラベルの行の末尾のコメントの前の空白は 1 つになる（`entry:                 ; a label note` は `entry: ; a label note`）。関数内のコメントだけの行には空白 2 つの字下げが付く（`}` の直前のコメントだけの行も同じ）。いずれも実行して確認した
- **header の行の順序**：`source_filename` の行、`target_` で始まる属性の行の順で、`target` の行どうしは XML の属性の順に書く
- **修飾と後置の項目の順序**：関数の修飾も、グローバル変数の後置の項目も、XML の順に書く。`TRAIL_MODIFIERS` の順や、仕様書 11 章の `printGlobal` の順に並べ替えはしない。`llvmir2xml.py` の出力は IR の順を保つ（仕様書 6.3 節）ので、元の IR が正しい順で書かれていれば、出力も正しい順になる。実際に、`personality` を `align` より前に書いた `.ll` を往復させると、同じ順のまま出力され、`llvm-as` が元と同じ誤りを報告した（実行して確認した）
- **属性グループの中の `dereferenceable`**：`dereferenceable(N)`、`dereferenceable_or_null(N)` の形で書く。仕様書 13 章は IR出力処理が属性グループの中で `dereferenceable=N` と書くとしている。ただし `llvm-as` 18.1.3 は、属性グループの中の `dereferenceable=8` も（`expected '('`）、`dereferenceable(8)` も（`this attribute does not apply to functions`）誤りとする（実行して確認した）。したがって、`llvm-as` が受け付ける入力から作った XML では、この違いは結果に影響しない
- **文字列**：エスケープ（`\00` など）は XML に書かれたとおりに書く。仕様書 18.6 節で `llvmir2xml.py` が書き換えた形（引用符の付け外しなど）は、書き換えた後の形で出る

### 5.3 XML の検査

逆変換器は、入力が LLVM-IRML の規則に合っているかを検査しない。スキーマ（仕様書 22 章）による検査も行わない。規則に合わない XML に対しては、エラーにならずに誤った IR を出すことがある。

- `<global>` や `<define>` の中の知らない要素は、修飾や関数属性として書かれる。`<global>` に `<bogus/>` を置くと `@g = bogus global i32` になり、終了コードは 0 だった（実行して確認した）
- `initializer` は、名前の無い構造体のメンバーの一部にだけ値が無い場合、エラーにせず初期化子を省く（4.3 節）

### 5.4 エラー処理

- 終了コード 1 と 2 の境目は、例外の型で決まる（1.3 節）。`IndexError`、`AttributeError`、`TypeError` は、想定しない形の XML によるものとして 1 になる。ただし、これらは逆変換器自身の誤りでも送出されうる例外であり、1 になったときに原因が入力と逆変換器のどちらにあるかは、終了コードからは区別できない。反対に、想定しない形の XML が上の 5 つ以外の例外（`KeyError`、`ValueError` など）を引き起こした場合は 2 になる。そのような XML が実際にあるかは確認していない
- `tests/roundtrip.py` は、逆変換の終了コードが 1 か 2 の場合と、出力ファイルが作られなかった場合を、逆変換のエラー（`rev-error`）として扱う（`roundtrip.py` のコードで確認した）。終了コード 3 の場合は、出力された `.ll` をそのまま比べる
- 入力の XML に XML のコメント（`<!-- … -->`）があっても、黙って取り除いて変換する。ルート直下と `<globals>` の中に XML のコメントを置き、`<comment>` も持つ XML を変換すると、XML のコメントは出力に現れず、`<comment>` は IR のコメントとして書かれ、終了コードは 0 だった（実行して確認した）

### 5.5 その他

- **退避領域**：`_CTEXT` はモジュールのグローバル変数であり、`convert` を呼ぶたびに空にされる。このため、1 つのプロセスの中で 2 つの `convert` を同時に（スレッドなどで）実行すると、互いの退避領域を壊す。コマンドラインから 1 回だけ実行する使い方では問題にならない
- **入力の木の変更**：`convert` は受け取った木を書き換える（`<comment>` の置き換え、`<header>` の前のコメントの削除）。同じ木を 2 回 `convert` に渡すと、2 回目は 1 回目に作った置き換えを、入力にあった XML のコメントとみなして取り除くので、IR のコメントがすべて失われた出力になる。エラーにも警告にもならない（Python から `convert` を直接 2 回呼んで確認した。`<summary>` の `<line>` のコメント行だけが残った）。ライブラリとして使う場合は、呼ぶたびに XML を読み直す必要がある
