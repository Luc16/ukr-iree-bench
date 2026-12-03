; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @ukr_4x16_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, i64 %5, ptr %6, ptr %7, i64 %8, i64 %9, i64 %10, i64 %11, i64 %12, ptr %13, ptr %14, i64 %15, i64 %16, i64 %17, i64 %18, i64 %19, ptr %20, ptr %21, i64 %22, ptr %23, ptr %24, i64 %25, i64 %26, i64 %27, i64 %28, i64 %29, ptr %30, ptr %31) {
  %33 = sdiv i64 %2, 4
  %34 = mul i64 %33, 4
  br label %35

35:                                               ; preds = %42, %32
  %36 = phi i64 [ %174, %42 ], [ 0, %32 ]
  %37 = phi <16 x float> [ %152, %42 ], [ zeroinitializer, %32 ]
  %38 = phi <16 x float> [ %159, %42 ], [ zeroinitializer, %32 ]
  %39 = phi <16 x float> [ %166, %42 ], [ zeroinitializer, %32 ]
  %40 = phi <16 x float> [ %173, %42 ], [ zeroinitializer, %32 ]
  %41 = icmp slt i64 %36, %34
  br i1 %41, label %42, label %175

42:                                               ; preds = %35
  %43 = mul i64 %36, 16
  %44 = add i64 %43, 0
  %45 = getelementptr float, ptr %14, i64 %44
  %46 = load <16 x float>, ptr %45, align 4
  %47 = mul nuw nsw i64 %36, 4
  %48 = add nuw nsw i64 %47, 0
  %49 = getelementptr inbounds float, ptr %7, i64 %48
  %50 = load float, ptr %49, align 4
  %51 = insertelement <16 x float> poison, float %50, i32 0
  %52 = shufflevector <16 x float> %51, <16 x float> poison, <16 x i32> zeroinitializer
  %53 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %52, <16 x float> %46, <16 x float> %37)
  %54 = mul nuw nsw i64 %36, 4
  %55 = add nuw nsw i64 %54, 1
  %56 = getelementptr inbounds float, ptr %7, i64 %55
  %57 = load float, ptr %56, align 4
  %58 = insertelement <16 x float> poison, float %57, i32 0
  %59 = shufflevector <16 x float> %58, <16 x float> poison, <16 x i32> zeroinitializer
  %60 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %59, <16 x float> %46, <16 x float> %38)
  %61 = mul nuw nsw i64 %36, 4
  %62 = add nuw nsw i64 %61, 2
  %63 = getelementptr inbounds float, ptr %7, i64 %62
  %64 = load float, ptr %63, align 4
  %65 = insertelement <16 x float> poison, float %64, i32 0
  %66 = shufflevector <16 x float> %65, <16 x float> poison, <16 x i32> zeroinitializer
  %67 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %66, <16 x float> %46, <16 x float> %39)
  %68 = mul nuw nsw i64 %36, 4
  %69 = add nuw nsw i64 %68, 3
  %70 = getelementptr inbounds float, ptr %7, i64 %69
  %71 = load float, ptr %70, align 4
  %72 = insertelement <16 x float> poison, float %71, i32 0
  %73 = shufflevector <16 x float> %72, <16 x float> poison, <16 x i32> zeroinitializer
  %74 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %73, <16 x float> %46, <16 x float> %40)
  %75 = add i64 %36, 1
  %76 = mul i64 %75, 16
  %77 = add i64 %76, 0
  %78 = getelementptr float, ptr %14, i64 %77
  %79 = load <16 x float>, ptr %78, align 4
  %80 = mul nuw nsw i64 %75, 4
  %81 = add nuw nsw i64 %80, 0
  %82 = getelementptr inbounds float, ptr %7, i64 %81
  %83 = load float, ptr %82, align 4
  %84 = insertelement <16 x float> poison, float %83, i32 0
  %85 = shufflevector <16 x float> %84, <16 x float> poison, <16 x i32> zeroinitializer
  %86 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %85, <16 x float> %79, <16 x float> %53)
  %87 = mul nuw nsw i64 %75, 4
  %88 = add nuw nsw i64 %87, 1
  %89 = getelementptr inbounds float, ptr %7, i64 %88
  %90 = load float, ptr %89, align 4
  %91 = insertelement <16 x float> poison, float %90, i32 0
  %92 = shufflevector <16 x float> %91, <16 x float> poison, <16 x i32> zeroinitializer
  %93 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %92, <16 x float> %79, <16 x float> %60)
  %94 = mul nuw nsw i64 %75, 4
  %95 = add nuw nsw i64 %94, 2
  %96 = getelementptr inbounds float, ptr %7, i64 %95
  %97 = load float, ptr %96, align 4
  %98 = insertelement <16 x float> poison, float %97, i32 0
  %99 = shufflevector <16 x float> %98, <16 x float> poison, <16 x i32> zeroinitializer
  %100 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %99, <16 x float> %79, <16 x float> %67)
  %101 = mul nuw nsw i64 %75, 4
  %102 = add nuw nsw i64 %101, 3
  %103 = getelementptr inbounds float, ptr %7, i64 %102
  %104 = load float, ptr %103, align 4
  %105 = insertelement <16 x float> poison, float %104, i32 0
  %106 = shufflevector <16 x float> %105, <16 x float> poison, <16 x i32> zeroinitializer
  %107 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %106, <16 x float> %79, <16 x float> %74)
  %108 = add i64 %36, 2
  %109 = mul i64 %108, 16
  %110 = add i64 %109, 0
  %111 = getelementptr float, ptr %14, i64 %110
  %112 = load <16 x float>, ptr %111, align 4
  %113 = mul nuw nsw i64 %108, 4
  %114 = add nuw nsw i64 %113, 0
  %115 = getelementptr inbounds float, ptr %7, i64 %114
  %116 = load float, ptr %115, align 4
  %117 = insertelement <16 x float> poison, float %116, i32 0
  %118 = shufflevector <16 x float> %117, <16 x float> poison, <16 x i32> zeroinitializer
  %119 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %118, <16 x float> %112, <16 x float> %86)
  %120 = mul nuw nsw i64 %108, 4
  %121 = add nuw nsw i64 %120, 1
  %122 = getelementptr inbounds float, ptr %7, i64 %121
  %123 = load float, ptr %122, align 4
  %124 = insertelement <16 x float> poison, float %123, i32 0
  %125 = shufflevector <16 x float> %124, <16 x float> poison, <16 x i32> zeroinitializer
  %126 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %125, <16 x float> %112, <16 x float> %93)
  %127 = mul nuw nsw i64 %108, 4
  %128 = add nuw nsw i64 %127, 2
  %129 = getelementptr inbounds float, ptr %7, i64 %128
  %130 = load float, ptr %129, align 4
  %131 = insertelement <16 x float> poison, float %130, i32 0
  %132 = shufflevector <16 x float> %131, <16 x float> poison, <16 x i32> zeroinitializer
  %133 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %132, <16 x float> %112, <16 x float> %100)
  %134 = mul nuw nsw i64 %108, 4
  %135 = add nuw nsw i64 %134, 3
  %136 = getelementptr inbounds float, ptr %7, i64 %135
  %137 = load float, ptr %136, align 4
  %138 = insertelement <16 x float> poison, float %137, i32 0
  %139 = shufflevector <16 x float> %138, <16 x float> poison, <16 x i32> zeroinitializer
  %140 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %139, <16 x float> %112, <16 x float> %107)
  %141 = add i64 %36, 3
  %142 = mul i64 %141, 16
  %143 = add i64 %142, 0
  %144 = getelementptr float, ptr %14, i64 %143
  %145 = load <16 x float>, ptr %144, align 4
  %146 = mul nuw nsw i64 %141, 4
  %147 = add nuw nsw i64 %146, 0
  %148 = getelementptr inbounds float, ptr %7, i64 %147
  %149 = load float, ptr %148, align 4
  %150 = insertelement <16 x float> poison, float %149, i32 0
  %151 = shufflevector <16 x float> %150, <16 x float> poison, <16 x i32> zeroinitializer
  %152 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %151, <16 x float> %145, <16 x float> %119)
  %153 = mul nuw nsw i64 %141, 4
  %154 = add nuw nsw i64 %153, 1
  %155 = getelementptr inbounds float, ptr %7, i64 %154
  %156 = load float, ptr %155, align 4
  %157 = insertelement <16 x float> poison, float %156, i32 0
  %158 = shufflevector <16 x float> %157, <16 x float> poison, <16 x i32> zeroinitializer
  %159 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %158, <16 x float> %145, <16 x float> %126)
  %160 = mul nuw nsw i64 %141, 4
  %161 = add nuw nsw i64 %160, 2
  %162 = getelementptr inbounds float, ptr %7, i64 %161
  %163 = load float, ptr %162, align 4
  %164 = insertelement <16 x float> poison, float %163, i32 0
  %165 = shufflevector <16 x float> %164, <16 x float> poison, <16 x i32> zeroinitializer
  %166 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %165, <16 x float> %145, <16 x float> %133)
  %167 = mul nuw nsw i64 %141, 4
  %168 = add nuw nsw i64 %167, 3
  %169 = getelementptr inbounds float, ptr %7, i64 %168
  %170 = load float, ptr %169, align 4
  %171 = insertelement <16 x float> poison, float %170, i32 0
  %172 = shufflevector <16 x float> %171, <16 x float> poison, <16 x i32> zeroinitializer
  %173 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %172, <16 x float> %145, <16 x float> %140)
  %174 = add i64 %36, 4
  br label %35

175:                                              ; preds = %35
  br label %176

176:                                              ; preds = %183, %175
  %177 = phi i64 [ %216, %183 ], [ %34, %175 ]
  %178 = phi <16 x float> [ %194, %183 ], [ %37, %175 ]
  %179 = phi <16 x float> [ %201, %183 ], [ %38, %175 ]
  %180 = phi <16 x float> [ %208, %183 ], [ %39, %175 ]
  %181 = phi <16 x float> [ %215, %183 ], [ %40, %175 ]
  %182 = icmp slt i64 %177, %2
  br i1 %182, label %183, label %217

183:                                              ; preds = %176
  %184 = mul i64 %177, 16
  %185 = add i64 %184, 0
  %186 = getelementptr float, ptr %14, i64 %185
  %187 = load <16 x float>, ptr %186, align 4
  %188 = mul nuw nsw i64 %177, 4
  %189 = add nuw nsw i64 %188, 0
  %190 = getelementptr inbounds float, ptr %7, i64 %189
  %191 = load float, ptr %190, align 4
  %192 = insertelement <16 x float> poison, float %191, i32 0
  %193 = shufflevector <16 x float> %192, <16 x float> poison, <16 x i32> zeroinitializer
  %194 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %193, <16 x float> %187, <16 x float> %178)
  %195 = mul nuw nsw i64 %177, 4
  %196 = add nuw nsw i64 %195, 1
  %197 = getelementptr inbounds float, ptr %7, i64 %196
  %198 = load float, ptr %197, align 4
  %199 = insertelement <16 x float> poison, float %198, i32 0
  %200 = shufflevector <16 x float> %199, <16 x float> poison, <16 x i32> zeroinitializer
  %201 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %200, <16 x float> %187, <16 x float> %179)
  %202 = mul nuw nsw i64 %177, 4
  %203 = add nuw nsw i64 %202, 2
  %204 = getelementptr inbounds float, ptr %7, i64 %203
  %205 = load float, ptr %204, align 4
  %206 = insertelement <16 x float> poison, float %205, i32 0
  %207 = shufflevector <16 x float> %206, <16 x float> poison, <16 x i32> zeroinitializer
  %208 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %207, <16 x float> %187, <16 x float> %180)
  %209 = mul nuw nsw i64 %177, 4
  %210 = add nuw nsw i64 %209, 3
  %211 = getelementptr inbounds float, ptr %7, i64 %210
  %212 = load float, ptr %211, align 4
  %213 = insertelement <16 x float> poison, float %212, i32 0
  %214 = shufflevector <16 x float> %213, <16 x float> poison, <16 x i32> zeroinitializer
  %215 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %214, <16 x float> %187, <16 x float> %181)
  %216 = add i64 %177, 1
  br label %176

217:                                              ; preds = %176
  %218 = load <16 x float>, ptr %24, align 4
  %219 = fadd <16 x float> %218, %178
  store <16 x float> %219, ptr %24, align 4
  %220 = getelementptr float, ptr %24, i64 %28
  %221 = load <16 x float>, ptr %220, align 4
  %222 = fadd <16 x float> %221, %179
  store <16 x float> %222, ptr %220, align 4
  %223 = mul i64 %28, 2
  %224 = getelementptr float, ptr %24, i64 %223
  %225 = load <16 x float>, ptr %224, align 4
  %226 = fadd <16 x float> %225, %180
  store <16 x float> %226, ptr %224, align 4
  %227 = mul i64 %28, 3
  %228 = getelementptr float, ptr %24, i64 %227
  %229 = load <16 x float>, ptr %228, align 4
  %230 = fadd <16 x float> %229, %181
  store <16 x float> %230, ptr %228, align 4
  ret void
}

define void @_mlir_ciface_ukr_4x16_b1(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, i64 %8, i64 %9, ptr %10, ptr %11) {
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
  call void @ukr_4x16_b1(i64 %0, i64 %1, i64 %2, ptr %14, ptr %15, i64 %16, ptr %18, ptr %19, i64 %20, i64 %21, i64 %22, i64 %23, i64 %24, ptr %26, ptr %27, i64 %28, i64 %29, i64 %30, i64 %31, i64 %32, ptr %34, ptr %35, i64 %36, ptr %38, ptr %39, i64 %40, i64 %41, i64 %42, i64 %8, i64 %9, ptr %10, ptr %11)
  ret void
}

define void @ukr_4x16_b1_tile(ptr noalias %0, ptr noalias %1, ptr noalias %2, i64 %3) {
  %5 = sdiv i64 %3, 4
  %6 = mul i64 %5, 4
  br label %7

7:                                                ; preds = %14, %4
  %8 = phi i64 [ %146, %14 ], [ 0, %4 ]
  %9 = phi <16 x float> [ %124, %14 ], [ zeroinitializer, %4 ]
  %10 = phi <16 x float> [ %131, %14 ], [ zeroinitializer, %4 ]
  %11 = phi <16 x float> [ %138, %14 ], [ zeroinitializer, %4 ]
  %12 = phi <16 x float> [ %145, %14 ], [ zeroinitializer, %4 ]
  %13 = icmp slt i64 %8, %6
  br i1 %13, label %14, label %147

14:                                               ; preds = %7
  %15 = mul i64 %8, 16
  %16 = add i64 %15, 0
  %17 = getelementptr float, ptr %2, i64 %16
  %18 = load <16 x float>, ptr %17, align 4
  %19 = mul nuw nsw i64 %8, 4
  %20 = add nuw nsw i64 %19, 0
  %21 = getelementptr inbounds float, ptr %1, i64 %20
  %22 = load float, ptr %21, align 4
  %23 = insertelement <16 x float> poison, float %22, i32 0
  %24 = shufflevector <16 x float> %23, <16 x float> poison, <16 x i32> zeroinitializer
  %25 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %24, <16 x float> %18, <16 x float> %9)
  %26 = mul nuw nsw i64 %8, 4
  %27 = add nuw nsw i64 %26, 1
  %28 = getelementptr inbounds float, ptr %1, i64 %27
  %29 = load float, ptr %28, align 4
  %30 = insertelement <16 x float> poison, float %29, i32 0
  %31 = shufflevector <16 x float> %30, <16 x float> poison, <16 x i32> zeroinitializer
  %32 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %31, <16 x float> %18, <16 x float> %10)
  %33 = mul nuw nsw i64 %8, 4
  %34 = add nuw nsw i64 %33, 2
  %35 = getelementptr inbounds float, ptr %1, i64 %34
  %36 = load float, ptr %35, align 4
  %37 = insertelement <16 x float> poison, float %36, i32 0
  %38 = shufflevector <16 x float> %37, <16 x float> poison, <16 x i32> zeroinitializer
  %39 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %38, <16 x float> %18, <16 x float> %11)
  %40 = mul nuw nsw i64 %8, 4
  %41 = add nuw nsw i64 %40, 3
  %42 = getelementptr inbounds float, ptr %1, i64 %41
  %43 = load float, ptr %42, align 4
  %44 = insertelement <16 x float> poison, float %43, i32 0
  %45 = shufflevector <16 x float> %44, <16 x float> poison, <16 x i32> zeroinitializer
  %46 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %45, <16 x float> %18, <16 x float> %12)
  %47 = add i64 %8, 1
  %48 = mul i64 %47, 16
  %49 = add i64 %48, 0
  %50 = getelementptr float, ptr %2, i64 %49
  %51 = load <16 x float>, ptr %50, align 4
  %52 = mul nuw nsw i64 %47, 4
  %53 = add nuw nsw i64 %52, 0
  %54 = getelementptr inbounds float, ptr %1, i64 %53
  %55 = load float, ptr %54, align 4
  %56 = insertelement <16 x float> poison, float %55, i32 0
  %57 = shufflevector <16 x float> %56, <16 x float> poison, <16 x i32> zeroinitializer
  %58 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %57, <16 x float> %51, <16 x float> %25)
  %59 = mul nuw nsw i64 %47, 4
  %60 = add nuw nsw i64 %59, 1
  %61 = getelementptr inbounds float, ptr %1, i64 %60
  %62 = load float, ptr %61, align 4
  %63 = insertelement <16 x float> poison, float %62, i32 0
  %64 = shufflevector <16 x float> %63, <16 x float> poison, <16 x i32> zeroinitializer
  %65 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %64, <16 x float> %51, <16 x float> %32)
  %66 = mul nuw nsw i64 %47, 4
  %67 = add nuw nsw i64 %66, 2
  %68 = getelementptr inbounds float, ptr %1, i64 %67
  %69 = load float, ptr %68, align 4
  %70 = insertelement <16 x float> poison, float %69, i32 0
  %71 = shufflevector <16 x float> %70, <16 x float> poison, <16 x i32> zeroinitializer
  %72 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %71, <16 x float> %51, <16 x float> %39)
  %73 = mul nuw nsw i64 %47, 4
  %74 = add nuw nsw i64 %73, 3
  %75 = getelementptr inbounds float, ptr %1, i64 %74
  %76 = load float, ptr %75, align 4
  %77 = insertelement <16 x float> poison, float %76, i32 0
  %78 = shufflevector <16 x float> %77, <16 x float> poison, <16 x i32> zeroinitializer
  %79 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %78, <16 x float> %51, <16 x float> %46)
  %80 = add i64 %8, 2
  %81 = mul i64 %80, 16
  %82 = add i64 %81, 0
  %83 = getelementptr float, ptr %2, i64 %82
  %84 = load <16 x float>, ptr %83, align 4
  %85 = mul nuw nsw i64 %80, 4
  %86 = add nuw nsw i64 %85, 0
  %87 = getelementptr inbounds float, ptr %1, i64 %86
  %88 = load float, ptr %87, align 4
  %89 = insertelement <16 x float> poison, float %88, i32 0
  %90 = shufflevector <16 x float> %89, <16 x float> poison, <16 x i32> zeroinitializer
  %91 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %90, <16 x float> %84, <16 x float> %58)
  %92 = mul nuw nsw i64 %80, 4
  %93 = add nuw nsw i64 %92, 1
  %94 = getelementptr inbounds float, ptr %1, i64 %93
  %95 = load float, ptr %94, align 4
  %96 = insertelement <16 x float> poison, float %95, i32 0
  %97 = shufflevector <16 x float> %96, <16 x float> poison, <16 x i32> zeroinitializer
  %98 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %97, <16 x float> %84, <16 x float> %65)
  %99 = mul nuw nsw i64 %80, 4
  %100 = add nuw nsw i64 %99, 2
  %101 = getelementptr inbounds float, ptr %1, i64 %100
  %102 = load float, ptr %101, align 4
  %103 = insertelement <16 x float> poison, float %102, i32 0
  %104 = shufflevector <16 x float> %103, <16 x float> poison, <16 x i32> zeroinitializer
  %105 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %104, <16 x float> %84, <16 x float> %72)
  %106 = mul nuw nsw i64 %80, 4
  %107 = add nuw nsw i64 %106, 3
  %108 = getelementptr inbounds float, ptr %1, i64 %107
  %109 = load float, ptr %108, align 4
  %110 = insertelement <16 x float> poison, float %109, i32 0
  %111 = shufflevector <16 x float> %110, <16 x float> poison, <16 x i32> zeroinitializer
  %112 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %111, <16 x float> %84, <16 x float> %79)
  %113 = add i64 %8, 3
  %114 = mul i64 %113, 16
  %115 = add i64 %114, 0
  %116 = getelementptr float, ptr %2, i64 %115
  %117 = load <16 x float>, ptr %116, align 4
  %118 = mul nuw nsw i64 %113, 4
  %119 = add nuw nsw i64 %118, 0
  %120 = getelementptr inbounds float, ptr %1, i64 %119
  %121 = load float, ptr %120, align 4
  %122 = insertelement <16 x float> poison, float %121, i32 0
  %123 = shufflevector <16 x float> %122, <16 x float> poison, <16 x i32> zeroinitializer
  %124 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %123, <16 x float> %117, <16 x float> %91)
  %125 = mul nuw nsw i64 %113, 4
  %126 = add nuw nsw i64 %125, 1
  %127 = getelementptr inbounds float, ptr %1, i64 %126
  %128 = load float, ptr %127, align 4
  %129 = insertelement <16 x float> poison, float %128, i32 0
  %130 = shufflevector <16 x float> %129, <16 x float> poison, <16 x i32> zeroinitializer
  %131 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %130, <16 x float> %117, <16 x float> %98)
  %132 = mul nuw nsw i64 %113, 4
  %133 = add nuw nsw i64 %132, 2
  %134 = getelementptr inbounds float, ptr %1, i64 %133
  %135 = load float, ptr %134, align 4
  %136 = insertelement <16 x float> poison, float %135, i32 0
  %137 = shufflevector <16 x float> %136, <16 x float> poison, <16 x i32> zeroinitializer
  %138 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %137, <16 x float> %117, <16 x float> %105)
  %139 = mul nuw nsw i64 %113, 4
  %140 = add nuw nsw i64 %139, 3
  %141 = getelementptr inbounds float, ptr %1, i64 %140
  %142 = load float, ptr %141, align 4
  %143 = insertelement <16 x float> poison, float %142, i32 0
  %144 = shufflevector <16 x float> %143, <16 x float> poison, <16 x i32> zeroinitializer
  %145 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %144, <16 x float> %117, <16 x float> %112)
  %146 = add i64 %8, 4
  br label %7

147:                                              ; preds = %7
  br label %148

148:                                              ; preds = %155, %147
  %149 = phi i64 [ %188, %155 ], [ %6, %147 ]
  %150 = phi <16 x float> [ %166, %155 ], [ %9, %147 ]
  %151 = phi <16 x float> [ %173, %155 ], [ %10, %147 ]
  %152 = phi <16 x float> [ %180, %155 ], [ %11, %147 ]
  %153 = phi <16 x float> [ %187, %155 ], [ %12, %147 ]
  %154 = icmp slt i64 %149, %3
  br i1 %154, label %155, label %189

155:                                              ; preds = %148
  %156 = mul i64 %149, 16
  %157 = add i64 %156, 0
  %158 = getelementptr float, ptr %2, i64 %157
  %159 = load <16 x float>, ptr %158, align 4
  %160 = mul nuw nsw i64 %149, 4
  %161 = add nuw nsw i64 %160, 0
  %162 = getelementptr inbounds float, ptr %1, i64 %161
  %163 = load float, ptr %162, align 4
  %164 = insertelement <16 x float> poison, float %163, i32 0
  %165 = shufflevector <16 x float> %164, <16 x float> poison, <16 x i32> zeroinitializer
  %166 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %165, <16 x float> %159, <16 x float> %150)
  %167 = mul nuw nsw i64 %149, 4
  %168 = add nuw nsw i64 %167, 1
  %169 = getelementptr inbounds float, ptr %1, i64 %168
  %170 = load float, ptr %169, align 4
  %171 = insertelement <16 x float> poison, float %170, i32 0
  %172 = shufflevector <16 x float> %171, <16 x float> poison, <16 x i32> zeroinitializer
  %173 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %172, <16 x float> %159, <16 x float> %151)
  %174 = mul nuw nsw i64 %149, 4
  %175 = add nuw nsw i64 %174, 2
  %176 = getelementptr inbounds float, ptr %1, i64 %175
  %177 = load float, ptr %176, align 4
  %178 = insertelement <16 x float> poison, float %177, i32 0
  %179 = shufflevector <16 x float> %178, <16 x float> poison, <16 x i32> zeroinitializer
  %180 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %179, <16 x float> %159, <16 x float> %152)
  %181 = mul nuw nsw i64 %149, 4
  %182 = add nuw nsw i64 %181, 3
  %183 = getelementptr inbounds float, ptr %1, i64 %182
  %184 = load float, ptr %183, align 4
  %185 = insertelement <16 x float> poison, float %184, i32 0
  %186 = shufflevector <16 x float> %185, <16 x float> poison, <16 x i32> zeroinitializer
  %187 = call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %186, <16 x float> %159, <16 x float> %153)
  %188 = add i64 %149, 1
  br label %148

189:                                              ; preds = %148
  %190 = load <16 x float>, ptr %0, align 4
  %191 = fadd <16 x float> %190, %150
  store <16 x float> %191, ptr %0, align 4
  %192 = getelementptr float, ptr %0, i32 16
  %193 = load <16 x float>, ptr %192, align 4
  %194 = fadd <16 x float> %193, %151
  store <16 x float> %194, ptr %192, align 4
  %195 = getelementptr float, ptr %0, i32 32
  %196 = load <16 x float>, ptr %195, align 4
  %197 = fadd <16 x float> %196, %152
  store <16 x float> %197, ptr %195, align 4
  %198 = getelementptr float, ptr %0, i32 48
  %199 = load <16 x float>, ptr %198, align 4
  %200 = fadd <16 x float> %199, %153
  store <16 x float> %200, ptr %198, align 4
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.fmuladd.v16f32(<16 x float>, <16 x float>, <16 x float>)


!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
