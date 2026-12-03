; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @ukr_1x16_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, i64 %5, ptr %6, ptr %7, i64 %8, i64 %9, i64 %10, i64 %11, i64 %12, ptr %13, ptr %14, i64 %15, i64 %16, i64 %17, i64 %18, i64 %19, ptr %20, ptr %21, i64 %22, ptr %23, ptr %24, i64 %25, i64 %26, i64 %27, i64 %28, i64 %29, ptr %30, ptr %31) {
  %33 = sdiv i64 %2, 4
  %34 = mul i64 %33, 4
  br label %35

35:                                               ; preds = %39, %32
  %36 = phi i64 [ %83, %39 ], [ 0, %32 ]
  %37 = phi <16 x float> [ %82, %39 ], [ zeroinitializer, %32 ]
  %38 = icmp slt i64 %36, %34
  br i1 %38, label %39, label %84

39:                                               ; preds = %35
  %40 = mul i64 %36, 16
  %41 = add i64 %40, 0
  %42 = getelementptr float, ptr %14, i64 %41
  %43 = load <16 x float>, ptr %42, align 4
  %44 = add nuw nsw i64 %36, 0
  %45 = getelementptr inbounds float, ptr %7, i64 %44
  %46 = load float, ptr %45, align 4
  %47 = insertelement <16 x float> poison, float %46, i32 0
  %48 = shufflevector <16 x float> %47, <16 x float> poison, <16 x i32> zeroinitializer
  %49 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %48, <16 x float> %43, <16 x float> %37)
  %50 = add i64 %36, 1
  %51 = mul i64 %50, 16
  %52 = add i64 %51, 0
  %53 = getelementptr float, ptr %14, i64 %52
  %54 = load <16 x float>, ptr %53, align 4
  %55 = add nuw nsw i64 %50, 0
  %56 = getelementptr inbounds float, ptr %7, i64 %55
  %57 = load float, ptr %56, align 4
  %58 = insertelement <16 x float> poison, float %57, i32 0
  %59 = shufflevector <16 x float> %58, <16 x float> poison, <16 x i32> zeroinitializer
  %60 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %59, <16 x float> %54, <16 x float> %49)
  %61 = add i64 %36, 2
  %62 = mul i64 %61, 16
  %63 = add i64 %62, 0
  %64 = getelementptr float, ptr %14, i64 %63
  %65 = load <16 x float>, ptr %64, align 4
  %66 = add nuw nsw i64 %61, 0
  %67 = getelementptr inbounds float, ptr %7, i64 %66
  %68 = load float, ptr %67, align 4
  %69 = insertelement <16 x float> poison, float %68, i32 0
  %70 = shufflevector <16 x float> %69, <16 x float> poison, <16 x i32> zeroinitializer
  %71 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %70, <16 x float> %65, <16 x float> %60)
  %72 = add i64 %36, 3
  %73 = mul i64 %72, 16
  %74 = add i64 %73, 0
  %75 = getelementptr float, ptr %14, i64 %74
  %76 = load <16 x float>, ptr %75, align 4
  %77 = add nuw nsw i64 %72, 0
  %78 = getelementptr inbounds float, ptr %7, i64 %77
  %79 = load float, ptr %78, align 4
  %80 = insertelement <16 x float> poison, float %79, i32 0
  %81 = shufflevector <16 x float> %80, <16 x float> poison, <16 x i32> zeroinitializer
  %82 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %81, <16 x float> %76, <16 x float> %71)
  %83 = add i64 %36, 4
  br label %35

84:                                               ; preds = %35
  br label %85

85:                                               ; preds = %89, %84
  %86 = phi i64 [ %100, %89 ], [ %34, %84 ]
  %87 = phi <16 x float> [ %99, %89 ], [ %37, %84 ]
  %88 = icmp slt i64 %86, %2
  br i1 %88, label %89, label %101

89:                                               ; preds = %85
  %90 = mul i64 %86, 16
  %91 = add i64 %90, 0
  %92 = getelementptr float, ptr %14, i64 %91
  %93 = load <16 x float>, ptr %92, align 4
  %94 = add nuw nsw i64 %86, 0
  %95 = getelementptr inbounds float, ptr %7, i64 %94
  %96 = load float, ptr %95, align 4
  %97 = insertelement <16 x float> poison, float %96, i32 0
  %98 = shufflevector <16 x float> %97, <16 x float> poison, <16 x i32> zeroinitializer
  %99 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %98, <16 x float> %93, <16 x float> %87)
  %100 = add i64 %86, 1
  br label %85

101:                                              ; preds = %85
  %102 = load <16 x float>, ptr %24, align 4
  %103 = fadd <16 x float> %102, %87
  store <16 x float> %103, ptr %24, align 4
  ret void
}

define void @_mlir_ciface_ukr_1x16_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, i64 %8, i64 %9, ptr %10, ptr %11) {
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
  call void @ukr_1x16_b1(i64 %0, i64 %1, i64 %2, ptr %14, ptr %15, i64 %16, ptr %18, ptr %19, i64 %20, i64 %21, i64 %22, i64 %23, i64 %24, ptr %26, ptr %27, i64 %28, i64 %29, i64 %30, i64 %31, i64 %32, ptr %34, ptr %35, i64 %36, ptr %38, ptr %39, i64 %40, i64 %41, i64 %42, i64 %8, i64 %9, ptr %10, ptr %11)
  ret void
}

define void @ukr_1x16_b1_tile(ptr noalias %0, ptr noalias %1, ptr noalias %2, i64 %3) {
  %5 = sdiv i64 %3, 4
  %6 = mul i64 %5, 4
  br label %7

7:                                                ; preds = %11, %4
  %8 = phi i64 [ %55, %11 ], [ 0, %4 ]
  %9 = phi <16 x float> [ %54, %11 ], [ zeroinitializer, %4 ]
  %10 = icmp slt i64 %8, %6
  br i1 %10, label %11, label %56

11:                                               ; preds = %7
  %12 = mul i64 %8, 16
  %13 = add i64 %12, 0
  %14 = getelementptr float, ptr %2, i64 %13
  %15 = load <16 x float>, ptr %14, align 4
  %16 = add nuw nsw i64 %8, 0
  %17 = getelementptr inbounds float, ptr %1, i64 %16
  %18 = load float, ptr %17, align 4
  %19 = insertelement <16 x float> poison, float %18, i32 0
  %20 = shufflevector <16 x float> %19, <16 x float> poison, <16 x i32> zeroinitializer
  %21 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %20, <16 x float> %15, <16 x float> %9)
  %22 = add i64 %8, 1
  %23 = mul i64 %22, 16
  %24 = add i64 %23, 0
  %25 = getelementptr float, ptr %2, i64 %24
  %26 = load <16 x float>, ptr %25, align 4
  %27 = add nuw nsw i64 %22, 0
  %28 = getelementptr inbounds float, ptr %1, i64 %27
  %29 = load float, ptr %28, align 4
  %30 = insertelement <16 x float> poison, float %29, i32 0
  %31 = shufflevector <16 x float> %30, <16 x float> poison, <16 x i32> zeroinitializer
  %32 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %31, <16 x float> %26, <16 x float> %21)
  %33 = add i64 %8, 2
  %34 = mul i64 %33, 16
  %35 = add i64 %34, 0
  %36 = getelementptr float, ptr %2, i64 %35
  %37 = load <16 x float>, ptr %36, align 4
  %38 = add nuw nsw i64 %33, 0
  %39 = getelementptr inbounds float, ptr %1, i64 %38
  %40 = load float, ptr %39, align 4
  %41 = insertelement <16 x float> poison, float %40, i32 0
  %42 = shufflevector <16 x float> %41, <16 x float> poison, <16 x i32> zeroinitializer
  %43 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %42, <16 x float> %37, <16 x float> %32)
  %44 = add i64 %8, 3
  %45 = mul i64 %44, 16
  %46 = add i64 %45, 0
  %47 = getelementptr float, ptr %2, i64 %46
  %48 = load <16 x float>, ptr %47, align 4
  %49 = add nuw nsw i64 %44, 0
  %50 = getelementptr inbounds float, ptr %1, i64 %49
  %51 = load float, ptr %50, align 4
  %52 = insertelement <16 x float> poison, float %51, i32 0
  %53 = shufflevector <16 x float> %52, <16 x float> poison, <16 x i32> zeroinitializer
  %54 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %53, <16 x float> %48, <16 x float> %43)
  %55 = add i64 %8, 4
  br label %7

56:                                               ; preds = %7
  br label %57

57:                                               ; preds = %61, %56
  %58 = phi i64 [ %72, %61 ], [ %6, %56 ]
  %59 = phi <16 x float> [ %71, %61 ], [ %9, %56 ]
  %60 = icmp slt i64 %58, %3
  br i1 %60, label %61, label %73

61:                                               ; preds = %57
  %62 = mul i64 %58, 16
  %63 = add i64 %62, 0
  %64 = getelementptr float, ptr %2, i64 %63
  %65 = load <16 x float>, ptr %64, align 4
  %66 = add nuw nsw i64 %58, 0
  %67 = getelementptr inbounds float, ptr %1, i64 %66
  %68 = load float, ptr %67, align 4
  %69 = insertelement <16 x float> poison, float %68, i32 0
  %70 = shufflevector <16 x float> %69, <16 x float> poison, <16 x i32> zeroinitializer
  %71 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %70, <16 x float> %65, <16 x float> %59)
  %72 = add i64 %58, 1
  br label %57

73:                                               ; preds = %57
  %74 = load <16 x float>, ptr %0, align 4
  %75 = fadd <16 x float> %74, %59
  store <16 x float> %75, ptr %0, align 4
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.fmuladd.v16f32(<16 x float>, <16 x float>, <16 x float>)


!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
