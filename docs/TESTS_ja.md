# テスト（`tests/`）

変換器と逆変換器を、Clang 18.1.3 が実際に出力した `.ll`、機能ごとのテスト入力、LLVM の `llvm/test` で確かめる道具である。ファイルの置き方は [README_ja.md](../README_ja.md) を参照。XML の検査は [SCHEMA_ja.md](SCHEMA_ja.md) を参照。

## 目次

- [1. 必要なもの](#1-必要なもの)
- [2. ファイル](#2-ファイル)
- [3. オプションと環境変数（必要なときだけ）](#3-オプションと環境変数必要なときだけ)
- [4. 手順](#4-手順)
    - [4.1 Clang の出力の `.ll` を作る（`gen.py`）](#41-clang-の出力の-ll-を作るgenpy)
    - [4.2 XML に変換する（`runconv.py`）](#42-xml-に変換するrunconvpy)
    - [4.3 往復テスト（`roundtrip.py`）](#43-往復テストroundtrippy)
    - [4.4 検査する](#44-検査する)
    - [4.5 コメントの検査（`check_comments.py`）](#45-コメントの検査check_commentspy)
    - [4.6 LLVM が読んだ IR との照合（`check_semantics.py`）](#46-llvm-が読んだ-ir-との照合check_semanticspy)
- [5. Clang の出力の `.ll` の内訳と再現](#5-clang-の出力の-ll-の内訳と再現)
    - [5.1 `ll/clang/` の 1,791 個](#51-llclang-の-1791-個)
    - [5.2 必要なソフトウェア](#52-必要なソフトウェア)
    - [5.3 名前が `x_` で始まる 24 個](#53-名前が-x_-で始まる-24-個)
    - [5.4 C++ のソースからの `.ll`（`ll/cxx/` の 114 個）](#54-c-のソースからの-llllcxx-の-114-個)
- [6. LLVM のテスト（`llvm/test`）による確認](#6-llvm-のテストllvmtestによる確認)
    - [6.1 IR出力処理の形にそろえた `.ll` を作る（`mknorm.py`）](#61-ir出力処理の形にそろえた-ll-を作るmknormpy)
    - [6.2 そろえた `.ll` での確認（`run_suite.py`）](#62-そろえた-ll-での確認run_suitepy)
    - [6.3 字句の間の空白の確認（`spacing.py`）](#63-字句の間の空白の確認spacingpy)
    - [6.4 最後に実行した結果](#64-最後に実行した結果)
    - [6.5 元の `.ll` での確認（`llvm-orig`）](#65-元の-ll-での確認llvm-orig)
- [7. 実行時間の目安](#7-実行時間の目安)
    - [7.1 `.ll` ごとの変換時間（`conv_times.py`）と XML ごとの逆変換時間（`rev_times.py`）](#71-ll-ごとの変換時間conv_timespyと-xml-ごとの逆変換時間rev_timespy)
    - [7.2 `ci_check.py` のステップごとの時間](#72-ci_checkpy-のステップごとの時間)
    - [7.3 テストの時間を短くしている仕組み](#73-テストの時間を短くしている仕組み)
- [8. 正しい結果の一覧と自動テスト（`ci_check.py`）](#8-正しい結果の一覧と自動テストci_checkpy)
    - [8.1 正しい結果の一覧](#81-正しい結果の一覧)
    - [8.2 `ci_check.py` の使い方](#82-ci_checkpy-の使い方)
    - [8.3 GitHub Actions](#83-github-actions)
    - [8.4 正しい結果の記録（`tests/expected/`）](#84-正しい結果の記録testsexpected)
    - [8.5 終了コードの確認（`exit-codes`）](#85-終了コードの確認exit-codes)
    - [8.6 検査の区分](#86-検査の区分)

## 1. 必要なもの

| もの | 用途 | 作業環境で使った版 |
|---|---|---|
| Python 3 | すべてのスクリプト | 3.13 |
| lxml | 変換器、スキーマと Schematron の検査 | 6.1.3 |
| LLVM 18.1 の `llvm-as` と `llvm-dis` | 往復テスト（`roundtrip.py`）、`llvm/test` での確認（`tests/llvmtest/`） | 18.1.3 |
| Clang 18.1 の `clang` と `clang++` | テスト用の `.ll` の生成（`gen.py`） | 18.1.3 |
| LLVM 18.1 の開発用のファイル（Ubuntu では `llvm-18-dev`）と C++ のコンパイラ | LLVM が読んだ IR との照合（`check_semantics.py` が使う `irdump` のビルド） | 18.1.3、g++ 13.3.0 |

テスト用の `.ll` の生成で使う追加のソフトウェアは 5.2 節に記す。LLVM と Clang は、ローカルでビルドしたものなども、オプションか環境変数で指定して使える（3 章）。

## 2. ファイル

| ファイル | 内容 |
|---|---|
| `tests/gen_tests/gen.py` | `src_variants/`・`src_features/` などのソースを Clang でコンパイルし、`tests/ll/clang/` に `.ll` を書き出す（4 章、5 章） |
| `tests/gen_tests/gen_cxx.py` | C++ のソースを 1 つの決まったコマンドでコンパイルし、`tests/ll/cxx/` に `.ll` を書き出す（5.4 節） |
| `tests/runconv.py` | `ll/` の `.ll` をすべて XML に変換し、`xml/` に書き出す |
| `tests/roundtrip.py` | 変換・逆変換して、元の `.ll` と一致するか比べる |
| `tests/check_comments.py` | IR のコメントが XML に残っているか、戻した `.ll` で同じ位置にあるかを確かめる（4.5 節） |
| `tests/check_semantics.py` | IR出力処理の形にそろえた `.ll` を変換した XML が、LLVM がその `.ll` を読んだ結果と同じことを表しているかを確かめる（4.6 節） |
| `tests/irdump/irdump.cpp`、`tests/irdump/build.sh` | LLVM 18.1 のライブラリで `.ll` を読み、LLVM が保持している内容を JSON で書き出すプログラムと、そのビルドのスクリプト。`check_semantics.py` が使う（4.6 節） |
| `tests/llvmtest/mknorm.py` | `llvm/test` の `.ll` のうち `llvm-as` が受け付けるものを `llvm-as` と `llvm-dis` に通し、IR出力処理の形にそろえた写しを作る（6 章） |
| `tests/llvmtest/run_suite.py` | そろえた `.ll` をすべて変換・逆変換し、結果を記録する（6 章） |
| `tests/llvmtest/summarize.py` | `run_suite.py` の結果を集計する（6 章） |
| `tests/llvmtest/check_schema.py` | `run_suite.py` が残した XML を XML Schema と Schematron で検査する（6 章） |
| `tests/llvmtest/spacing.py` | 字句の間の空白を変えた `.ll` が、元の `.ll` と同じ XML になるかを確かめる（6 章） |
| `tests/irml_inproc.py` | 変換器と逆変換器を 1 ファイルごとのコマンドとしてでなく、テストのプロセスの中で呼ぶための共通部分（7.3 節）。`runconv.py`、`roundtrip.py`、`run_suite.py`、`spacing.py` が使う |
| `tests/ci_check.py` | 上のテストをすべて実行し、結果が 8.1 節の正しい結果と一致するかを確かめる。すべて一致したときだけ PASS（終了コード 0）になる（8 章） |
| `tests/expected/tests.json`、`tests/expected/llvm_test.json.gz` | `ci_check.py` が比べる正しい結果（ファイルごとの結果など。8.4 節） |
| `tests/expected/digests.json` | `ll/clang/`・`ll/cxx/` の各 `.ll` と、それを変換した XML の SHA-256 のハッシュ（8.4 節） |
| `tests/conv_times.py` | `ll/` の `.ll` を 1 つずつ `llvmir2xml.py` に通して時間を測り、`tests/conv-times.csv` に書く（7.1 節） |
| `tests/conv-times.csv` | 作業環境で `conv_times.py` が測った、`.ll` ごとの変換時間（7.1 節） |
| `tests/rev_times.py` | `xml/` の XML を 1 つずつ `xml2llvmir.py` に通して時間を測り、`tests/rev-times.csv` に書く（7.1 節） |
| `tests/rev-times.csv` | 作業環境で `rev_times.py` が測った、XML ごとの逆変換時間（7.1 節） |
| `.github/workflows/tests.yml` | GitHub Actions で、コミットのたびに `ci_check.py` を実行する設定（8.3 節） |
| `tests/gen_tests/src_variants/` | `gen.py` が、多くの最適化レベル・オプション・ターゲットの組み合わせでコンパイルするソース（5.1 節） |
| `tests/gen_tests/src_features/` | `gen.py` が、特定の機能を決まったオプションで試すためにコンパイルするソース（5.1 節） |
| `tests/gen_tests/src_c++/` | `gen_cxx.py` がコンパイルする C++ のソース（5.4 節） |
| `tests/ll/clang/` | Clang の出力の `.ll`（1,791 個）。リポジトリには入れていない。`gen.py` で作る（4.1 節） |
| `tests/ll/cxx/` | C++ のソースから作った `.ll`（114 個）。リポジトリには入れていない。`gen_cxx.py` で作る（4.1 節） |
| `tests/ll/direct/` | 機能ごとのテスト入力の `.ll`（115 個）。Clang の出力ではなく、1 つのファイルで 1 つの機能を試すように直接書いたもの |
| `tests/xml/direct/` | `ll/direct/` の `.ll` を `runconv.py` で変換した XML（106 個）。`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll`、`t_bad_unwind.ll`、`t_no_initializer.ll`、`t_named_md_value.ll`、`t_delimiter.ll`、`t_uspace_ideographic.ll` はエラーで止まる入力のため、XML は無い |
| `tests/xml/clang/`、`tests/xml/cxx/` | `ll/clang/`・`ll/cxx/` の `.ll` を `runconv.py` で変換した XML（1,791 個、114 個）。リポジトリには入れていない。`runconv.py` と `ci_check.py` が作る |

`ll/clang/` と `ll/cxx/` の `.ll`、およびそれを変換した XML は、リポジトリに入れていない。これらは、ほかのソフトウェアのソースやヘッダの内容をコンパイルした結果を含むためである。テストの前に、`gen.py` と `gen_cxx.py` で作る（4.1 節）。`gen.py` は `ll/clang/` に、1,791 個の `.ll` と、それぞれを作ったコマンドの `.cmd` ファイルを書き出す。`gen_cxx.py` は `ll/cxx/` に、114 個の `.ll` と、その `.cmd` ファイル、コンパイルのときに Clang が出したベクトル化の報告（`.remarks`）を書き出す。作った `.ll` が記録と同じものかどうかは、`tests/expected/digests.json` のハッシュで確かめる（8.1 節の `conv`）。

## 3. オプションと環境変数（必要なときだけ）

使う LLVM・Clang と、必要なソフトウェアのソースの場所は、オプションか環境変数で指定できる。ローカルでビルドした Clang を使う場合や、`clang-18` などの名前で入っている場合に指定する。オプションがあればオプションを、無ければ環境変数を、それも無ければ既定値を使う。

| 対象 | オプション | 環境変数 | 既定値 | スクリプト |
|---|---|---|---|---|
| `llvm-as` | `--llvm-as` | `IRML_LLVM_AS` | `llvm-as` | `roundtrip.py`、`run_suite.py`、`mknorm.py`、`spacing.py`、`ci_check.py`（環境変数だけ） |
| `llvm-dis` | `--llvm-dis` | `IRML_LLVM_DIS` | `llvm-dis` | `roundtrip.py`、`run_suite.py`、`mknorm.py`、`ci_check.py`（環境変数だけ） |
| `clang` | `--clang` | `IRML_CLANG` | `gen.py` は `clang`、`gen_cxx.py` は `clang-18` | `gen.py`、`gen_cxx.py` |
| `clang++` | `--clangxx` | `IRML_CLANGXX` | `clang++` | `gen.py` |
| 必要なソフトウェアのソースの場所 | `--mypyc-dir` など 5 つ | `IRML_MYPYC_DIR` など 5 つ | 作業環境でのパス | `gen.py`（5.2 節を参照） |

例：

```
$ python3 tests/roundtrip.py --llvm-as llvm-as-18 --llvm-dis llvm-dis-18 tests/ll/direct/*.ll
$ IRML_LLVM_AS=llvm-as-18 IRML_LLVM_DIS=llvm-dis-18 python3 tests/roundtrip.py tests/ll/direct/*.ll
$ python3 tests/gen_tests/gen.py --clang ~/llvm-build/bin/clang --clangxx ~/llvm-build/bin/clang++
```

`gen.py` と `roundtrip.py` のオプションの一覧は、`--help` で表示できる。

## 4. 手順

### 4.1 Clang の出力の `.ll` を作る（`gen.py`）

```
$ python3 tests/gen_tests/gen.py
```

ソースを、さまざまな最適化レベル・オプション・ターゲットで Clang に通し、`tests/ll/clang/` に `.ll` を書き出す。各 `.ll` を作ったコマンドは、同じ名前に `.cmd` を付けたファイルに残す。コマンドはリポジトリの一番上のフォルダで実行するもので、ソースのフォルダで実行するものは、先頭に `cd フォルダ &&` を付ける。コンパイラは、オプションや環境変数で何を指定したかに関わらず `clang`・`clang++` と書く。必要なソフトウェアのソースから作ったもののコマンドは、場所を環境変数（`"$IRML_GO_ROOT"` など）で書いた次の形になる。実行するときは、その環境変数を設定しておく。

```
(cd "$IRML_GO_ROOT" && clang -S -emit-llvm -w src/runtime/cgo/gcc_aix_ppc64.c -o - -O0 -I"$IRML_GO_ROOT"/src/runtime/cgo ... -ffile-prefix-map="$IRML_GO_ROOT"=IRML_GO_ROOT ...) > tests/ll/clang/go_root.src.runtime.cgo.gcc_aix_ppc64_O0.ll
```
`.ll` の名前は、ソースの名前とオプションをつないだものにする。オプションは書いた順に、先頭の `-` を除き、英数字と `.` `+` 以外の文字を `-` にして `_` でつなぐ。`--target=` はターゲットの名前だけにし、インクルードのパス（`-I`）、`-ffile-prefix-map=`、ほかのオプションを渡すだけの `-Xclang` `-mllvm` は名前に入れない。必要なソフトウェアのソースから作ったものは、場所の名前とその中のパスを `.` でつないで先頭に付ける。

| ソースとオプション | `.ll` の名前 |
|---|---|
| `c_basic.c`、`-O2 -g` | `c_basic_O2_g.ll` |
| `fs_c.c`、`-O0 --target=aarch64-linux-gnu -ffreestanding` | `fs_c_O0_aarch64-linux-gnu_ffreestanding.ll` |
| `omp.c`、`-O2 -fopenmp -fsanitize=address` | `omp_O2_fopenmp_fsanitize-address.ll` |
| Go の `src/runtime/cgo/gcc_aix_ppc64.c`、`-O0` | `go_root.src.runtime.cgo.gcc_aix_ppc64_O0.ll` |

名前が `x_` で始まるものは、`gen.py` の中で名前を決めている（5 章）。

コンパイルできなかった組み合わせは `tests/gen_tests/gen_failures.txt` に記録して飛ばす。

`ll/clang/` と `ll/cxx/` の `.ll` はリポジトリに入れていないので、テスト（8 章）の前に、この手順で作る。記録と同じ `.ll` を作るための版は、5.2 節に記す。

C++ のソースからの `.ll`（`ll/cxx/`）は、別のスクリプトで作る（5.4 節）。

```
$ python3 tests/gen_tests/gen_cxx.py
114/114 compiled
```

### 4.2 XML に変換する（`runconv.py`）

```
$ python3 tests/runconv.py clang direct cxx
clang Counter({0: 1791})
direct Counter({0: 93, 3: 13, 1: 7, 2: 2})
cxx Counter({0: 114})
```

引数に渡した `ll/` の下のフォルダ（`clang`、`direct`、`cxx`）の `.ll` を変換し、`tests/xml/` の下の同じ名前のフォルダに書き出す。終了コードが 3（`<unparsed>` あり。XML は出力されない）の `.ll` は、`--allow-unparse` を付けてもう一度変換し、`<unparsed>` を含む XML も書き出す。引数を省略すると `clang` だけを変換する。結果は `tests/conv_results.json` に残す。

表示の数字は終了コードごとの個数である。0 は `<unparsed>` が 1 つも出なかったことを示す。`direct` には、`<unparsed>` を出す入力（終了コード 3：`t_b15.ll`、`t_bad_words.ll`、`t_cconv.ll`、`t_global_inline_attr.ll`、`t_global_strattr.ll`、`t_group_legacy_attrs.ll`、`t_gtrail.ll`、`t_header_bad.ll`、`t_inline_attrs.ll`、`t_udigit_align.ll`、`t_unparsed_written.ll`、`t_uspace_inst.ll`、`t_uspace_lead.ll`）と、誤った入力として中止する入力（終了コード 1：`t_bad_memory.ll`、`t_bad_unwind.ll`、`t_named_md_value.ll`、`t_no_initializer.ll`、`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`。仕様書 18.5 節）と、区切り文字の検査（仕様書 3.2 節）の違反で中止する入力（終了コード 2：`t_delimiter.ll`、`t_uspace_ideographic.ll`）が含まれる。上の結果が正しい結果である。

### 4.3 往復テスト（`roundtrip.py`）

```
$ python3 tests/roundtrip.py tests/ll/clang/*.ll
Counter({'same': 1791})
$ python3 tests/roundtrip.py tests/ll/direct/*.ll
Counter({'same': 83, 'orig-invalid': 17, 'fwd-error': 9, 'differ': 5, 'rev-error': 1})
$ python3 tests/roundtrip.py tests/ll/cxx/*.ll
Counter({'same': 114})
```

`.ll` を XML に変換し（`--allow-unparse` 付き。`<unparsed>` のある入力も戻して比べるため）、`.ll` に戻したうえで、元の `.ll` と戻した `.ll` をそれぞれ `llvm-as` と `llvm-dis` に通して比べる。これは仕様書 1.1 節が定める可逆性（戻した IR と元の IR を `llvm-as` と `llvm-dis` に通した結果が一致すること）の確認である。結果は `tests/rt_results.json` に残す。

| 結果 | 意味 |
|---|---|
| `same` | 一致した |
| `differ` | 一致しなかった（差分の先頭を表示する） |
| `orig-invalid` | 元の `.ll` が `llvm-as` を通らない |
| `back-invalid` | 戻した `.ll` が `llvm-as` を通らない |
| `fwd-error`、`rev-error` | 変換・逆変換がエラーになった |

`ll/direct/` の入力は、LLVM 18.1 より後の構文のものと、報告を試すための意図的に誤った入力を除き、すべて `llvm-as` 18.1.3 が受け付ける。これらを `llvm-as` と `llvm-dis` に通した出力を変換すると `<unparsed>` は出ない。`ll/direct/` には、`llvm-as` を通らない入力（LLVM 18.1 より後の構文や、報告を試すための意図的に誤った入力）と、エラーで中止する入力（`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll`、`t_bad_unwind.ll`、`t_no_initializer.ll`、`t_named_md_value.ll`、`t_delimiter.ll`、`t_uspace_ideographic.ll`）が含まれる。これらは `orig-invalid` と `fwd-error` になるのが正しい結果である。また、`t_inline_attrs.ll`、`t_global_strattr.ll`、`t_global_inline_attr.ll` は、直接書かれた関数属性（仕様書 6.3 節、10.7 節、11 章）を `<unparsed>` として報告する入力、`t_group_legacy_attrs.ll` は、属性グループの中の古い書き方（`readnone`、`argmemonly` など。仕様書 18.6 節）を `<unparsed>` として報告する入力で、`t_unparsed_written.ll` は `<unparsed>` に書き換え前のテキストが入ることを試す入力（仕様書 18.2 節）である。どれも報告した部分は逆変換で戻らないため、`differ` になるのが正しい結果である。

### 4.4 検査する

```
$ python3 schema/validate.py schema/LLVM-IRML.xsd tests/xml/*/*.xml
$ python3 schema/check_sch.py schema/LLVM-IRML.sch tests/xml/*/*.xml
```

XML Schema では 2,011 個すべてが妥当になる。Schematron でも 2,011 個すべてに誤りが無い。これが正しい結果である。

### 4.5 コメントの検査（`check_comments.py`）

```
$ python3 tests/check_comments.py tests/ll/clang/*.ll tests/ll/cxx/*.ll tests/ll/direct/*.ll
Counter({'same': 1994, 'code-differs': 14, 'fwd-error': 9, 'position': 2, 'rev-error': 1})
```

IR のコメントが LLVM-IRML に残っていること（仕様書 3.1 節）を確かめる。往復テスト（4.3 節）は `llvm-as` と `llvm-dis` に通してから比べるが、`llvm-as` は IR のコメントを捨てるので、往復テストではコメントの扱いが見えない。XML Schema と Schematron は、`<comment>` を置いてよい場所かどうかだけを見る。そのため、コメントはこのスクリプトで別に確かめる。確かめることは次の 2 つである。

- **内容**：`.ll` のすべてのコメントが XML にあり、XML にそれ以外のコメントが無いこと。XML の側は、`<comment>` の内容、行のまま残す `<line>` の中のコメント、`<header>` の `ModuleID` 属性（`; ModuleID = '...'`）、`<Function_Attrs>` の `description` 属性（`; Function Attrs: ...`）を合わせたものを、`.ll` のコメントと、同じ文字列が同じ回数だけあるかで比べる。
- **位置**：逆変換した `.ll`（`llvm-as` には通さない）で、コメントが元と同じ順序、同じ位置にあること。コードの行の末尾のコメントは同じコードの末尾に、コメントだけの行は同じ次のコードの行の前にあることを比べる。`define`・`declare` の前の `; Function Attrs: ...`（逆変換では出力しない。`llvm-dis` が付け直す）と、モジュールのサマリーの行とその前のコメントだけの行（LLVM-IRML が最後にまとめる）は、位置の比較から除く。

ファイルごとの結果は次のとおりである。

| 結果 | 意味 |
|---|---|
| `same` | 内容も位置も同じ |
| `content` | 内容が違う |
| `position` | コメントの順序か、行の末尾かコメントだけの行かが違う |
| `code-differs` | コメントの内容、順序、行の末尾かどうかは同じだが、コメントの横のコードの書き方が、逆変換した `.ll` で変わっている。IR出力処理の形でない入力は、逆変換で IR出力処理の形になるためである |
| `fwd-error` | 変換できない入力（誤った入力） |
| `rev-error` | 変換した XML を逆変換できない入力 |

`ll/clang/` と `ll/cxx/` の 1,905 個は、すべて `same` である。`ll/direct/` の 115 個は、`same` が 89 個、`code-differs` が 14 個（IR出力処理の形でない書き方を試す入力）、`position` が 2 個（`t_comments.ll` と `t_comments_all.ll`。複数行にまたがる `switch` の途中のコメントを、逆変換が命令の外に出力するため）、`fwd-error` が 9 個（誤った入力）、`rev-error` が 1 個（`t_uspace_inst.ll`。`llvm-as` が受け付けない入力で、`<unparsed>` を含む XML を逆変換できない）である。`ll/direct/` のコメントの扱いは、`tests/xml/direct/` の XML との比較（8.1 節の `conv`）でも確かめている。

### 4.6 LLVM が読んだ IR との照合（`check_semantics.py`）

```
$ sh tests/irdump/build.sh
$ python3 tests/check_semantics.py tests/ll/clang/*.ll tests/ll/cxx/*.ll tests/ll/direct/*.ll
2020 files: as-error 25, fwd-error 1, same 1994
```

変換した XML が、仕様書のとおりの形で、元の IR と同じことを表しているかを、XML だけを見て確かめる。往復テスト（4.3 節）は、変換器と逆変換器を続けて通した結果を比べるので、両方が同じ向きに間違えている場合（たとえば、変換器が `sub` の 2 つのオペランドを逆の要素に入れ、逆変換器も逆に読む場合）を検出できない。この検査は、逆変換器も変換器のコードも使わずに、次の手順で確かめる。

1. `.ll` を `llvm-as` と `llvm-dis` に通し、IR出力処理の形にそろえる（仕様書 1.1 節）
2. そろえた `.ll` を `llvmir2xml.py` で XML に変換する
3. 同じそろえた `.ll` を `irdump` に読ませる。`irdump` は LLVM 18.1 のライブラリで `.ll` を読み、LLVM が保持している内容を JSON で書き出す。オペランドは、`.ll` のテキストからではなく、LLVM の API から役割ごとに取り出す（`store` なら書き込む値と書き込み先、`select` なら条件・真の値・偽の値、など）。フラグ、型、属性、`align`、リンケージ、初期化子、メタデータなども同じく取り出す
4. `check_semantics.py` が、XML を仕様書の規定のとおりに読んで同じ形の記述を作り、3 の JSON と比べる

XML は厳密に読む。各要素の子要素は、仕様書が定めるものが、仕様書が定める順序で並んでいなければならず、余分な子要素があれば誤りとする。したがって、値が正しくても仕様書の形になっていない XML も検出される。

LLVM が `.ll` を読むときに保持しないものは、IR の意味に含まれないため、比べない。コメント（4.5 節で確かめる）、`; ModuleID`、`; Function Attrs:`、モジュールのサマリーの行（仕様書 17 章）、`uselistorder` の行である。サマリーの行は、`irdump` に渡す前に取り除く。LLVM 18.1.3 は、自分が出力したサマリーの行の一部（`typeidCompatibleVTable`）を読み戻せないためである。

ファイルごとの結果は次のとおりである。

| 結果 | 意味 |
|---|---|
| `same` | XML が、LLVM が読んだ結果と同じことを表している |
| `differs` | 違う箇所がある（箇所を表示する） |
| `xml-error` | XML が仕様書の形になっていない（理由を表示する） |
| `fwd-error` | そろえた `.ll` を `llvmir2xml.py` が変換できない |
| `as-error` | `llvm-as` が受け付けない入力 |
| `llvm-error` | `irdump` が読めない |

`ll/clang/` と `ll/cxx/` の 1,905 個は、すべて `same` である。`ll/direct/` の 115 個は、`same` が 89 個、`as-error` が 25 個（LLVM 18.1 より後の構文の入力と、意図的に誤った入力）、`fwd-error` が 1 個（`t_target.ll`。IR出力処理が、名前付きの型を引数に持つターゲット拡張型を、IRパーサが受け付けない形で出力するため。仕様書 7.3 節）である。

LLVM-IRML の仕様が与えるのは XML の上の構文であり、IR の意味論ではない。その構文は、XML だけを見て決まる形（どの要素があり、どう入れ子になるか）に加えて、元の IR との対応としても定められている。要素の並びは、例外を除き、IR の行の中で書かれている順であり（仕様書 2.5 節）、どの要素に IR のどの部分を入れるかは各節が定める。XML Schema と Schematron は XML だけを見るので、元の IR との対応は検査できない。たとえば `sub i32 %a, %b` を変換した XML で `<input1>` と `<input2>` の中身が入れ違っていても、XML としては妥当である。したがって、LLVM-IRML の構文の検査は、XML の検査とは別に要る。本節の照合が、その検査である。

仕様書が変換を保証する範囲は、IR出力処理の形の IR である（仕様書 1.1 節）。この範囲の `.ll` については、次の検査を合わせることで、変換した XML が仕様書のとおりであることを、以前の変換結果を使わずに、すべて機械的に確かめられる。

| 確かめること | 検査 |
|---|---|
| XML が仕様書の形（要素と順序）で、IR の内容（オペランド、型、フラグ、属性、メタデータなど）を、LLVM が読んだとおりに表している | LLVM が読んだ IR との照合（本節） |
| XML の構造が XML Schema と Schematron の規則に合っている | 4.4 節 |
| XML から、同じ意味の IR に戻せる（可逆性。仕様書 2.6 節） | 往復テスト（4.3 節） |
| IR のコメントが残っている（仕様書 3.1 節） | コメントの検査（4.5 節） |

`conv` ステップが行う以前の XML との照合（8.2 節）は、この範囲の検査としては必須ではなく、検査を冗長にするために入れている。

`irdump` のビルドには、LLVM 18.1 の開発用のファイル（Ubuntu では `llvm-18-dev`）と C++ のコンパイラが要る。`llvm-config` は環境変数 `IRML_LLVM_CONFIG`（既定値 `llvm-config-18`）、`irdump` の場所は `IRML_IRDUMP`（既定値 `tests/irdump/irdump`）で指定できる。

## 5. Clang の出力の `.ll` の内訳と再現

### 5.1 `ll/clang/` の 1,791 個

作業環境の `ll/clang/` の 1,791 個は、次のソースから作った。すべて `gen.py` で作れる。

| ソース | 個数 | 必要なもの |
|---|---|---|
| `tests/gen_tests/src_variants/` | 1,236 | Clang だけ |
| `tests/gen_tests/src_features/` | 20 | Clang だけ |
| 必要なソフトウェアのソース（下表） | 535 | 下表のソフトウェア |

`.ll` には、ソースのパス（`ModuleID`、`source_filename`、`-g` を付けたものの `DIFile` など）が入る。`gen.py` は、リポジトリの中のソースを、リポジトリの一番上のフォルダからの相対パスで Clang に渡す（名前が `x_` で始まるものは、ソースのフォルダからの相対パス）。また、すべてのコマンドに `-fdebug-compilation-dir=.` と `-fcoverage-compilation-dir=.` を付け、デバッグ情報などに入る作業フォルダを `.` にする。このため、`.ll` と `.cmd` に入るリポジトリの中のパスは、すべて相対パスになる。

必要なソフトウェアのソースは、その場所（5.2 節の表）のフォルダに移って相対パスで渡す。さらに `-ffile-prefix-map` で、デバッグ情報などに入るその場所のパスを、環境変数の名前に置き換える（例：`IRML_PYTHON_INCLUDE/object.h`）。`.cmd` では、場所を環境変数で書く。このため、`.ll` にも `.cmd` にも、作った環境でのソフトウェアの場所は入らない。

システムのヘッダのパス（`/usr/include/...` など）と、Clang 自身のヘッダのパス（`/usr/lib/llvm-18/lib/clang/18/include/...` など）は、絶対パスのまま入る。

`gen.py` は、何回実行しても同じ `.ll` ができるように、Clang を次の 2 つの設定で実行する。この 2 つは `.cmd` ファイルには書かれない。

- 環境変数 `SOURCE_DATE_EPOCH` を `1767225600` にする。`--target=systemz-ibm-zos` で作る 4 個には、コンパイルした時刻が `zos_translation_time` として入る。この設定で、時刻が固定される。
- `setarch` コマンドが使える環境では、アドレス空間の配置の乱数化（ASLR）を止めて実行する（`setarch x86_64 -R` など）。`-fsanitize=memory` で作る `.ll` のうち 14 個は、Clang が付ける一部のローカル変数の名前の番号が、乱数化のために実行のたびに変わる。乱数化を止めると、同じ内容になる。`setarch` が無いか、乱数化を止めることが許されていない環境では、止めずに実行する。その場合、この 14 個は記録と違う内容になることがある。

この設定でリポジトリの 1,791 個を 2 回作り直したところ、2 回の `.ll` はすべてバイト単位で一致した。

ソースのフォルダは、`gen.py` での使われ方によって次の 2 つに分けている。

| | `src_variants/` | `src_features/` |
|---|---|---|
| 中身 | C、C++、Objective-C、OpenCL などの基本のソース 11 個（`c_basic.c`、`cpp_feat.cpp`、`omp.c`、`objc.m`、`ocl.cl` など） | 特定の機能を試すための小さなソース 4 個（`extra.c`：asm goto と gather、`sve.c`：AArch64 の SVE、`vgep.c`：ベクトルの GEP、`tmpl.cpp`：テンプレート） |
| `gen.py` での使われ方 | 関数 `jobs` が、多くの最適化レベル・オプション・ターゲットの組み合わせでコンパイルする。リポジトリの一番上のフォルダからの相対パス（`tests/gen_tests/src_variants/...`）で渡す | 関数 `named_jobs` が、ソースのあるフォルダで、ファイル名だけを渡してコンパイルする。出力は `x_tmpl-O2.ll` のような名前で、`ModuleID` と `source_filename` は `tmpl.cpp` のように短くなる（5.3 節） |
| `.ll` の数 | 1,236 個 | 20 個 |

`gen.py` は使うソースを名前で決めているので、`src_variants/` と `src_features/` に別のファイルを置いても、`ll/clang/` の `.ll` は変わらない。

### 5.2 必要なソフトウェア

`gen.py` は、`src_variants/`・`src_features/` のほかに、次のソフトウェアのソースも `.ll` の元として使う。手元に無いものはエラーにせず飛ばすため、その分、生成される `.ll` は少なくなる。

探す場所は、オプションで指定する。オプションが無ければ環境変数を、それも無ければ既定値（作業環境でのパス）を使う。

| ソフトウェア | オプション | 環境変数 | 既定値 | 個数 |
|---|---|---|---|---|
| mypy（mypyc の実行時ライブラリの C ソース） | `--mypyc-dir` | `IRML_MYPYC_DIR` | `/root/.local/share/uv/tools/mypy/lib/python3.13/site-packages/mypyc/lib-rt` | 240 |
| Python 3.13 のヘッダ（mypyc と greenlet で使う） | `--python-include` | `IRML_PYTHON_INCLUDE` | `/usr/include/python3.13` | － |
| greenlet（Python のパッケージの C++ ソース） | `--greenlet-dir` | `IRML_GREENLET_DIR` | `/usr/local/lib/python3.13/dist-packages/greenlet` | 55 |
| Go 1.25.1（cgo の C ソース。`src/` 以下を探す） | `--go-root` | `IRML_GO_ROOT` | `/usr/local/go1.25.1` | 195 |
| Ruby 3.3.6 と rbs 3.4.0 の gem（拡張の C ソース） | `--ruby-root` | `IRML_RUBY_ROOT` | `/opt/ruby-3.3.6` | 45 |

例：

```
$ python3 tests/gen_tests/gen.py --go-root /usr/lib/go-1.25
$ IRML_GO_ROOT=/usr/lib/go-1.25 python3 tests/gen_tests/gen.py
```

一覧は `python3 tests/gen_tests/gen.py --help` で表示できる。

`ll/clang/` の 1,791 個と同じ `.ll` を作るには、次の版をそろえる。`tests/expected/digests.json` の記録は、2026 年 12 月 15 日に、この版の組み合わせで `gen.py` を実行して確かめたものである。

| ソフトウェア | 版 |
|---|---|
| Clang | 18.1.3（Ubuntu のパッケージ `1ubuntu1`） |
| mypy | 2.3.1 |
| Python のヘッダ | 3.13.18 |
| greenlet | 3.5.6 |
| Go | 1.25.1 |
| Ruby と rbs | 3.3.6 と 3.4.0 |
| システムのヘッダ（glibc） | 2.39（Ubuntu 24.04、x86_64） |
| C++ の標準ライブラリのヘッダ（libstdc++） | 13.3.0 |

この版の組み合わせで作った 1,791 個は、すべて `tests/expected/digests.json` に記録した `.ll` とバイト単位で一致する。

版が違うと、一部の `.ll` は記録と違う内容になる。たとえば、`cpp_coro.cpp` と `cpp_feat.cpp` に `-fprofile-instr-generate -fcoverage-mapping` を付けた 12 個は、C++ の標準ライブラリのヘッダの内容が違うと、カバレッジの記録（`__covrec_` で始まる変数）の値が変わる。記録と違う `.ll` は、XML のハッシュを比べない（8.2 節）。

### 5.3 名前が `x_` で始まる 24 個

次の 24 個は、ソースのフォルダで相対パスを渡してコンパイルする。そのため、`.ll` の `ModuleID` と `source_filename` は相対パスになる。`gen.py` の関数 `named_jobs` で作る。

| ファイル | 個数 | ソース | 主なオプション |
|---|---|---|---|
| `x_tmpl-*` | 6 | `src_features/tmpl.cpp` | `-std=c++20` |
| `x_extra-*` | 6 | `src_features/extra.c` | `-march=skylake-avx512` |
| `x_sve-*` | 6 | `src_features/sve.c` | `--target=aarch64-linux-gnu -march=armv8-a+sve -ffreestanding` |
| `x_vgep-*` | 2 | `src_features/vgep.c`（`gen_tests/` で実行） | `-march=skylake-avx512` |
| `x_ul_c_basic-*` | 2 | `src_variants/c_basic.c` | `-Xclang -emit-llvm-uselists`（use list の順序を出力する） |
| `x_ul_cpp_feat-*` | 2 | `src_variants/cpp_feat.cpp` | `-std=c++20 -Xclang -emit-llvm-uselists` |

これらは最初は `gen.py` を使わずに作り、そのコマンドは残っていなかった。後からコマンドを推定し、作り直したものが最初に作った 24 個とバイト単位で一致することを確かめてから、`gen.py` に加えた。最初のコマンドとまったく同じかどうかはわからない。今の `gen.py` は、上に記したとおり作業フォルダを `.` にするオプションを付けるため、`-g` を付けた 9 個は、`DIFile` の `directory` だけが最初に作ったものと異なる。

### 5.4 C++ のソースからの `.ll`（`ll/cxx/` の 114 個）

`ll/cxx/` の 114 個は、C++ のソースを次の 1 つのコマンドでコンパイルしたものである（`$1` はソースの名前から `.cpp` を除いたもの）。`gen_cxx.py` が、`src_c++/`・`src_variants/`・`src_features/` にある `.cpp` をすべて、ソースのあるフォルダでこのコマンドでコンパイルし、できた `.ll` を `ll/cxx/` に移す。

```
clang-18 -march=skylake-avx512 -O3 -mprefer-vector-width=256 -fno-math-errno -fvectorize -mllvm -force-vector-interleave=1 -S -emit-llvm -Rpass-analysis=loop-vectorize -Rpass=loop-vectorize -stdlib=libc++ -fdebug-compilation-dir=. $1.cpp
```

`-fdebug-compilation-dir=.` は、`gen.py` と同じく（5.1 節）、`-Rpass` の報告の位置に入るデバッグ情報の作業フォルダを `.` にして、`.ll` にリポジトリの置き場所のパスが入らないようにするためのものである。コンパイルの結果そのものは変わらない。

C++20 の機能（コルーチン、コンセプト、`<=>`、`consteval`、`<ranges>`、`<span>`）を使う次の 9 個は、このコマンドの後に `-std=c++20` を付ける。ほかの 105 個はコマンドのまま（Clang 18 の既定の C++17）でコンパイルする。

`cpp_coro`、`cpp_feat`、`l07_coroutines`、`l11_constexpr_consteval`、`l15_concepts_requires`、`l16_three_way_comparison`、`s07_ranges_views`、`s08_span_ops`、`t12_concepts`

各 `.ll` のコマンドは `NAME.ll.cmd` に、Clang が標準エラー出力に出したベクトル化の報告（`-Rpass`、`-Rpass-analysis`）は `NAME.ll.remarks` に残す。Clang は `--clang` か環境変数 `IRML_CLANG` で変えられる（既定は `clang-18`）。

| ソース | 個数 | 内容 |
|---|---|---|
| `src_c++/v01`〜`v12` | 12 | ベクトル化の基本（saxpy、総和、`std::vector`、条件付きの代入、インターリーブ、数学関数、整数、行列の積、複素数、クラス、テンプレート、別名） |
| `src_c++/n01`〜`n20` | 20 | ベクトル化の様々な形（8・16 ビットの整数、総和・内積、累積、gather・scatter、マスク、ストライド、逆順、型の変換、ビット演算、可変のシフト、途中での脱出、ヒストグラム、2 重ループ、数学関数、`#pragma` と `__restrict`） |
| `src_c++/s01`〜`s22` | 22 | 標準ライブラリ（コンテナ、`<ranges>`、`<span>`、`optional`、`variant`、`tuple`、アルゴリズム、`<numeric>`、`bitset`、スマートポインタ、`function`、`<chrono>`、`<random>`、ストリーム、`<regex>`、`any`） |
| `src_c++/l01`〜`l25` | 25 | 言語の機能（仮想関数、多重継承と thunk、仮想継承、RTTI、例外、RAII、コルーチン、テンプレートの特殊化、可変長テンプレート、CRTP、`constexpr`・`consteval`、ラムダ、演算子の多重定義、ムーブ、コンセプト、`<=>`、atomic、`thread_local`、スレッド、インラインアセンブリ、共用体・ビットフィールド、`__int128`・`long double`、可変長引数、`goto`・組み込み関数、リンケージ・placement new） |
| `src_c++/t01`〜`t12` | 12 | テンプレート（SFINAE、タグディスパッチ、型リスト、式テンプレート、ポリシー、非型テンプレート引数、可変長の tuple、`if constexpr`、CTAD、依存名、固定サイズの行列、コンセプト） |
| `src_c++/p01`〜`p18` | 18 | 小さなプログラム（整列、Dijkstra 法、グラフの探索、Union-Find、ハッシュ、Base64、KMP 法、式の評価、バイトコードの VM、LRU キャッシュ、多倍長整数、エラトステネスのふるい、ガウスの消去法、FFT、ぼかし、JSON の木、N クイーン・数独、リングバッファ・RLE・行列の累乗） |
| `src_variants/`・`src_features/` の `.cpp` | 5 | `cpp_coro.cpp`、`cpp_feat.cpp`、`cuda_like.cpp`、`winex.cpp`、`tmpl.cpp`（5.1 節） |

#### libc++ のヘッダ

`-stdlib=libc++` には libc++ のヘッダが要る。作業環境の Ubuntu 24.04 には libc++ のパッケージ（`libc++-18-dev`）が入っておらず、パッケージの取得元にも接続できなかったため、LLVM の公式のソース（タグ `llvmorg-18.1.3`）からヘッダを作り、Clang が探す場所に置いた。手順は次のとおりである。CMake の設定（`CMakeCache.txt`）とインストールの記録から書き起こしたもので、打ったコマンドの記録そのものではない。

```
$ git clone --depth 1 --branch llvmorg-18.1.3 --filter=blob:none --sparse https://github.com/llvm/llvm-project.git lp18
$ git -C lp18 sparse-checkout add runtimes libcxx libcxxabi libunwind
$ cmake -G Ninja -S lp18/runtimes -B libcxx-build \
    -DLLVM_ENABLE_RUNTIMES="libcxx;libcxxabi;libunwind" \
    -DCMAKE_C_COMPILER=clang-18 -DCMAKE_CXX_COMPILER=clang++-18 \
    -DCMAKE_INSTALL_PREFIX=$PWD/libcxx-18.1.3
$ ninja -C libcxx-build install-cxx-headers install-cxxabi-headers
$ mkdir -p /usr/lib/llvm-18/include/c++
$ ln -s $PWD/libcxx-18.1.3/include/c++/v1 /usr/lib/llvm-18/include/c++/v1
```

できたヘッダのうち 1,012 個は `libcxx/include` のファイルをそのまま写したもの、`cxxabi.h` と `__cxxabi_config.h` は `libcxxabi/include` を写したもの、`__assertion_handler` は `libcxx/vendor/llvm/default_assertion_handler.in` を写したものである。`__config_site` と `module.modulemap` は CMake が作る。`__config_site` の内容は CMake の設定によって変わるため、Ubuntu のパッケージのものと同じかどうかはわからない。パッケージ（`libc++-18-dev`）を入れられる環境では、それを使えばよい。コンパイルはヘッダだけで済み、`-S -emit-llvm` ではリンクしないため、libc++ のライブラリは要らない。

#### 結果

114 個すべてについて、`runconv.py cxx` は終了コード 0（`<unparsed>` 無し）、`roundtrip.py` は `same`、XML Schema（lxml と `xmllint`）と Schematron の検査は誤り無しだった。`neg_tests.py` を 114 個それぞれに実行すると、31 通りの書き換えのすべてが、少なくとも 1 つのファイルで検出された。`spacing.py` は `ins`・`del`・`del2` のいずれでも 114 個すべてが `same` だった（`.ll` は Clang の出力のままで、IR出力処理の形である）。

`roundtrip.py` は `llvm-as` と `llvm-dis` に通してから比べる。逆変換した `.ll` をそのまま元の `.ll` とテキストで比べると一致しない。逆変換は `; Function Attrs:` のコメント、空行、ラベルの行のコメント（`; preds = ...`）の前の位置合わせの空白を出力しない。また、変換器は複数の行に分けて書かれた `invoke` と `landingpad` を 1 つの文につなぎ（仕様書 18.6 節）、逆変換はそれを 1 行に書く。`; Function Attrs:` の内容は、XML の `<Function_Attrs>` の `description` に残る。

## 6. LLVM のテスト（`llvm/test`）による確認

LLVM 18.1.3 のソースの `llvm/test` にある `.ll`（34,847 個）でも確かめる。`llvm/test` はリポジトリに含めていないため、LLVM 18.1.3 のソース（タグ `llvmorg-18.1.3`）を別に用意する。

テストの対象は、IR出力処理が出力する形の `.ll` である（仕様書 1.1 節）。`llvm/test` の `.ll` は人が書いた入力で、IR出力処理が出力しない書き方（直接書いた関数属性、古い書き方など。仕様書 18.6 節）や、わざと誤った IR を含む。そこで、`llvm-as` が受け付ける `.ll` だけを `llvm-as` と `llvm-dis` に通して IR出力処理の形にそろえ、そろえた `.ll` を対象にする。これに加えて、元の `.ll` をそのまま変換器に渡す確認も行う（6.5 節）：すべてが変換できる必要はないが、変換できたものは仕様どおりの XML であり、同じ IR に戻ることを確かめる。各ファイルはまるごと 1 つの入力として変換器に渡す。`; RUN:` の行は変換器にとってはただのコメントである。

### 6.1 IR出力処理の形にそろえた `.ll` を作る（`mknorm.py`）

```
$ python3 tests/llvmtest/mknorm.py --test-dir llvm-project-llvmorg-18.1.3/llvm/test --out out/norm-ll
```

`mknorm.py` は、`--test-dir` の下のすべての `.ll` を `llvm-as` に通し、受け付けられたもの（33,784 個）を `llvm-dis` で `.ll` に戻して、同じ相対パスで `out/norm-ll/` に書く。`llvm-as` が受け付けないもの（1,063 個）は書かない。`--list FILE` を付けると、`FILE` に書いたファイル（`--test-dir` からの相対パス）だけを扱う。

そろえた `.ll` は、LLVM 18.1 の IR出力処理が出力する形である。IR出力処理は文を 1 行ずつ書くが、`switch` の行き先の一覧、`landingpad` の節、`invoke` と `callbr` の `to label` 以降は、続く行に分けて書く［18.1 ソース確認済み：`AsmWriter.cpp` の `printInstruction`］。

### 6.2 そろえた `.ll` での確認（`run_suite.py`）

```
$ python3 tests/llvmtest/run_suite.py out/norm --test-dir out/norm-ll
$ python3 tests/llvmtest/summarize.py out/norm
$ python3 tests/llvmtest/check_schema.py out/norm
```

`run_suite.py` は、ファイルごとに次を行い、結果を `out/norm/results.jsonl` に 1 行ずつ追記する。変換した XML は `out/norm/xml/` に残す。

1. `llvm-as` に通し、LLVM 18.1 の IR として正しいかを記録する（`as_ok`。そろえた `.ll` ではすべて真になる）。`--as-ok FILE KEY` を付けると、`tests/expected/llvm_test.json.gz` の記録（`norm` か `orig`）にあるファイルは `llvm-as` を実行せず記録の値を使う（7.3 節）
2. `llvmir2xml.py` で変換し、終了コードを記録する（`fwd_rc`。[IMPL-llvmir2xml_ja.md](IMPL-llvmir2xml_ja.md) 1.3 節）。変換器はコマンドとしてでなく、ワーカープロセスの中で呼ぶ（`irml_inproc.py`。7.3 節）
3. 正しい IR で、終了コードが 0 のものは、`xml2llvmir.py` で `.ll` に戻し、元の `.ll` と戻した `.ll` をそれぞれ `llvm-as | llvm-dis` に通してから比べる（`rt`。`same`、`differ`、`back-invalid`、`rev-error`）。元も復元も標準入力から通す（7.3 節の 3）

そろえた `.ll` はすべて終了コード 0 で `same` になるのが正しい結果である。途中で止まっても、同じ引数で実行し直せば、`results.jsonl` にあるファイルを飛ばして続きから実行する。

`summarize.py` は、ファイルの数、正しい IR の数、終了コードの内訳、往復テストの結果の内訳を表示する。`check_schema.py` は `out/norm/xml/` の XML を XML Schema と Schematron で検査し、誤りのあったファイルを `out/norm/xsd_bad.json` と `out/norm/sch_bad.json` に書く。誤りは 0 件になるのが正しい結果である。

### 6.3 字句の間の空白の確認（`spacing.py`）

```
$ find out/norm-ll -name '*.ll' | shuf -n 1000 > list.txt
$ python3 tests/llvmtest/spacing.py list.txt
$ python3 tests/llvmtest/spacing.py list.txt --tab
```

`.ll` から、文字列とコメントの外で字句の間の空白を変えた `.ll`（変形）を作り、元の `.ll` と同じ XML になるかを確かめる（仕様書 18.6 節）。字句の間の空白の違いは、仕様書が扱うと定めた形なので、変形もエラー無く同じ XML にならなければならない。空白の変え方は次のとおりである。

| `--mode` | 変え方 |
|---|---|
| `ins` | `, ( ) [ ] { } < > =` の両側に空白を入れる |
| `del` | `, ( ) [ ] { } < > =` の両側の空白を除く |
| `del2` | `del` に加えて、語と、その後に続く `% @ ! # "` の間の空白を除く（文字列の前の `c` は除く） |
| `keep` | 変えない（`--tab` と組み合わせて使う） |

`--tab` を付けると、変え方を適用した後、文字列とコメントの外の空白（字下げを含む）をすべてタブにする（`LLLexer` はタブを空白と同じに読み飛ばす）。`--check-llvm` を付けると、変形と元の `.ll` をそれぞれ `llvm-as` と `llvm-dis`（どちらも標準入力から読ませ、モジュール ID とサマリーの GUID がパスに依存しないようにする）に通した結果を比べ、`llvm-same`・`llvm-diff` として XML の比較とは別に数える。これは LLVM 18.1 が変形を同じ IR として読むことの確認（仕様書 18.6 節の根拠）であり、変換器のテストではないので、`ci_check.py` は付けない。`--mode` を省くと、`--tab` が無ければ `ins`・`del`・`del2` の 3 通りを、`--tab` があれば `keep` を加えた 4 通りを試す。文字列は、複数の行にまたがるものも含めて変えない。

まず元の `.ll` を変換し、終了コード 0 にならないもの（仕様書の範囲外の形や、誤った IR）は、変形を比べない（`orig-err`）。変形を `llvm-as` が受け付けないものも比べない（`skip`）。それ以外の変形は、終了コード 0 で変換でき（でなければ `err`）、XML が元の `.ll` の XML と一致しなければならない（でなければ `diff`）。XML は、コメントと、要素の間の空白を除いて比べる。テキストの中の空白（空白の数やタブ）も比べる。`diff` も `err` も無いのが正しい結果で、どちらかがあれば終了コード 1 を返す。

tests の `.ll` すべて（2,002 個）で、空白の 3 通りとタブの 4 通りを試し、元がエラー無く変換できる 1,984 個は、変形を `llvm-as` が受け付けない `ll/direct/` の 2 個を除いて、すべて `same` になることを確かめた。

`--check-llvm` は、6.4 節の 994 個（そろえた `.ll` の 34 個ごとの 1 個）に対して空白の 3 通りとタブの 4 通りで一度実行し、6,958 通りすべてが `llvm-same`（変形と元の `.ll` の `llvm-as | llvm-dis` の結果が一致）だった。

### 6.4 最後に実行した結果

| 対象 | 正しい IR | 終了コード 0（いずれも `same`） | 終了コード 1〜3 | XML の誤り |
|---|---|---|---|---|
| IR出力処理の形にそろえた `.ll`（33,784 個） | 33,784 個 | 33,784 個 | 0 個 | 0 件 |
| 元の `.ll`（34,847 個。6.5 節） | 33,784 個 | 22,931 個（正しい IR 22,423 個はすべて `same`） | 11,916 個 | 40 件（すべて正しくない IR） |

表は、論理コアの数（2 つ）の並行処理で実行した結果であり、時間切れは 0 個である。

字句の間の空白の確認（6.3 節）は、そろえた `.ll` を名前の順に並べた 34 個ごとの 1 個（994 個）で、空白の 3 通りとタブの 4 通りを試した。6,958 個とも `same` である。

### 6.5 元の `.ll` での確認（`llvm-orig`）

`llvm/test` の `.ll` を、そろえずにそのまま変換器に渡す。人が書いた入力なので、IR出力処理が出力しない書き方（仕様書 18.6 節）、`llvm-as` に渡す前に `sed` で置き換える目印（`iXLen` など）、わざと誤った IR を含み、すべてが変換できる必要はない。確かめるのは次のことである。

1. 正しい IR（`llvm-as` が受け付ける）が終了コード 0 で変換できたなら、その XML は XML Schema と Schematron に通り（仕様書 22 章）、逆変換して `llvm-as | llvm-dis` に通した結果が元と同じである（`same`）。正しい IR が終了コード 2（区切り文字の検査の違反、仕様書 3.2 節）になることは無い
2. 正しくない IR（`llvm-as` が受け付けない）が終了コード 0 になることはある（変換器は IR のすべての誤りを検出しない。仕様書 18.5 節）。その XML は整形式で区切り文字の違反は無いが、XML Schema や Schematron には通らないことがある（スキーマ側が IR の誤りを検出する）。その集合を正しい結果として記録し、変化を検出する
3. 変換器が Traceback で落ちない

`run_suite.py` を `--test-dir` に元の `llvm/test` を渡して実行し、`check_schema.py` を掛ける。`llvm-as | llvm-dis` を使うのは往復の比較だけで、変換器への入力は加工しない。最後に実行した結果：

| `llvm-as` | 終了コード | 往復 | 個数 |
|---|---|---|---|
| 受け付ける | 0 | `same` | 22,423 |
| 受け付ける | 3（`<unparsed>` あり） | — | 10,263 |
| 受け付ける | 1（誤った入力として中止） | — | 1,098 |
| 受け付けない | 0 | —（比べない） | 508 |
| 受け付けない | 2（区切り文字の違反） | — | 241 |
| 受け付けない | 3 | — | 188 |
| 受け付けない | 1 | — | 126 |

終了コード 3 のうち 1,777 個は、属性グループの中の `readnone`・`readonly`・`writeonly`（古い書き方。LLVM 18.1 の IRパーサは `memory(...)` に置き換えて受け付けるが、IR出力処理は出力しない）だけが `<unparsed>` になったものである。仕様書 18.6 節のとおり、これらは `llvm-as` と `llvm-dis` に通してから変換する（そろえた `.ll` では 33,784 個すべてが終了コード 0 で `same`）。

終了コード 0 の XML 22,931 個のうち、XML Schema の誤りは 6 個、Schematron の誤りは 34 個（重複なし）で、いずれも正しくない IR のものである（同じグローバル名の重複定義 12、メタデータの二重定義 7、未定義のメタデータ参照 11、`byref`・`byval` などに型が無い 6、未定義の構造体型 3、`distinct` 以外の storage 語 1、型の二重定義 1。`Linker/intrinsics-with-unnamed-types.ll` はグローバル名の重複と型の二重定義の両方を持つため、内訳の合計は 41 である）。Traceback は 0 個である。

## 7. 実行時間の目安

次の作業環境で測った時間である。

| 項目 | 内容 |
|---|---|
| 環境 | クラウド上の仮想マシン（KVM）の中のコンテナ |
| CPU | `Intel(R) Xeon(R) Processor @ 2.10GHz`（family 6、model 207） |
| 割り当てられた CPU | 仮想 CPU 2 個（1 コアあたり 1 スレッド） |
| キャッシュ | L1d 48 KiB・L1i 32 KiB・L2 2 MiB（いずれも仮想 CPU 1 個あたり）、L3 260 MiB（共有） |
| メモリ | 7.8 GiB（スワップ無し） |
| OS | Ubuntu 24.04.5 LTS（Linux 6.18） |
| ソフトウェア | Python 3.13.16、lxml 6.1.3（libxml2 2.14.6）、LLVM・Clang 18.1.3 |

コンテナ自体には CPU とメモリの制限が設定されておらず（cgroup の CPU の上限とメモリの上限がいずれも無制限）、上の仮想 CPU とメモリをそのまま使える。

| 処理 | 時間 |
|---|---|
| `.ll` の生成（`gen.py`。コマンド 2,239 個、うち 1,791 個が成功） | 約 1 分 50 秒 |
| 1,791 個の変換（`runconv.py clang`） | 約 1 分 |
| C++ の `.ll` の生成（`gen_cxx.py`。114 個） | 約 32 秒 |
| 1,791 個の往復テスト（`roundtrip.py`） | 約 2 分 20 秒 |
| 33,784 個のそろえた `.ll`（`run_suite.py`） | 約 12 分 |

tests のスクリプト（`gen.py`、`gen_cxx.py`、`runconv.py`、`roundtrip.py`、`llvmtest/` のスクリプト）は、各 `.ll` を独立に処理し、既定で CPU の論理コアの数（Python の `os.cpu_count()`）と同じ数の処理を並行して実行する（`gen_cxx.py`、`conv_times.py`、`rev_times.py`、`llvmtest/` のスクリプトは `--jobs` で変えられる。`conv_times.py` と `rev_times.py` の既定は 1）。上の時間は、`gen.py` と `gen_cxx.py` は論理コアの数（2 つ）、`runconv.py` と `roundtrip.py` は 4 つ、`run_suite.py` は 3 つ（`--jobs 3`）の並行処理で測ったものである。`run_suite.py` の時間は、同じ処理をする作業環境のスクリプトで測ったものである。XML の検査の時間は [SCHEMA_ja.md](SCHEMA_ja.md) 6 章に記す。

### 7.1 `.ll` ごとの変換時間（`conv_times.py`）と XML ごとの逆変換時間（`rev_times.py`）

```
$ python3 tests/conv_times.py
2002 files, total 398.0 s, median 0.160 s, max 3.086 s -> tests/conv-times.csv
```

`conv_times.py` は、`ll/clang/`・`ll/cxx/`・`ll/direct/` の `.ll` を 1 つずつ（既定では並行せずに）`llvmir2xml.py --allow-unparse` に通し、1 つにかかった時間（Python の起動を含む）を `tests/conv-times.csv` に書く。列は次のとおり。

| 列 | 内容 |
|---|---|
| `ll_file` | `tests/` からの相対パス |
| `source` | その `.ll` を作ったソース。`.cmd` ファイルのコマンドから取る（ソースの拡張子の引数。`cd` があればそのフォルダを前に付けたパス。必要なソフトウェアのソースは `$IRML_GO_ROOT/...` のように環境変数のまま）。`ll/direct/` は空 |
| `source_lines` | ソースの行数。ソースが見つからないときは空（環境変数が設定されておらず、`gen.py` の既定の場所にも無いとき） |
| `ll_lines`、`ll_bytes` | `.ll` の行数とバイト数 |
| `seconds` | 変換にかかった秒数（小数第 3 位まで） |

`tests/conv-times.csv` は、上の作業環境で、他の処理を動かさずに測った結果である。2,002 個の合計は 398.0 秒で、中央値 0.160 秒、平均 0.199 秒、90 パーセンタイル 0.290 秒、最大 3.086 秒（`greenlet.greenlet_O2_g.ll`、48,078 行）である。0.5 秒を超えるものは 74 個、1 秒を超えるものは 15 個ある。空に近いファイルでも Python と lxml の起動と変換器の読み込みに約 0.11 秒かかる。5,000 行以上の 88 個では、1 秒あたり 14,800 行前後（中央値。9,200〜23,000 行）を処理する。15,000 行の `.ll` に換算すると 0.65〜1.62 秒（中央値 1.01 秒）である。

コマンドとして測った時間は、同じ変換器・同じファイルでも日によって 1 割以上（作業環境の割り当てによっては 3 割）変わる。変換器の変更の前後を比べるときは、順に 2 回測るのではなく、1 ファイルごとに 2 つの版を交互に実行して最小値を比べる（1 ファイルの比は ±8 % ほどぶれるので、合計とファイルごとの比の中央値で見る）。同じプロセスで交互に測る変換の処理だけの時間は、`parser_O0_g.ll`（14,536 行）で 0.66 秒（上と同じ日）である。変換器の読み込み（モジュールの実行）は 1.5 ms で、起動時に正規表現をコンパイルすることは無い。

逆変換器の時間は別のファイルに書く。

```
$ python3 tests/rev_times.py
1994 files, total 203.3 s, median 0.081 s, max 1.277 s -> tests/rev-times.csv
```

`rev_times.py` は、`xml/clang/`・`xml/cxx/`・`xml/direct/` の XML を 1 つずつ（既定では並行せずに）`xml2llvmir.py` に通し、1 つにかかった時間（Python の起動を含む）を `tests/rev-times.csv` に書く。列は `xml_file`（`tests/` からの相対パス）、`xml_lines`、`xml_bytes`、`ll_lines`（書き出した `.ll` の行数）、`seconds` である。

`tests/rev-times.csv` は、上の作業環境で、他の処理を動かさずに測った結果である。1,994 個の合計は 203.3 秒で、中央値 0.081 秒、平均 0.102 秒、90 パーセンタイル 0.144 秒、最大 1.277 秒（`greenlet.greenlet_O2_g.xml`、637,534 行）である。空に近いファイルでも Python と lxml の起動に約 0.06 秒かかる。`.ll` が 5,000 行以上になる 76 個では、`.ll` の 1 秒あたり 28,900 行前後（中央値。10,700〜42,000 行）を書き出す。

### 7.2 `ci_check.py` のステップごとの時間

`ci_check.py` はステップごとに秒数を表示する（`PASS conv (333 s)` のように）。上の作業環境での、最後に実行したときの時間を示す。並行処理の数は各スクリプトの既定（論理コアの数の 2 つ）である。

| ステップ | 時間 |
|---|---|
| `tools` | 0 秒 |
| `conv`（2,020 個の変換） | 36 秒 |
| `roundtrip`（2,020 個の往復） | 98 秒 |
| `comments`（2,020 個のコメントの検査） | 59 秒 |
| `semantics`（2,020 個の LLVM が読んだ IR との照合） | 121 秒 |
| `xsd` | 23 秒 |
| `xmllint` | 30 秒 |
| `schematron` | 229 秒 |
| `neg-tests` | 5 秒 |
| `exit-codes` | 1 秒 |
| `spacing`（114 個 × 7 通り） | 63 秒 |
| `llvm-norm`（`mknorm.py` と、33,784 個の変換・往復） | 1,333 秒 |
| `llvm-schema` | 278 秒 |
| `llvm-spacing`（994 個 × 7 通り） | 90 秒 |
| `llvm-orig`（34,847 個の変換・往復と、22,931 個の XML の検査） | 857 秒 |

`tests/` のファイルでのテスト（`tools` から `spacing` まで）は合計で約 11 分、`llvm/test` でのテストは合計で約 43 分である。

### 7.3 テストの時間を短くしている仕組み

テストの時間は、変換そのものより、ファイルの数 × 1 ファイルあたりのプロセス起動で決まる。次の 1・2・4 でそれを減らしている（3 は検討したが採用しなかったもの）。

1. **変換器を in-process で呼ぶ**（`tests/irml_inproc.py`）：`runconv.py`、`roundtrip.py`、`run_suite.py`、`spacing.py` は、`python3 llvmir2xml.py` を 1 ファイルごとに起動する代わりに、ワーカープロセス（論理コアの数）の初期化時に変換器と逆変換器を 1 回読み込み、各ファイルについてその `main` を引数付きで呼ぶ。終了コードと標準エラーの内容はコマンドと同じものが返る（`irml_inproc.fwd(argv)`、`irml_inproc.rev(argv)`）。Python と lxml の起動（約 0.1 秒）が 1 ファイルあたり 2 回なくなる。結果（終了コード、XML、`.ll`）はコマンドで実行した場合と同じである。
2. **`llvm-as` が受け付けるかは記録を使う**（`run_suite.py --as-ok`）：`llvm-as` 18.1.3 は固定なので、ファイルごとの可否は変わらない。`ci_check.py` は `tests/expected/llvm_test.json.gz` に記録があるファイルについては `llvm-as` を実行せず記録を使う（記録に無いファイルだけ実行する）。
3. **元の `.ll` の正規化は省かない**：往復の比較で元の `.ll` を `llvm-as | llvm-dis` に通す処理は、省けそうに見えて省けない。そろえた `.ll` をそのまま使うと、`llvm-dis` が use list の順で書く `; preds = ...` のコメントが `llvm-as` で読み直すと変わることがあり（33,784 個中 8 個）、`mknorm.py` の出力を使うと、ファイル名を渡した `llvm-as` と標準入力から読んだ `llvm-as` とで、サマリー（`^N`）の局所シンボルの番号付けが変わる（GUID がモジュールのパスを含む。`Assembler/index-value-order.ll`）ためである。どちらも試して差が出たので、元も復元も標準入力から通し直している。
4. **Schematron の並列化**（`schema/check_sch.py`）：XML を論理コアの数のワーカーで並列に検査する（Schematron の XSLT はワーカーごとに 1 回だけコンパイルする）。結果の表示は順次に検査した場合と同じ順である。

これらの仕組みは結果を変えない。仕組みを使わずに実行した場合と比べて、llvm-norm 33,784 個と llvm-orig 34,847 個のファイルごとの結果、残した XML のバイト内容、XSD／Schematron の誤りの一覧をすべて突き合わせて一致を確かめた。GitHub Actions では、`mknorm.py` が作るそろえた `.ll` も `actions/cache` に保存して再利用する（8.3 節）。

## 8. 正しい結果の一覧と自動テスト（`ci_check.py`）

### 8.1 正しい結果の一覧

各テストで正しい（想定する）結果を次の表に示す。「ステップ」は `ci_check.py` での名前である。`ci_check.py` は、個数だけでなく、ファイルごとの結果を `tests/expected/` の記録（8.4 節）と比べる。

#### `tests/` のファイルでのテスト

| ステップ | 実行するもの | 対象 | 正しい結果 |
|---|---|---|---|
| `tools` | `llvm-as --version`、`llvm-dis --version` | － | どちらも LLVM 18.1.3 であり、`xmllint` がある |
| `conv` | `runconv.py clang direct cxx`（4.2 節） | `ll/clang/` の 1,791 個 | すべて終了コード 0 |
| 〃 | 〃 | `ll/cxx/` の 114 個 | すべて終了コード 0 |
| 〃 | 〃 | `ll/direct/` の 115 個 | 終了コード 3（`<unparsed>` の報告）が 13 個：`t_b15`、`t_bad_words`、`t_cconv`、`t_global_inline_attr`、`t_global_strattr`、`t_group_legacy_attrs`、`t_gtrail`、`t_header_bad`、`t_inline_attrs`、`t_udigit_align`、`t_unparsed_written`、`t_uspace_inst`、`t_uspace_lead`。終了コード 1（誤った入力）が 7 個：`t_bad_memory`、`t_bad_unwind`、`t_named_md_value`、`t_no_initializer`、`t_nonstruct`、`t_target_bad`、`t_typed_ptr`。終了コード 2（区切り文字の検査の違反）が 2 個：`t_delimiter`、`t_uspace_ideographic`。ほかの 93 個は終了コード 0 |
| 〃 | 〃 | `ll/direct/` を変換した XML | `tests/xml/direct/` にある XML とバイト単位で一致し、増えも減りもしない |
| 〃 | 〃 | `ll/clang/`・`ll/cxx/` を変換した XML | `.ll` のハッシュが `tests/expected/digests.json` の記録と同じものについて、XML のハッシュも記録と同じ。記録にある `.ll` が 1 つでも無ければ FAIL |
| `roundtrip` | `roundtrip.py`（4.3 節） | `ll/clang/` の 1,791 個、`ll/cxx/` の 114 個 | すべて `same` |
| 〃 | 〃 | `ll/direct/` の 115 個 | `orig-invalid` が 17 個：`t_b15`、`t_bad_words`、`t_cconv`、`t_dbgrec`、`t_flag`、`t_gtrail`、`t_header_bad`、`t_udigit_align`、`t_udigit_superscript`、`t_udigit_value`、`t_uname_global`、`t_uname_local`、`t_uspace_lead`、`t_uspace_line_separator`、`t_uspace_nel`、`t_uspace_trail`、`t_uspace_value`。`fwd-error` が 9 個（終了コード 1 の 7 個と終了コード 2 の 2 個）。`rev-error` が 1 個：`t_uspace_inst`。`differ` が 5 個：`t_global_inline_attr`、`t_global_strattr`、`t_group_legacy_attrs`、`t_inline_attrs`、`t_unparsed_written`。ほかの 83 個は `same` |
| `comments` | `check_comments.py`（4.5 節） | `ll/clang/` の 1,791 個、`ll/cxx/` の 114 個 | すべて `same` |
| 〃 | 〃 | `ll/direct/` の 115 個 | ファイルごとの結果が記録どおり（`same` 89 個、`code-differs` 14 個、`position` 2 個、`fwd-error` 9 個、`rev-error` 1 個） |
| `semantics` | `check_semantics.py`（4.6 節） | `ll/clang/` の 1,791 個、`ll/cxx/` の 114 個 | すべて `same` |
| 〃 | 〃 | `ll/direct/` の 115 個 | ファイルごとの結果が記録どおり（`same` 89 個、`as-error` 25 個、`fwd-error` 1 個） |
| `xsd` | `validate.py`（4.4 節） | XML 2,011 個 | すべて妥当（`2011/2011 valid`、終了コード 0） |
| `xmllint` | `<comment>` を除いた XML を `xmllint --schema` で検査 | XML 2,011 個 | すべて妥当（終了コード 0） |
| `schematron` | `check_sch.py`（4.4 節） | XML 2,011 個 | 誤り 0 件、終了コード 0。警告は、`<unparsed>` などの報告を試す `ll/direct/` の入力 14 個から出る 27 件（`tests/expected/tests.json` に記録した 25 種類）だけ |
| `neg-tests` | `neg_tests.py`（[SCHEMA_ja.md](SCHEMA_ja.md) 4 章） | `xml/clang/c_basic_O2_fprofile-generate.xml` | `31/31 mutations detected`（FAIL も SKIP も無い）、終了コード 0 |
| `exit-codes` | `llvmir2xml.py` と `xml2llvmir.py` を直接実行 | 8.5 節の 15 通りの呼び出しと、`-o` 無しの 2 通り | それぞれが 8.5 節の終了コードで終わる。`llvmir2xml.py` は終了コード 0 のときだけ XML を書く。`-o` 無しでは入力の拡張子を置き換えた名前のファイルに書く |
| `spacing` | `spacing.py`（6.3 節）を空白と `--tab` で | `ll/cxx/` の 114 個 | 空白の `ins`・`del`・`del2` と、タブの `keep`・`ins`・`del`・`del2` のそれぞれで 114 個すべて `same`（`err`・`diff`・`skip`・`orig-err` は 0）、終了コード 0 |

#### `llvm/test` でのテスト（6 章。`--llvm-test` を付けたときだけ）

| ステップ | 実行するもの | 対象 | 正しい結果 |
|---|---|---|---|
| `llvm-norm` | `mknorm.py` と `run_suite.py`（6.1 節、6.2 節） | `llvm/test` の 34,847 個のうち `llvm-as` が受け付ける 33,784 個をそろえた `.ll` | 33,784 個すべてを書き出し、すべて終了コード 0 で `same` |
| `llvm-schema` | `check_schema.py`（6.2 節） | そろえた `.ll` の XML | XML Schema でも Schematron でも、誤りのあるファイルは 0 個 |
| `llvm-orig` | `run_suite.py` と `check_schema.py`（6.5 節） | `llvm/test` の 34,847 個をそのまま | ファイルごとの（`llvm-as` の可否、終了コード、往復）と、誤りのある XML の一覧が記録どおり。さらに、正しい IR で終了コード 0 なら誤り無しかつ `same`、正しい IR の終了コード 2 は 0 個、Traceback は 0 個 |
| `llvm-spacing` | `spacing.py`（6.3 節）を空白と `--tab` で | そろえた `.ll` を名前の順に並べた 34 個ごとの 1 個（994 個） | 空白の 3 通りとタブの 4 通りのそれぞれで 994 個すべて `same`（`err`・`diff`・`skip`・`orig-err` は 0）、終了コード 0 |

### 8.2 `ci_check.py` の使い方

```
$ python3 tests/ci_check.py
$ python3 tests/ci_check.py --llvm-test llvm-project-llvmorg-18.1.3/llvm/test
$ python3 tests/ci_check.py --only conv roundtrip
```

引数が無ければ、8.1 節の `tests/` のファイルでのテスト（`tools` から `spacing` まで）を実行する。`--llvm-test` に LLVM 18.1.3 の `llvm/test` のフォルダを渡すと、`llvm/test` でのテストも実行する。`--only` は、指定したステップだけを実行する。`--work` は `llvm/test` の結果と XML を書くフォルダで、省くと新しい一時フォルダを作る。`--work` に前の実行のフォルダを渡しても、前の結果は使わない：`run_suite.py` は `results.jsonl` にあるファイルを飛ばす作り（6.2 節）だが、`ci_check.py` は今の変換器ですべてのファイルを変換し直すために、`run_suite.py` を実行する前にそのフォルダの結果（`norm/`、`orig/`）を消す。そろえた `.ll`（`norm-ll/`）も `mknorm.py` が毎回作り直すが、`--keep-norm` を付けると前の実行の `norm-ll/` をそのまま使う（そろえた `.ll` は `llvm/test` と `llvm-as` 18.1.3 だけで決まり、変換器に依存しないため。GitHub Actions はこれを使う。8.3 節）。`--llvm-test-list` に `llvm/test` の中の一部のファイルの一覧（`llvm/test` からの相対パス）を渡すと、そのファイルだけを確かめる（`llvm-spacing` は飛ばす）。

各ステップは、`== conv` と表示してから実行し、結果がすべて正しければ `PASS conv`、1 つでも違えば、違った結果（`exit code of ll/direct/t_b15.ll: expected 1, got 0` など。最大 50 行）を表示してから `FAIL conv` と表示する。最後に全ステップの PASS／FAIL の一覧を表示し、すべて PASS のときだけ `PASS` と表示して終了コード 0 で終わる。1 つでも FAIL があれば、`FAIL: conv, xsd` のように FAIL のステップの名前を表示して終了コード 1 で終わる。GitHub Actions の中で実行したときは、FAIL のステップを実行結果のページの注釈（`::error`）にも出す。

`conv` は `tests/xml/` の XML を書き直す。変換器を変えて XML が変わった場合は、`conv` が FAIL になり、書き直した XML が残る。

`ll/clang/` と `ll/cxx/` の XML はリポジトリに無いので、`conv` は XML そのものではなく、ハッシュで比べる。`.ll` のハッシュが `tests/expected/digests.json` の記録と同じなら、その `.ll` は記録を取ったときと同じ入力なので、変換した XML のハッシュも記録と同じでなければならない。違えば、`xml/clang/c_basic_O2.xml differs from the recorded XML` のように表示して FAIL にする。5.2 節の版で作った `.ll` は、1,905 個すべてが記録と同じになり、すべての XML を比べる。比べた個数は、`note:` の行に表示する。

`conv` が行う、以前に変換した XML との照合（`xml/direct/` の XML との比較と、上のハッシュでの比較）は、IR出力処理の形にそろえた IR についての検査としては必須ではない。そろえた IR を変換した XML が仕様書のとおりであることは、LLVM が読んだ IR との照合（4.6 節）と、XML Schema・Schematron の検査（4.4 節）で、以前の変換結果を使わずに確かめられるためである。以前の XML との照合は、検査を冗長にするために入れている。

```
== conv
   note: XML of ll/clang and ll/cxx: 1905 compared with the recorded digests
PASS conv (37 s)
```

版が違うなどの理由で `.ll` のハッシュが記録と違うもの（5.1 節、5.2 節）は、XML を比べず、その個数を `note:` の行に表示する（`30 .ll of ll/clang and ll/cxx differ from the recorded ones ...; their XML is not compared`）。比べなかった `.ll` も、終了コード、往復、スキーマの検査は、ほかの `.ll` と同じように行う。その環境の `.ll` で照合したい場合は、変換器を変える前に `--write-expected` を付けて `conv` を実行し、その環境の `.ll` と XML のハッシュを記録する（8.4 節）。

### 8.3 GitHub Actions

`.github/workflows/tests.yml` は、どのブランチでも、コミットを push するたびに次の 2 つのジョブを実行する。どちらも `ubuntu-24.04` で、Ubuntu のパッケージの `llvm-18`（18.1.3）と `libxml2-utils`（`xmllint`）、pip の `lxml` 6.1.3、Python 3.13 を使う。

| ジョブ | 実行するもの |
|---|---|
| `tests` | `python tests/ci_check.py`（`tests/` のファイルでのテスト） |
| `llvm-test` | LLVM の公式リポジトリのタグ `llvmorg-18.1.3` の `llvm/test` だけを取り出し、`ci_check.py --only tools llvm-norm llvm-schema llvm-spacing llvm-orig --llvm-test ... --keep-norm` を実行する。`mknorm.py` が作るそろえた `.ll`（`norm-ll/`）は `actions/cache`（キー `norm-ll-llvmorg-18.1.3-v1`）に保存し、2 回目以降の実行では作り直さない |

ジョブは `ci_check.py` の終了コードが 0 のときだけ成功になる。`llvm-test` のジョブは時間がかかる（この作業環境では 4 ステップで約 43 分。7.2 節）。GitHub のランナーでの時間は測っていない。

`tests` のジョブは、`ci_check.py` の前に `gen.py` と `gen_cxx.py` を実行して、`ll/clang/` と `ll/cxx/` の `.ll` を作る。そのために、5.2 節の版のソフトウェア（mypy 2.3.1、greenlet 3.5.6、Go 1.25.1、Ruby 3.3.6、Python 3.13.18）と、Ubuntu のパッケージの `llvm-18-dev`（`irdump` のビルド用）、`clang-18`、`libobjc-13-dev`、`libc++-18-dev`、`libc++abi-18-dev` を入れる。ランナーのヘッダの内容が記録を取った環境と違う場合、その `.ll` は記録と違うものになり、XML のハッシュは比べない（8.2 節）。

### 8.4 正しい結果の記録（`tests/expected/`）

`tests/expected/tests.json` には、`tests/` のファイルでのテストの、ファイルごとの終了コードと往復の結果、コメントの検査の結果、LLVM が読んだ IR との照合の結果、Schematron の誤りと警告、`neg_tests.py` と `spacing.py` の結果を記録している。`tests/expected/digests.json` には、`ll/clang/`・`ll/cxx/` の各 `.ll` のハッシュ（`ll`）と、それを変換した XML のハッシュ（`xml`）を記録している。ハッシュは SHA-256 で、`.ll` や XML の内容そのものは含まない。`--write-expected` を付けて `conv` を実行すると、そのときの `.ll` と XML のハッシュで書き直す。`tests/expected/llvm_test.json.gz` には、そろえた `.ll` と元の `.ll` の各ファイルの `as_ok`・終了コード・往復の結果、誤りのあるファイルの一覧、`spacing.py` の結果を記録している。

テストを加えたときや、変換器を変えて正しい結果が変わったときは、新しい結果が正しいことを確かめてから、`--write-expected` を付けて実行し、記録を書き直す。このときは比べないため、各ステップは PASS ではなく WROTE と表示する。

```
$ python3 tests/ci_check.py --write-expected
$ python3 tests/ci_check.py --llvm-test llvm-project-llvmorg-18.1.3/llvm/test --only llvm-norm llvm-schema llvm-spacing llvm-orig --write-expected
```

今の `llvm_test.json.gz` は、6.4 節の実行（今の変換器で `mknorm.py`、`run_suite.py`、`check_schema.py` を実行したもの）の結果から作った。`llvm-spacing` の結果は、そろえた `.ll` から 8.1 節のとおりに選んだファイルで `spacing.py` を実行して記録した。

### 8.5 終了コードの確認（`exit-codes`）

`ci_check.py` の `exit-codes` ステップは、変換器と逆変換器を次の 15 通りで直接実行し、それぞれが設計どおりの終了コード（[IMPL-llvmir2xml_ja.md](IMPL-llvmir2xml_ja.md) 1.3 節、[IMPL-xml2llvmir_ja.md](IMPL-xml2llvmir_ja.md) 1.3 節）で終わることを確かめる。`conv` ステップはファイルごとの終了コードを比べるが、`ll/` に入力の無い終了コード（引数の誤り、ファイルが無い場合）と、逆変換器の終了コードはそこでは確かめられないため、このステップで補う。あわせて、`llvmir2xml.py` が終了コード 0 のときだけ XML を書くこと（1・2・3 では書かないこと）も確かめる。XML を書く場合は `-o -` で標準出力に書かせて確かめる。

| 実行するもの | 入力 | 終了コード | 場合 |
|---|---|---|---|
| `llvmir2xml.py` | `ll/direct/t_comments_all.ll -o -` | 0 | 変換できた |
| 〃 | `ll/direct/t_typed_ptr.ll` | 1 | 誤った入力（型付きポインタ） |
| 〃 | `ll/direct/t_no_initializer.ll` | 1 | 誤った入力（初期化子の無いグローバル変数） |
| 〃 | `ll/direct/t_named_md_value.ll` | 1 | 誤った入力（値が `!{...}` でない名前付きメタデータ） |
| 〃 | `ll/direct/t_delimiter.ll` | 2 | 区切り文字の検査の違反（仕様書 3.2 節） |
| 〃 | `ll/direct/t_delimiter.ll --allow-unparse` | 2 | 同上（`--allow-unparse` を付けても 2） |
| 〃 | 無いファイル | 2 | 入力ファイルが無い |
| 〃 | `--no-such-option ll/direct/t_comments_all.ll` | 2 | 不明なオプション |
| 〃 | `ll/direct/t_b15.ll` | 3 | `<unparsed>` の報告（XML は書かない） |
| 〃 | `ll/direct/t_b15.ll --allow-unparse -o -` | 0 | `<unparsed>` を含む XML を書く |
| `xml2llvmir.py` | `xml/direct/t_comments_all.xml -o -` | 0 | 復元できた |
| 〃 | `ll/direct/t_comments_all.ll` | 1 | XML でない入力 |
| 〃 | 無いファイル | 2 | 入力ファイルが無い |
| 〃 | `--no-such-option xml/direct/t_comments_all.xml` | 2 | 不明なオプション |
| 〃 | `xml/direct/t_b15.xml -o -` | 3 | `<unparsed>` の断片を復元できない |

さらに、`-o` を省略したときの出力先（[IMPL-llvmir2xml_ja.md](IMPL-llvmir2xml_ja.md) 1.2 節、[IMPL-xml2llvmir_ja.md](IMPL-xml2llvmir_ja.md) 1.2 節）を 2 通りで確かめる。作業フォルダに写した `t_comments_all.ll` を `llvmir2xml.py` に、`t_comments_all.xml` を `xml2llvmir.py` に `-o` 無しで渡し、終了コード 0 で、標準出力には何も書かれず、同じフォルダに `t_comments_all.xml`・`t_comments_all.ll` が書かれることを確かめる。

`t_uspace_*.ll`、`t_udigit_*.ll`、`t_uname_*.ll` は、字句の区切りと英数字の判定を確かめる入力である。字句を区切る空白は、空白・タブ・改行・復帰の 4 文字だけであり（仕様書 3.2 節）、LLVM 18.1 の英数字は ASCII だけである。これらの入力は、字句の間に Unicode の空白（U+00A0、U+3000、U+0085、U+2028、U+2003）を置いたもの、ASCII でない数字（U+0663、U+00B2、U+0664）を数として書いたもの、ASCII でない文字を引用符なしの名前に使ったものである。`t_uspace_kept.ll` を除き、`llvm-as` 18.1.3 は受け付けない。変換器は、これらの文字を空白や数字として扱わない。字句の間の Unicode の空白は、取り除かれずに前後の字句と一緒に残る。その結果は入力によって違い、`<unparsed>` の報告（終了コード 3）、区切り文字の検査の違反（終了コード 2）、または文字が要素の内容にそのまま入った XML（終了コード 0。逆変換した `.ll` は `llvm-as` が受け付けない）になる。どの入力でも、誤った入力が別の正しい IR の XML に変わることは無い。`t_uspace_kept.ll` は、文字列・引用符つきの名前・コメントの中の Unicode の空白が、字句の区切りとして扱われずに保たれることを確かめる（文字列と名前の中では、IR出力処理と同じ `\XX` の形になる。コメントの中ではそのまま残る）。

`t_nonascii_string.ll` は、文字列（`c"…"`、`section`、`partition`、`gc`、モジュールのアセンブリ、メタデータの文字列）の中の ASCII でない文字を、IR出力処理と同じく UTF-8 の各バイトの `\XX` と書くことを確かめる（仕様書 18.6 節）。コメントの中の ASCII でない文字は書き換えない。

`t_backslash_name.ll` は、名前の中の `\` を、IR出力処理と同じく `\\` と書くことを確かめる（`\5C` と書かれた入力も `\\` にする）。

`t_delimiter.ll` は、`llvm/test` で使われている `iXLen` という語を使った入力である（`iXLen` は、`llvm/test` の RISC-V のテスト（`CodeGen/RISCV/rvv/`）が、`llvm-as` に渡す前に `sed` で `i32` か `i64` に置き換える目印で、型ではない）。型として読めない語 `iXLen` が、その後ろの値と一緒に 1 つの `<value>` のテキストに入り、間の空白が区切り文字の検査に掛かる。仕様書 1.1 節の「既存の要素のテキストに入り込む形になった場合」の例であり、`llvm-as` は受け付けない。

### 8.6 検査の区分

`ci_check.py` のステップは、仕様を満たすかの検査と、実装上の検査に分かれる。

LLVM-IRML の仕様が与えるのは XML の上の構文であり、IR の意味論ではない。仕様が保証するのは、XML がその構文に沿っていることと、可逆であること（仕様書 2.6 節）の 2 つである。この 2 つについての検査が、仕様を満たすかの検査であり、欠かせない。構文には、XML だけを見て決まる形のほかに、元の IR との対応（要素の並びは、例外を除き IR に書かれた順。仕様書 2.5 節）も含まれる（4.6 節）。

仕様に反する結果のうち、往復テストが通らないものは可逆性の誤り、往復テストが通るものは構文の誤りである。

| ステップ | 確かめる仕様 |
|---|---|
| `roundtrip`、`llvm-norm` | 可逆性 |
| `xsd`、`xmllint`、`schematron`、`llvm-schema` | 構文（XML だけを見て決まる形） |
| `semantics` | 構文（元の IR との対応） |
| `comments` | 構文（コメントの内容と位置。仕様書 3.1 節） |
| `neg-tests` | 構文（仕様書の一部であるスキーマと Schematron が、構文に反する XML を誤りとして検出すること） |
| `conv` の終了コードの照合 | 仕様が変換を保証する範囲の入力がすべて変換できること（仕様書 1.1 節）と、誤った入力と `<unparsed>` になる入力の分類（仕様書 18 章）。終了コードは、その分類が実装で現れる形である |

これ以外は、実装上の検査である。仕様は実装に依存しないので、実装によって結果の形が変わらないことなどを、実装の側で確かめる。

| ステップ | 確かめること |
|---|---|
| `conv` の以前の XML との照合 | 以前に変換した XML から変わっていないこと。検査を冗長にするために入れている（8.2 節） |
| `exit-codes` | コマンドとしての終了コードと、出力先の扱い（8.5 節） |
| `spacing`、`llvm-spacing`、`llvm-orig` | IR出力処理が出力しない書き方の扱い。仕様書はこれを実装の参考として記載している（仕様書 18.6 節） |
| `tools` | 検査に使う道具の版 |

`tests/ll/direct/` の入力のうち、IR出力処理の形でないものについての結果も、同じ理由で実装上の検査に当たる。

仕様を満たすかの検査の中でも、重要さは一様ではない。たとえば構文の誤りのうち、XML として破綻しておらず、IR との対応が取れていて往復テストも通るもの（名前の中の `\\` を `\5C` と書く、など）は、構文の誤りの中では重要さが低い。
