#!/usr/bin/env python3
"""Generate a corpus of .ll files from C/C++/ObjC/OpenCL sources with clang 18.1.3.

Each (source, configuration) pair that compiles is written to tests/ll/clang/.
Failures to compile are recorded in tests/gen_tests/gen_failures.txt and skipped.

Sources in this repository are passed to clang as paths relative to the
repository root (or to the folder a job runs in). Real-world sources outside
the repository are compiled in their root folder (see LOCATIONS) with a
relative path, and -ffile-prefix-map replaces the root folder in recorded
paths by the name of its environment variable (e.g. IRML_GO_ROOT/...). The
compilation directory recorded in debug info and coverage data is ".". So the
.ll files contain no path of the machine they were made on, except those of
the system headers and of Clang itself.

Sources: src_variants/ holds the base sources that jobs() compiles with many
options and targets; src_features/ holds small sources for single features
that named_jobs() compiles in their own folder.

Each .ll is named after its source and options (job_name): the source name,
then each option without its leading dashes and with characters other than
letters, digits, "." and "+" replaced by "-", joined by "_" (e.g.
c_basic_O2_fprofile-generate.ll). --target= gives only the target name;
-I, -ffile-prefix-map=, -Xclang and -mllvm are left out. A real-world source
is prefixed by its location name and its path joined by ".".

The command for each .ll is kept in <name>.ll.cmd; run it from the repository
root. Commands for real-world sources refer to the environment variables in
LOCATIONS, which must then be set.

So that the same .ll is written every time, each command is run with the
environment variable SOURCE_DATE_EPOCH set to EPOCH (the time Clang writes
into the IR for z/OS) and, where the `setarch` command can do it, with address
space layout randomization turned off (`setarch MACHINE -R`; the names of the
values that -fsanitize=memory adds depend on addresses). The .cmd files do not
show these two settings.
"""
import argparse
import glob
import platform
import re
import os
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))       # the repository root
OUT = os.path.join(os.path.dirname(HERE), "ll", "clang")
os.makedirs(OUT, exist_ok=True)

GEN = "tests/gen_tests"                             # relative to REPO
SRC = GEN + "/src_variants"
# Added to every command so that no absolute working directory is recorded.
COMMON = ["-fdebug-compilation-dir=.", "-fcoverage-compilation-dir=."]

# For the same .ll every time (see the module docstring).
EPOCH = "1767225600"                                # 2026-01-01T00:00:00Z
RUN_ENV = dict(os.environ, SOURCE_DATE_EPOCH=EPOCH)


def no_aslr():
    """The command prefix that turns address space layout randomization off,
    or [] where `setarch` is missing or is not allowed to do it."""
    prefix = ["setarch", platform.machine(), "-R"]
    if shutil.which("setarch") is None:
        return []
    try:
        ok = subprocess.run(prefix + ["true"], capture_output=True, timeout=30).returncode == 0
    except (OSError, subprocess.TimeoutExpired):
        ok = False
    return prefix if ok else []


NO_ASLR = no_aslr()

# The compilers (clang / clang++ of Clang 18.1.3). Each is taken from the
# command-line option, else from the environment variable, else from the default.
# (name, option, environment variable, default)
TOOLS = [
    ("clang", "--clang", "IRML_CLANG", "clang"),
    ("clang++", "--clangxx", "IRML_CLANGXX", "clang++"),
]
TOOL = {name: os.environ.get(env) or default for name, _, env, default in TOOLS}

# Where the real-world sources are looked up. Each is taken from the command-line
# option, else from the environment variable, else from the default below (the
# path on the machine the corpus was made on). Missing sources are skipped.
# (name, option, environment variable, default)
LOCATIONS = [
    ("mypyc", "--mypyc-dir", "IRML_MYPYC_DIR",
     "/root/.local/share/uv/tools/mypy/lib/python3.13/site-packages/mypyc/lib-rt"),
    ("python_include", "--python-include", "IRML_PYTHON_INCLUDE", "/usr/include/python3.13"),
    ("greenlet", "--greenlet-dir", "IRML_GREENLET_DIR",
     "/usr/local/lib/python3.13/dist-packages/greenlet"),
    ("go_root", "--go-root", "IRML_GO_ROOT", "/usr/local/go1.25.1"),
    ("ruby_root", "--ruby-root", "IRML_RUBY_ROOT", "/opt/ruby-3.3.6"),
]
LOC = {name: os.path.abspath(os.environ[env]) if os.environ.get(env) else default
       for name, _, env, default in LOCATIONS}
ENV = {name: env for name, _, env, _ in LOCATIONS}


def tok(name):
    """Placeholder for a location in sources and flags: @name@."""
    return "@" + name + "@"


def real(text):
    """Replace placeholders by the actual locations."""
    for name in LOC:
        text = text.replace(tok(name), LOC[name])
    return text


def shown(text):
    """Replace placeholders by references to the environment variables (for .cmd)."""
    for name in LOC:
        text = text.replace(tok(name), '"$' + ENV[name] + '"')
    return text


def prefix_maps(names):
    return ["-ffile-prefix-map=" + tok(n) + "=" + ENV[n] for n in names]

OPT = ["-O0", "-O1", "-O2", "-O3", "-Os", "-Oz"]
HOST_EXTRA = [
    [], ["-g"], ["-gdwarf-5", "-gcolumn-info"], ["-gline-tables-only"],
    ["-flto=thin"], ["-flto"], ["-fsanitize=address"], ["-fsanitize=undefined"],
    ["-fsanitize=thread"], ["-fsanitize=memory"], ["-fsanitize=hwaddress", "--target=aarch64-linux-gnu"],
    ["-fprofile-instr-generate", "-fcoverage-mapping"], ["-fstack-protector-all"],
    ["-fcf-protection=full"], ["-ffast-math"], ["-fPIC"], ["-fno-exceptions"],
    ["-fsanitize=cfi", "-flto", "-fvisibility=hidden", "-fno-sanitize-ignorelist"], ["-fsanitize=safe-stack"],
    ["-fsanitize=kcfi"], ["-fstack-clash-protection"], ["-mllvm", "-enable-matrix"],
    ["-fwhole-program-vtables", "-flto"], ["-fsplit-lto-unit", "-flto=thin"],
    ["-fsanitize-coverage=trace-pc-guard,trace-cmp"], ["-fxray-instrument"],
    ["-fpatchable-function-entry=4"], ["-fexperimental-strict-floating-point", "-ffp-model=strict"],
    ["-funique-internal-linkage-names"], ["-fprofile-generate"],
]
CROSS = [
    "aarch64-linux-gnu", "armv7a-linux-gnueabihf", "thumbv7m-none-eabi", "riscv64-linux-gnu",
    "riscv32-unknown-elf", "wasm32-unknown-unknown", "powerpc64le-linux-gnu", "powerpc-linux-gnu",
    "s390x-linux-gnu", "mips-linux-gnu", "mips64el-linux-gnuabi64", "i686-linux-gnu",
    "x86_64-pc-windows-msvc", "i686-pc-windows-msvc", "x86_64-w64-windows-gnu",
    "x86_64-apple-darwin", "arm64-apple-ios", "sparcv9-unknown-linux", "avr-unknown-unknown",
    "msp430-unknown-elf", "hexagon-unknown-elf", "loongarch64-linux-gnu", "amdgcn-amd-amdhsa",
    "nvptx64-nvidia-cuda", "bpfel", "systemz-ibm-zos", "ve-unknown-linux", "m68k-linux-gnu",
    "xcore", "lanai", "spir64", "aarch64_be-linux-gnu", "x86_64-unknown-uefi",
]


def jobs():
    j = []
    s = lambda n: SRC + "/" + n
    host_c = [s("c_basic.c"), s("fs_c.c"), s("omp.c")]
    host_cpp = [s("cpp_feat.cpp"), s("cpp_coro.cpp"), s("cuda_like.cpp")]
    for src in host_c:
        lang = ["-fopenmp"] if src.endswith("omp.c") else []
        for o in OPT:
            for ex in HOST_EXTRA:
                j.append(("clang", src, [o] + lang + ex))
    for src in host_cpp:
        std = ["-std=c++20"]
        for o in OPT:
            for ex in HOST_EXTRA:
                j.append(("clang++", src, [o] + std + ex))
    for t in CROSS:
        for o in ["-O0", "-O2"]:
            j.append(("clang", s("fs_c.c"), [o, "--target=" + t, "-ffreestanding"]))
            j.append(("clang", s("fs_c.c"), [o, "--target=" + t, "-ffreestanding", "-g"]))
    for t in ["x86_64-pc-windows-msvc", "i686-pc-windows-msvc", "aarch64-pc-windows-msvc",
              "x86_64-w64-windows-gnu", "x86_64-linux-gnu", "wasm32-unknown-unknown", "arm-linux-gnueabihf"]:
        for o in ["-O0", "-O2"]:
            extra = ["-fwasm-exceptions"] if t.startswith("wasm") else []
            j.append(("clang++", s("winex.cpp"), [o, "--target=" + t, "-fexceptions", "-fcxx-exceptions"] + extra))
            j.append(("clang++", s("winex.cpp"), [o, "--target=" + t, "-fexceptions", "-fcxx-exceptions", "-g"] + extra))
    for t in ["x86_64-pc-windows-msvc", "i686-pc-windows-msvc", "aarch64-pc-windows-msvc"]:
        for o in ["-O0", "-O2"]:
            j.append(("clang", s("seh.c"), [o, "--target=" + t, "-fms-extensions"]))
            j.append(("clang", s("seh.c"), [o, "--target=" + t, "-fms-extensions", "-fasync-exceptions"]))
    for t in ["spir64", "amdgcn-amd-amdhsa", "spir", "nvptx64-nvidia-cuda", "r600--"]:
        for o in ["-O0", "-O2"]:
            for std in ["-cl-std=CL1.2", "-cl-std=CL2.0", "-cl-std=CL3.0"]:
                j.append(("clang", s("ocl.cl"), [o, "--target=" + t, std, "-Xclang", "-finclude-default-header"]))
    for o in ["-O0", "-O2"]:
        j.append(("clang", s("blocks.c"), [o, "-fblocks"]))
        j.append(("clang", s("objc.m"), [o, "-fobjc-runtime=gnustep-2.0"]))
        j.append(("clang", s("objc.m"), [o, "--target=x86_64-apple-macosx", "-fobjc-arc"]))
        j.append(("clang", s("objc.m"), [o, "--target=arm64-apple-ios", "-g"]))
    # Real-world sources found at the locations in LOC. A job is
    # (cc, src, flags, None, root): src is relative to the location root, which
    # is the working folder; flags refer to locations by placeholders.
    def found(root, pattern, recursive=False):
        base = LOC[root]
        return [os.path.relpath(f, base) for f in
                sorted(glob.glob(os.path.join(base, pattern), recursive=recursive))]
    pyinc = ["-I" + tok("python_include")]
    rw = []
    for f in found("mypyc", "**/*.c", True):
        d = os.path.dirname(f)
        rw.append(("clang", f, "mypyc", pyinc + ["-I" + tok("mypyc"), "-I" + tok("mypyc") + ("/" + d if d else "")],
                   ["mypyc", "python_include"]))
    for f in found("greenlet", "*.cpp"):
        rw.append(("clang++", f, "greenlet", pyinc + ["-I" + tok("greenlet")], ["greenlet", "python_include"]))
    rb = tok("ruby_root")
    for f in found("ruby_root", "lib/ruby/gems/3.3.0/gems/rbs-3.4.0/ext/rbs_extension/*.c"):
        d = rb + "/" + os.path.dirname(f)
        rw.append(("clang", f, "ruby_root", ["-I" + rb + "/include/ruby-3.3.0", "-I" + rb + "/include/ruby-3.3.0/x86_64-linux",
                                             "-I" + d, "-I" + d + "/../../include"], ["ruby_root"]))
    go = tok("go_root")
    for f in found("go_root", "src/runtime/cgo/*.c") + found("go_root", "src/cmd/cgo/internal/test/*.c") + \
             found("go_root", "src/runtime/testdata/testprogcgo/*.c"):
        rw.append(("clang", f, "go_root", ["-I" + go + "/src/runtime/cgo", "-I" + go + "/" + os.path.dirname(f)], ["go_root"]))
    for cc, f, root, inc, maps in rw:
        for fl in (["-O0"], ["-O0", "-g"], ["-O2"], ["-O2", "-g"], ["-O2", "-flto=thin"]):
            j.append((cc, f, fl + inc + prefix_maps(maps), None, tok(root)))
    return j + named_jobs()


def named_jobs():
    """Files named x_*: compiled in a given directory with a relative source path,
    so ModuleID and source_filename are relative. Job: (cc, src, flags, name, cwd),
    where cwd is relative to the repository root."""
    j = []
    features = GEN + "/src_features"
    avx = ["-march=skylake-avx512"]
    sve = ["--target=aarch64-linux-gnu", "-march=armv8-a+sve", "-ffreestanding"]
    for o in ["-O0", "-O2", "-O3"]:
        for g in [[], ["-g"]]:
            sfx = o.removeprefix("-") + ("-g" if g else "")
            j.append(("clang++", "tmpl.cpp", [o] + g + ["-std=c++20"], f"x_tmpl-{sfx}", features))
            j.append(("clang", "extra.c", [o] + g + avx, f"x_extra-{sfx}", features))
            j.append(("clang", "sve.c", sve + [o] + g, f"x_sve-{sfx}", features))
    for o in ["-O2", "-O3"]:
        j.append(("clang", "src_features/vgep.c", [o] + avx, f"x_vgep-{o.removeprefix("-")}", GEN))
    ul = ["-Xclang", "-emit-llvm-uselists"]
    for o in ["-O0", "-O2"]:
        j.append(("clang", "c_basic.c", [o] + ul, f"x_ul_c_basic-{o.removeprefix("-")}", SRC))
        j.append(("clang++", "cpp_feat.cpp", [o, "-std=c++20"] + ul, f"x_ul_cpp_feat-{o.removeprefix("-")}", SRC))
    return j


# Flags that only pass the next flag on, or that do not change what is tested
# (include paths, path maps): left out of the file name.
NAME_SKIP_PREFIXES = ("-I", "-ffile-prefix-map=")
NAME_SKIP = {"-Xclang", "-mllvm"}


def flag_token(flag):
    """A flag as part of a file name: `-fsanitize=address` -> `fsanitize-address`,
    `--target=aarch64-linux-gnu` -> `aarch64-linux-gnu`, `-O2` -> `O2`."""
    if flag.startswith("--target="):
        flag = flag.removeprefix("--target=")
    # The leading `-` or `--` of the flag is not part of the name; a `-` left
    # at either end by the substitution (`-mllvm -x`) is dropped.
    flag = flag.removeprefix("--").removeprefix("-")
    return re.sub(r"[^A-Za-z0-9.+]+", "-", flag).removeprefix("-").removesuffix("-")


def job_name(src, flags, root=None):
    """The file name (without .ll) of a job: the source and its flags.

    A source in the repository is named by its file name
    (`c_basic_O2_g`); a source at a location outside it by the location
    and its path there (`go_root.src.runtime.cgo.gcc_linux_amd64_O0_g`).
    """
    base = os.path.splitext(src)[0] if root else os.path.splitext(os.path.basename(src))[0]
    if root:
        base = root.removeprefix("@").removesuffix("@") + "." + base.replace("/", ".")
    parts = [flag_token(f) for f in flags
             if f not in NAME_SKIP and not f.startswith(NAME_SKIP_PREFIXES)]
    return "_".join([base] + [p for p in parts if p])


def run(job):
    """Compile one job. The .cmd file records the command with clang / clang++
    as the compiler and environment variables for locations outside the repository."""
    cc, src, flags = job[:3]
    name, cwd = (job[3], job[4]) if len(job) > 3 else (None, ".")
    outside = cwd.startswith("@")          # a location outside the repository
    if name is None:
        name = job_name(src, flags, cwd if outside else None)
    out = os.path.join(OUT, name + ".ll")
    out_rel = os.path.relpath(out, REPO)
    if outside:
        wd = real(cwd)
        args = ["-S", "-emit-llvm", "-w", src, "-o", "-"] + flags + COMMON
        shown_cmd = f"(cd {shown(cwd)} && {cc} " + " ".join(shown(a) for a in args) + f") > {out_rel}"
    else:
        wd = os.path.normpath(os.path.join(REPO, cwd))
        args = ["-S", "-emit-llvm", "-w", src, "-o", os.path.relpath(out, wd)] + flags + COMMON
        shown_cmd = (f"cd {cwd} && " if cwd != "." else "") + " ".join([cc] + args)
    cmd = NO_ASLR + [TOOL[cc]] + [real(a) for a in args]
    try:
        if outside:
            with open(out, "w") as fh:
                p = subprocess.run(cmd, stdout=fh, stderr=subprocess.PIPE, text=True, timeout=300,
                                   cwd=wd, env=RUN_ENV)
        else:
            p = subprocess.run(cmd, capture_output=True, text=True, timeout=300, cwd=wd, env=RUN_ENV)
    except subprocess.TimeoutExpired:
        p = None
    if p is None or p.returncode != 0:
        if os.path.exists(out):
            os.unlink(out)
        why = "timeout" if p is None else (p.stderr.strip().splitlines()[-1:] if p.stderr else "")
        return (False, shown_cmd, why)
    with open(out + ".cmd", "w") as fh:
        fh.write(shown_cmd + "\n")
    return (True, shown_cmd, "")


if __name__ == "__main__":
    ap = argparse.ArgumentParser(
        description="Generate tests/ll/clang/ with Clang 18.1.3. Each setting below is "
                    "taken from the option, else from the environment variable, else "
                    "from the default.")
    for name, opt, env, default in TOOLS:
        ap.add_argument(opt, dest="tool:" + name, metavar="PATH",
                        help=f"{name} to use (environment variable {env}; default {default})")
    for name, opt, env, default in LOCATIONS:
        ap.add_argument(opt, dest=name, metavar="DIR",
                        help=f"(environment variable {env}; default {default})")
    args = vars(ap.parse_args())
    for name, *_ in TOOLS:
        if args["tool:" + name]:
            TOOL[name] = args["tool:" + name]
    for name, *_ in LOCATIONS:
        if args[name]:
            LOC[name] = os.path.abspath(args[name])
    js = jobs()
    with ThreadPoolExecutor(os.cpu_count() or 4) as ex:
        res = list(ex.map(run, js))
    ok = sum(1 for r in res if r[0])
    with open(os.path.join(HERE, "gen_failures.txt"), "w") as fh:
        for r in res:
            if not r[0]:
                fh.write(r[1] + "\n    " + str(r[2]) + "\n")
    print(f"{ok}/{len(js)} compiled")
