; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @ukr_2x8_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, i64 %5, ptr %6, ptr %7, i64 %8, i64 %9, i64 %10, i64 %11, i64 %12, ptr %13, ptr %14, i64 %15, i64 %16, i64 %17, i64 %18, i64 %19, ptr %20, ptr %21, i64 %22, ptr %23, ptr %24, i64 %25, i64 %26, i64 %27, i64 %28, i64 %29, ptr %30, ptr %31) {
  %33 = sdiv i64 %2, 4
  %34 = mul i64 %33, 4
  br label %35

35:                                               ; preds = %42, %32
  %36 = phi i64 [ %138, %42 ], [ 0, %32 ]
  %37 = phi <4 x float> [ %128, %42 ], [ zeroinitializer, %32 ]
  %38 = phi <4 x float> [ %129, %42 ], [ zeroinitializer, %32 ]
  %39 = phi <4 x float> [ %136, %42 ], [ zeroinitializer, %32 ]
  %40 = phi <4 x float> [ %137, %42 ], [ zeroinitializer, %32 ]
  %41 = icmp slt i64 %36, %34
  br i1 %41, label %42, label %139

42:                                               ; preds = %35
  %43 = mul i64 %36, 8
  %44 = add i64 %43, 0
  %45 = getelementptr float, ptr %14, i64 %44
  %46 = load <4 x float>, ptr %45, align 4
  %47 = add i64 %43, 4
  %48 = getelementptr float, ptr %14, i64 %47
  %49 = load <4 x float>, ptr %48, align 4
  %50 = mul nuw nsw i64 %36, 2
  %51 = add nuw nsw i64 %50, 0
  %52 = getelementptr inbounds float, ptr %7, i64 %51
  %53 = load float, ptr %52, align 4
  %54 = insertelement <4 x float> poison, float %53, i32 0
  %55 = shufflevector <4 x float> %54, <4 x float> poison, <4 x i32> zeroinitializer
  %56 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %55, <4 x float> %46, <4 x float> %37)
  %57 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %55, <4 x float> %49, <4 x float> %38)
  %58 = mul nuw nsw i64 %36, 2
  %59 = add nuw nsw i64 %58, 1
  %60 = getelementptr inbounds float, ptr %7, i64 %59
  %61 = load float, ptr %60, align 4
  %62 = insertelement <4 x float> poison, float %61, i32 0
  %63 = shufflevector <4 x float> %62, <4 x float> poison, <4 x i32> zeroinitializer
  %64 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %63, <4 x float> %46, <4 x float> %39)
  %65 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %63, <4 x float> %49, <4 x float> %40)
  %66 = add i64 %36, 1
  %67 = mul i64 %66, 8
  %68 = add i64 %67, 0
  %69 = getelementptr float, ptr %14, i64 %68
  %70 = load <4 x float>, ptr %69, align 4
  %71 = add i64 %67, 4
  %72 = getelementptr float, ptr %14, i64 %71
  %73 = load <4 x float>, ptr %72, align 4
  %74 = mul nuw nsw i64 %66, 2
  %75 = add nuw nsw i64 %74, 0
  %76 = getelementptr inbounds float, ptr %7, i64 %75
  %77 = load float, ptr %76, align 4
  %78 = insertelement <4 x float> poison, float %77, i32 0
  %79 = shufflevector <4 x float> %78, <4 x float> poison, <4 x i32> zeroinitializer
  %80 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %79, <4 x float> %70, <4 x float> %56)
  %81 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %79, <4 x float> %73, <4 x float> %57)
  %82 = mul nuw nsw i64 %66, 2
  %83 = add nuw nsw i64 %82, 1
  %84 = getelementptr inbounds float, ptr %7, i64 %83
  %85 = load float, ptr %84, align 4
  %86 = insertelement <4 x float> poison, float %85, i32 0
  %87 = shufflevector <4 x float> %86, <4 x float> poison, <4 x i32> zeroinitializer
  %88 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %87, <4 x float> %70, <4 x float> %64)
  %89 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %87, <4 x float> %73, <4 x float> %65)
  %90 = add i64 %36, 2
  %91 = mul i64 %90, 8
  %92 = add i64 %91, 0
  %93 = getelementptr float, ptr %14, i64 %92
  %94 = load <4 x float>, ptr %93, align 4
  %95 = add i64 %91, 4
  %96 = getelementptr float, ptr %14, i64 %95
  %97 = load <4 x float>, ptr %96, align 4
  %98 = mul nuw nsw i64 %90, 2
  %99 = add nuw nsw i64 %98, 0
  %100 = getelementptr inbounds float, ptr %7, i64 %99
  %101 = load float, ptr %100, align 4
  %102 = insertelement <4 x float> poison, float %101, i32 0
  %103 = shufflevector <4 x float> %102, <4 x float> poison, <4 x i32> zeroinitializer
  %104 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %103, <4 x float> %94, <4 x float> %80)
  %105 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %103, <4 x float> %97, <4 x float> %81)
  %106 = mul nuw nsw i64 %90, 2
  %107 = add nuw nsw i64 %106, 1
  %108 = getelementptr inbounds float, ptr %7, i64 %107
  %109 = load float, ptr %108, align 4
  %110 = insertelement <4 x float> poison, float %109, i32 0
  %111 = shufflevector <4 x float> %110, <4 x float> poison, <4 x i32> zeroinitializer
  %112 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %111, <4 x float> %94, <4 x float> %88)
  %113 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %111, <4 x float> %97, <4 x float> %89)
  %114 = add i64 %36, 3
  %115 = mul i64 %114, 8
  %116 = add i64 %115, 0
  %117 = getelementptr float, ptr %14, i64 %116
  %118 = load <4 x float>, ptr %117, align 4
  %119 = add i64 %115, 4
  %120 = getelementptr float, ptr %14, i64 %119
  %121 = load <4 x float>, ptr %120, align 4
  %122 = mul nuw nsw i64 %114, 2
  %123 = add nuw nsw i64 %122, 0
  %124 = getelementptr inbounds float, ptr %7, i64 %123
  %125 = load float, ptr %124, align 4
  %126 = insertelement <4 x float> poison, float %125, i32 0
  %127 = shufflevector <4 x float> %126, <4 x float> poison, <4 x i32> zeroinitializer
  %128 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %127, <4 x float> %118, <4 x float> %104)
  %129 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %127, <4 x float> %121, <4 x float> %105)
  %130 = mul nuw nsw i64 %114, 2
  %131 = add nuw nsw i64 %130, 1
  %132 = getelementptr inbounds float, ptr %7, i64 %131
  %133 = load float, ptr %132, align 4
  %134 = insertelement <4 x float> poison, float %133, i32 0
  %135 = shufflevector <4 x float> %134, <4 x float> poison, <4 x i32> zeroinitializer
  %136 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %135, <4 x float> %118, <4 x float> %112)
  %137 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %135, <4 x float> %121, <4 x float> %113)
  %138 = add i64 %36, 4
  br label %35

139:                                              ; preds = %35
  br label %140

140:                                              ; preds = %147, %139
  %141 = phi i64 [ %171, %147 ], [ %34, %139 ]
  %142 = phi <4 x float> [ %161, %147 ], [ %37, %139 ]
  %143 = phi <4 x float> [ %162, %147 ], [ %38, %139 ]
  %144 = phi <4 x float> [ %169, %147 ], [ %39, %139 ]
  %145 = phi <4 x float> [ %170, %147 ], [ %40, %139 ]
  %146 = icmp slt i64 %141, %2
  br i1 %146, label %147, label %172

147:                                              ; preds = %140
  %148 = mul i64 %141, 8
  %149 = add i64 %148, 0
  %150 = getelementptr float, ptr %14, i64 %149
  %151 = load <4 x float>, ptr %150, align 4
  %152 = add i64 %148, 4
  %153 = getelementptr float, ptr %14, i64 %152
  %154 = load <4 x float>, ptr %153, align 4
  %155 = mul nuw nsw i64 %141, 2
  %156 = add nuw nsw i64 %155, 0
  %157 = getelementptr inbounds float, ptr %7, i64 %156
  %158 = load float, ptr %157, align 4
  %159 = insertelement <4 x float> poison, float %158, i32 0
  %160 = shufflevector <4 x float> %159, <4 x float> poison, <4 x i32> zeroinitializer
  %161 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %160, <4 x float> %151, <4 x float> %142)
  %162 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %160, <4 x float> %154, <4 x float> %143)
  %163 = mul nuw nsw i64 %141, 2
  %164 = add nuw nsw i64 %163, 1
  %165 = getelementptr inbounds float, ptr %7, i64 %164
  %166 = load float, ptr %165, align 4
  %167 = insertelement <4 x float> poison, float %166, i32 0
  %168 = shufflevector <4 x float> %167, <4 x float> poison, <4 x i32> zeroinitializer
  %169 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %168, <4 x float> %151, <4 x float> %144)
  %170 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %168, <4 x float> %154, <4 x float> %145)
  %171 = add i64 %141, 1
  br label %140

172:                                              ; preds = %140
  %173 = load <4 x float>, ptr %24, align 4
  %174 = fadd <4 x float> %173, %142
  store <4 x float> %174, ptr %24, align 4
  %175 = getelementptr float, ptr %24, i32 4
  %176 = load <4 x float>, ptr %175, align 4
  %177 = fadd <4 x float> %176, %143
  store <4 x float> %177, ptr %175, align 4
  %178 = getelementptr float, ptr %24, i64 %28
  %179 = load <4 x float>, ptr %178, align 4
  %180 = fadd <4 x float> %179, %144
  store <4 x float> %180, ptr %178, align 4
  %181 = add i64 %28, 4
  %182 = getelementptr float, ptr %24, i64 %181
  %183 = load <4 x float>, ptr %182, align 4
  %184 = fadd <4 x float> %183, %145
  store <4 x float> %184, ptr %182, align 4
  ret void
}

define void @_mlir_ciface_ukr_2x8_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, i64 %8, i64 %9, ptr %10, ptr %11) {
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
  call void @ukr_2x8_b1(i64 %0, i64 %1, i64 %2, ptr %14, ptr %15, i64 %16, ptr %18, ptr %19, i64 %20, i64 %21, i64 %22, i64 %23, i64 %24, ptr %26, ptr %27, i64 %28, i64 %29, i64 %30, i64 %31, i64 %32, ptr %34, ptr %35, i64 %36, ptr %38, ptr %39, i64 %40, i64 %41, i64 %42, i64 %8, i64 %9, ptr %10, ptr %11)
  ret void
}

define void @ukr_2x8_b1_tile(ptr noalias %0, ptr noalias %1, ptr noalias %2, i64 %3) {
  %5 = sdiv i64 %3, 4
  %6 = mul i64 %5, 4
  br label %7

7:                                                ; preds = %14, %4
  %8 = phi i64 [ %110, %14 ], [ 0, %4 ]
  %9 = phi <4 x float> [ %100, %14 ], [ zeroinitializer, %4 ]
  %10 = phi <4 x float> [ %101, %14 ], [ zeroinitializer, %4 ]
  %11 = phi <4 x float> [ %108, %14 ], [ zeroinitializer, %4 ]
  %12 = phi <4 x float> [ %109, %14 ], [ zeroinitializer, %4 ]
  %13 = icmp slt i64 %8, %6
  br i1 %13, label %14, label %111

14:                                               ; preds = %7
  %15 = mul i64 %8, 8
  %16 = add i64 %15, 0
  %17 = getelementptr float, ptr %2, i64 %16
  %18 = load <4 x float>, ptr %17, align 4
  %19 = add i64 %15, 4
  %20 = getelementptr float, ptr %2, i64 %19
  %21 = load <4 x float>, ptr %20, align 4
  %22 = mul nuw nsw i64 %8, 2
  %23 = add nuw nsw i64 %22, 0
  %24 = getelementptr inbounds float, ptr %1, i64 %23
  %25 = load float, ptr %24, align 4
  %26 = insertelement <4 x float> poison, float %25, i32 0
  %27 = shufflevector <4 x float> %26, <4 x float> poison, <4 x i32> zeroinitializer
  %28 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %27, <4 x float> %18, <4 x float> %9)
  %29 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %27, <4 x float> %21, <4 x float> %10)
  %30 = mul nuw nsw i64 %8, 2
  %31 = add nuw nsw i64 %30, 1
  %32 = getelementptr inbounds float, ptr %1, i64 %31
  %33 = load float, ptr %32, align 4
  %34 = insertelement <4 x float> poison, float %33, i32 0
  %35 = shufflevector <4 x float> %34, <4 x float> poison, <4 x i32> zeroinitializer
  %36 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %35, <4 x float> %18, <4 x float> %11)
  %37 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %35, <4 x float> %21, <4 x float> %12)
  %38 = add i64 %8, 1
  %39 = mul i64 %38, 8
  %40 = add i64 %39, 0
  %41 = getelementptr float, ptr %2, i64 %40
  %42 = load <4 x float>, ptr %41, align 4
  %43 = add i64 %39, 4
  %44 = getelementptr float, ptr %2, i64 %43
  %45 = load <4 x float>, ptr %44, align 4
  %46 = mul nuw nsw i64 %38, 2
  %47 = add nuw nsw i64 %46, 0
  %48 = getelementptr inbounds float, ptr %1, i64 %47
  %49 = load float, ptr %48, align 4
  %50 = insertelement <4 x float> poison, float %49, i32 0
  %51 = shufflevector <4 x float> %50, <4 x float> poison, <4 x i32> zeroinitializer
  %52 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %51, <4 x float> %42, <4 x float> %28)
  %53 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %51, <4 x float> %45, <4 x float> %29)
  %54 = mul nuw nsw i64 %38, 2
  %55 = add nuw nsw i64 %54, 1
  %56 = getelementptr inbounds float, ptr %1, i64 %55
  %57 = load float, ptr %56, align 4
  %58 = insertelement <4 x float> poison, float %57, i32 0
  %59 = shufflevector <4 x float> %58, <4 x float> poison, <4 x i32> zeroinitializer
  %60 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %59, <4 x float> %42, <4 x float> %36)
  %61 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %59, <4 x float> %45, <4 x float> %37)
  %62 = add i64 %8, 2
  %63 = mul i64 %62, 8
  %64 = add i64 %63, 0
  %65 = getelementptr float, ptr %2, i64 %64
  %66 = load <4 x float>, ptr %65, align 4
  %67 = add i64 %63, 4
  %68 = getelementptr float, ptr %2, i64 %67
  %69 = load <4 x float>, ptr %68, align 4
  %70 = mul nuw nsw i64 %62, 2
  %71 = add nuw nsw i64 %70, 0
  %72 = getelementptr inbounds float, ptr %1, i64 %71
  %73 = load float, ptr %72, align 4
  %74 = insertelement <4 x float> poison, float %73, i32 0
  %75 = shufflevector <4 x float> %74, <4 x float> poison, <4 x i32> zeroinitializer
  %76 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %75, <4 x float> %66, <4 x float> %52)
  %77 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %75, <4 x float> %69, <4 x float> %53)
  %78 = mul nuw nsw i64 %62, 2
  %79 = add nuw nsw i64 %78, 1
  %80 = getelementptr inbounds float, ptr %1, i64 %79
  %81 = load float, ptr %80, align 4
  %82 = insertelement <4 x float> poison, float %81, i32 0
  %83 = shufflevector <4 x float> %82, <4 x float> poison, <4 x i32> zeroinitializer
  %84 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %83, <4 x float> %66, <4 x float> %60)
  %85 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %83, <4 x float> %69, <4 x float> %61)
  %86 = add i64 %8, 3
  %87 = mul i64 %86, 8
  %88 = add i64 %87, 0
  %89 = getelementptr float, ptr %2, i64 %88
  %90 = load <4 x float>, ptr %89, align 4
  %91 = add i64 %87, 4
  %92 = getelementptr float, ptr %2, i64 %91
  %93 = load <4 x float>, ptr %92, align 4
  %94 = mul nuw nsw i64 %86, 2
  %95 = add nuw nsw i64 %94, 0
  %96 = getelementptr inbounds float, ptr %1, i64 %95
  %97 = load float, ptr %96, align 4
  %98 = insertelement <4 x float> poison, float %97, i32 0
  %99 = shufflevector <4 x float> %98, <4 x float> poison, <4 x i32> zeroinitializer
  %100 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %99, <4 x float> %90, <4 x float> %76)
  %101 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %99, <4 x float> %93, <4 x float> %77)
  %102 = mul nuw nsw i64 %86, 2
  %103 = add nuw nsw i64 %102, 1
  %104 = getelementptr inbounds float, ptr %1, i64 %103
  %105 = load float, ptr %104, align 4
  %106 = insertelement <4 x float> poison, float %105, i32 0
  %107 = shufflevector <4 x float> %106, <4 x float> poison, <4 x i32> zeroinitializer
  %108 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %107, <4 x float> %90, <4 x float> %84)
  %109 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %107, <4 x float> %93, <4 x float> %85)
  %110 = add i64 %8, 4
  br label %7

111:                                              ; preds = %7
  br label %112

112:                                              ; preds = %119, %111
  %113 = phi i64 [ %143, %119 ], [ %6, %111 ]
  %114 = phi <4 x float> [ %133, %119 ], [ %9, %111 ]
  %115 = phi <4 x float> [ %134, %119 ], [ %10, %111 ]
  %116 = phi <4 x float> [ %141, %119 ], [ %11, %111 ]
  %117 = phi <4 x float> [ %142, %119 ], [ %12, %111 ]
  %118 = icmp slt i64 %113, %3
  br i1 %118, label %119, label %144

119:                                              ; preds = %112
  %120 = mul i64 %113, 8
  %121 = add i64 %120, 0
  %122 = getelementptr float, ptr %2, i64 %121
  %123 = load <4 x float>, ptr %122, align 4
  %124 = add i64 %120, 4
  %125 = getelementptr float, ptr %2, i64 %124
  %126 = load <4 x float>, ptr %125, align 4
  %127 = mul nuw nsw i64 %113, 2
  %128 = add nuw nsw i64 %127, 0
  %129 = getelementptr inbounds float, ptr %1, i64 %128
  %130 = load float, ptr %129, align 4
  %131 = insertelement <4 x float> poison, float %130, i32 0
  %132 = shufflevector <4 x float> %131, <4 x float> poison, <4 x i32> zeroinitializer
  %133 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %132, <4 x float> %123, <4 x float> %114)
  %134 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %132, <4 x float> %126, <4 x float> %115)
  %135 = mul nuw nsw i64 %113, 2
  %136 = add nuw nsw i64 %135, 1
  %137 = getelementptr inbounds float, ptr %1, i64 %136
  %138 = load float, ptr %137, align 4
  %139 = insertelement <4 x float> poison, float %138, i32 0
  %140 = shufflevector <4 x float> %139, <4 x float> poison, <4 x i32> zeroinitializer
  %141 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %140, <4 x float> %123, <4 x float> %116)
  %142 = call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %140, <4 x float> %126, <4 x float> %117)
  %143 = add i64 %113, 1
  br label %112

144:                                              ; preds = %112
  %145 = load <4 x float>, ptr %0, align 4
  %146 = fadd <4 x float> %145, %114
  store <4 x float> %146, ptr %0, align 4
  %147 = getelementptr float, ptr %0, i32 4
  %148 = load <4 x float>, ptr %147, align 4
  %149 = fadd <4 x float> %148, %115
  store <4 x float> %149, ptr %147, align 4
  %150 = getelementptr float, ptr %0, i32 8
  %151 = load <4 x float>, ptr %150, align 4
  %152 = fadd <4 x float> %151, %116
  store <4 x float> %152, ptr %150, align 4
  %153 = getelementptr float, ptr %0, i32 12
  %154 = load <4 x float>, ptr %153, align 4
  %155 = fadd <4 x float> %154, %117
  store <4 x float> %155, ptr %153, align 4
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>)


!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
