#!/bin/bash
# Build transform-opt (the ukr-mlir generator) against an LLVM/MLIR build.
# Only needed to regenerate the kernels in kernels/; running the benchmark
# does not need it.
#
#   generator/build.sh -l /path/to/llvm-project/build

set -euo pipefail
cd "$(dirname "$0")"

BUILD_TYPE="Release"
LLVM_BUILD=""

usage() {
    echo "Usage: $0 -l <llvm_build_dir> [-t Release|Debug|RelWithDebInfo]" >&2
    exit 1
}

while getopts "l:t:h" opt; do
    case $opt in
        l) LLVM_BUILD=$OPTARG ;;
        t) BUILD_TYPE=$OPTARG ;;
        *) usage ;;
    esac
done
[[ -n "$LLVM_BUILD" ]] || usage
LLVM_BUILD=$(cd "$LLVM_BUILD" && pwd)
if [[ ! -d "$LLVM_BUILD/lib/cmake/mlir" ]]; then
    echo "No MLIR CMake config in $LLVM_BUILD/lib/cmake/mlir (build LLVM with -DLLVM_ENABLE_PROJECTS=mlir)" >&2
    exit 1
fi

GEN=""
command -v ninja >/dev/null && GEN="-G Ninja"
cmake -S . -B build $GEN \
    -DCMAKE_BUILD_TYPE="$BUILD_TYPE" \
    -DMLIR_DIR="$LLVM_BUILD/lib/cmake/mlir" \
    -DLLVM_DIR="$LLVM_BUILD/lib/cmake/llvm"
cmake --build build --target transform-opt -j "$(getconf _NPROCESSORS_ONLN)"
echo ">> Built generator/build/bin/transform-opt"
