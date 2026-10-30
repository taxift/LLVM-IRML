; ModuleID = 'n11_int_float_conv.cpp'
source_filename = "n11_int_float_conv.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n11_i32_to_f32PfPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %23, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = icmp ult i32 %2, 8, !dbg !12
  br i1 %7, label %21, label %8, !dbg !12

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !12
  br label %10, !dbg !12

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !13
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !14
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !14, !tbaa !15
  %14 = sitofp <8 x i32> %13 to <8 x float>, !dbg !14
  %15 = fmul <8 x float> %14, <float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01>, !dbg !19
  %16 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !20
  store <8 x float> %15, ptr %16, align 4, !dbg !21, !tbaa !22
  %17 = add nuw i64 %11, 8, !dbg !13
  %18 = icmp eq i64 %17, %9, !dbg !13
  br i1 %18, label %19, label %10, !dbg !13, !llvm.loop !24

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !12
  br i1 %20, label %23, label %21, !dbg !12

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !12

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !29

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !14
  %27 = load i32, ptr %26, align 4, !dbg !14, !tbaa !15
  %28 = sitofp i32 %27 to float, !dbg !14
  %29 = fmul float %28, 5.000000e-01, !dbg !19
  %30 = getelementptr inbounds float, ptr %0, i64 %25, !dbg !20
  store float %29, ptr %30, align 4, !dbg !21, !tbaa !22
  %31 = add nuw nsw i64 %25, 1, !dbg !13
  %32 = icmp eq i64 %31, %6, !dbg !11
  br i1 %32, label %23, label %24, !dbg !12, !llvm.loop !30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z20n11_f32_to_i16_truncPsPKfi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !31 {
  %4 = icmp sgt i32 %2, 0, !dbg !32
  br i1 %4, label %5, label %22, !dbg !33

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !32
  %7 = icmp ult i32 %2, 8, !dbg !33
  br i1 %7, label %20, label %8, !dbg !33

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !33
  br label %10, !dbg !33

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !34
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !35
  %13 = load <8 x float>, ptr %12, align 4, !dbg !35, !tbaa !22
  %14 = fptosi <8 x float> %13 to <8 x i16>, !dbg !35
  %15 = getelementptr inbounds i16, ptr %0, i64 %11, !dbg !36
  store <8 x i16> %14, ptr %15, align 2, !dbg !37, !tbaa !38
  %16 = add nuw i64 %11, 8, !dbg !34
  %17 = icmp eq i64 %16, %9, !dbg !34
  br i1 %17, label %18, label %10, !dbg !34, !llvm.loop !40

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !33
  br i1 %19, label %22, label %20, !dbg !33

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !33

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !42

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !35
  %26 = load float, ptr %25, align 4, !dbg !35, !tbaa !22
  %27 = fptosi float %26 to i16, !dbg !35
  %28 = getelementptr inbounds i16, ptr %0, i64 %24, !dbg !36
  store i16 %27, ptr %28, align 2, !dbg !37, !tbaa !38
  %29 = add nuw nsw i64 %24, 1, !dbg !34
  %30 = icmp eq i64 %29, %6, !dbg !32
  br i1 %30, label %22, label %23, !dbg !33, !llvm.loop !43
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n11_u8_to_f64PdPKhi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !44 {
  %4 = icmp sgt i32 %2, 0, !dbg !45
  br i1 %4, label %5, label %23, !dbg !46

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !45
  %7 = icmp ult i32 %2, 4, !dbg !46
  br i1 %7, label %21, label %8, !dbg !46

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !46
  br label %10, !dbg !46

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !47
  %12 = getelementptr inbounds i8, ptr %1, i64 %11, !dbg !48
  %13 = load <4 x i8>, ptr %12, align 1, !dbg !48, !tbaa !49
  %14 = uitofp <4 x i8> %13 to <4 x double>, !dbg !48
  %15 = fdiv <4 x double> %14, <double 2.550000e+02, double 2.550000e+02, double 2.550000e+02, double 2.550000e+02>, !dbg !50
  %16 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !51
  store <4 x double> %15, ptr %16, align 8, !dbg !52, !tbaa !53
  %17 = add nuw i64 %11, 4, !dbg !47
  %18 = icmp eq i64 %17, %9, !dbg !47
  br i1 %18, label %19, label %10, !dbg !47, !llvm.loop !55

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !46
  br i1 %20, label %23, label %21, !dbg !46

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !46

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !57

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i8, ptr %1, i64 %25, !dbg !48
  %27 = load i8, ptr %26, align 1, !dbg !48, !tbaa !49
  %28 = uitofp i8 %27 to double, !dbg !48
  %29 = fdiv double %28, 2.550000e+02, !dbg !50
  %30 = getelementptr inbounds double, ptr %0, i64 %25, !dbg !51
  store double %29, ptr %30, align 8, !dbg !52, !tbaa !53
  %31 = add nuw nsw i64 %25, 1, !dbg !47
  %32 = icmp eq i64 %31, %6, !dbg !45
  br i1 %32, label %23, label %24, !dbg !46, !llvm.loop !58
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z20n11_f64_to_i64_roundPlPKdi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !59 {
  %4 = icmp sgt i32 %2, 0, !dbg !60
  br i1 %4, label %5, label %23, !dbg !61

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !60
  %7 = icmp ult i32 %2, 4, !dbg !61
  br i1 %7, label %21, label %8, !dbg !61

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !61
  br label %10, !dbg !61

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !62
  %12 = getelementptr inbounds double, ptr %1, i64 %11, !dbg !63
  %13 = load <4 x double>, ptr %12, align 8, !dbg !63, !tbaa !53
  %14 = tail call <4 x double> @llvm.round.v4f64(<4 x double> %13), !dbg !64
  %15 = fptosi <4 x double> %14 to <4 x i64>, !dbg !64
  %16 = getelementptr inbounds i64, ptr %0, i64 %11, !dbg !65
  store <4 x i64> %15, ptr %16, align 8, !dbg !66, !tbaa !67
  %17 = add nuw i64 %11, 4, !dbg !62
  %18 = icmp eq i64 %17, %9, !dbg !62
  br i1 %18, label %19, label %10, !dbg !62, !llvm.loop !69

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !61
  br i1 %20, label %23, label %21, !dbg !61

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !61

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !71

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds double, ptr %1, i64 %25, !dbg !63
  %27 = load double, ptr %26, align 8, !dbg !63, !tbaa !53
  %28 = tail call double @llvm.round.f64(double %27), !dbg !64
  %29 = fptosi double %28 to i64, !dbg !64
  %30 = getelementptr inbounds i64, ptr %0, i64 %25, !dbg !65
  store i64 %29, ptr %30, align 8, !dbg !66, !tbaa !67
  %31 = add nuw nsw i64 %25, 1, !dbg !62
  %32 = icmp eq i64 %31, %6, !dbg !60
  br i1 %32, label %23, label %24, !dbg !61, !llvm.loop !72
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z19n11_f32_to_u8_clampPhPKfi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !73 {
  %4 = icmp sgt i32 %2, 0, !dbg !74
  br i1 %4, label %5, label %28, !dbg !75

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !74
  %7 = icmp ult i32 %2, 8, !dbg !75
  br i1 %7, label %26, label %8, !dbg !75

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !75
  br label %10, !dbg !75

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %22, %10 ], !dbg !76
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !77
  %13 = load <8 x float>, ptr %12, align 4, !dbg !77, !tbaa !22
  %14 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %13, <8 x float> <float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02>, <8 x float> <float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01>), !dbg !78
  %15 = tail call <8 x float> @llvm.floor.v8f32(<8 x float> %14), !dbg !79
  %16 = fcmp olt <8 x float> %15, zeroinitializer, !dbg !83
  %17 = fcmp ogt <8 x float> %15, <float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02>, !dbg !84
  %18 = select <8 x i1> %17, <8 x float> <float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 2.550000e+02>, <8 x float> %15, !dbg !84
  %19 = select <8 x i1> %16, <8 x float> zeroinitializer, <8 x float> %18, !dbg !84
  %20 = fptoui <8 x float> %19 to <8 x i8>, !dbg !85
  %21 = getelementptr inbounds i8, ptr %0, i64 %11, !dbg !86
  store <8 x i8> %20, ptr %21, align 1, !dbg !87, !tbaa !49
  %22 = add nuw i64 %11, 8, !dbg !76
  %23 = icmp eq i64 %22, %9, !dbg !76
  br i1 %23, label %24, label %10, !dbg !76, !llvm.loop !88

24:                                               ; preds = %10
  %25 = icmp eq i64 %9, %6, !dbg !75
  br i1 %25, label %28, label %26, !dbg !75

26:                                               ; preds = %5, %24
  %27 = phi i64 [ 0, %5 ], [ %9, %24 ]
  br label %29, !dbg !75

28:                                               ; preds = %29, %24, %3
  ret void, !dbg !90

29:                                               ; preds = %26, %29
  %30 = phi i64 [ %41, %29 ], [ %27, %26 ]
  %31 = getelementptr inbounds float, ptr %1, i64 %30, !dbg !77
  %32 = load float, ptr %31, align 4, !dbg !77, !tbaa !22
  %33 = tail call float @llvm.fmuladd.f32(float %32, float 2.550000e+02, float 5.000000e-01), !dbg !78
  %34 = tail call noundef float @llvm.floor.f32(float %33), !dbg !79
  %35 = fcmp olt float %34, 0.000000e+00, !dbg !83
  %36 = fcmp ogt float %34, 2.550000e+02, !dbg !84
  %37 = select i1 %36, float 2.550000e+02, float %34, !dbg !84
  %38 = select i1 %35, float 0.000000e+00, float %37, !dbg !84
  %39 = fptoui float %38 to i8, !dbg !85
  %40 = getelementptr inbounds i8, ptr %0, i64 %30, !dbg !86
  store i8 %39, ptr %40, align 1, !dbg !87, !tbaa !49
  %41 = add nuw nsw i64 %30, 1, !dbg !76
  %42 = icmp eq i64 %41, %6, !dbg !74
  br i1 %42, label %28, label %29, !dbg !75, !llvm.loop !91
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n11_u64_to_f32PfPKmi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !92 {
  %4 = icmp sgt i32 %2, 0, !dbg !93
  br i1 %4, label %5, label %22, !dbg !94

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !93
  %7 = icmp ult i32 %2, 4, !dbg !94
  br i1 %7, label %20, label %8, !dbg !94

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !94
  br label %10, !dbg !94

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !95
  %12 = getelementptr inbounds i64, ptr %1, i64 %11, !dbg !96
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !96, !tbaa !67
  %14 = uitofp <4 x i64> %13 to <4 x float>, !dbg !96
  %15 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !97
  store <4 x float> %14, ptr %15, align 4, !dbg !98, !tbaa !22
  %16 = add nuw i64 %11, 4, !dbg !95
  %17 = icmp eq i64 %16, %9, !dbg !95
  br i1 %17, label %18, label %10, !dbg !95, !llvm.loop !99

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !94
  br i1 %19, label %22, label %20, !dbg !94

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !94

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !101

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i64, ptr %1, i64 %24, !dbg !96
  %26 = load i64, ptr %25, align 8, !dbg !96, !tbaa !67
  %27 = uitofp i64 %26 to float, !dbg !96
  %28 = getelementptr inbounds float, ptr %0, i64 %24, !dbg !97
  store float %27, ptr %28, align 4, !dbg !98, !tbaa !22
  %29 = add nuw nsw i64 %24, 1, !dbg !95
  %30 = icmp eq i64 %29, %6, !dbg !93
  br i1 %30, label %22, label %23, !dbg !94, !llvm.loop !102
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n11_f32_to_u32PjPKfi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !103 {
  %4 = icmp sgt i32 %2, 0, !dbg !104
  br i1 %4, label %5, label %22, !dbg !105

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !104
  %7 = icmp ult i32 %2, 8, !dbg !105
  br i1 %7, label %20, label %8, !dbg !105

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !105
  br label %10, !dbg !105

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !106
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !107
  %13 = load <8 x float>, ptr %12, align 4, !dbg !107, !tbaa !22
  %14 = fptoui <8 x float> %13 to <8 x i32>, !dbg !107
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !108
  store <8 x i32> %14, ptr %15, align 4, !dbg !109, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !106
  %17 = icmp eq i64 %16, %9, !dbg !106
  br i1 %17, label %18, label %10, !dbg !106, !llvm.loop !110

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !105
  br i1 %19, label %22, label %20, !dbg !105

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !105

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !112

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !107
  %26 = load float, ptr %25, align 4, !dbg !107, !tbaa !22
  %27 = fptoui float %26 to i32, !dbg !107
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !108
  store i32 %27, ptr %28, align 4, !dbg !109, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !106
  %30 = icmp eq i64 %29, %6, !dbg !104
  br i1 %30, label %22, label %23, !dbg !105, !llvm.loop !113
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z15n11_mixed_accumPKiPKfi(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #2 !dbg !114 {
  %4 = icmp sgt i32 %2, 0, !dbg !115
  br i1 %4, label %5, label %29, !dbg !116

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !115
  %7 = icmp ult i32 %2, 4, !dbg !116
  br i1 %7, label %26, label %8, !dbg !116

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !116
  br label %10, !dbg !116

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ], !dbg !117
  %12 = phi <4 x i64> [ zeroinitializer, %8 ], [ %20, %10 ]
  %13 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !118
  %14 = load <4 x i32>, ptr %13, align 4, !dbg !118, !tbaa !15
  %15 = sitofp <4 x i32> %14 to <4 x float>, !dbg !118
  %16 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !119
  %17 = load <4 x float>, ptr %16, align 4, !dbg !119, !tbaa !22
  %18 = fmul <4 x float> %17, %15, !dbg !120
  %19 = fptosi <4 x float> %18 to <4 x i64>, !dbg !121
  %20 = add <4 x i64> %12, %19, !dbg !122
  %21 = add nuw i64 %11, 4, !dbg !117
  %22 = icmp eq i64 %21, %9, !dbg !117
  br i1 %22, label %23, label %10, !dbg !117, !llvm.loop !123

23:                                               ; preds = %10
  %24 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %20), !dbg !116
  %25 = icmp eq i64 %9, %6, !dbg !116
  br i1 %25, label %29, label %26, !dbg !116

26:                                               ; preds = %5, %23
  %27 = phi i64 [ 0, %5 ], [ %9, %23 ]
  %28 = phi i64 [ 0, %5 ], [ %24, %23 ]
  br label %31, !dbg !116

29:                                               ; preds = %31, %23, %3
  %30 = phi i64 [ 0, %3 ], [ %24, %23 ], [ %41, %31 ], !dbg !125
  ret i64 %30, !dbg !126

31:                                               ; preds = %26, %31
  %32 = phi i64 [ %42, %31 ], [ %27, %26 ]
  %33 = phi i64 [ %41, %31 ], [ %28, %26 ]
  %34 = getelementptr inbounds i32, ptr %0, i64 %32, !dbg !118
  %35 = load i32, ptr %34, align 4, !dbg !118, !tbaa !15
  %36 = sitofp i32 %35 to float, !dbg !118
  %37 = getelementptr inbounds float, ptr %1, i64 %32, !dbg !119
  %38 = load float, ptr %37, align 4, !dbg !119, !tbaa !22
  %39 = fmul float %38, %36, !dbg !120
  %40 = fptosi float %39 to i64, !dbg !121
  %41 = add nsw i64 %33, %40, !dbg !122
  %42 = add nuw nsw i64 %32, 1, !dbg !117
  %43 = icmp eq i64 %42, %6, !dbg !115
  br i1 %43, label %29, label %31, !dbg !116, !llvm.loop !127
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.floor.f32(float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.round.v4f64(<4 x double>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n11_int_float_conv.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n11_i32_to_f32", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 21, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 6, column: 26, scope: !8)
!14 = !DILocation(line: 6, column: 44, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 6, column: 50, scope: !8)
!20 = !DILocation(line: 6, column: 31, scope: !8)
!21 = !DILocation(line: 6, column: 36, scope: !8)
!22 = !{!23, !23, i64 0}
!23 = !{!"float", !17, i64 0}
!24 = distinct !{!24, !12, !25, !26, !27, !28}
!25 = !DILocation(line: 6, column: 52, scope: !8)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!"llvm.loop.isvectorized", i32 1}
!28 = !{!"llvm.loop.unroll.runtime.disable"}
!29 = !DILocation(line: 7, column: 1, scope: !8)
!30 = distinct !{!30, !12, !25, !26, !28, !27}
!31 = distinct !DISubprogram(name: "n11_f32_to_i16_trunc", scope: !1, file: !1, line: 9, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 11, column: 21, scope: !31)
!33 = !DILocation(line: 11, column: 3, scope: !31)
!34 = !DILocation(line: 11, column: 26, scope: !31)
!35 = !DILocation(line: 11, column: 46, scope: !31)
!36 = !DILocation(line: 11, column: 31, scope: !31)
!37 = !DILocation(line: 11, column: 36, scope: !31)
!38 = !{!39, !39, i64 0}
!39 = !{!"short", !17, i64 0}
!40 = distinct !{!40, !33, !41, !26, !27, !28}
!41 = !DILocation(line: 11, column: 50, scope: !31)
!42 = !DILocation(line: 12, column: 1, scope: !31)
!43 = distinct !{!43, !33, !41, !26, !28, !27}
!44 = distinct !DISubprogram(name: "n11_u8_to_f64", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = !DILocation(line: 15, column: 21, scope: !44)
!46 = !DILocation(line: 15, column: 3, scope: !44)
!47 = !DILocation(line: 15, column: 26, scope: !44)
!48 = !DILocation(line: 15, column: 38, scope: !44)
!49 = !{!17, !17, i64 0}
!50 = !DILocation(line: 15, column: 43, scope: !44)
!51 = !DILocation(line: 15, column: 31, scope: !44)
!52 = !DILocation(line: 15, column: 36, scope: !44)
!53 = !{!54, !54, i64 0}
!54 = !{!"double", !17, i64 0}
!55 = distinct !{!55, !46, !56, !26, !27, !28}
!56 = !DILocation(line: 15, column: 45, scope: !44)
!57 = !DILocation(line: 16, column: 1, scope: !44)
!58 = distinct !{!58, !46, !56, !26, !28, !27}
!59 = distinct !DISubprogram(name: "n11_f64_to_i64_round", scope: !1, file: !1, line: 18, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = !DILocation(line: 20, column: 21, scope: !59)
!61 = !DILocation(line: 20, column: 3, scope: !59)
!62 = !DILocation(line: 20, column: 26, scope: !59)
!63 = !DILocation(line: 20, column: 57, scope: !59)
!64 = !DILocation(line: 20, column: 46, scope: !59)
!65 = !DILocation(line: 20, column: 31, scope: !59)
!66 = !DILocation(line: 20, column: 36, scope: !59)
!67 = !{!68, !68, i64 0}
!68 = !{!"long", !17, i64 0}
!69 = distinct !{!69, !61, !70, !26, !27, !28}
!70 = !DILocation(line: 20, column: 62, scope: !59)
!71 = !DILocation(line: 21, column: 1, scope: !59)
!72 = distinct !{!72, !61, !70, !26, !28, !27}
!73 = distinct !DISubprogram(name: "n11_f32_to_u8_clamp", scope: !1, file: !1, line: 23, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!74 = !DILocation(line: 25, column: 21, scope: !73)
!75 = !DILocation(line: 25, column: 3, scope: !73)
!76 = !DILocation(line: 25, column: 26, scope: !73)
!77 = !DILocation(line: 26, column: 26, scope: !73)
!78 = !DILocation(line: 26, column: 40, scope: !73)
!79 = !DILocation(line: 47, column: 94, scope: !80, inlinedAt: !82)
!80 = distinct !DISubprogram(name: "floor", scope: !81, file: !81, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/rounding_functions.h", directory: "")
!82 = distinct !DILocation(line: 26, column: 15, scope: !73)
!83 = !DILocation(line: 27, column: 11, scope: !73)
!84 = !DILocation(line: 27, column: 9, scope: !73)
!85 = !DILocation(line: 28, column: 20, scope: !73)
!86 = !DILocation(line: 28, column: 5, scope: !73)
!87 = !DILocation(line: 28, column: 10, scope: !73)
!88 = distinct !{!88, !75, !89, !26, !27, !28}
!89 = !DILocation(line: 29, column: 3, scope: !73)
!90 = !DILocation(line: 30, column: 1, scope: !73)
!91 = distinct !{!91, !75, !89, !26, !28, !27}
!92 = distinct !DISubprogram(name: "n11_u64_to_f32", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DILocation(line: 33, column: 21, scope: !92)
!94 = !DILocation(line: 33, column: 3, scope: !92)
!95 = !DILocation(line: 33, column: 26, scope: !92)
!96 = !DILocation(line: 33, column: 44, scope: !92)
!97 = !DILocation(line: 33, column: 31, scope: !92)
!98 = !DILocation(line: 33, column: 36, scope: !92)
!99 = distinct !{!99, !94, !100, !26, !27, !28}
!100 = !DILocation(line: 33, column: 48, scope: !92)
!101 = !DILocation(line: 34, column: 1, scope: !92)
!102 = distinct !{!102, !94, !100, !26, !28, !27}
!103 = distinct !DISubprogram(name: "n11_f32_to_u32", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = !DILocation(line: 37, column: 21, scope: !103)
!105 = !DILocation(line: 37, column: 3, scope: !103)
!106 = !DILocation(line: 37, column: 26, scope: !103)
!107 = !DILocation(line: 37, column: 47, scope: !103)
!108 = !DILocation(line: 37, column: 31, scope: !103)
!109 = !DILocation(line: 37, column: 36, scope: !103)
!110 = distinct !{!110, !105, !111, !26, !27, !28}
!111 = !DILocation(line: 37, column: 51, scope: !103)
!112 = !DILocation(line: 38, column: 1, scope: !103)
!113 = distinct !{!113, !105, !111, !26, !28, !27}
!114 = distinct !DISubprogram(name: "n11_mixed_accum", scope: !1, file: !1, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!115 = !DILocation(line: 43, column: 21, scope: !114)
!116 = !DILocation(line: 43, column: 3, scope: !114)
!117 = !DILocation(line: 43, column: 26, scope: !114)
!118 = !DILocation(line: 43, column: 50, scope: !114)
!119 = !DILocation(line: 43, column: 58, scope: !114)
!120 = !DILocation(line: 43, column: 56, scope: !114)
!121 = !DILocation(line: 43, column: 44, scope: !114)
!122 = !DILocation(line: 43, column: 33, scope: !114)
!123 = distinct !{!123, !116, !124, !26, !27, !28}
!124 = !DILocation(line: 43, column: 62, scope: !114)
!125 = !DILocation(line: 0, scope: !114)
!126 = !DILocation(line: 44, column: 3, scope: !114)
!127 = distinct !{!127, !116, !124, !26, !28, !27}
