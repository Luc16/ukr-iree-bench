#!/bin/bash
# Regenerate the ukr-mlir kernels in kernels/<isa>/ from the generator.
# Needs generator/build/bin/transform-opt (generator/build.sh) and mlir-opt /
# mlir-translate from the same LLVM build.
#
#   generator/gen_kernels.sh -l /path/to/llvm-project/build [-I neon|avx2|avx512|all]
#
# For each shape M0xN0 of the ISA (config.sh) it writes
#   kernels/<isa>/ukr_<M0>x<N0>_b0.ll   beta = 0 (IREE: no ACCUMULATE flag)
#   kernels/<isa>/ukr_<M0>x<N0>_b1.ll   beta = 1 (IREE: ACCUMULATE)
# Each defines ukr_<M0>x<N0>_b{0,1}_tile(out, lhs, rhs, K): alpha = 1, no
# edge handling, bare-pointer entry (see ukernel_generator.py).
#
# The .ll is target independent except for the vector length; clang compiles it
# for the host in run.sh. A last step drops IR hints that older clang versions
# cannot parse (GEP nuw flags, attribute groups on intrinsic declarations);
# they only affect optimization, not what the code computes.

set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
source "$ROOT/config.sh"

LLVM_BUILD=""
ISAS="all"
KEEP=0

usage() {
    echo "Usage: $0 -l <llvm_build_dir> [-I neon|avx2|avx512|all] [-k]" >&2
    echo "  -k  keep the intermediate .mlir files (in generator/build/kernels)" >&2
    exit 1
}

while getopts "l:I:kh" opt; do
    case $opt in
        l) LLVM_BUILD=$OPTARG ;;
        I) ISAS=$OPTARG ;;
        k) KEEP=1 ;;
        *) usage ;;
    esac
done
[[ -n "$LLVM_BUILD" ]] || usage
[[ "$ISAS" == all ]] && ISAS="neon avx2 avx512"
LLVM_BIN="${LLVM_BUILD%%/}/bin"
TOPT="$ROOT/generator/build/bin/transform-opt"
[[ -x "$TOPT" ]] || { echo "$TOPT not found; run generator/build.sh first" >&2; exit 1; }

WORK="$ROOT/generator/build/kernels"
mkdir -p "$WORK"

# gen_one <isa-out-dir> <name> <mr> <nr> <beta>
gen_one () {
    local OUT=$1 NAME=$2 MR=$3 NR=$4 BETA=$5
    local D="$WORK/$NAME"
    python3 "$ROOT/generator/ukernel_generator.py" $MR $NR f32 ukr row f32 \
        --name=$NAME --alpha=one --beta=$BETA --edges=false --entry=bare > $D.mlir
    "$TOPT" -transform="$ROOT/generator/ukernel_transform.mlir" \
        --is-rvv=false --vec-len=$VEC_LEN $D.mlir > ${D}_transformed.mlir
    # Same pipeline as ukr-mlir's blis_ukernel_generator.sh, plus -inline so
    # the bare entry absorbs the kernel and its memref descriptors.
    "$LLVM_BIN/mlir-opt" \
        -inline \
        -canonicalize \
        -one-shot-bufferize="bufferize-function-boundaries" \
        -convert-linalg-to-loops \
        -lower-vector-multi-reduction \
        -convert-vector-to-scf \
        -convert-vector-to-llvm \
        -convert-scf-to-cf \
        -expand-strided-metadata \
        -cse \
        -loop-invariant-code-motion \
        -memref-expand \
        -normalize-memrefs \
        -lower-affine \
        -convert-math-to-llvm \
        -convert-arith-to-llvm \
        -convert-cf-to-llvm \
        -convert-ub-to-llvm \
        -finalize-memref-to-llvm \
        -convert-func-to-llvm \
        -reconcile-unrealized-casts \
        -canonicalize \
        ${D}_transformed.mlir > ${D}_lowered.mlir
    "$LLVM_BIN/mlir-translate" -mlir-to-llvmir ${D}_lowered.mlir |
        sed -E -e 's/getelementptr (inbounds )?nuw /getelementptr \1/' \
               -e '/^declare /s/ #[0-9]+$//' \
               -e '/^attributes #[0-9]+ = /d' > "$OUT/$NAME.ll"
    if [[ $KEEP == 0 ]]; then rm -f $D.mlir ${D}_transformed.mlir ${D}_lowered.mlir; fi
}

for ISA in $ISAS; do
    isa_config $ISA
    OUT="$ROOT/kernels/$ISA"
    mkdir -p "$OUT"
    rm -f "$OUT"/*.ll
    echo ">> $ISA (vec $VEC_LEN): $IREE_SHAPES $EXTRA_SHAPES" >&2
    for SHAPE in $IREE_SHAPES $EXTRA_SHAPES; do
        MR=${SHAPE%x*}; NR=${SHAPE#*x}
        gen_one "$OUT" ukr_${SHAPE}_b0 $MR $NR zero
        gen_one "$OUT" ukr_${SHAPE}_b1 $MR $NR one
    done
done
echo ">> Kernels written to kernels/" >&2
