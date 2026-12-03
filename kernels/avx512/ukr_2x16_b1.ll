; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @ukr_2x16_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, i64 %5, ptr %6, ptr %7, i64 %8, i64 %9, i64 %10, i64 %11, i64 %12, ptr %13, ptr %14, i64 %15, i64 %16, i64 %17, i64 %18, i64 %19, ptr %20, ptr %21, i64 %22, ptr %23, ptr %24, i64 %25, i64 %26, i64 %27, i64 %28, i64 %29, ptr %30, ptr %31) {
  %33 = sdiv i64 %2, 4
  %34 = mul i64 %33, 4
  br label %35

35:                                               ; preds = %40, %32
  %36 = phi i64 [ %116, %40 ], [ 0, %32 ]
  %37 = phi <16 x float> [ %108, %40 ], [ zeroinitializer, %32 ]
  %38 = phi <16 x float> [ %115, %40 ], [ zeroinitializer, %32 ]
  %39 = icmp slt i64 %36, %34
  br i1 %39, label %40, label %117

40:                                               ; preds = %35
  %41 = mul i64 %36, 16
  %42 = add i64 %41, 0
  %43 = getelementptr float, ptr %14, i64 %42
  %44 = load <16 x float>, ptr %43, align 4
  %45 = mul nuw nsw i64 %36, 2
  %46 = add nuw nsw i64 %45, 0
  %47 = getelementptr inbounds float, ptr %7, i64 %46
  %48 = load float, ptr %47, align 4
  %49 = insertelement <16 x float> poison, float %48, i32 0
  %50 = shufflevector <16 x float> %49, <16 x float> poison, <16 x i32> zeroinitializer
  %51 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %50, <16 x float> %44, <16 x float> %37)
  %52 = mul nuw nsw i64 %36, 2
  %53 = add nuw nsw i64 %52, 1
  %54 = getelementptr inbounds float, ptr %7, i64 %53
  %55 = load float, ptr %54, align 4
  %56 = insertelement <16 x float> poison, float %55, i32 0
  %57 = shufflevector <16 x float> %56, <16 x float> poison, <16 x i32> zeroinitializer
  %58 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %57, <16 x float> %44, <16 x float> %38)
  %59 = add i64 %36, 1
  %60 = mul i64 %59, 16
  %61 = add i64 %60, 0
  %62 = getelementptr float, ptr %14, i64 %61
  %63 = load <16 x float>, ptr %62, align 4
  %64 = mul nuw nsw i64 %59, 2
  %65 = add nuw nsw i64 %64, 0
  %66 = getelementptr inbounds float, ptr %7, i64 %65
  %67 = load float, ptr %66, align 4
  %68 = insertelement <16 x float> poison, float %67, i32 0
  %69 = shufflevector <16 x float> %68, <16 x float> poison, <16 x i32> zeroinitializer
  %70 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %69, <16 x float> %63, <16 x float> %51)
  %71 = mul nuw nsw i64 %59, 2
  %72 = add nuw nsw i64 %71, 1
  %73 = getelementptr inbounds float, ptr %7, i64 %72
  %74 = load float, ptr %73, align 4
  %75 = insertelement <16 x float> poison, float %74, i32 0
  %76 = shufflevector <16 x float> %75, <16 x float> poison, <16 x i32> zeroinitializer
  %77 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %76, <16 x float> %63, <16 x float> %58)
  %78 = add i64 %36, 2
  %79 = mul i64 %78, 16
  %80 = add i64 %79, 0
  %81 = getelementptr float, ptr %14, i64 %80
  %82 = load <16 x float>, ptr %81, align 4
  %83 = mul nuw nsw i64 %78, 2
  %84 = add nuw nsw i64 %83, 0
  %85 = getelementptr inbounds float, ptr %7, i64 %84
  %86 = load float, ptr %85, align 4
  %87 = insertelement <16 x float> poison, float %86, i32 0
  %88 = shufflevector <16 x float> %87, <16 x float> poison, <16 x i32> zeroinitializer
  %89 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %88, <16 x float> %82, <16 x float> %70)
  %90 = mul nuw nsw i64 %78, 2
  %91 = add nuw nsw i64 %90, 1
  %92 = getelementptr inbounds float, ptr %7, i64 %91
  %93 = load float, ptr %92, align 4
  %94 = insertelement <16 x float> poison, float %93, i32 0
  %95 = shufflevector <16 x float> %94, <16 x float> poison, <16 x i32> zeroinitializer
  %96 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %95, <16 x float> %82, <16 x float> %77)
  %97 = add i64 %36, 3
  %98 = mul i64 %97, 16
  %99 = add i64 %98, 0
  %100 = getelementptr float, ptr %14, i64 %99
  %101 = load <16 x float>, ptr %100, align 4
  %102 = mul nuw nsw i64 %97, 2
  %103 = add nuw nsw i64 %102, 0
  %104 = getelementptr inbounds float, ptr %7, i64 %103
  %105 = load float, ptr %104, align 4
  %106 = insertelement <16 x float> poison, float %105, i32 0
  %107 = shufflevector <16 x float> %106, <16 x float> poison, <16 x i32> zeroinitializer
  %108 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %107, <16 x float> %101, <16 x float> %89)
  %109 = mul nuw nsw i64 %97, 2
  %110 = add nuw nsw i64 %109, 1
  %111 = getelementptr inbounds float, ptr %7, i64 %110
  %112 = load float, ptr %111, align 4
  %113 = insertelement <16 x float> poison, float %112, i32 0
  %114 = shufflevector <16 x float> %113, <16 x float> poison, <16 x i32> zeroinitializer
  %115 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %114, <16 x float> %101, <16 x float> %96)
  %116 = add i64 %36, 4
  br label %35

117:                                              ; preds = %35
  br label %118

118:                                              ; preds = %123, %117
  %119 = phi i64 [ %142, %123 ], [ %34, %117 ]
  %120 = phi <16 x float> [ %134, %123 ], [ %37, %117 ]
  %121 = phi <16 x float> [ %141, %123 ], [ %38, %117 ]
  %122 = icmp slt i64 %119, %2
  br i1 %122, label %123, label %143

123:                                              ; preds = %118
  %124 = mul i64 %119, 16
  %125 = add i64 %124, 0
  %126 = getelementptr float, ptr %14, i64 %125
  %127 = load <16 x float>, ptr %126, align 4
  %128 = mul nuw nsw i64 %119, 2
  %129 = add nuw nsw i64 %128, 0
  %130 = getelementptr inbounds float, ptr %7, i64 %129
  %131 = load float, ptr %130, align 4
  %132 = insertelement <16 x float> poison, float %131, i32 0
  %133 = shufflevector <16 x float> %132, <16 x float> poison, <16 x i32> zeroinitializer
  %134 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %133, <16 x float> %127, <16 x float> %120)
  %135 = mul nuw nsw i64 %119, 2
  %136 = add nuw nsw i64 %135, 1
  %137 = getelementptr inbounds float, ptr %7, i64 %136
  %138 = load float, ptr %137, align 4
  %139 = insertelement <16 x float> poison, float %138, i32 0
  %140 = shufflevector <16 x float> %139, <16 x float> poison, <16 x i32> zeroinitializer
  %141 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %140, <16 x float> %127, <16 x float> %121)
  %142 = add i64 %119, 1
  br label %118

143:                                              ; preds = %118
  %144 = load <16 x float>, ptr %24, align 4
  %145 = fadd <16 x float> %144, %120
  store <16 x float> %145, ptr %24, align 4
  %146 = getelementptr float, ptr %24, i64 %28
  %147 = load <16 x float>, ptr %146, align 4
  %148 = fadd <16 x float> %147, %121
  store <16 x float> %148, ptr %146, align 4
  ret void
}

define void @_mlir_ciface_ukr_2x16_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, i64 %8, i64 %9, ptr %10, ptr %11) {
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
  call void @ukr_2x16_b1(i64 %0, i64 %1, i64 %2, ptr %14, ptr %15, i64 %16, ptr %18, ptr %19, i64 %20, i64 %21, i64 %22, i64 %23, i64 %24, ptr %26, ptr %27, i64 %28, i64 %29, i64 %30, i64 %31, i64 %32, ptr %34, ptr %35, i64 %36, ptr %38, ptr %39, i64 %40, i64 %41, i64 %42, i64 %8, i64 %9, ptr %10, ptr %11)
  ret void
}

define void @ukr_2x16_b1_tile(ptr noalias %0, ptr noalias %1, ptr noalias %2, i64 %3) {
  %5 = sdiv i64 %3, 4
  %6 = mul i64 %5, 4
  br label %7

7:                                                ; preds = %12, %4
  %8 = phi i64 [ %88, %12 ], [ 0, %4 ]
  %9 = phi <16 x float> [ %80, %12 ], [ zeroinitializer, %4 ]
  %10 = phi <16 x float> [ %87, %12 ], [ zeroinitializer, %4 ]
  %11 = icmp slt i64 %8, %6
  br i1 %11, label %12, label %89

12:                                               ; preds = %7
  %13 = mul i64 %8, 16
  %14 = add i64 %13, 0
  %15 = getelementptr float, ptr %2, i64 %14
  %16 = load <16 x float>, ptr %15, align 4
  %17 = mul nuw nsw i64 %8, 2
  %18 = add nuw nsw i64 %17, 0
  %19 = getelementptr inbounds float, ptr %1, i64 %18
  %20 = load float, ptr %19, align 4
  %21 = insertelement <16 x float> poison, float %20, i32 0
  %22 = shufflevector <16 x float> %21, <16 x float> poison, <16 x i32> zeroinitializer
  %23 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %22, <16 x float> %16, <16 x float> %9)
  %24 = mul nuw nsw i64 %8, 2
  %25 = add nuw nsw i64 %24, 1
  %26 = getelementptr inbounds float, ptr %1, i64 %25
  %27 = load float, ptr %26, align 4
  %28 = insertelement <16 x float> poison, float %27, i32 0
  %29 = shufflevector <16 x float> %28, <16 x float> poison, <16 x i32> zeroinitializer
  %30 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %29, <16 x float> %16, <16 x float> %10)
  %31 = add i64 %8, 1
  %32 = mul i64 %31, 16
  %33 = add i64 %32, 0
  %34 = getelementptr float, ptr %2, i64 %33
  %35 = load <16 x float>, ptr %34, align 4
  %36 = mul nuw nsw i64 %31, 2
  %37 = add nuw nsw i64 %36, 0
  %38 = getelementptr inbounds float, ptr %1, i64 %37
  %39 = load float, ptr %38, align 4
  %40 = insertelement <16 x float> poison, float %39, i32 0
  %41 = shufflevector <16 x float> %40, <16 x float> poison, <16 x i32> zeroinitializer
  %42 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %41, <16 x float> %35, <16 x float> %23)
  %43 = mul nuw nsw i64 %31, 2
  %44 = add nuw nsw i64 %43, 1
  %45 = getelementptr inbounds float, ptr %1, i64 %44
  %46 = load float, ptr %45, align 4
  %47 = insertelement <16 x float> poison, float %46, i32 0
  %48 = shufflevector <16 x float> %47, <16 x float> poison, <16 x i32> zeroinitializer
  %49 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %48, <16 x float> %35, <16 x float> %30)
  %50 = add i64 %8, 2
  %51 = mul i64 %50, 16
  %52 = add i64 %51, 0
  %53 = getelementptr float, ptr %2, i64 %52
  %54 = load <16 x float>, ptr %53, align 4
  %55 = mul nuw nsw i64 %50, 2
  %56 = add nuw nsw i64 %55, 0
  %57 = getelementptr inbounds float, ptr %1, i64 %56
  %58 = load float, ptr %57, align 4
  %59 = insertelement <16 x float> poison, float %58, i32 0
  %60 = shufflevector <16 x float> %59, <16 x float> poison, <16 x i32> zeroinitializer
  %61 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %60, <16 x float> %54, <16 x float> %42)
  %62 = mul nuw nsw i64 %50, 2
  %63 = add nuw nsw i64 %62, 1
  %64 = getelementptr inbounds float, ptr %1, i64 %63
  %65 = load float, ptr %64, align 4
  %66 = insertelement <16 x float> poison, float %65, i32 0
  %67 = shufflevector <16 x float> %66, <16 x float> poison, <16 x i32> zeroinitializer
  %68 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %67, <16 x float> %54, <16 x float> %49)
  %69 = add i64 %8, 3
  %70 = mul i64 %69, 16
  %71 = add i64 %70, 0
  %72 = getelementptr float, ptr %2, i64 %71
  %73 = load <16 x float>, ptr %72, align 4
  %74 = mul nuw nsw i64 %69, 2
  %75 = add nuw nsw i64 %74, 0
  %76 = getelementptr inbounds float, ptr %1, i64 %75
  %77 = load float, ptr %76, align 4
  %78 = insertelement <16 x float> poison, float %77, i32 0
  %79 = shufflevector <16 x float> %78, <16 x float> poison, <16 x i32> zeroinitializer
  %80 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %79, <16 x float> %73, <16 x float> %61)
  %81 = mul nuw nsw i64 %69, 2
  %82 = add nuw nsw i64 %81, 1
  %83 = getelementptr inbounds float, ptr %1, i64 %82
  %84 = load float, ptr %83, align 4
  %85 = insertelement <16 x float> poison, float %84, i32 0
  %86 = shufflevector <16 x float> %85, <16 x float> poison, <16 x i32> zeroinitializer
  %87 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %86, <16 x float> %73, <16 x float> %68)
  %88 = add i64 %8, 4
  br label %7

89:                                               ; preds = %7
  br label %90

90:                                               ; preds = %95, %89
  %91 = phi i64 [ %114, %95 ], [ %6, %89 ]
  %92 = phi <16 x float> [ %106, %95 ], [ %9, %89 ]
  %93 = phi <16 x float> [ %113, %95 ], [ %10, %89 ]
  %94 = icmp slt i64 %91, %3
  br i1 %94, label %95, label %115

95:                                               ; preds = %90
  %96 = mul i64 %91, 16
  %97 = add i64 %96, 0
  %98 = getelementptr float, ptr %2, i64 %97
  %99 = load <16 x float>, ptr %98, align 4
  %100 = mul nuw nsw i64 %91, 2
  %101 = add nuw nsw i64 %100, 0
  %102 = getelementptr inbounds float, ptr %1, i64 %101
  %103 = load float, ptr %102, align 4
  %104 = insertelement <16 x float> poison, float %103, i32 0
  %105 = shufflevector <16 x float> %104, <16 x float> poison, <16 x i32> zeroinitializer
  %106 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %105, <16 x float> %99, <16 x float> %92)
  %107 = mul nuw nsw i64 %91, 2
  %108 = add nuw nsw i64 %107, 1
  %109 = getelementptr inbounds float, ptr %1, i64 %108
  %110 = load float, ptr %109, align 4
  %111 = insertelement <16 x float> poison, float %110, i32 0
  %112 = shufflevector <16 x float> %111, <16 x float> poison, <16 x i32> zeroinitializer
  %113 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %112, <16 x float> %99, <16 x float> %93)
  %114 = add i64 %91, 1
  br label %90

115:                                              ; preds = %90
  %116 = load <16 x float>, ptr %0, align 4
  %117 = fadd <16 x float> %116, %92
  store <16 x float> %117, ptr %0, align 4
  %118 = getelementptr float, ptr %0, i32 16
  %119 = load <16 x float>, ptr %118, align 4
  %120 = fadd <16 x float> %119, %93
  store <16 x float> %120, ptr %118, align 4
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.fmuladd.v16f32(<16 x float>, <16 x float>, <16 x float>)


!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
