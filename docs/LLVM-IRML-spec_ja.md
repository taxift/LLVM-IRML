# LLVM-IRML 仕様書

- 版: 18.1_irml4
- 対象LLVM: 18.1
- XMLバージョン: 1.0

## 目次

- [1. 概要](#1-概要)
    - [1.1 対象とする LLVM の版と変換を保証する範囲](#11-対象とする-llvm-の版と変換を保証する範囲)
    - [1.2 記述の確認状態](#12-記述の確認状態)
    - [1.3 参照資料](#13-参照資料)
- [2. 変換の原則](#2-変換の原則)
    - [2.1 opcode は要素名である](#21-opcode-は要素名である)
    - [2.2 値は子要素で表す](#22-値は子要素で表す)
    - [2.3 値を持たないキーワードは空要素である](#23-値を持たないキーワードは空要素である)
    - [2.4 `<type>` は opcode 直後の型である](#24-type-は-opcode-直後の型である)
    - [2.5 要素の順序は IR の行内の出現順である](#25-要素の順序は-ir-の行内の出現順である)
    - [2.6 変換は可逆である](#26-変換は可逆である)
- [3. XML の構造](#3-xml-の構造)
    - [3.1 IR のコメント](#31-ir-のコメント)
    - [3.2 要素の内容](#32-要素の内容)
- [4. `<header>`](#4-header)
- [5. 型定義](#5-型定義)
    - [5.1 構造体](#51-構造体)
    - [5.2 パック構造体](#52-パック構造体)
    - [5.3 不透明型](#53-不透明型)
    - [5.4 構造体でない型定義](#54-構造体でない型定義)
    - [5.5 型名の参照](#55-型名の参照)
- [6. 関数](#6-関数)
    - [6.1 `<Function_Attrs>`](#61-function_attrs)
    - [6.2 `<define>`](#62-define)
    - [6.3 修飾](#63-修飾)
    - [6.4 `<args>` と `<arg>`](#64-args-と-arg)
    - [6.5 `<uselistorders>`](#65-uselistorders)
- [7. 型の記述](#7-型の記述)
    - [7.1 コア型の決定](#71-コア型の決定)
    - [7.2 配列](#72-配列)
    - [7.3 スカラ](#73-スカラ)
    - [7.4 ベクトル](#74-ベクトル)
    - [7.5 構造体](#75-構造体)
    - [7.6 初期化子の配置](#76-初期化子の配置)
    - [7.7 適用箇所](#77-適用箇所)
    - [7.8 変換例](#78-変換例)
    - [7.9 要約表](#79-要約表)
    - [7.10 `<type>` などの型の位置](#710-type-などの型の位置)
- [8. 基本ブロック](#8-基本ブロック)
- [9. 命令の共通構造](#9-命令の共通構造)
    - [9.1 `<output>`](#91-output)
    - [9.2 `<flag>` とその他のフラグ](#92-flag-とその他のフラグ)
    - [9.3 `<attrs>`](#93-attrs)
    - [9.4 `<metadata>`](#94-metadata)
    - [9.5 値の記述](#95-値の記述)
- [10. 命令ごとの定義](#10-命令ごとの定義)
    - [10.1 二項演算](#101-二項演算)
    - [10.2 キャスト](#102-キャスト)
    - [10.3 `alloca`](#103-alloca)
    - [10.4 `load`](#104-load)
    - [10.5 `store`](#105-store)
    - [10.6 `getelementptr`](#106-getelementptr)
    - [10.7 `call` / `invoke` / `callbr`](#107-call--invoke--callbr)
    - [10.8 終端命令](#108-終端命令)
    - [10.9 比較](#109-比較)
    - [10.10 `phi`](#1010-phi)
    - [10.11 `select`](#1011-select)
    - [10.12 集約操作](#1012-集約操作)
    - [10.13 アトミック操作](#1013-アトミック操作)
    - [10.14 例外処理](#1014-例外処理)
    - [10.15 汎用の形（`freeze`・`resume`・未定義の命令）](#1015-汎用の形freezeresume未定義の命令)
    - [10.16 デバッグレコード](#1016-デバッグレコード)
    - [10.17 `va_arg`](#1017-va_arg)
- [11. `<globals>`](#11-globals)
    - [11.1 `<value_info>`](#111-value_info)
- [12. `<declarations>`](#12-declarations)
- [13. 属性グループ](#13-属性グループ)
- [14. メタデータ](#14-メタデータ)
    - [14.1 `<named_metadata>`](#141-named_metadata)
    - [14.2 `<metadata_def>`](#142-metadata_def)
- [15. `<module_asms>`](#15-module_asms)
- [16. `<comdats>`](#16-comdats)
- [17. モジュールのサマリー](#17-モジュールのサマリー)
- [18. 保証範囲外の入力の扱い](#18-保証範囲外の入力の扱い)
    - [18.1 モジュールレベル](#181-モジュールレベル)
    - [18.2 要素レベル](#182-要素レベル)
    - [18.3 判定方法](#183-判定方法)
    - [18.4 `<unparsed>` の報告](#184-unparsed-の報告)
    - [18.5 エラーによる中止](#185-エラーによる中止)
    - [18.6 LLVM 18.1 の IR出力処理が出力しない書き方](#186-llvm-181-の-ir出力処理が出力しない書き方)
- [19. 要素名の生成規則](#19-要素名の生成規則)
- [20. 完全な例](#20-完全な例)
- [21. XPath による問い合わせ例](#21-xpath-による問い合わせ例)
- [22. XML スキーマ](#22-xml-スキーマ)
    - [22.1 Schematron による検査](#221-schematron-による検査)
- [23. 制限事項](#23-制限事項)

## 1. 概要

LLVM-IRML は、LLVM のテキスト形式 IR（`.ll`）を XML形式で表現するための中間言語である。IR の 1 行 1 行を、命令の意味に沿った要素の木に変換する。XML の版は XML 1.0、文字符号化は UTF-8 とする。

用途として想定するのは、XPath / XSLT による IR の問い合わせと変換である。したがって次の 2 点を特徴とする。

- 命令の種類が要素名として直接現れる
- オペランドが属性ではなく子要素として現れる

本仕様では、LLVM のテキスト形式 IR から LLVM-IRML（XML形式）を作ることを**変換**、LLVM-IRML から LLVM のテキスト形式 IR を作ることを**逆変換**と呼び、変換を行うプログラムを**変換器**、逆変換を行うプログラムを**逆変換器**と呼ぶ。本仕様が定めるのは、変換の結果である LLVM-IRML の構造（2 章から 17 章、19 章、22 章）と、変換・逆変換が満たすべき性質、すなわち変換を保証する IR の範囲（1.1 節）、保証範囲外の入力の扱い（18 章）、可逆性（1.1 節、2.6 節）である。変換器・逆変換器の実装（プログラムの構成、使い方、報告の形式、終了コード）は本仕様では定めず、実装側で定義するものとする。

本仕様の版は `18.1_irml1` の形で表す。前半の `18.1` は、本仕様が対象とする LLVM の版である。後半の `irml` に続く数字は、同じ LLVM の版を対象とする本仕様の中での版の番号で、1 から始まり、版を改めるたびに 1 ずつ増やす。対象とする LLVM の版を変えた場合は、前半をその LLVM の版にし、番号を 1 に戻す。

### 1.1 対象とする LLVM の版と変換を保証する範囲

本仕様は **LLVM 18.1**（2024 年 3 月にリリースされた 18.1.x 系列［公式資料で確認済み：LLVM Discourse の LLVM 18.1.0 リリース告知］）が出力するテキスト形式 IR を対象とする。本文で LLVM の構文と言うときは、特に断りのない限り LLVM 18.1 の構文を指す。また、LLVM 18.1 について述べるときは、仕様にあたる文書（LangRef など）と実装（ソース）を書き分ける。仕様は「LLVM 18.1.3 の LangRef」のように文書名で、実装は「LLVM 18.1 の IRパーサ」（`.ll` を読む処理。`llvm/lib/AsmParser/LLLexer.cpp` と `LLParser.cpp`）、「LLVM 18.1 の IR出力処理」（`.ll` を書く処理。`llvm/lib/IR/AsmWriter.cpp`）のように処理の名前で書く。Clang については、Clang であることを明記する。

本仕様が変換を保証するのは、LLVM 18.1 の IR出力処理が出力する形の IR である。すなわち、`llvm-as` と `llvm-dis` に通した `.ll`、および Clang 18.1 が `-S -emit-llvm` で出力する `.ll` である。この形の入力は、すべての要素に変換され、`<unparsed>` を出さない（18 章、22.1 節）。実装では、IR出力処理が出力しない書き方（複数の行に分かれた文、字句の間の空白の違いなど）も、できる限り変換するのが望ましい。本仕様は、その書き方の扱いを、実装の参考として 18.6 節に記載する。変換できない部分は `<unparsed>` として残すか、誤った入力としてエラーにする（18.1 節、18.2 節、18.5 節）。`<unparsed>` の扱いは 18.4 節のとおりである。

変換は可逆である（2.6 節）。本仕様が可逆性を定めるのは、LLVM 18.1 の `llvm-as` が受け付ける IR のうち、IR出力処理が出力する形の IR である。実装では、18.6 節で変換すると定めた形も可逆であることが望ましい。可逆とは、XML から戻した IR と元の IR を、それぞれ `llvm-as` と `llvm-dis` に通した結果が一致することをいう。LLVM 18.1 の `llvm-as` が受け付けない IR、18.6 節で `<unparsed>` として報告すると定めた形（古い書き方など）、および下の準備としての定義の構文（LLVM 18.1 の IR出力処理が出力しないことを、表に記した根拠で確認したもの）は、可逆性の対象外である。

ここで言う「IR出力処理が出力する形」とは構文の形のことであり、LLVM 18.1 より後の版の命令や語が、この構文の形からはみ出さずに現れる `.ll` も含む。そうした命令や語は、既存の要素に当てはめた形に変換されるか、少なくとも `<unparsed>` として残る。既存の要素のテキストに入り込む形になった場合は、区切り文字の検査（3.2 節）が行われ、違反があれば XML を出さずに止まる（18.5 節）。

ただし、LLVM 18.1 より後の版で導入された構文のうちいくつかは、新しい版で出力された IR が入力された場合に備えて、**準備として**定義している。準備としての定義は、18.6 節と同じく、実装の参考として本仕様に記載するものである。これらは LLVM 18.1 が出力する IR には現れないため、LLVM 18.1 の IR を変換する限り出力には影響しない。準備としての定義は次のとおりである。

| 構文 | 定義している節 | LLVM 18.1 の範囲外と判断した根拠 |
|---|---|---|
| 呼び出し規約 `preserve_nonecc` | 6.3 節 | ［18.1 ソース確認済み：`LLLexer.cpp` のキーワードにも `AsmWriter.cpp` の出力にも無い］。導入は LLVM 19 である［公式資料で確認済み：GitHub の `llvm/llvm-project` の `llvm/lib/AsmParser/LLLexer.cpp`。LLVM 18.1 系の最終版のタグ `llvmorg-18.1.8` には `preserve_nonecc` のキーワードが無く、`llvmorg-19.1.0` にある］ |
| `getelementptr` の `nuw` / `nusw` | 9.2 節 | ［18.1 ソース確認済み：`parseGetElementPtr` が受け付けるフラグは `inbounds` のみ］。導入は LLVM 19 である［公式資料で確認済み：LLVM 19.1.0 リリースノート］ |
| `trunc` の `nuw` / `nsw` | 9.2 節 | ［18.1 ソース確認済み：命令の `nuw` / `nsw` を受け付けるのは `add` `sub` `mul` `shl` のみで、`trunc` はフラグを読まずにキャストとして解析される］。導入は LLVM 19 である［公式資料で確認済み：GitHub の `llvm/llvm-project` の `llvm/test/Assembler/flags.ll`。タグ `llvmorg-18.1.8` には `trunc` の行が無く、`llvmorg-19.1.0` には `trunc nuw` `trunc nsw` を読み書きするテストがある］ |
| `icmp` の `samesign` | 9.2 節 | ［18.1 ソース確認済み：IRパーサと IR出力処理のソースファイルのいずれにも `samesign` が現れない］。導入は LLVM 20 である［公式資料で確認済み：GitHub の `llvm/llvm-project` の `llvm/lib/AsmParser/LLLexer.cpp`。タグ `llvmorg-19.1.0` と `llvmorg-19.1.7` には `samesign` のキーワードが無く、`llvmorg-20.1.0` にある］ |
| 定数 `splat (...)` | 9.5 節 | ［18.1 ソース確認済み：`LLParser.cpp` は受け付けるが、`AsmWriter.cpp` に出力する処理が無い］。LLVM 18.1 の IRパーサは読み込めるが、IR出力処理は出力しない。LLVM 18.1.3 の LangRef には記載がある［公式資料で確認済み：LLVM 18.1.3 LangRef（Vector constants の「the preferred syntax is `splat (<Ty> Val)`」）］。IRパーサへの導入は LLVM 18 の分岐より前（2023 年 12 月のコミット 9c6693f。IRパーサと LangRef だけの変更で、IR出力処理は変更していない）で、IR出力処理が出力するのは LLVM 19 からである［公式資料で確認済み：GitHub の `llvm/llvm-project` のプルリクエスト #74620 と、タグ `llvmorg-19.1.0` の `AsmWriter.cpp`。`llvmorg-19.1.0` の `WriteConstantInternal` にはベクトル型の `ConstantInt`・`ConstantFP` を `splat (` の形で出力する処理があり、`llvmorg-18.1.3` には無い］ |
| `ptrtoaddr` 命令 | 10.2 節 | ［18.1 ソース確認済み：IRパーサと IR出力処理のソースファイルのいずれにも現れない］。導入は LLVM 22 である［公式資料で確認済み：LLVM 22.1.0 リリースノート］ |
| デバッグレコード `#dbg_*` | 10.16 節 | ［18.1 ソース確認済み：IRパーサと IR出力処理のソースファイルにデバッグレコードの解析・出力の処理が無い］。10.16 節も参照 |

`splat` は LLVM 18.1 の IRパーサが受け付けるが IR出力処理が出力しないため、本節の基準（IR出力処理が出力する形）により準備としての定義に含める。

### 1.2 記述の確認状態

本仕様のうち、LLVM の構文・挙動・用語・版について述べた記述には、確認の状態を次の参照表記で示す。

| 参照表記 | 意味 |
|---|---|
| ［公式資料で確認済み：資料名］ | LLVM プロジェクトが公開している資料で確認した。`LLVM 18.1.3` の文書（LangRef、Exception Handling in LLVM、Source Level Debugging）は、`llvm/docs/` の `.rst` ファイル（タグ `llvmorg-18.1.3`）の該当箇所で確認した |
| ［18.1 ソース確認済み］ | LLVM 18.1.3 のソース（`clang/` 以下の Clang のソースを含む）で確認した。主に IRパーサの `llvm/lib/AsmParser/LLLexer.cpp` と `llvm/lib/AsmParser/LLParser.cpp`、IR出力処理の `llvm/lib/IR/AsmWriter.cpp` の 3 つのソースファイルを用い、それ以外のファイルを用いた場合は参照表記の中にファイル名を記す |
| ［Clang 18.1.3 で確認済み］ | 作業環境の Ubuntu パッケージの `clang` / `llvm-as` / `llvm-dis`（版 `1:18.1.3-1ubuntu1`）を実際に実行して確認した |

版を LLVM 18.1.3 と記した［公式資料で確認済み］と、［18.1 ソース確認済み］に用いた文書とソースファイルは、LLVM 18.1.3（タグ `llvmorg-18.1.3`）のものである。それ以外の版の資料を用いた記述では、参照表記の中にその版を記している。参照した資料の一覧は 1.3 節に示す。

LLVM 18.1.8（タグ `llvmorg-18.1.8`）は LLVM 18.1 系の最終版である。`llvm/docs/LangRef.rst` の LLVM 18.1.3 と LLVM 18.1.8 の違いは、インラインアセンブリの文字列で使う SPARC 向けの修飾子 `L` `H` の説明 2 行が LLVM 18.1.8 で加わっていることだけで、`.ll` の構文に関わる違いは無い。`llvm/docs/ExceptionHandling.rst` と `llvm/docs/SourceLevelDebugging.rst` は、LLVM 18.1.3 と LLVM 18.1.8 とでバイト単位で同一である（SHA-256 が一致）。IR の主な処理のソースファイル、すなわち IRパーサの `llvm/lib/AsmParser/LLLexer.cpp` と `llvm/lib/AsmParser/LLParser.cpp`、IR出力処理の `llvm/lib/IR/AsmWriter.cpp` は、LLVM 18.1.3 と LLVM 18.1.8 とでバイト単位で同一である（両方の版のファイルの SHA-256 が一致）。したがって、本仕様の［18.1 ソース確認済み］の記述は LLVM 18.1.8 にもそのまま当てはまる。作業環境のツールは Ubuntu 24.04（noble）のパッケージ（版 `1:18.1.3-1ubuntu1`）である。この版は Debian 系の規則に従い、`1:` がエポック、`18.1.3` が公式の版、`-1` が Debian でのパッケージの 1 回目の改訂、`ubuntu1` が Ubuntu が Debian 版に加えた 1 回目の変更を表す。したがって公式の LLVM 18.1.3 との差分は、「公式の LLVM 18.1.3 → Debian の `1:18.1.3-1`」と「Debian 版 → Ubuntu の `ubuntu1`」の 2 段階からなる。

- **Ubuntu の `ubuntu1` の変更**：Ubuntu 24.04 のパッケージの changelog によれば、mold を無効にして gold プラグインがビルドされるようにしたこと（LP: #2064187）と、`llvm-18-linker-tools` に gold が常に含まれるよう同梱物を明示したことの 2 点である。パッケージの構成の修正であり、コンパイラの挙動や IR の形式には関係しないため、本仕様に影響しない。
- **Debian の `-1` の変更**：Debian のパッケージは公式のソースに `debian/patches/` のパッチ群を当ててビルドされる。Ubuntu のパッケージのリポジトリ（1.3 節）のタグ `import/1%18.1.3-1ubuntu1`（パッチを当てる前）と `applied/1%18.1.3-1ubuntu1`（すべてのパッチを当てた後）で、作業環境と同じ版 `1:18.1.3-1ubuntu1` を確認した。
  - パッチを当てる前の `llvm/` と `clang/` は、公式の `llvmorg-18.1.3` と全ファイルが同一である。違いは、公式にある `clang/www`（ウェブサイト用の文書）が無いことだけである。
  - `debian/patches/series` のパッチは 86 個である。これらを当てても、次の部分は 1 バイトも変わらない：`llvm/lib/AsmParser` と `llvm/include/llvm/AsmParser`（`LLLexer.cpp`・`LLParser.cpp` を含む）、`llvm/lib/IR` と `llvm/include/llvm/IR`（`AsmWriter.cpp` を含む）、`llvm/lib/Bitcode`、`llvm/lib/IRReader`、`llvm/lib/IRPrinter`、`clang/lib/CodeGen` と `clang/include/clang/CodeGen`。
  - 生成される IR の中身に影響しうるパッチは、32 ビット x86 の既定 CPU を `pentium4` から `i686` にするもの（`clang-baseline-fix-i386.patch`）、`pentium4` の機能から SSE2 を除くもの（`disable-sse2-old-x86.diff`）、ARM の EABI の既定の浮動小数点 ABI を softfp から soft にするもの（`26-set-correct-float-abi.diff`）、MIPS 向けのもの（`mips/mips-force-nomadd4.patch` ほか）、`strlcpy`/`strlcat` を組み込み関数として扱わないもの（`23-strlcpy_strlcat_warning_removed.diff`）である。いずれも特定のターゲットで付く属性の値（`"target-cpu"` など）や呼び出しの扱いを変えるだけで、`.ll` の構文は変えない。64 ビット x86 の既定 CPU は公式でも `x86-64` であり、本仕様の記述には関係しない。
  - 残りのパッチは、Python スクリプトの `#!` の行、ビルドの設定、ドライバのパス（Linux と WebAssembly）などの変更である。

  したがって、`.ll` の構文を扱う部分と Clang の IR 生成の部分は公式の LLVM 18.1.3 のソース（Clang を含む）と同一であり、Debian の変更は本仕様に影響しない。

なお、本仕様で［Clang 18.1.3 で確認済み］とした事項は、いずれも同じ版の公式のソース（［18.1 ソース確認済み］）から予想される動作と一致しており、作業環境のツールが公式の LLVM 18.1.3 と異なる動作をした例は見つかっていない。

本仕様に掲載した IR の記述例は、`llvm-as` 18.1.3 で検証している。命令 1 行などの断片は、関数の枠や値の宣言などの周囲を補って検証した。ただし次の例は、意図的に誤った入力か LLVM 18.1 に無い構文であり、`llvm-as` を通らない：6.3 節の未知の語 `newcc_2030`、18.1 節の `=` の無い `source_filename` の行、9.2 節の `getelementptr inbounds nuw`、10.16 節のデバッグレコード、14.2 節の `!2 = !"..."`。

### 1.3 参照資料

本仕様の記述の確認に用いた資料を示す。各資料を用いた箇所は、本文の参照表記（1.2 節）に記している。

**LLVM の文書（GitHub の `llvm/llvm-project`、タグ `llvmorg-18.1.3` の `llvm/docs/`）**

| ファイル | 資料名 |
|---|---|
| `llvm/docs/LangRef.rst` | LLVM Language Reference Manual |
| `llvm/docs/ExceptionHandling.rst` | Exception Handling in LLVM |
| `llvm/docs/SourceLevelDebugging.rst` | Source Level Debugging with LLVM |
| `llvm/docs/Passes.rst` | LLVM's Analysis and Transform Passes（`verify` の項、18.5 節） |

**LLVM のソース（GitHub の `llvm/llvm-project`、タグ `llvmorg-18.1.3`。Clang のソースを含む）**

| ファイル | 用途 |
|---|---|
| `llvm/lib/AsmParser/LLLexer.cpp` | `.ll` の字句解析（［18.1 ソース確認済み］の主な対象） |
| `llvm/lib/AsmParser/LLParser.cpp` | `.ll` の構文解析（同上） |
| `llvm/lib/IR/AsmWriter.cpp` | `.ll` の出力（同上） |
| `llvm/include/llvm/IR/Attributes.td` | 属性名の一覧（6.3 節） |
| `llvm/lib/IR/Attributes.cpp` | 属性の文字列化（13 章） |
| `llvm/include/llvm/IR/CallingConv.h` | 呼び出し規約の番号（6.3 節） |
| `llvm/include/llvm/IR/Metadata.h` | メタデータの `StorageType`（14.2 節） |
| `llvm/tools/llvm-dis/llvm-dis.cpp` ほか | `-preserve-ll-uselistorder`（6.5 節） |
| `llvm/lib/IR/Verifier.cpp`、`llvm/tools/llvm-as/llvm-as.cpp` | `llvm-as` が行う IR の検証（18.5 節） |
| `clang/lib/CodeGen/CodeGenTypes.cpp`、`clang/lib/AST/Type.cpp` | Clang の型名の付け方（5 章） |
| `clang/include/clang/Driver/Options.td`、`clang/lib/Driver/ToolChains/Clang.cpp`、`clang/lib/CodeGen/BackendUtil.cpp` | Clang の `-emit-llvm-uselists`（6.5 節）、LTO のサマリーの出力（17 章） |
| `clang/lib/CodeGen/CGOpenMPRuntime.cpp`、`clang/lib/CodeGen/CGCall.cpp` | Clang が付ける文字列属性のキー（13 章） |

**版の比較に用いた資料（タグ `llvmorg-18.1.8`）**

上記のうち `LangRef.rst`、`ExceptionHandling.rst`、`SourceLevelDebugging.rst`、`LLLexer.cpp`、`LLParser.cpp`、`AsmWriter.cpp` の LLVM 18.1.8 の版。LLVM 18.1.3 との比較の結果は 1.2 節に記す。

**LLVM 18.1.3 以外の版や時期の資料**

| 資料 | 版・時期 | 用いた箇所 |
|---|---|---|
| LLVM Discourse の LLVM 18.1.0 リリース告知 | 18.1.0 | 1.1 節 |
| LLVM 19.1.0 リリースノート | 19.1.0 | 1.1 節 |
| LLVM 22.1.0 リリースノート | 22.1.0 | 1.1 節 |
| GitHub の `llvm/llvm-project` の `llvm/lib/AsmParser/LLLexer.cpp` | タグ `llvmorg-18.1.8`・`llvmorg-19.1.0`・`llvmorg-19.1.7`・`llvmorg-20.1.0` | 1.1 節（導入版の確認） |
| GitHub の `llvm/llvm-project` の `llvm/test/Assembler/flags.ll` | タグ `llvmorg-18.1.8`・`llvmorg-19.1.0` | 1.1 節（導入版の確認） |
| GitHub の `llvm/llvm-project` の `llvm/lib/IR/AsmWriter.cpp`（`WriteOptimizationInfo`）、`llvm/lib/IR/Operator.cpp`（`FastMathFlags::print`） | タグ `llvmorg-19.1.0`・`llvmorg-20.1.0` | 9.2 節（準備としての定義のフラグの出力順） |
| GitHub の `llvm/llvm-project` の `llvm/include/llvm/IR/GEPNoWrapFlags.h` | タグ `llvmorg-20.1.0` | 9.2 節（`inbounds` が `nusw` を含むこと） |
| LLVM 20.1.0 のドキュメント「Debug info migration: From intrinsics to records」 | 20.1.0 | 10.16 節 |
| LLVM Project Blog「LLVM 3.0 Type System Rewrite」 | 2011 年 11 月 | 5.4 節 |

**作業環境のツールとパッケージ**

| 資料 | 版 | 用途 |
|---|---|---|
| Ubuntu 24.04（noble）の `clang` / `llvm-as` / `llvm-dis` | `1:18.1.3-1ubuntu1` | ［Clang 18.1.3 で確認済み］の実行 |
| 同パッケージの changelog（`/usr/share/doc/llvm-18/changelog.Debian.gz`） | `1:18.1.3-1ubuntu1` | Ubuntu と Debian での変更の確認（1.2 節） |
| Ubuntu のパッケージのリポジトリ（`https://git.launchpad.net/ubuntu/+source/llvm-toolchain-18`）のタグ `import/1%18.1.3-1ubuntu1` と `applied/1%18.1.3-1ubuntu1` | `1:18.1.3-1ubuntu1` | Debian のパッチ（`debian/patches/`）の内容と、公式のソースとの比較（1.2 節） |

**Clang と LLVM の関係**

Clang の実装は LLVM プロジェクトの公式のソースの一部である。Clang のソースは `llvm/llvm-project` の `clang/` ディレクトリにあり、`llvm/` と同じタグで管理される（タグ `llvmorg-18.1.3` のソース一式に `clang/` が含まれ、`clang/lib/CodeGen/CodeGenTypes.cpp` もその中にあることを確認した）。作業環境の Ubuntu のパッケージでも、`clang-18`、`llvm-18`（`llvm-as` と `llvm-dis` を含む）、`libllvm18` は同じソースパッケージ `llvm-toolchain-18`（版 `1:18.1.3-1ubuntu1`）から作られている（`dpkg -s` と `dpkg -S` で確認）。

Clang が出力する `.ll` は、LLVM のライブラリの IR出力処理で書かれる。作業環境の `clang` と `llvm-as` はどちらも同じ共有ライブラリ `libLLVM.so.18.1` を使い（`ldd` で確認）、このライブラリが IR出力処理（`llvm::Module::print`、`AsmWriter.cpp`）と IRパーサ（`llvm::LLParser`、`LLParser.cpp`）を持つ。Clang の `libclang-cpp.so.18.1` は、`.ll` の出力に `libLLVM.so.18.1` の `llvm::PrintModulePass` を使う（`nm` で確認）。したがって［18.1 ソース確認済み］とした出力の書式は、Clang 18.1.3 が出力する `.ll` にもそのまま当てはまる。

Clang の動作についての記述は、上記の Clang のソース（タグ `llvmorg-18.1.3` の `clang/` 以下）と、作業環境のツールを実行した結果を根拠としている。Clang の文書（`clang/docs/`）は本仕様の記述の根拠に用いていない。本仕様の Clang についての記述は、いずれも Clang がどのような `.ll` を出力するか（どのオプションで何が出力されるか）であり、上記のソースと実行結果で確認できた。

---

## 2. 変換の原則

以下の原則は、本仕様に明示のない箇所の解釈規則としても用いる。

### 2.1 opcode は要素名である

命令の opcode をそのまま要素名とする。`add` 命令は `<add>`、`getelementptr` 命令は `<getelementptr>` となる。

### 2.2 値は子要素で表す

XML の属性は次の箇所でのみ用いる。それ以外の情報は全て要素の子要素、またはテキスト内容として表す。

| 要素 | 属性 | 節 |
|---|---|---|
| `<header>` | `ModuleID` など | 4 章 |
| `<Function_Attrs>` | `description` | 6.1 節 |
| `<len>` | `type` `dynamic` `vscale` | 7.2 節、7.4 節 |
| `<metadata_def>` | `storage` | 14.2 節 |
| `<comment>` | `line` | 3.1 節 |

### 2.3 値を持たないキーワードは空要素である

`noundef`、`nsw`、`dso_local`、`inbounds`、`seq_cst` のように IR 上で値を伴わないキーワードは［公式資料で確認済み：LLVM 18.1.3 LangRef（`noundef` は引数と戻り値に付く属性）］［18.1 ソース確認済み：`nsw` `dso_local` `inbounds` `seq_cst` は `LLLexer.cpp` のキーワード］、同名の空要素として表す。

### 2.4 `<type>` は opcode 直後の型である

`<type>` には、IR 上で opcode の直後に書かれている型トークンを入れる。スカラ型は文字列のまま入れ、配列・ベクトル・構造体は本仕様で定義するコア型要素（7 章）を `<type>` の中に置く（詳しくは 7.10 節）。この規則は、表の後に述べる例外を除き、どの命令にも同じように当てはまる。次の表に例を示す。表の IR の書き方の根拠は、`ret` が［公式資料で確認済み：LLVM 18.1.3 LangRef（`ret void` `ret i64 %8` の記述例）］、キャスト・比較・`call` が［18.1 ソース確認済み］である。

| IR | `<type>` の内容 |
|---|---|
| `sext i32 %a to i64` | `i32`（変換元の型。変換先は `<to>`） |
| `icmp slt i32 %a, %b` | `i32`（オペランドの型） |
| `call void @f()` | `void`（戻り値型） |
| `ret void` | `void` |

```xml
<!-- %r = sext i32 %a to i64 -->
<sext>
  <output>%r</output>
  <type>i32</type>
  <input>%a</input>
  <to>
    <type>i64</type>
  </to>
  <metadata/>
</sext>
```

この原則には例外がある。`alloca`、`getelementptr`、`load`、`store` では、opcode の直後の型を `<type>` で囲まず、コア型要素を命令の要素の直下に置く。`<len_info>` を伴う要素では、その中の `<type>` は次元を剥がした後の要素の型となる（7.2 節）。

### 2.5 要素の順序は IR の行内の出現順である

本仕様に明示のない要素の順序は、IR の行の中でその情報が書かれている順に従う。

ただし、次の箇所では、IR の行の中の順とは違う順に置く。いずれも意図的なもので、順は各節で定める。

| 箇所 | IR での順序 | LLVM-IRML での順序 |
|---|---|---|
| `<define>` の修飾 | リンケージ、可視性、呼び出し規約、`dso_local` などは戻り値型より前 ［18.1 ソース確認済み］ | `<internal/>` `<callingconv>` `<dso_local/>` などは `<args>` の後（6.2 節、6.3 節） |
| `<define>` `<declare>` と呼び出しの戻り値属性 | `define nonnull ptr @f()` のように戻り値型より前 | `<type>` の直後の `<ret_attrs>`（6.2 節、10.7 節） |
| `<Function_Attrs>` | `define` の前の行のコメント `; Function Attrs: ...` | 関数の要素の最後（6.1 節） |
| `<arg>` | `ptr noundef %0`（型 → 属性 → 値）［18.1 ソース確認済み］ | `<type>` `<value>` `<noundef/>` |
| `<global>` の修飾 | `@d = external dllimport global i32, align 4` のように `global` `constant` より前 | `<external/>` `<dllimport/>` などは、型の要素と `<section>` `<align>` などの後（11 章） |
| `<len_info>` | 型の記述内に現れる | `<type>` より前 |
| `<flag>` の中 | 書かれた順（`fadd ninf nnan`） | 書かれた順に関わらず、IR出力処理の出力順（`<nnan/>` `<ninf/>`、9.2 節） |
| 呼び出しの `<attrs>` と `<bundles>` | `#N` が bundle より前（`call ptr @g(i32 1) #0 [ "deopt"(i32 1) ]`）［18.1 ソース確認済み］ | `<bundles>` の後に `<attrs>` と `<metadata>`（9 章、10.7 節） |
| `load` `store` の `align` | `load atomic i32, ptr %p syncscope("agent") seq_cst, align 4` のように最後 | ポインタオペランドの要素の中の `<ptr>` の直後（`<syncscope>` と順序のキーワードより前、10.4 節、10.5 節） |

```xml
<!-- define internal i64 @f(i32 %a) { ... }  （修飾 internal は戻り値型より前に書かれるが、<args> の後に置く） -->
<define>
  <type>i64</type>
  <func_name>@f</func_name>
  <args>
    <arg>
      <type>i32</type>
      <value>%a</value>
    </arg>
  </args>
  <internal/>
  <attrs/>
  <metadata/>
  <block>...</block>
  <Function_Attrs/>
</define>

<!-- %v = call ptr @g(i32 1) #0 [ "deopt"(i32 1) ]  （#0 は bundle より前に書かれるが、<bundles> の後に置く） -->
<call>
  <output>%v</output>
  <type>ptr</type>
  <func_name>@g</func_name>
  <args>
    <arg>
      <type>i32</type>
      <value>1</value>
    </arg>
  </args>
  <bundles>
    <bundle>
      <tag>deopt</tag>
      <args>
        <arg>
          <type>i32</type>
          <value>1</value>
        </arg>
      </args>
    </bundle>
  </bundles>
  <attrs>
    <attribute>#0</attribute>
  </attrs>
  <metadata/>
</call>
```

### 2.6 変換は可逆である

XML から、元の IR と同じ意味の IR に戻せる。可逆性の定義と対象は 1.1 節のとおりである。可逆性を定める理由の一つは、XML が IR の情報を失っていないことを、逆変換した IR と元の IR を比べて確かめられるようにするためである。手元の `.ll` を変換し、逆変換して `llvm-as` と `llvm-dis` に通した結果を元と比べれば、変換の回帰テストになる。なお、要素レベルの `<unparsed>`（18.2 節）の中身は IR に戻らない。

---

## 3. XML の構造

LLVM-IRML の XML は XML 1.0 で、文字符号化は UTF-8 である（XML 宣言は `<?xml version='1.0' encoding='UTF-8'?>`）。ルート要素は `<LLVM-IRML>` である。`<header>` と `<summary>` を除き、子要素は入力ファイルにおける出現順に並ぶ。

```
<LLVM-IRML>
  <header/>                  1 個（必須、常に先頭。<comment> は除いて数える、3.1 節）
  以下は出現順:
    <module_asms>
    <comdats>
    <ident_struct> / <ident_packed_struct>
    <define>
    <globals>
    <declarations>
    <attribute_groups>
    <metadata_defs>
    <uselistorders>
    <unparsed>
  <summary>                  0 個か 1 個（ある場合は常に最後、17 章）
</LLVM-IRML>
```

`<module_asms>`、`<comdats>`、`<globals>`、`<declarations>`、`<attribute_groups>`、`<metadata_defs>`、`<uselistorders>`、`<unparsed>` の 8 つはセクション要素であり、入力ファイルで**連続して書かれた**同種の項目をまとめて保持する。同種の項目が続く間は同じセクション要素に追加し、別の種類の行（関数定義など）を挟んで再び現れた場合は、その位置に新しいセクション要素を作る。したがって同じ名前のセクション要素が複数回現れることがあり、入力ファイルの各行の前後関係はすべて XML に残る。たとえば Clang の出力では、関数定義の間に書かれた `declare` ごとに `<declarations>` が作られる。

```
<!-- @g = global i32 0
     define void @f() { ... }
     declare void @h()
     define void @k() { ... }
     declare void @j()          -->
<LLVM-IRML>
  <header/>
  <globals>…@g…</globals>
  <define>…@f…</define>
  <declarations>…@h…</declarations>
  <define>…@k…</define>
  <declarations>…@j…</declarations>
</LLVM-IRML>
```

行の前後関係を残すのは、LLVM 18.1.3 の IRパーサが行の順序に依存するためである。名前の無いグローバル値（`@0` `@1` など）はグローバル変数・関数・alias・ifunc に共通の番号の順に書く必要があり［18.1 ソース確認済み：`parseUnnamedGlobal` の `variable expected to be numbered` と、関数の番号の `function expected to be numbered` の検査］、名前付きの型の定義は型の中身を必要とする使用（`align` を省略した `alloca` など）より前に書く必要があり［18.1 ソース確認済み：`isSized` などの検査］、モジュールレベルの `uselistorder` は対象の値のすべての use より後に書く必要がある［18.1 ソース確認済み：`sortUseListOrder`］。また、モジュール内の関数の並び（`define` と `declare` は同じ一覧に入る）は行の順序で決まる［18.1 ソース確認済み：`printModule` は関数を 1 つの一覧として出力する］。

該当する項目が 1 つも無いセクション要素は出力されない。

モジュールのサマリーの行（17 章）は、入力のどこにあっても、ルート要素の最後の子要素 `<summary>` に 1 行ずつ `<line>` としてまとめる。サマリー以外の行との前後関係は残らないが、サマリーの行が参照する IR の本体の名前はその行より前に定義されていればよいため、サマリーの行を最後にまとめても問題は発生しない（17 章）。

### 3.1 IR のコメント

IR のコメント（`;` から行末まで）のうち、他の要素や属性に変換するもの（`; ModuleID = ...`（4 章）、`; Function Attrs: ...`（6.1 節））を除くすべてを、`<comment>` 要素として残す。`<comment>` の内容は `;` の後ろの文字列である（下記）。ただし、モジュールのサマリーの行の末尾のコメントと、サマリーの行の前後のコメントだけの行（下記）は、`<comment>` にせず、行のまま `<summary>` の `<line>` に残す（17 章）。

**行の末尾のコメントの位置**：コードの行の末尾に書かれたコメントは、その行を変換した要素のうち最後のものの後に置く。変換した要素が 1 つであれば、その要素の閉じタグの直前（最後の子要素の後）になる。複数の行を含む要素では、その行から作られた子要素の後に置く。同じ位置に複数のコメントが入る場合は、入力の順に並べる。

| 行 | 置く位置 |
|---|---|
| 命令（複数行にまたがる命令の継続行を含む） | その命令の要素の閉じタグの直前 |
| ラベルの行 | `<block>` の中の `<label>` の直後 |
| `define` のヘッダの行 | `<define>` の中の `<metadata>` の直後（最初の `<block>` の前） |
| 関数の終わりの `}` の行 | `<define>` の閉じタグの直前（`<Function_Attrs>` の後） |
| `source_filename` と `target` の行 | `<header>` の閉じタグの直前（下記のとおり属性名を付ける） |
| グローバル変数・`declare`・型定義・属性グループ・メタデータなどの行 | `<global>`・`<declare>`・`<ident_struct>`・`<attribute_group>`・`<metadata_def>` などの閉じタグの直前 |

中身がテキストだけの要素（`<module_asm>`）では、テキストの後に置く。この場合だけ、`<module_asm>` はテキストと `<comment>` が混在する内容になる（`<module_asm>nop<comment> note</comment></module_asm>`）。アセンブリ文字列は `<module_asm>` の最初のテキストノード（XPath の `module_asm/text()[1]`）である。

`<header>` は複数の行（`source_filename` と各 `target` の行）を属性として持つため、`<header>` の中の `<comment>` には、どの行の末尾にあったかを示す `line` 属性を付け、その行の `<header>` の属性名を値とする。`source_filename = "a.c" ; comment A` の ` comment A` は `<comment line="source_filename"> comment A</comment>` となる。

`source_filename` や `target` の行の前にあるコメントだけの行も、コメントだけの行の規則どおり `<header>` の直前に置き、同じく直後の行の属性名を `line` 属性とする。`line` 属性を持つのは、これらの header の行のコメントだけである。行の末尾のコメントは `<header>` の中、コメントだけの行は `<header>` の直前にあるため、両者は位置で区別できる。

```xml
<!-- ; top note
     source_filename = "a.c" ; comment A
     ; about datalayout
     target datalayout = "e-m:e-i64:64-n8:16:32:64-S128" ; comment B
     target triple = "x86_64-pc-linux-gnu" ; comment C -->
<comment line="source_filename"> top note</comment>
<comment line="target_datalayout"> about datalayout</comment>
<header source_filename="a.c" target_datalayout="e-m:e-i64:64-n8:16:32:64-S128" target_triple="x86_64-pc-linux-gnu">
  <comment line="source_filename"> comment A</comment>
  <comment line="target_datalayout"> comment B</comment>
  <comment line="target_triple"> comment C</comment>
</header>
```

この配置により、要素の後ろ側にあるコメントは行の末尾のコメント、要素の直前（兄弟の位置）にあるコメントはコメントだけの行として区別できる。ただし、`define` のヘッダの行の末尾のコメントと、ヘッダとラベルを持つ最初のブロックの間にあるコメントだけの行は、どちらも `<metadata>` の直後に並ぶため区別できない。

**コメントだけの行の位置**：次のコードの行を変換した要素のうち最上位のものの直前に、その要素と同じ親の中に置く。たとえば命令の前のコメントだけの行は `<body>` の中のその命令の要素の直前に、ラベルの前のものは `<block>` の直前に、グローバル変数の前のものは `<globals>` の中のその `<global>` の直前に置く。ただし次の場合は例外とする。

- 関数の最後の命令と `}` の間にあるもの：`<define>` の中の最後の `<block>`（`<uselistorders>` があればその後）の後、`<Function_Attrs>` の前に置く
- 複数行にまたがる命令の途中にあるもの：その命令の要素の中の、最初の子要素の前に置く
- モジュールのサマリーの行（17 章）の直前にあるもの：`<comment>` にせず、行のまま `<summary>` の `<line>` として、その行の `<line>` の前に置く
- ファイルの末尾にあって次のコードの行が無いもの：最後のコードの行がサマリーの行であれば、行のまま `<summary>` の最後の `<line>` とする。そうでなければルート要素の最後（`<summary>` があればその後）に置く

モジュールレベルの `<unparsed>` の `<line>`（18.1 節）と `<summary>` の `<line>`（17 章）は元の行をコメントごと保持するため、`<comment>` は出力しない。

`<Function_Attrs>` を最後の子要素とする規則（6.1 節）など、子要素の位置や数についての規定は、`<comment>` を除いた子要素について述べる。`<header>` を常に先頭とする規則（3 章）も同じで、`<header>` の前に header の行のコメントの `<comment>` が来ることがある。XPath で要素を数えたり位置で選んだりする場合は、`*[not(self::comment)]` のように `<comment>` を除く（21 章）。

**内容**：`;` の後ろの文字列を、空白も含めて書かれたとおりに `<comment>` の内容とする。`--` などを含んでいても変えないため、元のコメントの文字列に完全に戻せる。

```llvm
; about g
@g = global i32 0 ; trailing g

define i32 @f(i32 %x) {
entry:                 ; a label note
  ; before add
  %a = add i32 %x, 1 ; on add -- see note
  ret i32 %a
}
```

```xml
<?xml version='1.0' encoding='UTF-8'?>
<LLVM-IRML>
  <header/>
  <globals>
    <comment> about g</comment>
    <global>
      <name>@g</name>
      <kind>global</kind>
      <var>
        <type>i32</type>
        <value>0</value>
      </var>
      <attrs/>
      <metadata/>
      <comment> trailing g</comment>
    </global>
  </globals>
  <define>
    <type>i32</type>
    <func_name>@f</func_name>
    <args>
      <arg>
        <type>i32</type>
        <value>%x</value>
      </arg>
    </args>
    <attrs/>
    <metadata/>
    <block>
      <label>
        <name>entry</name>
      </label>
      <comment> a label note</comment>
      <body>
        <comment> before add</comment>
        <add>
          <output>%a</output>
          <type>i32</type>
          <input1>%x</input1>
          <input2>1</input2>
          <metadata/>
          <comment> on add -- see note</comment>
        </add>
        <ret>
          <type>i32</type>
          <input>%a</input>
          <metadata/>
        </ret>
      </body>
    </block>
    <Function_Attrs/>
  </define>
</LLVM-IRML>
```

### 3.2 要素の内容

子要素を持たない要素の内容は、IR の 1 つの字句に当たる。空白（改行・タブを含む）、`,`、`;`、`|` は IR の字句を区切る文字であり、要素の内容には含まれない。これらの区切り文字が内容に含まれてよいのは、次の場合だけである。

| 場合 | 例 | 節 |
|---|---|---|
| 引用符で囲まれた文字列・名前（`%` `@` `$` `!` `c` の接頭辞を含む） | `<name>%"class.std::type_info"</name>` | 5 章、18.6 節 |
| 引用符を除いて文字列を入れる要素：`<string_attr>` の `<key>` と `<value>`、`<asm_string>`、`<constraints>`、`<module_asm>`、`<section>`、`<partition>`、`<gc>`、`<code_model>`、`<syncscope>`、operand bundle の `<tag>`、ターゲット拡張型の `<name>` | `<asm_string>movl $1, $0</asm_string>` | 6.4 節、7.3 節、9 章、10.7 節、10.13 節、11 章、13 章、15 章 |
| メタデータの中身：`<metadata_def>` `<named_metadata>` の中、`DI` で始まる要素の中、`<metadata>` の `<data>` の `<value>`、`!` で始まる内容（`metadata !{i32 0, i32 1}` などのオペランド、9.5 節）、`<summary>` の中 | `<flags>DIFlagTypePassByValue \| DIFlagNonTrivial</flags>` | 9.4 節、14 章、17 章 |
| 入力を書かれたとおりに残す要素：`<comment>`、`<unparsed>` | | 3.1 節、18 章 |

これ以外の要素の内容に区切り文字があれば、構文の誤りとする。変換器はこのような内容を出力しない。変換の結果がこのような内容を含むことになった場合は、変換器の誤りとして、XML を出力せずに中止する（18.5 節）。Schematron（22.1 節）はこれを誤りとして報告する。ただし、内容が空白だけの要素は対象としない（`<comment>` を取り除いた後の `<header>` など）。

---

## 4. `<header>`

モジュール全体のメタ情報を属性として持つ空要素である。

```xml
<header ModuleID="demo.c"
        source_filename="demo.c"
        target_datalayout="e-m:e-i64:64-n8:16:32:64-S128"
        target_triple="x86_64-pc-linux-gnu"/>
```

| 属性 | 由来 |
|---|---|
| `ModuleID` | `; ModuleID = '...'` コメント |
| `source_filename` | `source_filename = "..."` |
| `target_datalayout` | `target datalayout = "..."` |
| `target_triple` | `target triple = "..."` |

これらの行の書式は［18.1 ソース確認済み：`AsmWriter.cpp` の `printModule`］。

値を囲む引用符は取り除く。`target <名前> = ...` は一般に `target_<名前>` という属性名に変換されるため、将来 LLVM が新しい `target` 行を導入しても属性が増えるだけで済む。

変換するのは、`source_filename = "..."` と `target <名前> = "..."` の形の行に限る。ここで `<名前>` は英字か `_` で始まり英数字と `_` からなる語、値は引用符で囲んだ 1 つの文字列である。LLVM 18.1.3 の IRパーサも、これらの行の値として文字列定数 1 つだけを受け付ける［18.1 ソース確認済み：`parseSourceFileName` と `parseTargetDefinition` は `=` の後に `parseStringConstant` を呼ぶ］。`=` や値が欠けている行など、この形に当てはまらない行は `<header>` に入れず、モジュールレベルの `<unparsed>`（18.1 節）に残す。

これらの行は、モジュールの先頭（コメントと空行を除いて、ほかのどの文よりも前）にだけ書ける。LLVM 18.1 の IRパーサは、先頭にあるこれらの行だけを読み、ほかの文より後にあるものは誤りとする［18.1 ソース確認済み：`LLParser::Run` は `parseTargetDefinitions` で先頭のこれらの行を読んでから `parseTopLevelEntities` に移り、`parseTopLevelEntities` はこれらの行を `expected top-level entity` のエラーとする］。ほかの文より後にある `source_filename`・`target` の行は、誤った入力として変換を中止する（18.5 節）。同じ種類の行が 2 つ以上あれば、後の行の値が使われる［18.1 ソース確認済み：`parseTargetDefinitions` は値をそのつど設定する］。

---

## 5. 型定義

`%name = type ...` の型定義を変換する。LLVM の用語では identified type と呼ばれるものである［公式資料で確認済み：LLVM 18.1.3 LangRef（構造体型には identified と literal の 2 種類があり、identified 型は名前付きで定義される）］。右辺の種類によって、次の要素に変換する。

| 右辺 | 変換先 | 節 |
|---|---|---|
| 構造体 `{ ... }` | `<ident_struct>` | 5.1 節 |
| パック構造体 `<{ ... }>` | `<ident_packed_struct>` | 5.2 節 |
| 不透明型 `opaque` | `<opaque/>` を持つ `<ident_struct>` | 5.3 節 |
| それ以外（`i64` など） | 誤った入力として変換を中止する | 5.4 節 |

`<name>` には `%` を含む型名をそのまま入れる。名前が引用符で囲まれている場合（`%"class.std::type_info" = type { ptr, ptr }`）は、引用符も含めて書かれたとおりに入れる（`<name>%"class.std::type_info"</name>`）。ただし、引用符が要らない名前を引用符で囲んだもの（`%"foo"`）は、IR出力処理と同じく引用符を除いた形にする（18.6 節）。Clang 18.1.3 は C++ の名前空間を含む型名をこの形で出力する［Clang 18.1.3 で確認済み］。`%class.` や `%struct.` という接頭辞は Clang が付ける命名規約にすぎず［18.1 ソース確認済み：`clang/lib/CodeGen/CodeGenTypes.cpp` の `addRecordTypeName` が、`RD->getKindName()` の種別名とピリオドを型名の先頭に付ける。種別名は `clang/lib/AST/Type.cpp` の `TypeWithKeyword::getKeywordName` による `class` `struct` `union` `__interface` `enum` のいずれか］、LLVM の型定義の構文には class と struct を区別する記述が無い［18.1 ソース確認済み：`parseNamedType` は `%名前 = type` の後に構造体本体または型を読むのみ］ため、接頭辞で要素を分けることはしない。

型定義の型名を他の箇所で参照するときの表し方は、5.5 節に定める。

### 5.1 構造体

構造体 `{ ... }` の型定義は `<ident_struct>` に変換する。

```xml
<!-- %class.bm1 = type { [64 x double] } -->
<ident_struct>
  <name>%class.bm1</name>
  <members>
    <array>
      <len_info><len>64</len></len_info>
      <type>double</type>
    </array>
  </members>
</ident_struct>
```

`{ ... }` の各フィールドが `<members>` の子要素になる。各フィールドは 7 章のコア型要素で記述し、直接の子要素 1 つが 1 メンバに対応する。

```xml
<!-- %struct.Mixed = type { [8 x i32], <4 x float>, double } -->
<ident_struct>
  <name>%struct.Mixed</name>
  <members>
    <array>
      <len_info><len>8</len></len_info>
      <type>i32</type>
    </array>
    <vector>
      <len>4</len>
      <type>float</type>
    </vector>
    <var><type>double</type></var>
  </members>
</ident_struct>
```

### 5.2 パック構造体

パック構造体 `<{ ... }>` は、構造体の整列が 1 バイトで、要素の間に詰め物が無い［公式資料で確認済み：LLVM 18.1.3 LangRef（Structure Type）］。レイアウトが通常の構造体と異なるため、パック構造体の型定義は `<ident_struct>` ではなく `<ident_packed_struct>` に変換し、要素名で区別する。中身は `<ident_struct>` と同じく `<name>` と `<members>` である［18.1 ソース確認済み：`parseStructDefinition` が `<{ ... }>` を受け付ける］。

```xml
<!-- %struct.Pk = type <{ i8, i32 }> -->
<ident_packed_struct>
  <name>%struct.Pk</name>
  <members>
    <var><type>i8</type></var>
    <var><type>i32</type></var>
  </members>
</ident_packed_struct>
```

### 5.3 不透明型

不透明型 `type opaque` は `<opaque/>` を置き、`<members>` は出力しない［18.1 ソース確認済み：`parseStructDefinition` が `opaque` を受け付ける］。

```xml
<!-- %struct.Handle = type opaque -->
<ident_struct>
  <name>%struct.Handle</name>
  <opaque/>
</ident_struct>
```

### 5.4 構造体でない型定義

LLVM 18.1.3 の LangRef と公式の LLVM 18.1.3 の IR出力処理では、`%名前 = type ...` の右辺に来るのは構造体型だけである。根拠は次のとおりである。

- **LangRef**：LLVM 18.1.3 の LangRef は、`%名前 = type ...` を identified な構造体型（`%T1 = type { <type list> }`、パック構造体 `%T2 = type <{ <type list> }>`）の定義として説明しており、identified 型は常にトップレベルで名前を付けて定義されるとしている［公式資料で確認済み：LLVM 18.1.3 LangRef（Structure Types と Structure Type の節）］。構造体でない型に名前を付ける記述は、確認した範囲では見つからなかった
- **IR出力処理**：LLVM 18.1.3 の IR出力処理が型定義の行として書き出すのは、番号付きの型も名前付きの型も構造体型だけである［18.1 ソース確認済み：`printTypeIdentities` は `StructType` の一覧だけを `printStructBody` で出力する］。また型を使う位置で名前によって出力されるのも構造体型だけであり、それ以外の型は常にそのままの形で出力される［18.1 ソース確認済み：型の出力処理 `TypePrinting::print` で、型名を `PrintLLVMName` により `%名前` の形で出力する分岐は `StructTyID` にのみある］。したがって Clang 18.1 の出力にこの形は現れない

この状態は、LLVM 3.0 での型システムの書き換えによるものである。それ以前は型名が型とは別のハッシュ表で管理されていたが、3.0 からは型名が型そのものの一部となり、名前を持てる型は identified な構造体型だけになった［公式資料で確認済み：LLVM Project Blog「LLVM 3.0 Type System Rewrite」（2011 年 11 月）］。

右辺が構造体型（`{ ... }`、`<{ ... }>`、`opaque`）でない型定義（`%int = type i64` など）は LLVM IR の型として存在しない。本仕様ではこれを誤った入力とし、変換器はエラーとして変換を中止する（18.5 節）。

なお、LLVM 18.1 の IRパーサはこの形を、古いファイルとの互換のための型の別名として受け付け、読み込むときに右辺の型に置き換える［18.1 ソース確認済み：`parseStructDefinition` は構造体でない右辺を「a random type alias, which we accept for compatibility with old files」として読み、前方参照と再帰を禁じる］。IR出力処理は型の別名を出力しない（上記）ため、本仕様ではこの形を扱わない。

```llvm
%int = type i64        ; 右辺が構造体型でない：誤った入力として変換を中止する
%S = type { i32, i8 }  ; 構造体型：5.1 節のとおり変換する
```

### 5.5 型名の参照

名前付きの型名を参照している箇所（`alloca`、`getelementptr`、`load`、`store`、グローバル変数、`alias` / `ifunc`、他の型定義のメンバー）では、型名を `<type>` に入れた `<structure>` で表す（7.1 節）。なお、名前付きの型の中身（メンバー）を記述する唯一の場所は `<ident_struct>` である。

```xml
<!-- %3 = alloca %class.bm1, align 16    （%class.bm1 = type { [64 x double] }） -->
<alloca>
  <output>%3</output>
  <structure>
    <type>%class.bm1</type>
  </structure>
  <align>16</align>
  <metadata/>
</alloca>
```

型の中身が必要な場合は、`<name>` が同じ型名である `<ident_struct>` を参照する。フィールドが 1 つだけの構造体も、配列などに縮約せず、型名のまま表す。

型名がパック構造体の型であれば、`<structure>` の代わりに `<packed_structure>` とする。たとえば 5.2 節の `%struct.Pk` を参照する箇所は、`<packed_structure><type>%struct.Pk</type></packed_structure>` となる（7.1 節）。LLVM 18.1 の IR出力処理は型定義の行をグローバル変数や関数より前にまとめて出力するため、参照の時点でパック構造体かどうかを判断できる［18.1 ソース確認済み：`printModule` は型定義を先に出力する］。

型名を残すのは、次の 2 点のためである。

- **型の同一性**：同じ中身を持つ別の型（`%struct.A` と `%struct.B` など）を区別できる
- **型の階層**：`getelementptr` の添字は、最初の添字がポインタを、2 つ目以降がその型の階層を順にたどる［公式資料で確認済み：LLVM 18.1.3 LangRef（`getelementptr` Instruction）］。縮約すると構造体の階層が失われ、添字と型の階層が対応しなくなる。型名を残せば、`<ident_struct>` の定義をたどって IR と同じ階層を得られる

---

## 6. 関数

### 6.1 `<Function_Attrs>`

`; Function Attrs: ...` コメントを変換する。コメントの内容を `description` 属性に入れる。このコメントは、関数属性を持つ `define` / `declare` の直前に `AsmWriter.cpp` が出力するものである［18.1 ソース確認済み］。

このコメントは直下の行の `define` または `declare` に掛かるため、その関数要素の**最後の子要素**として置く。署名と本体を前方にまとめ、補足情報を末尾に置く並びである。

```xml
<define>
  <type>i32</type>
  <func_name>@f</func_name>
  ...
  <block>...</block>
  <Function_Attrs description="mustprogress uwtable"/>
</define>
```

`<define>` と `<declare>` のどちらも、コメントが無い場合は `<Function_Attrs/>` を空要素として出力する。その場合 `description` 属性は付かない。したがって関数要素の最後の子要素は常に `<Function_Attrs>` である。

### 6.2 `<define>`

子要素の順序は固定である。

```xml
<define>
  <type>i32</type>                     戻り値型
  <ret_attrs>...</ret_attrs>           戻り値属性（ある場合のみ）
  <func_name>@f</func_name>            関数名（@ を含む）
  <args>...</args>                     引数リスト
  <dso_local/>                         修飾（0 個以上、6.3 節）
  <local_unnamed_addr/>
  <section>.text.hot</section>
  ...
  <attrs>...</attrs>                   属性グループ参照
  <metadata>...</metadata>             メタデータ添付
  <block>...</block>                   基本ブロック（1 個以上）
  <uselistorders>...</uselistorders>   use list の順序（ある場合のみ、6.5 節）
  <Function_Attrs/>                    ; Function Attrs: コメント
</define>
```

`<attrs>` と `<metadata>` は内容が空でも必ず出力する。

`<attrs>` と `<metadata>` は修飾より後に置く。この並びは `<declare>` でも `<global>` でも同じで、修飾の数に関わらず `<attrs>` `<metadata>` の順で隣接する。`<declare>` はブロックを持たないため、結果として `<metadata>` が `<Function_Attrs>` の 1 つ前、すなわち最後から 2 番目の子要素になる（要素レベルの `<unparsed>` を除く。18.2 節）。

**戻り値属性**（`define noundef i32 @main()` の `noundef` など）は `<type>` の直後に `<ret_attrs>` としてまとめる。中身は `<arg>` の引数属性と同じ形で、値を持たないものは空要素、値を持つものは `<align>8</align>` のように内容を持つ要素とする。文字列の戻り値属性（`define "rk" ptr @f()` の `"rk"` など）も、6.4 節と同じく `<string_attr>` として `<ret_attrs>` に入れる。戻り値属性を持たない関数には `<ret_attrs>` を出力しない。戻り値属性が呼び出し規約の後、戻り値型の前に出力されることは［18.1 ソース確認済み］。

### 6.3 修飾

関数名と引数リスト以外の、関数に付く記述を「修飾」と呼ぶ。修飾は `<args>` の後に、**IR に書かれた順**に並べる。戻り値型より前に書かれる修飾（`dso_local` など）が先、引数リストより後に書かれる修飾（`local_unnamed_addr` や `section` など）が後になる。

LLVM 18.1 の `AsmWriter.cpp`（`printFunction`）は、引数リストの後の修飾を次の順に出力する［18.1 ソース確認済み］。

```
[unnamed_addr] [addrspace(N)] [#N] [section "name"] [partition "name"]
[comdat [($name)]] [align N] [gc "name"] [prefix 定数] [prologue 定数] [personality 定数]
```

関数属性は属性グループ参照 `#N` として出力され、属性を 1 つずつ書き並べる形では出力されない［18.1 ソース確認済み：`printFunction` は関数属性を `" #" << getAttributeGroupSlot(...)` としてだけ出力する］。一方 LLVM 18.1.3 の LangRef の文法は、引数リストの後に関数属性を直接書くこと（`[fn Attrs]`）を認めている［公式資料で確認済み：LLVM 18.1.3 LangRef（Functions）］。このように直接書かれた関数属性（`define void @f() minsize "frame-pointer"="all" {`）は、LLVM 18.1 の IR出力処理が出力しない形であり、Clang 18.1 の出力には現れない。IR出力処理はこれらを 1 つの属性グループにまとめて `#N` と出力する［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` に通すと `#0` と `attributes #0 = { minsize "frame-pointer"="all" }` になる］。本仕様では、直接書かれた関数属性は要素にせず、書かれたとおりに `<unparsed>` として報告する（18 章）。文字列の属性（`"k"="v"`）、文字列でない属性（`nounwind`、`memory(read)` など）、古い書き方の属性（`readnone` など、18.6 節）のいずれも同じである。

```xml
<!-- define void @f() minsize "frame-pointer"="all" { ret void } -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <attrs/>
  <metadata/>
  <block>...</block>
  <unparsed>minsize "frame-pointer"="all"</unparsed>
  <Function_Attrs/>
</define>
```

ただし、引数リストの後の `align N` は関数属性ではなく、関数の配置である。LLVM 18.1 の IRパーサはこれをいったん属性として読むが、読んだ後で属性から取り除いて関数の配置の欄に移す［18.1 ソース確認済み：`parseFunctionHeader` の「If the alignment was parsed as an attribute, move to the alignment field.」と `FuncAttrs.removeAttribute(Attribute::Alignment)`］。IR出力処理はこれを上の順の位置に `align N` と出力する［18.1 ソース確認済み：`printFunction` の `Out << " align " << A->value()`］［Clang 18.1.3 で確認済み：`define void @f() align 16 nounwind` を `llvm-as` と `llvm-dis` に通すと `define void @f() #0 align 16` になる］ため、`<align>` とする。

`define` のメタデータ添付は `personality` の後、`{` の前に出力される［18.1 ソース確認済み］。一方 `declare` のメタデータ添付は、リンケージより前の `declare` の直後に出力される［18.1 ソース確認済み］。どちらの位置のメタデータ添付も `<metadata>` に入れる。

修飾は値の有無と形によって 4 通りに変換する。

| 形 | 例 | 出力 |
|---|---|---|
| 値を持たない | `dso_local` `local_unnamed_addr` | `<dso_local/>` |
| 数値を取る | `align 16` `addrspace(1)` | `<align>16</align>` |
| 呼び出し規約 | `fastcc` `amdgpu_kernel` `cc11` | `<callingconv>fastcc</callingconv>` |
| 文字列を取る | `section ".text.hot"` `gc "statepoint-example"` | `<section>.text.hot</section>`（引用符を除く） |
| 型付きの定数を取る | `prefix i32 7` `personality ptr @f` | `<prefix><type>i32</type><value>7</value></prefix>` |

上表の例のうち `align` `addrspace` `section` `gc` `prefix` `prologue` `personality` と呼び出し規約の書式は［18.1 ソース確認済み：`printFunction` と `PrintCallingConv`］。

`comdat` は `comdat($cd)` なら `<comdat>$cd</comdat>`、括弧なしなら `<comdat/>` とする［18.1 ソース確認済み：`maybePrintComdat` が両方の形を出力する］。

```xml
<!-- define void @f() section ".text.hot" comdat($cd) align 16 gc "statepoint-example"
       prefix i32 7 prologue ptr @p personality ptr @__gxx_personality_v0 { -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <section>.text.hot</section>
  <comdat>$cd</comdat>
  <align>16</align>
  <gc>statepoint-example</gc>
  <prefix><type>i32</type><value>7</value></prefix>
  <prologue><type>ptr</type><value>@p</value></prologue>
  <personality><type>ptr</type><value>@__gxx_personality_v0</value></personality>
  <attrs/>
  <metadata/>
  <block>...</block>
  <Function_Attrs/>
</define>
```

型付きの定数の `<type>` と `<value>` は、命令のオペランドと同じ規則で記述する（7.10 節、9.5 節）。`prologue <{ i8, i8, ptr }> <{ i8 235, i8 8, ptr @md }>` のような集約定数は `<value>` の中にコア型要素を置いて分解し、`personality ptr bitcast (ptr @f to ptr)` のような定数式は `<value>` の中に定数式の要素を置く。`prologue` に集約定数を書けることは［公式資料で確認済み：LLVM 18.1.3 LangRef（Prologue Data の節の `prologue %0 <{ i8 235, i8 8, ptr @md}>`）］。LangRef の例は型を名前付き型 `%0` で書いているが、本節の例のように型を直接書く形と、`personality` に定数式を書く形も LLVM 18.1 の IRパーサが受け付ける［18.1 ソース確認済み：`parseFunctionHeader` は `prefix`・`prologue`・`personality` の後を `parseGlobalTypeAndValue` で読み、任意の型と、定数式を含む任意の定数を受け付ける］［Clang 18.1.3 で確認済み：`prologue <{ i8, i8, ptr }> <{ i8 235, i8 8, ptr @md }> personality ptr bitcast (ptr @__gxx_personality_v0 to ptr)` を `llvm-as` が受け付ける］。

**呼び出し規約**は `<callingconv>` の中に、IR出力処理が出力する形の文字列を入れる（下記）。LLVM ではこの概念を `CallingConv` と呼ぶ［18.1 ソース確認済み：出力は `PrintCallingConv`、解析は `parseOptionalCallingConv` が担う］。呼び出し規約には `amdgpu_kernel` `spir_kernel` `ptx_kernel` `x86_stdcallcc` などのターゲット固有のものも含む［18.1 ソース確認済み：いずれも `PrintCallingConv` が出力する］。このうち `preserve_nonecc` は、LLVM 18.1 より後の版で導入された呼び出し規約に対する**準備としての定義**である（1.1 節）。

名前を持たない呼び出し規約を、LLVM 18.1 の IR出力処理は `cc` と番号の間に空白を入れずに `cc10` のように出力する［18.1 ソース確認済み：`PrintCallingConv` の既定の分岐は `"cc" << 番号` を出力する］。IRパーサは空白を入れた `cc 10` も受け付け、`cc10` と同じ番号として読む［18.1 ソース確認済み：`LLLexer.cpp` は `ccNNNN` を `cc` と番号に分けて読み、`LLParser.cpp` の `parseOptionalCallingConv` は `cc` の後の番号を `parseUInt32` で読む］。IR出力処理は、番号に名前があれば名前で出力し（10 は `ghccc`、8 は `fastcc`）、名前が無ければ `ccN` と出力し、C の呼び出し規約（0、`ccc`）は出力しない［18.1 ソース確認済み：`PrintCallingConv` と、その呼び出し元の `if (F->getCallingConv() != CallingConv::C)` などの判定］［Clang 18.1.3 で確認済み：`cc 10` と `cc10` を `llvm-as` と `llvm-dis` に通すと `ghccc` に、`cc 11` は `cc11` になる］。同じ呼び出し規約は同じ XML にするため、`<callingconv>` には IR出力処理と同じ形を入れる。`cc 10`、`cc10`、`ghccc` はいずれも `<callingconv>ghccc</callingconv>`、`cc 11` は `<callingconv>cc11</callingconv>` とし、`ccc` と `cc 0` は `<callingconv>` を出力しない。LLVM 18.1.3 の `CallingConv.h` で番号が定義されている呼び出し規約のうち、`PrintCallingConv` に名前が無く `ccN` と出力されるものは、`HiPE`（11）、`AVR_BUILTIN`（86）、`MSP430_BUILTIN`（94）、`WASM_EmscriptenInvoke`（99）、`M68k_INTR`（101）、`ARM64EC_Thunk_X64`（108）、`ARM64EC_Thunk_Native`（109）の 7 つである［18.1 ソース確認済み：`llvm/include/llvm/IR/CallingConv.h` の列挙子と `PrintCallingConv` の `case` を照合した。`C`（0）は `PrintCallingConv` を呼ぶ前に除かれ、`FirstTargetCC`（64）は `X86_StdCall` と同じ番号］。`CallingConv.h` で定義されていない番号（上限は `MaxID` の 1023）も `ccN` と出力される。

**引数を分解する属性**　次の属性は、括弧の中の引数を子要素に分解する。同じ意味の書き方が同じ XML になるよう、子要素は IR出力処理が出力する形にそろえる［18.1 ソース確認済み：受け付ける形は `LLParser.cpp` の `parseMemoryAttr`、`parseNoFPClassAttr`、`parseAllocSizeArguments`、`parseVScaleRangeArguments`、`parseAllocKind`、出力する形は `Attributes.cpp` の `Attribute::getAsString` と `FloatingPointMode.cpp` の `operator<<(raw_ostream &, FPClassTest)`］。この規則は、属性グループ（13 章）と、引数と戻り値の属性（6.4 節）のどちらに現れても同じである。直接書かれた関数属性は `<unparsed>` とする（上記）ため、分解しない。

| 属性 | 子要素 | 例 |
|---|---|---|
| `memory(...)` | `<default>`、`<argmem>`、`<inaccessiblemem>` を常にこの順にすべて置き、それぞれにアクセスの種類（`none` `read` `write` `readwrite`）を入れる | `memory(argmem: read)` → `<default>none</default><argmem>read</argmem><inaccessiblemem>none</inaccessiblemem>` |
| `nofpclass(...)` | 浮動小数点の分類の名前の空要素。IR出力処理と同じく、まとめられる名前にまとめ（`snan qnan` は `<nan/>`、すべてなら `<all/>`）、IR出力処理の順に並べる。順は `nan`、`inf`、`zero`、`sub`、`norm` の組の順で、各組は、符号（`nan` では種類）の両方があれば組の名前（`nan` `inf` `zero` `sub` `norm`）1 つ、片方だけならその名前（`snan` `qnan`、`ninf` `pinf`、`nzero` `pzero`、`nsub` `psub`、`nnorm` `pnorm`）を置く（`nofpclass(pinf snan nzero)` → `<snan/><pinf/><nzero/>`）。数で書かれた形（`nofpclass(3)`）も名前に直す | `nofpclass(snan qnan inf)` → `<nan/><inf/>` |
| `allocsize(...)` | 要素の大きさを表す引数の番号 `<elem_size>` と、要素の数を表す引数の番号 `<num_elems>`（省略可） | `allocsize(0,1)` → `<elem_size>0</elem_size><num_elems>1</num_elems>` |
| `vscale_range(...)` | 最小値 `<min>` と最大値 `<max>`。最大値を省いた形は最小値と同じ値とし、上限なしは IR出力処理と同じく `<max>0</max>` とする | `vscale_range(2)` → `<min>2</min><max>2</max>` |
| `allockind("...")` | 種類の空要素を IR出力処理の順（`alloc` `realloc` `free` `uninitialized` `zeroed` `aligned`）に並べる | `allockind("uninitialized,alloc")` → `<alloc/><uninitialized/>` |

`memory` は、関数や呼び出しがどのメモリを読み書きしうるかを表す［公式資料で確認済み：LLVM 18.1.3 LangRef（Function Attributes の `memory(...)`）］。`argmem` は引数のポインタをもとにしたアクセス、`inaccessiblemem` は今のモジュールから触れないメモリへのアクセス、場所を書かない既定の種類はそれ以外のすべての場所へのアクセスである。IR出力処理は既定の種類と同じ場所を省いて出力する（`memory(read)`）が、本仕様では XPath で場所ごとに調べられるよう、3 つの場所をすべて書く。

```xml
<!-- attributes #0 = { memory(read, argmem: readwrite) vscale_range(1,16) } -->
<attribute_group>
  <id>#0</id>
  <memory>
    <default>read</default>
    <argmem>readwrite</argmem>
    <inaccessiblemem>read</inaccessiblemem>
  </memory>
  <vscale_range>
    <min>1</min>
    <max>16</max>
  </vscale_range>
</attribute_group>
```

形が誤っている引数（`memory(argmem: read, read)` のように既定の種類が後にあるもの、未知の名前など）は、LLVM 18.1 の IRパーサも受け付けない［18.1 ソース確認済み：上記の解析関数がエラーにする］。本仕様ではこれらを誤った入力とし、変換を中止する（18.5 節）。

値を持たない修飾として扱うのは、リンケージ・可視性・`unnamed_addr` 類に限る。本仕様で関数属性と呼ぶのは、`llvm/include/llvm/IR/Attributes.td` の定義で関数（`FnAttr`）に付くとされる属性であり、引数属性・戻り値属性と呼ぶのは、同ファイルで引数（`ParamAttr`）・戻り値（`RetAttr`）に付くとされる属性である［18.1 ソース確認済み］。**これらの規則のいずれにも当てはまらない記述は要素にせず、18 章の `<unparsed>` として報告する。** 未知の語を空要素にすると、`@__gxx_personality_v0` のような値がタグ名になってしまうためである。

戻り値型より前に未知の語がある場合も、その語だけを `<unparsed>` とし、後続の戻り値型・関数名・引数は通常どおり解析する。

```xml
<!-- define dso_local newcc_2030 noundef i32 @d() -->
<define>
  <type>i32</type>
  <ret_attrs><noundef/></ret_attrs>
  <func_name>@d</func_name>
  <args/>
  <dso_local/>
  ...
  <unparsed>newcc_2030</unparsed>
  <Function_Attrs/>
</define>
```

未知の語を読み飛ばすのは、読み飛ばした先が「戻り値属性・戻り値型・`@関数名`」として解釈できる場合に限る。したがって新しい呼び出し規約やリンケージが LLVM に追加されても、影響はその語の報告だけに留まる。

### 6.4 `<args>` と `<arg>`

```xml
<args>
  <arg>
    <type>ptr</type>
    <value>%0</value>
    <noundef/>
  </arg>
  <vararg/>
</args>
```

`<value>` は `declare` のように仮引数名が無い場合には出力されない。値を伴う引数属性は、属性名を要素名、値をテキスト内容とする（`align 8` → `<align>8</align>`、`dereferenceable(4)` → `<dereferenceable>4</dereferenceable>`）。`dereferenceable(<n>)` の書式は［公式資料で確認済み：LLVM 18.1.3 LangRef（Parameter Attributes）］。`align <n>` と `align(<n>)` の書式も［公式資料で確認済み：LLVM 18.1.3 LangRef（Parameter Attributes）］。変換器はどちらも `<align>8</align>` とする。可変長引数の `...` は `<vararg/>` となる。

**文字列の引数属性**（`"foo"` や `"k"="v"`）は、属性グループ（13 章）と同じ `<string_attr>` とし、キーを `<key>`、値を `<value>` に入れて、他の引数属性と書かれた順に並べる。LLVM 18.1 の IR出力処理は、引数と戻り値の文字列属性を、他の属性の後に出力する［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` で往復させると `ptr noundef "foo" "k"="v" %p` の順で出力される］。この規則は `define` と `declare` の引数・戻り値と、呼び出し（10.7 節）の引数・戻り値に共通である。

```xml
<!-- define "rk" ptr @f(ptr noundef "foo" "k"="v" %p) #0 { -->
<define>
  <type>ptr</type>
  <ret_attrs>
    <string_attr>
      <key>rk</key>
    </string_attr>
  </ret_attrs>
  <func_name>@f</func_name>
  <args>
    <arg>
      <type>ptr</type>
      <value>%p</value>
      <noundef/>
      <string_attr>
        <key>foo</key>
      </string_attr>
      <string_attr>
        <key>k</key>
        <value>v</value>
      </string_attr>
    </arg>
  </args>
  ...
</define>
```

引数の `<type>` は 7.10 節の規則で記述する。`ptr addrspace(1)` は `<type>ptr</type><addrspace>1</addrspace>` となり、構造体や配列の型は `<type>` の中にコア型要素を置く。

型を 1 つ取る引数属性 `byval` `byref` `elementtype` `inalloca` `preallocated` `sret` は、括弧の中が必ず型 1 つである［18.1 ソース確認済み：`llvm/include/llvm/IR/Attributes.td` で `TypeAttr` と定義され、`LLParser.cpp` の `parseRequiredTypeAttr` が `(` の後に型を 1 つだけ読む］。その型は、7.10 節の規則（`<type>` 以外の要素名で型を表す位置）に従い、属性の要素の中に `<type>` を置いて記述する。型が関数型（`elementtype(void ())` など）の場合は、`alias` の値の型（11 章）と同じく `<type>` の中に `<function>` を置く［Clang 18.1.3 で確認済み：LLVM 18.1.3 の `llvm/test/CodeGen/X86/statepoint-ra.ll` などの `elementtype(i32 (i32, ptr addrspace(1), i32))` を `llvm-as` が受け付ける］。

```xml
<!-- ptr byval(<8 x i32>) %a -->
<arg>
  <type>ptr</type>
  <value>%a</value>
  <byval>
    <type>
      <vector>
        <len>8</len>
        <type>i32</type>
      </vector>
    </type>
  </byval>
</arg>
```

`define` の引数に名前が無い場合（`define void @f(ptr)`）は、その番号を名前として `<value>%0</value>` を置く。LLVM 18.1 の IR出力処理は、名前の無い引数を `%0` のように番号で出力する［18.1 ソース確認済み：`printArgument` は名前の無い引数に `" %" << Slot` を出力する］ので、XML は IR出力処理が出力する形の場合と同じになる。`declare` の名前の無い引数には `<value>` を置かない。

### 6.5 `<uselistorders>`

`uselistorder` と `uselistorder_bb` は、値の use list の順序を指定する行である。use list の指定は命令ではなく、IR の意味には影響しない。関数内では最後の基本ブロックの終端命令より後に置かれる［公式資料で確認済み：LLVM 18.1.3 LangRef（Use-list Order Directives）］。`uselistorder_bb` は、`blockaddress()` でアドレスを取られた基本ブロックの use list を、その関数の外から並べ替えるためのものである［公式資料で確認済み：LLVM 18.1.3 LangRef（同上）］。

LLVM 18.1 の IR出力処理がこれらを出力するのは use list の順序の保存が有効な場合だけである［18.1 ソース確認済み：`printModule` の `if (ShouldPreserveUseListOrder)`］。LLVM 18.1.3 では、`llvm-dis`・`opt`・`llvm-link`・`llvm-extract` に既定で無効の隠しオプション `-preserve-ll-uselistorder` がある［18.1 ソース確認済み：`llvm/tools/llvm-dis/llvm-dis.cpp` などの `cl::init(false), cl::Hidden`］。Clang には use list の順序を保存する cc1 のオプション `-emit-llvm-uselists` があり、`.ll` の出力に使う `PrintModulePass` にその値が渡される［18.1 ソース確認済み：`clang/include/clang/Driver/Options.td` と `clang/lib/CodeGen/BackendUtil.cpp`］。ドライバがこのオプションを自動で付けるのはビットコードを出力する場合だけで、`-S -emit-llvm` では付けない［18.1 ソース確認済み：`clang/lib/Driver/ToolChains/Clang.cpp` の `if (JA.getType() == types::TY_LLVM_BC)`］。したがって Clang 18.1.3 は、既定では `.ll` に use list の指定を出力しないが、`-Xclang -emit-llvm-uselists` を付けると出力する［Clang 18.1.3 で確認済み：関数内に `; uselistorder directives` と `uselistorder` の行が出力される］。

**出現する場所**は 2 つある。

| 場所 | LLVM 18.1 の出力 | 変換後の要素 |
|---|---|---|
| 関数内 | すべての基本ブロックの後、`}` の前に、空行と `; uselistorder directives` に続けて、行頭に空白 2 つを付けて出力する。`uselistorder` のみが現れる | `<define>` の最後の `<block>` の後、`<Function_Attrs>` の前の `<uselistorders>` |
| モジュールレベル | すべての関数の後に出力する。`uselistorder` と `uselistorder_bb` の両方が現れる | ルート直下のセクション要素 `<uselistorders>` |

いずれも［18.1 ソース確認済み：`printFunction` の `printUseLists(F)` と `printModule`、`printUseListOrder`］。

LangRef の構文の行は `uselistorder_bb @function, %block { <order-indexes> }` と `%block` の後のカンマを欠いているが、LLVM 18.1.3 の IRパーサはこの位置にカンマを要求する［18.1 ソース確認済み：`parseUseListOrderBB` の `expected comma in uselistorder_bb directive`］。本仕様は IRパーサに従い、カンマのある形を扱う。

`uselistorder_bb` が関数内に現れないのは、`printUseListOrder` が関数内では基本ブロックも通常の `uselistorder` として出力するためである［18.1 ソース確認済み］。

**`uselistorder 型 値, { 番号, ... }`** の対象は任意の値であり、型付きで出力される［18.1 ソース確認済み：`writeOperand(V, true)`］。型と値を `<type>` と `<value>` に分ける。`<type>` は 7.10 節の規則で記述し（`{ ptr, i32 }` は `<type>` の中の `<structure>`、`ptr addrspace(1)` は `<type>ptr</type><addrspace>1</addrspace>`）、`<value>` は 9.5 節の規則で記述する（`getelementptr (...)` などの定数式は `<value>` の中の定数式の要素）。関数やグローバル変数を値として参照するときの型はポインタ型であり［18.1 ソース確認済み：`getGlobalVal` はポインタ型でない参照をエラーとする］、関数の戻り値の型ではない。

**`uselistorder_bb @関数, %ブロック, { 番号, ... }`** の対象は基本ブロックであり、`@関数` はそのブロックが属する関数を示す［18.1 ソース確認済み：`BB->getParent()` とブロックを型なしで出力する］。関数を `<func_name>`、ブロックを `<block_ref>` とする。基本ブロックの中身を表す `<define>` の `<block>`（8 章）と区別するため、ブロックへの参照は `<block_ref>` とする。`blockaddress`（9.5 節）も同じ要素名を用いる。

`{ ... }` の中の番号は、書かれた順に `<indices>` の中の `<index>` とする。番号は対象の値の各 use に割り当てる番号であり、use list はこの番号で並べ替えられる［公式資料で確認済み：LLVM 18.1.3 LangRef（Use-list Order Directives）］。番号は 2 個以上である［18.1 ソース確認済み：`assert(Shuffle.size() >= 2)`］。

```xml
<!-- 関数内:  uselistorder ptr %p, { 1, 0 } -->
<define>
  ...
  <block>...</block>
  <uselistorders>
    <uselistorder>
      <type>ptr</type>
      <value>%p</value>
      <indices><index>1</index><index>0</index></indices>
    </uselistorder>
  </uselistorders>
  <Function_Attrs/>
</define>

<!-- モジュールレベル:  uselistorder_bb @f, %bb, { 1, 0 } -->
<uselistorders>
  <uselistorder_bb>
    <func_name>@f</func_name>
    <block_ref>%bb</block_ref>
    <indices><index>1</index><index>0</index></indices>
  </uselistorder_bb>
</uselistorders>
```

`; uselistorder directives` はコメントであり、3.1 節の規則により、直後の `<uselistorder>` の直前に `<comment>` として置かれる。

---

## 7. 型の記述

型は、その形に応じて、次の 5 つの要素のうちちょうど 1 つで記述する。本仕様では、この 5 つの要素を**コア型要素**と呼ぶ。

| 形 | 要素 |
|---|---|
| スカラ | `<var>` |
| 配列 | `<array>` |
| ベクトル | `<vector>` |
| 構造体（名前付きの型、または名前の無い構造体） | `<structure>` |
| パック構造体（名前付きの型、または名前の無いパック構造体） | `<packed_structure>` |

配列の要素数は掛け合わせない。次元ごとの情報をそのまま残す。

### 7.1 コア型の決定

対象の型が `[N x T]` であれば、`N` を次元として記録し、`T` に進む。これを配列でなくなるまで繰り返す。

停止した時点で残った型が**コア型**であり、記録した次元の列を**次元列**と呼ぶ。

名前付きの型（`%class.bm1` など）は定義に置き換えず、そのままコア型とする。コア型が名前付きの型であれば `<structure><type>%class.bm1</type></structure>` となり、その型がパック構造体であれば `<packed_structure><type>…</type></packed_structure>` となる（5.5 節）。名前の無い構造体（`{ ... }`）はフィールドの数に関わらず中に進まず、`<structure>` の中にメンバーを並べる。パック構造体（`<{ ... }>`）は別のコア型要素 `<packed_structure>` とし（5.2 節）、その中にメンバーを並べる。ベクトル `<N x T>` も繰り返しの対象ではないため、そこで停止してコア型となる。

次元列が空でなければ配列であり、7.2 節の形を取る。空であればコア型そのものが 7.3 から 7.5 節のいずれかの形を取る。

### 7.2 配列

`<array>` の中に、次元列を並べた `<len_info>` と、要素の型を表す `<type>` を置く。`<len_info>` の後は常に `<type>` である。

```xml
<!-- [10 x [10 x [6 x double]]] -->
<array>
  <len_info>
    <len>10</len>
    <len>10</len>
    <len>6</len>
  </len_info>
  <type>double</type>
</array>
```

`<len_info>` の子要素は `<len>` のみである。連なる次元は入れ子にせず 1 つの `<len_info>` に並べる。要素型は `<len_info>` の中ではなく、続く `<type>` が表す。

コア型がスカラであれば `<type>` の中身はその型の文字列である。コア型がベクトルや構造体（名前付きの型、パック構造体を含む）であれば、そのコア型要素を `<type>` の中に置く。

```xml
<!-- [3 x <4 x float>] -->
<array>
  <len_info>
    <len>3</len>
  </len_info>
  <type>
    <vector>
      <len>4</len>
      <type>float</type>
    </vector>
  </type>
</array>
```

`alloca` の要素数オペランドは、最も外側の次元として `<len_info>` の先頭に加える（10.3 節）。要素数オペランドは型を伴って書かれるため、その型を `<len>` の `type` 属性に入れる。

要素数が整数リテラルでない場合は、その `<len>` に `dynamic="true"` を付ける。次元ごとの情報なので、`<len_info>` ではなく `<len>` の属性とする。

```xml
<!-- alloca [3 x i32], i32 %n -->
<array>
  <len_info>
    <len type="i32" dynamic="true">%n</len>
    <len>3</len>
  </len_info>
  <type>i32</type>
</array>
```

属性が無い `<len>` は整数リテラルである。LLVM の配列型 `[N x T]` の `N` は必ず符号なし整数リテラルである［18.1 ソース確認済み：`parseArrayVectorType`］ため、`dynamic="true"` が現れるのは `alloca` の要素数オペランドに由来する最外次元のみである。

整数リテラルは 10 進で書かれたものも 16 進で書かれたもの（`u0x10`）も、書かれたとおりに `<len>` に入れる（18.6 節）。

`alloca` の要素数オペランドは、他のオペランドと同じく値である。LLVM 18.1 の IRパーサは要素数を `parseTypeAndValue` で読み、整数型であることだけを確かめる［18.1 ソース確認済み：`parseAlloc` の `element count must have integer type`］ため、定数式も書ける。要素数が定数式の場合は、`<len>` の中身を 9.5 節の規則で記述し、定数式の要素を置く。`ConstantInt` でない要素数を持つ `alloca` は大きさが実行時に決まる alloca と同じに扱われる［18.1 ソース確認済み：`AllocaInst::isStaticAlloca` は要素数が `ConstantInt` でなければ false を返す］ので、`dynamic="true"` を付ける。

```xml
<!-- %0 = alloca i8, i64 ptrtoint (ptr @d to i64), align 16 -->
<alloca>
  <output>%0</output>
  <array>
    <len_info>
      <len type="i64" dynamic="true">
        <ptrtoint>
          <type>ptr</type>
          <input>@d</input>
          <to>
            <type>i64</type>
          </to>
        </ptrtoint>
      </len>
    </len_info>
    <type>i8</type>
  </array>
  <align>16</align>
  <metadata/>
</alloca>
```

### 7.3 スカラ

スカラ型は、`<type>` の中に型名の文字列として入れる。これは、`<var>` の中、配列とベクトルの要素型（7.2 節、7.4 節）、命令のオペランドの `<type>`（7.10 節）のいずれでも同じである。

コア型要素としては、`<var>` を置き、その中に `<type>` を入れる。次元が無いため `<len_info>` は出力しない。

```xml
<!-- double -->
<var><type>double</type></var>
```

`<var>` はコア型要素が期待される位置に現れる。構造体のメンバもコア型要素の位置であるため、スカラのメンバは `<var>` で囲む。

ターゲット拡張型 `target("名前", ...)` は、スカラ型と同じく `<type>` の位置に置くが、文字列ではなく、`<type>` の中に `<target_ext>` を置いて表す。LLVM 18.1.3 の LangRef は、ターゲット拡張型を Single Value Types の 1 つとして説明しており、名前と、省略できる型の引数と整数の引数を持ち、型の引数は整数の引数より前に置くとしている［公式資料で確認済み：LLVM 18.1.3 LangRef（Target Extension Type）］。LLVM 18.1 の IR出力処理は、ターゲット拡張型を `target("名前"` に続けて型の引数と整数の引数を `, ` で区切って並べ、`)` で閉じた形で出力する［18.1 ソース確認済み：`TypePrinting::print` の `Type::TargetExtTyID`］。

`<target_ext>` の中には、次の要素をこの順に置く。

| 要素 | 内容 |
|---|---|
| `<name>` | 名前。引用符を除いて入れる（6.3 節の `section` などと同じ） |
| `<type_params>` | 型の引数。引数ごとにコア型要素を 1 つずつ、書かれた順に置く。型の引数が無ければ出力しない |
| `<int_params>` | 整数の引数。1 つずつ `<int>` に入れて、書かれた順に並べる。整数の引数が無ければ出力しない |

型の引数には任意の型を書ける［18.1 ソース確認済み：`parseTargetExtType` は型の引数を `parseType(TypeParam, /*AllowVoid=*/true)` で読む］。型の引数はコア型要素で表すため、アドレス空間（本節）、配列（7.2 節）、名前付きの型（5.5 節）の規則がそのまま当てはまる。`void` は `<var><type>void</type></var>` とする。

名前が引用符で囲まれた文字列でないもの、型の引数が整数の引数より後にあるもの、型としても符号なし整数としても読めない引数を持つものは、LLVM 18.1 の IRパーサが受け付けない［18.1 ソース確認済み：`parseTargetExtType` は名前を `parseStringConstant` で読み、整数の引数の後に型が来ると `expected uint32 param` のエラーとし、それ以外の引数は `parseType` で読む］。本仕様ではこれらを誤った入力とし、変換器はエラーとして変換を中止する（18.5 節）。たとえば LLVM 18.1 の IR出力処理は、型の引数が名前付きの型であるとき `target("x", %struct.S = type { i32 })` のように型の定義の形で出力するが、この出力は LLVM 18.1 の IRパーサが受け付けない［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` で往復させた出力を `llvm-as` に通すと `expected ')' in target extension type` のエラーになる］ため、誤った入力となる。

```xml
<!-- target("spirv.Image", i8, 1) -->
<var>
  <type>
    <target_ext>
      <name>spirv.Image</name>
      <type_params>
        <var><type>i8</type></var>
      </type_params>
      <int_params>
        <int>1</int>
      </int_params>
    </target_ext>
  </type>
</var>

<!-- target("x", ptr addrspace(1), 3, 7) -->
<var>
  <type>
    <target_ext>
      <name>x</name>
      <type_params>
        <var>
          <type>ptr</type>
          <addrspace>1</addrspace>
        </var>
      </type_params>
      <int_params>
        <int>3</int>
        <int>7</int>
      </int_params>
    </target_ext>
  </type>
</var>
```

アドレス空間を持つのはポインタ型だけである。LLVM 18.1.3 の LangRef は、アドレス空間をポインタ型が持つ属性として説明している［公式資料で確認済み：LLVM 18.1.3 LangRef（Pointer Type）］。LLVM 18.1 の IRパーサが型の中で `addrspace` を読むのも、`ptr` の後と、下記の型付きポインタの中だけである［18.1 ソース確認済み：`parseType` の `Type ::= ptr ('addrspace' '(' uint32 ')')?` と `Type ::= Type 'addrspace' '(' uint32 ')' '*'`］。アドレス空間 0 以外のポインタ型 `ptr addrspace(N)` は、`<type>` に `ptr` を入れ、その直後に `<addrspace>` を置いて N を入れる。これは、ポインタ型が `<type>` に入るすべての位置（`<var>` の中、配列の要素型、ベクトルの要素型、7.10 節の `<type>` など）で同じである。アドレス空間 0 の `ptr` に `<addrspace>` は付けない。LLVM 18.1 の IR出力処理はアドレス空間 0 のポインタ型を `ptr` とだけ出力し、それ以外を `ptr addrspace(N)` と出力する［18.1 ソース確認済み：`TypePrinting::print` は `if (unsigned AddressSpace = PTy->getAddressSpace())` のときだけ ` addrspace(N)` を付ける］。

```xml
<!-- ptr addrspace(1) -->
<var>
  <type>ptr</type>
  <addrspace>1</addrspace>
</var>
```

**型付きポインタ**（`i8*`、`[4 x i32]*`、`%T addrspace(1)*` のように、指す先の型を書いたポインタ型）は、LLVM 18.1 の IR に含まれない。LLVM 18.1.3 の LangRef は、型付きポインタを LLVM 15 より前のポインタ型の書き方として説明している［公式資料で確認済み：LLVM 18.1.3 LangRef（Pointer Type）の「Prior to LLVM 15, pointer types also specified a pointee type, such as `i8*` …」］。LLVM 18.1 の IRパーサは、古いファイルのためにこれを受け付けて `ptr` として読む［18.1 ソース確認済み：`parseType` は `Type '*'` を `PointerType::getUnqual` で読む］が、本仕様は LLVM 18.1 の IR だけを対象とするため、型付きポインタを誤った入力とし、変換器はエラーとして変換を中止する（18.5 節）。LLVM 18.1 の IR では、文字列とコメントの外にある `*` は型付きポインタの `*` だけである［18.1 ソース確認済み：`LLLexer.cpp` が `*` を字句 `lltok::star` とし、`LLParser.cpp` がこれを受け付けるのは `parseType` の型付きポインタの箇所だけである（`ptr*` はエラーとする）］。そこで変換器は、文字列とコメントの外に `*` がある入力をエラーとする。

### 7.4 ベクトル

`<vector>` の中に `<len>` と `<type>` を直接置く。LLVM のベクトルの要素型は整数・浮動小数点・ポインタ型のいずれかである［公式資料で確認済み：LLVM 18.1.3 LangRef（Vector Type）］ため、この形以上に入れ子になることはない。配列と異なり `<len_info>` は用いない。

```xml
<!-- <4 x float> -->
<vector>
  <len>4</len>
  <type>float</type>
</vector>
```

スケーラブルベクトル `<vscale x N x T>` の要素数は N そのものではなく N × vscale であり、vscale はコンパイル時には不明な正の整数で、実行時にはすべてのスケーラブルベクトルで同じ値になる［公式資料で確認済み：LLVM 18.1.3 LangRef（Vector Type）］。スケーラブルベクトルでは、`<len>` に `vscale="true"` を付ける［18.1 ソース確認済み：`parseArrayVectorType` が `vscale x` を受け付ける］。`dynamic="true"`（7.2 節）と同じく「`<len>` の内容がそのままの要素数ではない」ことを表す属性である。

```xml
<!-- <vscale x 4 x i32> -->
<vector>
  <len vscale="true">4</len>
  <type>i32</type>
</vector>
```

属性の無い `<len>` を持つ `<vector>` は固定長である。

要素型が `ptr addrspace(N)` の場合は、7.3 節の規則により `<type>` の直後に `<addrspace>` を置く。

```xml
<!-- <2 x ptr addrspace(3)> -->
<vector>
  <len>2</len>
  <type>ptr</type>
  <addrspace>3</addrspace>
</vector>
```

### 7.5 構造体

`<structure>` の中に、フィールドごとの記述を並べる。`<structure>` の直接の子要素 1 つが 1 メンバに対応するため、メンバを包む要素は設けない。各メンバは本章の規則を再帰的に適用して記述する。スカラのメンバは 7.3 節のとおり `<var>` で表される。

```xml
<!-- { [8 x i32], [8 x i32] } -->
<structure>
  <array>
    <len_info><len>8</len></len_info>
    <type>i32</type>
  </array>
  <array>
    <len_info><len>8</len></len_info>
    <type>i32</type>
  </array>
</structure>
```

```xml
<!-- { [8 x i32], <4 x float>, double } -->
<structure>
  <array>
    <len_info><len>8</len></len_info>
    <type>i32</type>
  </array>
  <vector>
    <len>4</len>
    <type>float</type>
  </vector>
  <var><type>double</type></var>
</structure>
```

構造体が構造体を含む場合も同様に入れ子になる。

```xml
<!-- { { i32, i8 }, [2 x [3 x i16]] } -->
<structure>
  <structure>
    <var><type>i32</type></var>
    <var><type>i8</type></var>
  </structure>
  <array>
    <len_info><len>2</len><len>3</len></len_info>
    <type>i16</type>
  </array>
</structure>
```

### 7.6 初期化子の配置

**初期化子**とは、グローバル変数の定義で型の後に書く、そのグローバル変数の初めの値である。たとえば `@g = global i32 5` の `5` や、`@a = global [2 x i32] [i32 1, i32 2]` の `[i32 1, i32 2]` が初期化子である。

初期化子を持つのはグローバル変数の定義だけである。LLVM 18.1.3 の LangRef は、グローバル変数の定義は初期化されなければならず、他の翻訳単位にあるグローバル変数を宣言する場合は初期化子を持たないとしている［公式資料で確認済み：LLVM 18.1.3 LangRef（Global Variables）］。したがって、`@e = external global i32` のような宣言には初期化子が無い。関数、alias、ifunc も初期化子を持たない（alias の `<aliasee>` と ifunc の `<resolver>` は初期化子ではない。11 章）。

初期化子は、グローバル変数の型を表すコア型要素の**中**に置く。スカラであれば `<var>` の中に `<value>` として置く。配列などの集約定数は、要素ごとに分けて `<value_info>` の中に並べる（11.1 節）。

```xml
<!-- @g = global i32 5 -->
<var>
  <type>i32</type>
  <value>5</value>
</var>

<!-- @e = external global i32 （宣言なので初期化子は無い） -->
<var>
  <type>i32</type>
</var>
```

命令のオペランドや関数の `prefix` / `prologue`（6.3 節）に書かれた集約定数（配列・構造体・ベクトルの定数）は初期化子ではないが、同じ形でコア型要素の中に値を置く（9.5 節）。

要素の無い集約定数 `[]`、`{}`、`<{}>` は、LLVM 18.1 の IR出力処理が出力する形と同じ XML にする。IR出力処理は、要素の無い配列の定数を `undef`、メンバーの無い構造体の定数を `zeroinitializer` と出力する［Clang 18.1.3 で確認済み：`[0 x i32] []`、`{} {}`、`<{}> <{}>` を `llvm-as` と `llvm-dis` に通すと、それぞれ `[0 x i32] undef`、`{} zeroinitializer`、`<{}> zeroinitializer` になる］。そこで `[]` は `undef`、`{}` と `<{}>` は `zeroinitializer` と書かれた場合と同じ XML にする。

ベクトル定数 `<T a, T b, ...>` は、`<vector>` の中に `<value_info>` を置き、その中に要素ごとのコア型要素を並べて値を入れる。配列の最も内側の段（11.1 節）と同じ形である。

```xml
<!-- @v = global <2 x i32> <i32 7, i32 8> -->
<vector>
  <len>2</len>
  <type>i32</type>
  <value_info>
    <var>
      <type>i32</type>
      <value>7</value>
    </var>
    <var>
      <type>i32</type>
      <value>8</value>
    </var>
  </value_info>
</vector>
```

**定数式**とは、`ptrtoint (ptr @g to i64)` や `getelementptr inbounds ([4 x i32], ptr @a, i64 0, i64 1)` のように、命令と同じ演算を定数に対して行う式である。値を書く位置に、定数として書ける。LLVM 18.1.3 の LangRef は、定数式を、他の定数を使った式を定数として使えるようにするもので、副作用の無い演算を含められるとしている［公式資料で確認済み：LLVM 18.1.3 LangRef（Constant Expressions）］。

初期化子や集約定数の要素の値が定数式の場合は、`<value>` の中に、演算の opcode を要素名とする定数式の要素を置く。定数式の要素は、同じ名前の命令と同じ子要素を持つが、結果を持たないので `<output>` は持たない（9.5 節）。

```xml
<!-- @p = global i64 ptrtoint (ptr @g to i64) -->
<var>
  <type>i64</type>
  <value>
    <ptrtoint>
      <type>ptr</type>
      <input>@g</input>
      <to>
        <type>i64</type>
      </to>
    </ptrtoint>
  </value>
</var>
```

### 7.7 適用箇所

コア型要素で型を記述するのは次の箇所である。

| 要素 | 対象の型 |
|---|---|
| `<alloca>` | 確保する型 |
| `<getelementptr>` | source element type |
| `<load>` | 読み出す値の型 |
| `<store>` | 書き込む値の型 |
| `<global>` | グローバル変数の型（`alias` は 11 章の規則による） |

これらはいずれもメモリ上のオブジェクトの形を表す位置であり、コア型要素を直接置く。それ以外の、`<type>` などの要素で型を表す位置は、7.10 節の規則で記述する。

型定義 `<ident_struct>` の `<members>` の中も、同じコア型要素で記述する（5 章）。メンバーに名前付きの型が現れた場合も、型名のまま `<structure><type>…</type></structure>` とする。

### 7.8 変換例

以下は `alloca` に与えた型と、そこから生成される記述の対応である。いずれも本仕様に従った変換結果である。

**スカラ** — `alloca double`

型全体がスカラなので `<var>` が付く。`<len_info>` は無い。

```xml
<var>
  <type>double</type>
</var>
```

**1 次元配列** — `alloca [64 x double]`

次元が 1 つ記録されるので `<array>` になる。中のスカラは `<type>` のみで `<var>` は付かない。

```xml
<array>
  <len_info>
    <len>64</len>
  </len_info>
  <type>double</type>
</array>
```

**多次元配列** — `alloca [10 x [10 x [6 x double]]]`

次元は掛け合わせず、外側から順に 1 つの `<len_info>` に並べる。

```xml
<array>
  <len_info>
    <len>10</len>
    <len>10</len>
    <len>6</len>
  </len_info>
  <type>double</type>
</array>
```

**名前付きの型** — `alloca %class.bm1`（`%class.bm1 = type { [64 x double] }`）

名前付きの型は定義に展開せず、型名を残す（5.5 節）。フィールドが 1 つだけの構造体でも同じである。

```xml
<structure>
  <type>%class.bm1</type>
</structure>
```

**名前付きの型の配列** — `alloca [2 x %struct.P]`

```xml
<array>
  <len_info>
    <len>2</len>
  </len_info>
  <type>
    <structure>
      <type>%struct.P</type>
    </structure>
  </type>
</array>
```

**ベクトル** — `alloca <4 x float>`

`<len_info>` を使わず、`<vector>` に `<len>` と `<type>` を直接置く。

```xml
<vector>
  <len>4</len>
  <type>float</type>
</vector>
```

**スケーラブルベクトル** — `alloca <vscale x 4 x i32>`

`<len>` に `vscale="true"` が付く。固定長の `<4 x i32>` とはこの属性の有無で区別される。

```xml
<vector>
  <len vscale="true">4</len>
  <type>i32</type>
</vector>
```

**ベクトルの配列** — `alloca [3 x <4 x float>]`

配列の次元は `<array>` 側、ベクトルの要素数は `<vector>` 側に入る。両者が別の要素に分かれているため、3 と 4 のどちらが配列の次元かが区別できる。

```xml
<array>
  <len_info>
    <len>3</len>
  </len_info>
  <type>
    <vector>
      <len>4</len>
      <type>float</type>
    </vector>
  </type>
</array>
```

**名前の無い構造体** — `alloca { [8 x i32], [8 x i32] }`

`<structure>` の中にメンバーを並べる。直接の子要素 1 つが 1 メンバである。

```xml
<structure>
  <array>
    <len_info>
      <len>8</len>
    </len_info>
    <type>i32</type>
  </array>
  <array>
    <len_info>
      <len>8</len>
    </len_info>
    <type>i32</type>
  </array>
</structure>
```

**名前の無いパック構造体** — `alloca <{ i8, i32 }>`

`<packed_structure>` の中にメンバーを並べる。名前付きのパック構造体（`%struct.Pk = type <{ i8, i32 }>`）を参照する箇所は `<packed_structure><type>%struct.Pk</type></packed_structure>` となる。

```xml
<packed_structure>
  <var><type>i8</type></var>
  <var><type>i32</type></var>
</packed_structure>
```

**混在した構造体** — `alloca { [8 x i32], <4 x float>, double }`

メンバごとに形が異なってよい。第 3 メンバはスカラなので `<var>` で表される。`<array>` の中の `i32` に `<var>` が付かないのと対照的である。

```xml
<structure>
  <array>
    <len_info>
      <len>8</len>
    </len_info>
    <type>i32</type>
  </array>
  <vector>
    <len>4</len>
    <type>float</type>
  </vector>
  <var><type>double</type></var>
</structure>
```

**入れ子の構造体** — `alloca { { i32, i8 }, [2 x [3 x i16]] }`

メンバが構造体であれば `<structure>` が入れ子になる。

```xml
<structure>
  <structure>
    <var><type>i32</type></var>
    <var><type>i8</type></var>
  </structure>
  <array>
    <len_info>
      <len>2</len>
      <len>3</len>
    </len_info>
    <type>i16</type>
  </array>
</structure>
```

**要素数オペランド付き** — `alloca i32, i32 4`

要素数は最も外側の次元として扱われるため配列になる。要素数を伴わない `alloca i32` が `<var>` になるのと対照的である。要素数の型は `type` 属性に入る。

```xml
<array>
  <len_info>
    <len type="i32">4</len>
  </len_info>
  <type>i32</type>
</array>
```

**要素数が定数でない場合** — `alloca double, i32 %n`

形は同じで、`<len>` の内容がレジスタ参照になり、`dynamic="true"` が付く。

```xml
<array>
  <len_info>
    <len type="i32" dynamic="true">%n</len>
  </len_info>
  <type>double</type>
</array>
```

確保する型自体が配列であれば、動的な次元と静的な次元が混在する。属性なので、どの次元に掛かるかは一意である。

```xml
<!-- alloca [3 x i32], i32 %n -->
<array>
  <len_info>
    <len type="i32" dynamic="true">%n</len>
    <len>3</len>
  </len_info>
  <type>i32</type>
</array>
```

### 7.9 要約表

| IR の型 | コア型要素 | `<len_info>` |
|---|---|---|
| `double` | `<var>` | 無し |
| `[64 x double]` | `<array>` → `<type>double</type>` | `64` |
| `[10 x [10 x [6 x double]]]` | `<array>` → `<type>double</type>` | `10 10 6` |
| `{ [64 x double] }` | `<structure>` → `<array>` | メンバに `64` |
| `<{ i8, i32 }>` | `<packed_structure>` → `<var>` × 2 | 無し |
| `%struct.Pk`（パック構造体の型名） | `<packed_structure>` → `<type>%struct.Pk</type>` | 無し |
| `%class.bm1` | `<structure>` → `<type>%class.bm1</type>` | 無し |
| `[2 x %struct.P]` | `<array>` → `<type>` → `<structure>` → `<type>%struct.P</type>` | `2` |
| `<4 x float>` | `<vector>` | 無し（`<len>4</len>` を直接持つ） |
| `<vscale x 4 x i32>` | `<vector>` | 無し（`<len vscale="true">4</len>` を直接持つ） |
| `[3 x <4 x float>]` | `<array>` → `<type>` → `<vector>` | `3` |
| `{ [8 x i32], [8 x i32] }` | `<structure>` → `<array>` × 2 | メンバごとに `8` |
| `{ [8 x i32], <4 x float>, double }` | `<structure>` → `<array>` `<vector>` `<var>` | 第 1 メンバのみ `8` |
| `{ { i32, i8 }, [2 x [3 x i16]] }` | `<structure>` → `<structure>` `<array>` | 第 2 メンバが `2 3` |
| `alloca i32, i32 4` | `<array>` → `<type>i32</type>` | `4`（`type="i32"`） |
| `alloca [3 x i32], i32 4` | `<array>` → `<type>i32</type>` | `4`（`type="i32"`）、`3` |
| `alloca double, i32 %n` | `<array>` → `<type>double</type>` | `%n`（`type="i32"`、`dynamic="true"`） |
| `alloca [3 x i32], i32 %n` | `<array>` → `<type>i32</type>` | `%n`（`type="i32"`、`dynamic="true"`）、`3` |

### 7.10 `<type>` などの型の位置

7.7 節の表に挙げた箇所以外では、型を `<type>` 要素の中に記述する。演算命令やキャストの `<type>`、比較・`phi`・`select`・終端命令の `<type>`、関数の戻り値と引数の `<type>`、呼び出しの戻り値の `<type>`、オペランドの `<type>`、`landingpad` の型、`prologue` などの定数の型が該当する。

`<type>` の中身は、型の形によって次のように書く。`<array>` の要素型（7.2 節）と同じ規則である。

| 型 | `<type>` の中身 |
|---|---|
| スカラ | 型の文字列（`<type>i32</type>`） |
| `ptr addrspace(N)` | `<type>ptr</type>` とし、直後に `<addrspace>N</addrspace>` を置く（7.3 節） |
| 配列 | `<array>`（7.2 節） |
| ベクトル | `<vector>`（7.4 節） |
| 名前付きの型、名前の無い構造体 | `<structure>`（7.5 節、5.5 節） |
| パック構造体 | `<packed_structure>` |

```xml
<!-- %e = extractvalue { i32, i8 } %agg, 0  の <type> -->
<type>
  <structure>
    <var><type>i32</type></var>
    <var><type>i8</type></var>
  </structure>
</type>

<!-- %q = addrspacecast ptr addrspace(1) %p to ptr  の <type> -->
<type>ptr</type>
<addrspace>1</addrspace>
```

`<type>` 以外の要素名で型を表す位置も、その要素の中に `<type>` を置き、同じ規則で記述する。キャストの変換先 `<to>`（10.2 節）と `va_arg` の結果の型 `<result_type>`（10.17 節）がこれに当たる。

```xml
<!-- ... to ptr addrspace(3) -->
<to>
  <type>ptr</type>
  <addrspace>3</addrspace>
</to>
```

呼び出しの明示的な関数型 `(ptr, ...)` は、`<func_type>` の中の `<args>` に、引数の型ごとの `<arg>` と可変長引数の `<vararg/>` を並べる（10.7 節）。各 `<arg>` の型も本節の規則で記述する。

---

## 8. 基本ブロック

`<define>` の直下に `<block>` が並ぶ。

```xml
<block>
  <label>
    <name>then</name>
  </label>
  <comment> preds = %2</comment>
  <body>
    ...命令...
  </body>
</block>
```

`<label>` は必ず存在する。ラベルを持たない暗黙の entry ブロックでは `<label/>` と空になる。

関数の定義は `{`、1 つ以上の基本ブロック、`}` からなり、各基本ブロックは終端命令（`ret` `br` `switch` など、10 章）で終わる。関数内の `uselistorder`（6.5 節）は、最後の基本ブロックの終端命令より後に置く。LangRef は、関数の定義が基本ブロックの並びを含み、各基本ブロックが終端命令で終わること、`uselistorder` が最後の基本ブロックの終端命令の後に現れなければならないことを定めている［公式資料で確認済み：LLVM 18.1.3 LangRef（Functions、Terminator Instructions、Use-list Order Directives）］。LLVM 18.1 の IRパーサも同じである［18.1 ソース確認済み：`parseFunctionBody` は 1 つ以上のブロックを要求し（`function body requires at least one basic block`）、ブロックを読んだ後は `}` まで `uselistorder` だけを読む（`expected uselistorder directive`）。`parseBasicBlock` は終端命令まで命令を読む（`expected instruction opcode`）。ファイルの末尾に達すれば `found end of file when expecting more instructions`］。次の形は、誤った入力として変換を中止する（18.5 節）。

- 終端命令で終わらないブロック（終端命令の前にラベルの行があるもの、最後のブロックが終端命令で終わらないもの）
- ブロックの無い関数（`define void @f() {` と `}` の間に命令が無いもの）
- 関数内の `uselistorder` の後にある命令・ラベル
- `}` の無い関数

LLVM 18.1 の IR出力処理がラベルの行に付ける `; preds = ...`（前のブロックの一覧）は、ほかのコメントと同じく `<comment>` として `<label>` の直後に置く（3.1 節）［18.1 ソース確認済み：`printBasicBlock` は、entry ブロック以外のラベルの行に `;` と ` preds = ` に続けて前のブロックを出力する。前のブロックが無ければ ` No predecessors!` を出力する］。LLVM はコメントを読まないため、このコメントは IR の意味に関わらず、手で書いた `.ll` では実際の前のブロックと食い違うこともある。前のブロックは、分岐命令（10.8 節）の分岐先から求める。

entry ブロック以外でラベル行が無いブロックは、終端命令の次の命令から始まる。LLVM 18.1.3 の LangRef は、ラベル名が書かれていないブロックには、名前の無い値と同じ番号の列から次の番号が暗黙のラベルとして付くとしている［公式資料で確認済み：LLVM 18.1.3 LangRef（Functions）］。LLVM 18.1 の IR出力処理は、名前の無いブロックのうち entry ブロック以外に `2:` のような番号のラベルを出力する［18.1 ソース確認済み：`printBasicBlock` は名前の無いブロックのうち entry ブロック以外に `Slot << ":"` を出力する］。そこで、ラベル行が無いブロックの `<name>` には、この暗黙の番号を入れる。番号は、名前の無い引数、ラベルの無い entry ブロック、`%N =` の命令と名前を書かずに値を作る命令（9.1 節）、番号のラベルの順に数える。XML は、IR出力処理が出力する形の場合と同じになる。古い形式の `; <label>:N` は、コメントとして扱う（3.1 節）。

複数行にまたがる命令（`switch` のテーブル、`invoke` の `to label ... unwind ...` の継続行、`landingpad` の `cleanup` 句など）は 1 つの命令として結合してから変換する。`switch` の表、`invoke` と `callbr` の `to` 以降、`landingpad` の句がそれぞれ改行して出力されることは［18.1 ソース確認済み］。

---

## 9. 命令の共通構造

全ての命令要素は次の順序に従う。

```
<opcode>
  <output/>          結果レジスタ（結果の値を持つ命令のみ。store では書き込み先、10.5 節）
  <flag/>            nuw / nsw とその他のフラグ（9.2 節、書かれている場合のみ、IR出力処理の出力順）
  ...opcode 固有の要素...
  <syncscope/>       同期スコープ（該当命令のみ）
  <seq_cst/>         アトミック順序（該当命令のみ）
  <attrs/>           属性グループ参照（9.3 節）
  <metadata/>        メタデータ添付（9.4 節）
</opcode>
```

### 9.1 `<output>`

原則として `%3 = ...` の左辺、すなわち命令の結果を入れるレジスタである。結果の値を持たない命令、すなわち `%x =` の左辺を持たない命令（`store`［公式資料で確認済み：LLVM 18.1.3 LangRef（`store` の構文に `yields void` とある）］、`ret`、`br` など）では、左辺としての `<output>` は出力しない。型が `void` の命令に左辺を書くことはできない［18.1 ソース確認済み：`LLParser.cpp` は `instructions returning void cannot have a name` というエラーにする］。

値を作る命令が `%x =` を書かずに書かれている場合（`add i32 %0, %1` だけの行など）、その結果には名前の無い値の次の番号が付く。LLVM 18.1 の IR出力処理はこれを `%3 = add i32 %0, %1` のように番号で出力する［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` で往復させると番号付きの左辺が出力される］ので、その番号を `<output>` に入れる（8 章）。

```xml
<!-- define i32 @f(i32 %0, i32 %1) { の最初のブロックにある  add i32 %0, %1
     ラベルの無い最初のブロックが %2 なので、結果は %3 になる -->
<add>
  <output>%3</output>
  <type>i32</type>
  <input1>%0</input1>
  <input2>%1</input2>
  <metadata/>
</add>
```

ここでいう「結果の値」は命令自身の結果であり、関数の戻り値とは別である。`ret i32 %8` は呼び出し元に `%8` を返すが、命令としての結果は持たないので `<output>` は出力しない。

ただし `store` は例外である。`store` は結果の値を持たない代わりに、メモリ上の書き込み先（格納先のポインタ）を `<output>` に入れる（10.5 節）。`<output>` を左辺以外の意味で使うのは `store` だけである。

### 9.2 `<flag>` とその他のフラグ

命令に付く**最適化の情報**のフラグは、`<flag>` の子要素の空要素として出力する。最適化の情報とは、LLVM 18.1 の IR出力処理が 1 つの関数でまとめて出力するフラグ、すなわち fast-math フラグ（`fast` `reassoc` `nnan` `ninf` `nsz` `arcp` `contract` `afn`）、`nuw` `nsw`、`exact`、`disjoint`、`inbounds`、`nneg` である［18.1 ソース確認済み：`AsmWriter.cpp` の `WriteOptimizationInfo`］。演算の前提を表す印であり、このうち fast-math フラグの `nnan` `ninf` と、`nuw` `nsw` `exact` `disjoint` `inbounds` `nneg` は、取り除いても正しい IR であり続けるフラグとして扱われる［18.1 ソース確認済み：`Instruction.cpp` の `dropPoisonGeneratingFlags`］。

```xml
<!-- %7 = add nuw nsw i32 %5, 1 -->
<add>
  <output>%7</output>
  <flag>
    <nuw/>
    <nsw/>
  </flag>
  <type>i32</type>
  ...
```

- `<flag>` は最適化の情報のフラグが書かれている場合にだけ出力する。1 つも無い場合は `<flag>` 自体を出力しない（空要素 `<flag/>` は出力しない）
- `<flag>` の中は、IR での記述順に関わらず、IR出力処理の出力順に固定する。すなわち fast-math フラグを先に `reassoc` `nnan` `ninf` `nsz` `arcp` `contract` `afn` の順で置き、続けて、`getelementptr` では `inbounds`（または `nusw`）、`nuw` の順、その他の命令では `nuw` `nsw` `exact` `disjoint` `nneg` `samesign` の順に置く［18.1 ソース確認済み：`WriteOptimizationInfo` と `Operator.cpp` の `FastMathFlags::print`］
- fast-math フラグが 7 つすべて書かれていれば、IR出力処理と同じく `<fast/>` 1 つにする。`fast` は 7 つすべてが付いていることを表し、IR出力処理は 7 つがそろうと `fast` とだけ出力する［18.1 ソース確認済み：`FastMathFlags::print` は `all()` のとき ` fast` を出力する］［Clang 18.1.3 で確認済み：`fadd nnan ninf nsz arcp contract afn reassoc` を `llvm-as` と `llvm-dis` に通すと `fadd fast` になり、`fadd afn nnan` は `fadd nnan afn` になる］

フラグを付けられる命令は次のとおりである。

| フラグ | 命令 |
|---|---|
| fast-math フラグ | `fneg` `fadd` `fsub` `fmul` `fdiv` `frem` `fcmp` `phi` `select` `call` ［18.1 ソース確認済み：`Operator.h` の `FPMathOperator::classof`］ |
| `nuw` `nsw` | `add` `sub` `mul` `shl` ［18.1 ソース確認済み：IRパーサが命令の `nuw` / `nsw` を受け付けるのはこれらのみ］ |
| `exact` | `udiv` `sdiv` `lshr` `ashr` |
| `disjoint` | `or` |
| `inbounds` | `getelementptr` |
| `nneg` | `zext` |

`trunc` の `nuw` / `nsw`、`getelementptr` の `nuw` と `nusw`、`icmp` の `samesign` は、LLVM 18.1 より後の版で導入された構文に対する**準備としての定義**である（1.1 節）。これらも最適化の情報であり、同じく `<flag>` に入れる。順序は、導入された版の IR出力処理の順とする。LLVM 19.1.0 と 20.1.0 の `WriteOptimizationInfo` は、`getelementptr` に `inbounds` か `nusw` のどちらか、続けて `nuw` を、`trunc` に `nuw` `nsw` の順を、`icmp` に `samesign` を出力する［公式資料で確認済み：GitHub の `llvm/llvm-project` のタグ `llvmorg-19.1.0` と `llvmorg-20.1.0` の `llvm/lib/IR/AsmWriter.cpp`］。`inbounds` は `nusw` を含む［公式資料で確認済み：GitHub の `llvm/llvm-project` のタグ `llvmorg-20.1.0` の `llvm/include/llvm/IR/GEPNoWrapFlags.h`。`inBounds()` は `InBoundsFlag | NUSWFlag`］ため、両方が書かれていれば IR出力処理と同じく `<inbounds/>` だけにする。`getelementptr` は `nsw` を取らない。LLVM 18.1 の IR では、これらは出力されない。

`volatile`、`atomic`、`weak`（`cmpxchg`）、`tail` `musttail` `notail`、`inalloca`、`swifterror` は、命令の種類や性質を表す語であり、最適化の情報ではない。IR出力処理も `WriteOptimizationInfo` ではなく命令ごとの処理で出力する［18.1 ソース確認済み］。これらは `<flag>` に包まず、それぞれ同名の空要素として出力する［18.1 ソース確認済み：列挙した語はすべて `LLLexer.cpp` のキーワード］。

フラグは `<output>` の直後に、IR出力処理の出力順に並べる。IR出力処理は、`tail` `musttail` `notail` を opcode の前に、`atomic` `weak` `volatile` を opcode の直後に、続けて最適化の情報を出力し、`inalloca` `swifterror` は確保する型の前に出力する［18.1 ソース確認済み：`AsmWriter.cpp` の `printInstruction`］。そこで、`<output>` の後に、呼び出しの接頭辞、`atomic` `weak` `volatile`、`<flag>`、その他のフラグの順に置く。

```xml
<!-- %b = getelementptr inbounds nuw i32, ptr %p, i64 1 -->
<getelementptr>
  <output>%b</output>
  <flag>
    <inbounds/>
    <nuw/>
  </flag>
  <var>
    <type>i32</type>
  </var>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices>
    <index>
      <type>i64</type>
      <value>1</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>

<!-- %r = tail call fast float @g(float %x) -->
<call>
  <output>%r</output>
  <tail/>
  <flag>
    <fast/>
  </flag>
  <type>float</type>
  ...
</call>
```

### 9.3 `<attrs>`

`#0` のような属性グループへの参照を保持する。

```xml
<attrs>
  <attribute>#3</attribute>
</attrs>
```

`<attrs>` を持つのは、LLVM の `LLParser::parseFnAttributeValuePairs` を経由する構文位置、すなわち `#N` を書くことが文法上許される箇所のみである［18.1 ソース確認済み：`LLParser.cpp` で `parseFnAttributeValuePairs` を呼ぶ関数は下表の 6 つ］。

| 箇所 | LLParser の呼び出し元 |
|---|---|
| `attributes #N = { ... }` | `parseUnnamedAttrGrp` |
| グローバル変数定義 | `parseGlobal` |
| `define` / `declare` | `parseFunctionHeader` |
| `call` | `parseCall` |
| `invoke` | `parseInvoke` |
| `callbr` | `parseCallBr` |

これらの箇所では参照が無くても `<attrs/>` を空要素として出力する。`add` や `load` など上記以外の命令には `<attrs>` を出力しない。

### 9.4 `<metadata>`

`, !dbg !11` のような末尾のメタデータ添付を保持する。命令のメタデータ添付が `, ` 区切りで命令の末尾に出力されることは［18.1 ソース確認済み］。全ての命令で、内容が空でも必ず出力する。

```xml
<metadata>
  <data>
    <name>!dbg</name>
    <value>!11</value>
  </data>
</metadata>
```

`<name>` には `!` を含めた種別名を、`<value>` にはメタデータノードへの参照を入れる。

LLVM 18.1 の IRパーサは、参照の代わりにノードをその場に書いた添付（`!prof !{!"branch_weights", i32 1, i32 2}`、`!dbg !DILocation(line: 1, scope: !4)`）も受け付ける［18.1 ソース確認済み：`parseMetadataAttachment` は `parseMDNode` を呼び、`parseMDNode` は `!{...}` と `!DILocation(...)` のようなノードをその場で読む］。IR出力処理はこれを `!N` の参照として出力し、ノードを別の行に出力する［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` に通すと `!prof !0` になる］。その場に書かれたノードは、`<value>` に文字列として入れる。このとき、字句の間の空白は、IR出力処理がノードを書く形にそろえる（18.6 節）。`define` と `declare` のメタデータ添付（6.3 節）と、グローバル変数のメタデータ添付（11 章）も同じである。

### 9.5 値の記述

オペランドの値を入れる要素（`<value>`、`<input>`、`<input1>`、`<ptr>`、`<func_name>` など）の中身は、値の形によって次のように書く。

| 値 | 中身 |
|---|---|
| 構造体・配列・ベクトルの定数（`{ ... }` `<{ ... }>` `[ ... ]` `< ... >`） | 値の型のコア型要素。その中に、グローバル変数の初期化子と同じ形で値を置く（7.6 節、11 章、11.1 節） |
| 定数式 | 同名の命令の要素（下記） |
| それ以外 | 書かれたとおりの文字列 |

`zeroinitializer`、`undef`、`poison`、`c"..."` は構造体や配列の型を持つ値でも「それ以外」に当たり、文字列のまま入れる。

```xml
<!-- call void @g({ i32, i8 } { i32 1, i8 2 }) の引数 -->
<arg>
  <type>
    <structure>
      <var><type>i32</type></var>
      <var><type>i8</type></var>
    </structure>
  </type>
  <value>
    <structure>
      <var><type>i32</type><value>1</value></var>
      <var><type>i8</type><value>2</value></var>
    </structure>
  </value>
</arg>
```

```xml
<!-- %v = add <2 x i32> <i32 1, i32 2>, %w  の <input1> -->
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

構造体の定数は、グローバル変数の初期化子と同じく構造体の型と照合し、一致しなければエラーとする（11 章、18.5 節）。

**定数式**は、同じ名前の命令と同じ子要素を持つ要素とする。ただし結果を持たないので `<output>` は出力しない。LLVM 18.1.3 の IRパーサが定数式として受け付けるのは `getelementptr` `trunc` `bitcast` `addrspacecast` `inttoptr` `ptrtoint` `icmp` `fcmp` `add` `sub` `mul` `shl` `xor` `extractelement` `insertelement` `shufflevector` である［18.1 ソース確認済み：`parseValID`。その他の命令名は `... constexprs are no longer supported` のエラーになる］。

```xml
<!-- %a = load i32, ptr getelementptr inbounds ([4 x i32], ptr @g, i64 0, i64 1), align 4 の <ptr> -->
<ptr>
  <getelementptr>
    <flag>
      <inbounds/>
    </flag>
    <array>
      <len_info><len>4</len></len_info>
      <type>i32</type>
    </array>
    <input>
      <ptr>@g</ptr>
    </input>
    <indices>
      <index><type>i64</type><value>0</value></index>
      <index><type>i64</type><value>1</value></index>
    </indices>
  </getelementptr>
</ptr>

<!-- @pi = global i64 ptrtoint (ptr @g to i64) の初期化子 -->
<value>
  <ptrtoint>
    <type>ptr</type>
    <input>@g</input>
    <to>
      <type>i64</type>
    </to>
  </ptrtoint>
</value>
```

定数式の書式は命令と次の点が異なり、それぞれ次のように扱う。

- オペランドを `( )` で囲む。括弧は出力しない
- `icmp` `fcmp` と二項演算（`add` `sub` `mul` `shl` `xor`）は、2 つのオペランドをそれぞれ型付きで書く［18.1 ソース確認済み：いずれも `parseGlobalTypeAndValue` で 2 回読む］。LLVM 18.1.3 の IRパーサは 2 つの型が同じでなければエラーとする［18.1 ソース確認済み：`compare operands must have the same type`、`operands of constexpr must have same type`］。そこで命令と同じく型を `<type>` に 1 回だけ書き、`<input1>` `<input2>` は値のみとする。型が異なる場合は誤った入力としてエラーで変換を中止する（18.5 節）
- `getelementptr` の添字には `inrange` が付くことがある［18.1 ソース確認済み：`parseGlobalValueVector` が添字の前の `inrange` を受け付け、`AsmWriter.cpp` は `inrange ` を出力する］。`inrange` は、その添字の `<index>` の先頭に空要素 `<inrange/>` として置く

定数式のオペランドが定数式であれば、同じ規則で入れ子になる。

**キーワードを持つ定数** `blockaddress`、`dso_local_equivalent`、`no_cfi`、`splat` は、キーワードと同じ名前の要素を `<value>` などの中に置く。

| 定数 | LLVM 18.1.3 の書式 | XML |
|---|---|---|
| `blockaddress` | `blockaddress(@関数, %ブロック)` | `<blockaddress>` の中に `<func_name>` と `<block_ref>` |
| `dso_local_equivalent` | `dso_local_equivalent @名前` | `<dso_local_equivalent>` の中に `<func_name>` |
| `no_cfi` | `no_cfi @名前` | `<no_cfi>` の中に `<name>` |
| `splat` | `splat (型 値)` | `<splat>` の中に、型のコア型要素とその中の値 |

書式は［18.1 ソース確認済み：解析は `parseValID`、出力は `WriteConstantInternal`］。`blockaddress` の第 1 引数は関数名、第 2 引数は基本ブロック名でなければならない［18.1 ソース確認済み：`expected function name in blockaddress`、`expected basic block name in blockaddress`］。基本ブロックへの参照は `uselistorder_bb`（6.5 節）と同じく `<block_ref>` とする。`dso_local_equivalent` の対象は関数、関数への alias、ifunc に限られる［18.1 ソース確認済み：`expected a function, alias to function, or ifunc in dso_local_equivalent`］ため `<func_name>` とし、`no_cfi` の対象はグローバル値の名前である［18.1 ソース確認済み：`expected global value name in no_cfi`］ため `<global>` と同じ `<name>` とする。

`splat` は、LLVM 18.1.3 の LangRef に記載があり［公式資料で確認済み：LLVM 18.1.3 LangRef（Vector constants）］、LLVM 18.1.3 の IRパーサも受け付けるが、`AsmWriter.cpp` には `splat` を出力する処理が無い［18.1 ソース確認済み］。したがって LLVM 18.1 が出力する IR には現れず、`splat` の変換は**準備としての定義**である（1.1 節）。

```xml
<!-- @ba = global ptr blockaddress(@f, %bb) の初期化子 -->
<value>
  <blockaddress>
    <func_name>@f</func_name>
    <block_ref>%bb</block_ref>
  </blockaddress>
</value>

<!-- @de = global ptr dso_local_equivalent @f の初期化子 -->
<value>
  <dso_local_equivalent>
    <func_name>@f</func_name>
  </dso_local_equivalent>
</value>

<!-- @nc = global ptr no_cfi @f の初期化子 -->
<value>
  <no_cfi>
    <name>@f</name>
  </no_cfi>
</value>

<!-- @sp = global <4 x i32> splat (i32 1) の初期化子 -->
<value>
  <splat>
    <var>
      <type>i32</type>
      <value>1</value>
    </var>
  </splat>
</value>
```

**`metadata` 型の値**は、呼び出しの引数などに値として渡されるメタデータである。`metadata` は型のキーワードであり［18.1 ソース確認済み：`LLLexer.cpp` の `TYPEKEYWORD("metadata", Type::getMetadataTy(Context))`］、呼び出しの引数の型が `metadata` のとき、IRパーサは続きを値として渡すメタデータとして読む［18.1 ソース確認済み：`if (ArgTy->isMetadataTy())` で `parseMetadataAsValue` を呼ぶ］。したがって `<type>` は他の引数と同じく `<type>metadata</type>` とし、メタデータの中身を `<value>` の中に次のように書く。

| 中身 | LLVM 18.1.3 の書式 | `<value>` の中身 |
|---|---|---|
| 値 | `i32 %n` のように型付き | 値の型のコア型要素。その中に値（`<var><type>i32</type><value>%n</value></var>`） |
| `DIExpression` | `!DIExpression(...)` をその場に展開 | `<DIExpression>` の中に引数ごとの `<value>`（14.2 節の定義と同じ形） |
| `DIArgList` | `!DIArgList(i32 %a, ...)` をその場に展開 | `<DIArgList>` の中に引数ごとの `<arg>`（`<type>` と `<value>`） |
| その他のノード | `!3` のような参照 | 書かれたとおりの文字列 |
| 文字列 | `!"..."` | 書かれたとおりの文字列 |

書式は［18.1 ソース確認済み：`WriteAsOperandInternal`（Metadata 版）。`DIExpression` と `DIArgList` は値として使われるときにその場に展開して出力し、`DIArgList` は値として渡す場合にのみ現れる］。

```xml
<!-- call void @llvm.dbg.value(metadata i32 %n, metadata !3, metadata !DIExpression(DW_OP_plus_uconst, 4)), !dbg !4 -->
<call>
  <type>void</type>
  <func_name>@llvm.dbg.value</func_name>
  <args>
    <arg>
      <type>metadata</type>
      <value>
        <var>
          <type>i32</type>
          <value>%n</value>
        </var>
      </value>
    </arg>
    <arg>
      <type>metadata</type>
      <value>!3</value>
    </arg>
    <arg>
      <type>metadata</type>
      <value>
        <DIExpression>
          <value>DW_OP_plus_uconst</value>
          <value>4</value>
        </DIExpression>
      </value>
    </arg>
  </args>
  <attrs/>
  <metadata>
    <data>
      <name>!dbg</name>
      <value>!4</value>
    </data>
  </metadata>
</call>

<!-- metadata !DIArgList(i32 %a, i32 %b) の引数 -->
<arg>
  <type>metadata</type>
  <value>
    <DIArgList>
      <arg>
        <type>i32</type>
        <value>%a</value>
      </arg>
      <arg>
        <type>i32</type>
        <value>%b</value>
      </arg>
    </DIArgList>
  </value>
</arg>
```

---

## 10. 命令ごとの定義

以下の例の XML は、`<flag>` `<attrs>` `<metadata>` など 9 章の共通要素も含めて、本仕様に従った変換結果を示す。`...` と書いた箇所は省略を表す。

### 10.1 二項演算

対象: `add` `fadd` `sub` `fsub` `mul` `fmul` `udiv` `sdiv` `fdiv` `urem` `srem` `frem` `shl` `lshr` `ashr` `and` `or` `xor` ［18.1 ソース確認済み］

```xml
<!-- %7 = add nsw i32 %1, 1 -->
<add>
  <output>%7</output>
  <flag>
    <nsw/>
  </flag>
  <type>i32</type>
  <input1>%1</input1>
  <input2>1</input2>
  <metadata/>
</add>
```

両オペランドは型を共有するため、`<input1>` `<input2>` は値のみを持つ［18.1 ソース確認済み：`AsmWriter.cpp` はオペランドの型がすべて同じ場合に型を 1 回だけ出力する］。

`fneg` は単項であり［18.1 ソース確認済み：`parseUnaryOp` で解析される］、`<output>` `<type>` `<input>` を持つ。

### 10.2 キャスト

対象: `trunc` `zext` `sext` `fptrunc` `fpext` `fptoui` `fptosi` `uitofp` `sitofp` `ptrtoint` `inttoptr` `bitcast` `addrspacecast` `ptrtoaddr`（`ptrtoaddr` を除き［18.1 ソース確認済み］）

このうち `ptrtoaddr` は、LLVM 18.1 より後の版で導入された命令に対する**準備としての定義**である（1.1 節）。LLVM 18.1 の IR には現れない。

```xml
<!-- %5 = sext i32 %4 to i64 -->
<sext>
  <output>%5</output>
  <type>i32</type>
  <input>%4</input>
  <to>
    <type>i64</type>
  </to>
  <metadata/>
</sext>
```

変換先の型は `<to>` の中に `<type>` を置いて記述する（7.10 節）。アドレス空間を伴うポインタ型では `<type>` の後に `<addrspace>` が続く。

```xml
<!-- %q = addrspacecast ptr addrspace(1) %p to ptr -->
<addrspacecast>
  <output>%q</output>
  <type>ptr</type>
  <addrspace>1</addrspace>
  <input>%p</input>
  <to>
    <type>ptr</type>
  </to>
  <metadata/>
</addrspacecast>

<!-- %s = addrspacecast ptr %r to ptr addrspace(3) -->
<addrspacecast>
  <output>%s</output>
  <type>ptr</type>
  <input>%r</input>
  <to>
    <type>ptr</type>
    <addrspace>3</addrspace>
  </to>
  <metadata/>
</addrspacecast>
```

### 10.3 `alloca`

確保する型は 7 章のコア型要素で記述する。

```xml
<!-- %3 = alloca %class.bm1, align 16 -->
<alloca>
  <output>%3</output>
  <structure>
    <type>%class.bm1</type>
  </structure>
  <align>16</align>
  <metadata/>
</alloca>
```

要素数オペランドが与えられた場合、要素数はその個数分の要素を確保することを表し、指定が無ければ 1 である［公式資料で確認済み：LLVM 18.1.3 LangRef（`alloca` Instruction）］。そこで配列として扱い、要素数を最も外側の次元として `<len_info>` の先頭に加える。定数か式かに関わらず `<len>` に入れ、要素数の型を `type` 属性とする。要素数オペランドが `, 型 値` の形で出力されることは［18.1 ソース確認済み］。

```llvm
%1 = alloca i32, i32 4, align 4
```

```xml
<alloca>
  <output>%1</output>
  <array>
    <len_info>
      <len type="i32">4</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <metadata/>
</alloca>
```

要素数を伴わない `alloca i32` はスカラであり、`<var>` の中に `<type>i32</type>` だけを置いた形になる（`<len_info>` は無い。7.3 節、7.8 節）。この違いが、確保する領域が 1 個か 4 個かを表す。

要素数オペランドを書いた `alloca i32, i32 4` と、配列型を確保する `alloca [4 x i32]` は、確保される領域は同じだが、IR としては別の命令であり、本仕様では区別する。要素数オペランドに由来する `<len>` にだけ `type` 属性を付けることで区別する（`alloca [4 x i32]` は `<len>4</len>`）。

- 確保される領域は同じである。LLVM 18.1.3 の LangRef は、`alloca` が `sizeof(<type>)*NumElements` バイトを確保するとしている［公式資料で確認済み：LLVM 18.1.3 LangRef（`alloca` Instruction）］。`align` を省略した場合の整列も同じである。配列型の整列は要素の型の整列である［18.1 ソース確認済み：`DataLayout.cpp` の `getAlignment` は `ArrayTyID` で要素の型の整列を返す］。
- 一方、確保する型が異なる（`i32` と `[4 x i32]`）。IR出力処理は両者を区別して出力する［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` に通すと `alloca i32, i32 4, align 4` と `alloca [4 x i32], align 4` のまま出力される］。LLVM の最適化（InstCombine）は前者を後者に書き換える［18.1 ソース確認済み：`InstCombineLoadStoreAlloca.cpp` の `simplifyAllocaArraySize` の「Convert: alloca Ty, C - where C is a constant != 1 into: alloca [C x Ty], 1」］［Clang 18.1.3 で確認済み：`opt -passes=instcombine` で `alloca [4 x i32]` に書き換わる］。意味を変えない変換として行われるが、命令そのものは書き換わる。
- 区別しなければ、XML から元の IR に戻せない。また、要素数が実行時の値の場合（`alloca double, i32 %n`）は配列型に書き換えられず、要素数の型（`alloca i32, i64 4` の `i64`）も IR の一部である（下記）。

確保する型自体が配列であれば、要素数がその外側に付く。`alloca [3 x i32], i32 4` は 3 要素の配列を 4 個確保する［公式資料で確認済み：LLVM 18.1.3 LangRef（同上）］ため `<len type="i32">4</len><len>3</len>` となる。

```llvm
%3 = alloca [3 x i32], i32 4, align 4
```

```xml
<alloca>
  <output>%3</output>
  <array>
    <len_info>
      <len type="i32">4</len>
      <len>3</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <metadata/>
</alloca>
```

要素数が定数でない場合も同じ形だが、その `<len>` に `dynamic="true"` が付く。

```llvm
%2 = alloca double, i32 %n, align 8
```

```xml
<alloca>
  <output>%2</output>
  <array>
    <len_info>
      <len type="i32" dynamic="true">%n</len>
    </len_info>
    <type>double</type>
  </array>
  <align>8</align>
  <metadata/>
</alloca>
```

要素数が 1 でも、その型が `i32` 以外なら LLVM 18.1 の IR出力処理は `alloca i32, i64 1` のように要素数を出力する［18.1 ソース確認済み：`AsmWriter.cpp` は要素数の型が `i32` でない場合に要素数を明示的に出力する。ソースのコメントでは、往復変換で型が変わらないようにするためとされている］。この場合も長さ 1 の `<array>` に変換し、`<len type="i64">1</len>` とする。

#### フラグとアドレス空間

LLVM 18.1.3 の LangRef の構文の行は `alloca [inalloca] <type> [, <ty> <NumElements>] [, align <alignment>] [, addrspace(<num>)]` で、`swifterror` を含まない［公式資料で確認済み：LLVM 18.1.3 LangRef（`alloca` Instruction）］。

LLVM 18.1 の IR出力処理は `alloca` の直後に `inalloca` と `swifterror` を、末尾に `, addrspace(N)` を出力する［18.1 ソース確認済み：`AsmWriter.cpp` の `alloca` の出力処理］。`inalloca` と `swifterror` は他の命令のフラグと同じく `<output>` の直後に空要素として置き、アドレス空間は呼び出し命令（10.7 節）と同じく `<addrspace>` とする。

```xml
<!-- %s = alloca swifterror ptr, align 8, addrspace(5) -->
<alloca>
  <output>%s</output>
  <swifterror/>
  <var>
    <type>ptr</type>
  </var>
  <align>8</align>
  <addrspace>5</addrspace>
  <metadata/>
</alloca>

<!-- %s = alloca inalloca i32, i64 4, align 4, addrspace(5) -->
<alloca>
  <output>%s</output>
  <inalloca/>
  <array>
    <len_info>
      <len type="i64">4</len>
    </len_info>
    <type>i32</type>
  </array>
  <align>4</align>
  <addrspace>5</addrspace>
  <metadata/>
</alloca>
```

`swifterror` を付けた `alloca` は、確保する型がポインタ型でなければならず、要素数も指定できない［Clang 18.1.3 で確認済み：`llvm-as` の検証が `swifterror alloca must have pointer type` と `swifterror alloca must not be array allocation` のエラーにする］。

### 10.4 `load`

```xml
<!-- %6 = load double, ptr %5, align 8 -->
<load>
  <output>%6</output>
  <var>
    <type>double</type>
  </var>
  <input>
    <ptr>%5</ptr>
    <align>8</align>
  </input>
  <metadata/>
</load>
```

読み出す値の型は、`alloca` や `getelementptr` と同じく 7 章のコア型要素で記述する。配列なら `<array>`、ベクトルなら `<vector>`、名前付きの型は型名を残して `<structure><type>…</type></structure>` とする（5.5 節）。

```xml
<!-- %struct.P = type { i32, double }
     %2 = load [2 x %struct.P], ptr %p, align 8 -->
<load>
  <output>%2</output>
  <array>
    <len_info>
      <len>2</len>
    </len_info>
    <type>
      <structure>
        <type>%struct.P</type>
      </structure>
    </type>
  </array>
  <input>
    <ptr>%p</ptr>
    <align>8</align>
  </input>
  <metadata/>
</load>
```

#### ポインタオペランドのアドレス空間

`load` の `<input>`、`store` の `<output>`、`getelementptr`・`atomicrmw`・`cmpxchg` の `<input>` はポインタオペランドを表し、型 `ptr` は書かずに値だけを `<ptr>` に入れる。ただしポインタがアドレス空間を持つ場合（`ptr addrspace(1)`）は、それも型の一部なので `<addrspace>` として `<ptr>` の前に置く。IR 上でも `addrspace(1)` は値より前に書かれる。

```xml
<!-- %v = load i32, ptr addrspace(1) %p, align 4 -->
<load>
  <output>%v</output>
  <var>
    <type>i32</type>
  </var>
  <input>
    <addrspace>1</addrspace>
    <ptr>%p</ptr>
    <align>4</align>
  </input>
  <metadata/>
</load>
```

`<addrspace>` が無いポインタはアドレス空間 0 である［18.1 ソース確認済み：ポインタ型は常に `ptr` と出力され、アドレス空間が 0 以外のときのみ ` addrspace(N)` が付く］。

`getelementptr` のポインタオペランドは、ポインタのベクトルでもよい［公式資料で確認済み：LLVM 18.1.3 LangRef（`getelementptr` Instruction の構文 `getelementptr <ty>, <N x ptr> <ptrval>, [inrange] <vector index type> <idx>`）］。Clang 18.1.3 もベクトル化したループでこの形を出力する［Clang 18.1.3 で確認済み：`-O3 -march=skylake-avx512` で `getelementptr inbounds i32, <4 x ptr> %19, i64 3` が出力される］。この場合は型が `ptr` ではないので省略せず、`<ptr>` の前に `<type>` を置いて 7.10 節の規則で記述する。要素のポインタがアドレス空間を持つ場合（`<2 x ptr addrspace(1)>`）は、`<vector>` の中の `<type>ptr</type>` の直後に `<addrspace>` を置く（7.4 節）。

```xml
<!-- %23 = getelementptr inbounds i32, <4 x ptr> %19, i64 3 -->
<getelementptr>
  <output>%23</output>
  <flag>
    <inbounds/>
  </flag>
  <var>
    <type>i32</type>
  </var>
  <input>
    <type>
      <vector>
        <len>4</len>
        <type>ptr</type>
      </vector>
    </type>
    <ptr>%19</ptr>
  </input>
  <indices>
    <index>
      <type>i64</type>
      <value>3</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>
```

ポインタオペランド以外の位置（引数、呼び出しの引数、`load` で読み出す値の型、キャストの型など）でも、`ptr addrspace(1)` は `<type>ptr</type>` とその直後の `<addrspace>1</addrspace>` になる（7.3 節、7.10 節）。`load` で読み出す値の型であれば `<var><type>ptr</type><addrspace>1</addrspace></var>` である。

### 10.5 `store`

```xml
<!-- store i32 %7, ptr %0, align 4 -->
<store>
  <var>
    <type>i32</type>
  </var>
  <input>%7</input>
  <output>
    <ptr>%0</ptr>
    <align>4</align>
  </output>
  <metadata/>
</store>
```

書き込む値の型は、`load` と同じく 7 章のコア型要素で記述する。書き込む値そのものはコア型要素の中に入れず、`<input>` に置く。

`store` の `<output>` はメモリ上の書き込み先であり、レジスタを表す他の命令の `<output>` とは意味が異なる。

### 10.6 `getelementptr`

```xml
<!-- %5 = getelementptr inbounds %class.bm1, ptr %3, i64 0, i32 0 -->
<getelementptr>
  <output>%5</output>
  <flag>
    <inbounds/>
  </flag>
  <structure>
    <type>%class.bm1</type>
  </structure>
  <input>
    <ptr>%3</ptr>
  </input>
  <indices>
    <index>
      <type>i64</type>
      <value>0</value>
    </index>
    <index>
      <type>i32</type>
      <value>0</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>
```

`getelementptr` は、集約型のデータ構造の部分要素のアドレスを計算する命令であり、メモリには触れない。LLVM 18.1.3 の LangRef の構文は `getelementptr [inbounds] <ty>, ptr <ptrval>{, [inrange] <ty> <idx>}*` と、ポインタのベクトルを基点とする `getelementptr <ty>, <N x ptr> <ptrval>, [inrange] <vector index type> <idx>` である（`[inbounds]` は、LangRef が `inbounds` の有無で 2 行に分けて書いているものをまとめた。`inrange` は後述）［公式資料で確認済み：LLVM 18.1.3 LangRef（`getelementptr` Instruction）］。LLVM 18.1 の IRパーサは、`inbounds`、型、ポインタオペランドの順に読み、その後に型付きの添字を `,` で区切って 0 個以上読む［18.1 ソース確認済み：`LLParser.cpp` の `parseGetElementPtr`］。子要素はこの順に置く。

- `<flag>`：`inbounds`（9.2 節）。LLVM 18.1 の `getelementptr` 命令のフラグは `inbounds` だけである
- **コア型要素**：最初の引数の型（source element type）。2.4 節の例外として `<type>` で囲まず、7 章のコア型要素を直接置く（7.7 節）。`%class.bm1` は `<structure><type>%class.bm1</type></structure>`、`i8` は `<var><type>i8</type></var>`、`[4 x i32]` は `<array>`、名前の無い構造体はメンバーを並べた `<structure>` になる
- `<input>`：基点のポインタオペランド。`load` などと同じく型 `ptr` は書かず、値を `<ptr>` に入れる。アドレス空間とポインタのベクトルは 10.4 節の規則による
- `<indices>`：添字。書かれた順に、1 つの添字を 1 つの `<index>` とし、その中に添字の型を `<type>`（7.10 節）、値を `<value>`（9.5 節）として置く。添字が無い場合は空の `<indices/>` となる

添字ごとに `<type>` を持つのは、添字の型が添字ごとに異なり得るためである。LangRef は、構造体をたどる添字には `i32` の定数だけを、配列・ポインタ・ベクトルをたどる添字には任意の幅の整数を許している［公式資料で確認済み：LLVM 18.1.3 LangRef（`getelementptr` Instruction の Arguments）］。冒頭の例でも、最初の添字は `i64`、構造体 `%class.bm1` をたどる 2 つ目の添字は `i32` である。LLVM 18.1 の IR出力処理も、各添字を型付きで出力する［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` に通すと `getelementptr inbounds %class.bm1, ptr %0, i64 0, i32 0` と出力される］。構造体をたどる添字を `i64` にした `getelementptr { i32, double }, ptr %p, i32 0, i64 1` は、`llvm-as` が `invalid getelementptr indices` のエラーにする［Clang 18.1.3 で確認済み］。

```xml
<!-- %a = getelementptr i8, ptr %p -->
<getelementptr>
  <output>%a</output>
  <var>
    <type>i8</type>
  </var>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices/>
  <metadata/>
</getelementptr>

<!-- %g = getelementptr { i32, double }, ptr %p, i32 0, i32 1 -->
<getelementptr>
  <output>%g</output>
  <structure>
    <var>
      <type>i32</type>
    </var>
    <var>
      <type>double</type>
    </var>
  </structure>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices>
    <index>
      <type>i32</type>
      <value>0</value>
    </index>
    <index>
      <type>i32</type>
      <value>1</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>

<!-- %e = getelementptr i32, ptr %p, <4 x i64> %vi -->
<getelementptr>
  <output>%e</output>
  <var>
    <type>i32</type>
  </var>
  <input>
    <ptr>%p</ptr>
  </input>
  <indices>
    <index>
      <type>
        <vector>
          <len>4</len>
          <type>i64</type>
        </vector>
      </type>
      <value>%vi</value>
    </index>
  </indices>
  <metadata/>
</getelementptr>
```

上の LangRef の構文は添字の前に `[inrange]` を書けるとしているが［公式資料で確認済み：LLVM 18.1.3 LangRef（`getelementptr` Instruction）］、LLVM 18.1 の IRパーサは `getelementptr` 命令の添字の `inrange` を受け付けない。`inrange` を読むのは定数式の `getelementptr` だけである［18.1 ソース確認済み：`parseGetElementPtr` は添字を `parseTypeAndValue` で読み、`inrange` を読まない］［Clang 18.1.3 で確認済み：`getelementptr i32, ptr %p, inrange i64 1` を `llvm-as` が `expected type` のエラーにする］。定数式の `getelementptr` は、命令と同じ子要素を持ち、`inrange` を `<index>` の先頭の `<inrange/>` とする（9.5 節）。

### 10.7 `call` / `invoke` / `callbr`

```xml
<!-- call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #3, !dbg !11 -->
<call>
  <type>void</type>
  <func_name>@llvm.lifetime.start.p0</func_name>
  <args>
    <arg>
      <type>i64</type>
      <value>8</value>
    </arg>
    <arg>
      <type>ptr</type>
      <value>%4</value>
      <nonnull/>
    </arg>
  </args>
  <attrs>
    <attribute>#3</attribute>
  </attrs>
  <metadata>
    <data><name>!dbg</name><value>!11</value></data>
  </metadata>
</call>
```

#### 型より前の修飾

LLVM 18.1 の IR出力処理は呼び出しを `call [呼び出し規約] [戻り値属性] [addrspace(N)] 型 呼び出し先(引数)` の順で出力する［18.1 ソース確認済み］。`invoke` も同じ順であり、`callbr` は `addrspace(N)` を出力しない［18.1 ソース確認済み］。

これらは `<define>` と同じ配置で変換する。戻り値属性は `<type>` の直後に `<ret_attrs>` として置き、呼び出し規約と `addrspace(N)` は修飾として `<attrs>` の直前に置く。`<define>` の修飾（6.3 節）と同じく、呼び出し規約は `<callingconv>fastcc</callingconv>`、アドレス空間は `<addrspace>1</addrspace>` とする。

```xml
<!-- %r = call fastcc noundef zeroext addrspace(1) i8 @z() -->
<call>
  <output>%r</output>
  <type>i8</type>
  <ret_attrs><noundef/><zeroext/></ret_attrs>
  <func_name>@z</func_name>
  <args/>
  <callingconv>fastcc</callingconv>
  <addrspace>1</addrspace>
  <attrs/>
  <metadata/>
</call>
```

型より前に、呼び出し規約などとして認識できない語がある場合は、その語の後ろが「戻り値属性・`addrspace(N)`・型・呼び出し先」として読める場合に限ってその語を読み飛ばす。読み飛ばした語は出力に反映されないので `<unparsed>` として報告される（18 章）。`<define>` の場合（6.3 節）と同じく、未知の語が `<func_name>` などに紛れ込むことを防ぐためである。

修飾は `<bundles>` や `<normal>` / `<unwind>`、`<fallthrough>` / `<indirects>` より後に来る。修飾は `<args>` より後、`<attrs>` より前という `<define>` の規則と、`<bundles>` は `<args>` の直後という規則を、両方満たす位置である。

#### 引数の後の関数属性

LLVM 18.1.3 の LangRef の文法は、呼び出しの引数リストの後に関数属性を直接書くこと（`[fn attrs]`）を認めている［公式資料で確認済み：LLVM 18.1.3 LangRef（`call`、`invoke`、`callbr` の Syntax）］。LLVM 18.1 の IR出力処理はこれらを出力せず、属性グループ `#N` にまとめて出力する［18.1 ソース確認済み：`printInstruction` は呼び出しの関数属性を `" #" << getAttributeGroupSlot(...)` としてだけ出力する］［Clang 18.1.3 で確認済み：`call i32 @g() nounwind "a"="b"` を `llvm-as` と `llvm-dis` に通すと `call i32 @g() #0` と `attributes #0 = { nounwind "a"="b" }` になる］。直接書かれた関数属性は、`<define>` と同じく（6.3 節）要素にせず、`<unparsed>` として報告する（18 章）。`#N` は `<attrs>` に入れる。

```xml
<!-- %c = call i32 @g() nounwind "a"="b" #0 -->
<call>
  <output>%c</output>
  <type>i32</type>
  <func_name>@g</func_name>
  <args/>
  <attrs>
    <attribute>#0</attribute>
  </attrs>
  <metadata/>
  <unparsed>nounwind "a"="b"</unparsed>
</call>
```

`call i32 (ptr, ...) @printf(...)` のように明示的な関数型が書かれている場合は、`<type>` と `<func_name>` の間に `<func_type>` が入る。LLVM 18.1 の IR出力処理は呼び出し先の関数型が可変長引数のときに関数型を出力する［18.1 ソース確認済み］。関数型の戻り値型は `<type>` に入っているので、`<func_type>` には引数の型だけを、`<define>` の `<args>`（6.4 節）や `alias` の関数型（11 章）と同じく `<args>` の中の `<arg><type>` と `<vararg/>` として並べる。

```xml
<!-- %1 = call i32 (ptr, ...) @printf(ptr @fmt, i32 1) -->
<call>
  <output>%1</output>
  <type>i32</type>
  <func_type>
    <args>
      <arg>
        <type>ptr</type>
      </arg>
      <vararg/>
    </args>
  </func_type>
  <func_name>@printf</func_name>
  <args>
    <arg>
      <type>ptr</type>
      <value>@fmt</value>
    </arg>
    <arg>
      <type>i32</type>
      <value>1</value>
    </arg>
  </args>
  <attrs/>
  <metadata/>
</call>
```

呼び出し先が定数式であれば、`<func_name>` の中に定数式の要素を置く（9.5 節）。

呼び出し先が**インラインアセンブリ**であれば、`<func_name>` の代わりに `<inline_asm>` を置く。LLVM 18.1 の IR出力処理はインラインアセンブリを `asm [sideeffect] [alignstack] [inteldialect] [unwind] "アセンブリ文字列", "制約文字列"` の形で出力する［18.1 ソース確認済み：`WriteAsOperandInternal`］。キーワードは同名の空要素とし、2 つの文字列は引用符を除いて `<asm_string>` と `<constraints>` に入れる。文字列の中のエスケープ（`\0A` など）は書かれたとおりに残す。空文字列は空要素となる。

```xml
<!-- call void asm sideeffect "nop", ""() -->
<call>
  <type>void</type>
  <inline_asm>
    <sideeffect/>
    <asm_string>nop</asm_string>
    <constraints/>
  </inline_asm>
  <args/>
  <attrs/>
  <metadata/>
</call>
```

可変長引数の関数の中の `musttail call` では、LLVM 18.1 の IR出力処理は実引数の後に `...` を出力する。これは読みやすさのためのもので、`musttail` の呼び出しは可変長引数をそのまま引き継ぐ［18.1 ソース確認済み：`AsmWriter.cpp` は `CI->isMustTailCall()` で呼び出し元の関数が可変長引数のときに `...` を出力し、`LLParser.cpp` はそれ以外の呼び出しでの `...` を `unexpected ellipsis in argument list` のエラーとする］。この `...` は、関数の引数リスト（6.4 節）と同じく、`<args>` の最後の `<vararg/>` とする。

```xml
<!-- %r = musttail call i32 (i32, ...) @v(i32 %a, ...) -->
<call>
  <output>%r</output>
  <musttail/>
  <type>i32</type>
  <func_type>
    <args>
      <arg>
        <type>i32</type>
      </arg>
      <vararg/>
    </args>
  </func_type>
  <func_name>@v</func_name>
  <args>
    <arg>
      <type>i32</type>
      <value>%a</value>
    </arg>
    <vararg/>
  </args>
  <attrs/>
  <metadata/>
</call>
```

`invoke` では `<args>` の後に `<normal>` と `<unwind>` が続く。

```xml
<!-- %i = invoke i32 @k(i32 %v) #1 to label %y unwind label %lp -->
<invoke>
  <output>%i</output>
  <type>i32</type>
  <func_name>@k</func_name>
  <args>...</args>
  <normal>%y</normal>
  <unwind>%lp</unwind>
  <attrs><attribute>#1</attribute></attrs>
  <metadata/>
</invoke>
```

`callbr` では `<args>` の後に、通常の継続先を `<fallthrough>`、間接分岐先の並びを `<indirects>` の中の `<indirect>` として置く。間接分岐先が無い `[]` は `<indirects/>` となる。

```xml
<!-- %r = callbr i32 asm "", "=r,r,!i,!i"(i32 %v) #1 to label %y [label %x, label %z] -->
<callbr>
  <output>%r</output>
  <type>i32</type>
  <inline_asm>
    <asm_string/>
    <constraints>=r,r,!i,!i</constraints>
  </inline_asm>
  <args>...</args>
  <fallthrough>%y</fallthrough>
  <indirects>
    <indirect>%x</indirect>
    <indirect>%z</indirect>
  </indirects>
  <attrs><attribute>#1</attribute></attrs>
  <metadata/>
</callbr>
```

`<fallthrough>` と `<indirect>` からは `label` キーワードを除き、`%名前` のみを残す。これは `<dest>` などの分岐先と同じ扱いである。

`invoke` と `callbr` の属性グループ参照 `#N` は、引数リストの後、`to label` の前に書かれる［18.1 ソース確認済み］。行末ではないが、同じ `<attrs>` に入る。

#### operand bundle

`call` / `invoke` / `callbr` に付く operand bundle `[ "tag"(...), ... ]` は、`<args>` の直後に `<bundles>` として置く。bundle 1 つが `<bundle>` 1 つに対応し、タグ名を `<tag>` に、括弧の中の引数を呼び出し引数と同じ `<args><arg>` の構造で入れる。`<tag>` からは引用符を除く。

```xml
<!-- call void @h() #0 [ "deopt"(i32 1, ptr %p), "gc-live"() ], !dbg !5 -->
<call>
  <type>void</type>
  <func_name>@h</func_name>
  <args/>
  <bundles>
    <bundle>
      <tag>deopt</tag>
      <args>
        <arg><type>i32</type><value>1</value></arg>
        <arg><type>ptr</type><value>%p</value></arg>
      </args>
    </bundle>
    <bundle>
      <tag>gc-live</tag>
      <args/>
    </bundle>
  </bundles>
  <attrs><attribute>#0</attribute></attrs>
  <metadata>
    <data><name>!dbg</name><value>!5</value></data>
  </metadata>
</call>
```

`<bundles>` は bundle を持つ呼び出しにのみ出力する。

IR 上の記述順は「引数リスト → `#N` → bundle → `to label ...`」［18.1 ソース確認済み］だが、`<attrs>` と `<metadata>` は末尾に置く例外（2.5 節）に従うため、出力では `<bundles>` が `<attrs>` より前に来る。`invoke` と `callbr` では `<bundles>` の後に `<normal>` / `<unwind>` や `<fallthrough>` / `<indirects>` が続く。

### 10.8 終端命令

```xml
<!-- ret i32 %8 / ret void -->
<ret>
  <type>i32</type>
  <input>%8</input>
  <metadata/>
</ret>

<!-- br label %exit -->
<br>
  <dest>%exit</dest>
  <metadata/>
</br>

<!-- br i1 %4, label %then, label %exit -->
<br>
  <type>i1</type>
  <input>%4</input>
  <iftrue>%then</iftrue>
  <iffalse>%exit</iffalse>
  <metadata/>
</br>

<!-- switch i32 %n, label %d [ i32 0, label %a ] -->
<switch>
  <type>i32</type>
  <input>%n</input>
  <default>%d</default>
  <cases>
    <case>
      <type>i32</type>
      <value>0</value>
      <dest>%a</dest>
    </case>
  </cases>
  <metadata/>
</switch>

<!-- indirectbr ptr %p, [label %a, label %b] -->
<indirectbr>
  <type>ptr</type>
  <input>%p</input>
  <dests>
    <dest>%a</dest>
    <dest>%b</dest>
  </dests>
  <metadata/>
</indirectbr>

<unreachable>
  <metadata/>
</unreachable>
```

`indirectbr` の分岐先の一覧は、アドレスが指し得る分岐先の完全な集合であり、一覧に無いブロックへ飛ぶ場合の動作は未定義である。同じブロックが一覧に複数回現れてもよい［公式資料で確認済み：LLVM 18.1.3 LangRef（`indirectbr` Instruction）］。`indirectbr` は、分岐先のアドレスを型付きのオペランドとして出力し、続けて `[` と `]` の間に分岐先のブロックを `label %a` のように型付きで並べる［18.1 ソース確認済み：`AsmWriter.cpp` の `IndirectBrInst` の出力処理］。アドレスは `<type>` と `<input>` に、分岐先は `<dests>` の中の `<dest>` に入れる。分岐先が無い `[]` は `<dests/>` となる。分岐先の一覧が完全な集合であるため、`<dests>` から制御フローグラフの辺を求めることができる。重複した `<dest>` はそのまま出力する。

分岐先を保持する `<dest>` `<iftrue>` `<iffalse>` `<default>` からは `label` キーワードを除き、`%名前` のみを残す［18.1 ソース確認済み：分岐先はラベル型 `label` を伴って出力される］。

### 10.9 比較

```xml
<!-- %4 = icmp slt i32 %1, 10 -->
<icmp>
  <output>%4</output>
  <cond>slt</cond>
  <type>i32</type>
  <input1>%1</input1>
  <input2>10</input2>
  <metadata/>
</icmp>
```

`fcmp` も同一の構造を持つ［18.1 ソース確認済み：比較命令は述語の後に型を出力する］。

### 10.10 `phi`

```xml
<!-- %8 = phi i32 [ %7, %then ], [ 0, %2 ] -->
<phi>
  <output>%8</output>
  <type>i32</type>
  <incomings>
    <incoming>
      <value>%7</value>
      <label>%then</label>
    </incoming>
    <incoming>
      <value>0</value>
      <label>%2</label>
    </incoming>
  </incomings>
  <metadata/>
</phi>
```

`phi` は、SSA 形式の φ 関数を表す命令であり、直前に実行されたブロックに対応する値をとる。LLVM 18.1.3 の LangRef の構文は `phi [fast-math-flags] <ty> [ <val0>, <label0>], ...` で、最初の型が入ってくる値の型であり、その後に、前のブロックごとに値とラベルの組が続く［公式資料で確認済み：LLVM 18.1.3 LangRef（`phi` Instruction）］。子要素はこの順に置く。

- `<flag>`：fast-math フラグ（9.2 節）。LangRef は、fast-math フラグを浮動小数点数のスカラ・ベクトルと、それを要素とする配列の型の `phi` にだけ許している［公式資料で確認済み：LLVM 18.1.3 LangRef（同上）］
- `<type>`：入ってくる値の型（2.4 節、7.10 節）
- `<incomings>`：値とラベルの組。書かれた順に、1 つの組 `[ 値, ラベル ]` を 1 つの `<incoming>` とし、その中に値を `<value>`（9.5 節）、ブロックのラベルを `<label>` として置く

値はすべて `<type>` の型を持つので、`<incoming>` の中に型は置かない。LLVM 18.1 の IRパーサは、各組の値を `phi` の型の値として読み、ラベルを `label` 型の値として読む［18.1 ソース確認済み：`LLParser.cpp` の `parsePHI` は `parseValue(Ty, ...)` と `parseValue(Type::getLabelTy(Context), ...)` で読む］。IR出力処理も、型を 1 回だけ出力し、組の値とラベルは型を付けずに出力する［18.1 ソース確認済み：`AsmWriter.cpp` の `phi` の出力処理は、組ごとに `writeOperand(..., false)` で値とブロックを出力する］。

`<label>` の中身は、分岐先の `<dest>` などと同じく、`%` を付けたブロックの名前である（8 章）。名前の無いブロックは番号で書く。上の例の `%2` は、引数 `%0` と `%1` の次に番号が付く、ラベル行の無い entry ブロックである［Clang 18.1.3 で確認済み：`define i32 @f(i32 %0, i32 %1)` の中で、entry ブロックから `%then` と、この `phi` を持つブロックに分岐する関数を `llvm-as` が受け付ける］。`<label>` がその関数のブロックを指すことは Schematron で検査する（22.1 節）。

値には定数式も書ける（9.5 節）。組が 1 つも無い `phi` も、LLVM 18.1 の IRパーサは受け付ける［18.1 ソース確認済み：`parsePHI` は型の後に `[` が無ければ組を読まずに終わる］［Clang 18.1.3 で確認済み：前のブロックの無いブロックの `%z = phi i32` を `llvm-as` が受け付ける］。この場合は空の `<incomings/>` となる。

```xml
<!-- %x = phi fast double [ 1.0, %a ], [ 2.0, %entry ] -->
<phi>
  <output>%x</output>
  <flag>
    <fast/>
  </flag>
  <type>double</type>
  <incomings>
    <incoming>
      <value>1.0</value>
      <label>%a</label>
    </incoming>
    <incoming>
      <value>2.0</value>
      <label>%entry</label>
    </incoming>
  </incomings>
  <metadata/>
</phi>

<!-- %z = phi i32 -->
<phi>
  <output>%z</output>
  <type>i32</type>
  <incomings/>
  <metadata/>
</phi>
```

### 10.11 `select`

```xml
<!-- %x = select i1 %c, i64 %a, i64 %b -->
<select>
  <output>%x</output>
  <type>i1</type>
  <input>%c</input>
  <iftrue>
    <type>i64</type>
    <value>%a</value>
  </iftrue>
  <iffalse>
    <type>i64</type>
    <value>%b</value>
  </iffalse>
  <metadata/>
</select>
```

2.4 節に従い `<type>` は条件の型 `i1` である。値の型は `<iftrue>` `<iffalse>` の中にある。

### 10.12 集約操作

対象: `extractvalue` `insertvalue` `extractelement` `insertelement` `shufflevector`

`<output>` `<type>` `<input>` に続き、残りのオペランドを順に置く。型を伴うオペランドは `<operand1>` `<operand2>` … として `<type>` `<value>` を持ち、型を伴わない定数添字は `<index>` としてテキスト内容のみを持つ。

`<type>` は最初のオペランド（集約値・ベクトル）の型で、7 章のコア型要素を持つ。`<input>` はそのオペランドの値である。

```xml
<!-- %a = extractvalue { i32, float } %s, 1 -->
<extractvalue>
  <output>%a</output>
  <type>
    <structure>
      <var>
        <type>i32</type>
      </var>
      <var>
        <type>float</type>
      </var>
    </structure>
  </type>
  <input>%s</input>
  <index>1</index>
  <metadata/>
</extractvalue>
```

```xml
<!-- %b = insertvalue { i32, float } %s, i32 7, 0 -->
<insertvalue>
  <output>%b</output>
  <type>
    <structure>
      <var>
        <type>i32</type>
      </var>
      <var>
        <type>float</type>
      </var>
    </structure>
  </type>
  <input>%s</input>
  <operand1>
    <type>i32</type>
    <value>7</value>
  </operand1>
  <index>0</index>
  <metadata/>
</insertvalue>
```

`extractelement` と `insertelement` の添字は型を伴うので `<operand>` になる（`<index>` にはならない）。

```xml
<!-- %d = insertelement <4 x i32> %v, i32 9, i64 2 -->
<insertelement>
  <output>%d</output>
  <type>
    <vector>
      <len>4</len>
      <type>i32</type>
    </vector>
  </type>
  <input>%v</input>
  <operand1>
    <type>i32</type>
    <value>9</value>
  </operand1>
  <operand2>
    <type>i64</type>
    <value>2</value>
  </operand2>
  <metadata/>
</insertelement>
```

`shufflevector` のマスクは定数ベクトルなので、`<operand2>` の `<value>` の中は 9.5 節の値の記述（7.6 節の `<value_info>`）になる。

```xml
<!-- %e = shufflevector <4 x i32> %v, <4 x i32> %w, <4 x i32> <i32 0, i32 4, i32 1, i32 5> -->
<shufflevector>
  <output>%e</output>
  <type>
    <vector>
      <len>4</len>
      <type>i32</type>
    </vector>
  </type>
  <input>%v</input>
  <operand1>
    <type>
      <vector>
        <len>4</len>
        <type>i32</type>
      </vector>
    </type>
    <value>%w</value>
  </operand1>
  <operand2>
    <type>
      <vector>
        <len>4</len>
        <type>i32</type>
      </vector>
    </type>
    <value>
      <vector>
        <len>4</len>
        <type>i32</type>
        <value_info>
          <var>
            <type>i32</type>
            <value>0</value>
          </var>
          <var>
            <type>i32</type>
            <value>4</value>
          </var>
          <var>
            <type>i32</type>
            <value>1</value>
          </var>
          <var>
            <type>i32</type>
            <value>5</value>
          </var>
        </value_info>
      </vector>
    </value>
  </operand2>
  <metadata/>
</shufflevector>
```

### 10.13 アトミック操作

```xml
<!-- %3 = atomicrmw add ptr %1, i32 1 syncscope("agent") seq_cst, align 4 -->
<atomicrmw>
  <output>%3</output>
  <operation>add</operation>
  <input>
    <ptr>%1</ptr>
  </input>
  <value>
    <type>i32</type>
    <value>1</value>
  </value>
  <syncscope>agent</syncscope>
  <seq_cst/>
  <align>4</align>
  <metadata/>
</atomicrmw>
```

`unordered` `monotonic` `acquire` `release` `acq_rel` `seq_cst` は空要素として、`syncscope("...")` は `<syncscope>` にスコープ名を入れて出力する［18.1 ソース確認済み：順序のキーワードと `syncscope("...")` の書式］。

LLVM 18.1.3 の IR出力処理は、`syncscope("...")`、順序のキーワード、`, align N` をこの順に出力する［18.1 ソース確認済み：`printInstruction` が `writeAtomic` / `writeAtomicCmpXchg` の後に `, align` を出力し、両関数は `writeSyncScope` の後に順序を出力する］。2.5 節に従い、`<syncscope>`、順序の要素、`<align>` をこの順に並べる。`load` と `store` の `<align>` は、ポインタオペランドの要素の中に置く（10.4 節、10.5 節）。

```xml
<!-- fence syncscope("agent") seq_cst -->
<fence>
  <syncscope>agent</syncscope>
  <seq_cst/>
  <metadata/>
</fence>
```

`cmpxchg` の 3 つのオペランドは、順にポインタ・比較する値・新しい値であり、2 つの順序は順に成功時・失敗時の順序である［18.1 ソース確認済み：`parseCmpXchg` は順に `Ptr`・`Cmp`・`New` と `SuccessOrdering`・`FailureOrdering` を読む］。ポインタは `atomicrmw` と同じく `<input>` の中の `<ptr>` とし（アドレス空間は `<addrspace>`、10.4 節）、比較する値を `<cmp>`、新しい値を `<new>` として、それぞれ `<type>` と `<value>` を持たせる。2 つの順序は `<success>` と `<failure>` の中に置く。`weak` と `volatile` は、他のフラグと同じく空要素とする（9.2 節）。

```xml
<!-- %cx = cmpxchg weak volatile ptr addrspace(1) %p, i32 0, i32 1 syncscope("agent") acq_rel monotonic, align 4 -->
<cmpxchg>
  <output>%cx</output>
  <weak/>
  <volatile/>
  <input>
    <addrspace>1</addrspace>
    <ptr>%p</ptr>
  </input>
  <cmp>
    <type>i32</type>
    <value>0</value>
  </cmp>
  <new>
    <type>i32</type>
    <value>1</value>
  </new>
  <syncscope>agent</syncscope>
  <success>
    <acq_rel/>
  </success>
  <failure>
    <monotonic/>
  </failure>
  <align>4</align>
  <metadata/>
</cmpxchg>
```

### 10.14 例外処理

```xml
<!-- %9 = landingpad { ptr, i32 } cleanup -->
<landingpad>
  <output>%9</output>
  <type>
    <structure>
      <var><type>ptr</type></var>
      <var><type>i32</type></var>
    </structure>
  </type>
  <clauses>
    <clause>
      <kind>cleanup</kind>
    </clause>
  </clauses>
  <metadata/>
</landingpad>
```

`<clause>` は `catch` / `filter` の場合、`<kind>` に続いて `<type>` と `<value>` を持つ［18.1 ソース確認済み：`cleanup` `catch` `filter` の書式］。

`catchswitch` `catchpad` `cleanuppad` `catchret` `cleanupret` は、Windows の例外処理に用いられる命令である［公式資料で確認済み：LLVM 18.1.3 の Exception Handling in LLVM（`llvm/docs/ExceptionHandling.rst`）。Exception Handling using the Windows Runtime の節でこれらの命令が説明されている］。LLVM 18.1.3 の IR出力処理はこれらを次の形式で出力する［18.1 ソース確認済み：`AsmWriter.cpp` の `printInstruction`］。

| 命令 | LLVM 18.1.3 の形式 |
|---|---|
| `catchswitch` | `within 親 [label %h, ...] unwind label %bb` または `unwind to caller` |
| `catchpad` / `cleanuppad` | `within 親 [型付き引数, ...]` |
| `catchret` | `from %pad to label %bb` |
| `cleanupret` | `from %pad unwind label %bb` または `unwind to caller` |

キーワードの後ろの値を、キーワードと同じ名前の要素に入れる。

| IR | XML |
|---|---|
| `within 親` | `<within>`（親は `none` または値） |
| `[label %h, ...]`（`catchswitch`） | `<handlers>` の中に `<handler>` を並べる |
| `[型付き引数, ...]`（`catchpad` / `cleanuppad`） | `<args>` の中に呼び出しの引数と同じ `<arg>` を並べる。引数が無い `[]` は `<args/>` |
| `from %pad` | `<from>` |
| `to label %bb`（`catchret`） | `<dest>` |
| `unwind label %bb` | `<unwind>%bb</unwind>`（`invoke` と同じ） |
| `unwind to caller` | `<unwind><caller/></unwind>` |

`unwind to caller` は 1 つのキーワードではなく、`unwind` `to` `caller` の 3 つのキーワードの並びである［18.1 ソース確認済み：`LLLexer.cpp` で別々のキーワード］。LLVM 18.1.3 の IRパーサは `unwind` の後に、`to` があれば必ず `caller` を読み、無ければ型付きの基本ブロックを読む。`to caller` の場合は巻き戻し先のブロックを持たない命令になる［18.1 ソース確認済み：`parseCatchSwitch` と `parseCleanupRet` は `to` の後に `caller` が無ければ `expected 'caller' in ...` のエラーとし、巻き戻し先を `nullptr` とする］。`to` の後は `caller` に確定するので、`<unwind>` の中の空要素 `<caller/>` で表す。`unwind` の後が `to caller` でも `label %bb` でもない場合（`unwind to nowhere` など）は、誤った入力としてエラーで変換を中止する（18.5 節）。

分岐先を保持する `<handler>` `<dest>` `<unwind>` からは、他の分岐先と同じく `label` キーワードを除く。

```xml
<!-- %cs = catchswitch within none [label %h, label %h2] unwind to caller -->
<catchswitch>
  <output>%cs</output>
  <within>none</within>
  <handlers>
    <handler>%h</handler>
    <handler>%h2</handler>
  </handlers>
  <unwind>
    <caller/>
  </unwind>
  <metadata/>
</catchswitch>

<!-- %cp = catchpad within %cs [ptr null, i32 64, ptr null] -->
<catchpad>
  <output>%cp</output>
  <within>%cs</within>
  <args>
    <arg>
      <type>ptr</type>
      <value>null</value>
    </arg>
    <arg>
      <type>i32</type>
      <value>64</value>
    </arg>
    <arg>
      <type>ptr</type>
      <value>null</value>
    </arg>
  </args>
  <metadata/>
</catchpad>

<!-- catchret from %cp to label %ok -->
<catchret>
  <from>%cp</from>
  <dest>%ok</dest>
  <metadata/>
</catchret>

<!-- %cl1 = cleanuppad within none [] -->
<cleanuppad>
  <output>%cl1</output>
  <within>none</within>
  <args/>
  <metadata/>
</cleanuppad>

<!-- cleanupret from %cl2p unwind label %sw2 -->
<cleanupret>
  <from>%cl2p</from>
  <unwind>%sw2</unwind>
  <metadata/>
</cleanupret>
```

### 10.15 汎用の形（`freeze`・`resume`・未定義の命令）

上記のいずれにも該当しない opcode は、opcode を要素名とし、`<output>` の後にオペランドを `<input1>` `<input2>` …（1 つの場合は `<input>`）として並べる。各オペランドは `<type>` と `<value>` を持つ。`align N` は `<align>` として取り出す。

```xml
<!-- %q = frob i32 %i, i32 2 -->
<frob>
  <output>%q</output>
  <input1>
    <type>i32</type>
    <value>%i</value>
  </input1>
  <input2>
    <type>i32</type>
    <value>2</value>
  </input2>
  <metadata/>
</frob>

<!-- %r = frob2 i32 %i -->
<frob2>
  <output>%r</output>
  <input>
    <type>i32</type>
    <value>%i</value>
  </input>
  <metadata/>
</frob2>
```

LLVM 18.1 の命令のうち、本節の形で変換するのは `freeze` と `resume` の 2 つだけである。どちらもオペランドが `型 値` 1 つであり［公式資料で確認済み：LLVM 18.1.3 LangRef（`freeze` Instruction の `<result> = freeze ty <val>`、`resume` Instruction の `resume <type> <value>`）］、LLVM 18.1 の IR出力処理もこの形で出力する。それ以外の LLVM 18.1 の命令は、10.1 節から 10.14 節と 10.17 節に固有の形を定めている。

```xml
<!-- %y = freeze i32 %x -->
<freeze>
  <output>%y</output>
  <input>
    <type>i32</type>
    <value>%x</value>
  </input>
  <metadata/>
</freeze>

<!-- resume { ptr, i32 } %e -->
<resume>
  <input>
    <type>
      <structure>
        <var>
          <type>ptr</type>
        </var>
        <var>
          <type>i32</type>
        </var>
      </structure>
    </type>
    <value>%e</value>
  </input>
  <metadata/>
</resume>
```

`resume` は結果の値を持たないので `<output>` が無い。

### 10.16 デバッグレコード

デバッグレコード形式は LLVM 18.1 の IR には現れない［18.1 ソース確認済み：IRパーサと IR出力処理のソースファイルにデバッグレコードの解析・出力の処理が無い］。一方、LLVM 20.1.0 のドキュメントに含まれる移行ガイド（Debug info migration: From intrinsics to records）には、デバッグ組み込み関数の呼び出しとそれに対応するデバッグレコードの記述例が並べて示されており、LLVM が出力する IR を解析するツールは新しい形式に対応する必要があると書かれている［公式資料で確認済み：LLVM 20.1.0 のドキュメント Debug info migration: From intrinsics to records］。**このことから、少なくとも LLVM 20.1.0 では、デバッグ情報がこの形式で出力されることが読み取れる。**

この形式が最初に出力されるようになった版は、本仕様では特定していない。

本節は、そうした新しい版で出力された IR が入力された場合に備えて、**準備として**定義するものである。本仕様が対象とする LLVM 18.1 の範囲外の構文であるため、定義は構文上の扱いに留め、引数の意味には踏み込まない。

`#dbg_value(...)` のようなデバッグレコードは命令ではないが、命令と同じく `<body>` の中に出現順で置く。`#` を除いた名前を要素名とし、括弧内の引数をトップレベルのカンマで区切って、書かれた順に `<value>` として並べる。

```xml
<!-- #dbg_value(i32 %1, !3, !DIExpression(), !4) -->
<dbg_value>
  <value>
    <var>
      <type>i32</type>
      <value>%1</value>
    </var>
  </value>
  <value>!3</value>
  <value>
    <DIExpression/>
  </value>
  <value>!4</value>
</dbg_value>
```

各 `<value>` の中身は、`metadata` 型の値（9.5 節）と同じ規則で書く。型付きの値 `i32 %1` はコア型要素、`!DIExpression(...)` は `<DIExpression>`、`!DIArgList(...)` は `<DIArgList>` とし、`!3` のような参照は文字列のまま入れる。`#dbg_declare` `#dbg_assign` `#dbg_label` も同じ規則で `<dbg_declare>` などになる。

**位置ごとの役割は付与しない。** デバッグレコード形式は LLVM 18.1 の IR には現れず、本仕様が対象とする版には引数の並びとその意味の定義が無いためである。引数の意味を扱う場合は `//dbg_value/value[2]` のように位置で参照する。

デバッグレコードは、直前の命令の継続行として扱われることはない。

LLVM 18.1 が実際に出力するデバッグ情報は `call void @llvm.dbg.value(metadata i32 %1, metadata !3, metadata !DIExpression()), !dbg !4` という組み込み関数の呼び出しであり［公式資料で確認済み：LLVM 18.1.3 の Source Level Debugging（`llvm/docs/SourceLevelDebugging.rst`）はデバッグ情報を `llvm.dbg.declare` などの組み込み関数の呼び出しとして記述しており、`#dbg_value` などのデバッグレコードは現れない］、これは 10.7 節の `<call>` に変換される。

### 10.17 `va_arg`

```xml
<!-- %v = va_arg ptr %ap, i32 -->
<va_arg>
  <output>%v</output>
  <type>ptr</type>
  <input>%ap</input>
  <result_type>
    <type>i32</type>
  </result_type>
  <metadata/>
</va_arg>
```

`va_arg` は指定された型の値を返す［公式資料で確認済み：LLVM 18.1.3 LangRef（`va_arg` Instruction）］。LLVM 18.1 の IR出力処理は `va_arg` を「型付きのオペランド、カンマ、型」の順に出力する。最後の型は命令そのものの型、すなわち結果の型である［18.1 ソース確認済み：`AsmWriter.cpp` は最後に `TypePrinter.print(I.getType(), Out)` を出力し、`parseVAArg` は最後の型を `VAArgInst` の生成に渡す］。これはオペランドではないので `<result_type>` とし、`<to>` と同じくその中に `<type>` を置いて記述する（7.10 節）。

2.4 節に従い、`<type>` は opcode の直後に書かれるオペランドの型である。

---

## 11. `<globals>`

```xml
<!-- @table = dso_local global [2 x [2 x i32]] [...], align 16 -->
<global>
  <name>@table</name>
  <kind>global</kind>
  <array>
    <len_info>
      <len>2</len>
      <len>2</len>
    </len_info>
    <type>i32</type>
    <value_info>...</value_info>
  </array>
  <align>16</align>
  <dso_local/>
  <attrs/>
  <metadata/>
</global>
```

型は 7 章のコア型要素で記述し、初期化子はそのコア型要素の**中**に置く。スカラのグローバルであれば `<var>` の中に入る。

グローバル変数（`<kind>` が `global` か `constant`）は、リンケージが `external` か `extern_weak` でなければ初期化子を持つ。LangRef は、グローバル変数の定義は初期化されなければならないとしている［公式資料で確認済み：LLVM 18.1.3 LangRef（Global Variables）］。LLVM 18.1 の IRパーサも、リンケージが `external` か `extern_weak` でないときは必ず初期化子を読む［18.1 ソース確認済み：`LLParser.cpp` の `parseGlobal` と `GlobalValue::isValidDeclarationLinkage`］。`@v = dllimport global i32` のように初期化子の無い入力は、誤った入力として変換を中止する（18.5 節）。初期化子の有無は、変換した結果の `<global>` に、`<metadata>` と `<attrs>` の外にある `<value>` か `<value_info>` があるかどうかで判定する。Schematron（22.1 節）も同じ判定で誤りとする。

```xml
<!-- @counter = dso_local local_unnamed_addr global i32 0, align 4 -->
<global>
  <name>@counter</name>
  <kind>global</kind>
  <var>
    <type>i32</type>
    <value>0</value>
  </var>
  <align>4</align>
  <dso_local/>
  <local_unnamed_addr/>
  <attrs/>
  <metadata/>
</global>
```

`<kind>` は `global` / `constant` / `alias` / `ifunc` のいずれかである［18.1 ソース確認済み］。リンケージ等の修飾キーワードは空要素として並べ、その後に属性グループ参照の `<attrs>`（9.3 節）とメタデータ添付の `<metadata>` をこの順に置く。`<attrs>` と `<metadata>` は内容が空でも必ず出力する（6.2 節）。

#### 初期化子より後の項目

LLVM 18.1 の IR出力処理は初期化子の後に、`section`、`partition`、`code_model`、サニタイザ指定、`comdat`、`align`、メタデータ添付、`#N` をこの順に、カンマで区切って出力する［18.1 ソース確認済み：`printGlobal`］。これらは次のように変換し、`<align>` までは出現順に並べる。

| IR | XML |
|---|---|
| `section ".data.x"` | `<section>.data.x</section>` |
| `partition "p1"` | `<partition>p1</partition>` |
| `code_model "large"` | `<code_model>large</code_model>` |
| `no_sanitize_address` など | `<no_sanitize_address/>` などの空要素 |
| `comdat($c)` / `comdat` | `<comdat>$c</comdat>` / `<comdat/>` |
| `align 4` | `<align>4</align>` |
| `!dbg !0` | `<metadata>` の中の `<data>` |
| `#0` | `<attrs>` の中の `<attribute>` |

サニタイザ指定は `no_sanitize_address` `no_sanitize_hwaddress` `sanitize_memtag` `sanitize_address_dyninit` の 4 種である［18.1 ソース確認済み：`printGlobal` が出力する］。引用符で囲まれた値は `section` と同じく引用符を外す。`comdat` の扱いは関数（6.3 節）と同じである。

LLVM 18.1 の IRパーサは、グローバル変数の後ろに属性を直接書いた形も、関数と同じ `parseFnAttributeValuePairs` で読む［18.1 ソース確認済み：`parseGlobal`］。文字列の属性（`@g = global i32 7 "key"="value"`）も、文字列でない属性を `,` を付けずに書いたもの（`@g = external global i32 align 4`、`@a = global i32 0 align 4`）も属性として読まれる。後者の `align 4` は `, align 4`（グローバル変数の配置）とは別のもので、グローバル変数の属性の集合に入り、配置の欄には移されない［18.1 ソース確認済み：関数の場合と異なり、`parseGlobal` と `validateEndOfModule` はグローバル変数の `Alignment` の属性を配置に移さない］［Clang 18.1.3 で確認済み：`@a = global i8 0 align 16` を `llvm-as` と `llvm-dis` に通すと `@a = global i8 0 #0` と `attributes #0 = { align=16 }` になり、llc（x86_64）の出力に `.p2align` が付かない］。

LLVM 18.1 の IR出力処理はグローバル変数の属性を必ず `#N` として出力する［18.1 ソース確認済み：`printGlobal` の `Out << " #" << Machine.getAttributeGroupSlot(Attrs)`］ため、直接書いた形は IR出力処理が出力しない形であり、Clang 18.1 の出力には現れない。本仕様では、関数（6.3 節）と同じく、直接書かれた属性は要素にせず、書かれたとおりに `<unparsed>` として報告する（18 章）。変換器はこれらの語を初期化子として読まない。宣言（`external`・`extern_weak`）は初期化子を持たない［18.1 ソース確認済み：`parseGlobal` は宣言のリンケージでは初期化子を読まない］ため、型の後の語はすべて属性である。

```xml
<!-- @g = global i32 7, align 4 "key"="value" -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <var><type>i32</type><value>7</value></var>
  <align>4</align>
  <attrs/>
  <metadata/>
  <unparsed>"key"="value"</unparsed>
</global>
```

```xml
<!-- @g = dso_local global i32 0, section ".data.x", partition "p1", code_model "large",
         no_sanitize_address, comdat($c), align 4, !dbg !0 #0 -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <var><type>i32</type><value>0</value></var>
  <section>.data.x</section>
  <partition>p1</partition>
  <code_model>large</code_model>
  <no_sanitize_address/>
  <comdat>$c</comdat>
  <align>4</align>
  <dso_local/>
  <attrs><attribute>#0</attribute></attrs>
  <metadata><data><name>!dbg</name><value>!0</value></data></metadata>
</global>
```

これら以外の項目は出力せず、`<unparsed>` として報告する（18 章）。

`global` / `constant` より前の修飾のうち、括弧付きの引数を取るものは引数を内容とする要素にする［18.1 ソース確認済み：`thread_local(...)` と `addrspace(N)` は `global` / `constant` より前に出力される］。

```xml
<!-- @g = internal addrspace(1) global [4 x i32] [...] -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <array>...</array>
  <internal/>
  <addrspace>1</addrspace>
  <attrs/>
  <metadata/>
</global>

<!-- @t = thread_local(initialexec) global i32 0, align 4 -->
<global>
  ...
  <thread_local>initialexec</thread_local>
  <attrs/>
  <metadata/>
</global>
```

初期化子が `[ ... ]` 形式の配列定数である場合は、`<value>` の代わりに `<value_info>` を置いて次元ごとに分解する（11.1 節）。ベクトル定数も `<value_info>` で要素ごとに分解する（7.6 節）。`zeroinitializer` や `c"..."` のように `[ ]` を持たない初期化子［18.1 ソース確認済み］は `<value>` にそのまま入れる。初期化子が定数式であれば、`<value>` の中に定数式の要素を置く（9.5 節）。

#### 構造体の初期化子

グローバル変数の初期化子は、コア型要素の中に置く。構造体の初期化子（`{ ... }`、パック構造体なら `<{ ... }>`）は、この規則をメンバーごとに当てはめて分解する。

分解の前に、初期化子を構造体の型と照合する。要素の数、パック構造体かどうか、各要素の型がメンバーの型と一致しなければ、誤った入力としてエラーで変換を中止する（18.5 節）。これは LLVM 18.1.3 の IRパーサが行う確認と同じである［18.1 ソース確認済み：`LLParser.cpp` は `initializer with struct type has wrong # elements`、`packed'ness of initializer and type don't match`、`element N of struct initializer doesn't match struct element type` のエラーにする］。名前付きの構造体は型定義のメンバーと照合し、型定義が無い場合や不透明型の場合もエラーとする。

- **名前の無い構造体**：型から作ったメンバーの要素それぞれの中に、そのメンバーの初期化子を置く。スカラのメンバーなら `<var>` の中に `<value>`、配列のメンバーなら `<array>` の中に `<value_info>` または `<value>`、構造体のメンバーなら同じ規則を入れ子に適用する
- **名前付きの構造体**：参照の側にはメンバーの要素が無いので、初期化子に書かれた各要素の型と値から、メンバーの要素を作って `<type>` の後に並べる
- **初期化子が `{ ... }` の形でない場合**（`zeroinitializer` や定数式など）：メンバーには分解せず、11 章冒頭の規則どおり `<structure>` の直下に `<value>` として書かれたとおり入れる。名前の無い構造体では、型から作ったメンバーの要素（値を持たない）の後に置く

```xml
<!-- @g2 = global { i32, double } { i32 1, double 2.0 } -->
<structure>
  <var>
    <type>i32</type>
    <value>1</value>
  </var>
  <var>
    <type>double</type>
    <value>2.0</value>
  </var>
</structure>

<!-- @p = global %struct.P { i32 1, double 2.0 } -->
<structure>
  <type>%struct.P</type>
  <var>
    <type>i32</type>
    <value>1</value>
  </var>
  <var>
    <type>double</type>
    <value>2.0</value>
  </var>
</structure>

<!-- @m = global { i32, [4 x i8] } { i32 1, [4 x i8] zeroinitializer } -->
<structure>
  <var>
    <type>i32</type>
    <value>1</value>
  </var>
  <array>
    <len_info>
      <len>4</len>
    </len_info>
    <type>i8</type>
    <value>zeroinitializer</value>
  </array>
</structure>

<!-- @z = global %struct.P zeroinitializer -->
<structure>
  <type>%struct.P</type>
  <value>zeroinitializer</value>
</structure>

<!-- @b = global { i32, i8 } zeroinitializer  （名前の無い構造体：メンバーの要素の後に <value>） -->
<structure>
  <var>
    <type>i32</type>
  </var>
  <var>
    <type>i8</type>
  </var>
  <value>zeroinitializer</value>
</structure>
```

パック構造体も同じ形で、要素名が `<packed_structure>` になる。

名前の無い構造体では、メンバーの型が型（`{ i32, double }`）と初期化子（`{ i32 1, double 2.0 }`）の 2 か所に書かれるが、出力には 1 回だけ現れる。上の照合で両者が一致することを確かめたうえで、残余の検査では、初期化子側の型もメンバーの `<type>` によって反映されたものとして扱う（18.3 節）。

#### `alias` と `ifunc`

`alias` と `ifunc` は変数ではなく、既存のものを指す新しいシンボルである［公式資料で確認済み：LLVM 18.1.3 LangRef（Aliases と IFuncs の節）］。エイリアス元はグローバル値（関数またはグローバル変数）か定数式であり［公式資料で確認済み：LLVM 18.1.3 LangRef（Aliases の節）］、`ifunc` の指す先は実行時にリゾルバ関数を呼び出すことで決まる［公式資料で確認済み：LLVM 18.1.3 LangRef（IFuncs の節）］。

LLVM 18.1 の IR出力処理はこれらを `alias 型, エイリアス元` / `ifunc 型, リゾルバ` の後に `, partition "…"` を付けて出力する。最初の型は左辺の値の型である［18.1 ソース確認済み：`printAlias` / `printIFunc` は `getValueType()` を出力する］。エイリアス元とリゾルバは、定数式でなければ型付きで、定数式なら型なしで出力される［18.1 ソース確認済み：`writeOperand(Aliasee, !isa<ConstantExpr>(Aliasee))`］。

これらは次のように変換する。

- 左辺は他の `<global>` と同じく `<name>` とする
- `alias` と `ifunc` の値の型は、`getelementptr` の型と同じく 7 章のコア型要素で記述する（下の「`alias` と `ifunc` の値の型」）。初期化子は無いので、コア型要素の中に `<value>` や `<value_info>` は置かない
- エイリアス元は `<aliasee>`、リゾルバは `<resolver>` とし、型付きなら `<type>` と `<value>`、定数式なら `<value>` のみを持つ。定数式は `<value>` の中に定数式の要素として置く（9.5 節）
- `partition` は `<partition>` とする

```xml
<!-- @a = alias i32, ptr @g, partition "p2" -->
<global>
  <name>@a</name>
  <kind>alias</kind>
  <var>
    <type>i32</type>
  </var>
  <aliasee>
    <type>ptr</type>
    <value>@g</value>
  </aliasee>
  <partition>p2</partition>
  <attrs/>
  <metadata/>
</global>

<!-- @b = alias i8, getelementptr (i8, ptr @g, i64 1) -->
<global>
  <name>@b</name>
  <kind>alias</kind>
  <var>
    <type>i8</type>
  </var>
  <aliasee>
    <value>
      <getelementptr>
        <var>
          <type>i8</type>
        </var>
        <input>
          <ptr>@g</ptr>
        </input>
        <indices>
          <index>
            <type>i64</type>
            <value>1</value>
          </index>
        </indices>
      </getelementptr>
    </value>
  </aliasee>
  <attrs/>
  <metadata/>
</global>

<!-- @i = ifunc void (), ptr @res, partition "p3" -->
<global>
  <name>@i</name>
  <kind>ifunc</kind>
  <function>
    <type>void</type>
    <args/>
  </function>
  <resolver>
    <type>ptr</type>
    <value>@res</value>
  </resolver>
  <partition>p3</partition>
  <attrs/>
  <metadata/>
</global>
```

##### `alias` と `ifunc` の値の型

| 値の型 | 例 | XML |
|---|---|---|
| スカラ | `i32` | `<var><type>i32</type></var>` |
| 配列 | `[2 x [3 x i32]]` | `<array>`（`<len_info>` に 2 と 3、`<type>i32</type>`） |
| ベクトル | `<4 x float>` | `<vector><len>4</len><type>float</type></vector>` |
| 名前付きの型 | `%struct.P` | `<structure><type>%struct.P</type></structure>` |
| 名前の無い構造体 | `{ i32, %struct.P }` | `<structure>` の中にメンバーを並べる |
| 関数 | `void (i32, ptr)` | `<function>` |

名前付きの型は、他の箇所と同じく型名のまま `<structure>` の `<type>` に入れる（5.5 節）。配列の要素や名前の無い構造体のメンバーに現れる型名も同様である。

関数型は、戻り値型を `<type>`、引数の型を `<args>` の中の `<arg><type>` とし、可変長引数の `...` を `<vararg/>` とする。`<define>`（6.2 節）に揃えた形である。戻り値型と引数の型は 7.10 節の規則で記述する。

```xml
<!-- %struct.P = type { i32, double }
     @ps = global [2 x %struct.P] zeroinitializer
     @ps2 = alias [2 x %struct.P], ptr @ps -->
<global>
  <name>@ps2</name>
  <kind>alias</kind>
  <array>
    <len_info>
      <len>2</len>
    </len_info>
    <type>
      <structure>
        <type>%struct.P</type>
      </structure>
    </type>
  </array>
  <aliasee>
    <type>ptr</type>
    <value>@ps</value>
  </aliasee>
  <attrs/>
  <metadata/>
</global>

<!-- @fv = alias i32 (ptr, ...), ptr @fvar -->
<global>
  <name>@fv</name>
  <kind>alias</kind>
  <function>
    <type>i32</type>
    <args>
      <arg>
        <type>ptr</type>
      </arg>
      <vararg/>
    </args>
  </function>
  <aliasee>
    <type>ptr</type>
    <value>@fvar</value>
  </aliasee>
  <attrs/>
  <metadata/>
</global>
```

この例の IR は 3 行からなり、型定義とグローバル変数の行は `<ident_struct>` と別の `<global>` に変換される。この 3 行は `llvm-as` 18.1.3 を通り、`llvm-dis` も同じ 3 行を出力する。`@fv` の例は、`@fvar` を `define i32 @fvar(ptr %p, ...)` として補って `llvm-as` を通ることを確かめた。

`<aliasee>` と `<resolver>` を別の要素名にしているのは、`<aliasee>` が指す先そのものであるのに対し、`<resolver>` は指す先ではなく、指す先を決めるために呼び出される関数だからである。

`<attrs>` と `<metadata>` は他の `<global>` と揃えて出力する。LLVM 18.1.3 の IR出力処理（`printAlias` / `printIFunc`）は属性グループ参照もメタデータ添付も出力しないため、これらは常に空になる［18.1 ソース確認済み］。

### 11.1 `<value_info>`

初期化子が `[ ... ]` 形式の配列定数である場合、`<value>` の代わりに `<value_info>` を出力し、次元ごとに分解する。分解は外側から 1 段ずつ剥がす繰り返し処理であり、次元数に依存しない。

**手順**

1. 最も外側の `[ ]` を外し、トップレベルのカンマで要素に分割する
2. 分割した要素が配列でなければ最内である。各要素について、その要素を表すコア型要素（スカラなら `<var>`）を作り、その中に値を入れて、`<value_info>` の直下に並べて終了する
3. 配列であれば、各要素について以下を行う
4. 要素の先頭の型（`[2 x i32]` など）から `<len_info>` と `<type>`（7.2 節）を作り、`<value_info>` の直下に置く
5. 続く値の部分が `[ ... ]` であれば、`<value_info>` を作って 1 に戻る
6. 値の部分が `[ ... ]` でなく 1 つの値で書かれている場合（`zeroinitializer`、`c"..."`、`undef` など）は、`<value>` に書かれたとおり入れる

したがって `<value_info>` の子要素は次のいずれかである。

| 階層 | 子要素 |
|---|---|
| 最内 | 要素ごとのコア型要素（`<var>`、`<vector>`、`<structure>`、`<packed_structure>`）。値はその中に入る |
| それ以外 | 要素ごとに `<len_info>`、`<type>`、`<value_info>` または `<value>` の 3 つ組 |

最内の各要素の中身は、グローバル変数の初期化子と同じ規則で作る。スカラは `<var><type>…</type><value>…</value></var>`、構造体は 11 章「構造体の初期化子」のとおり型と照合してメンバーごとに分解する。

**1 次元の例**

```xml
<!-- @a = global [2 x double] [double 1.0, double 2.0]
     <array> の中に置かれる <value_info> の部分 -->
<value_info>
  <var>
    <type>double</type>
    <value>1.0</value>
  </var>
  <var>
    <type>double</type>
    <value>2.0</value>
  </var>
</value_info>
```

**2 次元の例**

```xml
<!-- @t = global [2 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4]] -->
<value_info>
  <len_info>
    <len>2</len>
  </len_info>
  <type>i32</type>
  <value_info>
    <var>
      <type>i32</type>
      <value>1</value>
    </var>
    <var>
      <type>i32</type>
      <value>2</value>
    </var>
  </value_info>
  <len_info>
    <len>2</len>
  </len_info>
  <type>i32</type>
  <value_info>
    <var>
      <type>i32</type>
      <value>3</value>
    </var>
    <var>
      <type>i32</type>
      <value>4</value>
    </var>
  </value_info>
</value_info>
```

**内側の要素が 1 つの値で書かれている例**

```xml
<!-- @names = global [2 x [3 x i8]] [[3 x i8] c"ab\00", [3 x i8] zeroinitializer] -->
<value_info>
  <len_info>
    <len>3</len>
  </len_info>
  <type>i8</type>
  <value>c"ab\00"</value>
  <len_info>
    <len>3</len>
  </len_info>
  <type>i8</type>
  <value>zeroinitializer</value>
</value_info>
```

**構造体を要素とする例**

```xml
<!-- %struct.P = type { i32, double }
     @ps = global [2 x %struct.P] [%struct.P { i32 1, double 2.0 }, %struct.P zeroinitializer] -->
<value_info>
  <structure>
    <type>%struct.P</type>
    <var>
      <type>i32</type>
      <value>1</value>
    </var>
    <var>
      <type>double</type>
      <value>2.0</value>
    </var>
  </structure>
  <structure>
    <type>%struct.P</type>
    <value>zeroinitializer</value>
  </structure>
</value_info>
```

**3 次元の例**

入力:

```llvm
@cube = global [2 x [2 x [2 x double]]] [[2 x [2 x double]] [[2 x double] [double 1.0, double 2.0], [2 x double] [double 3.0, double 4.0]], [2 x [2 x double]] [[2 x double] [double 5.0, double 6.0], [2 x double] [double 7.0, double 8.0]]], align 16
```

LLVM 18.1 の IR出力処理はグローバル変数の定義を 1 行で出力し［18.1 ソース確認済み：`printGlobal`］、変換器も 1 行を 1 つの定義として読むため、入力は 1 行で示す。

出力:

```xml
<global>
  <name>@cube</name>
  <kind>global</kind>
  <array>
    <len_info>
      <len>2</len>
      <len>2</len>
      <len>2</len>
    </len_info>
    <type>double</type>
    <value_info>
      <len_info>
        <len>2</len>
        <len>2</len>
      </len_info>
      <type>double</type>
      <value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>1.0</value>
          </var>
          <var>
            <type>double</type>
            <value>2.0</value>
          </var>
        </value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>3.0</value>
          </var>
          <var>
            <type>double</type>
            <value>4.0</value>
          </var>
        </value_info>
      </value_info>
      <len_info>
        <len>2</len>
        <len>2</len>
      </len_info>
      <type>double</type>
      <value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>5.0</value>
          </var>
          <var>
            <type>double</type>
            <value>6.0</value>
          </var>
        </value_info>
        <len_info>
          <len>2</len>
        </len_info>
        <type>double</type>
        <value_info>
          <var>
            <type>double</type>
            <value>7.0</value>
          </var>
          <var>
            <type>double</type>
            <value>8.0</value>
          </var>
        </value_info>
      </value_info>
    </value_info>
  </array>
  <align>16</align>
  <attrs/>
  <metadata/>
</global>
```

各組の `<len_info>` はその要素の型を 7.1 節の手順で解決したものである。最外の階層では要素の型が `[2 x [2 x double]]` で次元が 2 つ残っているため `<len>` が 2 つ、その 1 つ内側では `[2 x double]` なので `<len>` が 1 つになる。

---

## 12. `<declarations>`

`declare` 行を保持する。子要素の構造は `<define>` と同じだが、`<block>` を持たない。`<Function_Attrs>` は `<define>` と同様、常に最後の子要素として出力する。

```xml
<declarations>
  <declare>
    <type>i32</type>
    <func_name>@g</func_name>
    <args>
      <arg><type>i32</type></arg>
    </args>
    <dso_local/>
    <local_unnamed_addr/>
    <attrs>
      <attribute>#1</attribute>
    </attrs>
    <metadata/>
    <Function_Attrs description="nounwind"/>
  </declare>
</declarations>
```

`<declare>` はブロックを持たないため、末尾 3 つは、要素レベルの `<unparsed>`（18.2 節）を除いて常に `<attrs>` `<metadata>` `<Function_Attrs>` である。

---

## 13. 属性グループ

```xml
<!-- attributes #0 = { noinline nounwind memory(argmem: readwrite) "frame-pointer"="all"
                        "no-trapping-math"="true" "uniform-work-group-size" } -->
<attribute_groups>
  <attribute_group>
    <id>#0</id>
    <noinline/>
    <nounwind/>
    <memory>
      <default>none</default>
      <argmem>readwrite</argmem>
      <inaccessiblemem>none</inaccessiblemem>
    </memory>
    <string_attr>
      <key>frame-pointer</key>
      <value>all</value>
    </string_attr>
    <string_attr>
      <key>no-trapping-math</key>
      <value>true</value>
    </string_attr>
    <string_attr>
      <key>uniform-work-group-size</key>
    </string_attr>
  </attribute_group>
</attribute_groups>
```

`attributes #N = { ... }` の `{ }` の中の属性を、書かれた順に 1 つずつ要素にして `<id>` の後に並べる。値を持たない属性は同名の空要素、括弧付きの引数を取る属性（`uwtable(sync)` など）は括弧の中身を内容とする要素とする。ただし `memory`、`allocsize`、`vscale_range`、`allockind`、`nofpclass` は引数を分解する（6.3 節）。`名前=値` の形の属性も、値を内容とする要素とする（`alignstack=16` → `<alignstack>16</alignstack>`）。LLVM 18.1 の IR出力処理が属性グループの中でこの形で出力するのは `align=N`、`alignstack=N`、`dereferenceable=N`、`dereferenceable_or_null=N` の 4 つであり、属性グループの外ではそれぞれ `align N`、`alignstack(N)`、`dereferenceable(N)`、`dereferenceable_or_null(N)` と出力する［18.1 ソース確認済み：`llvm/lib/IR/Attributes.cpp` の `Attribute::getAsString` が、属性グループの中かどうかで書き分ける］。

引用符で囲まれた文字列の属性は、1 つずつ `<string_attr>` とし、キーを `<key>`、値を `<value>` に入れる。`"キー"` だけの形では `<value>` を出力しない。キーと値は引用符を除き、中身は書かれたとおりに残す。`"キー"=""` と書かれていれば空要素 `<value/>` となる。

キーと値を XML の属性名・属性値にせず要素の内容とするのは、キーに任意の文字列を書けるためである。LLVM 18.1.3 の IRパーサは、文字列の属性のキーとして任意の文字列定数を受け付ける［18.1 ソース確認済み：`parseStringAttribute` は `Lex.getStrVal()` をそのままキーとする］。このため、空白や `:` など XML の名前に使えない文字を含むキーも構文上は書ける。Clang 18.1.3 も、そのようなキーを出力することがある。OpenMP の `declare simd` を付けた関数には、関数名を含む `"_ZGVbN4v_関数名"` のようなキーの属性が付き［18.1 ソース確認済み：`clang/lib/CodeGen/CGOpenMPRuntime.cpp` が `Fn->getName()` をキーに含める］、関数名は `__asm__("…")` で任意の文字列にできるためである。cc1 のオプション `-default-function-attr` も、任意のキーの属性を付ける［18.1 ソース確認済み：`clang/lib/CodeGen/CGCall.cpp`］［Clang 18.1.3 で確認済み：`__asm__("my func:1")` と `#pragma omp declare simd` で `"_ZGVbN4v_my func:1"` が、`-Xclang -default-function-attr -Xclang "my key:x=1"` で `"my key:x"="1"` が出力される］。

なお LLVM 18.1.3 の IRパーサは、`"キー"` だけの形を値が空文字列の属性として登録する［18.1 ソース確認済み：`parseStringAttribute` は `=` が無いとき空の `Val` で `B.addAttribute(Attr, Val)` を呼ぶ］。したがって `"キー"` と `"キー"=""` は LLVM の内部では同じ属性になる。LLVM 18.1 の IR出力処理は、値が空の文字列属性を `"キー"` の形で出力し、`"キー"=""` の形は出力しない［18.1 ソース確認済み：`llvm/lib/IR/Attributes.cpp` の `Attribute::getAsString` は、値が空でないときだけ `="値"` を付ける］［Clang 18.1.3 で確認済み：`"key"=""` を `llvm-as` と `llvm-dis` で往復させると `"key"` と出力される］。本仕様では書かれた形を区別して残す。

これらのいずれにも当てはまらない記述は要素にせず、`<unparsed>` として報告する（18 章）。

---

## 14. メタデータ

モジュールレベルのメタデータの行は、名前付き（`!llvm.module.flags = !{...}` など、14.1 節）と番号付き（`!0 = ...`、14.2 節）の 2 種類があり、どちらもセクション要素 `<metadata_defs>`（3 章）の中に、入力の順に並べる。命令や関数に添付するメタデータ（`!dbg !5` など）は 9.4 節の `<metadata>` である。

### 14.1 `<named_metadata>`

`!llvm.module.flags` のように名前を持つメタデータである。値は必ず `!{ ... }` の形である［18.1 ソース確認済み：`parseNamedMetadata`］。それ以外の値（`!llvm.foo = !"bar"` など）は、誤った入力として変換を中止する（18.5 節）。中身は他のメタデータノードへの参照 `!N` の並びであるが、LLVM 18.1 の IRパーサは `!DIExpression(...)` の直接記述も受け付ける［18.1 ソース確認済み］。`<nodes>` の中に、トップレベルのカンマで区切った各要素を `<node>` として並べる。

```xml
<!-- !llvm.module.flags = !{!0, !1} -->
<named_metadata>
  <name>!llvm.module.flags</name>
  <nodes>
    <node>!0</node>
    <node>!1</node>
  </nodes>
</named_metadata>
```

参照が 1 つも無い `!llvm.dbg.cu = !{}` は `<nodes/>` となる。

### 14.2 `<metadata_def>`

`!0 = ...` のように番号で識別されるメタデータの定義である。

右辺の `!` より前に書かれるキーワードは `storage` 属性に入れる。LLVM の `StorageType { Uniqued, Distinct, Temporary }` に対応する情報であり［18.1 ソース確認済み：`llvm/include/llvm/IR/Metadata.h` の `enum StorageType { Uniqued, Distinct, Temporary };`］、テキスト IR に現れるのは `distinct` のみである［18.1 ソース確認済み：`parseStandaloneMetadata` が `!` より前に受け付けるキーワードは `distinct` のみ］。属性が無いノードは uniqued である。

```xml
<!-- !9 = distinct !{!9, !0} -->
<metadata_def storage="distinct">
  <name>!9</name>
  <mdtuple>
    <elem>!9</elem>
    <elem>!0</elem>
  </mdtuple>
</metadata_def>
```

右辺の形によって、`<name>` に続く子要素が 3 通りに分かれる。

**`!{ ... }`** — `<mdtuple>` を置き、トップレベルのカンマで区切った各要素を `<elem>` として並べる。LLVM の用語では `!{ ... }` は MDTuple であり、`!DISubprogram(...)` などの特殊ノードと合わせて MDNode の一種である［18.1 ソース確認済み：`parseStandaloneMetadata` では `!{ ... }` を `parseMDTuple` が、特殊ノードを `parseSpecializedMDNode` が解析し、いずれも `MDNode` として扱われる］。要素名は、この 2 つを取り違えないよう狭い方の名前を採っている。各要素は 1 つの値であり［18.1 ソース確認済み：`parseMDNodeVector` は各要素を `null` か `parseMetadata` で 1 つずつ読む］、`<elem>` の中身は要素の形によって次のように記述する。

- **型付きの値**（`i32 7`、`[2 x i32] [i32 1, i32 2]`、`ptr getelementptr (...)` など）：`<elem>` の中に `<type>` と `<value>` を置く。`<type>` は 7.10 節、`<value>` は 9.5 節の規則で記述する。`i32 7` は `<type>i32</type><value>7</value>`、集約定数は `<value>` の中のコア型要素と `<value_info>`、定数式は `<value>` の中の定数式の要素となる
- **`!DIExpression(...)`**：`<elem>` の中に `<DIExpression>` を置き、引数を `<value>` として並べる
- **`!N`、`!"文字列"`、`null`**：テキストとして保持する

LLVM 18.1.3 の IR出力処理が要素の位置にノードを直接書くのは `DIExpression` と `DIArgList` だけで、それ以外のノードは `!N` の参照として書かれる［18.1 ソース確認済み：`AsmWriter.cpp` の `WriteAsOperandInternal`］。`DIArgList` は関数内でしか使えないため［18.1 ソース確認済み：`parseDIArgList` は関数の状態を要求する］、`!N = ...` の要素には現れない。IRパーサは要素の位置に `!{ ... }` を直接書くことも受け付けるが［18.1 ソース確認済み：`parseMetadata`］、LLVM 18.1.3 の IR出力処理はこれを別のノードとして `!N` で出力する［Clang 18.1.3 で確認済み：`llvm-as` と `llvm-dis` で往復させると `!1` に分けられる］。直接書かれた場合は、その要素をテキストとして保持する。

```xml
<!-- !0 = !{i32 7, !"Dwarf Version", i32 5} -->
<metadata_def>
  <name>!0</name>
  <mdtuple>
    <elem>
      <type>i32</type>
      <value>7</value>
    </elem>
    <elem>!"Dwarf Version"</elem>
    <elem>
      <type>i32</type>
      <value>5</value>
    </elem>
  </mdtuple>
</metadata_def>
```

要素が無い `!1 = !{}` は `<mdtuple/>` となる。

**`!7` または `!"文字列"`** — 単一の値なので `<mdtuple>` を挟まず、`<value>` を `<metadata_def>` の直下に置く。**ただし LLVM 18.1 の IRパーサは、番号付きメタデータの右辺としてこの形を受け付けない**［18.1 ソース確認済み：`parseStandaloneMetadata` は `distinct` の後に特殊ノードか `!{ ... }` のみを受け付ける］。したがってこの形は LLVM 18.1 の IR には現れず、本項の定義と下の例は、LLVM 18.1 に存在しない構文に対するものである。

```xml
<!-- !2 = !"clang version 18.1.0" -->
<metadata_def>
  <name>!2</name>
  <value>!"clang version 18.1.0"</value>
</metadata_def>
```

**`!識別子( ... )`** — 識別子を要素名とする（先頭の `!` は XML の要素名に使えないため除く）。ここでいう識別子は、英字または `_` で始まり、英数字と `_` からなる並びである［18.1 ソース確認済み：`llvm/include/llvm/IR/Metadata.def` に定義された特殊ノードの名前 31 個（`DILocation` から `DIGenericSubrange` まで）はすべて英字のみからなり、`LLParser.cpp` の `parseSpecializedMDNode` はこの一覧に無い名前を `expected metadata type` のエラーとして受け付けない］。`!DISubprogram(...)` の識別子は `DISubprogram` である。括弧の中はトップレベルのカンマで区切り、`key: value` の形であればキーを要素名、値を内容とする。キーを持たない位置引数は `<value>` とする。［18.1 ソース確認済み：特殊ノードのフィールドは `名前: 値` の形で、`DIExpression` の引数は位置引数として出力される］

名前が `value` のフィールド（`!DIEnumerator(name: "A", value: 0)` の `value: 0` など）も、キーを要素名とする規則により `<value>` となるため、位置引数と同じ要素名になる。ただし両者はノードの種類によって区別できる。位置引数を取る特殊ノードは `DIExpression` と `DIArgList` だけであり、どちらも `名前: 値` の形のフィールドを持たない。それ以外の特殊ノードは `名前: 値` の形のフィールドだけを取り、位置引数を持たない［18.1 ソース確認済み：`LLParser.cpp` の特殊ノードの解析関数 31 個のうち、`parseDIExpression` と `parseDIArgList` は値をカンマ区切りで読むだけで、`parseDIAssignID` は引数を取らず、残りの 28 個はすべて `PARSE_MD_FIELDS()` で `名前: 値` の形だけを読む］。したがって `<DIExpression>` の中の `<value>` は位置引数、それ以外の特殊ノードの中の `<value>` は `value:` フィールドである。`DIArgList` は関数内のメタデータ引数にだけ現れ、その引数は `<value>` ではなく `<arg>` とする（9.5 節）。

```xml
<!-- !4 = distinct !DISubprogram(name: "main_kernel0", scope: !5, file: !5, line: 12, unit: !6, spFlags: DISPFlagDefinition) -->
<metadata_def storage="distinct">
  <name>!4</name>
  <DISubprogram>
    <name>"main_kernel0"</name>
    <scope>!5</scope>
    <file>!5</file>
    <line>12</line>
    <unit>!6</unit>
    <spFlags>DISPFlagDefinition</spFlags>
  </DISubprogram>
</metadata_def>

<!-- !8 = !DIExpression(DW_OP_plus_uconst, 4) -->
<metadata_def>
  <name>!8</name>
  <DIExpression>
    <value>DW_OP_plus_uconst</value>
    <value>4</value>
  </DIExpression>
</metadata_def>
```

フィールドの値は引用符を含めてそのまま保持する。`<DISubprogram>` の中の `<name>` は、`<metadata_def>` 直下の `<name>`（ノード自身の識別子）とは別のものである。

---

## 15. `<module_asms>`

`module asm "..."` は、モジュール全体に付くインラインアセンブリである。LLVM 18.1.3 の IR出力処理はモジュールのアセンブリ文字列を改行で区切り、1 行ずつ `module asm "..."` として、`target` の行の後、型定義より前に出力する［18.1 ソース確認済み：`printModule`］。

1 行を 1 つの `<module_asm>` とし、引用符を除いた中身を書かれたとおりに入れる。`<module_asm>` はセクション要素 `<module_asms>` にまとめる。

```xml
<!-- module asm "nop"
     module asm ".globl foo" -->
<module_asms>
  <module_asm>nop</module_asm>
  <module_asm>.globl foo</module_asm>
</module_asms>
```

---

## 16. `<comdats>`

comdat 定義 `$名前 = comdat 選択種別` を `<comdat>` とし、名前を `<name>`、選択種別を `<selection>` に入れる。`<comdat>` はセクション要素 `<comdats>` にまとめる。選択種別は `any` `exactmatch` `largest` `nodeduplicate` `samesize` の 5 つである［18.1 ソース確認済み：`Comdat::print`］。5 つのうち必ず 1 つだけが入る値なので、空要素ではなく `<selection>` の内容とする。これら以外の選択種別を持つ行は変換せず、モジュールレベルの `<unparsed>` に残す（18.1 節）。

```xml
<!-- $c = comdat any -->
<comdats>
  <comdat>
    <name>$c</name>
    <selection>any</selection>
  </comdat>
</comdats>
```

関数やグローバル変数の `comdat($c)`（6.3 節、11 章）は、この `<name>` を参照する。

---

## 17. モジュールのサマリー

`^0 = module: (...)` のように `^番号 = ` で始まる行は、モジュールのサマリー（`ModuleSummaryIndex`）の項目である。LLVM 18.1.3 の IR出力処理はこれらを `printModuleSummaryIndex` で出力し、項目の種類は `module:`、`gv:`、`typeid:`、`typeidCompatibleVTable:`、`flags:`、`blockcount:` の 6 つである［18.1 ソース確認済み：`AsmWriter.cpp` の `printModuleSummaryIndex`。解析は `LLParser.cpp` の `parseSummaryEntry`］。`printModuleSummaryIndex` を呼ぶのは `ModuleSummaryIndex::print` のみで、IR のモジュールを出力する `Module::print`（`printModule`）からは呼ばれない［18.1 ソース確認済み］。Clang 18.1.3 は、`-S -emit-llvm` に `-flto=thin` または `-flto=full` を付けた場合に、これらの行を `.ll` の末尾に出力する。付けない場合は出力しない［Clang 18.1.3 で確認済み］［18.1 ソース確認済み：`clang/lib/CodeGen/BackendUtil.cpp` は `.ll` を出力する場合（`Backend_EmitLL`）、ThinLTO の準備時と、`shouldEmitRegularLTOSummary`（LTO の準備時で、ターゲットのベンダーが Apple でない場合）が真の場合に、`PrintModulePass` にサマリーの出力を指示する］。`gv:`、`typeid:`、`typeidCompatibleVTable:` の行には `; guid = ...` というコメントが付く［18.1 ソース確認済み：`printModuleSummaryIndex` は `typeid:` と `typeidCompatibleVTable:` の行の末尾に、`printSummaryInfo` は `gv:` の行の末尾に、`; guid = ` と GUID を出力する。`gv:` の行では、値の名前が分かっている場合に付く］。

サマリーは IR のモジュールそのものではないため、項目の中身は要素に変換しない。入力に含まれていた場合は、ルート要素の最後の子要素として `<summary>` を 1 つ置き、その中に各行を `<line>` として入力の順に並べる。`<line>` には、行を末尾のコメント（`; guid = ...` など）も含めて入れる。コメントは書かれたとおりに残す。コードの部分は、字句の間の空白を IR出力処理の形（`, ` と `: ` で区切り、括弧の内側に空白を入れず、`=` の前後に空白 1 つ、コメントの前に空白 1 つ）にそろえ、行頭の空白を除く（18.6 節）。サマリーの行の直前にあるコメントだけの行と、最後のサマリーの行の後ろでファイルの末尾にあるコメントだけの行も、`<comment>` にせず、行頭の空白を除いて `<line>` とする（3.1 節）。したがって `<summary>` の `<line>` は、`^番号 = ` で始まる行か、`;` で始まるコメントだけの行のどちらかである。サマリーの行が無ければ `<summary>` は出力しない。

サマリーの行が入力の途中にあっても、`<summary>` はルート要素の最後に置き、すべてのサマリーの行をその中に集める。LLVM 18.1.3 の IR出力処理はサマリーの行を常にモジュールの後ろに出力する（上記）ため、この扱いで位置が変わるのは、途中にサマリーの行を書いた入力だけである。なお LLVM 18.1.3 の IRパーサは、`gv:` の行の `name:` を、その行より前に定義された大域変数・関数に対応付けるため、名前の定義より前に書かれた `gv:` の行を誤りとする［18.1 ソース確認済み：`LLParser.cpp` の `Reference to undefined global` のエラー］［Clang 18.1.3 で確認済み：`llvm-as` がこのエラーを報告する］。したがって、サマリーの行をすべてモジュールの後ろに集めても、`gv:` の行は参照する名前の定義より後ろになるため、LLVM 18.1.3 の IRパーサが受け付ける入力は受け付けられたままである。

```xml
<!-- 入力:
     ^0 = module: (path: "a.o", hash: (0, 0, 0, 0, 0))
     ; a note
     ^1 = gv: (name: "f", summaries: (...)) ; guid = 14740650423002898831
     ^2 = flags: 8 -->
<LLVM-IRML>
  ...
  <summary>
    <line>^0 = module: (path: "a.o", hash: (0, 0, 0, 0, 0))</line>
    <line>; a note</line>
    <line>^1 = gv: (name: "f", summaries: (...)) ; guid = 14740650423002898831</line>
    <line>^2 = flags: 8</line>
  </summary>
</LLVM-IRML>
```

`summaries: (...)` は省略である。行の末尾の `; guid = ...` は `<line>` の中に行の一部として残り、コメントだけの行（`; a note`）は `;` から始まる別の `<line>` になるため、両者は区別できる。`<line>` は要素の内容なので、`--` を含む行（ファイル名に `--` を含む場合など）も、空白を入れずにそのまま入れられる。`14740650423002898831` は、Clang 18.1.3 が関数 `f` に対して出力した値である［Clang 18.1.3 で確認済み：`void f(void){}` を `-O1 -flto=thin -S -emit-llvm` で変換した出力］。

---

## 18. 保証範囲外の入力の扱い

本章は、変換を保証する範囲（1.1 節）の外の入力の扱いを定める。変換器が対応していない箇所は `<unparsed>` として XML に残す（18.1 節から 18.4 節）。本仕様で誤りと定めた入力は、変換を中止する（18.5 節）。実装では、IR出力処理が出力しない書き方も、できる限り変換するのが望ましい。その扱いは、実装の参考として 18.6 節に記載する。

`<unparsed>` は、変換しきれなかった入力を表す。`<unparsed>` はモジュールレベルと要素レベルの 2 つの形で現れる。

**この要素がどこにも出力されないことが、入力を取りこぼしなく変換できたことの確認になる。** 逆に言えば、`<unparsed>` が出た箇所は変換器の未対応箇所である。

### 18.1 モジュールレベル

いずれの規則にも該当しなかった行を、ルート直下のセクション要素に保持する。

```xml
<!-- source_filename "a.c" -->
<unparsed>
  <line>source_filename "a.c"</line>
</unparsed>
```

この例は、`=` が欠けているために 4 章の形に当てはまらない `source_filename` の行である。

`<line>` は `.ll` の 1 行をそのまま保持する。コメント、字下げ、行内の空白のいずれも取り除かず、18.6 節の空白や名前の書き換えも行わない。したがって `<line>` の内容と元の行は完全に一致し、モジュールレベルの `<unparsed>` の `<line>` は、逆変換でそのまま IR の行に戻る。ただし、18.6 節により複数の行をつないだ文や、1 行から分けた文は、つないだ後・分けた後の 1 文を `<line>` とする。また、文字列や名前の中の生の制御文字と ASCII でない文字、および XML 1.0 に書けない文字は、18.6 節のとおり `\XX` と書く。

### 18.2 要素レベル

行としては認識できたが、その中に出力へ反映されなかった部分が残った場合、その要素の子として `<unparsed>` を置き、**反映されなかった部分を元のテキストのまま**入れる。要素レベルの `<unparsed>` の中身は、どの要素に当たるかが決まっていないため、逆変換で IR に戻らない（1.1 節の可逆性の対象外）。

元のテキストとは、18.6 節の空白や名前の書き換えを行う前のテキストである。たとえば `memory ( none )` は `memory ( none )` のまま、`@"h"` は `@"h"` のまま入れる。ただし、18.1 節と同じく、複数の行をつないだ文は、つないだ後のテキストから取り出す。文字列や名前の中の生の制御文字と ASCII でない文字、XML 1.0 に書けない文字も、18.1 節と同じく `\XX` と書く。

```xml
<!-- call void @h() readonly -->
<call>
  <type>void</type>
  <func_name>@h</func_name>
  <args/>
  <attrs/>
  <metadata/>
  <unparsed>readonly</unparsed>
</call>
```

この例の `readonly` は、呼び出しの引数の後に直接書いた関数属性であり（10.7 節）、しかも古い書き方である（18.6 節）。`llvm-as` 18.1.3 はこの形を受け付けて `memory(read)` に置き換え、属性グループにまとめるが、LLVM 18.1 の IR出力処理はこの形を出力しないため、`<unparsed>` として報告される。

反映されなかった部分が離れた位置に複数ある場合は、連続した部分ごとに `<unparsed>` を 1 つずつ、入力での出現順に並べる。

```xml
<!-- define void @f() "a"="1" #0 "b"="2" { -->
<define>
  <type>void</type>
  <func_name>@f</func_name>
  <args/>
  <attrs><attribute>#0</attribute></attrs>
  <metadata/>
  <block>...</block>
  <unparsed>"a"="1"</unparsed>
  <unparsed>"b"="2"</unparsed>
  <Function_Attrs/>
</define>
```

この例の `"a"="1"` と `"b"="2"` は関数に直接書いた文字列属性であり（6.3 節）、間にある `#0` は `<attrs>` に反映されるので、`<unparsed>` は 2 つになる。`llvm-as` 18.1.3 はこの形を受け付けるが、LLVM 18.1 の IR出力処理は属性を属性グループにまとめて出力する［Clang 18.1.3 で確認済み］。

`<unparsed>` を持ち得るのは、命令（10.15 節の未定義の命令を含む）・デバッグレコード（10.16 節）・`<define>`・`<declare>`・`<global>`・`<ident_struct>`・`<ident_packed_struct>`・`<attribute_group>`・`<metadata_def>`・`<named_metadata>`・`<uselistorder>`・`<uselistorder_bb>` である。`<module_asm>` と `<comdat>` は、定めた形（15 章、16 章）に合わない行が 18.1 節のモジュールレベルの `<unparsed>` になるため、要素レベルの `<unparsed>` を持たない。位置は常に最後の子要素群だが、`<define>` と `<declare>` では `<Function_Attrs>` を末尾に保つため、その直前になる。

検査の単位は構文要素である。複数行にまたがる命令は結合した 1 つの命令として検査し、`<define>` はヘッダだけを検査する（本体の命令はそれぞれ個別に検査される）。コメントは検査の対象外である。

### 18.3 判定方法

入力のテキストのうち、出力のどこにも対応する記述が無い部分を「消費されなかった部分」とする。

1. 生成した部分木から、要素名・テキスト内容・属性値をすべて取り出す。ただし値が `true` の属性は、値ではなく属性名を取り出す（`vscale="true"` はソース上の `vscale` を表すため）
2. 長いものから順に、入力の中で**まだ対応付けられていない**出現位置を 1 つ探して対応付ける。トークンの境界でのみ一致させるため、`i32` が `@foo_i32` の一部に一致することはない
3. 1 回の出力は入力の 1 回の出現にしか対応しない。したがって同じ語が 2 回書かれていて出力に 1 回しか現れない場合、残る 1 回が報告される
4. 対応付けられなかった文字が連続する範囲を取り出し、両端に残った区切り（`,` `=`、空の `()`、対応の取れない括弧、構造語）を落とす
5. 残った範囲が構造語と記号だけなら報告しない

以下は出力に現れなくても消費済みとみなす。

| 種類 | 例 | 理由 |
|---|---|---|
| 構造語 | `x` `to` `label` `type` `attributes` `...` | XML の形で表現される |
| 名前付き型の名前 | `%class.bm1` | `<structure>` の `<type>` に出力される（5.5 節） |
| 構造体の初期化子の要素の型 | `{ i32 1, double 2.0 }` の `i32` | 名前の無い構造体では、メンバーの型と一致することを確認したうえで、メンバーの `<type>` によって反映されたものとみなす（11 章） |
| 区切り記号 | `,` `=` `()` `!` | 対応する構造が消費されている |

この判定は欠落の検出であり、変換結果の正しさの保証ではない。入力の各部分が出力のどこかに対応していることを確かめるだけなので、値が誤った要素に入っていても検出されない。

### 18.4 `<unparsed>` の報告

`<unparsed>` が 1 箇所でもある場合、変換器は既定では XML を出力せず、箇所の一覧を報告して止まる。`<unparsed>` を含む XML を出力するよう指定したときは、報告せずに `<unparsed>` を含む XML を出力する。指定の方法と報告の形式は、実装側で定義するものとする。

### 18.5 エラーによる中止

`<unparsed>` は、入力の一部を変換できなくても処理を続け、変換できなかった全箇所を報告する仕組みである（18.1 節から 18.4 節）。これとは別に、本仕様で誤りと定めた入力を受け取った場合は、変換そのものを中止する。現在これに当たるのは、次のものである。

- 右辺が構造体型でない型定義（5.4 節）
- 構造体の型と一致しない構造体の初期化子・構造体の定数（11 章、9.5 節）
- 2 つのオペランドの型が異なる比較・二項演算の定数式（9.5 節）
- `catchswitch` / `cleanupret` の `unwind` の後が `to caller` でも `label %bb` でもないもの（10.14 節）
- LLVM 18.1 の IRパーサが受け付けない形のターゲット拡張型（7.3 節）
- 型付きポインタ（7.3 節）
- 形が誤っている属性の引数（`memory` `nofpclass` `allocsize` `vscale_range` `allockind`、6.3 節）
- ほかの文より後にある `source_filename`・`target` の行（4 章）
- 終端命令で終わらないブロック、ブロックの無い関数、関数内の `uselistorder` の後の命令・ラベル、`}` の無い関数（8 章）
- 初期化子の無いグローバル変数（11 章）
- 値が `!{ ... }` の形でない名前付きメタデータ（14.1 節）

誤った入力を受け取った変換器は、XML を出力せずに中止する。

また、変換の結果の要素の内容に 3.2 節の例外の外で区切り文字が入ることになった場合も、変換器の誤りとして同じく中止する。

本節で誤りと定めた入力と、22 章のスキーマの規則以外の LLVM の制約は、変換器もスキーマも検査しない。ここでいう制約とは、LangRef が各命令・各構文に定める意味の制約（オペランドの型の整合、値の範囲、組み合わせの可否、必須のフィールド、未定義動作となる条件など）であり、LLVM がそれをどの段階で検査するかを問わない。LLVM の `llvm-as` は、IRパーサ（`LLParser`）が `.ll` を解析する中で意味の制約の一部を検査して拒否し（キャストの型の組み合わせ、使用側と定義側の型の不一致、`!DICompileUnit(...)` などの必須フィールド、`align` の上限、`cmpxchg` の順序の組み合わせ、データレイアウト文字列の値など）、解析の後に Verifier（`llvm/lib/IR/Verifier.cpp` の `verifyModule`）で残りを検査して、落ちた入力を `assembly parsed, but does not verify as correct!` として終了コード 1 で拒否する［18.1 ソース確認済み：`llvm/tools/llvm-as/llvm-as.cpp` は解析の後に `verifyModule` を呼ぶ。`Verifier.cpp` の冒頭と `llvm/docs/Passes.rst` の「`verify`: Module Verifier」に Verifier の検査項目が列挙されている：二項演算の両オペランドの型が同じこと、`phi` が各先行ブロックに対応する組を持つこと、ブロックが終端命令で終わること、組み込み関数の引数・戻り値の型など］。IRパーサが解析中に検査するもの、Verifier が検査するもの、どちらも検査しないもの（`llvm-as` が受け付けるが意味上は誤りまたは未定義動作となる IR）のいずれも、本仕様の検査対象外である。本仕様は IR の構文を XML の構造に写すものであり、これらの制約に反する入力も、構文の形どおりに変換され、22 章のスキーマに妥当となりうる。逆変換も同じく構文の形どおりに IR に戻すので、制約違反はそのまま残る（1.1 節の可逆性は、LLVM 18.1 の `llvm-as` が受け付ける IR についてだけ定める）。IR が LLVM として正しいかは、変換の前後に `llvm-as` で確かめることとする（23 章）。

### 18.6 LLVM 18.1 の IR出力処理が出力しない書き方

本節は、IR出力処理が出力しない書き方の扱いを、実装の参考として記載する。本節の「同じ XML にする」「次の行とつなぐ」などの記述も、仕様として定めるものではなく、実装がその書き方を変換する場合の参考である。仕様として変換を保証する範囲は 1.1 節のとおりである。

LLVM 18.1 の IRパーサは改行を空白と同じに扱う［18.1 ソース確認済み：`LLLexer.cpp` は `'\n'` を `' '` と同じく読み飛ばす］。そのため、IR出力処理が 1 行に書く文が複数の行に分かれていたり、1 行に複数の文が書かれていたりしても、IRパーサは同じ IR として読む。変換器は、変換の前に入力の行を次のように 1 文 1 行に整える。IR出力処理が出力する形の行は変えない。

| 入力 | 扱い |
|---|---|
| 複数の行にまたがる文字列 | 1 行につなぐ。文字列の中の改行は、IR出力処理と同じく `\0A` と書く |
| 関数の外で、括弧が閉じていない文、`,` か `=` で終わる文、`@` 名がまだ無い `declare`・`define` の行、`global`・`constant` の語がまだ無いグローバル変数の行、初期値の前で終わるグローバル変数の行（表の後に記す。`@g = global i32` の次の行が `0, align 4` など）、名前だけの行（`@q` の次の行が `= global i32 3`）、値を取る語（`section`、`align` など）で終わる文、次の行が `,` `[` `(` `<` `{` や関数属性の語（`nounwind`、`memory(...)` など）、`#N` で始まる文 | 次の行とつなぐ |
| `define` の行で `{` までが複数の行にあるもの | `{` までをつなぐ |
| `define ... { 命令 }` のように関数全体が 1 行にあるもの | 見出し、命令、`}` の行に分ける |
| 関数の中で、ラベルと命令が同じ行にあるもの（`entry: %x = ...`、`br label %a b:`） | ラベルと命令の行に分ける |
| 関数の中で、括弧（`{` `(`、`switch` 以外の `[`）が閉じていない命令、`,` で終わる命令、次の行が `(` か `,` で始まる命令 | 次の行とつなぐ |
| 関数の中で、最後の命令と関数の終わりの `}` が同じ行にあるもの（`ret void}`） | 命令と `}` の行に分ける |
| 関数の中で、1 行に命令が 2 つ以上あるもの（`%a = ... %b = ...`、`store ... align 4 ret void`） | 命令ごとの行に分ける。`%x =` の無い命令は opcode の語から始まるとみなす。ただし `atomicrmw` の後の演算名（`add` など）と、`(` が続く定数式（`getelementptr (...)` など）は、命令の始まりとしない |
| 関数の外で、1 行にメタデータの定義（`!9 = !{null}!10 = ...`）やグローバル変数の定義が 2 つ以上あるもの | 定義ごとの行に分ける |

初期値の前で終わるグローバル変数の行とは、`global` か `constant` の語の後に何も無い行、または語の後に型だけがあり、リンケージが `external` でも `extern_weak` でもない行である（`@g = global i32`）。型は常に必要であり、初期値はリンケージが `external` か `extern_weak` のときだけ省ける［18.1 ソース確認済み：`LLParser.cpp` の `parseGlobal` は、リンケージが `isValidDeclarationLinkage`（`external` か `extern_weak`）でないとき初期値を読む］。ただし、次のコードのある行（コメントだけの行と空行は飛ばす）が文の始まり（`define` などの語か、`@名前 =` などの名前と `=`）であるときは、つながない［18.1 ソース確認済み：`parseTopLevelEntities` と、名前の後に `=` を求める `parseNamedGlobal` など］。この場合、つながなかった行は初期化子の無いグローバル変数となり、誤った入力として変換を中止する（11 章、18.5 節）。名前だけの行（`@` `%` `$` `!` `^` の名前）も、それだけでは文にならないので次の行とつなぐ。関数の外で表のどれにも当てはまらない行は、次の行とつながない。そのため、次の行が正しい IR の続きであっても、表に無い形（`@g = external global i32` の次の行が `align 4` など）では、次の行は 18.1 節の `<unparsed>` になる。

つないだ行の途中にあったコメントは、その文の前のコメントだけの行として扱う（3.1 節）。

このほか、IRパーサが受け付ける次の形は、IR出力処理が出力する形と同じ XML にする。

| 入力 | 扱い |
|---|---|
| opcode の直後に空白が無いもの（`fmul<4 x float>`、`ret{ i32 } ...`、`alloca[4 x i32]`） | opcode と続く部分を分けて読む |
| 文字列や名前の中の生の制御文字と、ASCII でない文字 | IR出力処理と同じく `\XX`（16 進 2 桁）と書く。ASCII でない文字は、UTF-8 の各バイトを `\XX` と書く（`c"é"` → `c"\C3\A9"`、`section "é"` → `section "\C3\A9"`、`!"é"` → `!"\C3\A9"`）［18.1 ソース確認済み：`printEscapedString` は表示できない文字を `\` と 16 進 2 桁で出力する。実行確認済み：`llvm-as` と `llvm-dis` に通すと `c"é"` は `c"\C3\A9"` と出力される］。コメントの中の ASCII でない文字は書き換えない。XML 1.0 に書けない制御文字は、コメントの中のものも同じく書き換える |
| 要素の無い集約定数 | 7.6 節 |
| 字句の間の空白の有無や数が IR出力処理と違うもの（`<16x i16>`、`[4x i8]`、`i16-1`、`fmul nsz<4 x double>`、`@g=global i32 0`、`%x=tail call i32@f(i32%a)`、`ptrtoint(ptr @g)to i64`、`, !dbg!5`、`asm"nop"`、`< { i32 } >`、`syncscope ( "x" )`、`!DIExpression ( )`）、文字列の属性の `=` の前後に空白があるもの（`"key" = "value"`） | IR出力処理が書く形（`<16 x i16>`、`i16 -1`、`nsz <4 x double>`、`@g = global i32 0`、`<{ i32 }>`、`syncscope("x")`、`"key"="value"` など）と同じ XML にする。文字列の中の空白は値そのものなのでそのまま保つ［18.1 ソース確認済み：`LLLexer.cpp` の `LexDigitOrNegative` は数字の並びの後で数を終え、`LexIdentifier` は `i` と数字の並びの後で整数型を終え、英数字と `_` の並びの後でキーワードを終える。名前（`@g`、`%x`、`!dbg`）は `isLabelChar` の文字（英数字と `-` `$` `.` `_`）の並びで終わる。`<` `{` `(` `,` `=` などの記号はそれぞれ 1 つの字句であり、パック構造体の `<{` も `<` と `{` の 2 つの字句である］［Clang 18.1.3 で確認済み：`llvm/test` の `.ll` の字句の間の空白を除いたものと増やしたもの、および空白をタブにしたものを `llvm-as` が受け付け、`llvm-as` と `llvm-dis` に通した結果が元の `.ll` と一致する］ |
| 整数を 16 進で書いたもの（`u0x10`、`s0x8000`、配列・ベクトルの要素数の `[u0x10 x i8]`） | IR出力処理は 10 進で出力する［18.1 ソース確認済み：`TypePrinting::print` は要素数を、`WriteConstantInternal` は整数の定数を 10 進で出力する］が、10 進以外で書かれた数値はそろえずに書かれたとおりに保持する（`<len>u0x10</len>`、`<value>u0x10</value>`）。16 進の整数の意味は［公式資料で確認済み：LLVM 18.1.3 LangRef（Integer constants の「`u0x8000` gives 32768」）］ |
| `%`・`@`・`$` の名前とラベルで、引用符が要らないのに引用符で囲んだもの（`%"foo"`、`"entry":`）、引用符が要るのに囲んでいないもの（`@a$b`）、引用符の中の `\\` や `\XX` で書いた文字 | IR出力処理と同じ形（`%foo`、`entry:`、`@"a$b"`）に書き換える。引用符が要らないのは、名前が空でなく、数字で始まらず、英数字と `-` `.` `_` だけからなる場合である。それ以外の名前は引用符で囲む。数字で始まる名前もこれに当たる（`%"1a"`、ラベルなら `"1a":`）。数字だけの `%5` や `5:` は名前ではなく番号（8 章）であり、引用符で囲まない。引用符で囲んだ `%"5"` は `5` という名前で、番号の `%5` とは別の値である。引用符の中は、表示できる ASCII 文字をそのまま書き、`\` は `\\`、`"` は `\22`、それ以外のバイト（制御文字と、ASCII でない文字の UTF-8 の各バイト）は `\XX`（16 進 2 桁、大文字）と書く（`@"a\5Cb\41\22"` → `@"a\\bA\22"`）［18.1 ソース確認済み：`printLLVMNameWithoutPrefix` は、名前が数字で始まらず英数字と `-` `.` `_` だけからなるときに引用符を付けずに出力し、それ以外は引用符で囲んで `printEscapedString` で出力する。IRパーサは引用符の中の `\\` と `\XX` を `UnEscapeLexed` で 1 バイトに戻す］ |
| ラベル行の無いブロック、名前の無い引数、`%x =` を書かずに値を作る命令 | 8 章、6.4 節、9.1 節 |
| 字句の間の空白としてのタブ | 空白と同じに扱う［18.1 ソース確認済み：`LLLexer::LexToken` は `' '`、`'\t'`、`'\n'`、`'\r'` を同じく読み飛ばす］。文字列とコメントの中のタブは値の一部なので、文字列の中は `\09` と書き（上記の制御文字）、コメントの中はそのまま残す |
| 要素に文字列のまま入れるメタデータの中身（その場に書いたノード（9.4 節）、DI ノードのフィールドの値（`DIFlagA \| DIFlagB` など）、サマリーの行（17 章））の字句の間の空白 | IR出力処理の形にそろえる。項目の区切りは `, `、フィールド名の後は `: `、`\|` と `=` の前後は空白 1 つ、`( )`・`[ ]`・`< >` とメタデータのノードの `!{ }` の内側は空白無し、構造体の `{ }` の内側は空白 1 つ、それ以外の字句の間は空白 1 つとする。`GenericDINode` の `operands: { }` は、`!` が付かないがメタデータのノードの並びなので、内側は空白無しとする（`operands: {!1, !"x", null}`）。`(` の前は、`!` で始まる語の後（`!DIExpression(`）と `addrspace`・`blockaddress` の後では空白無し、定数式の opcode の後では空白 1 つとする（`i64 ptrtoint (ptr @f to i64)`）。文字列の中は変えない |
| サマリーの行と、その前後のコメントだけの行の行頭の空白 | 取り除く（17 章） |

```xml
<!-- 複数の行に分かれたグローバル変数の定義：
     @g = global i32
       7, align 4
     は 1 つの文 `@g = global i32 7, align 4` としてつなぎ、1 つの <global> にする -->
<global>
  <name>@g</name>
  <kind>global</kind>
  <var>
    <type>i32</type>
    <value>7</value>
  </var>
  <align>4</align>
  <attrs/>
  <metadata/>
</global>

<!-- 字句の間の空白の違い：`<16x i16> %v` と `fmul nsz<4 x double> ...` は、
     `<16 x i16> %v` と `fmul nsz <4 x double> ...` と同じ XML になる -->
<arg>
  <type>
    <vector>
      <len>16</len>
      <type>i16</type>
    </vector>
  </type>
  <value>%v</value>
</arg>
<fmul>
  <output>%a</output>
  <flag>
    <nsz/>
  </flag>
  <type>
    <vector>
      <len>4</len>
      <type>double</type>
    </vector>
  </type>
  <input1>zeroinitializer</input1>
  <input2>zeroinitializer</input2>
  <metadata/>
</fmul>

<!-- 16 進の整数：@h = global i32 u0x10 は書かれたとおりに保持する -->
<global>
  <name>@h</name>
  <kind>global</kind>
  <var>
    <type>i32</type>
    <value>u0x10</value>
  </var>
  <attrs/>
  <metadata/>
</global>
```

IR出力処理が出力しない形のうち、LLVM 18.1.3 の LangRef の文法に無いもの（関数の属性としての `readonly` や `readnone`、属性グループの中の `argmemonly` や `inaccessiblememonly` など、LLVM 18.1 の IRパーサが古い書き方として受け付けて置き換えるもの［18.1 ソース確認済み：`upgradeMemoryAttr` は関数の属性の `readnone` `readonly` などを `memory(...)` に置き換える］）は、`<unparsed>` で報告する。型付きポインタ（`i8*`）も IRパーサが古い書き方として受け付けるが、LLVM 18.1 の IR に含まれないため、誤った入力として変換を中止する（7.3 節、18.5 節）。

文字列定数は、最初に現れる `"` で終わる。`\` は `"` を打ち消さない［18.1 ソース確認済み：`LLLexer::ReadString` は次の `"` までを読み、その後で `UnEscapeLexed` が `\\` と `\XX` を戻す］。たとえば `directory: "C:\"` は `C:\` という文字列である。

---

## 19. 要素名の生成規則

opcode や型名から要素名を作る際、XML の名前として使えない文字（`%`、`@`、`$`、空白など）は `_` に置換する。先頭が英字または `_` でない場合は先頭に `_` を付加する。XML の名前に使える `.` と `-` は置き換えない。

```xml
<!-- %a = fr$ob i32 1   （未定義の命令、10.15 節。`$` を `_` に） -->
<fr_ob>
  <output>%a</output>
  <input>
    <type>i32</type>
    <value>1</value>
  </input>
  <metadata/>
</fr_ob>

<!-- %b = 9frob i32 1   （先頭が数字なので `_` を付加） -->
<_9frob>
  <output>%b</output>
  <input>
    <type>i32</type>
    <value>1</value>
  </input>
  <metadata/>
</_9frob>
```

---

## 20. 完全な例

**入力**

```llvm
; ModuleID = 'demo.c'
source_filename = "demo.c"
target triple = "x86_64-pc-linux-gnu"

%class.bm1 = type { [64 x double] }

; Function Attrs: mustprogress uwtable
define dso_local i32 @f(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = alloca %class.bm1, align 16
  %4 = icmp slt i32 %1, 10
  br i1 %4, label %then, label %exit

then:                                             ; preds = %2
  %5 = add nsw i32 %1, 1
  store i32 %5, ptr %0, align 4
  br label %exit

exit:                                             ; preds = %then, %2
  %6 = phi i32 [ %5, %then ], [ 0, %2 ]
  tail call void @use(i32 noundef %6)
  ret i32 %6
}

declare void @use(i32 noundef) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define dso_local void @g() local_unnamed_addr #0 {
  tail call void @log()
  ret void
}

declare void @log() local_unnamed_addr

attributes #0 = { mustprogress uwtable }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2}
!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, emissionKind: FullDebug)
!1 = !DIFile(filename: "demo.c", directory: "/")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!8 = distinct !DISubprogram(name: "f", scope: !1, file: !1, line: 1, type: !9, unit: !0, spFlags: DISPFlagDefinition)
!9 = !DISubroutineType(types: !10)
!10 = !{}
```

**出力**

```xml
<?xml version='1.0' encoding='UTF-8'?>
<LLVM-IRML>
  <header ModuleID="demo.c" source_filename="demo.c" target_triple="x86_64-pc-linux-gnu"/>
  <ident_struct>
    <name>%class.bm1</name>
    <members>
      <array>
        <len_info>
          <len>64</len>
        </len_info>
        <type>double</type>
      </array>
    </members>
  </ident_struct>
  <define>
    <type>i32</type>
    <func_name>@f</func_name>
    <args>
      <arg>
        <type>ptr</type>
        <value>%0</value>
        <noundef/>
      </arg>
      <arg>
        <type>i32</type>
        <value>%1</value>
        <noundef/>
      </arg>
    </args>
    <dso_local/>
    <local_unnamed_addr/>
    <attrs>
      <attribute>#0</attribute>
    </attrs>
    <metadata>
      <data>
        <name>!dbg</name>
        <value>!8</value>
      </data>
    </metadata>
    <block>
      <label/>
      <body>
        <alloca>
          <output>%3</output>
          <structure>
            <type>%class.bm1</type>
          </structure>
          <align>16</align>
          <metadata/>
        </alloca>
        <icmp>
          <output>%4</output>
          <cond>slt</cond>
          <type>i32</type>
          <input1>%1</input1>
          <input2>10</input2>
          <metadata/>
        </icmp>
        <br>
          <type>i1</type>
          <input>%4</input>
          <iftrue>%then</iftrue>
          <iffalse>%exit</iffalse>
          <metadata/>
        </br>
      </body>
    </block>
    <block>
      <label>
        <name>then</name>
      </label>
      <comment> preds = %2</comment>
      <body>
        <add>
          <output>%5</output>
          <flag>
            <nsw/>
          </flag>
          <type>i32</type>
          <input1>%1</input1>
          <input2>1</input2>
          <metadata/>
        </add>
        <store>
          <var>
            <type>i32</type>
          </var>
          <input>%5</input>
          <output>
            <ptr>%0</ptr>
            <align>4</align>
          </output>
          <metadata/>
        </store>
        <br>
          <dest>%exit</dest>
          <metadata/>
        </br>
      </body>
    </block>
    <block>
      <label>
        <name>exit</name>
      </label>
      <comment> preds = %then, %2</comment>
      <body>
        <phi>
          <output>%6</output>
          <type>i32</type>
          <incomings>
            <incoming>
              <value>%5</value>
              <label>%then</label>
            </incoming>
            <incoming>
              <value>0</value>
              <label>%2</label>
            </incoming>
          </incomings>
          <metadata/>
        </phi>
        <call>
          <tail/>
          <type>void</type>
          <func_name>@use</func_name>
          <args>
            <arg>
              <type>i32</type>
              <value>%6</value>
              <noundef/>
            </arg>
          </args>
          <attrs/>
          <metadata/>
        </call>
        <ret>
          <type>i32</type>
          <input>%6</input>
          <metadata/>
        </ret>
      </body>
    </block>
    <Function_Attrs description="mustprogress uwtable"/>
  </define>
  <declarations>
    <declare>
      <type>void</type>
      <func_name>@use</func_name>
      <args>
        <arg>
          <type>i32</type>
          <noundef/>
        </arg>
      </args>
      <local_unnamed_addr/>
      <attrs/>
      <metadata/>
      <Function_Attrs/>
    </declare>
  </declarations>
  <define>
    <type>void</type>
    <func_name>@g</func_name>
    <args/>
    <dso_local/>
    <local_unnamed_addr/>
    <attrs>
      <attribute>#0</attribute>
    </attrs>
    <metadata/>
    <block>
      <label/>
      <body>
        <call>
          <tail/>
          <type>void</type>
          <func_name>@log</func_name>
          <args/>
          <attrs/>
          <metadata/>
        </call>
        <ret>
          <type>void</type>
          <metadata/>
        </ret>
      </body>
    </block>
    <Function_Attrs description="mustprogress uwtable"/>
  </define>
  <declarations>
    <declare>
      <type>void</type>
      <func_name>@log</func_name>
      <args/>
      <local_unnamed_addr/>
      <attrs/>
      <metadata/>
      <Function_Attrs/>
    </declare>
  </declarations>
  <attribute_groups>
    <attribute_group>
      <id>#0</id>
      <mustprogress/>
      <uwtable/>
    </attribute_group>
  </attribute_groups>
  <metadata_defs>
    <named_metadata>
      <name>!llvm.dbg.cu</name>
      <nodes>
        <node>!0</node>
      </nodes>
    </named_metadata>
    <named_metadata>
      <name>!llvm.module.flags</name>
      <nodes>
        <node>!2</node>
      </nodes>
    </named_metadata>
    <metadata_def storage="distinct">
      <name>!0</name>
      <DICompileUnit>
        <language>DW_LANG_C99</language>
        <file>!1</file>
        <emissionKind>FullDebug</emissionKind>
      </DICompileUnit>
    </metadata_def>
    <metadata_def>
      <name>!1</name>
      <DIFile>
        <filename>"demo.c"</filename>
        <directory>"/"</directory>
      </DIFile>
    </metadata_def>
    <metadata_def>
      <name>!2</name>
      <mdtuple>
        <elem>
          <type>i32</type>
          <value>2</value>
        </elem>
        <elem>!"Debug Info Version"</elem>
        <elem>
          <type>i32</type>
          <value>3</value>
        </elem>
      </mdtuple>
    </metadata_def>
    <metadata_def storage="distinct">
      <name>!8</name>
      <DISubprogram>
        <name>"f"</name>
        <scope>!1</scope>
        <file>!1</file>
        <line>1</line>
        <type>!9</type>
        <unit>!0</unit>
        <spFlags>DISPFlagDefinition</spFlags>
      </DISubprogram>
    </metadata_def>
    <metadata_def>
      <name>!9</name>
      <DISubroutineType>
        <types>!10</types>
      </DISubroutineType>
    </metadata_def>
    <metadata_def>
      <name>!10</name>
      <mdtuple/>
    </metadata_def>
  </metadata_defs>
</LLVM-IRML>
```

---

## 21. XPath による問い合わせ例

```xpath
(: 全ての関数名 :)
//define/func_name

(: 特定の関数を呼んでいる箇所 :)
//call[func_name = '@_Z10collect_peIP3bm1IdEPdEvT_T0_i']

(: nsw 付きの整数加算 :)
//add[flag/nsw]

(: 512 要素の配列を直接確保している alloca（型名で書かれた型は含まない） :)
//alloca/array/len_info[len = '512']

(: %class.bm1 型を確保している alloca :)
//alloca[structure/type = '%class.bm1']

(: alloca で確保している名前付きの型の定義 :)
//ident_struct[name = //alloca/structure/type]

(: 多次元配列の alloca :)
//alloca/array[count(len_info/len) > 1]

(: double を要素とする確保 :)
//alloca//var[type = 'double']

(: 構造体を確保している alloca :)
//alloca/structure

(: ベクトルをメンバに持つ型定義 :)
//ident_struct[members/vector]/name

(: メンバが 3 つ以上ある型定義 :)
//ident_struct[count(members/*[not(self::comment)]) >= 3]/name

(: phi で 2 つ以上のブロックから値を受け取る基本ブロック :)
//block[body/phi[count(incomings/incoming) >= 2]]

(: 各基本ブロックの終端命令（IR のコメントの <comment> を除いて数える。3.1 節） :)
//block/body/*[not(self::comment)][last()]

(: メタデータ !tbaa が付いた load :)
//load[metadata/data/name = '!tbaa']

(: 初期化子を持つグローバル :)
//global[.//value or .//value_info]

(: 大きさが実行時に決まる確保 :)
//alloca//len[@dynamic]

(: 全次元が定数の確保 :)
//alloca/array[not(len_info/len[@dynamic])]

(: fastcc で呼び出している箇所 :)
//call[callingconv = 'fastcc']

(: スケーラブルベクトルを扱う箇所 :)
//vector[len/@vscale]

(: グローバルメモリ（アドレス空間 1）へのストア :)
//store[output/addrspace = '1']
```

---

## 22. XML スキーマ

本仕様の XML の構造を、XML Schema 1.0 のスキーマ `LLVM-IRML.xsd` として定める。スキーマが定めるのは、IR のコメントの `<comment>` 要素（3.1 節）を取り除いた XML の構造である。`<comment>` はほぼすべての要素の中の任意の位置に現れるが、XML Schema 1.0 では、そのような要素を他の要素の並びを定めたまま書くことができないためである。

スキーマが定めるのは、各要素が持てる子要素と属性の種類、`<kind>` や comdat の `<selection>` などの値の範囲、`<LLVM-IRML>` の先頭が `<header>` で、`<summary>` がある場合は最後であること、および子要素の並びが本文で一通りに定まっている次の要素の中の順序である：コア型要素（7 章）、関数型の `<function>`（6.4 節、11 章）、`<target_ext>`（7.3 節）、`<ident_struct>`・`<ident_packed_struct>`（5 章）、`<comdat>`（16 章）、`<block>`（8 章）、`<case>`・`<incoming>`・`<clause>`（10.8 節、10.10 節、10.14 節）、`<inline_asm>`・`<bundle>`（10.7 節）、`<blockaddress>`（9.5 節）、`<string_attr>` と引数を分解する属性（`<memory>`、`<nofpclass>`、`<allocsize>`、`<vscale_range>`、`<allockind>`、型を取る属性。6.3 節、6.4 節、13 章）、`<metadata>` の `<data>`（9.4 節）。次の点はスキーマでは定めず、本文の規定による（一部は Schematron で検査する。22.1 節）。

- 命令・関数・グローバル変数・属性グループ・メタデータ定義の子要素の順序（本文の各節と、2.5 節）。Schematron は、最初の子要素や最後の子要素などの一部の順序を検査する
- 特殊なメタデータノード（`<DISubprogram>` など）の中のフィールドの要素（フィールド名がそのまま要素名になるため、中身を検査しない）と、特殊なメタデータノードの要素名（識別子がそのまま要素名になるため、列挙しない。14.2 節）
- 未定義の命令の要素名と中身（10.15 節。Schematron で検査する）
- 値の位置（`<value>`、`<input>` など）に入る要素の組み合わせ（9.5 節）
- `<comment>` 要素（3.1 節）。検査の前に取り除く。`<comment>` 自体は Schematron で検査する（22.1 節）

`<header>` は、`<comment>` を取り除いた後に残る字下げの空白を許すために混合内容としているが、変換器がテキストを書くことはない。

`<comment>` を取り除いた XML であれば、`xmllint --schema` などの一般の検証器でも検査できる。

### 22.1 Schematron による検査

XML Schema では書けない条件は、ISO Schematron のスキーマ `LLVM-IRML.sch`（クエリ言語は XSLT 1.0 / XPath 1.0）で検査する。各規則の文言には、その条件を定めた本文の節を記している。規則は 2 つのフェーズに分けている。フェーズ `structure` は子要素の順序や数などの構造についての規則で、XML Schema と同じく `<comment>` を取り除いた XML を検査する。フェーズ `comments` は `<comment>` 自体についての規則で、XML をそのまま検査する。検査する条件は次のとおりである。

| 分類 | 条件 | 節 |
|---|---|---|
| XML の構造 | セクション要素は空にならず、同じ名前のセクション要素は隣り合わない | 3 章 |
| 関数 | 最初の子要素が `<type>`、`<func_name>` の直後に `<args>`、`<attrs>` の直後に `<metadata>`、最後の子要素が `<Function_Attrs>`、ブロックは `<metadata>` の後。`<define>` はブロックを持ち、`<declare>` は持たない | 6.1 節、6.2 節、12 章 |
| 基本ブロック | ラベルの無いブロックは最初のブロックだけ。分岐先・`phi` の `<label>` などが、同じ関数のブロックを指す（ラベルの無い最初のブロックは、名前の無い引数の数を番号とする） | 8 章、10.8 節 |
| 命令 | `<metadata>` を 1 つ持ち、`<unparsed>` を除いて最後の子要素である。`<attrs>` は `call`・`invoke`・`callbr` だけが持ち、これらは必ず持つ。`<output>` は最初の子要素（`store` を除く） | 9.1 節、9.3 節、9.4 節 |
| フラグ | `<flag>` は空でなく、1 つの命令に 1 つまで、`<output>` と呼び出しの接頭辞と `atomic` `weak` `volatile` の後に置かれる。中身は最適化の情報のフラグだけで、IR出力処理の出力順に並び、`<fast/>` と他の fast-math フラグ、`<inbounds/>` と `<nusw/>` を同時に持たない。各フラグは 9.2 節の表の命令（と準備としての定義の命令）にだけ付き、`getelementptr` は `nsw` を持たない | 9.2 節 |
| 個別の命令 | `store` の `<output>` が `<ptr>` を持つ、`br` の形、`cmpxchg` のオペランドと 2 つの順序、`phi` の `<incoming>`、`<unwind>` の形 | 10 章 |
| 定数式 | `<output>`・`<metadata>`・`<attrs>` を持たない | 9.5 節 |
| 型 | 名前付きの型の参照が `<ident_struct>`（パック構造体なら `<ident_packed_struct>`）で定義されている。型名は一度だけ定義される。`<len>` の `type` 属性は `alloca` の最初の `<len>` だけ | 5 章、7.2 節 |
| グローバル | `<name>` と `<kind>` で始まる。グローバルの名前（関数を含む）が一意。alias は `<aliasee>`、ifunc は `<resolver>` を持つ。リンケージが `external` でも `extern_weak` でもないグローバル変数は初期化子を持つ | 11 章 |
| メタデータ | `storage` は `distinct` のみ。番号付きメタデータは一度だけ定義され、`!N` の参照が定義されている | 9.4 節、14.1 節、14.2 節 |
| サマリー | `<summary>` の `<line>` が `^番号 =` で始まるかコメントだけの行で、`^番号 =` の行を 1 つ以上含む | 17 章 |
| IR のコメント（フェーズ `comments`） | `<comment>` は子要素を持たず、属性は `line` だけ。`line` は header の行のコメント（`<header>` の中か、`<header>` の直前）だけが持ち、値は `source_filename` か `target_` で始まる名前。`<header>` の中の `<comment>` は `line` を持つ。`<summary>` の中には `<comment>` を置かない | 3.1 節、17 章 |
| 要素の内容 | 子要素を持たない要素の内容に区切り文字（空白、`,`、`;`、`\|`）があるのは、3.2 節の場合だけ | 3.2 節 |
| 警告 | `<unparsed>` があること。定義されていない属性グループの参照（LLVM 18.1.3 の IRパーサは見つからない属性グループを無視するため［18.1 ソース確認済み：`validateEndOfModule` は見つかった属性グループだけを合わせる］、誤りではなく警告とする） | 18 章、9.3 節 |

---

## 23. 制限事項

1. 特殊ノードの各フィールドの値、`DIExpression` の引数、`<mdtuple>` の要素のうち `!N`・`!"文字列"`・`null`（14.2 節）は、それ以上分解せず文字列として保持する
2. 18.3 節の判定は欠落の検出であり、変換結果が正しいことの保証ではない
3. 18.5 節で誤りと定めた入力と 22 章のスキーマの規則以外の LLVM の制約（LangRef の意味の制約。IRパーサが解析中に検査するものと Verifier が検査するものを含む）は、変換器もスキーマも検査しない（18.5 節）。IR が LLVM として正しいかは `llvm-as` で確かめることとする
