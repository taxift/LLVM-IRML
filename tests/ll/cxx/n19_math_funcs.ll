; ModuleID = 'n19_math_funcs.cpp'
source_filename = "n19_math_funcs.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z7n19_fmaPfPKfS1_S1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, ptr noalias nocapture noundef readonly %3, i32 noundef %4) local_unnamed_addr #0 !dbg !8 {
  %6 = icmp sgt i32 %4, 0, !dbg !11
  br i1 %6, label %7, label %28, !dbg !12

7:                                                ; preds = %5
  %8 = zext nneg i32 %4 to i64, !dbg !11
  %9 = icmp ult i32 %4, 8, !dbg !12
  br i1 %9, label %26, label %10, !dbg !12

10:                                               ; preds = %7
  %11 = and i64 %8, 2147483640, !dbg !12
  br label %12, !dbg !12

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %22, %12 ], !dbg !13
  %14 = getelementptr inbounds float, ptr %1, i64 %13, !dbg !14
  %15 = load <8 x float>, ptr %14, align 4, !dbg !14, !tbaa !15
  %16 = getelementptr inbounds float, ptr %2, i64 %13, !dbg !19
  %17 = load <8 x float>, ptr %16, align 4, !dbg !19, !tbaa !15
  %18 = getelementptr inbounds float, ptr %3, i64 %13, !dbg !20
  %19 = load <8 x float>, ptr %18, align 4, !dbg !20, !tbaa !15
  %20 = tail call <8 x float> @llvm.fma.v8f32(<8 x float> %15, <8 x float> %17, <8 x float> %19), !dbg !21
  %21 = getelementptr inbounds float, ptr %0, i64 %13, !dbg !25
  store <8 x float> %20, ptr %21, align 4, !dbg !26, !tbaa !15
  %22 = add nuw i64 %13, 8, !dbg !13
  %23 = icmp eq i64 %22, %11, !dbg !13
  br i1 %23, label %24, label %12, !dbg !13, !llvm.loop !27

24:                                               ; preds = %12
  %25 = icmp eq i64 %11, %8, !dbg !12
  br i1 %25, label %28, label %26, !dbg !12

26:                                               ; preds = %7, %24
  %27 = phi i64 [ 0, %7 ], [ %11, %24 ]
  br label %29, !dbg !12

28:                                               ; preds = %29, %24, %5
  ret void, !dbg !32

29:                                               ; preds = %26, %29
  %30 = phi i64 [ %39, %29 ], [ %27, %26 ]
  %31 = getelementptr inbounds float, ptr %1, i64 %30, !dbg !14
  %32 = load float, ptr %31, align 4, !dbg !14, !tbaa !15
  %33 = getelementptr inbounds float, ptr %2, i64 %30, !dbg !19
  %34 = load float, ptr %33, align 4, !dbg !19, !tbaa !15
  %35 = getelementptr inbounds float, ptr %3, i64 %30, !dbg !20
  %36 = load float, ptr %35, align 4, !dbg !20, !tbaa !15
  %37 = tail call noundef float @llvm.fma.f32(float %32, float %34, float %36), !dbg !21
  %38 = getelementptr inbounds float, ptr %0, i64 %30, !dbg !25
  store float %37, ptr %38, align 4, !dbg !26, !tbaa !15
  %39 = add nuw nsw i64 %30, 1, !dbg !13
  %40 = icmp eq i64 %39, %8, !dbg !11
  br i1 %40, label %28, label %29, !dbg !12, !llvm.loop !33
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z8n19_sqrtPdPKdi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !34 {
  %4 = icmp sgt i32 %2, 0, !dbg !35
  br i1 %4, label %5, label %22, !dbg !36

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !35
  %7 = icmp ult i32 %2, 4, !dbg !36
  br i1 %7, label %20, label %8, !dbg !36

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !36
  br label %10, !dbg !36

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !37
  %12 = getelementptr inbounds double, ptr %1, i64 %11, !dbg !38
  %13 = load <4 x double>, ptr %12, align 8, !dbg !38, !tbaa !39
  %14 = tail call <4 x double> @llvm.sqrt.v4f64(<4 x double> %13), !dbg !41
  %15 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !42
  store <4 x double> %14, ptr %15, align 8, !dbg !43, !tbaa !39
  %16 = add nuw i64 %11, 4, !dbg !37
  %17 = icmp eq i64 %16, %9, !dbg !37
  br i1 %17, label %18, label %10, !dbg !37, !llvm.loop !44

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !36
  br i1 %19, label %22, label %20, !dbg !36

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !36

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !46

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds double, ptr %1, i64 %24, !dbg !38
  %26 = load double, ptr %25, align 8, !dbg !38, !tbaa !39
  %27 = tail call double @llvm.sqrt.f64(double %26), !dbg !41
  %28 = getelementptr inbounds double, ptr %0, i64 %24, !dbg !42
  store double %27, ptr %28, align 8, !dbg !43, !tbaa !39
  %29 = add nuw nsw i64 %24, 1, !dbg !37
  %30 = icmp eq i64 %29, %6, !dbg !35
  br i1 %30, label %22, label %23, !dbg !36, !llvm.loop !47
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n19_floor_roundPfS_PKfi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef writeonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !48 {
  %5 = icmp sgt i32 %3, 0, !dbg !49
  br i1 %5, label %6, label %25, !dbg !50

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !49
  %8 = icmp ult i32 %3, 8, !dbg !50
  br i1 %8, label %23, label %9, !dbg !50

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !50
  br label %11, !dbg !50

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %19, %11 ], !dbg !51
  %13 = getelementptr inbounds float, ptr %2, i64 %12, !dbg !52
  %14 = load <8 x float>, ptr %13, align 4, !dbg !52, !tbaa !15
  %15 = tail call <8 x float> @llvm.floor.v8f32(<8 x float> %14), !dbg !53
  %16 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !57
  store <8 x float> %15, ptr %16, align 4, !dbg !58, !tbaa !15
  %17 = tail call <8 x float> @llvm.round.v8f32(<8 x float> %14), !dbg !59
  %18 = getelementptr inbounds float, ptr %1, i64 %12, !dbg !62
  store <8 x float> %17, ptr %18, align 4, !dbg !63, !tbaa !15
  %19 = add nuw i64 %12, 8, !dbg !51
  %20 = icmp eq i64 %19, %10, !dbg !51
  br i1 %20, label %21, label %11, !dbg !51, !llvm.loop !64

21:                                               ; preds = %11
  %22 = icmp eq i64 %10, %7, !dbg !50
  br i1 %22, label %25, label %23, !dbg !50

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %10, %21 ]
  br label %26, !dbg !50

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !66

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %34, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds float, ptr %2, i64 %27, !dbg !52
  %29 = load float, ptr %28, align 4, !dbg !52, !tbaa !15
  %30 = tail call noundef float @llvm.floor.f32(float %29), !dbg !53
  %31 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !57
  store float %30, ptr %31, align 4, !dbg !58, !tbaa !15
  %32 = tail call noundef float @llvm.round.f32(float %29), !dbg !59
  %33 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !62
  store float %32, ptr %33, align 4, !dbg !63, !tbaa !15
  %34 = add nuw nsw i64 %27, 1, !dbg !51
  %35 = icmp eq i64 %34, %7, !dbg !49
  br i1 %35, label %25, label %26, !dbg !50, !llvm.loop !67
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z19n19_trunc_ceil_rintPdPKdi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !68 {
  %4 = icmp sgt i32 %2, 0, !dbg !69
  br i1 %4, label %5, label %26, !dbg !70

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !69
  %7 = icmp ult i32 %2, 4, !dbg !70
  br i1 %7, label %24, label %8, !dbg !70

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !70
  br label %10, !dbg !70

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %20, %10 ], !dbg !71
  %12 = getelementptr inbounds double, ptr %1, i64 %11, !dbg !72
  %13 = load <4 x double>, ptr %12, align 8, !dbg !72, !tbaa !39
  %14 = tail call <4 x double> @llvm.trunc.v4f64(<4 x double> %13), !dbg !73
  %15 = tail call <4 x double> @llvm.ceil.v4f64(<4 x double> %13), !dbg !74
  %16 = fadd <4 x double> %14, %15, !dbg !75
  %17 = tail call <4 x double> @llvm.rint.v4f64(<4 x double> %13), !dbg !76
  %18 = fadd <4 x double> %17, %16, !dbg !77
  %19 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !78
  store <4 x double> %18, ptr %19, align 8, !dbg !79, !tbaa !39
  %20 = add nuw i64 %11, 4, !dbg !71
  %21 = icmp eq i64 %20, %9, !dbg !71
  br i1 %21, label %22, label %10, !dbg !71, !llvm.loop !80

22:                                               ; preds = %10
  %23 = icmp eq i64 %9, %6, !dbg !70
  br i1 %23, label %26, label %24, !dbg !70

24:                                               ; preds = %5, %22
  %25 = phi i64 [ 0, %5 ], [ %9, %22 ]
  br label %27, !dbg !70

26:                                               ; preds = %27, %22, %3
  ret void, !dbg !82

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %37, %27 ], [ %25, %24 ]
  %29 = getelementptr inbounds double, ptr %1, i64 %28, !dbg !72
  %30 = load double, ptr %29, align 8, !dbg !72, !tbaa !39
  %31 = tail call double @llvm.trunc.f64(double %30), !dbg !73
  %32 = tail call double @llvm.ceil.f64(double %30), !dbg !74
  %33 = fadd double %31, %32, !dbg !75
  %34 = tail call double @llvm.rint.f64(double %30), !dbg !76
  %35 = fadd double %34, %33, !dbg !77
  %36 = getelementptr inbounds double, ptr %0, i64 %28, !dbg !78
  store double %35, ptr %36, align 8, !dbg !79, !tbaa !39
  %37 = add nuw nsw i64 %28, 1, !dbg !71
  %38 = icmp eq i64 %37, %6, !dbg !69
  br i1 %38, label %26, label %27, !dbg !70, !llvm.loop !83
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.trunc.f64(double) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.rint.f64(double) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12n19_copysignPfPKfS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !84 {
  %5 = icmp sgt i32 %3, 0, !dbg !85
  br i1 %5, label %6, label %25, !dbg !86

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !85
  %8 = icmp ult i32 %3, 8, !dbg !86
  br i1 %8, label %23, label %9, !dbg !86

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !86
  br label %11, !dbg !86

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %19, %11 ], !dbg !87
  %13 = getelementptr inbounds float, ptr %1, i64 %12, !dbg !88
  %14 = load <8 x float>, ptr %13, align 4, !dbg !88, !tbaa !15
  %15 = getelementptr inbounds float, ptr %2, i64 %12, !dbg !89
  %16 = load <8 x float>, ptr %15, align 4, !dbg !89, !tbaa !15
  %17 = tail call <8 x float> @llvm.copysign.v8f32(<8 x float> %14, <8 x float> %16), !dbg !90
  %18 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !94
  store <8 x float> %17, ptr %18, align 4, !dbg !95, !tbaa !15
  %19 = add nuw i64 %12, 8, !dbg !87
  %20 = icmp eq i64 %19, %10, !dbg !87
  br i1 %20, label %21, label %11, !dbg !87, !llvm.loop !96

21:                                               ; preds = %11
  %22 = icmp eq i64 %10, %7, !dbg !86
  br i1 %22, label %25, label %23, !dbg !86

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %10, %21 ]
  br label %26, !dbg !86

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !98

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %34, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !88
  %29 = load float, ptr %28, align 4, !dbg !88, !tbaa !15
  %30 = getelementptr inbounds float, ptr %2, i64 %27, !dbg !89
  %31 = load float, ptr %30, align 4, !dbg !89, !tbaa !15
  %32 = tail call noundef float @llvm.copysign.f32(float %29, float %31), !dbg !90
  %33 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !94
  store float %32, ptr %33, align 4, !dbg !95, !tbaa !15
  %34 = add nuw nsw i64 %27, 1, !dbg !87
  %35 = icmp eq i64 %34, %7, !dbg !85
  br i1 %35, label %25, label %26, !dbg !86, !llvm.loop !99
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n19_fabs_fminmaxPdPKdS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !100 {
  %5 = icmp sgt i32 %3, 0, !dbg !101
  br i1 %5, label %6, label %28, !dbg !102

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !101
  %8 = icmp ult i32 %3, 4, !dbg !102
  br i1 %8, label %26, label %9, !dbg !102

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483644, !dbg !102
  br label %11, !dbg !102

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %22, %11 ], !dbg !103
  %13 = getelementptr inbounds double, ptr %1, i64 %12, !dbg !104
  %14 = load <4 x double>, ptr %13, align 8, !dbg !104, !tbaa !39
  %15 = getelementptr inbounds double, ptr %2, i64 %12, !dbg !105
  %16 = load <4 x double>, ptr %15, align 8, !dbg !105, !tbaa !39
  %17 = tail call <4 x double> @llvm.minnum.v4f64(<4 x double> %14, <4 x double> %16), !dbg !106
  %18 = tail call <4 x double> @llvm.maxnum.v4f64(<4 x double> %14, <4 x double> %16), !dbg !107
  %19 = fsub <4 x double> %17, %18, !dbg !108
  %20 = tail call <4 x double> @llvm.fabs.v4f64(<4 x double> %19), !dbg !109
  %21 = getelementptr inbounds double, ptr %0, i64 %12, !dbg !110
  store <4 x double> %20, ptr %21, align 8, !dbg !111, !tbaa !39
  %22 = add nuw i64 %12, 4, !dbg !103
  %23 = icmp eq i64 %22, %10, !dbg !103
  br i1 %23, label %24, label %11, !dbg !103, !llvm.loop !112

24:                                               ; preds = %11
  %25 = icmp eq i64 %10, %7, !dbg !102
  br i1 %25, label %28, label %26, !dbg !102

26:                                               ; preds = %6, %24
  %27 = phi i64 [ 0, %6 ], [ %10, %24 ]
  br label %29, !dbg !102

28:                                               ; preds = %29, %24, %4
  ret void, !dbg !114

29:                                               ; preds = %26, %29
  %30 = phi i64 [ %40, %29 ], [ %27, %26 ]
  %31 = getelementptr inbounds double, ptr %1, i64 %30, !dbg !104
  %32 = load double, ptr %31, align 8, !dbg !104, !tbaa !39
  %33 = getelementptr inbounds double, ptr %2, i64 %30, !dbg !105
  %34 = load double, ptr %33, align 8, !dbg !105, !tbaa !39
  %35 = tail call double @llvm.minnum.f64(double %32, double %34), !dbg !106
  %36 = tail call double @llvm.maxnum.f64(double %32, double %34), !dbg !107
  %37 = fsub double %35, %36, !dbg !108
  %38 = tail call double @llvm.fabs.f64(double %37), !dbg !109
  %39 = getelementptr inbounds double, ptr %0, i64 %30, !dbg !110
  store double %38, ptr %39, align 8, !dbg !111, !tbaa !39
  %40 = add nuw nsw i64 %30, 1, !dbg !103
  %41 = icmp eq i64 %40, %7, !dbg !101
  br i1 %41, label %28, label %29, !dbg !102, !llvm.loop !115
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.minnum.f64(double, double) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.maxnum.f64(double, double) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n19_int_abs_minmaxPiPKiS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !116 {
  %5 = icmp sgt i32 %3, 0, !dbg !117
  br i1 %5, label %6, label %27, !dbg !118

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !117
  %8 = icmp ult i32 %3, 8, !dbg !118
  br i1 %8, label %25, label %9, !dbg !118

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !118
  br label %11, !dbg !118

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %21, %11 ], !dbg !119
  %13 = getelementptr inbounds i32, ptr %1, i64 %12, !dbg !120
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !120
  %15 = tail call <8 x i32> @llvm.abs.v8i32(<8 x i32> %14, i1 true), !dbg !121
  %16 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !122
  %17 = load <8 x i32>, ptr %16, align 4, !dbg !123
  %18 = tail call <8 x i32> @llvm.smin.v8i32(<8 x i32> %17, <8 x i32> %14), !dbg !132
  %19 = tail call <8 x i32> @llvm.smax.v8i32(<8 x i32> %15, <8 x i32> %18), !dbg !139
  %20 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !140
  store <8 x i32> %19, ptr %20, align 4, !dbg !141, !tbaa !142
  %21 = add nuw i64 %12, 8, !dbg !119
  %22 = icmp eq i64 %21, %10, !dbg !119
  br i1 %22, label %23, label %11, !dbg !119, !llvm.loop !144

23:                                               ; preds = %11
  %24 = icmp eq i64 %10, %7, !dbg !118
  br i1 %24, label %27, label %25, !dbg !118

25:                                               ; preds = %6, %23
  %26 = phi i64 [ 0, %6 ], [ %10, %23 ]
  br label %28, !dbg !118

27:                                               ; preds = %28, %23, %4
  ret void, !dbg !146

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %38, %28 ], [ %26, %25 ]
  %30 = getelementptr inbounds i32, ptr %1, i64 %29, !dbg !120
  %31 = load i32, ptr %30, align 4, !dbg !120
  %32 = tail call i32 @llvm.abs.i32(i32 %31, i1 true), !dbg !121
  %33 = getelementptr inbounds i32, ptr %2, i64 %29, !dbg !122
  %34 = load i32, ptr %33, align 4, !dbg !123
  %35 = tail call i32 @llvm.smin.i32(i32 %34, i32 %31), !dbg !132
  %36 = tail call i32 @llvm.smax.i32(i32 %32, i32 %35), !dbg !139
  %37 = getelementptr inbounds i32, ptr %0, i64 %29, !dbg !140
  store i32 %36, ptr %37, align 4, !dbg !141, !tbaa !142
  %38 = add nuw nsw i64 %29, 1, !dbg !119
  %39 = icmp eq i64 %38, %7, !dbg !117
  br i1 %39, label %27, label %28, !dbg !118, !llvm.loop !147
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n19_llabs_i64Pli(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !148 {
  %3 = icmp sgt i32 %1, 0, !dbg !149
  br i1 %3, label %4, label %20, !dbg !150

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !149
  %6 = icmp ult i32 %1, 4, !dbg !150
  br i1 %6, label %18, label %7, !dbg !150

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !150
  br label %9, !dbg !150

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %14, %9 ], !dbg !151
  %11 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !152
  %12 = load <4 x i64>, ptr %11, align 8, !dbg !152, !tbaa !153
  %13 = tail call <4 x i64> @llvm.abs.v4i64(<4 x i64> %12, i1 true), !dbg !155
  store <4 x i64> %13, ptr %11, align 8, !dbg !156, !tbaa !153
  %14 = add nuw i64 %10, 4, !dbg !151
  %15 = icmp eq i64 %14, %8, !dbg !151
  br i1 %15, label %16, label %9, !dbg !151, !llvm.loop !157

16:                                               ; preds = %9
  %17 = icmp eq i64 %8, %5, !dbg !150
  br i1 %17, label %20, label %18, !dbg !150

18:                                               ; preds = %4, %16
  %19 = phi i64 [ 0, %4 ], [ %8, %16 ]
  br label %21, !dbg !150

20:                                               ; preds = %21, %16, %2
  ret void, !dbg !159

21:                                               ; preds = %18, %21
  %22 = phi i64 [ %26, %21 ], [ %19, %18 ]
  %23 = getelementptr inbounds i64, ptr %0, i64 %22, !dbg !152
  %24 = load i64, ptr %23, align 8, !dbg !152, !tbaa !153
  %25 = tail call i64 @llvm.abs.i64(i64 %24, i1 true), !dbg !155
  store i64 %25, ptr %23, align 8, !dbg !156, !tbaa !153
  %26 = add nuw nsw i64 %22, 1, !dbg !151
  %27 = icmp eq i64 %26, %5, !dbg !149
  br i1 %27, label %20, label %21, !dbg !150, !llvm.loop !160
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n19_rsqrt_normPfS_i(ptr noalias nocapture noundef %0, ptr noalias nocapture noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !161 {
  %4 = icmp sgt i32 %2, 0, !dbg !162
  br i1 %4, label %5, label %29, !dbg !163

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !162
  %7 = icmp ult i32 %2, 8, !dbg !163
  br i1 %7, label %27, label %8, !dbg !163

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !163
  br label %10, !dbg !163

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %23, %10 ], !dbg !164
  %12 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !165
  %13 = load <8 x float>, ptr %12, align 4, !dbg !165, !tbaa !15
  %14 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !166
  %15 = load <8 x float>, ptr %14, align 4, !dbg !166, !tbaa !15
  %16 = fmul <8 x float> %15, %15, !dbg !167
  %17 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %13, <8 x float> %13, <8 x float> %16), !dbg !168
  %18 = fadd <8 x float> %17, <float 0x3D71979980000000, float 0x3D71979980000000, float 0x3D71979980000000, float 0x3D71979980000000, float 0x3D71979980000000, float 0x3D71979980000000, float 0x3D71979980000000, float 0x3D71979980000000>, !dbg !169
  %19 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %18), !dbg !170
  %20 = fdiv <8 x float> <float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00>, %19, !dbg !174
  %21 = fmul <8 x float> %13, %20, !dbg !175
  store <8 x float> %21, ptr %12, align 4, !dbg !175, !tbaa !15
  %22 = fmul <8 x float> %15, %20, !dbg !176
  store <8 x float> %22, ptr %14, align 4, !dbg !176, !tbaa !15
  %23 = add nuw i64 %11, 8, !dbg !164
  %24 = icmp eq i64 %23, %9, !dbg !164
  br i1 %24, label %25, label %10, !dbg !164, !llvm.loop !177

25:                                               ; preds = %10
  %26 = icmp eq i64 %9, %6, !dbg !163
  br i1 %26, label %29, label %27, !dbg !163

27:                                               ; preds = %5, %25
  %28 = phi i64 [ 0, %5 ], [ %9, %25 ]
  br label %30, !dbg !163

29:                                               ; preds = %30, %25, %3
  ret void, !dbg !179

30:                                               ; preds = %27, %30
  %31 = phi i64 [ %43, %30 ], [ %28, %27 ]
  %32 = getelementptr inbounds float, ptr %0, i64 %31, !dbg !165
  %33 = load float, ptr %32, align 4, !dbg !165, !tbaa !15
  %34 = getelementptr inbounds float, ptr %1, i64 %31, !dbg !166
  %35 = load float, ptr %34, align 4, !dbg !166, !tbaa !15
  %36 = fmul float %35, %35, !dbg !167
  %37 = tail call float @llvm.fmuladd.f32(float %33, float %33, float %36), !dbg !168
  %38 = fadd float %37, 0x3D71979980000000, !dbg !169
  %39 = tail call noundef float @llvm.sqrt.f32(float %38), !dbg !170
  %40 = fdiv float 1.000000e+00, %39, !dbg !174
  %41 = fmul float %33, %40, !dbg !175
  store float %41, ptr %32, align 4, !dbg !175, !tbaa !15
  %42 = fmul float %35, %40, !dbg !176
  store float %42, ptr %34, align 4, !dbg !176, !tbaa !15
  %43 = add nuw nsw i64 %31, 1, !dbg !164
  %44 = icmp eq i64 %43, %6, !dbg !162
  br i1 %44, label %29, label %30, !dbg !163, !llvm.loop !180
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n19_sin_libcallPfPKfi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !181 {
  %4 = icmp sgt i32 %2, 0, !dbg !182
  br i1 %4, label %5, label %22, !dbg !183

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !182
  %7 = icmp ult i32 %2, 8, !dbg !183
  br i1 %7, label %20, label %8, !dbg !183

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !183
  br label %10, !dbg !183

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !184
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !185
  %13 = load <8 x float>, ptr %12, align 4, !dbg !185, !tbaa !15
  %14 = tail call <8 x float> @llvm.sin.v8f32(<8 x float> %13), !dbg !186
  %15 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !190
  store <8 x float> %14, ptr %15, align 4, !dbg !191, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !184
  %17 = icmp eq i64 %16, %9, !dbg !184
  br i1 %17, label %18, label %10, !dbg !184, !llvm.loop !192

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !183
  br i1 %19, label %22, label %20, !dbg !183

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !183

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !194

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !185
  %26 = load float, ptr %25, align 4, !dbg !185, !tbaa !15
  %27 = tail call noundef float @llvm.sin.f32(float %26), !dbg !186
  %28 = getelementptr inbounds float, ptr %0, i64 %24, !dbg !190
  store float %27, ptr %28, align 4, !dbg !191, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !184
  %30 = icmp eq i64 %29, %6, !dbg !182
  br i1 %30, label %22, label %23, !dbg !183, !llvm.loop !195
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.floor.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.copysign.f32(float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sin.f32(float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.round.f32(float) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fma.v8f32(<8 x float>, <8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.sqrt.v4f64(<4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.round.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.trunc.v4f64(<4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.ceil.v4f64(<4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.rint.v4f64(<4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.copysign.v8f32(<8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.minnum.v4f64(<4 x double>, <4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.maxnum.v4f64(<4 x double>, <4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fabs.v4f64(<4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.abs.v8i32(<8 x i32>, i1 immarg) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smin.v8i32(<8 x i32>, <8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smax.v8i32(<8 x i32>, <8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.abs.v4i64(<4 x i64>, i1 immarg) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.sqrt.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.sin.v8f32(<8 x float>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n19_math_funcs.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n19_fma", scope: !1, file: !1, line: 7, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 9, column: 21, scope: !8)
!12 = !DILocation(line: 9, column: 3, scope: !8)
!13 = !DILocation(line: 9, column: 26, scope: !8)
!14 = !DILocation(line: 9, column: 47, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"float", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 9, column: 53, scope: !8)
!20 = !DILocation(line: 9, column: 59, scope: !8)
!21 = !DILocation(line: 27, column: 10, scope: !22, inlinedAt: !24)
!22 = distinct !DISubprogram(name: "fma", scope: !23, file: !23, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/fma.h", directory: "")
!24 = distinct !DILocation(line: 9, column: 38, scope: !8)
!25 = !DILocation(line: 9, column: 31, scope: !8)
!26 = !DILocation(line: 9, column: 36, scope: !8)
!27 = distinct !{!27, !12, !28, !29, !30, !31}
!28 = !DILocation(line: 9, column: 63, scope: !8)
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!"llvm.loop.isvectorized", i32 1}
!31 = !{!"llvm.loop.unroll.runtime.disable"}
!32 = !DILocation(line: 10, column: 1, scope: !8)
!33 = distinct !{!33, !12, !28, !29, !31, !30}
!34 = distinct !DISubprogram(name: "n19_sqrt", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 13, column: 21, scope: !34)
!36 = !DILocation(line: 13, column: 3, scope: !34)
!37 = !DILocation(line: 13, column: 26, scope: !34)
!38 = !DILocation(line: 13, column: 48, scope: !34)
!39 = !{!40, !40, i64 0}
!40 = !{!"double", !17, i64 0}
!41 = !DILocation(line: 13, column: 38, scope: !34)
!42 = !DILocation(line: 13, column: 31, scope: !34)
!43 = !DILocation(line: 13, column: 36, scope: !34)
!44 = distinct !{!44, !36, !45, !29, !30, !31}
!45 = !DILocation(line: 13, column: 52, scope: !34)
!46 = !DILocation(line: 14, column: 1, scope: !34)
!47 = distinct !{!47, !36, !45, !29, !31, !30}
!48 = distinct !DISubprogram(name: "n19_floor_round", scope: !1, file: !1, line: 16, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DILocation(line: 18, column: 21, scope: !48)
!50 = !DILocation(line: 18, column: 3, scope: !48)
!51 = !DILocation(line: 18, column: 26, scope: !48)
!52 = !DILocation(line: 18, column: 51, scope: !48)
!53 = !DILocation(line: 47, column: 94, scope: !54, inlinedAt: !56)
!54 = distinct !DISubprogram(name: "floor", scope: !55, file: !55, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/rounding_functions.h", directory: "")
!56 = distinct !DILocation(line: 18, column: 40, scope: !48)
!57 = !DILocation(line: 18, column: 33, scope: !48)
!58 = !DILocation(line: 18, column: 38, scope: !48)
!59 = !DILocation(line: 207, column: 94, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "round", scope: !55, file: !55, line: 207, type: !9, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = distinct !DILocation(line: 18, column: 65, scope: !48)
!62 = !DILocation(line: 18, column: 58, scope: !48)
!63 = !DILocation(line: 18, column: 63, scope: !48)
!64 = distinct !{!64, !50, !65, !29, !30, !31}
!65 = !DILocation(line: 18, column: 83, scope: !48)
!66 = !DILocation(line: 19, column: 1, scope: !48)
!67 = distinct !{!67, !50, !65, !29, !31, !30}
!68 = distinct !DISubprogram(name: "n19_trunc_ceil_rint", scope: !1, file: !1, line: 21, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DILocation(line: 23, column: 21, scope: !68)
!70 = !DILocation(line: 23, column: 3, scope: !68)
!71 = !DILocation(line: 23, column: 26, scope: !68)
!72 = !DILocation(line: 24, column: 23, scope: !68)
!73 = !DILocation(line: 24, column: 12, scope: !68)
!74 = !DILocation(line: 24, column: 31, scope: !68)
!75 = !DILocation(line: 24, column: 29, scope: !68)
!76 = !DILocation(line: 24, column: 49, scope: !68)
!77 = !DILocation(line: 24, column: 47, scope: !68)
!78 = !DILocation(line: 24, column: 5, scope: !68)
!79 = !DILocation(line: 24, column: 10, scope: !68)
!80 = distinct !{!80, !70, !81, !29, !30, !31}
!81 = !DILocation(line: 24, column: 63, scope: !68)
!82 = !DILocation(line: 25, column: 1, scope: !68)
!83 = distinct !{!83, !70, !81, !29, !31, !30}
!84 = distinct !DISubprogram(name: "n19_copysign", scope: !1, file: !1, line: 27, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = !DILocation(line: 29, column: 21, scope: !84)
!86 = !DILocation(line: 29, column: 3, scope: !84)
!87 = !DILocation(line: 29, column: 26, scope: !84)
!88 = !DILocation(line: 29, column: 52, scope: !84)
!89 = !DILocation(line: 29, column: 60, scope: !84)
!90 = !DILocation(line: 29, column: 10, scope: !91, inlinedAt: !93)
!91 = distinct !DISubprogram(name: "copysign", scope: !92, file: !92, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/copysign.h", directory: "")
!93 = distinct !DILocation(line: 29, column: 38, scope: !84)
!94 = !DILocation(line: 29, column: 31, scope: !84)
!95 = !DILocation(line: 29, column: 36, scope: !84)
!96 = distinct !{!96, !86, !97, !29, !30, !31}
!97 = !DILocation(line: 29, column: 66, scope: !84)
!98 = !DILocation(line: 30, column: 1, scope: !84)
!99 = distinct !{!99, !86, !97, !29, !31, !30}
!100 = distinct !DISubprogram(name: "n19_fabs_fminmax", scope: !1, file: !1, line: 32, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = !DILocation(line: 34, column: 21, scope: !100)
!102 = !DILocation(line: 34, column: 3, scope: !100)
!103 = !DILocation(line: 34, column: 26, scope: !100)
!104 = !DILocation(line: 35, column: 32, scope: !100)
!105 = !DILocation(line: 35, column: 38, scope: !100)
!106 = !DILocation(line: 35, column: 22, scope: !100)
!107 = !DILocation(line: 35, column: 46, scope: !100)
!108 = !DILocation(line: 35, column: 44, scope: !100)
!109 = !DILocation(line: 35, column: 12, scope: !100)
!110 = !DILocation(line: 35, column: 5, scope: !100)
!111 = !DILocation(line: 35, column: 10, scope: !100)
!112 = distinct !{!112, !102, !113, !29, !30, !31}
!113 = !DILocation(line: 35, column: 67, scope: !100)
!114 = !DILocation(line: 36, column: 1, scope: !100)
!115 = distinct !{!115, !102, !113, !29, !31, !30}
!116 = distinct !DISubprogram(name: "n19_int_abs_minmax", scope: !1, file: !1, line: 38, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = !DILocation(line: 40, column: 21, scope: !116)
!118 = !DILocation(line: 40, column: 3, scope: !116)
!119 = !DILocation(line: 40, column: 26, scope: !116)
!120 = !DILocation(line: 41, column: 30, scope: !116)
!121 = !DILocation(line: 41, column: 21, scope: !116)
!122 = !DILocation(line: 41, column: 52, scope: !116)
!123 = !DILocation(line: 41, column: 12, scope: !124, inlinedAt: !126)
!124 = distinct !DISubprogram(name: "operator()<int, int>", scope: !125, file: !125, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!125 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!126 = distinct !DILocation(line: 30, column: 10, scope: !127, inlinedAt: !129)
!127 = distinct !DISubprogram(name: "min<int, std::__1::__less<void, void> >", scope: !128, file: !128, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!128 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/min.h", directory: "")
!129 = distinct !DILocation(line: 36, column: 10, scope: !130, inlinedAt: !131)
!130 = distinct !DISubprogram(name: "min<int>", scope: !128, file: !128, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = distinct !DILocation(line: 41, column: 37, scope: !116)
!132 = !DILocation(line: 41, column: 20, scope: !124, inlinedAt: !133)
!133 = distinct !DILocation(line: 30, column: 10, scope: !134, inlinedAt: !136)
!134 = distinct !DISubprogram(name: "max<int, std::__1::__less<void, void> >", scope: !135, file: !135, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!135 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/max.h", directory: "")
!136 = distinct !DILocation(line: 36, column: 10, scope: !137, inlinedAt: !138)
!137 = distinct !DISubprogram(name: "max<int>", scope: !135, file: !135, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = distinct !DILocation(line: 41, column: 12, scope: !116)
!139 = !DILocation(line: 41, column: 12, scope: !116)
!140 = !DILocation(line: 41, column: 5, scope: !116)
!141 = !DILocation(line: 41, column: 10, scope: !116)
!142 = !{!143, !143, i64 0}
!143 = !{!"int", !17, i64 0}
!144 = distinct !{!144, !118, !145, !29, !30, !31}
!145 = !DILocation(line: 41, column: 57, scope: !116)
!146 = !DILocation(line: 42, column: 1, scope: !116)
!147 = distinct !{!147, !118, !145, !29, !31, !30}
!148 = distinct !DISubprogram(name: "n19_llabs_i64", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = !DILocation(line: 45, column: 21, scope: !148)
!150 = !DILocation(line: 45, column: 3, scope: !148)
!151 = !DILocation(line: 45, column: 26, scope: !148)
!152 = !DILocation(line: 45, column: 49, scope: !148)
!153 = !{!154, !154, i64 0}
!154 = !{!"long", !17, i64 0}
!155 = !DILocation(line: 45, column: 38, scope: !148)
!156 = !DILocation(line: 45, column: 36, scope: !148)
!157 = distinct !{!157, !150, !158, !29, !30, !31}
!158 = !DILocation(line: 45, column: 53, scope: !148)
!159 = !DILocation(line: 46, column: 1, scope: !148)
!160 = distinct !{!160, !150, !158, !29, !31, !30}
!161 = distinct !DISubprogram(name: "n19_rsqrt_norm", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = !DILocation(line: 49, column: 21, scope: !161)
!163 = !DILocation(line: 49, column: 3, scope: !161)
!164 = !DILocation(line: 49, column: 26, scope: !161)
!165 = !DILocation(line: 50, column: 34, scope: !161)
!166 = !DILocation(line: 50, column: 48, scope: !161)
!167 = !DILocation(line: 50, column: 53, scope: !161)
!168 = !DILocation(line: 50, column: 46, scope: !161)
!169 = !DILocation(line: 50, column: 60, scope: !161)
!170 = !DILocation(line: 26, column: 71, scope: !171, inlinedAt: !173)
!171 = distinct !DISubprogram(name: "sqrt", scope: !172, file: !172, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!172 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/roots.h", directory: "")
!173 = distinct !DILocation(line: 50, column: 24, scope: !161)
!174 = !DILocation(line: 50, column: 22, scope: !161)
!175 = !DILocation(line: 51, column: 10, scope: !161)
!176 = !DILocation(line: 51, column: 23, scope: !161)
!177 = distinct !{!177, !163, !178, !29, !30, !31}
!178 = !DILocation(line: 52, column: 3, scope: !161)
!179 = !DILocation(line: 53, column: 1, scope: !161)
!180 = distinct !{!180, !163, !178, !29, !31, !30}
!181 = distinct !DISubprogram(name: "n19_sin_libcall", scope: !1, file: !1, line: 55, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!182 = !DILocation(line: 57, column: 21, scope: !181)
!183 = !DILocation(line: 57, column: 3, scope: !181)
!184 = !DILocation(line: 57, column: 26, scope: !181)
!185 = !DILocation(line: 57, column: 47, scope: !181)
!186 = !DILocation(line: 42, column: 70, scope: !187, inlinedAt: !189)
!187 = distinct !DISubprogram(name: "sin", scope: !188, file: !188, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!188 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/trigonometric_functions.h", directory: "")
!189 = distinct !DILocation(line: 57, column: 38, scope: !181)
!190 = !DILocation(line: 57, column: 31, scope: !181)
!191 = !DILocation(line: 57, column: 36, scope: !181)
!192 = distinct !{!192, !183, !193, !29, !30, !31}
!193 = !DILocation(line: 57, column: 51, scope: !181)
!194 = !DILocation(line: 58, column: 1, scope: !181)
!195 = distinct !{!195, !183, !193, !29, !31, !30}
