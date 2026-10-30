; ModuleID = 'n10_reverse_loops.cpp'
source_filename = "n10_reverse_loops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n10_reverse_copyPiPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %26, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !12
  %7 = zext nneg i32 %2 to i64, !dbg !11
  %8 = getelementptr i32, ptr %1, i64 %6, !dbg !12
  %9 = icmp ult i32 %2, 8, !dbg !12
  br i1 %9, label %24, label %10, !dbg !12

10:                                               ; preds = %5
  %11 = and i64 %7, 2147483640, !dbg !12
  %12 = getelementptr i32, ptr %8, i64 -7, !dbg !12
  br label %13, !dbg !12

13:                                               ; preds = %13, %10
  %14 = phi i64 [ 0, %10 ], [ %20, %13 ], !dbg !13
  %15 = xor i64 %14, -1, !dbg !14
  %16 = getelementptr i32, ptr %12, i64 %15, !dbg !15
  %17 = load <8 x i32>, ptr %16, align 4, !dbg !15, !tbaa !16
  %18 = shufflevector <8 x i32> %17, <8 x i32> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>, !dbg !15
  %19 = getelementptr inbounds i32, ptr %0, i64 %14, !dbg !20
  store <8 x i32> %18, ptr %19, align 4, !dbg !21, !tbaa !16
  %20 = add nuw i64 %14, 8, !dbg !13
  %21 = icmp eq i64 %20, %11, !dbg !13
  br i1 %21, label %22, label %13, !dbg !13, !llvm.loop !22

22:                                               ; preds = %13
  %23 = icmp eq i64 %11, %7, !dbg !12
  br i1 %23, label %26, label %24, !dbg !12

24:                                               ; preds = %5, %22
  %25 = phi i64 [ 0, %5 ], [ %11, %22 ]
  br label %27, !dbg !12

26:                                               ; preds = %27, %22, %3
  ret void, !dbg !27

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %33, %27 ], [ %25, %24 ]
  %29 = xor i64 %28, -1, !dbg !14
  %30 = getelementptr i32, ptr %8, i64 %29, !dbg !15
  %31 = load i32, ptr %30, align 4, !dbg !15, !tbaa !16
  %32 = getelementptr inbounds i32, ptr %0, i64 %28, !dbg !20
  store i32 %31, ptr %32, align 4, !dbg !21, !tbaa !16
  %33 = add nuw nsw i64 %28, 1, !dbg !13
  %34 = icmp eq i64 %33, %7, !dbg !11
  br i1 %34, label %26, label %27, !dbg !12, !llvm.loop !28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n10_down_countPfPKffi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, float noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !29 {
  %5 = icmp sgt i32 %3, 0, !dbg !30
  br i1 %5, label %6, label %32, !dbg !31

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !31
  %8 = icmp ult i32 %3, 8, !dbg !31
  br i1 %8, label %30, label %9, !dbg !31

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !31
  %11 = and i64 %7, 7, !dbg !31
  %12 = insertelement <8 x float> poison, float %2, i64 0, !dbg !31
  %13 = shufflevector <8 x float> %12, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !31
  %14 = getelementptr float, ptr %1, i64 -7, !dbg !31
  %15 = getelementptr float, ptr %0, i64 -7, !dbg !31
  br label %16, !dbg !31

16:                                               ; preds = %16, %9
  %17 = phi i64 [ 0, %9 ], [ %26, %16 ]
  %18 = xor i64 %17, -1, !dbg !32
  %19 = add i64 %18, %7, !dbg !32
  %20 = getelementptr float, ptr %14, i64 %19, !dbg !33
  %21 = load <8 x float>, ptr %20, align 4, !dbg !33, !tbaa !34
  %22 = shufflevector <8 x float> %21, <8 x float> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>, !dbg !33
  %23 = fmul <8 x float> %22, %13, !dbg !36
  %24 = getelementptr float, ptr %15, i64 %19, !dbg !37
  %25 = shufflevector <8 x float> %23, <8 x float> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>, !dbg !37
  store <8 x float> %25, ptr %24, align 4, !dbg !37, !tbaa !34
  %26 = add nuw i64 %17, 8
  %27 = icmp eq i64 %26, %10
  br i1 %27, label %28, label %16, !llvm.loop !38

28:                                               ; preds = %16
  %29 = icmp eq i64 %10, %7, !dbg !31
  br i1 %29, label %32, label %30, !dbg !31

30:                                               ; preds = %6, %28
  %31 = phi i64 [ %7, %6 ], [ %11, %28 ]
  br label %33, !dbg !31

32:                                               ; preds = %33, %28, %4
  ret void, !dbg !40

33:                                               ; preds = %30, %33
  %34 = phi i64 [ %35, %33 ], [ %31, %30 ]
  %35 = add nsw i64 %34, -1, !dbg !32
  %36 = getelementptr inbounds float, ptr %1, i64 %35, !dbg !33
  %37 = load float, ptr %36, align 4, !dbg !33, !tbaa !34
  %38 = fmul float %37, %2, !dbg !36
  %39 = getelementptr inbounds float, ptr %0, i64 %35, !dbg !41
  store float %38, ptr %39, align 4, !dbg !37, !tbaa !34
  %40 = icmp ugt i64 %34, 1, !dbg !30
  br i1 %40, label %33, label %32, !dbg !31, !llvm.loop !42
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z15n10_reverse_sumPKsm(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #1 !dbg !43 {
  %3 = icmp eq i64 %1, 0, !dbg !44
  br i1 %3, label %28, label %4, !dbg !45

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 4, !dbg !45
  br i1 %5, label %25, label %6, !dbg !45

6:                                                ; preds = %4
  %7 = and i64 %1, -4, !dbg !45
  %8 = and i64 %1, 3, !dbg !45
  %9 = getelementptr i16, ptr %0, i64 %1, !dbg !45
  %10 = getelementptr i16, ptr %9, i64 -3, !dbg !45
  br label %11, !dbg !45

11:                                               ; preds = %11, %6
  %12 = phi i64 [ 0, %6 ], [ %20, %11 ]
  %13 = phi <4 x i64> [ zeroinitializer, %6 ], [ %19, %11 ]
  %14 = xor i64 %12, -1, !dbg !46
  %15 = getelementptr i16, ptr %10, i64 %14, !dbg !47
  %16 = load <4 x i16>, ptr %15, align 2, !dbg !47, !tbaa !48
  %17 = shufflevector <4 x i16> %16, <4 x i16> poison, <4 x i32> <i32 3, i32 2, i32 1, i32 0>, !dbg !47
  %18 = sext <4 x i16> %17 to <4 x i64>, !dbg !47
  %19 = add <4 x i64> %13, %18, !dbg !50
  %20 = add nuw i64 %12, 4
  %21 = icmp eq i64 %20, %7
  br i1 %21, label %22, label %11, !llvm.loop !51

22:                                               ; preds = %11
  %23 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %19), !dbg !45
  %24 = icmp eq i64 %7, %1, !dbg !45
  br i1 %24, label %28, label %25, !dbg !45

25:                                               ; preds = %4, %22
  %26 = phi i64 [ %1, %4 ], [ %8, %22 ]
  %27 = phi i64 [ 0, %4 ], [ %23, %22 ]
  br label %30, !dbg !45

28:                                               ; preds = %30, %22, %2
  %29 = phi i64 [ 0, %2 ], [ %23, %22 ], [ %37, %30 ], !dbg !53
  ret i64 %29, !dbg !54

30:                                               ; preds = %25, %30
  %31 = phi i64 [ %33, %30 ], [ %26, %25 ]
  %32 = phi i64 [ %37, %30 ], [ %27, %25 ]
  %33 = add i64 %31, -1, !dbg !46
  %34 = getelementptr inbounds i16, ptr %0, i64 %33, !dbg !47
  %35 = load i16, ptr %34, align 2, !dbg !47, !tbaa !48
  %36 = sext i16 %35 to i64, !dbg !47
  %37 = add nsw i64 %32, %36, !dbg !50
  %38 = icmp eq i64 %33, 0, !dbg !44
  br i1 %38, label %28, label %30, !dbg !45, !llvm.loop !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z25n10_reverse_inplace_shiftPii(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !56 {
  %3 = getelementptr i32, ptr %0, i64 -2, !dbg !57
  %4 = icmp sgt i32 %1, 1, !dbg !58
  br i1 %4, label %5, label %27, !dbg !59

5:                                                ; preds = %2
  %6 = zext nneg i32 %1 to i64, !dbg !59
  %7 = add nsw i64 %6, -1, !dbg !59
  %8 = icmp ult i32 %1, 9, !dbg !59
  br i1 %8, label %25, label %9, !dbg !59

9:                                                ; preds = %5
  %10 = and i64 %7, -8, !dbg !59
  %11 = sub nsw i64 %6, %10, !dbg !59
  %12 = getelementptr i32, ptr %3, i64 -7, !dbg !59
  %13 = getelementptr i32, ptr %0, i64 -8, !dbg !59
  br label %14, !dbg !59

14:                                               ; preds = %14, %9
  %15 = phi i64 [ 0, %9 ], [ %21, %14 ]
  %16 = sub i64 %6, %15, !dbg !59
  %17 = getelementptr i32, ptr %12, i64 %16, !dbg !60
  %18 = load <8 x i32>, ptr %17, align 4, !dbg !60, !tbaa !16
  %19 = add nsw <8 x i32> %18, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !61
  %20 = getelementptr i32, ptr %13, i64 %16, !dbg !62
  store <8 x i32> %19, ptr %20, align 4, !dbg !62, !tbaa !16
  %21 = add nuw i64 %15, 8
  %22 = icmp eq i64 %21, %10
  br i1 %22, label %23, label %14, !llvm.loop !63

23:                                               ; preds = %14
  %24 = icmp eq i64 %7, %10, !dbg !59
  br i1 %24, label %27, label %25, !dbg !59

25:                                               ; preds = %5, %23
  %26 = phi i64 [ %6, %5 ], [ %11, %23 ]
  br label %28, !dbg !59

27:                                               ; preds = %28, %23, %2
  ret void, !dbg !65

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %30, %28 ], [ %26, %25 ]
  %30 = add nsw i64 %29, -1, !dbg !66
  %31 = getelementptr i32, ptr %3, i64 %29, !dbg !60
  %32 = load i32, ptr %31, align 4, !dbg !60, !tbaa !16
  %33 = add nsw i32 %32, 1, !dbg !61
  %34 = getelementptr inbounds i32, ptr %0, i64 %30, !dbg !67
  store i32 %33, ptr %34, align 4, !dbg !62, !tbaa !16
  %35 = icmp ugt i64 %29, 2, !dbg !58
  br i1 %35, label %28, label %27, !dbg !59, !llvm.loop !68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n10_reverse_u8_xorPhPKhhj(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i8 noundef zeroext %2, i32 noundef %3) local_unnamed_addr #0 !dbg !69 {
  %5 = icmp eq i32 %3, 0, !dbg !70
  br i1 %5, label %55, label %6, !dbg !71

6:                                                ; preds = %4
  %7 = zext i32 %3 to i64, !dbg !71
  %8 = icmp ult i32 %3, 16, !dbg !71
  br i1 %8, label %53, label %9, !dbg !71

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 32, !dbg !71
  br i1 %10, label %33, label %11, !dbg !71

11:                                               ; preds = %9
  %12 = and i64 %7, 4294967264, !dbg !71
  %13 = insertelement <32 x i8> poison, i8 %2, i64 0, !dbg !71
  %14 = shufflevector <32 x i8> %13, <32 x i8> poison, <32 x i32> zeroinitializer, !dbg !71
  %15 = getelementptr i8, ptr %0, i64 %7, !dbg !71
  %16 = getelementptr i8, ptr %15, i64 -31, !dbg !71
  br label %17, !dbg !71

17:                                               ; preds = %17, %11
  %18 = phi i64 [ 0, %11 ], [ %25, %17 ]
  %19 = getelementptr inbounds i8, ptr %1, i64 %18, !dbg !72
  %20 = load <32 x i8>, ptr %19, align 1, !dbg !72, !tbaa !73
  %21 = xor <32 x i8> %20, %14, !dbg !74
  %22 = xor i64 %18, -1, !dbg !75
  %23 = getelementptr i8, ptr %16, i64 %22, !dbg !76
  %24 = shufflevector <32 x i8> %21, <32 x i8> poison, <32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>, !dbg !76
  store <32 x i8> %24, ptr %23, align 1, !dbg !76, !tbaa !73
  %25 = add nuw i64 %18, 32
  %26 = icmp eq i64 %25, %12
  br i1 %26, label %27, label %17, !llvm.loop !77

27:                                               ; preds = %17
  %28 = icmp eq i64 %12, %7, !dbg !71
  br i1 %28, label %55, label %29, !dbg !71

29:                                               ; preds = %27
  %30 = and i64 %7, 31, !dbg !71
  %31 = and i64 %7, 16, !dbg !71
  %32 = icmp eq i64 %31, 0, !dbg !71
  br i1 %32, label %53, label %33, !dbg !71

33:                                               ; preds = %9, %29
  %34 = phi i64 [ %12, %29 ], [ 0, %9 ]
  %35 = and i64 %7, 4294967280, !dbg !71
  %36 = and i64 %7, 15, !dbg !71
  %37 = insertelement <16 x i8> poison, i8 %2, i64 0, !dbg !71
  %38 = shufflevector <16 x i8> %37, <16 x i8> poison, <16 x i32> zeroinitializer, !dbg !71
  %39 = getelementptr i8, ptr %0, i64 %7, !dbg !71
  %40 = getelementptr i8, ptr %39, i64 -15, !dbg !71
  br label %41, !dbg !71

41:                                               ; preds = %41, %33
  %42 = phi i64 [ %34, %33 ], [ %49, %41 ]
  %43 = getelementptr inbounds i8, ptr %1, i64 %42, !dbg !72
  %44 = load <16 x i8>, ptr %43, align 1, !dbg !72, !tbaa !73
  %45 = xor <16 x i8> %44, %38, !dbg !74
  %46 = xor i64 %42, -1, !dbg !75
  %47 = getelementptr i8, ptr %40, i64 %46, !dbg !76
  %48 = shufflevector <16 x i8> %45, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>, !dbg !76
  store <16 x i8> %48, ptr %47, align 1, !dbg !76, !tbaa !73
  %49 = add nuw i64 %42, 16
  %50 = icmp eq i64 %49, %35
  br i1 %50, label %51, label %41, !llvm.loop !79

51:                                               ; preds = %41
  %52 = icmp eq i64 %35, %7, !dbg !71
  br i1 %52, label %55, label %53, !dbg !71

53:                                               ; preds = %6, %29, %51
  %54 = phi i64 [ %7, %6 ], [ %30, %29 ], [ %36, %51 ]
  br label %56, !dbg !71

55:                                               ; preds = %56, %27, %51, %4
  ret void, !dbg !80

56:                                               ; preds = %53, %56
  %57 = phi i64 [ %62, %56 ], [ %54, %53 ]
  %58 = sub nuw nsw i64 %7, %57, !dbg !81
  %59 = getelementptr inbounds i8, ptr %1, i64 %58, !dbg !72
  %60 = load i8, ptr %59, align 1, !dbg !72, !tbaa !73
  %61 = xor i8 %60, %2, !dbg !74
  %62 = add nsw i64 %57, -1, !dbg !75
  %63 = getelementptr inbounds i8, ptr %0, i64 %62, !dbg !82
  store i8 %61, ptr %63, align 1, !dbg !76, !tbaa !73
  %64 = icmp eq i64 %62, 0, !dbg !70
  br i1 %64, label %55, label %56, !dbg !71, !llvm.loop !83
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z14n10_horner_revPKddi(ptr nocapture noundef readonly %0, double noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !84 {
  %4 = icmp sgt i32 %2, 0, !dbg !85
  br i1 %4, label %5, label %31, !dbg !86

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !86
  %7 = and i64 %6, 7, !dbg !86
  %8 = icmp eq i64 %7, 0, !dbg !86
  br i1 %8, label %19, label %9, !dbg !86

9:                                                ; preds = %5, %9
  %10 = phi i64 [ %13, %9 ], [ %6, %5 ]
  %11 = phi double [ %16, %9 ], [ 0.000000e+00, %5 ]
  %12 = phi i64 [ %17, %9 ], [ 0, %5 ]
  %13 = add nsw i64 %10, -1, !dbg !87
  %14 = getelementptr inbounds double, ptr %0, i64 %13, !dbg !88
  %15 = load double, ptr %14, align 8, !dbg !88, !tbaa !89
  %16 = tail call double @llvm.fmuladd.f64(double %11, double %1, double %15), !dbg !91
  %17 = add i64 %12, 1, !dbg !86
  %18 = icmp eq i64 %17, %7, !dbg !86
  br i1 %18, label %19, label %9, !dbg !86, !llvm.loop !92

19:                                               ; preds = %9, %5
  %20 = phi i64 [ %6, %5 ], [ %13, %9 ]
  %21 = phi double [ 0.000000e+00, %5 ], [ %16, %9 ]
  %22 = phi double [ undef, %5 ], [ %16, %9 ]
  %23 = icmp ult i32 %2, 8, !dbg !86
  br i1 %23, label %31, label %24, !dbg !86

24:                                               ; preds = %19
  %25 = getelementptr double, ptr %0, i64 -1, !dbg !86
  %26 = getelementptr double, ptr %0, i64 -2, !dbg !86
  %27 = getelementptr double, ptr %0, i64 -3, !dbg !86
  %28 = getelementptr double, ptr %0, i64 -4, !dbg !86
  %29 = getelementptr double, ptr %0, i64 -5, !dbg !86
  %30 = getelementptr double, ptr %0, i64 -6, !dbg !86
  br label %33, !dbg !86

31:                                               ; preds = %19, %33, %3
  %32 = phi double [ 0.000000e+00, %3 ], [ %22, %19 ], [ %61, %33 ], !dbg !94
  ret double %32, !dbg !95

33:                                               ; preds = %33, %24
  %34 = phi i64 [ %20, %24 ], [ %58, %33 ]
  %35 = phi double [ %21, %24 ], [ %61, %33 ]
  %36 = getelementptr double, ptr %25, i64 %34, !dbg !88
  %37 = load double, ptr %36, align 8, !dbg !88, !tbaa !89
  %38 = tail call double @llvm.fmuladd.f64(double %35, double %1, double %37), !dbg !91
  %39 = getelementptr double, ptr %26, i64 %34, !dbg !88
  %40 = load double, ptr %39, align 8, !dbg !88, !tbaa !89
  %41 = tail call double @llvm.fmuladd.f64(double %38, double %1, double %40), !dbg !91
  %42 = getelementptr double, ptr %27, i64 %34, !dbg !88
  %43 = load double, ptr %42, align 8, !dbg !88, !tbaa !89
  %44 = tail call double @llvm.fmuladd.f64(double %41, double %1, double %43), !dbg !91
  %45 = getelementptr double, ptr %28, i64 %34, !dbg !88
  %46 = load double, ptr %45, align 8, !dbg !88, !tbaa !89
  %47 = tail call double @llvm.fmuladd.f64(double %44, double %1, double %46), !dbg !91
  %48 = getelementptr double, ptr %29, i64 %34, !dbg !88
  %49 = load double, ptr %48, align 8, !dbg !88, !tbaa !89
  %50 = tail call double @llvm.fmuladd.f64(double %47, double %1, double %49), !dbg !91
  %51 = getelementptr double, ptr %30, i64 %34, !dbg !88
  %52 = load double, ptr %51, align 8, !dbg !88, !tbaa !89
  %53 = tail call double @llvm.fmuladd.f64(double %50, double %1, double %52), !dbg !91
  %54 = add nsw i64 %34, -7, !dbg !87
  %55 = getelementptr inbounds double, ptr %0, i64 %54, !dbg !88
  %56 = load double, ptr %55, align 8, !dbg !88, !tbaa !89
  %57 = tail call double @llvm.fmuladd.f64(double %53, double %1, double %56), !dbg !91
  %58 = add nsw i64 %34, -8, !dbg !87
  %59 = getelementptr inbounds double, ptr %0, i64 %58, !dbg !88
  %60 = load double, ptr %59, align 8, !dbg !88, !tbaa !89
  %61 = tail call double @llvm.fmuladd.f64(double %57, double %1, double %60), !dbg !91
  %62 = icmp ugt i64 %54, 1, !dbg !85
  br i1 %62, label %33, label %31, !dbg !86, !llvm.loop !96
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n10_reverse_loops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n10_reverse_copy", scope: !1, file: !1, line: 5, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 7, column: 21, scope: !8)
!12 = !DILocation(line: 7, column: 3, scope: !8)
!13 = !DILocation(line: 7, column: 26, scope: !8)
!14 = !DILocation(line: 7, column: 46, scope: !8)
!15 = !DILocation(line: 7, column: 38, scope: !8)
!16 = !{!17, !17, i64 0}
!17 = !{!"int", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !DILocation(line: 7, column: 31, scope: !8)
!21 = !DILocation(line: 7, column: 36, scope: !8)
!22 = distinct !{!22, !12, !23, !24, !25, !26}
!23 = !DILocation(line: 7, column: 49, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = !DILocation(line: 8, column: 1, scope: !8)
!28 = distinct !{!28, !12, !23, !24, !26, !25}
!29 = distinct !DISubprogram(name: "n10_down_count", scope: !1, file: !1, line: 10, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DILocation(line: 12, column: 25, scope: !29)
!31 = !DILocation(line: 12, column: 3, scope: !29)
!32 = !DILocation(line: 12, scope: !29)
!33 = !DILocation(line: 12, column: 43, scope: !29)
!34 = !{!35, !35, i64 0}
!35 = !{!"float", !18, i64 0}
!36 = !DILocation(line: 12, column: 48, scope: !29)
!37 = !DILocation(line: 12, column: 41, scope: !29)
!38 = distinct !{!38, !31, !39, !24, !25, !26}
!39 = !DILocation(line: 12, column: 50, scope: !29)
!40 = !DILocation(line: 13, column: 1, scope: !29)
!41 = !DILocation(line: 12, column: 36, scope: !29)
!42 = distinct !{!42, !31, !39, !24, !26, !25}
!43 = distinct !DISubprogram(name: "n10_reverse_sum", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = !DILocation(line: 17, column: 26, scope: !43)
!45 = !DILocation(line: 17, column: 3, scope: !43)
!46 = !DILocation(line: 17, column: 23, scope: !43)
!47 = !DILocation(line: 17, column: 37, scope: !43)
!48 = !{!49, !49, i64 0}
!49 = !{!"short", !18, i64 0}
!50 = !DILocation(line: 17, column: 34, scope: !43)
!51 = distinct !{!51, !45, !52, !24, !25, !26}
!52 = !DILocation(line: 17, column: 40, scope: !43)
!53 = !DILocation(line: 0, scope: !43)
!54 = !DILocation(line: 18, column: 3, scope: !43)
!55 = distinct !{!55, !45, !52, !24, !26, !25}
!56 = distinct !DISubprogram(name: "n10_reverse_inplace_shift", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 23, column: 8, scope: !56)
!58 = !DILocation(line: 23, column: 25, scope: !56)
!59 = !DILocation(line: 23, column: 3, scope: !56)
!60 = !DILocation(line: 23, column: 42, scope: !56)
!61 = !DILocation(line: 23, column: 51, scope: !56)
!62 = !DILocation(line: 23, column: 40, scope: !56)
!63 = distinct !{!63, !59, !64, !24, !25, !26}
!64 = !DILocation(line: 23, column: 53, scope: !56)
!65 = !DILocation(line: 24, column: 1, scope: !56)
!66 = !DILocation(line: 23, scope: !56)
!67 = !DILocation(line: 23, column: 35, scope: !56)
!68 = distinct !{!68, !59, !64, !24, !26, !25}
!69 = distinct !DISubprogram(name: "n10_reverse_u8_xor", scope: !1, file: !1, line: 26, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DILocation(line: 28, column: 26, scope: !69)
!71 = !DILocation(line: 28, column: 3, scope: !69)
!72 = !DILocation(line: 28, column: 48, scope: !69)
!73 = !{!18, !18, i64 0}
!74 = !DILocation(line: 28, column: 57, scope: !69)
!75 = !DILocation(line: 28, column: 41, scope: !69)
!76 = !DILocation(line: 28, column: 46, scope: !69)
!77 = distinct !{!77, !71, !78, !24, !25, !26}
!78 = !DILocation(line: 28, column: 59, scope: !69)
!79 = distinct !{!79, !71, !78, !24, !25, !26}
!80 = !DILocation(line: 29, column: 1, scope: !69)
!81 = !DILocation(line: 28, column: 52, scope: !69)
!82 = !DILocation(line: 28, column: 37, scope: !69)
!83 = distinct !{!83, !71, !78, !24, !26, !25}
!84 = distinct !DISubprogram(name: "n10_horner_rev", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = !DILocation(line: 34, column: 25, scope: !84)
!86 = !DILocation(line: 34, column: 3, scope: !84)
!87 = !DILocation(line: 34, scope: !84)
!88 = !DILocation(line: 34, column: 48, scope: !84)
!89 = !{!90, !90, i64 0}
!90 = !{!"double", !18, i64 0}
!91 = !DILocation(line: 34, column: 46, scope: !84)
!92 = distinct !{!92, !93}
!93 = !{!"llvm.loop.unroll.disable"}
!94 = !DILocation(line: 0, scope: !84)
!95 = !DILocation(line: 35, column: 3, scope: !84)
!96 = distinct !{!96, !86, !97, !24}
!97 = !DILocation(line: 34, column: 51, scope: !84)
