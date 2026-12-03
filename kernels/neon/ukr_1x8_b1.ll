; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @ukr_1x8_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, i64 %5, ptr %6, ptr %7, i64 %8, i64 %9, i64 %10, i64 %11, i64 %12, ptr %13, ptr %14, i64 %15, i64 %16, i64 %17, i64 %18, i64 %19, ptr %20, ptr %21, i64 %22, ptr %23, ptr %24, i64 %25, i64 %26, i64 %27, i64 %28, i64 %29, ptr %30, ptr %31) {
  %33 = sdiv i64 %2, 4
  %34 = mul i64 %33, 4
  br label %35

35:                                               ; preds = %40, %32
  %36 = phi i64 [ %100, %40 ], [ 0, %32 ]
  %37 = phi <4 x float> [ %98, %40 ], [ zeroinitializer, %32 ]
  %38 = phi <4 x float> [ %99, %40 ], [ zeroinitializer, %32 ]
  %39 = icmp slt i64 %36, %34
  br i1 %39, label %40, label %101

40:                                               ; preds = %35
  %41 = mul i64 %36, 8
  %42 = add i64 %41, 0
  %43 = getelementptr float, ptr %14, i64 %42
  %44 = load <4 x float>, ptr %43, align 4
  %45 = add i64 %41, 4
  %46 = getelementptr float, ptr %14, i64 %45
  %47 = load <4 x float>, ptr %46, align 4
  %48 = add nuw nsw i64 %36, 0
  %49 = getelementptr inbounds float, ptr %7, i64 %48
  %50 = load float, ptr %49, align 4
  %51 = insertelement <4 x float> poison, float %50, i32 0
  %52 = shufflevector <4 x float> %51, <4 x float> poison, <4 x i32> zeroinitializer
  %53 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %52, <4 x float> %44, <4 x float> %37)
  %54 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %52, <4 x float> %47, <4 x float> %38)
  %55 = add i64 %36, 1
  %56 = mul i64 %55, 8
  %57 = add i64 %56, 0
  %58 = getelementptr float, ptr %14, i64 %57
  %59 = load <4 x float>, ptr %58, align 4
  %60 = add i64 %56, 4
  %61 = getelementptr float, ptr %14, i64 %60
  %62 = load <4 x float>, ptr %61, align 4
  %63 = add nuw nsw i64 %55, 0
  %64 = getelementptr inbounds float, ptr %7, i64 %63
  %65 = load float, ptr %64, align 4
  %66 = insertelement <4 x float> poison, float %65, i32 0
  %67 = shufflevector <4 x float> %66, <4 x float> poison, <4 x i32> zeroinitializer
  %68 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %67, <4 x float> %59, <4 x float> %53)
  %69 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %67, <4 x float> %62, <4 x float> %54)
  %70 = add i64 %36, 2
  %71 = mul i64 %70, 8
  %72 = add i64 %71, 0
  %73 = getelementptr float, ptr %14, i64 %72
  %74 = load <4 x float>, ptr %73, align 4
  %75 = add i64 %71, 4
  %76 = getelementptr float, ptr %14, i64 %75
  %77 = load <4 x float>, ptr %76, align 4
  %78 = add nuw nsw i64 %70, 0
  %79 = getelementptr inbounds float, ptr %7, i64 %78
  %80 = load float, ptr %79, align 4
  %81 = insertelement <4 x float> poison, float %80, i32 0
  %82 = shufflevector <4 x float> %81, <4 x float> poison, <4 x i32> zeroinitializer
  %83 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %82, <4 x float> %74, <4 x float> %68)
  %84 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %82, <4 x float> %77, <4 x float> %69)
  %85 = add i64 %36, 3
  %86 = mul i64 %85, 8
  %87 = add i64 %86, 0
  %88 = getelementptr float, ptr %14, i64 %87
  %89 = load <4 x float>, ptr %88, align 4
  %90 = add i64 %86, 4
  %91 = getelementptr float, ptr %14, i64 %90
  %92 = load <4 x float>, ptr %91, align 4
  %93 = add nuw nsw i64 %85, 0
  %94 = getelementptr inbounds float, ptr %7, i64 %93
  %95 = load float, ptr %94, align 4
  %96 = insertelement <4 x float> poison, float %95, i32 0
  %97 = shufflevector <4 x float> %96, <4 x float> poison, <4 x i32> zeroinitializer
  %98 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %97, <4 x float> %89, <4 x float> %83)
  %99 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %97, <4 x float> %92, <4 x float> %84)
  %100 = add i64 %36, 4
  br label %35

101:                                              ; preds = %35
  br label %102

102:                                              ; preds = %107, %101
  %103 = phi i64 [ %122, %107 ], [ %34, %101 ]
  %104 = phi <4 x float> [ %120, %107 ], [ %37, %101 ]
  %105 = phi <4 x float> [ %121, %107 ], [ %38, %101 ]
  %106 = icmp slt i64 %103, %2
  br i1 %106, label %107, label %123

107:                                              ; preds = %102
  %108 = mul i64 %103, 8
  %109 = add i64 %108, 0
  %110 = getelementptr float, ptr %14, i64 %109
  %111 = load <4 x float>, ptr %110, align 4
  %112 = add i64 %108, 4
  %113 = getelementptr float, ptr %14, i64 %112
  %114 = load <4 x float>, ptr %113, align 4
  %115 = add nuw nsw i64 %103, 0
  %116 = getelementptr inbounds float, ptr %7, i64 %115
  %117 = load float, ptr %116, align 4
  %118 = insertelement <4 x float> poison, float %117, i32 0
  %119 = shufflevector <4 x float> %118, <4 x float> poison, <4 x i32> zeroinitializer
  %120 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %119, <4 x float> %111, <4 x float> %104)
  %121 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %119, <4 x float> %114, <4 x float> %105)
  %122 = add i64 %103, 1
  br label %102

123:                                              ; preds = %102
  %124 = load <4 x float>, ptr %24, align 4
  %125 = fadd <4 x float> %124, %104
  store <4 x float> %125, ptr %24, align 4
  %126 = getelementptr float, ptr %24, i32 4
  %127 = load <4 x float>, ptr %126, align 4
  %128 = fadd <4 x float> %127, %105
  store <4 x float> %128, ptr %126, align 4
  ret void
}

define void @_mlir_ciface_ukr_1x8_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, i64 %8, i64 %9, ptr %10, ptr %11) {
  %13 = load { ptr, ptr, i64 }, ptr %3, align 8
  %14 = extractvalue { ptr, ptr, i64 } %13, 0
  %15 = extractvalue { ptr, ptr, i64 } %13, 1
  %16 = extractvalue { ptr, ptr, i64 } %13, 2
  %17 = load { ptr, ptr, i64, [2 x i64], [2 x i64] }, ptr %4, align 8
  %18 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %17, 0
  %19 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %17, 1
  %20 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %17, 2
  %21 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %17, 3, 0
  %22 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %17, 3, 1
  %23 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %17, 4, 0
  %24 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %17, 4, 1
  %25 = load { ptr, ptr, i64, [2 x i64], [2 x i64] }, ptr %5, align 8
  %26 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, 0
  %27 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, 1
  %28 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, 2
  %29 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, 3, 0
  %30 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, 3, 1
  %31 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, 4, 0
  %32 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, 4, 1
  %33 = load { ptr, ptr, i64 }, ptr %6, align 8
  %34 = extractvalue { ptr, ptr, i64 } %33, 0
  %35 = extractvalue { ptr, ptr, i64 } %33, 1
  %36 = extractvalue { ptr, ptr, i64 } %33, 2
  %37 = load { ptr, ptr, i64, [1 x i64], [1 x i64] }, ptr %7, align 8
  %38 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %37, 0
  %39 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %37, 1
  %40 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %37, 2
  %41 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %37, 3, 0
  %42 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %37, 4, 0
  call void @ukr_1x8_b1(i64 %0, i64 %1, i64 %2, ptr %14, ptr %15, i64 %16, ptr %18, ptr %19, i64 %20, i64 %21, i64 %22, i64 %23, i64 %24, ptr %26, ptr %27, i64 %28, i64 %29, i64 %30, i64 %31, i64 %32, ptr %34, ptr %35, i64 %36, ptr %38, ptr %39, i64 %40, i64 %41, i64 %42, i64 %8, i64 %9, ptr %10, ptr %11)
  ret void
}

define void @ukr_1x8_b1_tile(ptr noalias %0, ptr noalias %1, ptr noalias %2, i64 %3) {
  %5 = sdiv i64 %3, 4
  %6 = mul i64 %5, 4
  br label %7

7:                                                ; preds = %12, %4
  %8 = phi i64 [ %72, %12 ], [ 0, %4 ]
  %9 = phi <4 x float> [ %70, %12 ], [ zeroinitializer, %4 ]
  %10 = phi <4 x float> [ %71, %12 ], [ zeroinitializer, %4 ]
  %11 = icmp slt i64 %8, %6
  br i1 %11, label %12, label %73

12:                                               ; preds = %7
  %13 = mul i64 %8, 8
  %14 = add i64 %13, 0
  %15 = getelementptr float, ptr %2, i64 %14
  %16 = load <4 x float>, ptr %15, align 4
  %17 = add i64 %13, 4
  %18 = getelementptr float, ptr %2, i64 %17
  %19 = load <4 x float>, ptr %18, align 4
  %20 = add nuw nsw i64 %8, 0
  %21 = getelementptr inbounds float, ptr %1, i64 %20
  %22 = load float, ptr %21, align 4
  %23 = insertelement <4 x float> poison, float %22, i32 0
  %24 = shufflevector <4 x float> %23, <4 x float> poison, <4 x i32> zeroinitializer
  %25 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %24, <4 x float> %16, <4 x float> %9)
  %26 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %24, <4 x float> %19, <4 x float> %10)
  %27 = add i64 %8, 1
  %28 = mul i64 %27, 8
  %29 = add i64 %28, 0
  %30 = getelementptr float, ptr %2, i64 %29
  %31 = load <4 x float>, ptr %30, align 4
  %32 = add i64 %28, 4
  %33 = getelementptr float, ptr %2, i64 %32
  %34 = load <4 x float>, ptr %33, align 4
  %35 = add nuw nsw i64 %27, 0
  %36 = getelementptr inbounds float, ptr %1, i64 %35
  %37 = load float, ptr %36, align 4
  %38 = insertelement <4 x float> poison, float %37, i32 0
  %39 = shufflevector <4 x float> %38, <4 x float> poison, <4 x i32> zeroinitializer
  %40 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %39, <4 x float> %31, <4 x float> %25)
  %41 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %39, <4 x float> %34, <4 x float> %26)
  %42 = add i64 %8, 2
  %43 = mul i64 %42, 8
  %44 = add i64 %43, 0
  %45 = getelementptr float, ptr %2, i64 %44
  %46 = load <4 x float>, ptr %45, align 4
  %47 = add i64 %43, 4
  %48 = getelementptr float, ptr %2, i64 %47
  %49 = load <4 x float>, ptr %48, align 4
  %50 = add nuw nsw i64 %42, 0
  %51 = getelementptr inbounds float, ptr %1, i64 %50
  %52 = load float, ptr %51, align 4
  %53 = insertelement <4 x float> poison, float %52, i32 0
  %54 = shufflevector <4 x float> %53, <4 x float> poison, <4 x i32> zeroinitializer
  %55 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %54, <4 x float> %46, <4 x float> %40)
  %56 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %54, <4 x float> %49, <4 x float> %41)
  %57 = add i64 %8, 3
  %58 = mul i64 %57, 8
  %59 = add i64 %58, 0
  %60 = getelementptr float, ptr %2, i64 %59
  %61 = load <4 x float>, ptr %60, align 4
  %62 = add i64 %58, 4
  %63 = getelementptr float, ptr %2, i64 %62
  %64 = load <4 x float>, ptr %63, align 4
  %65 = add nuw nsw i64 %57, 0
  %66 = getelementptr inbounds float, ptr %1, i64 %65
  %67 = load float, ptr %66, align 4
  %68 = insertelement <4 x float> poison, float %67, i32 0
  %69 = shufflevector <4 x float> %68, <4 x float> poison, <4 x i32> zeroinitializer
  %70 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %69, <4 x float> %61, <4 x float> %55)
  %71 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %69, <4 x float> %64, <4 x float> %56)
  %72 = add i64 %8, 4
  br label %7

73:                                               ; preds = %7
  br label %74

74:                                               ; preds = %79, %73
  %75 = phi i64 [ %94, %79 ], [ %6, %73 ]
  %76 = phi <4 x float> [ %92, %79 ], [ %9, %73 ]
  %77 = phi <4 x float> [ %93, %79 ], [ %10, %73 ]
  %78 = icmp slt i64 %75, %3
  br i1 %78, label %79, label %95

79:                                               ; preds = %74
  %80 = mul i64 %75, 8
  %81 = add i64 %80, 0
  %82 = getelementptr float, ptr %2, i64 %81
  %83 = load <4 x float>, ptr %82, align 4
  %84 = add i64 %80, 4
  %85 = getelementptr float, ptr %2, i64 %84
  %86 = load <4 x float>, ptr %85, align 4
  %87 = add nuw nsw i64 %75, 0
  %88 = getelementptr inbounds float, ptr %1, i64 %87
  %89 = load float, ptr %88, align 4
  %90 = insertelement <4 x float> poison, float %89, i32 0
  %91 = shufflevector <4 x float> %90, <4 x float> poison, <4 x i32> zeroinitializer
  %92 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %91, <4 x float> %83, <4 x float> %76)
  %93 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %91, <4 x float> %86, <4 x float> %77)
  %94 = add i64 %75, 1
  br label %74

95:                                               ; preds = %74
  %96 = load <4 x float>, ptr %0, align 4
  %97 = fadd <4 x float> %96, %76
  store <4 x float> %97, ptr %0, align 4
  %98 = getelementptr float, ptr %0, i32 4
  %99 = load <4 x float>, ptr %98, align 4
  %100 = fadd <4 x float> %99, %77
  store <4 x float> %100, ptr %98, align 4
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>)


!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
