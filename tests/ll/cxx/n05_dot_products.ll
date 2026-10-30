; ModuleID = 'n05_dot_products.cpp'
source_filename = "n05_dot_products.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z11n05_dot_f32PKfS0_i(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %28, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = and i64 %6, 7, !dbg !12
  %8 = icmp ult i32 %2, 8, !dbg !12
  br i1 %8, label %11, label %9, !dbg !12

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483640, !dbg !12
  br label %30, !dbg !12

11:                                               ; preds = %30, %5
  %12 = phi float [ undef, %5 ], [ %80, %30 ]
  %13 = phi i64 [ 0, %5 ], [ %81, %30 ]
  %14 = phi float [ 0.000000e+00, %5 ], [ %80, %30 ]
  %15 = icmp eq i64 %7, 0, !dbg !12
  br i1 %15, label %28, label %16, !dbg !12

16:                                               ; preds = %11, %16
  %17 = phi i64 [ %25, %16 ], [ %13, %11 ]
  %18 = phi float [ %24, %16 ], [ %14, %11 ]
  %19 = phi i64 [ %26, %16 ], [ 0, %11 ]
  %20 = getelementptr inbounds float, ptr %0, i64 %17, !dbg !13
  %21 = load float, ptr %20, align 4, !dbg !13, !tbaa !14
  %22 = getelementptr inbounds float, ptr %1, i64 %17, !dbg !18
  %23 = load float, ptr %22, align 4, !dbg !18, !tbaa !14
  %24 = tail call noundef float @llvm.fma.f32(float %21, float %23, float %18), !dbg !19
  %25 = add nuw nsw i64 %17, 1, !dbg !23
  %26 = add i64 %19, 1, !dbg !12
  %27 = icmp eq i64 %26, %7, !dbg !12
  br i1 %27, label %28, label %16, !dbg !12, !llvm.loop !24

28:                                               ; preds = %11, %16, %3
  %29 = phi float [ 0.000000e+00, %3 ], [ %12, %11 ], [ %24, %16 ], !dbg !26
  ret float %29, !dbg !27

30:                                               ; preds = %30, %9
  %31 = phi i64 [ 0, %9 ], [ %81, %30 ]
  %32 = phi float [ 0.000000e+00, %9 ], [ %80, %30 ]
  %33 = phi i64 [ 0, %9 ], [ %82, %30 ]
  %34 = getelementptr inbounds float, ptr %0, i64 %31, !dbg !13
  %35 = load float, ptr %34, align 4, !dbg !13, !tbaa !14
  %36 = getelementptr inbounds float, ptr %1, i64 %31, !dbg !18
  %37 = load float, ptr %36, align 4, !dbg !18, !tbaa !14
  %38 = tail call noundef float @llvm.fma.f32(float %35, float %37, float %32), !dbg !19
  %39 = or disjoint i64 %31, 1, !dbg !23
  %40 = getelementptr inbounds float, ptr %0, i64 %39, !dbg !13
  %41 = load float, ptr %40, align 4, !dbg !13, !tbaa !14
  %42 = getelementptr inbounds float, ptr %1, i64 %39, !dbg !18
  %43 = load float, ptr %42, align 4, !dbg !18, !tbaa !14
  %44 = tail call noundef float @llvm.fma.f32(float %41, float %43, float %38), !dbg !19
  %45 = or disjoint i64 %31, 2, !dbg !23
  %46 = getelementptr inbounds float, ptr %0, i64 %45, !dbg !13
  %47 = load float, ptr %46, align 4, !dbg !13, !tbaa !14
  %48 = getelementptr inbounds float, ptr %1, i64 %45, !dbg !18
  %49 = load float, ptr %48, align 4, !dbg !18, !tbaa !14
  %50 = tail call noundef float @llvm.fma.f32(float %47, float %49, float %44), !dbg !19
  %51 = or disjoint i64 %31, 3, !dbg !23
  %52 = getelementptr inbounds float, ptr %0, i64 %51, !dbg !13
  %53 = load float, ptr %52, align 4, !dbg !13, !tbaa !14
  %54 = getelementptr inbounds float, ptr %1, i64 %51, !dbg !18
  %55 = load float, ptr %54, align 4, !dbg !18, !tbaa !14
  %56 = tail call noundef float @llvm.fma.f32(float %53, float %55, float %50), !dbg !19
  %57 = or disjoint i64 %31, 4, !dbg !23
  %58 = getelementptr inbounds float, ptr %0, i64 %57, !dbg !13
  %59 = load float, ptr %58, align 4, !dbg !13, !tbaa !14
  %60 = getelementptr inbounds float, ptr %1, i64 %57, !dbg !18
  %61 = load float, ptr %60, align 4, !dbg !18, !tbaa !14
  %62 = tail call noundef float @llvm.fma.f32(float %59, float %61, float %56), !dbg !19
  %63 = or disjoint i64 %31, 5, !dbg !23
  %64 = getelementptr inbounds float, ptr %0, i64 %63, !dbg !13
  %65 = load float, ptr %64, align 4, !dbg !13, !tbaa !14
  %66 = getelementptr inbounds float, ptr %1, i64 %63, !dbg !18
  %67 = load float, ptr %66, align 4, !dbg !18, !tbaa !14
  %68 = tail call noundef float @llvm.fma.f32(float %65, float %67, float %62), !dbg !19
  %69 = or disjoint i64 %31, 6, !dbg !23
  %70 = getelementptr inbounds float, ptr %0, i64 %69, !dbg !13
  %71 = load float, ptr %70, align 4, !dbg !13, !tbaa !14
  %72 = getelementptr inbounds float, ptr %1, i64 %69, !dbg !18
  %73 = load float, ptr %72, align 4, !dbg !18, !tbaa !14
  %74 = tail call noundef float @llvm.fma.f32(float %71, float %73, float %68), !dbg !19
  %75 = or disjoint i64 %31, 7, !dbg !23
  %76 = getelementptr inbounds float, ptr %0, i64 %75, !dbg !13
  %77 = load float, ptr %76, align 4, !dbg !13, !tbaa !14
  %78 = getelementptr inbounds float, ptr %1, i64 %75, !dbg !18
  %79 = load float, ptr %78, align 4, !dbg !18, !tbaa !14
  %80 = tail call noundef float @llvm.fma.f32(float %77, float %79, float %74), !dbg !19
  %81 = add nuw nsw i64 %31, 8, !dbg !23
  %82 = add i64 %33, 8, !dbg !12
  %83 = icmp eq i64 %82, %10, !dbg !12
  br i1 %83, label %11, label %30, !dbg !12, !llvm.loop !28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z22n05_dot_f64_interleavePKdS0_i(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !31 {
  %4 = icmp sgt i32 %2, 0, !dbg !32
  br i1 %4, label %5, label %26, !dbg !33

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !32
  %7 = icmp ult i32 %2, 4, !dbg !33
  br i1 %7, label %23, label %8, !dbg !33

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !33
  br label %10, !dbg !33

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %18, %10 ], !dbg !34
  %12 = phi <4 x double> [ <double 0.000000e+00, double -0.000000e+00, double -0.000000e+00, double -0.000000e+00>, %8 ], [ %17, %10 ]
  %13 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !35
  %14 = load <4 x double>, ptr %13, align 8, !dbg !35, !tbaa !36
  %15 = getelementptr inbounds double, ptr %1, i64 %11, !dbg !38
  %16 = load <4 x double>, ptr %15, align 8, !dbg !38, !tbaa !36
  %17 = tail call reassoc <4 x double> @llvm.fmuladd.v4f64(<4 x double> %14, <4 x double> %16, <4 x double> %12), !dbg !39
  %18 = add nuw i64 %11, 4, !dbg !34
  %19 = icmp eq i64 %18, %9, !dbg !34
  br i1 %19, label %20, label %10, !dbg !34, !llvm.loop !40

20:                                               ; preds = %10
  %21 = tail call reassoc double @llvm.vector.reduce.fadd.v4f64(double -0.000000e+00, <4 x double> %17), !dbg !33
  %22 = icmp eq i64 %9, %6, !dbg !33
  br i1 %22, label %26, label %23, !dbg !33

23:                                               ; preds = %5, %20
  %24 = phi i64 [ 0, %5 ], [ %9, %20 ]
  %25 = phi double [ 0.000000e+00, %5 ], [ %21, %20 ]
  br label %28, !dbg !33

26:                                               ; preds = %28, %20, %3
  %27 = phi double [ 0.000000e+00, %3 ], [ %21, %20 ], [ %35, %28 ], !dbg !44
  ret double %27, !dbg !45

28:                                               ; preds = %23, %28
  %29 = phi i64 [ %36, %28 ], [ %24, %23 ]
  %30 = phi double [ %35, %28 ], [ %25, %23 ]
  %31 = getelementptr inbounds double, ptr %0, i64 %29, !dbg !35
  %32 = load double, ptr %31, align 8, !dbg !35, !tbaa !36
  %33 = getelementptr inbounds double, ptr %1, i64 %29, !dbg !38
  %34 = load double, ptr %33, align 8, !dbg !38, !tbaa !36
  %35 = tail call reassoc double @llvm.fmuladd.f64(double %32, double %34, double %30), !dbg !39
  %36 = add nuw nsw i64 %29, 1, !dbg !34
  %37 = icmp eq i64 %36, %6, !dbg !32
  br i1 %37, label %26, label %28, !dbg !33, !llvm.loop !46
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z12n05_dot_u8i8PKhPKai(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !47 {
  %4 = icmp sgt i32 %2, 0, !dbg !48
  br i1 %4, label %5, label %29, !dbg !49

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !48
  %7 = icmp ult i32 %2, 8, !dbg !49
  br i1 %7, label %26, label %8, !dbg !49

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !49
  br label %10, !dbg !49

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ], !dbg !50
  %12 = phi <8 x i32> [ zeroinitializer, %8 ], [ %20, %10 ]
  %13 = getelementptr inbounds i8, ptr %0, i64 %11, !dbg !51
  %14 = load <8 x i8>, ptr %13, align 1, !dbg !51, !tbaa !52
  %15 = zext <8 x i8> %14 to <8 x i32>, !dbg !51
  %16 = getelementptr inbounds i8, ptr %1, i64 %11, !dbg !53
  %17 = load <8 x i8>, ptr %16, align 1, !dbg !53, !tbaa !52
  %18 = sext <8 x i8> %17 to <8 x i32>, !dbg !53
  %19 = mul nsw <8 x i32> %18, %15, !dbg !54
  %20 = add <8 x i32> %19, %12, !dbg !55
  %21 = add nuw i64 %11, 8, !dbg !50
  %22 = icmp eq i64 %21, %9, !dbg !50
  br i1 %22, label %23, label %10, !dbg !50, !llvm.loop !56

23:                                               ; preds = %10
  %24 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %20), !dbg !49
  %25 = icmp eq i64 %9, %6, !dbg !49
  br i1 %25, label %29, label %26, !dbg !49

26:                                               ; preds = %5, %23
  %27 = phi i64 [ 0, %5 ], [ %9, %23 ]
  %28 = phi i32 [ 0, %5 ], [ %24, %23 ]
  br label %31, !dbg !49

29:                                               ; preds = %31, %23, %3
  %30 = phi i32 [ 0, %3 ], [ %24, %23 ], [ %41, %31 ], !dbg !58
  ret i32 %30, !dbg !59

31:                                               ; preds = %26, %31
  %32 = phi i64 [ %42, %31 ], [ %27, %26 ]
  %33 = phi i32 [ %41, %31 ], [ %28, %26 ]
  %34 = getelementptr inbounds i8, ptr %0, i64 %32, !dbg !51
  %35 = load i8, ptr %34, align 1, !dbg !51, !tbaa !52
  %36 = zext i8 %35 to i32, !dbg !51
  %37 = getelementptr inbounds i8, ptr %1, i64 %32, !dbg !53
  %38 = load i8, ptr %37, align 1, !dbg !53, !tbaa !52
  %39 = sext i8 %38 to i32, !dbg !53
  %40 = mul nsw i32 %39, %36, !dbg !54
  %41 = add nsw i32 %40, %33, !dbg !55
  %42 = add nuw nsw i64 %32, 1, !dbg !50
  %43 = icmp eq i64 %42, %6, !dbg !48
  br i1 %43, label %29, label %31, !dbg !49, !llvm.loop !60
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z15n05_dot_i32_i64PKiS0_i(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !61 {
  %4 = icmp sgt i32 %2, 0, !dbg !62
  br i1 %4, label %5, label %29, !dbg !63

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !62
  %7 = icmp ult i32 %2, 4, !dbg !63
  br i1 %7, label %26, label %8, !dbg !63

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !63
  br label %10, !dbg !63

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ], !dbg !64
  %12 = phi <4 x i64> [ zeroinitializer, %8 ], [ %20, %10 ]
  %13 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !65
  %14 = load <4 x i32>, ptr %13, align 4, !dbg !65, !tbaa !66
  %15 = sext <4 x i32> %14 to <4 x i64>, !dbg !65
  %16 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !68
  %17 = load <4 x i32>, ptr %16, align 4, !dbg !68, !tbaa !66
  %18 = sext <4 x i32> %17 to <4 x i64>, !dbg !68
  %19 = mul nsw <4 x i64> %18, %15, !dbg !69
  %20 = add <4 x i64> %19, %12, !dbg !70
  %21 = add nuw i64 %11, 4, !dbg !64
  %22 = icmp eq i64 %21, %9, !dbg !64
  br i1 %22, label %23, label %10, !dbg !64, !llvm.loop !71

23:                                               ; preds = %10
  %24 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %20), !dbg !63
  %25 = icmp eq i64 %9, %6, !dbg !63
  br i1 %25, label %29, label %26, !dbg !63

26:                                               ; preds = %5, %23
  %27 = phi i64 [ 0, %5 ], [ %9, %23 ]
  %28 = phi i64 [ 0, %5 ], [ %24, %23 ]
  br label %31, !dbg !63

29:                                               ; preds = %31, %23, %3
  %30 = phi i64 [ 0, %3 ], [ %24, %23 ], [ %41, %31 ], !dbg !73
  ret i64 %30, !dbg !74

31:                                               ; preds = %26, %31
  %32 = phi i64 [ %42, %31 ], [ %27, %26 ]
  %33 = phi i64 [ %41, %31 ], [ %28, %26 ]
  %34 = getelementptr inbounds i32, ptr %0, i64 %32, !dbg !65
  %35 = load i32, ptr %34, align 4, !dbg !65, !tbaa !66
  %36 = sext i32 %35 to i64, !dbg !65
  %37 = getelementptr inbounds i32, ptr %1, i64 %32, !dbg !68
  %38 = load i32, ptr %37, align 4, !dbg !68, !tbaa !66
  %39 = sext i32 %38 to i64, !dbg !68
  %40 = mul nsw i64 %39, %36, !dbg !69
  %41 = add nsw i64 %40, %33, !dbg !70
  %42 = add nuw nsw i64 %32, 1, !dbg !64
  %43 = icmp eq i64 %42, %6, !dbg !62
  br i1 %43, label %29, label %31, !dbg !63, !llvm.loop !75
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z13n05_dot_mixedPKfPKsi(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !76 {
  %4 = icmp sgt i32 %2, 0, !dbg !77
  br i1 %4, label %5, label %28, !dbg !78

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !77
  %7 = icmp ult i32 %2, 4, !dbg !78
  br i1 %7, label %25, label %8, !dbg !78

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !78
  br label %10, !dbg !78

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %20, %10 ], !dbg !79
  %12 = phi <4 x double> [ <double 0.000000e+00, double -0.000000e+00, double -0.000000e+00, double -0.000000e+00>, %8 ], [ %19, %10 ]
  %13 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !80
  %14 = load <4 x float>, ptr %13, align 4, !dbg !80, !tbaa !14
  %15 = fpext <4 x float> %14 to <4 x double>, !dbg !80
  %16 = getelementptr inbounds i16, ptr %1, i64 %11, !dbg !81
  %17 = load <4 x i16>, ptr %16, align 2, !dbg !81, !tbaa !82
  %18 = sitofp <4 x i16> %17 to <4 x double>, !dbg !81
  %19 = tail call reassoc <4 x double> @llvm.fmuladd.v4f64(<4 x double> %15, <4 x double> %18, <4 x double> %12), !dbg !84
  %20 = add nuw i64 %11, 4, !dbg !79
  %21 = icmp eq i64 %20, %9, !dbg !79
  br i1 %21, label %22, label %10, !dbg !79, !llvm.loop !85

22:                                               ; preds = %10
  %23 = tail call reassoc double @llvm.vector.reduce.fadd.v4f64(double -0.000000e+00, <4 x double> %19), !dbg !78
  %24 = icmp eq i64 %9, %6, !dbg !78
  br i1 %24, label %28, label %25, !dbg !78

25:                                               ; preds = %5, %22
  %26 = phi i64 [ 0, %5 ], [ %9, %22 ]
  %27 = phi double [ 0.000000e+00, %5 ], [ %23, %22 ]
  br label %30, !dbg !78

28:                                               ; preds = %30, %22, %3
  %29 = phi double [ 0.000000e+00, %3 ], [ %23, %22 ], [ %39, %30 ], !dbg !87
  ret double %29, !dbg !88

30:                                               ; preds = %25, %30
  %31 = phi i64 [ %40, %30 ], [ %26, %25 ]
  %32 = phi double [ %39, %30 ], [ %27, %25 ]
  %33 = getelementptr inbounds float, ptr %0, i64 %31, !dbg !80
  %34 = load float, ptr %33, align 4, !dbg !80, !tbaa !14
  %35 = fpext float %34 to double, !dbg !80
  %36 = getelementptr inbounds i16, ptr %1, i64 %31, !dbg !81
  %37 = load i16, ptr %36, align 2, !dbg !81, !tbaa !82
  %38 = sitofp i16 %37 to double, !dbg !81
  %39 = tail call reassoc double @llvm.fmuladd.f64(double %35, double %38, double %32), !dbg !84
  %40 = add nuw nsw i64 %31, 1, !dbg !79
  %41 = icmp eq i64 %40, %6, !dbg !77
  br i1 %41, label %28, label %30, !dbg !78, !llvm.loop !89
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z15n05_dot_fixed64RA64_KfS1_(ptr nocapture noundef nonnull readonly align 4 dereferenceable(256) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(256) %1) local_unnamed_addr #0 !dbg !90 {
  %3 = load float, ptr %0, align 4, !dbg !91, !tbaa !14
  %4 = load float, ptr %1, align 4, !dbg !92, !tbaa !14
  %5 = tail call reassoc float @llvm.fmuladd.f32(float %3, float %4, float 0.000000e+00), !dbg !93
  %6 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 1, !dbg !91
  %7 = load float, ptr %6, align 4, !dbg !91, !tbaa !14
  %8 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 1, !dbg !92
  %9 = load float, ptr %8, align 4, !dbg !92, !tbaa !14
  %10 = tail call reassoc float @llvm.fmuladd.f32(float %7, float %9, float %5), !dbg !93
  %11 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 2, !dbg !91
  %12 = load float, ptr %11, align 4, !dbg !91, !tbaa !14
  %13 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 2, !dbg !92
  %14 = load float, ptr %13, align 4, !dbg !92, !tbaa !14
  %15 = tail call reassoc float @llvm.fmuladd.f32(float %12, float %14, float %10), !dbg !93
  %16 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 3, !dbg !91
  %17 = load float, ptr %16, align 4, !dbg !91, !tbaa !14
  %18 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 3, !dbg !92
  %19 = load float, ptr %18, align 4, !dbg !92, !tbaa !14
  %20 = tail call reassoc float @llvm.fmuladd.f32(float %17, float %19, float %15), !dbg !93
  %21 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 4, !dbg !91
  %22 = load float, ptr %21, align 4, !dbg !91, !tbaa !14
  %23 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 4, !dbg !92
  %24 = load float, ptr %23, align 4, !dbg !92, !tbaa !14
  %25 = tail call reassoc float @llvm.fmuladd.f32(float %22, float %24, float %20), !dbg !93
  %26 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 5, !dbg !91
  %27 = load float, ptr %26, align 4, !dbg !91, !tbaa !14
  %28 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 5, !dbg !92
  %29 = load float, ptr %28, align 4, !dbg !92, !tbaa !14
  %30 = tail call reassoc float @llvm.fmuladd.f32(float %27, float %29, float %25), !dbg !93
  %31 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 6, !dbg !91
  %32 = load float, ptr %31, align 4, !dbg !91, !tbaa !14
  %33 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 6, !dbg !92
  %34 = load float, ptr %33, align 4, !dbg !92, !tbaa !14
  %35 = tail call reassoc float @llvm.fmuladd.f32(float %32, float %34, float %30), !dbg !93
  %36 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 7, !dbg !91
  %37 = load float, ptr %36, align 4, !dbg !91, !tbaa !14
  %38 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 7, !dbg !92
  %39 = load float, ptr %38, align 4, !dbg !92, !tbaa !14
  %40 = tail call reassoc float @llvm.fmuladd.f32(float %37, float %39, float %35), !dbg !93
  %41 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 8, !dbg !91
  %42 = load float, ptr %41, align 4, !dbg !91, !tbaa !14
  %43 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 8, !dbg !92
  %44 = load float, ptr %43, align 4, !dbg !92, !tbaa !14
  %45 = tail call reassoc float @llvm.fmuladd.f32(float %42, float %44, float %40), !dbg !93
  %46 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 9, !dbg !91
  %47 = load float, ptr %46, align 4, !dbg !91, !tbaa !14
  %48 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 9, !dbg !92
  %49 = load float, ptr %48, align 4, !dbg !92, !tbaa !14
  %50 = tail call reassoc float @llvm.fmuladd.f32(float %47, float %49, float %45), !dbg !93
  %51 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 10, !dbg !91
  %52 = load float, ptr %51, align 4, !dbg !91, !tbaa !14
  %53 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 10, !dbg !92
  %54 = load float, ptr %53, align 4, !dbg !92, !tbaa !14
  %55 = tail call reassoc float @llvm.fmuladd.f32(float %52, float %54, float %50), !dbg !93
  %56 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 11, !dbg !91
  %57 = load float, ptr %56, align 4, !dbg !91, !tbaa !14
  %58 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 11, !dbg !92
  %59 = load float, ptr %58, align 4, !dbg !92, !tbaa !14
  %60 = tail call reassoc float @llvm.fmuladd.f32(float %57, float %59, float %55), !dbg !93
  %61 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 12, !dbg !91
  %62 = load float, ptr %61, align 4, !dbg !91, !tbaa !14
  %63 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 12, !dbg !92
  %64 = load float, ptr %63, align 4, !dbg !92, !tbaa !14
  %65 = tail call reassoc float @llvm.fmuladd.f32(float %62, float %64, float %60), !dbg !93
  %66 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 13, !dbg !91
  %67 = load float, ptr %66, align 4, !dbg !91, !tbaa !14
  %68 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 13, !dbg !92
  %69 = load float, ptr %68, align 4, !dbg !92, !tbaa !14
  %70 = tail call reassoc float @llvm.fmuladd.f32(float %67, float %69, float %65), !dbg !93
  %71 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 14, !dbg !91
  %72 = load float, ptr %71, align 4, !dbg !91, !tbaa !14
  %73 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 14, !dbg !92
  %74 = load float, ptr %73, align 4, !dbg !92, !tbaa !14
  %75 = tail call reassoc float @llvm.fmuladd.f32(float %72, float %74, float %70), !dbg !93
  %76 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 15, !dbg !91
  %77 = load float, ptr %76, align 4, !dbg !91, !tbaa !14
  %78 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 15, !dbg !92
  %79 = load float, ptr %78, align 4, !dbg !92, !tbaa !14
  %80 = tail call reassoc float @llvm.fmuladd.f32(float %77, float %79, float %75), !dbg !93
  %81 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 16, !dbg !91
  %82 = load float, ptr %81, align 4, !dbg !91, !tbaa !14
  %83 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 16, !dbg !92
  %84 = load float, ptr %83, align 4, !dbg !92, !tbaa !14
  %85 = tail call reassoc float @llvm.fmuladd.f32(float %82, float %84, float %80), !dbg !93
  %86 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 17, !dbg !91
  %87 = load float, ptr %86, align 4, !dbg !91, !tbaa !14
  %88 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 17, !dbg !92
  %89 = load float, ptr %88, align 4, !dbg !92, !tbaa !14
  %90 = tail call reassoc float @llvm.fmuladd.f32(float %87, float %89, float %85), !dbg !93
  %91 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 18, !dbg !91
  %92 = load float, ptr %91, align 4, !dbg !91, !tbaa !14
  %93 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 18, !dbg !92
  %94 = load float, ptr %93, align 4, !dbg !92, !tbaa !14
  %95 = tail call reassoc float @llvm.fmuladd.f32(float %92, float %94, float %90), !dbg !93
  %96 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 19, !dbg !91
  %97 = load float, ptr %96, align 4, !dbg !91, !tbaa !14
  %98 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 19, !dbg !92
  %99 = load float, ptr %98, align 4, !dbg !92, !tbaa !14
  %100 = tail call reassoc float @llvm.fmuladd.f32(float %97, float %99, float %95), !dbg !93
  %101 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 20, !dbg !91
  %102 = load float, ptr %101, align 4, !dbg !91, !tbaa !14
  %103 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 20, !dbg !92
  %104 = load float, ptr %103, align 4, !dbg !92, !tbaa !14
  %105 = tail call reassoc float @llvm.fmuladd.f32(float %102, float %104, float %100), !dbg !93
  %106 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 21, !dbg !91
  %107 = load float, ptr %106, align 4, !dbg !91, !tbaa !14
  %108 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 21, !dbg !92
  %109 = load float, ptr %108, align 4, !dbg !92, !tbaa !14
  %110 = tail call reassoc float @llvm.fmuladd.f32(float %107, float %109, float %105), !dbg !93
  %111 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 22, !dbg !91
  %112 = load float, ptr %111, align 4, !dbg !91, !tbaa !14
  %113 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 22, !dbg !92
  %114 = load float, ptr %113, align 4, !dbg !92, !tbaa !14
  %115 = tail call reassoc float @llvm.fmuladd.f32(float %112, float %114, float %110), !dbg !93
  %116 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 23, !dbg !91
  %117 = load float, ptr %116, align 4, !dbg !91, !tbaa !14
  %118 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 23, !dbg !92
  %119 = load float, ptr %118, align 4, !dbg !92, !tbaa !14
  %120 = tail call reassoc float @llvm.fmuladd.f32(float %117, float %119, float %115), !dbg !93
  %121 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 24, !dbg !91
  %122 = load float, ptr %121, align 4, !dbg !91, !tbaa !14
  %123 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 24, !dbg !92
  %124 = load float, ptr %123, align 4, !dbg !92, !tbaa !14
  %125 = tail call reassoc float @llvm.fmuladd.f32(float %122, float %124, float %120), !dbg !93
  %126 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 25, !dbg !91
  %127 = load float, ptr %126, align 4, !dbg !91, !tbaa !14
  %128 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 25, !dbg !92
  %129 = load float, ptr %128, align 4, !dbg !92, !tbaa !14
  %130 = tail call reassoc float @llvm.fmuladd.f32(float %127, float %129, float %125), !dbg !93
  %131 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 26, !dbg !91
  %132 = load float, ptr %131, align 4, !dbg !91, !tbaa !14
  %133 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 26, !dbg !92
  %134 = load float, ptr %133, align 4, !dbg !92, !tbaa !14
  %135 = tail call reassoc float @llvm.fmuladd.f32(float %132, float %134, float %130), !dbg !93
  %136 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 27, !dbg !91
  %137 = load float, ptr %136, align 4, !dbg !91, !tbaa !14
  %138 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 27, !dbg !92
  %139 = load float, ptr %138, align 4, !dbg !92, !tbaa !14
  %140 = tail call reassoc float @llvm.fmuladd.f32(float %137, float %139, float %135), !dbg !93
  %141 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 28, !dbg !91
  %142 = load float, ptr %141, align 4, !dbg !91, !tbaa !14
  %143 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 28, !dbg !92
  %144 = load float, ptr %143, align 4, !dbg !92, !tbaa !14
  %145 = tail call reassoc float @llvm.fmuladd.f32(float %142, float %144, float %140), !dbg !93
  %146 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 29, !dbg !91
  %147 = load float, ptr %146, align 4, !dbg !91, !tbaa !14
  %148 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 29, !dbg !92
  %149 = load float, ptr %148, align 4, !dbg !92, !tbaa !14
  %150 = tail call reassoc float @llvm.fmuladd.f32(float %147, float %149, float %145), !dbg !93
  %151 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 30, !dbg !91
  %152 = load float, ptr %151, align 4, !dbg !91, !tbaa !14
  %153 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 30, !dbg !92
  %154 = load float, ptr %153, align 4, !dbg !92, !tbaa !14
  %155 = tail call reassoc float @llvm.fmuladd.f32(float %152, float %154, float %150), !dbg !93
  %156 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 31, !dbg !91
  %157 = load float, ptr %156, align 4, !dbg !91, !tbaa !14
  %158 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 31, !dbg !92
  %159 = load float, ptr %158, align 4, !dbg !92, !tbaa !14
  %160 = tail call reassoc float @llvm.fmuladd.f32(float %157, float %159, float %155), !dbg !93
  %161 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 32, !dbg !91
  %162 = load float, ptr %161, align 4, !dbg !91, !tbaa !14
  %163 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 32, !dbg !92
  %164 = load float, ptr %163, align 4, !dbg !92, !tbaa !14
  %165 = tail call reassoc float @llvm.fmuladd.f32(float %162, float %164, float %160), !dbg !93
  %166 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 33, !dbg !91
  %167 = load float, ptr %166, align 4, !dbg !91, !tbaa !14
  %168 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 33, !dbg !92
  %169 = load float, ptr %168, align 4, !dbg !92, !tbaa !14
  %170 = tail call reassoc float @llvm.fmuladd.f32(float %167, float %169, float %165), !dbg !93
  %171 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 34, !dbg !91
  %172 = load float, ptr %171, align 4, !dbg !91, !tbaa !14
  %173 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 34, !dbg !92
  %174 = load float, ptr %173, align 4, !dbg !92, !tbaa !14
  %175 = tail call reassoc float @llvm.fmuladd.f32(float %172, float %174, float %170), !dbg !93
  %176 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 35, !dbg !91
  %177 = load float, ptr %176, align 4, !dbg !91, !tbaa !14
  %178 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 35, !dbg !92
  %179 = load float, ptr %178, align 4, !dbg !92, !tbaa !14
  %180 = tail call reassoc float @llvm.fmuladd.f32(float %177, float %179, float %175), !dbg !93
  %181 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 36, !dbg !91
  %182 = load float, ptr %181, align 4, !dbg !91, !tbaa !14
  %183 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 36, !dbg !92
  %184 = load float, ptr %183, align 4, !dbg !92, !tbaa !14
  %185 = tail call reassoc float @llvm.fmuladd.f32(float %182, float %184, float %180), !dbg !93
  %186 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 37, !dbg !91
  %187 = load float, ptr %186, align 4, !dbg !91, !tbaa !14
  %188 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 37, !dbg !92
  %189 = load float, ptr %188, align 4, !dbg !92, !tbaa !14
  %190 = tail call reassoc float @llvm.fmuladd.f32(float %187, float %189, float %185), !dbg !93
  %191 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 38, !dbg !91
  %192 = load float, ptr %191, align 4, !dbg !91, !tbaa !14
  %193 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 38, !dbg !92
  %194 = load float, ptr %193, align 4, !dbg !92, !tbaa !14
  %195 = tail call reassoc float @llvm.fmuladd.f32(float %192, float %194, float %190), !dbg !93
  %196 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 39, !dbg !91
  %197 = load float, ptr %196, align 4, !dbg !91, !tbaa !14
  %198 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 39, !dbg !92
  %199 = load float, ptr %198, align 4, !dbg !92, !tbaa !14
  %200 = tail call reassoc float @llvm.fmuladd.f32(float %197, float %199, float %195), !dbg !93
  %201 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 40, !dbg !91
  %202 = load float, ptr %201, align 4, !dbg !91, !tbaa !14
  %203 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 40, !dbg !92
  %204 = load float, ptr %203, align 4, !dbg !92, !tbaa !14
  %205 = tail call reassoc float @llvm.fmuladd.f32(float %202, float %204, float %200), !dbg !93
  %206 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 41, !dbg !91
  %207 = load float, ptr %206, align 4, !dbg !91, !tbaa !14
  %208 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 41, !dbg !92
  %209 = load float, ptr %208, align 4, !dbg !92, !tbaa !14
  %210 = tail call reassoc float @llvm.fmuladd.f32(float %207, float %209, float %205), !dbg !93
  %211 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 42, !dbg !91
  %212 = load float, ptr %211, align 4, !dbg !91, !tbaa !14
  %213 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 42, !dbg !92
  %214 = load float, ptr %213, align 4, !dbg !92, !tbaa !14
  %215 = tail call reassoc float @llvm.fmuladd.f32(float %212, float %214, float %210), !dbg !93
  %216 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 43, !dbg !91
  %217 = load float, ptr %216, align 4, !dbg !91, !tbaa !14
  %218 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 43, !dbg !92
  %219 = load float, ptr %218, align 4, !dbg !92, !tbaa !14
  %220 = tail call reassoc float @llvm.fmuladd.f32(float %217, float %219, float %215), !dbg !93
  %221 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 44, !dbg !91
  %222 = load float, ptr %221, align 4, !dbg !91, !tbaa !14
  %223 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 44, !dbg !92
  %224 = load float, ptr %223, align 4, !dbg !92, !tbaa !14
  %225 = tail call reassoc float @llvm.fmuladd.f32(float %222, float %224, float %220), !dbg !93
  %226 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 45, !dbg !91
  %227 = load float, ptr %226, align 4, !dbg !91, !tbaa !14
  %228 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 45, !dbg !92
  %229 = load float, ptr %228, align 4, !dbg !92, !tbaa !14
  %230 = tail call reassoc float @llvm.fmuladd.f32(float %227, float %229, float %225), !dbg !93
  %231 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 46, !dbg !91
  %232 = load float, ptr %231, align 4, !dbg !91, !tbaa !14
  %233 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 46, !dbg !92
  %234 = load float, ptr %233, align 4, !dbg !92, !tbaa !14
  %235 = tail call reassoc float @llvm.fmuladd.f32(float %232, float %234, float %230), !dbg !93
  %236 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 47, !dbg !91
  %237 = load float, ptr %236, align 4, !dbg !91, !tbaa !14
  %238 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 47, !dbg !92
  %239 = load float, ptr %238, align 4, !dbg !92, !tbaa !14
  %240 = tail call reassoc float @llvm.fmuladd.f32(float %237, float %239, float %235), !dbg !93
  %241 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 48, !dbg !91
  %242 = load float, ptr %241, align 4, !dbg !91, !tbaa !14
  %243 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 48, !dbg !92
  %244 = load float, ptr %243, align 4, !dbg !92, !tbaa !14
  %245 = tail call reassoc float @llvm.fmuladd.f32(float %242, float %244, float %240), !dbg !93
  %246 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 49, !dbg !91
  %247 = load float, ptr %246, align 4, !dbg !91, !tbaa !14
  %248 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 49, !dbg !92
  %249 = load float, ptr %248, align 4, !dbg !92, !tbaa !14
  %250 = tail call reassoc float @llvm.fmuladd.f32(float %247, float %249, float %245), !dbg !93
  %251 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 50, !dbg !91
  %252 = load float, ptr %251, align 4, !dbg !91, !tbaa !14
  %253 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 50, !dbg !92
  %254 = load float, ptr %253, align 4, !dbg !92, !tbaa !14
  %255 = tail call reassoc float @llvm.fmuladd.f32(float %252, float %254, float %250), !dbg !93
  %256 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 51, !dbg !91
  %257 = load float, ptr %256, align 4, !dbg !91, !tbaa !14
  %258 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 51, !dbg !92
  %259 = load float, ptr %258, align 4, !dbg !92, !tbaa !14
  %260 = tail call reassoc float @llvm.fmuladd.f32(float %257, float %259, float %255), !dbg !93
  %261 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 52, !dbg !91
  %262 = load float, ptr %261, align 4, !dbg !91, !tbaa !14
  %263 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 52, !dbg !92
  %264 = load float, ptr %263, align 4, !dbg !92, !tbaa !14
  %265 = tail call reassoc float @llvm.fmuladd.f32(float %262, float %264, float %260), !dbg !93
  %266 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 53, !dbg !91
  %267 = load float, ptr %266, align 4, !dbg !91, !tbaa !14
  %268 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 53, !dbg !92
  %269 = load float, ptr %268, align 4, !dbg !92, !tbaa !14
  %270 = tail call reassoc float @llvm.fmuladd.f32(float %267, float %269, float %265), !dbg !93
  %271 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 54, !dbg !91
  %272 = load float, ptr %271, align 4, !dbg !91, !tbaa !14
  %273 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 54, !dbg !92
  %274 = load float, ptr %273, align 4, !dbg !92, !tbaa !14
  %275 = tail call reassoc float @llvm.fmuladd.f32(float %272, float %274, float %270), !dbg !93
  %276 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 55, !dbg !91
  %277 = load float, ptr %276, align 4, !dbg !91, !tbaa !14
  %278 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 55, !dbg !92
  %279 = load float, ptr %278, align 4, !dbg !92, !tbaa !14
  %280 = tail call reassoc float @llvm.fmuladd.f32(float %277, float %279, float %275), !dbg !93
  %281 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 56, !dbg !91
  %282 = load float, ptr %281, align 4, !dbg !91, !tbaa !14
  %283 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 56, !dbg !92
  %284 = load float, ptr %283, align 4, !dbg !92, !tbaa !14
  %285 = tail call reassoc float @llvm.fmuladd.f32(float %282, float %284, float %280), !dbg !93
  %286 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 57, !dbg !91
  %287 = load float, ptr %286, align 4, !dbg !91, !tbaa !14
  %288 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 57, !dbg !92
  %289 = load float, ptr %288, align 4, !dbg !92, !tbaa !14
  %290 = tail call reassoc float @llvm.fmuladd.f32(float %287, float %289, float %285), !dbg !93
  %291 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 58, !dbg !91
  %292 = load float, ptr %291, align 4, !dbg !91, !tbaa !14
  %293 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 58, !dbg !92
  %294 = load float, ptr %293, align 4, !dbg !92, !tbaa !14
  %295 = tail call reassoc float @llvm.fmuladd.f32(float %292, float %294, float %290), !dbg !93
  %296 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 59, !dbg !91
  %297 = load float, ptr %296, align 4, !dbg !91, !tbaa !14
  %298 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 59, !dbg !92
  %299 = load float, ptr %298, align 4, !dbg !92, !tbaa !14
  %300 = tail call reassoc float @llvm.fmuladd.f32(float %297, float %299, float %295), !dbg !93
  %301 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 60, !dbg !91
  %302 = load float, ptr %301, align 4, !dbg !91, !tbaa !14
  %303 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 60, !dbg !92
  %304 = load float, ptr %303, align 4, !dbg !92, !tbaa !14
  %305 = tail call reassoc float @llvm.fmuladd.f32(float %302, float %304, float %300), !dbg !93
  %306 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 61, !dbg !91
  %307 = load float, ptr %306, align 4, !dbg !91, !tbaa !14
  %308 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 61, !dbg !92
  %309 = load float, ptr %308, align 4, !dbg !92, !tbaa !14
  %310 = tail call reassoc float @llvm.fmuladd.f32(float %307, float %309, float %305), !dbg !93
  %311 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 62, !dbg !91
  %312 = load float, ptr %311, align 4, !dbg !91, !tbaa !14
  %313 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 62, !dbg !92
  %314 = load float, ptr %313, align 4, !dbg !92, !tbaa !14
  %315 = tail call reassoc float @llvm.fmuladd.f32(float %312, float %314, float %310), !dbg !93
  %316 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 63, !dbg !91
  %317 = load float, ptr %316, align 4, !dbg !91, !tbaa !14
  %318 = getelementptr inbounds [64 x float], ptr %1, i64 0, i64 63, !dbg !92
  %319 = load float, ptr %318, align 4, !dbg !92, !tbaa !14
  %320 = tail call reassoc float @llvm.fmuladd.f32(float %317, float %319, float %315), !dbg !93
  ret float %320, !dbg !94
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.vector.reduce.fadd.v4f64(double, <4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n05_dot_products.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n05_dot_f32", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 21, scope: !8)
!12 = !DILocation(line: 8, column: 3, scope: !8)
!13 = !DILocation(line: 8, column: 44, scope: !8)
!14 = !{!15, !15, i64 0}
!15 = !{!"float", !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 8, column: 50, scope: !8)
!19 = !DILocation(line: 27, column: 10, scope: !20, inlinedAt: !22)
!20 = distinct !DISubprogram(name: "fma", scope: !21, file: !21, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/fma.h", directory: "")
!22 = distinct !DILocation(line: 8, column: 35, scope: !8)
!23 = !DILocation(line: 8, column: 26, scope: !8)
!24 = distinct !{!24, !25}
!25 = !{!"llvm.loop.unroll.disable"}
!26 = !DILocation(line: 0, scope: !8)
!27 = !DILocation(line: 9, column: 3, scope: !8)
!28 = distinct !{!28, !12, !29, !30}
!29 = !DILocation(line: 8, column: 57, scope: !8)
!30 = !{!"llvm.loop.mustprogress"}
!31 = distinct !DISubprogram(name: "n05_dot_f64_interleave", scope: !1, file: !1, line: 12, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 17, column: 21, scope: !31)
!33 = !DILocation(line: 17, column: 3, scope: !31)
!34 = !DILocation(line: 17, column: 26, scope: !31)
!35 = !DILocation(line: 17, column: 36, scope: !31)
!36 = !{!37, !37, i64 0}
!37 = !{!"double", !16, i64 0}
!38 = !DILocation(line: 17, column: 43, scope: !31)
!39 = !DILocation(line: 17, column: 33, scope: !31)
!40 = distinct !{!40, !33, !41, !30, !42, !43}
!41 = !DILocation(line: 17, column: 46, scope: !31)
!42 = !{!"llvm.loop.isvectorized", i32 1}
!43 = !{!"llvm.loop.unroll.runtime.disable"}
!44 = !DILocation(line: 0, scope: !31)
!45 = !DILocation(line: 18, column: 3, scope: !31)
!46 = distinct !{!46, !33, !41, !30, !43, !42}
!47 = distinct !DISubprogram(name: "n05_dot_u8i8", scope: !1, file: !1, line: 21, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DILocation(line: 24, column: 21, scope: !47)
!49 = !DILocation(line: 24, column: 3, scope: !47)
!50 = !DILocation(line: 24, column: 26, scope: !47)
!51 = !DILocation(line: 24, column: 44, scope: !47)
!52 = !{!16, !16, i64 0}
!53 = !DILocation(line: 24, column: 60, scope: !47)
!54 = !DILocation(line: 24, column: 50, scope: !47)
!55 = !DILocation(line: 24, column: 33, scope: !47)
!56 = distinct !{!56, !49, !57, !30, !42, !43}
!57 = !DILocation(line: 24, column: 64, scope: !47)
!58 = !DILocation(line: 0, scope: !47)
!59 = !DILocation(line: 25, column: 3, scope: !47)
!60 = distinct !{!60, !49, !57, !30, !43, !42}
!61 = distinct !DISubprogram(name: "n05_dot_i32_i64", scope: !1, file: !1, line: 28, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = !DILocation(line: 31, column: 21, scope: !61)
!63 = !DILocation(line: 31, column: 3, scope: !61)
!64 = !DILocation(line: 31, column: 26, scope: !61)
!65 = !DILocation(line: 31, column: 44, scope: !61)
!66 = !{!67, !67, i64 0}
!67 = !{!"int", !16, i64 0}
!68 = !DILocation(line: 31, column: 52, scope: !61)
!69 = !DILocation(line: 31, column: 50, scope: !61)
!70 = !DILocation(line: 31, column: 33, scope: !61)
!71 = distinct !{!71, !63, !72, !30, !42, !43}
!72 = !DILocation(line: 31, column: 55, scope: !61)
!73 = !DILocation(line: 0, scope: !61)
!74 = !DILocation(line: 32, column: 3, scope: !61)
!75 = distinct !{!75, !63, !72, !30, !43, !42}
!76 = distinct !DISubprogram(name: "n05_dot_mixed", scope: !1, file: !1, line: 35, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = !DILocation(line: 39, column: 21, scope: !76)
!78 = !DILocation(line: 39, column: 3, scope: !76)
!79 = !DILocation(line: 39, column: 26, scope: !76)
!80 = !DILocation(line: 39, column: 43, scope: !76)
!81 = !DILocation(line: 39, column: 58, scope: !76)
!82 = !{!83, !83, i64 0}
!83 = !{!"short", !16, i64 0}
!84 = !DILocation(line: 39, column: 33, scope: !76)
!85 = distinct !{!85, !78, !86, !30, !42, !43}
!86 = !DILocation(line: 39, column: 62, scope: !76)
!87 = !DILocation(line: 0, scope: !76)
!88 = !DILocation(line: 40, column: 3, scope: !76)
!89 = distinct !{!89, !78, !86, !30, !43, !42}
!90 = distinct !DISubprogram(name: "n05_dot_fixed64", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = !DILocation(line: 46, column: 37, scope: !90)
!92 = !DILocation(line: 46, column: 44, scope: !90)
!93 = !DILocation(line: 46, column: 34, scope: !90)
!94 = !DILocation(line: 47, column: 3, scope: !90)
