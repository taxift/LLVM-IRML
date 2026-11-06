# テスト（`tests/`）

変換器と逆変換器を、Clang 18.1.3 が実際に出力した `.ll`、機能ごとのテスト入力、LLVM の `llvm/test` で確かめる道具である。必要なものとファイルの置き方は [README.md](README.md) を参照。XML の検査は [SCHEMA.md](SCHEMA.md) を参照。

## 目次

- [1. ファイル](#1-ファイル)
- [2. オプションと環境変数（必要なときだけ）](#2-オプションと環境変数必要なときだけ)
- [3. 手順](#3-手順)
    - [3.1 Clang の出力の `.ll` を作る（`gen.py`）](#31-clang-の出力の-ll-を作るgenpy)
    - [3.2 XML に変換する（`runconv.py`）](#32-xml-に変換するrunconvpy)
    - [3.3 往復テスト（`roundtrip.py`）](#33-往復テストroundtrippy)
    - [3.4 検査する](#34-検査する)
- [4. Clang の出力の `.ll` の内訳と再現](#4-clang-の出力の-ll-の内訳と再現)
    - [4.1 `ll/clang/` の 1,791 個](#41-llclang-の-1791-個)
    - [4.2 必要なソフトウェア](#42-必要なソフトウェア)
    - [4.3 名前が `x_` で始まる 24 個](#43-名前が-x_-で始まる-24-個)
    - [4.4 C++ のソースからの `.ll`（`ll/cxx/` の 114 個）](#44-c-のソースからの-llllcxx-の-114-個)
- [5. LLVM のテスト（`llvm/test`）による確認](#5-llvm-のテストllvmtestによる確認)
    - [5.1 IR出力処理の形にそろえた `.ll` を作る（`mknorm.py`）](#51-ir出力処理の形にそろえた-ll-を作るmknormpy)
    - [5.2 そろえた `.ll` での確認（`run_suite.py`）](#52-そろえた-ll-での確認run_suitepy)
    - [5.3 字句の間の空白の確認（`spacing.py`）](#53-字句の間の空白の確認spacingpy)
    - [5.4 最後に実行した結果](#54-最後に実行した結果)
    - [5.5 元の `.ll` での確認（`llvm-orig`）](#55-元の-ll-での確認llvm-orig)
- [6. 実行時間の目安](#6-実行時間の目安)
    - [6.1 `.ll` ごとの変換時間（`conv_times.py`）と XML ごとの逆変換時間（`rev_times.py`）](#61-ll-ごとの変換時間conv_timespyと-xml-ごとの逆変換時間rev_timespy)
    - [6.2 `ci_check.py` のステップごとの時間](#62-ci_checkpy-のステップごとの時間)
    - [6.3 テストの時間を短くしている仕組み](#63-テストの時間を短くしている仕組み)
- [7. 正しい結果の一覧と自動テスト（`ci_check.py`）](#7-正しい結果の一覧と自動テストci_checkpy)
    - [7.1 正しい結果の一覧](#71-正しい結果の一覧)
    - [7.2 `ci_check.py` の使い方](#72-ci_checkpy-の使い方)
    - [7.3 GitHub Actions](#73-github-actions)
    - [7.4 正しい結果の記録（`tests/expected/`）](#74-正しい結果の記録testsexpected)
    - [7.5 終了コードの確認（`exit-codes`）](#75-終了コードの確認exit-codes)

## 1. ファイル

| ファイル | 内容 |
|---|---|
| `tests/gen_tests/gen.py` | `src_variants/`・`src_features/` などのソースを Clang でコンパイルし、`tests/ll/clang/` に `.ll` を書き出す（3 章、4 章） |
| `tests/gen_tests/gen_cxx.py` | C++ のソースを 1 つの決まったコマンドでコンパイルし、`tests/ll/cxx/` に `.ll` を書き出す（4.4 節） |
| `tests/runconv.py` | `ll/` の `.ll` をすべて XML に変換し、`xml/` に書き出す |
| `tests/roundtrip.py` | 変換・逆変換して、元の `.ll` と一致するか比べる |
| `tests/llvmtest/mknorm.py` | `llvm/test` の `.ll` のうち `llvm-as` が受け付けるものを `llvm-as` と `llvm-dis` に通し、IR出力処理の形にそろえた写しを作る（5 章） |
| `tests/llvmtest/run_suite.py` | そろえた `.ll` をすべて変換・逆変換し、結果を記録する（5 章） |
| `tests/llvmtest/summarize.py` | `run_suite.py` の結果を集計する（5 章） |
| `tests/llvmtest/check_schema.py` | `run_suite.py` が残した XML を XML Schema と Schematron で検査する（5 章） |
| `tests/llvmtest/spacing.py` | 字句の間の空白を変えた `.ll` が、元の `.ll` と同じ XML になるかを確かめる（5 章） |
| `tests/irml_inproc.py` | 変換器と逆変換器を 1 ファイルごとのコマンドとしてでなく、テストのプロセスの中で呼ぶための共通部分（6.3 節）。`runconv.py`、`roundtrip.py`、`run_suite.py`、`spacing.py` が使う |
| `tests/ci_check.py` | 上のテストをすべて実行し、結果が 7.1 節の正しい結果と一致するかを確かめる。すべて一致したときだけ PASS（終了コード 0）になる（7 章） |
| `tests/expected/tests.json`、`tests/expected/llvm_test.json.gz` | `ci_check.py` が比べる正しい結果（ファイルごとの結果など。7.4 節） |
| `tests/conv_times.py` | `ll/` の `.ll` を 1 つずつ `llvmir2xml.py` に通して時間を測り、`tests/conv-times.csv` に書く（6.1 節） |
| `tests/conv-times.csv` | 作業環境で `conv_times.py` が測った、`.ll` ごとの変換時間（6.1 節） |
| `tests/rev_times.py` | `xml/` の XML を 1 つずつ `xml2llvmir.py` に通して時間を測り、`tests/rev-times.csv` に書く（6.1 節） |
| `tests/rev-times.csv` | 作業環境で `rev_times.py` が測った、XML ごとの逆変換時間（6.1 節） |
| `.github/workflows/tests.yml` | GitHub Actions で、コミットのたびに `ci_check.py` を実行する設定（7.3 節） |
| `tests/gen_tests/src_variants/` | `gen.py` が、多くの最適化レベル・オプション・ターゲットの組み合わせでコンパイルするソース（4.1 節） |
| `tests/gen_tests/src_features/` | `gen.py` が、特定の機能を決まったオプションで試すためにコンパイルするソース（4.1 節） |
| `tests/gen_tests/src_c++/` | `gen_cxx.py` がコンパイルする C++ のソース（4.4 節） |
| `tests/ll/clang/` | Clang の出力の `.ll`（1,791 個）。`gen.py` が作る |
| `tests/ll/cxx/` | C++ のソースから作った `.ll`（114 個）。`gen_cxx.py` が作る |
| `tests/ll/direct/` | 機能ごとのテスト入力の `.ll`（97 個）。Clang の出力ではなく、1 つのファイルで 1 つの機能を試すように直接書いたもの |
| `tests/xml/clang/`、`tests/xml/direct/`、`tests/xml/cxx/` | `runconv.py` で変換した XML（1,791 個、89 個、114 個）。`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll`、`t_bad_unwind.ll`、`t_no_initializer.ll`、`t_named_md_value.ll`、`t_delimiter.ll` はエラーで止まる入力のため、XML は無い |

`ll/clang/` には、作業環境で `gen.py` が作った 1,791 個と、それぞれを作ったコマンドの `.cmd` ファイルが入っている。`ll/cxx/` には、`gen_cxx.py` が作った 114 個と、その `.cmd` ファイル、コンパイルのときに Clang が出したベクトル化の報告（`.remarks`）が入っている。

## 2. オプションと環境変数（必要なときだけ）

使う LLVM・Clang と、必要なソフトウェアのソースの場所は、オプションか環境変数で指定できる。ローカルでビルドした Clang を使う場合や、`clang-18` などの名前で入っている場合に指定する。オプションがあればオプションを、無ければ環境変数を、それも無ければ既定値を使う。

| 対象 | オプション | 環境変数 | 既定値 | スクリプト |
|---|---|---|---|---|
| `llvm-as` | `--llvm-as` | `IRML_LLVM_AS` | `llvm-as` | `roundtrip.py`、`run_suite.py`、`mknorm.py`、`spacing.py`、`ci_check.py`（環境変数だけ） |
| `llvm-dis` | `--llvm-dis` | `IRML_LLVM_DIS` | `llvm-dis` | `roundtrip.py`、`run_suite.py`、`mknorm.py`、`ci_check.py`（環境変数だけ） |
| `clang` | `--clang` | `IRML_CLANG` | `gen.py` は `clang`、`gen_cxx.py` は `clang-18` | `gen.py`、`gen_cxx.py` |
| `clang++` | `--clangxx` | `IRML_CLANGXX` | `clang++` | `gen.py` |
| 必要なソフトウェアのソースの場所 | `--mypyc-dir` など 5 つ | `IRML_MYPYC_DIR` など 5 つ | 作業環境でのパス | `gen.py`（4.2 節を参照） |

例：

```
$ python3 tests/roundtrip.py --llvm-as llvm-as-18 --llvm-dis llvm-dis-18 tests/ll/direct/*.ll
$ IRML_LLVM_AS=llvm-as-18 IRML_LLVM_DIS=llvm-dis-18 python3 tests/roundtrip.py tests/ll/direct/*.ll
$ python3 tests/gen_tests/gen.py --clang ~/llvm-build/bin/clang --clangxx ~/llvm-build/bin/clang++
```

`gen.py` と `roundtrip.py` のオプションの一覧は、`--help` で表示できる。

## 3. 手順

### 3.1 Clang の出力の `.ll` を作る（`gen.py`）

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

名前が `x_` で始まるものは、`gen.py` の中で名前を決めている（4 章）。

コンパイルできなかった組み合わせは `tests/gen_tests/gen_failures.txt` に記録して飛ばす。

`ll/clang/` に入っている 1,791 個を使う場合は、この手順は要らない。

C++ のソースからの `.ll`（`ll/cxx/`）は、別のスクリプトで作る（4.4 節）。

```
$ python3 tests/gen_tests/gen_cxx.py
114/114 compiled
```

### 3.2 XML に変換する（`runconv.py`）

```
$ python3 tests/runconv.py clang direct cxx
clang Counter({0: 1791})
direct Counter({0: 79, 3: 10, 1: 7, 2: 1})
cxx Counter({0: 114})
```

引数に渡した `ll/` の下のフォルダ（`clang`、`direct`、`cxx`）の `.ll` を変換し、`tests/xml/` の下の同じ名前のフォルダに書き出す。終了コードが 3（`<unparsed>` あり。XML は出力されない）の `.ll` は、`--allow-unparse` を付けてもう一度変換し、`<unparsed>` を含む XML も書き出す。引数を省略すると `clang` だけを変換する。結果は `tests/conv_results.json` に残す。

表示の数字は終了コードごとの個数である。0 は `<unparsed>` が 1 つも出なかったことを示す。`direct` には、`<unparsed>` を出す入力（終了コード 3：`t_b15.ll`、`t_bad_words.ll`、`t_cconv.ll`、`t_global_inline_attr.ll`、`t_global_strattr.ll`、`t_group_legacy_attrs.ll`、`t_gtrail.ll`、`t_header_bad.ll`、`t_inline_attrs.ll`、`t_unparsed_written.ll`）と、誤った入力として中止する入力（終了コード 1：`t_bad_memory.ll`、`t_bad_unwind.ll`、`t_named_md_value.ll`、`t_no_initializer.ll`、`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`。仕様書 18.5 節）と、区切り文字の検査（仕様書 3.2 節）の違反で中止する入力（終了コード 2：`t_delimiter.ll`）が含まれる。上の結果が正しい結果である。

### 3.3 往復テスト（`roundtrip.py`）

```
$ python3 tests/roundtrip.py tests/ll/clang/*.ll
Counter({'same': 1791})
$ python3 tests/roundtrip.py tests/ll/direct/*.ll
Counter({'same': 77, 'orig-invalid': 7, 'fwd-error': 8, 'differ': 5})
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

`ll/direct/` の入力は、LLVM 18.1 より後の構文のものと、報告を試すための意図的に誤った入力を除き、すべて `llvm-as` 18.1.3 が受け付ける。これらを `llvm-as` と `llvm-dis` に通した出力を変換すると `<unparsed>` は出ない。`ll/direct/` には、`llvm-as` を通らない入力（LLVM 18.1 より後の構文や、報告を試すための意図的に誤った入力）と、エラーで中止する入力（`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll`、`t_bad_unwind.ll`、`t_no_initializer.ll`、`t_named_md_value.ll`、`t_delimiter.ll`）が含まれる。これらは `orig-invalid` と `fwd-error` になるのが正しい結果である。また、`t_inline_attrs.ll`、`t_global_strattr.ll`、`t_global_inline_attr.ll` は、直接書かれた関数属性（仕様書 6.3 節、10.7 節、11 章）を `<unparsed>` として報告する入力、`t_group_legacy_attrs.ll` は、属性グループの中の古い書き方（`readnone`、`argmemonly` など。仕様書 18.6 節）を `<unparsed>` として報告する入力で、`t_unparsed_written.ll` は `<unparsed>` に書き換え前のテキストが入ることを試す入力（仕様書 18.2 節）である。どれも報告した部分は逆変換で戻らないため、`differ` になるのが正しい結果である。

### 3.4 検査する

```
$ python3 schema/validate.py schema/LLVM-IRML.xsd tests/xml/*/*.xml
$ python3 schema/check_sch.py schema/LLVM-IRML.sch tests/xml/*/*.xml
```

XML Schema では 1,994 個すべてが妥当になる。Schematron でも 1,994 個すべてに誤りが無い。これが正しい結果である。

## 4. Clang の出力の `.ll` の内訳と再現

### 4.1 `ll/clang/` の 1,791 個

作業環境の `ll/clang/` の 1,791 個は、次のソースから作った。すべて `gen.py` で作れる。

| ソース | 個数 | 必要なもの |
|---|---|---|
| `tests/gen_tests/src_variants/` | 1,236 | Clang だけ |
| `tests/gen_tests/src_features/` | 20 | Clang だけ |
| 必要なソフトウェアのソース（下表） | 535 | 下表のソフトウェア |

`.ll` には、ソースのパス（`ModuleID`、`source_filename`、`-g` を付けたものの `DIFile` など）が入る。`gen.py` は、リポジトリの中のソースを、リポジトリの一番上のフォルダからの相対パスで Clang に渡す（名前が `x_` で始まるものは、ソースのフォルダからの相対パス）。また、すべてのコマンドに `-fdebug-compilation-dir=.` と `-fcoverage-compilation-dir=.` を付け、デバッグ情報などに入る作業フォルダを `.` にする。このため、`.ll` と `.cmd` に入るリポジトリの中のパスは、すべて相対パスになる。

必要なソフトウェアのソースは、その場所（4.2 節の表）のフォルダに移って相対パスで渡す。さらに `-ffile-prefix-map` で、デバッグ情報などに入るその場所のパスを、環境変数の名前に置き換える（例：`IRML_PYTHON_INCLUDE/object.h`）。`.cmd` では、場所を環境変数で書く。このため、`.ll` にも `.cmd` にも、作った環境でのソフトウェアの場所は入らない。

システムのヘッダのパス（`/usr/include/...` など）と、Clang 自身のヘッダのパス（`/usr/lib/llvm-18/lib/clang/18/include/...` など）は、絶対パスのまま入る。

リポジトリを別の場所に写して 1,791 個を作り直したところ、`.ll` 16 個を除いて、`.ll` も `.cmd` も `ll/clang/` のものとバイト単位で一致した。一致しなかった 16 個は次の 2 種類で、同じ場所で同じコマンドを実行し直しても内容が変わる。

- `--target=systemz-ibm-zos` で作ったもの（4 個すべて）：コンパイルした時刻が `zos_translation_time` として入る。
- `-fsanitize=memory` で作ったもの（36 個のうち 12 個）：Clang が付ける一部のローカル変数の名前の番号が、実行のたびに変わることがある。

ソースのフォルダは、`gen.py` での使われ方によって次の 2 つに分けている。

| | `src_variants/` | `src_features/` |
|---|---|---|
| 中身 | C、C++、Objective-C、OpenCL などの基本のソース 11 個（`c_basic.c`、`cpp_feat.cpp`、`omp.c`、`objc.m`、`ocl.cl` など） | 特定の機能を試すための小さなソース 4 個（`extra.c`：asm goto と gather、`sve.c`：AArch64 の SVE、`vgep.c`：ベクトルの GEP、`tmpl.cpp`：テンプレート） |
| `gen.py` での使われ方 | 関数 `jobs` が、多くの最適化レベル・オプション・ターゲットの組み合わせでコンパイルする。リポジトリの一番上のフォルダからの相対パス（`tests/gen_tests/src_variants/...`）で渡す | 関数 `named_jobs` が、ソースのあるフォルダで、ファイル名だけを渡してコンパイルする。出力は `x_tmpl-O2.ll` のような名前で、`ModuleID` と `source_filename` は `tmpl.cpp` のように短くなる（4.3 節） |
| `.ll` の数 | 1,236 個 | 20 個 |

`gen.py` は使うソースを名前で決めているので、`src_variants/` と `src_features/` に別のファイルを置いても、`ll/clang/` の `.ll` は変わらない。

### 4.2 必要なソフトウェア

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

### 4.3 名前が `x_` で始まる 24 個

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

### 4.4 C++ のソースからの `.ll`（`ll/cxx/` の 114 個）

`ll/cxx/` の 114 個は、C++ のソースを次の 1 つのコマンドでコンパイルしたものである（`$1` はソースの名前から `.cpp` を除いたもの）。`gen_cxx.py` が、`src_c++/`・`src_variants/`・`src_features/` にある `.cpp` をすべて、ソースのあるフォルダでこのコマンドでコンパイルし、できた `.ll` を `ll/cxx/` に移す。

```
clang-18 -march=skylake-avx512 -O3 -mprefer-vector-width=256 -fno-math-errno -fvectorize -mllvm -force-vector-interleave=1 -S -emit-llvm -Rpass-analysis=loop-vectorize -Rpass=loop-vectorize -stdlib=libc++ -fdebug-compilation-dir=. $1.cpp
```

`-fdebug-compilation-dir=.` は、`gen.py` と同じく（4.1 節）、`-Rpass` の報告の位置に入るデバッグ情報の作業フォルダを `.` にして、`.ll` にリポジトリの置き場所のパスが入らないようにするためのものである。コンパイルの結果そのものは変わらない。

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
| `src_variants/`・`src_features/` の `.cpp` | 5 | `cpp_coro.cpp`、`cpp_feat.cpp`、`cuda_like.cpp`、`winex.cpp`、`tmpl.cpp`（4.1 節） |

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

## 5. LLVM のテスト（`llvm/test`）による確認

LLVM 18.1.3 のソースの `llvm/test` にある `.ll`（34,847 個）でも確かめる。`llvm/test` はリポジトリに含めていないため、LLVM 18.1.3 のソース（タグ `llvmorg-18.1.3`）を別に用意する。

テストの対象は、IR出力処理が出力する形の `.ll` である（仕様書 1.1 節）。`llvm/test` の `.ll` は人が書いた入力で、IR出力処理が出力しない書き方（直接書いた関数属性、古い書き方など。仕様書 18.6 節）や、わざと誤った IR を含む。そこで、`llvm-as` が受け付ける `.ll` だけを `llvm-as` と `llvm-dis` に通して IR出力処理の形にそろえ、そろえた `.ll` を対象にする。これに加えて、元の `.ll` をそのまま変換器に渡す確認も行う（5.5 節）：すべてが変換できる必要はないが、変換できたものは仕様どおりの XML であり、同じ IR に戻ることを確かめる。各ファイルはまるごと 1 つの入力として変換器に渡す。`; RUN:` の行は変換器にとってはただのコメントである。

### 5.1 IR出力処理の形にそろえた `.ll` を作る（`mknorm.py`）

```
$ python3 tests/llvmtest/mknorm.py --test-dir llvm-project-llvmorg-18.1.3/llvm/test --out out/norm-ll
```

`mknorm.py` は、`--test-dir` の下のすべての `.ll` を `llvm-as` に通し、受け付けられたもの（33,784 個）を `llvm-dis` で `.ll` に戻して、同じ相対パスで `out/norm-ll/` に書く。`llvm-as` が受け付けないもの（1,063 個）は書かない。`--list FILE` を付けると、`FILE` に書いたファイル（`--test-dir` からの相対パス）だけを扱う。

そろえた `.ll` は、LLVM 18.1 の IR出力処理が出力する形である。IR出力処理は文を 1 行ずつ書くが、`switch` の行き先の一覧、`landingpad` の節、`invoke` と `callbr` の `to label` 以降は、続く行に分けて書く［18.1 ソース確認済み：`AsmWriter.cpp` の `printInstruction`］。

### 5.2 そろえた `.ll` での確認（`run_suite.py`）

```
$ python3 tests/llvmtest/run_suite.py out/norm --test-dir out/norm-ll
$ python3 tests/llvmtest/summarize.py out/norm
$ python3 tests/llvmtest/check_schema.py out/norm
```

`run_suite.py` は、ファイルごとに次を行い、結果を `out/norm/results.jsonl` に 1 行ずつ追記する。変換した XML は `out/norm/xml/` に残す。

1. `llvm-as` に通し、LLVM 18.1 の IR として正しいかを記録する（`as_ok`。そろえた `.ll` ではすべて真になる）。`--as-ok FILE KEY` を付けると、`tests/expected/llvm_test.json.gz` の記録（`norm` か `orig`）にあるファイルは `llvm-as` を実行せず記録の値を使う（6.3 節）
2. `llvmir2xml.py` で変換し、終了コードを記録する（`fwd_rc`。[IMPL-llvmir2xml.md](IMPL-llvmir2xml.md) 1.3 節）。変換器はコマンドとしてでなく、ワーカープロセスの中で呼ぶ（`irml_inproc.py`。6.3 節）
3. 正しい IR で、終了コードが 0 のものは、`xml2llvmir.py` で `.ll` に戻し、元の `.ll` と戻した `.ll` をそれぞれ `llvm-as | llvm-dis` に通してから比べる（`rt`。`same`、`differ`、`back-invalid`、`rev-error`）。元も復元も標準入力から通す（6.3 節の 3）

そろえた `.ll` はすべて終了コード 0 で `same` になるのが正しい結果である。途中で止まっても、同じ引数で実行し直せば、`results.jsonl` にあるファイルを飛ばして続きから実行する。

`summarize.py` は、ファイルの数、正しい IR の数、終了コードの内訳、往復テストの結果の内訳を表示する。`check_schema.py` は `out/norm/xml/` の XML を XML Schema と Schematron で検査し、誤りのあったファイルを `out/norm/xsd_bad.json` と `out/norm/sch_bad.json` に書く。誤りは 0 件になるのが正しい結果である。

### 5.3 字句の間の空白の確認（`spacing.py`）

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

`--check-llvm` は、5.4 節の 994 個（そろえた `.ll` の 34 個ごとの 1 個）に対して空白の 3 通りとタブの 4 通りで一度実行し、6,958 通りすべてが `llvm-same`（変形と元の `.ll` の `llvm-as | llvm-dis` の結果が一致）だった。

### 5.4 最後に実行した結果

| 対象 | 正しい IR | 終了コード 0（いずれも `same`） | 終了コード 1〜3 | XML の誤り |
|---|---|---|---|---|
| IR出力処理の形にそろえた `.ll`（33,784 個） | 33,784 個 | 33,784 個 | 0 個 | 0 件 |
| 元の `.ll`（34,847 個。5.5 節） | 33,784 個 | 22,931 個（正しい IR 22,423 個はすべて `same`） | 11,916 個 | 40 件（すべて正しくない IR） |

表は、論理コアの数（2 つ）の並行処理で実行した結果であり、時間切れは 0 個である。

字句の間の空白の確認（5.3 節）は、そろえた `.ll` を名前の順に並べた 34 個ごとの 1 個（994 個）で、空白の 3 通りとタブの 4 通りを試した。6,958 個とも `same` である。

### 5.5 元の `.ll` での確認（`llvm-orig`）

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

## 6. 実行時間の目安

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

tests のスクリプト（`gen.py`、`gen_cxx.py`、`runconv.py`、`roundtrip.py`、`llvmtest/` のスクリプト）は、各 `.ll` を独立に処理し、既定で CPU の論理コアの数（Python の `os.cpu_count()`）と同じ数の処理を並行して実行する（`gen_cxx.py`、`conv_times.py`、`rev_times.py`、`llvmtest/` のスクリプトは `--jobs` で変えられる。`conv_times.py` と `rev_times.py` の既定は 1）。上の時間は、`gen.py` と `gen_cxx.py` は論理コアの数（2 つ）、`runconv.py` と `roundtrip.py` は 4 つ、`run_suite.py` は 3 つ（`--jobs 3`）の並行処理で測ったものである。`run_suite.py` の時間は、同じ処理をする作業環境のスクリプトで測ったものである。XML の検査の時間は [SCHEMA.md](SCHEMA.md) 6 章に記す。

### 6.1 `.ll` ごとの変換時間（`conv_times.py`）と XML ごとの逆変換時間（`rev_times.py`）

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

### 6.2 `ci_check.py` のステップごとの時間

`ci_check.py` はステップごとに秒数を表示する（`PASS conv (333 s)` のように）。上の作業環境での、最後に実行したときの時間を示す。並行処理の数は各スクリプトの既定（論理コアの数の 2 つ）である。

| ステップ | 時間 |
|---|---|
| `tools` | 0 秒 |
| `conv`（2,002 個の変換） | 62 秒 |
| `roundtrip`（2,002 個の往復） | 145 秒 |
| `xsd` | 30 秒 |
| `xmllint` | 43 秒 |
| `schematron` | 290 秒 |
| `neg-tests` | 7 秒 |
| `exit-codes` | 2 秒 |
| `spacing`（114 個 × 7 通り） | 97 秒 |
| `llvm-norm`（`mknorm.py` 約 8 分と、33,784 個の変換・往復） | 1,093 秒 |
| `llvm-schema` | 335 秒 |
| `llvm-spacing`（994 個 × 7 通り） | 112 秒 |
| `llvm-orig`（34,847 個の変換・往復と、22,931 個の XML の検査） | 1,053 秒 |

`tests/` のファイルでのテスト（`tools` から `spacing` まで）は合計で約 11 分、`llvm/test` でのテストは合計で約 43 分である。

### 6.3 テストの時間を短くしている仕組み

テストの時間は、変換そのものより、ファイルの数 × 1 ファイルあたりのプロセス起動で決まる。次の 1・2・4 でそれを減らしている（3 は検討したが採用しなかったもの）。

1. **変換器を in-process で呼ぶ**（`tests/irml_inproc.py`）：`runconv.py`、`roundtrip.py`、`run_suite.py`、`spacing.py` は、`python3 llvmir2xml.py` を 1 ファイルごとに起動する代わりに、ワーカープロセス（論理コアの数）の初期化時に変換器と逆変換器を 1 回読み込み、各ファイルについてその `main` を引数付きで呼ぶ。終了コードと標準エラーの内容はコマンドと同じものが返る（`irml_inproc.fwd(argv)`、`irml_inproc.rev(argv)`）。Python と lxml の起動（約 0.1 秒）が 1 ファイルあたり 2 回なくなる。結果（終了コード、XML、`.ll`）はコマンドで実行した場合と同じである。
2. **`llvm-as` が受け付けるかは記録を使う**（`run_suite.py --as-ok`）：`llvm-as` 18.1.3 は固定なので、ファイルごとの可否は変わらない。`ci_check.py` は `tests/expected/llvm_test.json.gz` に記録があるファイルについては `llvm-as` を実行せず記録を使う（記録に無いファイルだけ実行する）。
3. **元の `.ll` の正規化は省かない**：往復の比較で元の `.ll` を `llvm-as | llvm-dis` に通す処理は、省けそうに見えて省けない。そろえた `.ll` をそのまま使うと、`llvm-dis` が use list の順で書く `; preds = ...` のコメントが `llvm-as` で読み直すと変わることがあり（33,784 個中 8 個）、`mknorm.py` の出力を使うと、ファイル名を渡した `llvm-as` と標準入力から読んだ `llvm-as` とで、サマリー（`^N`）の局所シンボルの番号付けが変わる（GUID がモジュールのパスを含む。`Assembler/index-value-order.ll`）ためである。どちらも試して差が出たので、元も復元も標準入力から通し直している。
4. **Schematron の並列化**（`schema/check_sch.py`）：XML を論理コアの数のワーカーで並列に検査する（Schematron の XSLT はワーカーごとに 1 回だけコンパイルする）。結果の表示は順次に検査した場合と同じ順である。

これらの仕組みは結果を変えない。仕組みを使わずに実行した場合と比べて、llvm-norm 33,784 個と llvm-orig 34,847 個のファイルごとの結果、残した XML のバイト内容、XSD／Schematron の誤りの一覧をすべて突き合わせて一致を確かめた。GitHub Actions では、`mknorm.py` が作るそろえた `.ll` も `actions/cache` に保存して再利用する（7.3 節）。

## 7. 正しい結果の一覧と自動テスト（`ci_check.py`）

### 7.1 正しい結果の一覧

各テストで正しい（想定する）結果を次の表に示す。「ステップ」は `ci_check.py` での名前である。`ci_check.py` は、個数だけでなく、ファイルごとの結果を `tests/expected/` の記録（7.4 節）と比べる。

#### `tests/` のファイルでのテスト

| ステップ | 実行するもの | 対象 | 正しい結果 |
|---|---|---|---|
| `tools` | `llvm-as --version`、`llvm-dis --version` | － | どちらも LLVM 18.1.3 であり、`xmllint` がある |
| `conv` | `runconv.py clang direct cxx`（3.2 節） | `ll/clang/` の 1,791 個 | すべて終了コード 0 |
| 〃 | 〃 | `ll/cxx/` の 114 個 | すべて終了コード 0 |
| 〃 | 〃 | `ll/direct/` の 97 個 | 終了コード 3（`<unparsed>` の報告）が 10 個：`t_b15`、`t_bad_words`、`t_cconv`、`t_global_inline_attr`、`t_global_strattr`、`t_group_legacy_attrs`、`t_gtrail`、`t_header_bad`、`t_inline_attrs`、`t_unparsed_written`。終了コード 1（誤った入力）が 7 個：`t_bad_memory`、`t_bad_unwind`、`t_named_md_value`、`t_no_initializer`、`t_nonstruct`、`t_target_bad`、`t_typed_ptr`。終了コード 2（区切り文字の検査の違反）が 1 個：`t_delimiter`。ほかの 79 個は終了コード 0 |
| 〃 | 〃 | 変換した XML | `tests/xml/` にある XML とバイト単位で一致し、増えも減りもしない |
| `roundtrip` | `roundtrip.py`（3.3 節） | `ll/clang/` の 1,791 個、`ll/cxx/` の 114 個 | すべて `same` |
| 〃 | 〃 | `ll/direct/` の 97 個 | `orig-invalid` が 7 個：`t_b15`、`t_bad_words`、`t_cconv`、`t_dbgrec`、`t_flag`、`t_gtrail`、`t_header_bad`。`fwd-error` が 8 個（終了コード 1 の 7 個と終了コード 2 の 1 個）。`differ` が 5 個：`t_global_inline_attr`、`t_global_strattr`、`t_group_legacy_attrs`、`t_inline_attrs`、`t_unparsed_written`。ほかの 77 個は `same` |
| `xsd` | `validate.py`（3.4 節） | XML 1,994 個 | すべて妥当（`1994/1994 valid`、終了コード 0） |
| `xmllint` | `<comment>` を除いた XML を `xmllint --schema` で検査 | XML 1,994 個 | すべて妥当（終了コード 0） |
| `schematron` | `check_sch.py`（3.4 節） | XML 1,994 個 | 誤り 0 件、終了コード 0。警告は、`<unparsed>` などの報告を試す `ll/direct/` の入力 11 個から出る 24 件（`tests/expected/tests.json` に記録した 22 種類）だけ |
| `neg-tests` | `neg_tests.py`（[SCHEMA.md](SCHEMA.md) 4 章） | `xml/clang/c_basic_O2_fprofile-generate.xml` | `31/31 mutations detected`（FAIL も SKIP も無い）、終了コード 0 |
| `exit-codes` | `llvmir2xml.py` と `xml2llvmir.py` を直接実行 | 7.5 節の 15 通りの呼び出しと、`-o` 無しの 2 通り | それぞれが 7.5 節の終了コードで終わる。`llvmir2xml.py` は終了コード 0 のときだけ XML を書く。`-o` 無しでは入力の拡張子を置き換えた名前のファイルに書く |
| `spacing` | `spacing.py`（5.3 節）を空白と `--tab` で | `ll/cxx/` の 114 個 | 空白の `ins`・`del`・`del2` と、タブの `keep`・`ins`・`del`・`del2` のそれぞれで 114 個すべて `same`（`err`・`diff`・`skip`・`orig-err` は 0）、終了コード 0 |

#### `llvm/test` でのテスト（5 章。`--llvm-test` を付けたときだけ）

| ステップ | 実行するもの | 対象 | 正しい結果 |
|---|---|---|---|
| `llvm-norm` | `mknorm.py` と `run_suite.py`（5.1 節、5.2 節） | `llvm/test` の 34,847 個のうち `llvm-as` が受け付ける 33,784 個をそろえた `.ll` | 33,784 個すべてを書き出し、すべて終了コード 0 で `same` |
| `llvm-schema` | `check_schema.py`（5.2 節） | そろえた `.ll` の XML | XML Schema でも Schematron でも、誤りのあるファイルは 0 個 |
| `llvm-orig` | `run_suite.py` と `check_schema.py`（5.5 節） | `llvm/test` の 34,847 個をそのまま | ファイルごとの（`llvm-as` の可否、終了コード、往復）と、誤りのある XML の一覧が記録どおり。さらに、正しい IR で終了コード 0 なら誤り無しかつ `same`、正しい IR の終了コード 2 は 0 個、Traceback は 0 個 |
| `llvm-spacing` | `spacing.py`（5.3 節）を空白と `--tab` で | そろえた `.ll` を名前の順に並べた 34 個ごとの 1 個（994 個） | 空白の 3 通りとタブの 4 通りのそれぞれで 994 個すべて `same`（`err`・`diff`・`skip`・`orig-err` は 0）、終了コード 0 |

### 7.2 `ci_check.py` の使い方

```
$ python3 tests/ci_check.py
$ python3 tests/ci_check.py --llvm-test llvm-project-llvmorg-18.1.3/llvm/test
$ python3 tests/ci_check.py --only conv roundtrip
```

引数が無ければ、7.1 節の `tests/` のファイルでのテスト（`tools` から `spacing` まで）を実行する。`--llvm-test` に LLVM 18.1.3 の `llvm/test` のフォルダを渡すと、`llvm/test` でのテストも実行する。`--only` は、指定したステップだけを実行する。`--work` は `llvm/test` の結果と XML を書くフォルダで、省くと新しい一時フォルダを作る。`--work` に前の実行のフォルダを渡しても、前の結果は使わない：`run_suite.py` は `results.jsonl` にあるファイルを飛ばす作り（5.2 節）だが、`ci_check.py` は今の変換器ですべてのファイルを変換し直すために、`run_suite.py` を実行する前にそのフォルダの結果（`norm/`、`orig/`）を消す。そろえた `.ll`（`norm-ll/`）も `mknorm.py` が毎回作り直すが、`--keep-norm` を付けると前の実行の `norm-ll/` をそのまま使う（そろえた `.ll` は `llvm/test` と `llvm-as` 18.1.3 だけで決まり、変換器に依存しないため。GitHub Actions はこれを使う。7.3 節）。`--llvm-test-list` に `llvm/test` の中の一部のファイルの一覧（`llvm/test` からの相対パス）を渡すと、そのファイルだけを確かめる（`llvm-spacing` は飛ばす）。

各ステップは、`== conv` と表示してから実行し、結果がすべて正しければ `PASS conv`、1 つでも違えば、違った結果（`exit code of ll/direct/t_b15.ll: expected 1, got 0` など。最大 50 行）を表示してから `FAIL conv` と表示する。最後に全ステップの PASS／FAIL の一覧を表示し、すべて PASS のときだけ `PASS` と表示して終了コード 0 で終わる。1 つでも FAIL があれば、`FAIL: conv, xsd` のように FAIL のステップの名前を表示して終了コード 1 で終わる。GitHub Actions の中で実行したときは、FAIL のステップを実行結果のページの注釈（`::error`）にも出す。

`conv` は `tests/xml/` の XML を書き直す。変換器を変えて XML が変わった場合は、`conv` が FAIL になり、書き直した XML が残る。

### 7.3 GitHub Actions

`.github/workflows/tests.yml` は、どのブランチでも、コミットを push するたびに次の 2 つのジョブを実行する。どちらも `ubuntu-24.04` で、Ubuntu のパッケージの `llvm-18`（18.1.3）と `libxml2-utils`（`xmllint`）、pip の `lxml` 6.1.3、Python 3.13 を使う。

| ジョブ | 実行するもの |
|---|---|
| `tests` | `python tests/ci_check.py`（`tests/` のファイルでのテスト） |
| `llvm-test` | LLVM の公式リポジトリのタグ `llvmorg-18.1.3` の `llvm/test` だけを取り出し、`ci_check.py --only tools llvm-norm llvm-schema llvm-spacing llvm-orig --llvm-test ... --keep-norm` を実行する。`mknorm.py` が作るそろえた `.ll`（`norm-ll/`）は `actions/cache`（キー `norm-ll-llvmorg-18.1.3-v1`）に保存し、2 回目以降の実行では作り直さない |

ジョブは `ci_check.py` の終了コードが 0 のときだけ成功になる。`llvm-test` のジョブは時間がかかる（この作業環境では 4 ステップで約 43 分。6.2 節）。GitHub のランナーでの時間は測っていない。

`.ll` の生成（`gen.py`、`gen_cxx.py`）は、GitHub Actions では実行しない。`gen.py` は 4.2 節のソフトウェアのソースを、`gen_cxx.py` は libc++ のヘッダ（4.4 節）を使い、どちらも作業環境と同じものがランナーにあるとは限らないためである。テストは、リポジトリにある `.ll` で行う。

### 7.4 正しい結果の記録（`tests/expected/`）

`tests/expected/tests.json` には、`tests/` のファイルでのテストの、ファイルごとの終了コードと往復の結果、Schematron の誤りと警告、`neg_tests.py` と `spacing.py` の結果を記録している。`tests/expected/llvm_test.json.gz` には、そろえた `.ll` と元の `.ll` の各ファイルの `as_ok`・終了コード・往復の結果、誤りのあるファイルの一覧、`spacing.py` の結果を記録している。

テストを加えたときや、変換器を変えて正しい結果が変わったときは、新しい結果が正しいことを確かめてから、`--write-expected` を付けて実行し、記録を書き直す。このときは比べないため、各ステップは PASS ではなく WROTE と表示する。

```
$ python3 tests/ci_check.py --write-expected
$ python3 tests/ci_check.py --llvm-test llvm-project-llvmorg-18.1.3/llvm/test --only llvm-norm llvm-schema llvm-spacing llvm-orig --write-expected
```

今の `llvm_test.json.gz` は、5.4 節の実行（今の変換器で `mknorm.py`、`run_suite.py`、`check_schema.py` を実行したもの）の結果から作った。`llvm-spacing` の結果は、そろえた `.ll` から 7.1 節のとおりに選んだファイルで `spacing.py` を実行して記録した。

### 7.5 終了コードの確認（`exit-codes`）

`ci_check.py` の `exit-codes` ステップは、変換器と逆変換器を次の 15 通りで直接実行し、それぞれが設計どおりの終了コード（[IMPL-llvmir2xml.md](IMPL-llvmir2xml.md) 1.3 節、[IMPL-xml2llvmir.md](IMPL-xml2llvmir.md) 1.3 節）で終わることを確かめる。`conv` ステップはファイルごとの終了コードを比べるが、`ll/` に入力の無い終了コード（引数の誤り、ファイルが無い場合）と、逆変換器の終了コードはそこでは確かめられないため、このステップで補う。あわせて、`llvmir2xml.py` が終了コード 0 のときだけ XML を書くこと（1・2・3 では書かないこと）も確かめる。XML を書く場合は `-o -` で標準出力に書かせて確かめる。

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

さらに、`-o` を省略したときの出力先（[IMPL-llvmir2xml.md](IMPL-llvmir2xml.md) 1.2 節、[IMPL-xml2llvmir.md](IMPL-xml2llvmir.md) 1.2 節）を 2 通りで確かめる。作業フォルダに写した `t_comments_all.ll` を `llvmir2xml.py` に、`t_comments_all.xml` を `xml2llvmir.py` に `-o` 無しで渡し、終了コード 0 で、標準出力には何も書かれず、同じフォルダに `t_comments_all.xml`・`t_comments_all.ll` が書かれることを確かめる。

`t_delimiter.ll` は、`llvm/test` の RISC-V のテスト（`CodeGen/RISCV/rvv/` の `iXLen` を使うもの。`iXLen` は `llvm-as` に渡す前に `sed` で `i32` か `i64` に置き換える目印で、型ではない）を元に作った入力である。型として読めない語 `iXLen` が、その後ろの値と一緒に 1 つの `<value>` のテキストに入り、間の空白が区切り文字の検査に掛かる。仕様書 1.1 節の「既存の要素のテキストに入り込む形になった場合」の例であり、`llvm-as` は受け付けない。

