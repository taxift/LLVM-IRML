; ModuleID = 'n02_int16_mulhi.cpp'
source_filename = "n02_int16_mulhi.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n02_mulhi_i16PsPKsS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = icmp sgt i32 %3, 0, !dbg !11
  br i1 %5, label %6, label %53, !dbg !12

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !11
  %8 = icmp ult i32 %3, 8, !dbg !12
  br i1 %8, label %51, label %9, !dbg !12

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 16, !dbg !12
  br i1 %10, label %32, label %11, !dbg !12

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483632, !dbg !12
  br label %13, !dbg !12

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %25, %13 ], !dbg !13
  %15 = getelementptr inbounds i16, ptr %1, i64 %14, !dbg !14
  %16 = load <16 x i16>, ptr %15, align 2, !dbg !14, !tbaa !15
  %17 = sext <16 x i16> %16 to <16 x i32>, !dbg !14
  %18 = getelementptr inbounds i16, ptr %2, i64 %14, !dbg !19
  %19 = load <16 x i16>, ptr %18, align 2, !dbg !19, !tbaa !15
  %20 = sext <16 x i16> %19 to <16 x i32>, !dbg !19
  %21 = mul nsw <16 x i32> %20, %17, !dbg !20
  %22 = lshr <16 x i32> %21, <i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16>, !dbg !21
  %23 = trunc <16 x i32> %22 to <16 x i16>, !dbg !22
  %24 = getelementptr inbounds i16, ptr %0, i64 %14, !dbg !23
  store <16 x i16> %23, ptr %24, align 2, !dbg !24, !tbaa !15
  %25 = add nuw i64 %14, 16, !dbg !13
  %26 = icmp eq i64 %25, %12, !dbg !13
  br i1 %26, label %27, label %13, !dbg !13, !llvm.loop !25

27:                                               ; preds = %13
  %28 = icmp eq i64 %12, %7, !dbg !12
  br i1 %28, label %53, label %29, !dbg !12

29:                                               ; preds = %27
  %30 = and i64 %7, 8, !dbg !12
  %31 = icmp eq i64 %30, 0, !dbg !12
  br i1 %31, label %51, label %32, !dbg !12

32:                                               ; preds = %9, %29
  %33 = phi i64 [ %12, %29 ], [ 0, %9 ]
  %34 = and i64 %7, 2147483640, !dbg !12
  br label %35, !dbg !12

35:                                               ; preds = %35, %32
  %36 = phi i64 [ %33, %32 ], [ %47, %35 ], !dbg !13
  %37 = getelementptr inbounds i16, ptr %1, i64 %36, !dbg !14
  %38 = load <8 x i16>, ptr %37, align 2, !dbg !14, !tbaa !15
  %39 = sext <8 x i16> %38 to <8 x i32>, !dbg !14
  %40 = getelementptr inbounds i16, ptr %2, i64 %36, !dbg !19
  %41 = load <8 x i16>, ptr %40, align 2, !dbg !19, !tbaa !15
  %42 = sext <8 x i16> %41 to <8 x i32>, !dbg !19
  %43 = mul nsw <8 x i32> %42, %39, !dbg !20
  %44 = lshr <8 x i32> %43, <i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16>, !dbg !21
  %45 = trunc <8 x i32> %44 to <8 x i16>, !dbg !22
  %46 = getelementptr inbounds i16, ptr %0, i64 %36, !dbg !23
  store <8 x i16> %45, ptr %46, align 2, !dbg !24, !tbaa !15
  %47 = add nuw i64 %36, 8, !dbg !13
  %48 = icmp eq i64 %47, %34, !dbg !13
  br i1 %48, label %49, label %35, !dbg !13, !llvm.loop !30

49:                                               ; preds = %35
  %50 = icmp eq i64 %34, %7, !dbg !12
  br i1 %50, label %53, label %51, !dbg !12

51:                                               ; preds = %6, %29, %49
  %52 = phi i64 [ 0, %6 ], [ %12, %29 ], [ %34, %49 ]
  br label %54, !dbg !12

53:                                               ; preds = %54, %27, %49, %4
  ret void, !dbg !31

54:                                               ; preds = %51, %54
  %55 = phi i64 [ %66, %54 ], [ %52, %51 ]
  %56 = getelementptr inbounds i16, ptr %1, i64 %55, !dbg !14
  %57 = load i16, ptr %56, align 2, !dbg !14, !tbaa !15
  %58 = sext i16 %57 to i32, !dbg !14
  %59 = getelementptr inbounds i16, ptr %2, i64 %55, !dbg !19
  %60 = load i16, ptr %59, align 2, !dbg !19, !tbaa !15
  %61 = sext i16 %60 to i32, !dbg !19
  %62 = mul nsw i32 %61, %58, !dbg !20
  %63 = lshr i32 %62, 16, !dbg !21
  %64 = trunc i32 %63 to i16, !dbg !22
  %65 = getelementptr inbounds i16, ptr %0, i64 %55, !dbg !23
  store i16 %64, ptr %65, align 2, !dbg !24, !tbaa !15
  %66 = add nuw nsw i64 %55, 1, !dbg !13
  %67 = icmp eq i64 %66, %7, !dbg !11
  br i1 %67, label %53, label %54, !dbg !12, !llvm.loop !32
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n02_mulhi_u16PtPKtS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !33 {
  %5 = icmp sgt i32 %3, 0, !dbg !34
  br i1 %5, label %6, label %53, !dbg !35

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !34
  %8 = icmp ult i32 %3, 8, !dbg !35
  br i1 %8, label %51, label %9, !dbg !35

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 16, !dbg !35
  br i1 %10, label %32, label %11, !dbg !35

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483632, !dbg !35
  br label %13, !dbg !35

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %25, %13 ], !dbg !36
  %15 = getelementptr inbounds i16, ptr %1, i64 %14, !dbg !37
  %16 = load <16 x i16>, ptr %15, align 2, !dbg !37, !tbaa !15
  %17 = zext <16 x i16> %16 to <16 x i32>, !dbg !37
  %18 = getelementptr inbounds i16, ptr %2, i64 %14, !dbg !38
  %19 = load <16 x i16>, ptr %18, align 2, !dbg !38, !tbaa !15
  %20 = zext <16 x i16> %19 to <16 x i32>, !dbg !38
  %21 = mul nuw <16 x i32> %20, %17, !dbg !39
  %22 = lshr <16 x i32> %21, <i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16>, !dbg !40
  %23 = trunc <16 x i32> %22 to <16 x i16>, !dbg !41
  %24 = getelementptr inbounds i16, ptr %0, i64 %14, !dbg !42
  store <16 x i16> %23, ptr %24, align 2, !dbg !43, !tbaa !15
  %25 = add nuw i64 %14, 16, !dbg !36
  %26 = icmp eq i64 %25, %12, !dbg !36
  br i1 %26, label %27, label %13, !dbg !36, !llvm.loop !44

27:                                               ; preds = %13
  %28 = icmp eq i64 %12, %7, !dbg !35
  br i1 %28, label %53, label %29, !dbg !35

29:                                               ; preds = %27
  %30 = and i64 %7, 8, !dbg !35
  %31 = icmp eq i64 %30, 0, !dbg !35
  br i1 %31, label %51, label %32, !dbg !35

32:                                               ; preds = %9, %29
  %33 = phi i64 [ %12, %29 ], [ 0, %9 ]
  %34 = and i64 %7, 2147483640, !dbg !35
  br label %35, !dbg !35

35:                                               ; preds = %35, %32
  %36 = phi i64 [ %33, %32 ], [ %47, %35 ], !dbg !36
  %37 = getelementptr inbounds i16, ptr %1, i64 %36, !dbg !37
  %38 = load <8 x i16>, ptr %37, align 2, !dbg !37, !tbaa !15
  %39 = zext <8 x i16> %38 to <8 x i32>, !dbg !37
  %40 = getelementptr inbounds i16, ptr %2, i64 %36, !dbg !38
  %41 = load <8 x i16>, ptr %40, align 2, !dbg !38, !tbaa !15
  %42 = zext <8 x i16> %41 to <8 x i32>, !dbg !38
  %43 = mul nuw <8 x i32> %42, %39, !dbg !39
  %44 = lshr <8 x i32> %43, <i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16>, !dbg !40
  %45 = trunc <8 x i32> %44 to <8 x i16>, !dbg !41
  %46 = getelementptr inbounds i16, ptr %0, i64 %36, !dbg !42
  store <8 x i16> %45, ptr %46, align 2, !dbg !43, !tbaa !15
  %47 = add nuw i64 %36, 8, !dbg !36
  %48 = icmp eq i64 %47, %34, !dbg !36
  br i1 %48, label %49, label %35, !dbg !36, !llvm.loop !46

49:                                               ; preds = %35
  %50 = icmp eq i64 %34, %7, !dbg !35
  br i1 %50, label %53, label %51, !dbg !35

51:                                               ; preds = %6, %29, %49
  %52 = phi i64 [ 0, %6 ], [ %12, %29 ], [ %34, %49 ]
  br label %54, !dbg !35

53:                                               ; preds = %54, %27, %49, %4
  ret void, !dbg !47

54:                                               ; preds = %51, %54
  %55 = phi i64 [ %66, %54 ], [ %52, %51 ]
  %56 = getelementptr inbounds i16, ptr %1, i64 %55, !dbg !37
  %57 = load i16, ptr %56, align 2, !dbg !37, !tbaa !15
  %58 = zext i16 %57 to i32, !dbg !37
  %59 = getelementptr inbounds i16, ptr %2, i64 %55, !dbg !38
  %60 = load i16, ptr %59, align 2, !dbg !38, !tbaa !15
  %61 = zext i16 %60 to i32, !dbg !38
  %62 = mul nuw i32 %61, %58, !dbg !39
  %63 = lshr i32 %62, 16, !dbg !40
  %64 = trunc i32 %63 to i16, !dbg !41
  %65 = getelementptr inbounds i16, ptr %0, i64 %55, !dbg !42
  store i16 %64, ptr %65, align 2, !dbg !43, !tbaa !15
  %66 = add nuw nsw i64 %55, 1, !dbg !36
  %67 = icmp eq i64 %66, %7, !dbg !34
  br i1 %67, label %53, label %54, !dbg !35, !llvm.loop !48
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z17n02_q15_mul_roundPsPKsS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !49 {
  %5 = icmp sgt i32 %3, 0, !dbg !50
  br i1 %5, label %6, label %57, !dbg !51

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !50
  %8 = icmp ult i32 %3, 8, !dbg !51
  br i1 %8, label %55, label %9, !dbg !51

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 16, !dbg !51
  br i1 %10, label %34, label %11, !dbg !51

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483632, !dbg !51
  br label %13, !dbg !51

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %27, %13 ], !dbg !52
  %15 = getelementptr inbounds i16, ptr %1, i64 %14, !dbg !53
  %16 = load <16 x i16>, ptr %15, align 2, !dbg !53, !tbaa !15
  %17 = sext <16 x i16> %16 to <16 x i32>, !dbg !53
  %18 = getelementptr inbounds i16, ptr %2, i64 %14, !dbg !54
  %19 = load <16 x i16>, ptr %18, align 2, !dbg !54, !tbaa !15
  %20 = sext <16 x i16> %19 to <16 x i32>, !dbg !54
  %21 = mul nsw <16 x i32> %20, %17, !dbg !55
  %22 = add nsw <16 x i32> %21, <i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384>, !dbg !56
  %23 = ashr <16 x i32> %22, <i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15>, !dbg !57
  %24 = tail call <16 x i32> @llvm.smin.v16i32(<16 x i32> %23, <16 x i32> <i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767>), !dbg !58
  %25 = trunc <16 x i32> %24 to <16 x i16>, !dbg !58
  %26 = getelementptr inbounds i16, ptr %0, i64 %14, !dbg !59
  store <16 x i16> %25, ptr %26, align 2, !dbg !60, !tbaa !15
  %27 = add nuw i64 %14, 16, !dbg !52
  %28 = icmp eq i64 %27, %12, !dbg !52
  br i1 %28, label %29, label %13, !dbg !52, !llvm.loop !61

29:                                               ; preds = %13
  %30 = icmp eq i64 %12, %7, !dbg !51
  br i1 %30, label %57, label %31, !dbg !51

31:                                               ; preds = %29
  %32 = and i64 %7, 8, !dbg !51
  %33 = icmp eq i64 %32, 0, !dbg !51
  br i1 %33, label %55, label %34, !dbg !51

34:                                               ; preds = %9, %31
  %35 = phi i64 [ %12, %31 ], [ 0, %9 ]
  %36 = and i64 %7, 2147483640, !dbg !51
  br label %37, !dbg !51

37:                                               ; preds = %37, %34
  %38 = phi i64 [ %35, %34 ], [ %51, %37 ], !dbg !52
  %39 = getelementptr inbounds i16, ptr %1, i64 %38, !dbg !53
  %40 = load <8 x i16>, ptr %39, align 2, !dbg !53, !tbaa !15
  %41 = sext <8 x i16> %40 to <8 x i32>, !dbg !53
  %42 = getelementptr inbounds i16, ptr %2, i64 %38, !dbg !54
  %43 = load <8 x i16>, ptr %42, align 2, !dbg !54, !tbaa !15
  %44 = sext <8 x i16> %43 to <8 x i32>, !dbg !54
  %45 = mul nsw <8 x i32> %44, %41, !dbg !55
  %46 = add nsw <8 x i32> %45, <i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384, i32 16384>, !dbg !56
  %47 = ashr <8 x i32> %46, <i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15, i32 15>, !dbg !57
  %48 = tail call <8 x i32> @llvm.smin.v8i32(<8 x i32> %47, <8 x i32> <i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767>), !dbg !58
  %49 = trunc <8 x i32> %48 to <8 x i16>, !dbg !58
  %50 = getelementptr inbounds i16, ptr %0, i64 %38, !dbg !59
  store <8 x i16> %49, ptr %50, align 2, !dbg !60, !tbaa !15
  %51 = add nuw i64 %38, 8, !dbg !52
  %52 = icmp eq i64 %51, %36, !dbg !52
  br i1 %52, label %53, label %37, !dbg !52, !llvm.loop !63

53:                                               ; preds = %37
  %54 = icmp eq i64 %36, %7, !dbg !51
  br i1 %54, label %57, label %55, !dbg !51

55:                                               ; preds = %6, %31, %53
  %56 = phi i64 [ 0, %6 ], [ %12, %31 ], [ %36, %53 ]
  br label %58, !dbg !51

57:                                               ; preds = %58, %29, %53, %4
  ret void, !dbg !64

58:                                               ; preds = %55, %58
  %59 = phi i64 [ %72, %58 ], [ %56, %55 ]
  %60 = getelementptr inbounds i16, ptr %1, i64 %59, !dbg !53
  %61 = load i16, ptr %60, align 2, !dbg !53, !tbaa !15
  %62 = sext i16 %61 to i32, !dbg !53
  %63 = getelementptr inbounds i16, ptr %2, i64 %59, !dbg !54
  %64 = load i16, ptr %63, align 2, !dbg !54, !tbaa !15
  %65 = sext i16 %64 to i32, !dbg !54
  %66 = mul nsw i32 %65, %62, !dbg !55
  %67 = add nsw i32 %66, 16384, !dbg !56
  %68 = ashr i32 %67, 15, !dbg !57
  %69 = tail call i32 @llvm.smin.i32(i32 %68, i32 32767), !dbg !58
  %70 = trunc i32 %69 to i16, !dbg !58
  %71 = getelementptr inbounds i16, ptr %0, i64 %59, !dbg !59
  store i16 %70, ptr %71, align 2, !dbg !60, !tbaa !15
  %72 = add nuw nsw i64 %59, 1, !dbg !52
  %73 = icmp eq i64 %72, %7, !dbg !50
  br i1 %73, label %57, label %58, !dbg !51, !llvm.loop !65
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i16 @_Z11n02_min_u16PKti(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 !dbg !66 {
  %3 = icmp sgt i32 %1, 0, !dbg !67
  br i1 %3, label %4, label %45, !dbg !68

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !67
  %6 = icmp ult i32 %1, 8, !dbg !68
  br i1 %6, label %42, label %7, !dbg !68

7:                                                ; preds = %4
  %8 = icmp ult i32 %1, 16, !dbg !68
  br i1 %8, label %25, label %9, !dbg !68

9:                                                ; preds = %7
  %10 = and i64 %5, 2147483632, !dbg !68
  br label %11, !dbg !68

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %17, %11 ], !dbg !69
  %13 = phi <16 x i16> [ <i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1, i16 -1>, %9 ], [ %16, %11 ]
  %14 = getelementptr inbounds i16, ptr %0, i64 %12, !dbg !70
  %15 = load <16 x i16>, ptr %14, align 2, !dbg !71, !tbaa !15
  %16 = tail call <16 x i16> @llvm.umin.v16i16(<16 x i16> %15, <16 x i16> %13), !dbg !80
  %17 = add nuw i64 %12, 16, !dbg !69
  %18 = icmp eq i64 %17, %10, !dbg !69
  br i1 %18, label %19, label %11, !dbg !69, !llvm.loop !81

19:                                               ; preds = %11
  %20 = tail call i16 @llvm.vector.reduce.umin.v16i16(<16 x i16> %16), !dbg !68
  %21 = icmp eq i64 %10, %5, !dbg !68
  br i1 %21, label %45, label %22, !dbg !68

22:                                               ; preds = %19
  %23 = and i64 %5, 8, !dbg !68
  %24 = icmp eq i64 %23, 0, !dbg !68
  br i1 %24, label %42, label %25, !dbg !68

25:                                               ; preds = %7, %22
  %26 = phi i16 [ -1, %7 ], [ %20, %22 ]
  %27 = phi i64 [ 0, %7 ], [ %10, %22 ]
  %28 = and i64 %5, 2147483640, !dbg !68
  %29 = insertelement <8 x i16> poison, i16 %26, i64 0, !dbg !68
  %30 = shufflevector <8 x i16> %29, <8 x i16> poison, <8 x i32> zeroinitializer, !dbg !68
  br label %31, !dbg !68

31:                                               ; preds = %31, %25
  %32 = phi i64 [ %27, %25 ], [ %37, %31 ], !dbg !69
  %33 = phi <8 x i16> [ %30, %25 ], [ %36, %31 ]
  %34 = getelementptr inbounds i16, ptr %0, i64 %32, !dbg !70
  %35 = load <8 x i16>, ptr %34, align 2, !dbg !71, !tbaa !15
  %36 = tail call <8 x i16> @llvm.umin.v8i16(<8 x i16> %35, <8 x i16> %33), !dbg !80
  %37 = add nuw i64 %32, 8, !dbg !69
  %38 = icmp eq i64 %37, %28, !dbg !69
  br i1 %38, label %39, label %31, !dbg !69, !llvm.loop !83

39:                                               ; preds = %31
  %40 = tail call i16 @llvm.vector.reduce.umin.v8i16(<8 x i16> %36), !dbg !68
  %41 = icmp eq i64 %28, %5, !dbg !68
  br i1 %41, label %45, label %42, !dbg !68

42:                                               ; preds = %4, %22, %39
  %43 = phi i64 [ 0, %4 ], [ %10, %22 ], [ %28, %39 ]
  %44 = phi i16 [ -1, %4 ], [ %20, %22 ], [ %40, %39 ]
  br label %47, !dbg !68

45:                                               ; preds = %47, %19, %39, %2
  %46 = phi i16 [ -1, %2 ], [ %20, %19 ], [ %40, %39 ], [ %52, %47 ], !dbg !84
  ret i16 %46, !dbg !85

47:                                               ; preds = %42, %47
  %48 = phi i64 [ %53, %47 ], [ %43, %42 ]
  %49 = phi i16 [ %52, %47 ], [ %44, %42 ]
  %50 = getelementptr inbounds i16, ptr %0, i64 %48, !dbg !70
  %51 = load i16, ptr %50, align 2, !dbg !71, !tbaa !15
  %52 = tail call i16 @llvm.umin.i16(i16 %51, i16 %49), !dbg !80
  %53 = add nuw nsw i64 %48, 1, !dbg !69
  %54 = icmp eq i64 %53, %5, !dbg !67
  br i1 %54, label %45, label %47, !dbg !68, !llvm.loop !86
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z11n02_dot_i16PKsS0_i(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #1 !dbg !87 {
  %4 = icmp sgt i32 %2, 0, !dbg !88
  br i1 %4, label %5, label %29, !dbg !89

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !88
  %7 = icmp ult i32 %2, 4, !dbg !89
  br i1 %7, label %26, label %8, !dbg !89

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !89
  br label %10, !dbg !89

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ], !dbg !90
  %12 = phi <4 x i64> [ zeroinitializer, %8 ], [ %20, %10 ]
  %13 = getelementptr inbounds i16, ptr %0, i64 %11, !dbg !91
  %14 = load <4 x i16>, ptr %13, align 2, !dbg !91, !tbaa !15
  %15 = sext <4 x i16> %14 to <4 x i64>, !dbg !91
  %16 = getelementptr inbounds i16, ptr %1, i64 %11, !dbg !92
  %17 = load <4 x i16>, ptr %16, align 2, !dbg !92, !tbaa !15
  %18 = sext <4 x i16> %17 to <4 x i64>, !dbg !92
  %19 = mul nsw <4 x i64> %18, %15, !dbg !93
  %20 = add <4 x i64> %19, %12, !dbg !94
  %21 = add nuw i64 %11, 4, !dbg !90
  %22 = icmp eq i64 %21, %9, !dbg !90
  br i1 %22, label %23, label %10, !dbg !90, !llvm.loop !95

23:                                               ; preds = %10
  %24 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %20), !dbg !89
  %25 = icmp eq i64 %9, %6, !dbg !89
  br i1 %25, label %29, label %26, !dbg !89

26:                                               ; preds = %5, %23
  %27 = phi i64 [ 0, %5 ], [ %9, %23 ]
  %28 = phi i64 [ 0, %5 ], [ %24, %23 ]
  br label %31, !dbg !89

29:                                               ; preds = %31, %23, %3
  %30 = phi i64 [ 0, %3 ], [ %24, %23 ], [ %41, %31 ], !dbg !97
  ret i64 %30, !dbg !98

31:                                               ; preds = %26, %31
  %32 = phi i64 [ %42, %31 ], [ %27, %26 ]
  %33 = phi i64 [ %41, %31 ], [ %28, %26 ]
  %34 = getelementptr inbounds i16, ptr %0, i64 %32, !dbg !91
  %35 = load i16, ptr %34, align 2, !dbg !91, !tbaa !15
  %36 = sext i16 %35 to i64, !dbg !91
  %37 = getelementptr inbounds i16, ptr %1, i64 %32, !dbg !92
  %38 = load i16, ptr %37, align 2, !dbg !92, !tbaa !15
  %39 = sext i16 %38 to i64, !dbg !92
  %40 = mul nsw i64 %39, %36, !dbg !93
  %41 = add nsw i64 %40, %33, !dbg !94
  %42 = add nuw nsw i64 %32, 1, !dbg !90
  %43 = icmp eq i64 %42, %6, !dbg !88
  br i1 %43, label %29, label %31, !dbg !89, !llvm.loop !99
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.umin.i16(i16, i16) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i32> @llvm.smin.v16i32(<16 x i32>, <16 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smin.v8i32(<8 x i32>, <8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.umin.v16i16(<16 x i16>, <16 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.umin.v16i16(<16 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.umin.v8i16(<8 x i16>, <8 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.umin.v8i16(<8 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n02_int16_mulhi.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n02_mulhi_i16", scope: !1, file: !1, line: 5, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 7, column: 21, scope: !8)
!12 = !DILocation(line: 7, column: 3, scope: !8)
!13 = !DILocation(line: 7, column: 26, scope: !8)
!14 = !DILocation(line: 8, column: 29, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"short", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 8, column: 45, scope: !8)
!20 = !DILocation(line: 8, column: 35, scope: !8)
!21 = !DILocation(line: 8, column: 52, scope: !8)
!22 = !DILocation(line: 8, column: 20, scope: !8)
!23 = !DILocation(line: 8, column: 5, scope: !8)
!24 = !DILocation(line: 8, column: 10, scope: !8)
!25 = distinct !{!25, !12, !26, !27, !28, !29}
!26 = !DILocation(line: 8, column: 57, scope: !8)
!27 = !{!"llvm.loop.mustprogress"}
!28 = !{!"llvm.loop.isvectorized", i32 1}
!29 = !{!"llvm.loop.unroll.runtime.disable"}
!30 = distinct !{!30, !12, !26, !27, !28, !29}
!31 = !DILocation(line: 9, column: 1, scope: !8)
!32 = distinct !{!32, !12, !26, !27, !29, !28}
!33 = distinct !DISubprogram(name: "n02_mulhi_u16", scope: !1, file: !1, line: 11, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 13, column: 21, scope: !33)
!35 = !DILocation(line: 13, column: 3, scope: !33)
!36 = !DILocation(line: 13, column: 26, scope: !33)
!37 = !DILocation(line: 14, column: 31, scope: !33)
!38 = !DILocation(line: 14, column: 48, scope: !33)
!39 = !DILocation(line: 14, column: 37, scope: !33)
!40 = !DILocation(line: 14, column: 55, scope: !33)
!41 = !DILocation(line: 14, column: 21, scope: !33)
!42 = !DILocation(line: 14, column: 5, scope: !33)
!43 = !DILocation(line: 14, column: 10, scope: !33)
!44 = distinct !{!44, !35, !45, !27, !28, !29}
!45 = !DILocation(line: 14, column: 60, scope: !33)
!46 = distinct !{!46, !35, !45, !27, !28, !29}
!47 = !DILocation(line: 15, column: 1, scope: !33)
!48 = distinct !{!48, !35, !45, !27, !29, !28}
!49 = distinct !DISubprogram(name: "n02_q15_mul_round", scope: !1, file: !1, line: 17, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = !DILocation(line: 19, column: 21, scope: !49)
!51 = !DILocation(line: 19, column: 3, scope: !49)
!52 = !DILocation(line: 19, column: 26, scope: !49)
!53 = !DILocation(line: 20, column: 26, scope: !49)
!54 = !DILocation(line: 20, column: 42, scope: !49)
!55 = !DILocation(line: 20, column: 32, scope: !49)
!56 = !DILocation(line: 20, column: 48, scope: !49)
!57 = !DILocation(line: 20, column: 61, scope: !49)
!58 = !DILocation(line: 21, column: 20, scope: !49)
!59 = !DILocation(line: 21, column: 5, scope: !49)
!60 = !DILocation(line: 21, column: 10, scope: !49)
!61 = distinct !{!61, !51, !62, !27, !28, !29}
!62 = !DILocation(line: 22, column: 3, scope: !49)
!63 = distinct !{!63, !51, !62, !27, !28, !29}
!64 = !DILocation(line: 23, column: 1, scope: !49)
!65 = distinct !{!65, !51, !62, !27, !29, !28}
!66 = distinct !DISubprogram(name: "n02_min_u16", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = !DILocation(line: 27, column: 21, scope: !66)
!68 = !DILocation(line: 27, column: 3, scope: !66)
!69 = !DILocation(line: 27, column: 26, scope: !66)
!70 = !DILocation(line: 28, column: 21, scope: !66)
!71 = !DILocation(line: 41, column: 12, scope: !72, inlinedAt: !74)
!72 = distinct !DISubprogram(name: "operator()<unsigned short, unsigned short>", scope: !73, file: !73, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!74 = distinct !DILocation(line: 30, column: 10, scope: !75, inlinedAt: !77)
!75 = distinct !DISubprogram(name: "min<unsigned short, std::__1::__less<void, void> >", scope: !76, file: !76, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/min.h", directory: "")
!77 = distinct !DILocation(line: 36, column: 10, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "min<unsigned short>", scope: !76, file: !76, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = distinct !DILocation(line: 28, column: 9, scope: !66)
!80 = !DILocation(line: 28, column: 9, scope: !66)
!81 = distinct !{!81, !68, !82, !27, !28, !29}
!82 = !DILocation(line: 28, column: 25, scope: !66)
!83 = distinct !{!83, !68, !82, !27, !28, !29}
!84 = !DILocation(line: 0, scope: !66)
!85 = !DILocation(line: 29, column: 3, scope: !66)
!86 = distinct !{!86, !68, !82, !27, !29, !28}
!87 = distinct !DISubprogram(name: "n02_dot_i16", scope: !1, file: !1, line: 32, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = !DILocation(line: 35, column: 21, scope: !87)
!89 = !DILocation(line: 35, column: 3, scope: !87)
!90 = !DILocation(line: 35, column: 26, scope: !87)
!91 = !DILocation(line: 36, column: 18, scope: !87)
!92 = !DILocation(line: 36, column: 34, scope: !87)
!93 = !DILocation(line: 36, column: 24, scope: !87)
!94 = !DILocation(line: 36, column: 7, scope: !87)
!95 = distinct !{!95, !89, !96, !27, !28, !29}
!96 = !DILocation(line: 36, column: 38, scope: !87)
!97 = !DILocation(line: 0, scope: !87)
!98 = !DILocation(line: 37, column: 3, scope: !87)
!99 = distinct !{!99, !89, !96, !27, !29, !28}
