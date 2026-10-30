; ModuleID = 'v07_int.cpp'
source_filename = "v07_int.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z9conv8to32PiPKai(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %22, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = icmp ult i32 %2, 8, !dbg !12
  br i1 %7, label %20, label %8, !dbg !12

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !12
  br label %10, !dbg !12

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !13
  %12 = getelementptr inbounds i8, ptr %1, i64 %11, !dbg !14
  %13 = load <8 x i8>, ptr %12, align 1, !dbg !14, !tbaa !15
  %14 = sext <8 x i8> %13 to <8 x i32>, !dbg !14
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !18
  store <8 x i32> %14, ptr %15, align 4, !dbg !19, !tbaa !20
  %16 = add nuw i64 %11, 8, !dbg !13
  %17 = icmp eq i64 %16, %9, !dbg !13
  br i1 %17, label %18, label %10, !dbg !13, !llvm.loop !22

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !12
  br i1 %19, label %22, label %20, !dbg !12

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !12

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !27

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i8, ptr %1, i64 %24, !dbg !14
  %26 = load i8, ptr %25, align 1, !dbg !14, !tbaa !15
  %27 = sext i8 %26 to i32, !dbg !14
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !18
  store i32 %27, ptr %28, align 4, !dbg !19, !tbaa !20
  %29 = add nuw nsw i64 %24, 1, !dbg !13
  %30 = icmp eq i64 %29, %6, !dbg !11
  br i1 %30, label %22, label %23, !dbg !12, !llvm.loop !28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10trunc32to8PhPKji(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !29 {
  %4 = icmp sgt i32 %2, 0, !dbg !30
  br i1 %4, label %5, label %22, !dbg !31

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !30
  %7 = icmp ult i32 %2, 8, !dbg !31
  br i1 %7, label %20, label %8, !dbg !31

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !31
  br label %10, !dbg !31

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !32
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !33
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !33, !tbaa !20
  %14 = trunc <8 x i32> %13 to <8 x i8>, !dbg !33
  %15 = getelementptr inbounds i8, ptr %0, i64 %11, !dbg !34
  store <8 x i8> %14, ptr %15, align 1, !dbg !35, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !32
  %17 = icmp eq i64 %16, %9, !dbg !32
  br i1 %17, label %18, label %10, !dbg !32, !llvm.loop !36

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !31
  br i1 %19, label %22, label %20, !dbg !31

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !31

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !38

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i32, ptr %1, i64 %24, !dbg !33
  %26 = load i32, ptr %25, align 4, !dbg !33, !tbaa !20
  %27 = trunc i32 %26 to i8, !dbg !33
  %28 = getelementptr inbounds i8, ptr %0, i64 %24, !dbg !34
  store i8 %27, ptr %28, align 1, !dbg !35, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !32
  %30 = icmp eq i64 %29, %6, !dbg !30
  br i1 %30, label %22, label %23, !dbg !31, !llvm.loop !39
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z7absdiffPiPKiS1_i(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !40 {
  %5 = icmp sgt i32 %3, 0, !dbg !41
  br i1 %5, label %6, label %26, !dbg !42

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !41
  %8 = icmp ult i32 %3, 8, !dbg !42
  br i1 %8, label %24, label %9, !dbg !42

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !42
  br label %11, !dbg !42

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %20, %11 ], !dbg !43
  %13 = getelementptr inbounds i32, ptr %1, i64 %12, !dbg !44
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !44, !tbaa !20
  %15 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !45
  %16 = load <8 x i32>, ptr %15, align 4, !dbg !45, !tbaa !20
  %17 = sub nsw <8 x i32> %14, %16, !dbg !46
  %18 = tail call <8 x i32> @llvm.abs.v8i32(<8 x i32> %17, i1 true), !dbg !47
  %19 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !48
  store <8 x i32> %18, ptr %19, align 4, !dbg !49, !tbaa !20
  %20 = add nuw i64 %12, 8, !dbg !43
  %21 = icmp eq i64 %20, %10, !dbg !43
  br i1 %21, label %22, label %11, !dbg !43, !llvm.loop !50

22:                                               ; preds = %11
  %23 = icmp eq i64 %10, %7, !dbg !42
  br i1 %23, label %26, label %24, !dbg !42

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !42

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !52

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %36, %27 ], [ %25, %24 ]
  %29 = getelementptr inbounds i32, ptr %1, i64 %28, !dbg !44
  %30 = load i32, ptr %29, align 4, !dbg !44, !tbaa !20
  %31 = getelementptr inbounds i32, ptr %2, i64 %28, !dbg !45
  %32 = load i32, ptr %31, align 4, !dbg !45, !tbaa !20
  %33 = sub nsw i32 %30, %32, !dbg !46
  %34 = tail call i32 @llvm.abs.i32(i32 %33, i1 true), !dbg !47
  %35 = getelementptr inbounds i32, ptr %0, i64 %28, !dbg !48
  store i32 %34, ptr %35, align 4, !dbg !49, !tbaa !20
  %36 = add nuw nsw i64 %28, 1, !dbg !43
  %37 = icmp eq i64 %36, %7, !dbg !41
  br i1 %37, label %26, label %27, !dbg !42, !llvm.loop !53
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z6shiftsPjPKjii(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !54 {
  %5 = icmp sgt i32 %3, 0, !dbg !55
  br i1 %5, label %6, label %27, !dbg !56

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !55
  %8 = icmp ult i32 %3, 8, !dbg !56
  br i1 %8, label %25, label %9, !dbg !56

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !56
  %11 = insertelement <8 x i32> poison, i32 %2, i64 0, !dbg !56
  %12 = shufflevector <8 x i32> %11, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !56
  br label %13, !dbg !56

13:                                               ; preds = %13, %9
  %14 = phi i64 [ 0, %9 ], [ %21, %13 ], !dbg !57
  %15 = getelementptr inbounds i32, ptr %1, i64 %14, !dbg !58
  %16 = load <8 x i32>, ptr %15, align 4, !dbg !58, !tbaa !20
  %17 = shl <8 x i32> %16, %12, !dbg !59
  %18 = lshr <8 x i32> %16, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>, !dbg !60
  %19 = xor <8 x i32> %17, %18, !dbg !61
  %20 = getelementptr inbounds i32, ptr %0, i64 %14, !dbg !62
  store <8 x i32> %19, ptr %20, align 4, !dbg !63, !tbaa !20
  %21 = add nuw i64 %14, 8, !dbg !57
  %22 = icmp eq i64 %21, %10, !dbg !57
  br i1 %22, label %23, label %13, !dbg !57, !llvm.loop !64

23:                                               ; preds = %13
  %24 = icmp eq i64 %10, %7, !dbg !56
  br i1 %24, label %27, label %25, !dbg !56

25:                                               ; preds = %6, %23
  %26 = phi i64 [ 0, %6 ], [ %10, %23 ]
  br label %28, !dbg !56

27:                                               ; preds = %28, %23, %4
  ret void, !dbg !66

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %36, %28 ], [ %26, %25 ]
  %30 = getelementptr inbounds i32, ptr %1, i64 %29, !dbg !58
  %31 = load i32, ptr %30, align 4, !dbg !58, !tbaa !20
  %32 = shl i32 %31, %2, !dbg !59
  %33 = lshr i32 %31, 3, !dbg !60
  %34 = xor i32 %32, %33, !dbg !61
  %35 = getelementptr inbounds i32, ptr %0, i64 %29, !dbg !62
  store i32 %34, ptr %35, align 4, !dbg !63, !tbaa !20
  %36 = add nuw nsw i64 %29, 1, !dbg !57
  %37 = icmp eq i64 %36, %7, !dbg !55
  br i1 %37, label %27, label %28, !dbg !56, !llvm.loop !67
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z6sataddPhPKhS1_i(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !68 {
  %5 = icmp sgt i32 %3, 0, !dbg !69
  br i1 %5, label %6, label %53, !dbg !70

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !69
  %8 = icmp ult i32 %3, 16, !dbg !70
  br i1 %8, label %51, label %9, !dbg !70

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 32, !dbg !70
  br i1 %10, label %32, label %11, !dbg !70

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483616, !dbg !70
  br label %13, !dbg !70

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %25, %13 ], !dbg !71
  %15 = getelementptr inbounds i8, ptr %1, i64 %14, !dbg !72
  %16 = load <32 x i8>, ptr %15, align 1, !dbg !72, !tbaa !15
  %17 = zext <32 x i8> %16 to <32 x i32>, !dbg !72
  %18 = getelementptr inbounds i8, ptr %2, i64 %14, !dbg !73
  %19 = load <32 x i8>, ptr %18, align 1, !dbg !73, !tbaa !15
  %20 = zext <32 x i8> %19 to <32 x i32>, !dbg !73
  %21 = add nuw nsw <32 x i32> %20, %17, !dbg !74
  %22 = tail call <32 x i32> @llvm.umin.v32i32(<32 x i32> %21, <32 x i32> <i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255>), !dbg !75
  %23 = trunc <32 x i32> %22 to <32 x i8>, !dbg !75
  %24 = getelementptr inbounds i8, ptr %0, i64 %14, !dbg !76
  store <32 x i8> %23, ptr %24, align 1, !dbg !77, !tbaa !15
  %25 = add nuw i64 %14, 32, !dbg !71
  %26 = icmp eq i64 %25, %12, !dbg !71
  br i1 %26, label %27, label %13, !dbg !71, !llvm.loop !78

27:                                               ; preds = %13
  %28 = icmp eq i64 %12, %7, !dbg !70
  br i1 %28, label %53, label %29, !dbg !70

29:                                               ; preds = %27
  %30 = and i64 %7, 16, !dbg !70
  %31 = icmp eq i64 %30, 0, !dbg !70
  br i1 %31, label %51, label %32, !dbg !70

32:                                               ; preds = %9, %29
  %33 = phi i64 [ %12, %29 ], [ 0, %9 ]
  %34 = and i64 %7, 2147483632, !dbg !70
  br label %35, !dbg !70

35:                                               ; preds = %35, %32
  %36 = phi i64 [ %33, %32 ], [ %47, %35 ], !dbg !71
  %37 = getelementptr inbounds i8, ptr %1, i64 %36, !dbg !72
  %38 = load <16 x i8>, ptr %37, align 1, !dbg !72, !tbaa !15
  %39 = zext <16 x i8> %38 to <16 x i32>, !dbg !72
  %40 = getelementptr inbounds i8, ptr %2, i64 %36, !dbg !73
  %41 = load <16 x i8>, ptr %40, align 1, !dbg !73, !tbaa !15
  %42 = zext <16 x i8> %41 to <16 x i32>, !dbg !73
  %43 = add nuw nsw <16 x i32> %42, %39, !dbg !74
  %44 = tail call <16 x i32> @llvm.umin.v16i32(<16 x i32> %43, <16 x i32> <i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255>), !dbg !75
  %45 = trunc <16 x i32> %44 to <16 x i8>, !dbg !75
  %46 = getelementptr inbounds i8, ptr %0, i64 %36, !dbg !76
  store <16 x i8> %45, ptr %46, align 1, !dbg !77, !tbaa !15
  %47 = add nuw i64 %36, 16, !dbg !71
  %48 = icmp eq i64 %47, %34, !dbg !71
  br i1 %48, label %49, label %35, !dbg !71, !llvm.loop !80

49:                                               ; preds = %35
  %50 = icmp eq i64 %34, %7, !dbg !70
  br i1 %50, label %53, label %51, !dbg !70

51:                                               ; preds = %6, %29, %49
  %52 = phi i64 [ 0, %6 ], [ %12, %29 ], [ %34, %49 ]
  br label %54, !dbg !70

53:                                               ; preds = %54, %27, %49, %4
  ret void, !dbg !81

54:                                               ; preds = %51, %54
  %55 = phi i64 [ %66, %54 ], [ %52, %51 ]
  %56 = getelementptr inbounds i8, ptr %1, i64 %55, !dbg !72
  %57 = load i8, ptr %56, align 1, !dbg !72, !tbaa !15
  %58 = zext i8 %57 to i32, !dbg !72
  %59 = getelementptr inbounds i8, ptr %2, i64 %55, !dbg !73
  %60 = load i8, ptr %59, align 1, !dbg !73, !tbaa !15
  %61 = zext i8 %60 to i32, !dbg !73
  %62 = add nuw nsw i32 %61, %58, !dbg !74
  %63 = tail call i32 @llvm.umin.i32(i32 %62, i32 255), !dbg !75
  %64 = trunc i32 %63 to i8, !dbg !75
  %65 = getelementptr inbounds i8, ptr %0, i64 %55, !dbg !76
  store i8 %64, ptr %65, align 1, !dbg !77, !tbaa !15
  %66 = add nuw nsw i64 %55, 1, !dbg !71
  %67 = icmp eq i64 %66, %7, !dbg !69
  br i1 %67, label %53, label %54, !dbg !70, !llvm.loop !82
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z3i2fPfPKii(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !83 {
  %4 = icmp sgt i32 %2, 0, !dbg !84
  br i1 %4, label %5, label %23, !dbg !85

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !84
  %7 = icmp ult i32 %2, 8, !dbg !85
  br i1 %7, label %21, label %8, !dbg !85

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !85
  br label %10, !dbg !85

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !86
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !87
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !87, !tbaa !20
  %14 = sitofp <8 x i32> %13 to <8 x float>, !dbg !87
  %15 = fmul <8 x float> %14, <float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01>, !dbg !88
  %16 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !89
  store <8 x float> %15, ptr %16, align 4, !dbg !90, !tbaa !91
  %17 = add nuw i64 %11, 8, !dbg !86
  %18 = icmp eq i64 %17, %9, !dbg !86
  br i1 %18, label %19, label %10, !dbg !86, !llvm.loop !93

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !85
  br i1 %20, label %23, label %21, !dbg !85

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !85

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !95

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !87
  %27 = load i32, ptr %26, align 4, !dbg !87, !tbaa !20
  %28 = sitofp i32 %27 to float, !dbg !87
  %29 = fmul float %28, 5.000000e-01, !dbg !88
  %30 = getelementptr inbounds float, ptr %0, i64 %25, !dbg !89
  store float %29, ptr %30, align 4, !dbg !90, !tbaa !91
  %31 = add nuw nsw i64 %25, 1, !dbg !86
  %32 = icmp eq i64 %31, %6, !dbg !84
  br i1 %32, label %23, label %24, !dbg !85, !llvm.loop !96
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.abs.v8i32(<8 x i32>, i1 immarg) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <32 x i32> @llvm.umin.v32i32(<32 x i32>, <32 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i32> @llvm.umin.v16i32(<16 x i32>, <16 x i32>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v07_int.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "conv8to32", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 93, scope: !8)
!12 = !DILocation(line: 3, column: 75, scope: !8)
!13 = !DILocation(line: 3, column: 98, scope: !8)
!14 = !DILocation(line: 3, column: 110, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 3, column: 103, scope: !8)
!19 = !DILocation(line: 3, column: 108, scope: !8)
!20 = !{!21, !21, i64 0}
!21 = !{!"int", !16, i64 0}
!22 = distinct !{!22, !12, !23, !24, !25, !26}
!23 = !DILocation(line: 3, column: 113, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = !DILocation(line: 3, column: 116, scope: !8)
!28 = distinct !{!28, !12, !23, !24, !26, !25}
!29 = distinct !DISubprogram(name: "trunc32to8", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DILocation(line: 4, column: 96, scope: !29)
!31 = !DILocation(line: 4, column: 78, scope: !29)
!32 = !DILocation(line: 4, column: 101, scope: !29)
!33 = !DILocation(line: 4, column: 113, scope: !29)
!34 = !DILocation(line: 4, column: 106, scope: !29)
!35 = !DILocation(line: 4, column: 111, scope: !29)
!36 = distinct !{!36, !31, !37, !24, !25, !26}
!37 = !DILocation(line: 4, column: 116, scope: !29)
!38 = !DILocation(line: 4, column: 119, scope: !29)
!39 = distinct !{!39, !31, !37, !24, !26, !25}
!40 = distinct !DISubprogram(name: "absdiff", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = !DILocation(line: 5, column: 88, scope: !40)
!42 = !DILocation(line: 5, column: 70, scope: !40)
!43 = !DILocation(line: 5, column: 93, scope: !40)
!44 = !DILocation(line: 5, column: 114, scope: !40)
!45 = !DILocation(line: 5, column: 121, scope: !40)
!46 = !DILocation(line: 5, column: 119, scope: !40)
!47 = !DILocation(line: 5, column: 105, scope: !40)
!48 = !DILocation(line: 5, column: 98, scope: !40)
!49 = !DILocation(line: 5, column: 103, scope: !40)
!50 = distinct !{!50, !42, !51, !24, !25, !26}
!51 = !DILocation(line: 5, column: 125, scope: !40)
!52 = !DILocation(line: 5, column: 128, scope: !40)
!53 = distinct !{!53, !42, !51, !24, !26, !25}
!54 = distinct !DISubprogram(name: "shifts", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DILocation(line: 6, column: 90, scope: !54)
!56 = !DILocation(line: 6, column: 72, scope: !54)
!57 = !DILocation(line: 6, column: 95, scope: !54)
!58 = !DILocation(line: 6, column: 108, scope: !54)
!59 = !DILocation(line: 6, column: 113, scope: !54)
!60 = !DILocation(line: 6, column: 127, scope: !54)
!61 = !DILocation(line: 6, column: 119, scope: !54)
!62 = !DILocation(line: 6, column: 100, scope: !54)
!63 = !DILocation(line: 6, column: 105, scope: !54)
!64 = distinct !{!64, !56, !65, !24, !25, !26}
!65 = !DILocation(line: 6, column: 131, scope: !54)
!66 = !DILocation(line: 6, column: 134, scope: !54)
!67 = distinct !{!67, !56, !65, !24, !26, !25}
!68 = distinct !DISubprogram(name: "satadd", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DILocation(line: 8, column: 21, scope: !68)
!70 = !DILocation(line: 8, column: 3, scope: !68)
!71 = !DILocation(line: 8, column: 26, scope: !68)
!72 = !DILocation(line: 8, column: 46, scope: !68)
!73 = !DILocation(line: 8, column: 53, scope: !68)
!74 = !DILocation(line: 8, column: 51, scope: !68)
!75 = !DILocation(line: 8, column: 66, scope: !68)
!76 = !DILocation(line: 8, column: 59, scope: !68)
!77 = !DILocation(line: 8, column: 64, scope: !68)
!78 = distinct !{!78, !70, !79, !24, !25, !26}
!79 = !DILocation(line: 8, column: 85, scope: !68)
!80 = distinct !{!80, !70, !79, !24, !25, !26}
!81 = !DILocation(line: 9, column: 1, scope: !68)
!82 = distinct !{!82, !70, !79, !24, !26, !25}
!83 = distinct !DISubprogram(name: "i2f", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = !DILocation(line: 10, column: 72, scope: !83)
!85 = !DILocation(line: 10, column: 54, scope: !83)
!86 = !DILocation(line: 10, column: 77, scope: !83)
!87 = !DILocation(line: 10, column: 96, scope: !83)
!88 = !DILocation(line: 10, column: 101, scope: !83)
!89 = !DILocation(line: 10, column: 82, scope: !83)
!90 = !DILocation(line: 10, column: 87, scope: !83)
!91 = !{!92, !92, i64 0}
!92 = !{!"float", !16, i64 0}
!93 = distinct !{!93, !85, !94, !24, !25, !26}
!94 = !DILocation(line: 10, column: 103, scope: !83)
!95 = !DILocation(line: 10, column: 109, scope: !83)
!96 = distinct !{!96, !85, !94, !24, !26, !25}
