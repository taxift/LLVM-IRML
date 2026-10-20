# テスト（`tests/`）

変換器を、Clang 18.1.3 が実際に出力した `.ll` と、機能ごとのテスト入力で確かめる道具である。必要なものとファイルの置き方は [README.md](README.md) を参照。XML の検査は [SCHEMA.md](SCHEMA.md) を参照。

## 1. ファイル

| ファイル | 内容 |
|---|---|
| `tests/gen_tests/gen.py` | `src/`・`src2/` などのソースを Clang でコンパイルし、`tests/ll/clang/` に `.ll` を書き出す |
| `tests/runconv.py` | `ll/` の `.ll` をすべて XML に変換し、`xml/` に書き出す |
| `tests/roundtrip.py` | 変換・逆変換して、元の `.ll` と一致するか比べる |
| `tests/llvmtest/run_suite.py` | LLVM のテスト（`llvm/test`）の `.ll` をすべて変換・逆変換し、結果を記録する（5 章） |
| `tests/llvmtest/mknorm.py` | `llvm/test` の `.ll` を `llvm-as` と `llvm-dis` に通し、IR出力処理の形にそろえた写しを作る（5 章） |
| `tests/llvmtest/summarize.py` | `run_suite.py` の結果を集計する（5 章） |
| `tests/llvmtest/check_schema.py` | `run_suite.py` が残した XML を XML Schema と Schematron で検査する（5 章） |
| `tests/llvmtest/spacing.py` | 字句の間の空白を変えた `.ll` が、元の `.ll` と同じ XML になるかを確かめる（5 章） |
| `tests/gen_tests/src/`、`tests/gen_tests/src2/` | `gen.py` が使うソース |
| `tests/ll/clang/` | Clang の出力の `.ll`（1,791 個）。`gen.py` が作る |
| `tests/ll/direct/` | 機能ごとのテスト入力の `.ll`（91 個）。Clang の出力ではなく、1 つのファイルで 1 つの機能を試すように直接書いたもの |
| `tests/xml/clang/`、`tests/xml/direct/` | `runconv.py` で変換した XML（1,791 個と 87 個）。`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll` はエラーで止まる入力のため、XML は無い |

`ll/clang/` には、作業環境で `gen.py` が作った 1,791 個と、それぞれを作ったコマンドの `.cmd` ファイルが入っている。

## 2. オプションと環境変数（必要なときだけ）

使う LLVM・Clang と、必要なソフトウェアのソースの場所は、オプションか環境変数で指定できる。ローカルでビルドした Clang を使う場合や、`clang-18` などの名前で入っている場合に指定する。オプションがあればオプションを、無ければ環境変数を、それも無ければ既定値を使う。

| 対象 | オプション | 環境変数 | 既定値 | スクリプト |
|---|---|---|---|---|
| `llvm-as` | `--llvm-as` | `IRML_LLVM_AS` | `llvm-as` | `roundtrip.py`、`run_suite.py`、`mknorm.py`、`spacing.py` |
| `llvm-dis` | `--llvm-dis` | `IRML_LLVM_DIS` | `llvm-dis` | `roundtrip.py`、`run_suite.py`、`mknorm.py` |
| `clang` | `--clang` | `IRML_CLANG` | `clang` | `gen.py` |
| `clang++` | `--clangxx` | `IRML_CLANGXX` | `clang++` | `gen.py` |
| 必要なソフトウェアのソースの場所 | `--mypyc-dir` など 5 つ | `IRML_MYPYC_DIR` など 5 つ | 作業環境でのパス | `gen.py`（4 章を参照） |

例：

```
$ python3 tests/roundtrip.py --llvm-as llvm-as-18 --llvm-dis llvm-dis-18 tests/ll/direct/*.ll
$ IRML_LLVM_AS=llvm-as-18 IRML_LLVM_DIS=llvm-dis-18 python3 tests/roundtrip.py tests/ll/direct/*.ll
$ python3 tests/gen_tests/gen.py --clang ~/llvm-build/bin/clang --clangxx ~/llvm-build/bin/clang++
```

`gen.py` と `roundtrip.py` のオプションの一覧は、`--help` で表示できる。

## 3. 手順

### 1. Clang の出力の `.ll` を作る（`gen.py`）

```
$ python3 tests/gen_tests/gen.py
```

ソースを、さまざまな最適化レベル・オプション・ターゲットで Clang に通し、`tests/ll/clang/` に `.ll` を書き出す。各 `.ll` を作ったコマンドは、同じ名前に `.cmd` を付けたファイルに残す。コマンドはリポジトリの一番上のフォルダで実行するもので、ソースのフォルダで実行するものは、先頭に `cd フォルダ &&` を付ける。コンパイラは、オプションや環境変数で何を指定したかに関わらず `clang`・`clang++` と書く。必要なソフトウェアのソースから作ったもののコマンドは、場所を環境変数（`"$IRML_GO_ROOT"` など）で書いた次の形になる。実行するときは、その環境変数を設定しておく。

```
(cd "$IRML_GO_ROOT" && clang -S -emit-llvm -w src/runtime/cgo/gcc_aix_ppc64.c -o - -O0 -I"$IRML_GO_ROOT"/src/runtime/cgo ... -ffile-prefix-map="$IRML_GO_ROOT"=IRML_GO_ROOT ...) > tests/ll/clang/gcc_aix_ppc64-0e9b2a6afa.ll
```
コンパイルできなかった組み合わせは `tests/gen_tests/gen_failures.txt` に記録して飛ばす。

`ll/clang/` に入っている 1,791 個を使う場合は、この手順は要らない。

### 2. XML に変換する（`runconv.py`）

```
$ python3 tests/runconv.py clang direct
clang Counter({0: 1791})
direct Counter({0: 77, 1: 10, 2: 4})
```

引数に渡した `ll/` の下のフォルダ（`clang`、`direct`）の `.ll` を `--strict` 付きで変換し、`tests/xml/clang/`、`tests/xml/direct/` に書き出す。引数を省略すると `clang` だけを変換する。結果は `tests/conv_results.json` に残す。

表示の数字は終了コードごとの個数である。0 は `<unparsed>` が 1 つも出なかったことを示す。`direct` には、`<unparsed>` を出す入力（終了コード 1：`t_b15.ll`、`t_bad_words.ll`、`t_cconv.ll`、`t_global_inline_attr.ll`、`t_global_strattr.ll`、`t_gtrail.ll`、`t_header_bad.ll`、`t_inline_attrs.ll`、`t_unparsed_written.ll`）、初期化子の無いグローバル変数を報告する入力（終了コード 1：`t_no_initializer.ll`）と、エラーで中止する入力（終了コード 2：`t_bad_memory.ll`、`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`）が含まれる。終了コード 3（仕様書 14.5 節）になる入力は無い。上の結果が正しい結果である。

### 3. 往復テスト（`roundtrip.py`）

```
$ python3 tests/roundtrip.py tests/ll/clang/*.ll
Counter({'same': 1791})
$ python3 tests/roundtrip.py tests/ll/direct/*.ll
Counter({'same': 75, 'orig-invalid': 8, 'fwd-error': 4, 'differ': 4})
```

`.ll` を XML に変換し、`.ll` に戻したうえで、元の `.ll` と戻した `.ll` をそれぞれ `llvm-as` と `llvm-dis` に通して比べる。結果は `tests/rt_results.json` に残す。

| 結果 | 意味 |
|---|---|
| `same` | 一致した |
| `differ` | 一致しなかった（差分の先頭を表示する） |
| `orig-invalid` | 元の `.ll` が `llvm-as` を通らない |
| `back-invalid` | 戻した `.ll` が `llvm-as` を通らない |
| `fwd-error`、`rev-error` | 変換・逆変換がエラーになった |

`ll/direct/` には、`llvm-as` を通らない入力（LLVM 18.1 より後の構文や、報告を試すための意図的に誤った入力）と、エラーで中止する入力（`t_nonstruct.ll`、`t_target_bad.ll`、`t_typed_ptr.ll`、`t_bad_memory.ll`）が含まれる。これらは `orig-invalid` と `fwd-error` になるのが正しい結果である。また、`t_inline_attrs.ll`、`t_global_strattr.ll`、`t_global_inline_attr.ll` は、直接書かれた関数属性（仕様書 6.3 節、10.7 節、11 章）を `<unparsed>` として報告する入力で、`t_unparsed_written.ll` は `<unparsed>` に書き換え前のテキストが入ることを試す入力（仕様書 14.2 節）である。どれも報告した部分は逆変換で戻らないため、`differ` になるのが正しい結果である。

### 4. 検査する

```
$ python3 schema/validate.py schema/LLVM-IRML.xsd tests/xml/clang/*.xml tests/xml/direct/*.xml
$ python3 schema/check_sch.py schema/LLVM-IRML.sch tests/xml/clang/*.xml tests/xml/direct/*.xml
```

## 4. Clang の出力の 1,791 個の内訳と再現

作業環境の `ll/clang/` の 1,791 個は、次のソースから作った。すべて `gen.py` で作れる。

| ソース | 個数 | 必要なもの |
|---|---|---|
| `tests/gen_tests/src/` | 1,236 | Clang だけ |
| `tests/gen_tests/src2/` | 20 | Clang だけ |
| 必要なソフトウェアのソース（下表） | 535 | 下表のソフトウェア |

`.ll` には、ソースのパス（`ModuleID`、`source_filename`、`-g` を付けたものの `DIFile` など）が入る。`gen.py` は、リポジトリの中のソースを、リポジトリの一番上のフォルダからの相対パスで Clang に渡す（名前が `x_` で始まるものは、ソースのフォルダからの相対パス）。また、すべてのコマンドに `-fdebug-compilation-dir=.` と `-fcoverage-compilation-dir=.` を付け、デバッグ情報などに入る作業フォルダを `.` にする。このため、`.ll` と `.cmd` に入るリポジトリの中のパスは、すべて相対パスになる。

必要なソフトウェアのソースは、その場所（4 章の表）のフォルダに移って相対パスで渡す。さらに `-ffile-prefix-map` で、デバッグ情報などに入るその場所のパスを、環境変数の名前に置き換える（例：`IRML_PYTHON_INCLUDE/object.h`）。`.cmd` では、場所を環境変数で書く。このため、`.ll` にも `.cmd` にも、作った環境でのソフトウェアの場所は入らない。

システムのヘッダのパス（`/usr/include/...` など）と、Clang 自身のヘッダのパス（`/usr/lib/llvm-18/lib/clang/18/include/...` など）は、絶対パスのまま入る。

リポジトリを別の場所に写して 1,791 個を作り直したところ、`.ll` 16 個を除いて、`.ll` も `.cmd` も `ll/clang/` のものとバイト単位で一致した。一致しなかった 16 個は次の 2 種類で、同じ場所で同じコマンドを実行し直しても内容が変わる。

- `--target=systemz-ibm-zos` で作ったもの（4 個すべて）：コンパイルした時刻が `zos_translation_time` として入る。
- `-fsanitize=memory` で作ったもの（36 個のうち 12 個）：Clang が付ける一部のローカル変数の名前の番号が、実行のたびに変わることがある。

### 必要なソフトウェア

`gen.py` は、`src/`・`src2/` のほかに、次のソフトウェアのソースも `.ll` の元として使う。手元に無いものはエラーにせず飛ばすため、その分、生成される `.ll` は少なくなる。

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

### 名前が `x_` で始まる 24 個

次の 24 個は、ソースのフォルダで相対パスを渡してコンパイルする。そのため、`.ll` の `ModuleID` と `source_filename` は相対パスになる。`gen.py` の関数 `named_jobs` で作る。

| ファイル | 個数 | ソース | 主なオプション |
|---|---|---|---|
| `x_tmpl-*` | 6 | `src2/tmpl.cpp` | `-std=c++20` |
| `x_extra-*` | 6 | `src2/extra.c` | `-march=skylake-avx512` |
| `x_sve-*` | 6 | `src2/sve.c` | `--target=aarch64-linux-gnu -march=armv8-a+sve -ffreestanding` |
| `x_vgep-*` | 2 | `src2/vgep.c`（`gen_tests/` で実行） | `-march=skylake-avx512` |
| `x_ul_c_basic-*` | 2 | `src/c_basic.c` | `-Xclang -emit-llvm-uselists`（use list の順序を出力する） |
| `x_ul_cpp_feat-*` | 2 | `src/cpp_feat.cpp` | `-std=c++20 -Xclang -emit-llvm-uselists` |

これらは最初は `gen.py` を使わずに作り、そのコマンドは残っていなかった。後からコマンドを推定し、作り直したものが最初に作った 24 個とバイト単位で一致することを確かめてから、`gen.py` に加えた。最初のコマンドとまったく同じかどうかはわからない。今の `gen.py` は、上に記したとおり作業フォルダを `.` にするオプションを付けるため、`-g` を付けた 9 個は、`DIFile` の `directory` だけが最初に作ったものと異なる。

## 5. LLVM のテスト（`llvm/test`）による確認

LLVM 18.1.3 のソースの `llvm/test` にある `.ll` すべて（34,847 個）でも確かめる。`llvm/test` はリポジトリに含めていないため、LLVM 18.1.3 のソース（タグ `llvmorg-18.1.3`）を別に用意する。各ファイルはまるごと 1 つの入力として変換器に渡す。`; RUN:` の行は変換器にとってはただのコメントである。

### 5.1 元の `.ll` での確認（`run_suite.py`）

```
$ python3 tests/llvmtest/run_suite.py out/all --test-dir llvm-project-llvmorg-18.1.3/llvm/test
$ python3 tests/llvmtest/summarize.py out/all
$ python3 tests/llvmtest/check_schema.py out/all
```

`run_suite.py` は、ファイルごとに次を行い、結果を `out/all/results.jsonl` に 1 行ずつ追記する。変換した XML は `out/all/xml/` に残す。

1. `llvm-as` に通し、LLVM 18.1 の IR として正しいかを記録する（`as_ok`）
2. `llvmir2xml.py --strict` で変換し、終了コードを記録する（`fwd_rc`。仕様書 14.5 節）
3. 正しい IR で、終了コードが 0 か 1 のものは、`xml2llvmir.py` で `.ll` に戻し、元の `.ll` と戻した `.ll` をそれぞれ `llvm-as | llvm-dis` に通してから比べる（`rt`。`same`、`differ`、`back-invalid`、`rev-error`）

`llvm/test` には、人が書いた入力として、IR出力処理が出力しない書き方（直接書いた関数属性、古い書き方など。仕様書 14.6 節）や、わざと誤った IR が含まれる。そのため終了コード 1 や `differ` のファイルもあるが、終了コード 0 のファイルはすべて `same` になるのが正しい結果である。途中で止まっても、同じ引数で実行し直せば、`results.jsonl` にあるファイルを飛ばして続きから実行する。`--list` でファイルの一覧を渡すと、そのファイルだけを実行する。`--jobs` で並行して実行する数を指定する（既定は CPU の数）。

`summarize.py` は、ファイルの数、正しい IR の数、正しい IR と誤った IR それぞれの終了コードの内訳、往復テストの結果の内訳を表示する。`check_schema.py` は `out/all/xml/` の XML を XML Schema と Schematron で検査し、誤りのあったファイルを `out/all/xsd_bad.json` と `out/all/sch_bad.json` に書く。正しい IR から変換した XML の誤りは 0 件になるのが正しい結果である。

### 5.2 IR出力処理の形にそろえた `.ll` での確認（`mknorm.py`）

```
$ python3 tests/llvmtest/mknorm.py out/all --test-dir llvm-project-llvmorg-18.1.3/llvm/test --out out/norm-ll
$ python3 tests/llvmtest/run_suite.py out/norm --test-dir out/norm-ll
$ python3 tests/llvmtest/summarize.py out/norm
$ python3 tests/llvmtest/check_schema.py out/norm
```

`mknorm.py` は、5.1 節の実行で正しい IR だった `.ll`（33,784 個）を `llvm-as` と `llvm-dis` に通し、同じ相対パスで `out/norm-ll/` に書く。これは LLVM 18.1 の IR出力処理が出力する形の `.ll` である。IR出力処理は文を 1 行ずつ書くが、`switch` の行き先の一覧、`landingpad` の節、`invoke` と `callbr` の `to label` 以降は、続く行に分けて書く［18.1 ソース確認済み：`AsmWriter.cpp` の `printInstruction`］。変換器はこれらを 1 つの文につなぐ（仕様書 14.6 節）。この `.ll` では、すべてのファイルが終了コード 0 で `same` になるのが正しい結果である。

### 5.3 字句の間の空白の確認（`spacing.py`）

```
$ find out/norm-ll -name '*.ll' | shuf -n 1000 > list.txt
$ python3 tests/llvmtest/spacing.py list.txt
```

IR出力処理の形の `.ll` から、文字列とコメントの外で字句の間の空白を変えた `.ll` を作り、`llvm-as` が受け付けるものについて、元の `.ll` と同じ XML になるかを確かめる（仕様書 14.6 節）。空白の変え方は次の 3 通りである。

| `--mode` | 変え方 |
|---|---|
| `ins` | `, ( ) [ ] { } < > =` の両側に空白を入れる |
| `del` | `, ( ) [ ] { } < > =` の両側の空白を除く |
| `del2` | `del` に加えて、語と、その後に続く `% @ ! # "` の間の空白を除く（文字列の前の `c` は除く） |

`--mode` を省くと 3 通りすべてを試す。XML は、コメントとすべての空白を除いてから比べる。すべて `same` になるのが正しい結果である。

### 5.4 最後に実行した結果

| 対象 | 正しい IR | 終了コード 0（いずれも `same`） | 終了コード 1 | 終了コード 2 | XML の誤り（正しい IR） |
|---|---|---|---|---|---|
| 元の `.ll`（34,847 個） | 33,784 個 | 24,196 個 | 8,490 個 | 1,098 個 | 0 件 |
| IR出力処理の形にそろえた `.ll` | 33,784 個 | 33,784 個 | 0 個 | 0 個 | 0 件 |

元の `.ll` の終了コード 1 は、IR出力処理が出力しない書き方を `<unparsed>` で報告したもの、終了コード 2 は型付きポインタ（仕様書 7.3 節）など誤った入力として中止したものである。

表は、残余の検査（仕様書 14.3 節）を速くした変換器で、論理コアの数（2 つ）の並行処理で実行した結果であり、時間切れは 0 個である。速くする前の変換器では、`CodeGen/SystemZ/Large/branch-01.ll`（1.2 MB）の変換が、論理コアの数を超える 12 個の並行処理の中で 300 秒の制限を超えた。速くした後は 1 個で約 6 秒で終わる。速くする前と後とで、元の `.ll` とそろえた `.ll` のすべての `.ll` の終了コード、XML、エラー出力が一致することも確かめた。

字句の間の空白の確認（5.3 節）は、そろえた `.ll` から 700 個、tests の Clang の出力の `.ll` から 300 個を選び、3 通りの変え方で試した。3,000 個とも `same` である。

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
| 1,791 個の変換（`runconv.py clang`） | 約 3 分 50 秒 |
| 1,791 個の往復テスト（`roundtrip.py`） | 約 6 分 20 秒 |
| `llvm/test` の 34,847 個（`run_suite.py`） | 約 1 時間 15 分 |
| 33,784 個のそろえた `.ll`（`run_suite.py`） | 約 1 時間 15 分 |

tests のスクリプト（`gen.py`、`runconv.py`、`roundtrip.py`、`llvmtest/` のスクリプト）は、各 `.ll` を独立に処理し、既定で CPU の論理コアの数（Python の `os.cpu_count()`）と同じ数の処理を並行して実行する（`llvmtest/` のスクリプトは `--jobs` で変えられる）。上の時間は、`gen.py` は論理コアの数（2 つ）、`runconv.py` と `roundtrip.py` は 4 つ、`run_suite.py` は 3 つ（`--jobs 3`）の並行処理で測ったものである。`run_suite.py` の時間は、同じ処理をする作業環境のスクリプトで測ったものである。XML の検査の時間は [SCHEMA.md](SCHEMA.md) 6 章に記す。
