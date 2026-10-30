; ModuleID = 'n12_widen_narrow.cpp'
source_filename = "n12_widen_narrow.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n12_u8_to_u32PjPKhi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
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
  %14 = zext <8 x i8> %13 to <8 x i32>, !dbg !14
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
  %27 = zext i8 %26 to i32, !dbg !14
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !18
  store i32 %27, ptr %28, align 4, !dbg !19, !tbaa !20
  %29 = add nuw nsw i64 %24, 1, !dbg !13
  %30 = icmp eq i64 %29, %6, !dbg !11
  br i1 %30, label %22, label %23, !dbg !12, !llvm.loop !28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n12_i16_to_i64PlPKsi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !29 {
  %4 = icmp sgt i32 %2, 0, !dbg !30
  br i1 %4, label %5, label %23, !dbg !31

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !30
  %7 = icmp ult i32 %2, 4, !dbg !31
  br i1 %7, label %21, label %8, !dbg !31

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !31
  br label %10, !dbg !31

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !32
  %12 = getelementptr inbounds i16, ptr %1, i64 %11, !dbg !33
  %13 = load <4 x i16>, ptr %12, align 2, !dbg !33, !tbaa !34
  %14 = sext <4 x i16> %13 to <4 x i64>, !dbg !33
  %15 = shl nsw <4 x i64> %14, <i64 3, i64 3, i64 3, i64 3>, !dbg !36
  %16 = getelementptr inbounds i64, ptr %0, i64 %11, !dbg !37
  store <4 x i64> %15, ptr %16, align 8, !dbg !38, !tbaa !39
  %17 = add nuw i64 %11, 4, !dbg !32
  %18 = icmp eq i64 %17, %9, !dbg !32
  br i1 %18, label %19, label %10, !dbg !32, !llvm.loop !41

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !31
  br i1 %20, label %23, label %21, !dbg !31

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !31

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !43

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i16, ptr %1, i64 %25, !dbg !33
  %27 = load i16, ptr %26, align 2, !dbg !33, !tbaa !34
  %28 = sext i16 %27 to i64, !dbg !33
  %29 = shl nsw i64 %28, 3, !dbg !36
  %30 = getelementptr inbounds i64, ptr %0, i64 %25, !dbg !37
  store i64 %29, ptr %30, align 8, !dbg !38, !tbaa !39
  %31 = add nuw nsw i64 %25, 1, !dbg !32
  %32 = icmp eq i64 %31, %6, !dbg !30
  br i1 %32, label %23, label %24, !dbg !31, !llvm.loop !44
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z19n12_i32_to_i8_truncPaPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !45 {
  %4 = icmp sgt i32 %2, 0, !dbg !46
  br i1 %4, label %5, label %22, !dbg !47

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !46
  %7 = icmp ult i32 %2, 8, !dbg !47
  br i1 %7, label %20, label %8, !dbg !47

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !47
  br label %10, !dbg !47

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !48
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !49
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !49, !tbaa !20
  %14 = trunc <8 x i32> %13 to <8 x i8>, !dbg !49
  %15 = getelementptr inbounds i8, ptr %0, i64 %11, !dbg !50
  store <8 x i8> %14, ptr %15, align 1, !dbg !51, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !48
  %17 = icmp eq i64 %16, %9, !dbg !48
  br i1 %17, label %18, label %10, !dbg !48, !llvm.loop !52

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !47
  br i1 %19, label %22, label %20, !dbg !47

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !47

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !54

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i32, ptr %1, i64 %24, !dbg !49
  %26 = load i32, ptr %25, align 4, !dbg !49, !tbaa !20
  %27 = trunc i32 %26 to i8, !dbg !49
  %28 = getelementptr inbounds i8, ptr %0, i64 %24, !dbg !50
  store i8 %27, ptr %28, align 1, !dbg !51, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !48
  %30 = icmp eq i64 %29, %6, !dbg !46
  br i1 %30, label %22, label %23, !dbg !47, !llvm.loop !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n12_u32_to_u16_satPtPKji(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !56 {
  %4 = icmp sgt i32 %2, 0, !dbg !57
  br i1 %4, label %5, label %23, !dbg !58

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !57
  %7 = icmp ult i32 %2, 8, !dbg !58
  br i1 %7, label %21, label %8, !dbg !58

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !58
  br label %10, !dbg !58

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !59
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !60
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !60, !tbaa !20
  %14 = tail call <8 x i32> @llvm.umin.v8i32(<8 x i32> %13, <8 x i32> <i32 65535, i32 65535, i32 65535, i32 65535, i32 65535, i32 65535, i32 65535, i32 65535>), !dbg !60
  %15 = trunc <8 x i32> %14 to <8 x i16>, !dbg !60
  %16 = getelementptr inbounds i16, ptr %0, i64 %11, !dbg !61
  store <8 x i16> %15, ptr %16, align 2, !dbg !62, !tbaa !34
  %17 = add nuw i64 %11, 8, !dbg !59
  %18 = icmp eq i64 %17, %9, !dbg !59
  br i1 %18, label %19, label %10, !dbg !59, !llvm.loop !63

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !58
  br i1 %20, label %23, label %21, !dbg !58

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !58

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !65

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !60
  %27 = load i32, ptr %26, align 4, !dbg !60, !tbaa !20
  %28 = tail call i32 @llvm.umin.i32(i32 %27, i32 65535), !dbg !60
  %29 = trunc i32 %28 to i16, !dbg !60
  %30 = getelementptr inbounds i16, ptr %0, i64 %25, !dbg !61
  store i16 %29, ptr %30, align 2, !dbg !62, !tbaa !34
  %31 = add nuw nsw i64 %25, 1, !dbg !59
  %32 = icmp eq i64 %31, %6, !dbg !57
  br i1 %32, label %23, label %24, !dbg !58, !llvm.loop !66
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z20n12_i64_to_i32_shiftPiPKli(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !67 {
  %4 = icmp sgt i32 %2, 0, !dbg !68
  br i1 %4, label %5, label %23, !dbg !69

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !68
  %7 = icmp ult i32 %2, 4, !dbg !69
  br i1 %7, label %21, label %8, !dbg !69

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !69
  br label %10, !dbg !69

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !70
  %12 = getelementptr inbounds i64, ptr %1, i64 %11, !dbg !71
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !71, !tbaa !39
  %14 = lshr <4 x i64> %13, <i64 32, i64 32, i64 32, i64 32>, !dbg !72
  %15 = trunc <4 x i64> %14 to <4 x i32>, !dbg !71
  %16 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !73
  store <4 x i32> %15, ptr %16, align 4, !dbg !74, !tbaa !20
  %17 = add nuw i64 %11, 4, !dbg !70
  %18 = icmp eq i64 %17, %9, !dbg !70
  br i1 %18, label %19, label %10, !dbg !70, !llvm.loop !75

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !69
  br i1 %20, label %23, label %21, !dbg !69

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !69

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !77

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i64, ptr %1, i64 %25, !dbg !71
  %27 = load i64, ptr %26, align 8, !dbg !71, !tbaa !39
  %28 = lshr i64 %27, 32, !dbg !72
  %29 = trunc i64 %28 to i32, !dbg !71
  %30 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !73
  store i32 %29, ptr %30, align 4, !dbg !74, !tbaa !20
  %31 = add nuw nsw i64 %25, 1, !dbg !70
  %32 = icmp eq i64 %31, %6, !dbg !68
  br i1 %32, label %23, label %24, !dbg !69, !llvm.loop !78
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n12_pack_i16_to_u8PhPKsi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !79 {
  %4 = icmp sgt i32 %2, 0, !dbg !80
  br i1 %4, label %5, label %44, !dbg !81

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !80
  %7 = icmp ult i32 %2, 8, !dbg !81
  br i1 %7, label %42, label %8, !dbg !81

8:                                                ; preds = %5
  %9 = icmp ult i32 %2, 16, !dbg !81
  br i1 %9, label %27, label %10, !dbg !81

10:                                               ; preds = %8
  %11 = and i64 %6, 2147483632, !dbg !81
  br label %12, !dbg !81

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %20, %12 ], !dbg !82
  %14 = getelementptr inbounds i16, ptr %1, i64 %13, !dbg !83
  %15 = load <16 x i16>, ptr %14, align 2, !dbg !83, !tbaa !34
  %16 = tail call <16 x i16> @llvm.smin.v16i16(<16 x i16> %15, <16 x i16> <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>), !dbg !84
  %17 = tail call <16 x i16> @llvm.smax.v16i16(<16 x i16> %16, <16 x i16> zeroinitializer), !dbg !84
  %18 = trunc <16 x i16> %17 to <16 x i8>, !dbg !84
  %19 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !85
  store <16 x i8> %18, ptr %19, align 1, !dbg !86, !tbaa !15
  %20 = add nuw i64 %13, 16, !dbg !82
  %21 = icmp eq i64 %20, %11, !dbg !82
  br i1 %21, label %22, label %12, !dbg !82, !llvm.loop !87

22:                                               ; preds = %12
  %23 = icmp eq i64 %11, %6, !dbg !81
  br i1 %23, label %44, label %24, !dbg !81

24:                                               ; preds = %22
  %25 = and i64 %6, 8, !dbg !81
  %26 = icmp eq i64 %25, 0, !dbg !81
  br i1 %26, label %42, label %27, !dbg !81

27:                                               ; preds = %8, %24
  %28 = phi i64 [ %11, %24 ], [ 0, %8 ]
  %29 = and i64 %6, 2147483640, !dbg !81
  br label %30, !dbg !81

30:                                               ; preds = %30, %27
  %31 = phi i64 [ %28, %27 ], [ %38, %30 ], !dbg !82
  %32 = getelementptr inbounds i16, ptr %1, i64 %31, !dbg !83
  %33 = load <8 x i16>, ptr %32, align 2, !dbg !83, !tbaa !34
  %34 = tail call <8 x i16> @llvm.smin.v8i16(<8 x i16> %33, <8 x i16> <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>), !dbg !84
  %35 = tail call <8 x i16> @llvm.smax.v8i16(<8 x i16> %34, <8 x i16> zeroinitializer), !dbg !84
  %36 = trunc <8 x i16> %35 to <8 x i8>, !dbg !84
  %37 = getelementptr inbounds i8, ptr %0, i64 %31, !dbg !85
  store <8 x i8> %36, ptr %37, align 1, !dbg !86, !tbaa !15
  %38 = add nuw i64 %31, 8, !dbg !82
  %39 = icmp eq i64 %38, %29, !dbg !82
  br i1 %39, label %40, label %30, !dbg !82, !llvm.loop !89

40:                                               ; preds = %30
  %41 = icmp eq i64 %29, %6, !dbg !81
  br i1 %41, label %44, label %42, !dbg !81

42:                                               ; preds = %5, %24, %40
  %43 = phi i64 [ 0, %5 ], [ %11, %24 ], [ %29, %40 ]
  br label %45, !dbg !81

44:                                               ; preds = %45, %22, %40, %3
  ret void, !dbg !90

45:                                               ; preds = %42, %45
  %46 = phi i64 [ %53, %45 ], [ %43, %42 ]
  %47 = getelementptr inbounds i16, ptr %1, i64 %46, !dbg !83
  %48 = load i16, ptr %47, align 2, !dbg !83, !tbaa !34
  %49 = tail call i16 @llvm.smin.i16(i16 %48, i16 255), !dbg !84
  %50 = tail call i16 @llvm.smax.i16(i16 %49, i16 0), !dbg !84
  %51 = trunc i16 %50 to i8, !dbg !84
  %52 = getelementptr inbounds i8, ptr %0, i64 %46, !dbg !85
  store i8 %51, ptr %52, align 1, !dbg !86, !tbaa !15
  %53 = add nuw nsw i64 %46, 1, !dbg !82
  %54 = icmp eq i64 %53, %6, !dbg !80
  br i1 %54, label %44, label %45, !dbg !81, !llvm.loop !91
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z17n12_widen_mul_u16PjPKtS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !92 {
  %5 = icmp sgt i32 %3, 0, !dbg !93
  br i1 %5, label %6, label %27, !dbg !94

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !93
  %8 = icmp ult i32 %3, 8, !dbg !94
  br i1 %8, label %25, label %9, !dbg !94

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !94
  br label %11, !dbg !94

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %21, %11 ], !dbg !95
  %13 = getelementptr inbounds i16, ptr %1, i64 %12, !dbg !96
  %14 = load <8 x i16>, ptr %13, align 2, !dbg !96, !tbaa !34
  %15 = zext <8 x i16> %14 to <8 x i32>, !dbg !96
  %16 = getelementptr inbounds i16, ptr %2, i64 %12, !dbg !97
  %17 = load <8 x i16>, ptr %16, align 2, !dbg !97, !tbaa !34
  %18 = zext <8 x i16> %17 to <8 x i32>, !dbg !97
  %19 = mul nuw <8 x i32> %18, %15, !dbg !98
  %20 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !99
  store <8 x i32> %19, ptr %20, align 4, !dbg !100, !tbaa !20
  %21 = add nuw i64 %12, 8, !dbg !95
  %22 = icmp eq i64 %21, %10, !dbg !95
  br i1 %22, label %23, label %11, !dbg !95, !llvm.loop !101

23:                                               ; preds = %11
  %24 = icmp eq i64 %10, %7, !dbg !94
  br i1 %24, label %27, label %25, !dbg !94

25:                                               ; preds = %6, %23
  %26 = phi i64 [ 0, %6 ], [ %10, %23 ]
  br label %28, !dbg !94

27:                                               ; preds = %28, %23, %4
  ret void, !dbg !103

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %38, %28 ], [ %26, %25 ]
  %30 = getelementptr inbounds i16, ptr %1, i64 %29, !dbg !96
  %31 = load i16, ptr %30, align 2, !dbg !96, !tbaa !34
  %32 = zext i16 %31 to i32, !dbg !96
  %33 = getelementptr inbounds i16, ptr %2, i64 %29, !dbg !97
  %34 = load i16, ptr %33, align 2, !dbg !97, !tbaa !34
  %35 = zext i16 %34 to i32, !dbg !97
  %36 = mul nuw i32 %35, %32, !dbg !98
  %37 = getelementptr inbounds i32, ptr %0, i64 %29, !dbg !99
  store i32 %36, ptr %37, align 4, !dbg !100, !tbaa !20
  %38 = add nuw nsw i64 %29, 1, !dbg !95
  %39 = icmp eq i64 %38, %7, !dbg !93
  br i1 %39, label %27, label %28, !dbg !94, !llvm.loop !104
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z17n12_sext_zext_mixPiPKaPKhi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !105 {
  %5 = icmp sgt i32 %3, 0, !dbg !106
  br i1 %5, label %6, label %27, !dbg !107

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !106
  %8 = icmp ult i32 %3, 8, !dbg !107
  br i1 %8, label %25, label %9, !dbg !107

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !107
  br label %11, !dbg !107

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %21, %11 ], !dbg !108
  %13 = getelementptr inbounds i8, ptr %1, i64 %12, !dbg !109
  %14 = load <8 x i8>, ptr %13, align 1, !dbg !109, !tbaa !15
  %15 = sext <8 x i8> %14 to <8 x i32>, !dbg !109
  %16 = getelementptr inbounds i8, ptr %2, i64 %12, !dbg !110
  %17 = load <8 x i8>, ptr %16, align 1, !dbg !110, !tbaa !15
  %18 = zext <8 x i8> %17 to <8 x i32>, !dbg !110
  %19 = sub nsw <8 x i32> %15, %18, !dbg !111
  %20 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !112
  store <8 x i32> %19, ptr %20, align 4, !dbg !113, !tbaa !20
  %21 = add nuw i64 %12, 8, !dbg !108
  %22 = icmp eq i64 %21, %10, !dbg !108
  br i1 %22, label %23, label %11, !dbg !108, !llvm.loop !114

23:                                               ; preds = %11
  %24 = icmp eq i64 %10, %7, !dbg !107
  br i1 %24, label %27, label %25, !dbg !107

25:                                               ; preds = %6, %23
  %26 = phi i64 [ 0, %6 ], [ %10, %23 ]
  br label %28, !dbg !107

27:                                               ; preds = %28, %23, %4
  ret void, !dbg !116

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %38, %28 ], [ %26, %25 ]
  %30 = getelementptr inbounds i8, ptr %1, i64 %29, !dbg !109
  %31 = load i8, ptr %30, align 1, !dbg !109, !tbaa !15
  %32 = sext i8 %31 to i32, !dbg !109
  %33 = getelementptr inbounds i8, ptr %2, i64 %29, !dbg !110
  %34 = load i8, ptr %33, align 1, !dbg !110, !tbaa !15
  %35 = zext i8 %34 to i32, !dbg !110
  %36 = sub nsw i32 %32, %35, !dbg !111
  %37 = getelementptr inbounds i32, ptr %0, i64 %29, !dbg !112
  store i32 %36, ptr %37, align 4, !dbg !113, !tbaa !20
  %38 = add nuw nsw i64 %29, 1, !dbg !108
  %39 = icmp eq i64 %38, %7, !dbg !106
  br i1 %39, label %27, label %28, !dbg !107, !llvm.loop !117
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.smin.i16(i16, i16) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.smax.i16(i16, i16) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.umin.v8i32(<8 x i32>, <8 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.smin.v16i16(<16 x i16>, <16 x i16>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.smax.v16i16(<16 x i16>, <16 x i16>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.smin.v8i16(<8 x i16>, <8 x i16>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.smax.v8i16(<8 x i16>, <8 x i16>) #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n12_widen_narrow.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n12_u8_to_u32", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 21, scope: !8)
!12 = !DILocation(line: 5, column: 3, scope: !8)
!13 = !DILocation(line: 5, column: 26, scope: !8)
!14 = !DILocation(line: 5, column: 38, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 5, column: 31, scope: !8)
!19 = !DILocation(line: 5, column: 36, scope: !8)
!20 = !{!21, !21, i64 0}
!21 = !{!"int", !16, i64 0}
!22 = distinct !{!22, !12, !23, !24, !25, !26}
!23 = !DILocation(line: 5, column: 41, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = !DILocation(line: 6, column: 1, scope: !8)
!28 = distinct !{!28, !12, !23, !24, !26, !25}
!29 = distinct !DISubprogram(name: "n12_i16_to_i64", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DILocation(line: 9, column: 21, scope: !29)
!31 = !DILocation(line: 9, column: 3, scope: !29)
!32 = !DILocation(line: 9, column: 26, scope: !29)
!33 = !DILocation(line: 9, column: 46, scope: !29)
!34 = !{!35, !35, i64 0}
!35 = !{!"short", !16, i64 0}
!36 = !DILocation(line: 9, column: 52, scope: !29)
!37 = !DILocation(line: 9, column: 31, scope: !29)
!38 = !DILocation(line: 9, column: 36, scope: !29)
!39 = !{!40, !40, i64 0}
!40 = !{!"long", !16, i64 0}
!41 = distinct !{!41, !31, !42, !24, !25, !26}
!42 = !DILocation(line: 9, column: 55, scope: !29)
!43 = !DILocation(line: 10, column: 1, scope: !29)
!44 = distinct !{!44, !31, !42, !24, !26, !25}
!45 = distinct !DISubprogram(name: "n12_i32_to_i8_trunc", scope: !1, file: !1, line: 12, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DILocation(line: 14, column: 21, scope: !45)
!47 = !DILocation(line: 14, column: 3, scope: !45)
!48 = !DILocation(line: 14, column: 26, scope: !45)
!49 = !DILocation(line: 14, column: 45, scope: !45)
!50 = !DILocation(line: 14, column: 31, scope: !45)
!51 = !DILocation(line: 14, column: 36, scope: !45)
!52 = distinct !{!52, !47, !53, !24, !25, !26}
!53 = !DILocation(line: 14, column: 49, scope: !45)
!54 = !DILocation(line: 15, column: 1, scope: !45)
!55 = distinct !{!55, !47, !53, !24, !26, !25}
!56 = distinct !DISubprogram(name: "n12_u32_to_u16_sat", scope: !1, file: !1, line: 17, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 19, column: 21, scope: !56)
!58 = !DILocation(line: 19, column: 3, scope: !56)
!59 = !DILocation(line: 19, column: 26, scope: !56)
!60 = !DILocation(line: 19, column: 38, scope: !56)
!61 = !DILocation(line: 19, column: 31, scope: !56)
!62 = !DILocation(line: 19, column: 36, scope: !56)
!63 = distinct !{!63, !58, !64, !24, !25, !26}
!64 = !DILocation(line: 19, column: 78, scope: !56)
!65 = !DILocation(line: 20, column: 1, scope: !56)
!66 = distinct !{!66, !58, !64, !24, !26, !25}
!67 = distinct !DISubprogram(name: "n12_i64_to_i32_shift", scope: !1, file: !1, line: 22, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 24, column: 21, scope: !67)
!69 = !DILocation(line: 24, column: 3, scope: !67)
!70 = !DILocation(line: 24, column: 26, scope: !67)
!71 = !DILocation(line: 24, column: 46, scope: !67)
!72 = !DILocation(line: 24, column: 51, scope: !67)
!73 = !DILocation(line: 24, column: 31, scope: !67)
!74 = !DILocation(line: 24, column: 36, scope: !67)
!75 = distinct !{!75, !69, !76, !24, !25, !26}
!76 = !DILocation(line: 24, column: 56, scope: !67)
!77 = !DILocation(line: 25, column: 1, scope: !67)
!78 = distinct !{!78, !69, !76, !24, !26, !25}
!79 = distinct !DISubprogram(name: "n12_pack_i16_to_u8", scope: !1, file: !1, line: 27, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!80 = !DILocation(line: 29, column: 21, scope: !79)
!81 = !DILocation(line: 29, column: 3, scope: !79)
!82 = !DILocation(line: 29, column: 26, scope: !79)
!83 = !DILocation(line: 30, column: 17, scope: !79)
!84 = !DILocation(line: 31, column: 12, scope: !79)
!85 = !DILocation(line: 31, column: 5, scope: !79)
!86 = !DILocation(line: 31, column: 10, scope: !79)
!87 = distinct !{!87, !81, !88, !24, !25, !26}
!88 = !DILocation(line: 32, column: 3, scope: !79)
!89 = distinct !{!89, !81, !88, !24, !25, !26}
!90 = !DILocation(line: 33, column: 1, scope: !79)
!91 = distinct !{!91, !81, !88, !24, !26, !25}
!92 = distinct !DISubprogram(name: "n12_widen_mul_u16", scope: !1, file: !1, line: 35, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DILocation(line: 37, column: 21, scope: !92)
!94 = !DILocation(line: 37, column: 3, scope: !92)
!95 = !DILocation(line: 37, column: 26, scope: !92)
!96 = !DILocation(line: 37, column: 47, scope: !92)
!97 = !DILocation(line: 37, column: 55, scope: !92)
!98 = !DILocation(line: 37, column: 53, scope: !92)
!99 = !DILocation(line: 37, column: 31, scope: !92)
!100 = !DILocation(line: 37, column: 36, scope: !92)
!101 = distinct !{!101, !94, !102, !24, !25, !26}
!102 = !DILocation(line: 37, column: 58, scope: !92)
!103 = !DILocation(line: 38, column: 1, scope: !92)
!104 = distinct !{!104, !94, !102, !24, !26, !25}
!105 = distinct !DISubprogram(name: "n12_sext_zext_mix", scope: !1, file: !1, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = !DILocation(line: 42, column: 21, scope: !105)
!107 = !DILocation(line: 42, column: 3, scope: !105)
!108 = !DILocation(line: 42, column: 26, scope: !105)
!109 = !DILocation(line: 42, column: 46, scope: !105)
!110 = !DILocation(line: 42, column: 62, scope: !105)
!111 = !DILocation(line: 42, column: 52, scope: !105)
!112 = !DILocation(line: 42, column: 31, scope: !105)
!113 = !DILocation(line: 42, column: 36, scope: !105)
!114 = distinct !{!114, !107, !115, !24, !25, !26}
!115 = !DILocation(line: 42, column: 66, scope: !105)
!116 = !DILocation(line: 43, column: 1, scope: !105)
!117 = distinct !{!117, !107, !115, !24, !26, !25}
