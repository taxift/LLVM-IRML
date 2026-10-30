; ModuleID = 'n07_gather_scatter.cpp'
source_filename = "n07_gather_scatter.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n07_gather_f32PfPKfPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = icmp sgt i32 %3, 0, !dbg !11
  br i1 %5, label %6, label %25, !dbg !12

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !11
  %8 = icmp ult i32 %3, 8, !dbg !12
  br i1 %8, label %23, label %9, !dbg !12

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !12
  br label %11, !dbg !12

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %19, %11 ], !dbg !13
  %13 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !14
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !14, !tbaa !15
  %15 = sext <8 x i32> %14 to <8 x i64>, !dbg !19
  %16 = getelementptr inbounds float, ptr %1, <8 x i64> %15, !dbg !19
  %17 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %16, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !19, !tbaa !20
  %18 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !22
  store <8 x float> %17, ptr %18, align 4, !dbg !23, !tbaa !20
  %19 = add nuw i64 %12, 8, !dbg !13
  %20 = icmp eq i64 %19, %10, !dbg !13
  br i1 %20, label %21, label %11, !dbg !13, !llvm.loop !24

21:                                               ; preds = %11
  %22 = icmp eq i64 %10, %7, !dbg !12
  br i1 %22, label %25, label %23, !dbg !12

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %10, %21 ]
  br label %26, !dbg !12

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !29

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %34, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds i32, ptr %2, i64 %27, !dbg !14
  %29 = load i32, ptr %28, align 4, !dbg !14, !tbaa !15
  %30 = sext i32 %29 to i64, !dbg !19
  %31 = getelementptr inbounds float, ptr %1, i64 %30, !dbg !19
  %32 = load float, ptr %31, align 4, !dbg !19, !tbaa !20
  %33 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !22
  store float %32, ptr %33, align 4, !dbg !23, !tbaa !20
  %34 = add nuw nsw i64 %27, 1, !dbg !13
  %35 = icmp eq i64 %34, %7, !dbg !11
  br i1 %35, label %25, label %26, !dbg !12, !llvm.loop !30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z21n07_gather_i64_u16idxPlPKlPKti(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !31 {
  %5 = icmp sgt i32 %3, 0, !dbg !32
  br i1 %5, label %6, label %26, !dbg !33

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !32
  %8 = icmp ult i32 %3, 4, !dbg !33
  br i1 %8, label %24, label %9, !dbg !33

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483644, !dbg !33
  br label %11, !dbg !33

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %20, %11 ], !dbg !34
  %13 = getelementptr inbounds i16, ptr %2, i64 %12, !dbg !35
  %14 = load <4 x i16>, ptr %13, align 2, !dbg !35, !tbaa !36
  %15 = zext <4 x i16> %14 to <4 x i64>, !dbg !38
  %16 = getelementptr inbounds i64, ptr %1, <4 x i64> %15, !dbg !38
  %17 = tail call <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr> %16, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>, <4 x i64> poison), !dbg !38, !tbaa !39
  %18 = shl nsw <4 x i64> %17, <i64 1, i64 1, i64 1, i64 1>, !dbg !41
  %19 = getelementptr inbounds i64, ptr %0, i64 %12, !dbg !42
  store <4 x i64> %18, ptr %19, align 8, !dbg !43, !tbaa !39
  %20 = add nuw i64 %12, 4, !dbg !34
  %21 = icmp eq i64 %20, %10, !dbg !34
  br i1 %21, label %22, label %11, !dbg !34, !llvm.loop !44

22:                                               ; preds = %11
  %23 = icmp eq i64 %10, %7, !dbg !33
  br i1 %23, label %26, label %24, !dbg !33

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !33

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !46

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %36, %27 ], [ %25, %24 ]
  %29 = getelementptr inbounds i16, ptr %2, i64 %28, !dbg !35
  %30 = load i16, ptr %29, align 2, !dbg !35, !tbaa !36
  %31 = zext i16 %30 to i64, !dbg !38
  %32 = getelementptr inbounds i64, ptr %1, i64 %31, !dbg !38
  %33 = load i64, ptr %32, align 8, !dbg !38, !tbaa !39
  %34 = shl nsw i64 %33, 1, !dbg !41
  %35 = getelementptr inbounds i64, ptr %0, i64 %28, !dbg !42
  store i64 %34, ptr %35, align 8, !dbg !43, !tbaa !39
  %36 = add nuw nsw i64 %28, 1, !dbg !34
  %37 = icmp eq i64 %36, %7, !dbg !32
  br i1 %37, label %26, label %27, !dbg !33, !llvm.loop !47
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n07_scatter_f64PdPKdPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !48 {
  %5 = icmp sgt i32 %3, 0, !dbg !49
  br i1 %5, label %6, label %25, !dbg !50

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !49
  %8 = icmp ult i32 %3, 4, !dbg !50
  br i1 %8, label %23, label %9, !dbg !50

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483644, !dbg !50
  br label %11, !dbg !50

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %19, %11 ], !dbg !51
  %13 = getelementptr inbounds double, ptr %1, i64 %12, !dbg !52
  %14 = load <4 x double>, ptr %13, align 8, !dbg !52, !tbaa !53
  %15 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !55
  %16 = load <4 x i32>, ptr %15, align 4, !dbg !55, !tbaa !15
  %17 = sext <4 x i32> %16 to <4 x i64>, !dbg !56
  %18 = getelementptr inbounds double, ptr %0, <4 x i64> %17, !dbg !56
  tail call void @llvm.masked.scatter.v4f64.v4p0(<4 x double> %14, <4 x ptr> %18, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>), !dbg !57, !tbaa !53
  %19 = add nuw i64 %12, 4, !dbg !51
  %20 = icmp eq i64 %19, %10, !dbg !51
  br i1 %20, label %21, label %11, !dbg !51, !llvm.loop !58

21:                                               ; preds = %11
  %22 = icmp eq i64 %10, %7, !dbg !50
  br i1 %22, label %25, label %23, !dbg !50

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %10, %21 ]
  br label %26, !dbg !50

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !60

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %34, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds double, ptr %1, i64 %27, !dbg !52
  %29 = load double, ptr %28, align 8, !dbg !52, !tbaa !53
  %30 = getelementptr inbounds i32, ptr %2, i64 %27, !dbg !55
  %31 = load i32, ptr %30, align 4, !dbg !55, !tbaa !15
  %32 = sext i32 %31 to i64, !dbg !56
  %33 = getelementptr inbounds double, ptr %0, i64 %32, !dbg !56
  store double %29, ptr %33, align 8, !dbg !57, !tbaa !53
  %34 = add nuw nsw i64 %27, 1, !dbg !51
  %35 = icmp eq i64 %34, %7, !dbg !49
  br i1 %35, label %25, label %26, !dbg !50, !llvm.loop !61
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n07_gather_scatterPiPKiS1_S1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, ptr noalias nocapture noundef readonly %3, i32 noundef %4) local_unnamed_addr #0 !dbg !62 {
  %6 = icmp sgt i32 %4, 0, !dbg !63
  br i1 %6, label %7, label %30, !dbg !64

7:                                                ; preds = %5
  %8 = zext nneg i32 %4 to i64, !dbg !63
  %9 = icmp ult i32 %4, 8, !dbg !64
  br i1 %9, label %28, label %10, !dbg !64

10:                                               ; preds = %7
  %11 = and i64 %8, 2147483640, !dbg !64
  br label %12, !dbg !64

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %24, %12 ], !dbg !65
  %14 = getelementptr inbounds i32, ptr %2, i64 %13, !dbg !66
  %15 = load <8 x i32>, ptr %14, align 4, !dbg !66, !tbaa !15
  %16 = sext <8 x i32> %15 to <8 x i64>, !dbg !67
  %17 = getelementptr inbounds i32, ptr %1, <8 x i64> %16, !dbg !67
  %18 = tail call <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr> %17, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x i32> poison), !dbg !67, !tbaa !15
  %19 = add nsw <8 x i32> %18, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !68
  %20 = getelementptr inbounds i32, ptr %3, i64 %13, !dbg !69
  %21 = load <8 x i32>, ptr %20, align 4, !dbg !69, !tbaa !15
  %22 = sext <8 x i32> %21 to <8 x i64>, !dbg !70
  %23 = getelementptr inbounds i32, ptr %0, <8 x i64> %22, !dbg !70
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %19, <8 x ptr> %23, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !71, !tbaa !15
  %24 = add nuw i64 %13, 8, !dbg !65
  %25 = icmp eq i64 %24, %11, !dbg !65
  br i1 %25, label %26, label %12, !dbg !65, !llvm.loop !72

26:                                               ; preds = %12
  %27 = icmp eq i64 %11, %8, !dbg !64
  br i1 %27, label %30, label %28, !dbg !64

28:                                               ; preds = %7, %26
  %29 = phi i64 [ 0, %7 ], [ %11, %26 ]
  br label %31, !dbg !64

30:                                               ; preds = %31, %26, %5
  ret void, !dbg !74

31:                                               ; preds = %28, %31
  %32 = phi i64 [ %43, %31 ], [ %29, %28 ]
  %33 = getelementptr inbounds i32, ptr %2, i64 %32, !dbg !66
  %34 = load i32, ptr %33, align 4, !dbg !66, !tbaa !15
  %35 = sext i32 %34 to i64, !dbg !67
  %36 = getelementptr inbounds i32, ptr %1, i64 %35, !dbg !67
  %37 = load i32, ptr %36, align 4, !dbg !67, !tbaa !15
  %38 = add nsw i32 %37, 1, !dbg !68
  %39 = getelementptr inbounds i32, ptr %3, i64 %32, !dbg !69
  %40 = load i32, ptr %39, align 4, !dbg !69, !tbaa !15
  %41 = sext i32 %40 to i64, !dbg !70
  %42 = getelementptr inbounds i32, ptr %0, i64 %41, !dbg !70
  store i32 %38, ptr %42, align 4, !dbg !71, !tbaa !15
  %43 = add nuw nsw i64 %32, 1, !dbg !65
  %44 = icmp eq i64 %43, %8, !dbg !63
  br i1 %44, label %30, label %31, !dbg !64, !llvm.loop !75
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z14n07_sparse_dotPKfPKiS0_i(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #1 !dbg !76 {
  %5 = icmp sgt i32 %3, 0, !dbg !77
  br i1 %5, label %6, label %30, !dbg !78

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !77
  %8 = icmp ult i32 %3, 8, !dbg !78
  br i1 %8, label %27, label %9, !dbg !78

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !78
  br label %11, !dbg !78

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %22, %11 ], !dbg !79
  %13 = phi <8 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %9 ], [ %21, %11 ]
  %14 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !80
  %15 = load <8 x float>, ptr %14, align 4, !dbg !80, !tbaa !20
  %16 = getelementptr inbounds i32, ptr %1, i64 %12, !dbg !81
  %17 = load <8 x i32>, ptr %16, align 4, !dbg !81, !tbaa !15
  %18 = sext <8 x i32> %17 to <8 x i64>, !dbg !82
  %19 = getelementptr inbounds float, ptr %2, <8 x i64> %18, !dbg !82
  %20 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %19, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !82, !tbaa !20
  %21 = tail call reassoc <8 x float> @llvm.fmuladd.v8f32(<8 x float> %15, <8 x float> %20, <8 x float> %13), !dbg !83
  %22 = add nuw i64 %12, 8, !dbg !79
  %23 = icmp eq i64 %22, %10, !dbg !79
  br i1 %23, label %24, label %11, !dbg !79, !llvm.loop !84

24:                                               ; preds = %11
  %25 = tail call reassoc float @llvm.vector.reduce.fadd.v8f32(float -0.000000e+00, <8 x float> %21), !dbg !78
  %26 = icmp eq i64 %10, %7, !dbg !78
  br i1 %26, label %30, label %27, !dbg !78

27:                                               ; preds = %6, %24
  %28 = phi i64 [ 0, %6 ], [ %10, %24 ]
  %29 = phi float [ 0.000000e+00, %6 ], [ %25, %24 ]
  br label %32, !dbg !78

30:                                               ; preds = %32, %24, %4
  %31 = phi float [ 0.000000e+00, %4 ], [ %25, %24 ], [ %42, %32 ], !dbg !86
  ret float %31, !dbg !87

32:                                               ; preds = %27, %32
  %33 = phi i64 [ %43, %32 ], [ %28, %27 ]
  %34 = phi float [ %42, %32 ], [ %29, %27 ]
  %35 = getelementptr inbounds float, ptr %0, i64 %33, !dbg !80
  %36 = load float, ptr %35, align 4, !dbg !80, !tbaa !20
  %37 = getelementptr inbounds i32, ptr %1, i64 %33, !dbg !81
  %38 = load i32, ptr %37, align 4, !dbg !81, !tbaa !15
  %39 = sext i32 %38 to i64, !dbg !82
  %40 = getelementptr inbounds float, ptr %2, i64 %39, !dbg !82
  %41 = load float, ptr %40, align 4, !dbg !82, !tbaa !20
  %42 = tail call reassoc float @llvm.fmuladd.f32(float %36, float %41, float %34), !dbg !83
  %43 = add nuw nsw i64 %33, 1, !dbg !79
  %44 = icmp eq i64 %43, %7, !dbg !77
  br i1 %44, label %30, label %32, !dbg !78, !llvm.loop !88
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10n07_lut_u8PhPKhRA256_S0_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr nocapture noundef nonnull readonly align 1 dereferenceable(256) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !89 {
  %5 = icmp sgt i32 %3, 0, !dbg !90
  br i1 %5, label %6, label %233, !dbg !91

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !90
  %8 = icmp ult i32 %3, 16, !dbg !91
  br i1 %8, label %231, label %9, !dbg !91

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 32, !dbg !91
  br i1 %10, label %154, label %11, !dbg !91

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483616, !dbg !91
  br label %13, !dbg !91

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %147, %13 ], !dbg !92
  %15 = getelementptr inbounds i8, ptr %1, i64 %14, !dbg !93
  %16 = load <32 x i8>, ptr %15, align 1, !dbg !93, !tbaa !94
  %17 = zext <32 x i8> %16 to <32 x i64>, !dbg !95
  %18 = extractelement <32 x i64> %17, i64 0, !dbg !95
  %19 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %18, !dbg !95
  %20 = extractelement <32 x i64> %17, i64 1, !dbg !95
  %21 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %20, !dbg !95
  %22 = extractelement <32 x i64> %17, i64 2, !dbg !95
  %23 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %22, !dbg !95
  %24 = extractelement <32 x i64> %17, i64 3, !dbg !95
  %25 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %24, !dbg !95
  %26 = extractelement <32 x i64> %17, i64 4, !dbg !95
  %27 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %26, !dbg !95
  %28 = extractelement <32 x i64> %17, i64 5, !dbg !95
  %29 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %28, !dbg !95
  %30 = extractelement <32 x i64> %17, i64 6, !dbg !95
  %31 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %30, !dbg !95
  %32 = extractelement <32 x i64> %17, i64 7, !dbg !95
  %33 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %32, !dbg !95
  %34 = extractelement <32 x i64> %17, i64 8, !dbg !95
  %35 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %34, !dbg !95
  %36 = extractelement <32 x i64> %17, i64 9, !dbg !95
  %37 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %36, !dbg !95
  %38 = extractelement <32 x i64> %17, i64 10, !dbg !95
  %39 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %38, !dbg !95
  %40 = extractelement <32 x i64> %17, i64 11, !dbg !95
  %41 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %40, !dbg !95
  %42 = extractelement <32 x i64> %17, i64 12, !dbg !95
  %43 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %42, !dbg !95
  %44 = extractelement <32 x i64> %17, i64 13, !dbg !95
  %45 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %44, !dbg !95
  %46 = extractelement <32 x i64> %17, i64 14, !dbg !95
  %47 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %46, !dbg !95
  %48 = extractelement <32 x i64> %17, i64 15, !dbg !95
  %49 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %48, !dbg !95
  %50 = extractelement <32 x i64> %17, i64 16, !dbg !95
  %51 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %50, !dbg !95
  %52 = extractelement <32 x i64> %17, i64 17, !dbg !95
  %53 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %52, !dbg !95
  %54 = extractelement <32 x i64> %17, i64 18, !dbg !95
  %55 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %54, !dbg !95
  %56 = extractelement <32 x i64> %17, i64 19, !dbg !95
  %57 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %56, !dbg !95
  %58 = extractelement <32 x i64> %17, i64 20, !dbg !95
  %59 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %58, !dbg !95
  %60 = extractelement <32 x i64> %17, i64 21, !dbg !95
  %61 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %60, !dbg !95
  %62 = extractelement <32 x i64> %17, i64 22, !dbg !95
  %63 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %62, !dbg !95
  %64 = extractelement <32 x i64> %17, i64 23, !dbg !95
  %65 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %64, !dbg !95
  %66 = extractelement <32 x i64> %17, i64 24, !dbg !95
  %67 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %66, !dbg !95
  %68 = extractelement <32 x i64> %17, i64 25, !dbg !95
  %69 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %68, !dbg !95
  %70 = extractelement <32 x i64> %17, i64 26, !dbg !95
  %71 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %70, !dbg !95
  %72 = extractelement <32 x i64> %17, i64 27, !dbg !95
  %73 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %72, !dbg !95
  %74 = extractelement <32 x i64> %17, i64 28, !dbg !95
  %75 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %74, !dbg !95
  %76 = extractelement <32 x i64> %17, i64 29, !dbg !95
  %77 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %76, !dbg !95
  %78 = extractelement <32 x i64> %17, i64 30, !dbg !95
  %79 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %78, !dbg !95
  %80 = extractelement <32 x i64> %17, i64 31, !dbg !95
  %81 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %80, !dbg !95
  %82 = load i8, ptr %19, align 1, !dbg !95, !tbaa !94
  %83 = load i8, ptr %21, align 1, !dbg !95, !tbaa !94
  %84 = load i8, ptr %23, align 1, !dbg !95, !tbaa !94
  %85 = load i8, ptr %25, align 1, !dbg !95, !tbaa !94
  %86 = load i8, ptr %27, align 1, !dbg !95, !tbaa !94
  %87 = load i8, ptr %29, align 1, !dbg !95, !tbaa !94
  %88 = load i8, ptr %31, align 1, !dbg !95, !tbaa !94
  %89 = load i8, ptr %33, align 1, !dbg !95, !tbaa !94
  %90 = load i8, ptr %35, align 1, !dbg !95, !tbaa !94
  %91 = load i8, ptr %37, align 1, !dbg !95, !tbaa !94
  %92 = load i8, ptr %39, align 1, !dbg !95, !tbaa !94
  %93 = load i8, ptr %41, align 1, !dbg !95, !tbaa !94
  %94 = load i8, ptr %43, align 1, !dbg !95, !tbaa !94
  %95 = load i8, ptr %45, align 1, !dbg !95, !tbaa !94
  %96 = load i8, ptr %47, align 1, !dbg !95, !tbaa !94
  %97 = load i8, ptr %49, align 1, !dbg !95, !tbaa !94
  %98 = load i8, ptr %51, align 1, !dbg !95, !tbaa !94
  %99 = load i8, ptr %53, align 1, !dbg !95, !tbaa !94
  %100 = load i8, ptr %55, align 1, !dbg !95, !tbaa !94
  %101 = load i8, ptr %57, align 1, !dbg !95, !tbaa !94
  %102 = load i8, ptr %59, align 1, !dbg !95, !tbaa !94
  %103 = load i8, ptr %61, align 1, !dbg !95, !tbaa !94
  %104 = load i8, ptr %63, align 1, !dbg !95, !tbaa !94
  %105 = load i8, ptr %65, align 1, !dbg !95, !tbaa !94
  %106 = load i8, ptr %67, align 1, !dbg !95, !tbaa !94
  %107 = load i8, ptr %69, align 1, !dbg !95, !tbaa !94
  %108 = load i8, ptr %71, align 1, !dbg !95, !tbaa !94
  %109 = load i8, ptr %73, align 1, !dbg !95, !tbaa !94
  %110 = load i8, ptr %75, align 1, !dbg !95, !tbaa !94
  %111 = load i8, ptr %77, align 1, !dbg !95, !tbaa !94
  %112 = load i8, ptr %79, align 1, !dbg !95, !tbaa !94
  %113 = load i8, ptr %81, align 1, !dbg !95, !tbaa !94
  %114 = insertelement <32 x i8> poison, i8 %82, i64 0, !dbg !96
  %115 = insertelement <32 x i8> %114, i8 %83, i64 1, !dbg !96
  %116 = insertelement <32 x i8> %115, i8 %84, i64 2, !dbg !96
  %117 = insertelement <32 x i8> %116, i8 %85, i64 3, !dbg !96
  %118 = insertelement <32 x i8> %117, i8 %86, i64 4, !dbg !96
  %119 = insertelement <32 x i8> %118, i8 %87, i64 5, !dbg !96
  %120 = insertelement <32 x i8> %119, i8 %88, i64 6, !dbg !96
  %121 = insertelement <32 x i8> %120, i8 %89, i64 7, !dbg !96
  %122 = insertelement <32 x i8> %121, i8 %90, i64 8, !dbg !96
  %123 = insertelement <32 x i8> %122, i8 %91, i64 9, !dbg !96
  %124 = insertelement <32 x i8> %123, i8 %92, i64 10, !dbg !96
  %125 = insertelement <32 x i8> %124, i8 %93, i64 11, !dbg !96
  %126 = insertelement <32 x i8> %125, i8 %94, i64 12, !dbg !96
  %127 = insertelement <32 x i8> %126, i8 %95, i64 13, !dbg !96
  %128 = insertelement <32 x i8> %127, i8 %96, i64 14, !dbg !96
  %129 = insertelement <32 x i8> %128, i8 %97, i64 15, !dbg !96
  %130 = insertelement <32 x i8> %129, i8 %98, i64 16, !dbg !96
  %131 = insertelement <32 x i8> %130, i8 %99, i64 17, !dbg !96
  %132 = insertelement <32 x i8> %131, i8 %100, i64 18, !dbg !96
  %133 = insertelement <32 x i8> %132, i8 %101, i64 19, !dbg !96
  %134 = insertelement <32 x i8> %133, i8 %102, i64 20, !dbg !96
  %135 = insertelement <32 x i8> %134, i8 %103, i64 21, !dbg !96
  %136 = insertelement <32 x i8> %135, i8 %104, i64 22, !dbg !96
  %137 = insertelement <32 x i8> %136, i8 %105, i64 23, !dbg !96
  %138 = insertelement <32 x i8> %137, i8 %106, i64 24, !dbg !96
  %139 = insertelement <32 x i8> %138, i8 %107, i64 25, !dbg !96
  %140 = insertelement <32 x i8> %139, i8 %108, i64 26, !dbg !96
  %141 = insertelement <32 x i8> %140, i8 %109, i64 27, !dbg !96
  %142 = insertelement <32 x i8> %141, i8 %110, i64 28, !dbg !96
  %143 = insertelement <32 x i8> %142, i8 %111, i64 29, !dbg !96
  %144 = insertelement <32 x i8> %143, i8 %112, i64 30, !dbg !96
  %145 = insertelement <32 x i8> %144, i8 %113, i64 31, !dbg !96
  %146 = getelementptr inbounds i8, ptr %0, i64 %14, !dbg !96
  store <32 x i8> %145, ptr %146, align 1, !dbg !91, !tbaa !94
  %147 = add nuw i64 %14, 32, !dbg !92
  %148 = icmp eq i64 %147, %12, !dbg !92
  br i1 %148, label %149, label %13, !dbg !92, !llvm.loop !97

149:                                              ; preds = %13
  %150 = icmp eq i64 %12, %7, !dbg !91
  br i1 %150, label %233, label %151, !dbg !91

151:                                              ; preds = %149
  %152 = and i64 %7, 16, !dbg !91
  %153 = icmp eq i64 %152, 0, !dbg !91
  br i1 %153, label %231, label %154, !dbg !91

154:                                              ; preds = %9, %151
  %155 = phi i64 [ %12, %151 ], [ 0, %9 ]
  %156 = and i64 %7, 2147483632, !dbg !91
  br label %157, !dbg !91

157:                                              ; preds = %157, %154
  %158 = phi i64 [ %155, %154 ], [ %227, %157 ], !dbg !92
  %159 = getelementptr inbounds i8, ptr %1, i64 %158, !dbg !93
  %160 = load <16 x i8>, ptr %159, align 1, !dbg !93, !tbaa !94
  %161 = zext <16 x i8> %160 to <16 x i64>, !dbg !95
  %162 = extractelement <16 x i64> %161, i64 0, !dbg !95
  %163 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %162, !dbg !95
  %164 = extractelement <16 x i64> %161, i64 1, !dbg !95
  %165 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %164, !dbg !95
  %166 = extractelement <16 x i64> %161, i64 2, !dbg !95
  %167 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %166, !dbg !95
  %168 = extractelement <16 x i64> %161, i64 3, !dbg !95
  %169 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %168, !dbg !95
  %170 = extractelement <16 x i64> %161, i64 4, !dbg !95
  %171 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %170, !dbg !95
  %172 = extractelement <16 x i64> %161, i64 5, !dbg !95
  %173 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %172, !dbg !95
  %174 = extractelement <16 x i64> %161, i64 6, !dbg !95
  %175 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %174, !dbg !95
  %176 = extractelement <16 x i64> %161, i64 7, !dbg !95
  %177 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %176, !dbg !95
  %178 = extractelement <16 x i64> %161, i64 8, !dbg !95
  %179 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %178, !dbg !95
  %180 = extractelement <16 x i64> %161, i64 9, !dbg !95
  %181 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %180, !dbg !95
  %182 = extractelement <16 x i64> %161, i64 10, !dbg !95
  %183 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %182, !dbg !95
  %184 = extractelement <16 x i64> %161, i64 11, !dbg !95
  %185 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %184, !dbg !95
  %186 = extractelement <16 x i64> %161, i64 12, !dbg !95
  %187 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %186, !dbg !95
  %188 = extractelement <16 x i64> %161, i64 13, !dbg !95
  %189 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %188, !dbg !95
  %190 = extractelement <16 x i64> %161, i64 14, !dbg !95
  %191 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %190, !dbg !95
  %192 = extractelement <16 x i64> %161, i64 15, !dbg !95
  %193 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %192, !dbg !95
  %194 = load i8, ptr %163, align 1, !dbg !95, !tbaa !94
  %195 = load i8, ptr %165, align 1, !dbg !95, !tbaa !94
  %196 = load i8, ptr %167, align 1, !dbg !95, !tbaa !94
  %197 = load i8, ptr %169, align 1, !dbg !95, !tbaa !94
  %198 = load i8, ptr %171, align 1, !dbg !95, !tbaa !94
  %199 = load i8, ptr %173, align 1, !dbg !95, !tbaa !94
  %200 = load i8, ptr %175, align 1, !dbg !95, !tbaa !94
  %201 = load i8, ptr %177, align 1, !dbg !95, !tbaa !94
  %202 = load i8, ptr %179, align 1, !dbg !95, !tbaa !94
  %203 = load i8, ptr %181, align 1, !dbg !95, !tbaa !94
  %204 = load i8, ptr %183, align 1, !dbg !95, !tbaa !94
  %205 = load i8, ptr %185, align 1, !dbg !95, !tbaa !94
  %206 = load i8, ptr %187, align 1, !dbg !95, !tbaa !94
  %207 = load i8, ptr %189, align 1, !dbg !95, !tbaa !94
  %208 = load i8, ptr %191, align 1, !dbg !95, !tbaa !94
  %209 = load i8, ptr %193, align 1, !dbg !95, !tbaa !94
  %210 = insertelement <16 x i8> poison, i8 %194, i64 0, !dbg !96
  %211 = insertelement <16 x i8> %210, i8 %195, i64 1, !dbg !96
  %212 = insertelement <16 x i8> %211, i8 %196, i64 2, !dbg !96
  %213 = insertelement <16 x i8> %212, i8 %197, i64 3, !dbg !96
  %214 = insertelement <16 x i8> %213, i8 %198, i64 4, !dbg !96
  %215 = insertelement <16 x i8> %214, i8 %199, i64 5, !dbg !96
  %216 = insertelement <16 x i8> %215, i8 %200, i64 6, !dbg !96
  %217 = insertelement <16 x i8> %216, i8 %201, i64 7, !dbg !96
  %218 = insertelement <16 x i8> %217, i8 %202, i64 8, !dbg !96
  %219 = insertelement <16 x i8> %218, i8 %203, i64 9, !dbg !96
  %220 = insertelement <16 x i8> %219, i8 %204, i64 10, !dbg !96
  %221 = insertelement <16 x i8> %220, i8 %205, i64 11, !dbg !96
  %222 = insertelement <16 x i8> %221, i8 %206, i64 12, !dbg !96
  %223 = insertelement <16 x i8> %222, i8 %207, i64 13, !dbg !96
  %224 = insertelement <16 x i8> %223, i8 %208, i64 14, !dbg !96
  %225 = insertelement <16 x i8> %224, i8 %209, i64 15, !dbg !96
  %226 = getelementptr inbounds i8, ptr %0, i64 %158, !dbg !96
  store <16 x i8> %225, ptr %226, align 1, !dbg !91, !tbaa !94
  %227 = add nuw i64 %158, 16, !dbg !92
  %228 = icmp eq i64 %227, %156, !dbg !92
  br i1 %228, label %229, label %157, !dbg !92, !llvm.loop !99

229:                                              ; preds = %157
  %230 = icmp eq i64 %156, %7, !dbg !91
  br i1 %230, label %233, label %231, !dbg !91

231:                                              ; preds = %6, %151, %229
  %232 = phi i64 [ 0, %6 ], [ %12, %151 ], [ %156, %229 ]
  br label %234, !dbg !91

233:                                              ; preds = %234, %149, %229, %4
  ret void, !dbg !100

234:                                              ; preds = %231, %234
  %235 = phi i64 [ %242, %234 ], [ %232, %231 ]
  %236 = getelementptr inbounds i8, ptr %1, i64 %235, !dbg !93
  %237 = load i8, ptr %236, align 1, !dbg !93, !tbaa !94
  %238 = zext i8 %237 to i64, !dbg !95
  %239 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %238, !dbg !95
  %240 = load i8, ptr %239, align 1, !dbg !95, !tbaa !94
  %241 = getelementptr inbounds i8, ptr %0, i64 %235, !dbg !96
  store i8 %240, ptr %241, align 1, !dbg !101, !tbaa !94
  %242 = add nuw nsw i64 %235, 1, !dbg !92
  %243 = icmp eq i64 %242, %7, !dbg !90
  br i1 %243, label %233, label %234, !dbg !91, !llvm.loop !102
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr>, i32 immarg, <8 x i1>, <8 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr>, i32 immarg, <4 x i1>, <4 x i64>) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(write)
declare void @llvm.masked.scatter.v4f64.v4p0(<4 x double>, <4 x ptr>, i32 immarg, <4 x i1>) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr>, i32 immarg, <8 x i1>, <8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(write)
declare void @llvm.masked.scatter.v8i32.v8p0(<8 x i32>, <8 x ptr>, i32 immarg, <8 x i1>) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.v8f32(float, <8 x float>) #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(read) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(write) }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n07_gather_scatter.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n07_gather_f32", scope: !1, file: !1, line: 4, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 21, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 6, column: 26, scope: !8)
!14 = !DILocation(line: 6, column: 42, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 6, column: 38, scope: !8)
!20 = !{!21, !21, i64 0}
!21 = !{!"float", !17, i64 0}
!22 = !DILocation(line: 6, column: 31, scope: !8)
!23 = !DILocation(line: 6, column: 36, scope: !8)
!24 = distinct !{!24, !12, !25, !26, !27, !28}
!25 = !DILocation(line: 6, column: 48, scope: !8)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!"llvm.loop.isvectorized", i32 1}
!28 = !{!"llvm.loop.unroll.runtime.disable"}
!29 = !DILocation(line: 7, column: 1, scope: !8)
!30 = distinct !{!30, !12, !25, !26, !28, !27}
!31 = distinct !DISubprogram(name: "n07_gather_i64_u16idx", scope: !1, file: !1, line: 9, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 11, column: 21, scope: !31)
!33 = !DILocation(line: 11, column: 3, scope: !31)
!34 = !DILocation(line: 11, column: 26, scope: !31)
!35 = !DILocation(line: 11, column: 42, scope: !31)
!36 = !{!37, !37, i64 0}
!37 = !{!"short", !17, i64 0}
!38 = !DILocation(line: 11, column: 38, scope: !31)
!39 = !{!40, !40, i64 0}
!40 = !{!"long", !17, i64 0}
!41 = !DILocation(line: 11, column: 50, scope: !31)
!42 = !DILocation(line: 11, column: 31, scope: !31)
!43 = !DILocation(line: 11, column: 36, scope: !31)
!44 = distinct !{!44, !33, !45, !26, !27, !28}
!45 = !DILocation(line: 11, column: 52, scope: !31)
!46 = !DILocation(line: 12, column: 1, scope: !31)
!47 = distinct !{!47, !33, !45, !26, !28, !27}
!48 = distinct !DISubprogram(name: "n07_scatter_f64", scope: !1, file: !1, line: 14, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DILocation(line: 16, column: 21, scope: !48)
!50 = !DILocation(line: 16, column: 3, scope: !48)
!51 = !DILocation(line: 16, column: 26, scope: !48)
!52 = !DILocation(line: 16, column: 43, scope: !48)
!53 = !{!54, !54, i64 0}
!54 = !{!"double", !17, i64 0}
!55 = !DILocation(line: 16, column: 33, scope: !48)
!56 = !DILocation(line: 16, column: 31, scope: !48)
!57 = !DILocation(line: 16, column: 41, scope: !48)
!58 = distinct !{!58, !50, !59, !26, !27, !28}
!59 = !DILocation(line: 16, column: 48, scope: !48)
!60 = !DILocation(line: 17, column: 1, scope: !48)
!61 = distinct !{!61, !50, !59, !26, !28, !27}
!62 = distinct !DISubprogram(name: "n07_gather_scatter", scope: !1, file: !1, line: 19, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 22, column: 21, scope: !62)
!64 = !DILocation(line: 22, column: 3, scope: !62)
!65 = !DILocation(line: 22, column: 26, scope: !62)
!66 = !DILocation(line: 22, column: 44, scope: !62)
!67 = !DILocation(line: 22, column: 42, scope: !62)
!68 = !DILocation(line: 22, column: 51, scope: !62)
!69 = !DILocation(line: 22, column: 33, scope: !62)
!70 = !DILocation(line: 22, column: 31, scope: !62)
!71 = !DILocation(line: 22, column: 40, scope: !62)
!72 = distinct !{!72, !64, !73, !26, !27, !28}
!73 = !DILocation(line: 22, column: 53, scope: !62)
!74 = !DILocation(line: 23, column: 1, scope: !62)
!75 = distinct !{!75, !64, !73, !26, !28, !27}
!76 = distinct !DISubprogram(name: "n07_sparse_dot", scope: !1, file: !1, line: 25, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = !DILocation(line: 29, column: 21, scope: !76)
!78 = !DILocation(line: 29, column: 3, scope: !76)
!79 = !DILocation(line: 29, column: 28, scope: !76)
!80 = !DILocation(line: 29, column: 38, scope: !76)
!81 = !DILocation(line: 29, column: 50, scope: !76)
!82 = !DILocation(line: 29, column: 48, scope: !76)
!83 = !DILocation(line: 29, column: 35, scope: !76)
!84 = distinct !{!84, !78, !85, !26, !27, !28}
!85 = !DILocation(line: 29, column: 57, scope: !76)
!86 = !DILocation(line: 0, scope: !76)
!87 = !DILocation(line: 30, column: 3, scope: !76)
!88 = distinct !{!88, !78, !85, !26, !28, !27}
!89 = distinct !DISubprogram(name: "n07_lut_u8", scope: !1, file: !1, line: 33, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = !DILocation(line: 35, column: 21, scope: !89)
!91 = !DILocation(line: 35, column: 3, scope: !89)
!92 = !DILocation(line: 35, column: 26, scope: !89)
!93 = !DILocation(line: 35, column: 42, scope: !89)
!94 = !{!17, !17, i64 0}
!95 = !DILocation(line: 35, column: 38, scope: !89)
!96 = !DILocation(line: 35, column: 31, scope: !89)
!97 = distinct !{!97, !91, !98, !26, !27, !28}
!98 = !DILocation(line: 35, column: 46, scope: !89)
!99 = distinct !{!99, !91, !98, !26, !27, !28}
!100 = !DILocation(line: 36, column: 1, scope: !89)
!101 = !DILocation(line: 35, column: 36, scope: !89)
!102 = distinct !{!102, !91, !98, !26, !28, !27}
