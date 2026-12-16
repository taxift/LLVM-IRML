#!/bin/sh
# Build irdump with the LLVM 18.1 development files (llvm-18-dev on Ubuntu).
# The llvm-config to use is taken from IRML_LLVM_CONFIG (default llvm-config-18).
set -e
cd "$(dirname "$0")"
CFG="${IRML_LLVM_CONFIG:-llvm-config-18}"
${CXX:-c++} -O1 irdump.cpp -o irdump $("$CFG" --cxxflags) $("$CFG" --ldflags) $("$CFG" --libs core irreader support)
