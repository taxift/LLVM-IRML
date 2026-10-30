; ModuleID = 'v08_matmul.cpp'
source_filename = "v08_matmul.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z6matmulRA64_A64_fRA64_A64_KfS5_(ptr nocapture noundef nonnull align 4 dereferenceable(16384) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(16384) %1, ptr nocapture noundef nonnull readonly align 4 dereferenceable(16384) %2) local_unnamed_addr #0 !dbg !8 {
  %4 = getelementptr inbounds i8, ptr %2, i64 16384, !dbg !11
  br label %5, !dbg !11

5:                                                ; preds = %3, %89
  %6 = phi i64 [ 0, %3 ], [ %90, %89 ]
  %7 = shl nuw nsw i64 %6, 8, !dbg !12
  %8 = getelementptr i8, ptr %0, i64 %7, !dbg !12
  %9 = add nuw i64 %7, 256, !dbg !12
  %10 = getelementptr i8, ptr %0, i64 %9, !dbg !12
  %11 = getelementptr i8, ptr %1, i64 %7, !dbg !12
  %12 = getelementptr i8, ptr %1, i64 %9, !dbg !12
  %13 = icmp ult ptr %8, %12
  %14 = icmp ult ptr %11, %10
  %15 = and i1 %13, %14
  %16 = icmp ult ptr %8, %4
  %17 = icmp ugt ptr %10, %2
  %18 = and i1 %16, %17
  %19 = or i1 %15, %18
  %20 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 0
  %21 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 8
  %22 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 16
  %23 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 24
  %24 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 32
  %25 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 40
  %26 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 48
  %27 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 56
  br label %29, !dbg !12

28:                                               ; preds = %89
  ret void, !dbg !13

29:                                               ; preds = %5, %92
  %30 = phi i64 [ 0, %5 ], [ %93, %92 ]
  %31 = getelementptr inbounds [64 x [64 x float]], ptr %1, i64 0, i64 %6, i64 %30
  br i1 %19, label %95, label %32, !dbg !14

32:                                               ; preds = %29
  %33 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %34 = insertelement <8 x float> poison, float %33, i64 0, !dbg !23
  %35 = shufflevector <8 x float> %34, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %36 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 0, !dbg !23
  %37 = load <8 x float>, ptr %36, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %38 = load <8 x float>, ptr %20, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %39 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %35, <8 x float> %37, <8 x float> %38), !dbg !14
  store <8 x float> %39, ptr %20, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %40 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %41 = insertelement <8 x float> poison, float %40, i64 0, !dbg !23
  %42 = shufflevector <8 x float> %41, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %43 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 8, !dbg !23
  %44 = load <8 x float>, ptr %43, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %45 = load <8 x float>, ptr %21, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %46 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %42, <8 x float> %44, <8 x float> %45), !dbg !14
  store <8 x float> %46, ptr %21, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %47 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %48 = insertelement <8 x float> poison, float %47, i64 0, !dbg !23
  %49 = shufflevector <8 x float> %48, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %50 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 16, !dbg !23
  %51 = load <8 x float>, ptr %50, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %52 = load <8 x float>, ptr %22, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %53 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %49, <8 x float> %51, <8 x float> %52), !dbg !14
  store <8 x float> %53, ptr %22, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %54 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %55 = insertelement <8 x float> poison, float %54, i64 0, !dbg !23
  %56 = shufflevector <8 x float> %55, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %57 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 24, !dbg !23
  %58 = load <8 x float>, ptr %57, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %59 = load <8 x float>, ptr %23, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %60 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %56, <8 x float> %58, <8 x float> %59), !dbg !14
  store <8 x float> %60, ptr %23, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %61 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %62 = insertelement <8 x float> poison, float %61, i64 0, !dbg !23
  %63 = shufflevector <8 x float> %62, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %64 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 32, !dbg !23
  %65 = load <8 x float>, ptr %64, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %66 = load <8 x float>, ptr %24, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %67 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %63, <8 x float> %65, <8 x float> %66), !dbg !14
  store <8 x float> %67, ptr %24, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %68 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %69 = insertelement <8 x float> poison, float %68, i64 0, !dbg !23
  %70 = shufflevector <8 x float> %69, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %71 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 40, !dbg !23
  %72 = load <8 x float>, ptr %71, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %73 = load <8 x float>, ptr %25, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %74 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %70, <8 x float> %72, <8 x float> %73), !dbg !14
  store <8 x float> %74, ptr %25, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %75 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %76 = insertelement <8 x float> poison, float %75, i64 0, !dbg !23
  %77 = shufflevector <8 x float> %76, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %78 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 48, !dbg !23
  %79 = load <8 x float>, ptr %78, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %80 = load <8 x float>, ptr %26, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %81 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %77, <8 x float> %79, <8 x float> %80), !dbg !14
  store <8 x float> %81, ptr %26, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %82 = load float, ptr %31, align 4, !dbg !15, !tbaa !16, !alias.scope !20
  %83 = insertelement <8 x float> poison, float %82, i64 0, !dbg !23
  %84 = shufflevector <8 x float> %83, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !23
  %85 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 56, !dbg !23
  %86 = load <8 x float>, ptr %85, align 4, !dbg !23, !tbaa !16, !alias.scope !24
  %87 = load <8 x float>, ptr %27, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  %88 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %84, <8 x float> %86, <8 x float> %87), !dbg !14
  store <8 x float> %88, ptr %27, align 4, !dbg !26, !tbaa !16, !alias.scope !27, !noalias !29
  br label %92, !dbg !30

89:                                               ; preds = %92
  %90 = add nuw nsw i64 %6, 1, !dbg !31
  %91 = icmp eq i64 %90, 64, !dbg !32
  br i1 %91, label %28, label %5, !dbg !11, !llvm.loop !33

92:                                               ; preds = %95, %32
  %93 = add nuw nsw i64 %30, 1, !dbg !30
  %94 = icmp eq i64 %93, 64, !dbg !36
  br i1 %94, label %89, label %29, !dbg !12, !llvm.loop !37

95:                                               ; preds = %29, %95
  %96 = phi i64 [ %124, %95 ], [ 0, %29 ]
  %97 = load float, ptr %31, align 4, !dbg !15, !tbaa !16
  %98 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 %96, !dbg !23
  %99 = load float, ptr %98, align 4, !dbg !23, !tbaa !16
  %100 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 %96, !dbg !38
  %101 = load float, ptr %100, align 4, !dbg !26, !tbaa !16
  %102 = tail call float @llvm.fmuladd.f32(float %97, float %99, float %101), !dbg !26
  store float %102, ptr %100, align 4, !dbg !26, !tbaa !16
  %103 = or disjoint i64 %96, 1, !dbg !39
  %104 = load float, ptr %31, align 4, !dbg !15, !tbaa !16
  %105 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 %103, !dbg !23
  %106 = load float, ptr %105, align 4, !dbg !23, !tbaa !16
  %107 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 %103, !dbg !38
  %108 = load float, ptr %107, align 4, !dbg !26, !tbaa !16
  %109 = tail call float @llvm.fmuladd.f32(float %104, float %106, float %108), !dbg !26
  store float %109, ptr %107, align 4, !dbg !26, !tbaa !16
  %110 = or disjoint i64 %96, 2, !dbg !39
  %111 = load float, ptr %31, align 4, !dbg !15, !tbaa !16
  %112 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 %110, !dbg !23
  %113 = load float, ptr %112, align 4, !dbg !23, !tbaa !16
  %114 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 %110, !dbg !38
  %115 = load float, ptr %114, align 4, !dbg !26, !tbaa !16
  %116 = tail call float @llvm.fmuladd.f32(float %111, float %113, float %115), !dbg !26
  store float %116, ptr %114, align 4, !dbg !26, !tbaa !16
  %117 = or disjoint i64 %96, 3, !dbg !39
  %118 = load float, ptr %31, align 4, !dbg !15, !tbaa !16
  %119 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %30, i64 %117, !dbg !23
  %120 = load float, ptr %119, align 4, !dbg !23, !tbaa !16
  %121 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 %117, !dbg !38
  %122 = load float, ptr %121, align 4, !dbg !26, !tbaa !16
  %123 = tail call float @llvm.fmuladd.f32(float %118, float %120, float %122), !dbg !26
  store float %123, ptr %121, align 4, !dbg !26, !tbaa !16
  %124 = add nuw nsw i64 %96, 4, !dbg !39
  %125 = icmp eq i64 %124, 64, !dbg !40
  br i1 %125, label %92, label %95, !dbg !14, !llvm.loop !41
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z9transposePdPKdi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !43 {
  %4 = icmp sgt i32 %2, 0, !dbg !44
  br i1 %4, label %5, label %44, !dbg !45

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !45
  %7 = zext nneg i32 %2 to i64, !dbg !44
  %8 = icmp ult i32 %2, 4
  %9 = and i64 %7, 2147483644
  %10 = insertelement <4 x i64> poison, i64 %6, i64 0
  %11 = shufflevector <4 x i64> %10, <4 x i64> poison, <4 x i32> zeroinitializer
  %12 = icmp eq i64 %9, %7
  br label %13, !dbg !45

13:                                               ; preds = %5, %41
  %14 = phi i64 [ 0, %5 ], [ %42, %41 ]
  %15 = trunc i64 %14 to i32, !dbg !46
  %16 = mul i32 %15, %2, !dbg !46
  %17 = zext i32 %16 to i64, !dbg !46
  %18 = getelementptr double, ptr %1, i64 %17, !dbg !46
  %19 = getelementptr double, ptr %0, i64 %14, !dbg !46
  br i1 %8, label %31, label %20, !dbg !46

20:                                               ; preds = %13, %20
  %21 = phi i64 [ %27, %20 ], [ 0, %13 ], !dbg !47
  %22 = phi <4 x i64> [ %28, %20 ], [ <i64 0, i64 1, i64 2, i64 3>, %13 ]
  %23 = getelementptr double, ptr %18, i64 %21, !dbg !48
  %24 = load <4 x double>, ptr %23, align 8, !dbg !48, !tbaa !49
  %25 = mul nsw <4 x i64> %22, %11, !dbg !51
  %26 = getelementptr double, ptr %19, <4 x i64> %25, !dbg !51
  tail call void @llvm.masked.scatter.v4f64.v4p0(<4 x double> %24, <4 x ptr> %26, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>), !dbg !52, !tbaa !49
  %27 = add nuw i64 %21, 4, !dbg !47
  %28 = add <4 x i64> %22, <i64 4, i64 4, i64 4, i64 4>
  %29 = icmp eq i64 %27, %9, !dbg !47
  br i1 %29, label %30, label %20, !dbg !47, !llvm.loop !53

30:                                               ; preds = %20
  br i1 %12, label %41, label %31, !dbg !46

31:                                               ; preds = %13, %30
  %32 = phi i64 [ 0, %13 ], [ %9, %30 ]
  br label %33, !dbg !46

33:                                               ; preds = %31, %33
  %34 = phi i64 [ %39, %33 ], [ %32, %31 ]
  %35 = getelementptr double, ptr %18, i64 %34, !dbg !48
  %36 = load double, ptr %35, align 8, !dbg !48, !tbaa !49
  %37 = mul nsw i64 %34, %6, !dbg !51
  %38 = getelementptr double, ptr %19, i64 %37, !dbg !56
  store double %36, ptr %38, align 8, !dbg !52, !tbaa !49
  %39 = add nuw nsw i64 %34, 1, !dbg !47
  %40 = icmp eq i64 %39, %7, !dbg !57
  br i1 %40, label %41, label %33, !dbg !46, !llvm.loop !58

41:                                               ; preds = %33, %30
  %42 = add nuw nsw i64 %14, 1, !dbg !59
  %43 = icmp eq i64 %42, %7, !dbg !44
  br i1 %43, label %44, label %13, !dbg !45, !llvm.loop !60

44:                                               ; preds = %41, %3
  ret void, !dbg !61
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local noundef float @_Z7stencilPfPKfi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !62 {
  %4 = icmp sgt i32 %2, 2, !dbg !63
  br i1 %4, label %5, label %42, !dbg !64

5:                                                ; preds = %3
  %6 = add nsw i32 %2, -1, !dbg !64
  %7 = zext nneg i32 %6 to i64, !dbg !63
  %8 = add nsw i64 %7, -1, !dbg !64
  %9 = add nsw i64 %7, -2, !dbg !64
  %10 = and i64 %8, 3, !dbg !64
  %11 = icmp ult i64 %9, 3, !dbg !64
  br i1 %11, label %16, label %12, !dbg !64

12:                                               ; preds = %5
  %13 = and i64 %8, -4, !dbg !64
  %14 = getelementptr float, ptr %1, i64 2, !dbg !64
  %15 = getelementptr float, ptr %1, i64 3, !dbg !64
  br label %44, !dbg !64

16:                                               ; preds = %44, %5
  %17 = phi float [ undef, %5 ], [ %96, %44 ]
  %18 = phi i64 [ 1, %5 ], [ %98, %44 ]
  %19 = phi i64 [ 2, %5 ], [ %97, %44 ]
  %20 = phi float [ 0.000000e+00, %5 ], [ %96, %44 ]
  %21 = icmp eq i64 %10, 0, !dbg !64
  br i1 %21, label %42, label %22, !dbg !64

22:                                               ; preds = %16, %22
  %23 = phi i64 [ %39, %22 ], [ %18, %16 ]
  %24 = phi i64 [ %38, %22 ], [ %19, %16 ]
  %25 = phi float [ %37, %22 ], [ %20, %16 ]
  %26 = phi i64 [ %40, %22 ], [ 0, %16 ]
  %27 = getelementptr float, ptr %1, i64 %23, !dbg !65
  %28 = getelementptr float, ptr %27, i64 -1, !dbg !65
  %29 = load float, ptr %28, align 4, !dbg !65, !tbaa !16
  %30 = load float, ptr %27, align 4, !dbg !66, !tbaa !16
  %31 = fmul float %30, 5.000000e-01, !dbg !67
  %32 = tail call float @llvm.fmuladd.f32(float %29, float 2.500000e-01, float %31), !dbg !68
  %33 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !69
  %34 = load float, ptr %33, align 4, !dbg !69, !tbaa !16
  %35 = tail call float @llvm.fmuladd.f32(float %34, float 2.500000e-01, float %32), !dbg !70
  %36 = getelementptr inbounds float, ptr %0, i64 %23, !dbg !71
  store float %35, ptr %36, align 4, !dbg !72, !tbaa !16
  %37 = fadd float %25, %35, !dbg !73
  %38 = add nuw nsw i64 %24, 1, !dbg !74
  %39 = add nuw nsw i64 %23, 1, !dbg !64
  %40 = add i64 %26, 1, !dbg !64
  %41 = icmp eq i64 %40, %10, !dbg !64
  br i1 %41, label %42, label %22, !dbg !64, !llvm.loop !75

42:                                               ; preds = %16, %22, %3
  %43 = phi float [ 0.000000e+00, %3 ], [ %17, %16 ], [ %37, %22 ], !dbg !77
  ret float %43, !dbg !78

44:                                               ; preds = %44, %12
  %45 = phi i64 [ 1, %12 ], [ %98, %44 ]
  %46 = phi i64 [ 2, %12 ], [ %97, %44 ]
  %47 = phi float [ 0.000000e+00, %12 ], [ %96, %44 ]
  %48 = phi i64 [ 0, %12 ], [ %99, %44 ]
  %49 = getelementptr float, ptr %1, i64 %45, !dbg !65
  %50 = getelementptr float, ptr %49, i64 -1, !dbg !65
  %51 = load float, ptr %50, align 4, !dbg !65, !tbaa !16
  %52 = load float, ptr %49, align 4, !dbg !66, !tbaa !16
  %53 = fmul float %52, 5.000000e-01, !dbg !67
  %54 = tail call float @llvm.fmuladd.f32(float %51, float 2.500000e-01, float %53), !dbg !68
  %55 = getelementptr inbounds float, ptr %1, i64 %46, !dbg !69
  %56 = load float, ptr %55, align 4, !dbg !69, !tbaa !16
  %57 = tail call float @llvm.fmuladd.f32(float %56, float 2.500000e-01, float %54), !dbg !70
  %58 = getelementptr inbounds float, ptr %0, i64 %45, !dbg !71
  store float %57, ptr %58, align 4, !dbg !72, !tbaa !16
  %59 = fadd float %47, %57, !dbg !73
  %60 = or disjoint i64 %46, 1, !dbg !74
  %61 = add nuw nsw i64 %45, 1, !dbg !64
  %62 = getelementptr float, ptr %1, i64 %61, !dbg !65
  %63 = getelementptr float, ptr %1, i64 %45, !dbg !65
  %64 = load float, ptr %63, align 4, !dbg !65, !tbaa !16
  %65 = load float, ptr %62, align 4, !dbg !66, !tbaa !16
  %66 = fmul float %65, 5.000000e-01, !dbg !67
  %67 = tail call float @llvm.fmuladd.f32(float %64, float 2.500000e-01, float %66), !dbg !68
  %68 = getelementptr inbounds float, ptr %1, i64 %60, !dbg !69
  %69 = load float, ptr %68, align 4, !dbg !69, !tbaa !16
  %70 = tail call float @llvm.fmuladd.f32(float %69, float 2.500000e-01, float %67), !dbg !70
  %71 = getelementptr inbounds float, ptr %0, i64 %61, !dbg !71
  store float %70, ptr %71, align 4, !dbg !72, !tbaa !16
  %72 = fadd float %59, %70, !dbg !73
  %73 = add nuw nsw i64 %45, 2, !dbg !64
  %74 = getelementptr float, ptr %1, i64 %73, !dbg !65
  %75 = getelementptr float, ptr %74, i64 -1, !dbg !65
  %76 = load float, ptr %75, align 4, !dbg !65, !tbaa !16
  %77 = load float, ptr %74, align 4, !dbg !66, !tbaa !16
  %78 = fmul float %77, 5.000000e-01, !dbg !67
  %79 = tail call float @llvm.fmuladd.f32(float %76, float 2.500000e-01, float %78), !dbg !68
  %80 = getelementptr float, ptr %14, i64 %46, !dbg !69
  %81 = load float, ptr %80, align 4, !dbg !69, !tbaa !16
  %82 = tail call float @llvm.fmuladd.f32(float %81, float 2.500000e-01, float %79), !dbg !70
  %83 = getelementptr inbounds float, ptr %0, i64 %73, !dbg !71
  store float %82, ptr %83, align 4, !dbg !72, !tbaa !16
  %84 = fadd float %72, %82, !dbg !73
  %85 = add nuw nsw i64 %45, 3, !dbg !64
  %86 = getelementptr float, ptr %1, i64 %85, !dbg !65
  %87 = getelementptr float, ptr %86, i64 -1, !dbg !65
  %88 = load float, ptr %87, align 4, !dbg !65, !tbaa !16
  %89 = load float, ptr %86, align 4, !dbg !66, !tbaa !16
  %90 = fmul float %89, 5.000000e-01, !dbg !67
  %91 = tail call float @llvm.fmuladd.f32(float %88, float 2.500000e-01, float %90), !dbg !68
  %92 = getelementptr float, ptr %15, i64 %46, !dbg !69
  %93 = load float, ptr %92, align 4, !dbg !69, !tbaa !16
  %94 = tail call float @llvm.fmuladd.f32(float %93, float 2.500000e-01, float %91), !dbg !70
  %95 = getelementptr inbounds float, ptr %0, i64 %85, !dbg !71
  store float %94, ptr %95, align 4, !dbg !72, !tbaa !16
  %96 = fadd float %84, %94, !dbg !73
  %97 = add nuw nsw i64 %46, 4, !dbg !74
  %98 = add nuw nsw i64 %45, 4, !dbg !64
  %99 = add nuw i64 %48, 4, !dbg !64
  %100 = icmp eq i64 %99, %13, !dbg !64
  br i1 %100, label %16, label %44, !dbg !64, !llvm.loop !79
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(write)
declare void @llvm.masked.scatter.v4f64.v4p0(<4 x double>, <4 x ptr>, i32 immarg, <4 x i1>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(write) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v08_matmul.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "matmul", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 3, scope: !8)
!12 = !DILocation(line: 4, column: 5, scope: !8)
!13 = !DILocation(line: 6, column: 1, scope: !8)
!14 = !DILocation(line: 5, column: 7, scope: !8)
!15 = !DILocation(line: 5, column: 46, scope: !8)
!16 = !{!17, !17, i64 0}
!17 = !{!"float", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !{!21}
!21 = distinct !{!21, !22}
!22 = distinct !{!22, !"LVerDomain"}
!23 = !DILocation(line: 5, column: 56, scope: !8)
!24 = !{!25}
!25 = distinct !{!25, !22}
!26 = !DILocation(line: 5, column: 43, scope: !8)
!27 = !{!28}
!28 = distinct !{!28, !22}
!29 = !{!21, !25}
!30 = !DILocation(line: 4, column: 28, scope: !8)
!31 = !DILocation(line: 3, column: 26, scope: !8)
!32 = !DILocation(line: 3, column: 21, scope: !8)
!33 = distinct !{!33, !11, !34, !35}
!34 = !DILocation(line: 5, column: 62, scope: !8)
!35 = !{!"llvm.loop.mustprogress"}
!36 = !DILocation(line: 4, column: 23, scope: !8)
!37 = distinct !{!37, !12, !34, !35}
!38 = !DILocation(line: 5, column: 35, scope: !8)
!39 = !DILocation(line: 5, column: 30, scope: !8)
!40 = !DILocation(line: 5, column: 25, scope: !8)
!41 = distinct !{!41, !14, !34, !35, !42}
!42 = !{!"llvm.loop.isvectorized", i32 1}
!43 = distinct !DISubprogram(name: "transpose", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = !DILocation(line: 8, column: 21, scope: !43)
!45 = !DILocation(line: 8, column: 3, scope: !43)
!46 = !DILocation(line: 8, column: 31, scope: !43)
!47 = !DILocation(line: 8, column: 54, scope: !43)
!48 = !DILocation(line: 8, column: 74, scope: !43)
!49 = !{!50, !50, i64 0}
!50 = !{!"double", !18, i64 0}
!51 = !DILocation(line: 8, column: 63, scope: !43)
!52 = !DILocation(line: 8, column: 72, scope: !43)
!53 = distinct !{!53, !46, !54, !35, !42, !55}
!54 = !DILocation(line: 8, column: 85, scope: !43)
!55 = !{!"llvm.loop.unroll.runtime.disable"}
!56 = !DILocation(line: 8, column: 59, scope: !43)
!57 = !DILocation(line: 8, column: 49, scope: !43)
!58 = distinct !{!58, !46, !54, !35, !55, !42}
!59 = !DILocation(line: 8, column: 26, scope: !43)
!60 = distinct !{!60, !45, !54, !35}
!61 = !DILocation(line: 9, column: 1, scope: !43)
!62 = distinct !DISubprogram(name: "stencil", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 12, column: 25, scope: !62)
!64 = !DILocation(line: 12, column: 3, scope: !62)
!65 = !DILocation(line: 12, column: 52, scope: !62)
!66 = !DILocation(line: 12, column: 70, scope: !62)
!67 = !DILocation(line: 12, column: 68, scope: !62)
!68 = !DILocation(line: 12, column: 61, scope: !62)
!69 = !DILocation(line: 12, column: 85, scope: !62)
!70 = !DILocation(line: 12, column: 75, scope: !62)
!71 = !DILocation(line: 12, column: 37, scope: !62)
!72 = !DILocation(line: 12, column: 42, scope: !62)
!73 = !DILocation(line: 12, column: 97, scope: !62)
!74 = !DILocation(line: 12, column: 21, scope: !62)
!75 = distinct !{!75, !76}
!76 = !{!"llvm.loop.unroll.disable"}
!77 = !DILocation(line: 0, scope: !62)
!78 = !DILocation(line: 13, column: 3, scope: !62)
!79 = distinct !{!79, !64, !80, !35}
!80 = !DILocation(line: 12, column: 106, scope: !62)
