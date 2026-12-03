# Per-ISA settings, sourced by run.sh and generator/gen_kernels.sh.
# This is the single list of kernel shapes: run.sh passes it to the harness
# (bench/tile_bench.c) as -D macros.
#
#   isa_config <neon|avx2|avx512>
#
# Sets:
#   VEC_LEN       vector length in bits (generator --vec-len)
#   IREE_ARCH     directory under third_party/iree/src/iree/builtins/ukernel/arch
#   IREE_FILE     IREE's f32 mmt4d tile file for this ISA
#   IREE_CFLAGS   extra clang flags for that file
#   IREE_SUFFIX   suffix of IREE's tile function names
#   IREE_SHAPES   IREE's f32 tiles (M0xN0); each also gets a ukr kernel
#   EXTRA_SHAPES  ukr-only tiles that IREE does not have
#   CPU_FLAG      -mcpu (arm64) or -march (x86-64)
#   ISA_DEF       harness define for the ISA

isa_config () {
    case "$1" in
        neon)
            VEC_LEN=128
            IREE_ARCH=arm_64; IREE_FILE=mmt4d_arm_64_base.c; IREE_CFLAGS=""
            IREE_SUFFIX=arm_64
            IREE_SHAPES="1x8 2x8 4x8 8x8"; EXTRA_SHAPES="8x12"
            CPU_FLAG=-mcpu; ISA_DEF=-DUKR_ISA_NEON ;;
        avx2)
            VEC_LEN=256
            IREE_ARCH=x86_64; IREE_FILE=mmt4d_x86_64_avx2_fma.c; IREE_CFLAGS="-mavx2 -mfma -mf16c"
            IREE_SUFFIX=x86_64_avx2_fma
            IREE_SHAPES="1x8 2x8 4x8 8x8"; EXTRA_SHAPES="6x16"
            CPU_FLAG=-march; ISA_DEF=-DUKR_ISA_AVX2 ;;
        avx512)
            VEC_LEN=512
            IREE_ARCH=x86_64; IREE_FILE=mmt4d_x86_64_avx512_base.c
            IREE_CFLAGS="-mavx512f -mavx512bw -mavx512dq -mavx512vl -mavx512cd -mfma"
            IREE_SUFFIX=x86_64_avx512_base
            IREE_SHAPES="1x16 2x16 4x16 8x16 16x16"; EXTRA_SHAPES="12x32 14x32"
            CPU_FLAG=-march; ISA_DEF=-DUKR_ISA_AVX512 ;;
        *)
            echo "Unknown ISA: $1 (neon | avx2 | avx512)" >&2
            return 1 ;;
    esac
}

# Host ISA: neon on arm64; on x86-64, avx512 if the CPU has AVX-512F, else avx2.
detect_isa () {
    case "$(uname -m)" in
        arm64|aarch64) echo neon ;;
        x86_64|amd64)
            if grep -qw avx512f /proc/cpuinfo 2>/dev/null ||
               sysctl -n machdep.cpu.leaf7_features 2>/dev/null | grep -qw AVX512F; then
                echo avx512
            else
                echo avx2
            fi ;;
        *) echo "Unsupported host $(uname -m)" >&2; return 1 ;;
    esac
}
