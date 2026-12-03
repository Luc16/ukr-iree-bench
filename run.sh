#!/bin/bash
# Build and run the tile benchmark: ukr-mlir kernels (kernels/<isa>/*.ll) vs
# IREE's f32 mmt4d tile functions (third_party/iree), on this machine.
# Needs only clang (and python3 for the summary table).
#
#   ./run.sh                      # detect the ISA, benchmark, print a summary
#   ./run.sh -- --check-only      # correctness only
#   ./run.sh -- --k=256 --modes=hot --kernels=iree:8x8,ukr:8x8
#   ./run.sh -- --shapes=32x8960x1536   # whole mmt4d problems
#
# The CSV goes to results/<host>_<isa>.csv (or -o).

set -euo pipefail
ROOT=$(cd "$(dirname "$0")" && pwd)
cd "$ROOT"
source config.sh

ISA=""
CPU="native"
OUTPUT=""
CC=${CC:-clang}

usage() {
    cat >&2 <<EOF
Usage: $0 [options] [-- benchmark args]
Options:
  -I <isa>    neon | avx2 | avx512 (default: detected from the host)
  -c <cpu>    -mcpu (arm64) / -march (x86-64) value (default: native)
  -o <file>   CSV output (default: results/<host>_<isa>.csv)
  -h          Show help
Environment: CC (default: clang; must compile LLVM IR, so gcc will not do)
Benchmark args (after --):
  --k=64,256,1024        K values (default 64,256,1024)
  --modes=hot,warm,cold  hot: one tile in L1; warm: 8x8 tiles; cold: panels
                         out of cache (default: all three)
  --reps=15 --sample-ms=20 --arena-mb=256
  --kernels=impl:M0xN0,...   only these kernels, e.g. iree:8x8,ukr:8x8
  --shapes=MxNxK,...     whole mmt4d problems instead of the tile modes
  --check-only           correctness checks only
EOF
    exit 1
}

while getopts "I:c:o:h" opt; do
    case $opt in
        I) ISA=$OPTARG ;;
        c) CPU=$OPTARG ;;
        o) OUTPUT=$OPTARG ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))
BENCH_ARGS=("$@")

ISA=${ISA:-$(detect_isa)}
isa_config "$ISA"
command -v "$CC" >/dev/null || { echo "$CC not found; install clang or set CC" >&2; exit 1; }

BUILD="build/$ISA"
mkdir -p "$BUILD"
CFLAGS="-O3 $CPU_FLAG=$CPU -DNDEBUG"
INC="-Ithird_party/iree/src"
echo ">> ISA $ISA, $CC $CPU_FLAG=$CPU" >&2

# IREE's tile functions, straight from its C sources (no IREE build needed).
$CC $CFLAGS $IREE_CFLAGS $INC -c "third_party/iree/src/iree/builtins/ukernel/arch/$IREE_ARCH/$IREE_FILE" \
    -o "$BUILD/iree_tiles.o"

# ukr-mlir kernels: target-independent LLVM IR, compiled for this CPU.
OBJS=("$BUILD/iree_tiles.o")
IREE_X="" EXTRA_X=""
for SHAPE in $IREE_SHAPES; do IREE_X+="X(${SHAPE%x*}, ${SHAPE#*x}) "; done
for SHAPE in $EXTRA_SHAPES; do EXTRA_X+="X(${SHAPE%x*}, ${SHAPE#*x}) "; done
for SHAPE in $IREE_SHAPES $EXTRA_SHAPES; do
    for B in b0 b1; do
        LL="kernels/$ISA/ukr_${SHAPE}_$B.ll"
        [[ -f $LL ]] || { echo "$LL missing; regenerate with generator/gen_kernels.sh" >&2; exit 1; }
        $CC $CFLAGS -Wno-override-module -c "$LL" -o "$BUILD/ukr_${SHAPE}_$B.o"
        OBJS+=("$BUILD/ukr_${SHAPE}_$B.o")
    done
done

$CC $CFLAGS $INC $ISA_DEF -DIREE_SUFFIX=$IREE_SUFFIX \
    "-DIREE_SHAPES(X)=$IREE_X" "-DUKR_EXTRA_SHAPES(X)=$EXTRA_X" \
    bench/tile_bench.c "${OBJS[@]}" -lm -o "$BUILD/tile_bench"

OUTPUT=${OUTPUT:-results/$(hostname -s)_$ISA.csv}
mkdir -p "$(dirname "$OUTPUT")"
echo ">> Running $BUILD/tile_bench ${BENCH_ARGS[*]+${BENCH_ARGS[*]}}" >&2
"$BUILD/tile_bench" ${BENCH_ARGS[@]+"${BENCH_ARGS[@]}"} > "$OUTPUT"

if [[ " ${BENCH_ARGS[*]+${BENCH_ARGS[*]}} " == *" --check-only "* ]]; then
    rm -f "$OUTPUT"
    exit 0
fi
echo ">> CSV: $OUTPUT" >&2
if command -v python3 >/dev/null; then
    python3 bench/summarize.py "$OUTPUT"
else
    cat "$OUTPUT"
fi
