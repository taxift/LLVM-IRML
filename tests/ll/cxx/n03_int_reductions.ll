; ModuleID = 'n03_int_reductions.cpp'
source_filename = "n03_int_reductions.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z11n03_sum_i32PKii(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = icmp sgt i32 %1, 0, !dbg !11
  br i1 %3, label %4, label %23, !dbg !12

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !11
  %6 = icmp ult i32 %1, 8, !dbg !12
  br i1 %6, label %20, label %7, !dbg !12

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640, !dbg !12
  br label %9, !dbg !12

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !13
  %11 = phi <8 x i32> [ zeroinitializer, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds i32, ptr %0, i64 %10, !dbg !14
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !14, !tbaa !15
  %14 = add <8 x i32> %13, %11, !dbg !19
  %15 = add nuw i64 %10, 8, !dbg !13
  %16 = icmp eq i64 %15, %8, !dbg !13
  br i1 %16, label %17, label %9, !dbg !13, !llvm.loop !20

17:                                               ; preds = %9
  %18 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %14), !dbg !12
  %19 = icmp eq i64 %8, %5, !dbg !12
  br i1 %19, label %23, label %20, !dbg !12

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi i32 [ 0, %4 ], [ %18, %17 ]
  br label %25, !dbg !12

23:                                               ; preds = %25, %17, %2
  %24 = phi i32 [ 0, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !25
  ret i32 %24, !dbg !26

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi i32 [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i32, ptr %0, i64 %26, !dbg !14
  %29 = load i32, ptr %28, align 4, !dbg !14, !tbaa !15
  %30 = add nsw i32 %29, %27, !dbg !19
  %31 = add nuw nsw i64 %26, 1, !dbg !13
  %32 = icmp eq i64 %31, %5, !dbg !11
  br i1 %32, label %23, label %25, !dbg !12, !llvm.loop !27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z12n03_prod_i64PKli(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !28 {
  %3 = icmp sgt i32 %1, 0, !dbg !29
  br i1 %3, label %4, label %23, !dbg !30

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !29
  %6 = icmp ult i32 %1, 4, !dbg !30
  br i1 %6, label %20, label %7, !dbg !30

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !30
  br label %9, !dbg !30

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !31
  %11 = phi <4 x i64> [ <i64 1, i64 1, i64 1, i64 1>, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !32
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !32, !tbaa !33
  %14 = mul <4 x i64> %13, %11, !dbg !35
  %15 = add nuw i64 %10, 4, !dbg !31
  %16 = icmp eq i64 %15, %8, !dbg !31
  br i1 %16, label %17, label %9, !dbg !31, !llvm.loop !36

17:                                               ; preds = %9
  %18 = tail call i64 @llvm.vector.reduce.mul.v4i64(<4 x i64> %14), !dbg !30
  %19 = icmp eq i64 %8, %5, !dbg !30
  br i1 %19, label %23, label %20, !dbg !30

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi i64 [ 1, %4 ], [ %18, %17 ]
  br label %25, !dbg !30

23:                                               ; preds = %25, %17, %2
  %24 = phi i64 [ 1, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !38
  ret i64 %24, !dbg !39

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i64, ptr %0, i64 %26, !dbg !32
  %29 = load i64, ptr %28, align 8, !dbg !32, !tbaa !33
  %30 = mul nsw i64 %29, %27, !dbg !35
  %31 = add nuw nsw i64 %26, 1, !dbg !31
  %32 = icmp eq i64 %31, %5, !dbg !29
  br i1 %32, label %23, label %25, !dbg !30, !llvm.loop !40
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z11n03_and_u32PKji(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !41 {
  %3 = icmp sgt i32 %1, 0, !dbg !42
  br i1 %3, label %4, label %23, !dbg !43

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !42
  %6 = icmp ult i32 %1, 8, !dbg !43
  br i1 %6, label %20, label %7, !dbg !43

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640, !dbg !43
  br label %9, !dbg !43

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !44
  %11 = phi <8 x i32> [ <i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1>, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds i32, ptr %0, i64 %10, !dbg !45
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !45, !tbaa !15
  %14 = and <8 x i32> %13, %11, !dbg !46
  %15 = add nuw i64 %10, 8, !dbg !44
  %16 = icmp eq i64 %15, %8, !dbg !44
  br i1 %16, label %17, label %9, !dbg !44, !llvm.loop !47

17:                                               ; preds = %9
  %18 = tail call i32 @llvm.vector.reduce.and.v8i32(<8 x i32> %14), !dbg !43
  %19 = icmp eq i64 %8, %5, !dbg !43
  br i1 %19, label %23, label %20, !dbg !43

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi i32 [ -1, %4 ], [ %18, %17 ]
  br label %25, !dbg !43

23:                                               ; preds = %25, %17, %2
  %24 = phi i32 [ -1, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !49
  ret i32 %24, !dbg !50

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi i32 [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i32, ptr %0, i64 %26, !dbg !45
  %29 = load i32, ptr %28, align 4, !dbg !45, !tbaa !15
  %30 = and i32 %29, %27, !dbg !46
  %31 = add nuw nsw i64 %26, 1, !dbg !44
  %32 = icmp eq i64 %31, %5, !dbg !42
  br i1 %32, label %23, label %25, !dbg !43, !llvm.loop !51
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z10n03_or_u64PKmi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !52 {
  %3 = icmp sgt i32 %1, 0, !dbg !53
  br i1 %3, label %4, label %23, !dbg !54

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !53
  %6 = icmp ult i32 %1, 4, !dbg !54
  br i1 %6, label %20, label %7, !dbg !54

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !54
  br label %9, !dbg !54

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !55
  %11 = phi <4 x i64> [ zeroinitializer, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !56
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !56, !tbaa !33
  %14 = or <4 x i64> %13, %11, !dbg !57
  %15 = add nuw i64 %10, 4, !dbg !55
  %16 = icmp eq i64 %15, %8, !dbg !55
  br i1 %16, label %17, label %9, !dbg !55, !llvm.loop !58

17:                                               ; preds = %9
  %18 = tail call i64 @llvm.vector.reduce.or.v4i64(<4 x i64> %14), !dbg !54
  %19 = icmp eq i64 %8, %5, !dbg !54
  br i1 %19, label %23, label %20, !dbg !54

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi i64 [ 0, %4 ], [ %18, %17 ]
  br label %25, !dbg !54

23:                                               ; preds = %25, %17, %2
  %24 = phi i64 [ 0, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !60
  ret i64 %24, !dbg !61

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i64, ptr %0, i64 %26, !dbg !56
  %29 = load i64, ptr %28, align 8, !dbg !56, !tbaa !33
  %30 = or i64 %29, %27, !dbg !57
  %31 = add nuw nsw i64 %26, 1, !dbg !55
  %32 = icmp eq i64 %31, %5, !dbg !53
  br i1 %32, label %23, label %25, !dbg !54, !llvm.loop !62
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i16 @_Z11n03_xor_u16PKti(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !63 {
  %3 = icmp sgt i32 %1, 0, !dbg !64
  br i1 %3, label %4, label %44, !dbg !65

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !64
  %6 = icmp ult i32 %1, 8, !dbg !65
  br i1 %6, label %41, label %7, !dbg !65

7:                                                ; preds = %4
  %8 = icmp ult i32 %1, 16, !dbg !65
  br i1 %8, label %25, label %9, !dbg !65

9:                                                ; preds = %7
  %10 = and i64 %5, 2147483632, !dbg !65
  br label %11, !dbg !65

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %17, %11 ], !dbg !66
  %13 = phi <16 x i16> [ zeroinitializer, %9 ], [ %16, %11 ]
  %14 = getelementptr inbounds i16, ptr %0, i64 %12, !dbg !67
  %15 = load <16 x i16>, ptr %14, align 2, !dbg !67, !tbaa !68
  %16 = xor <16 x i16> %15, %13, !dbg !70
  %17 = add nuw i64 %12, 16, !dbg !66
  %18 = icmp eq i64 %17, %10, !dbg !66
  br i1 %18, label %19, label %11, !dbg !66, !llvm.loop !71

19:                                               ; preds = %11
  %20 = tail call i16 @llvm.vector.reduce.xor.v16i16(<16 x i16> %16), !dbg !65
  %21 = icmp eq i64 %10, %5, !dbg !65
  br i1 %21, label %44, label %22, !dbg !65

22:                                               ; preds = %19
  %23 = and i64 %5, 8, !dbg !65
  %24 = icmp eq i64 %23, 0, !dbg !65
  br i1 %24, label %41, label %25, !dbg !65

25:                                               ; preds = %7, %22
  %26 = phi i16 [ 0, %7 ], [ %20, %22 ]
  %27 = phi i64 [ 0, %7 ], [ %10, %22 ]
  %28 = and i64 %5, 2147483640, !dbg !65
  %29 = insertelement <8 x i16> <i16 poison, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0>, i16 %26, i64 0, !dbg !65
  br label %30, !dbg !65

30:                                               ; preds = %30, %25
  %31 = phi i64 [ %27, %25 ], [ %36, %30 ], !dbg !66
  %32 = phi <8 x i16> [ %29, %25 ], [ %35, %30 ]
  %33 = getelementptr inbounds i16, ptr %0, i64 %31, !dbg !67
  %34 = load <8 x i16>, ptr %33, align 2, !dbg !67, !tbaa !68
  %35 = xor <8 x i16> %34, %32, !dbg !70
  %36 = add nuw i64 %31, 8, !dbg !66
  %37 = icmp eq i64 %36, %28, !dbg !66
  br i1 %37, label %38, label %30, !dbg !66, !llvm.loop !73

38:                                               ; preds = %30
  %39 = tail call i16 @llvm.vector.reduce.xor.v8i16(<8 x i16> %35), !dbg !65
  %40 = icmp eq i64 %28, %5, !dbg !65
  br i1 %40, label %44, label %41, !dbg !65

41:                                               ; preds = %4, %22, %38
  %42 = phi i64 [ 0, %4 ], [ %10, %22 ], [ %28, %38 ]
  %43 = phi i16 [ 0, %4 ], [ %20, %22 ], [ %39, %38 ]
  br label %46, !dbg !65

44:                                               ; preds = %46, %19, %38, %2
  %45 = phi i16 [ 0, %2 ], [ %20, %19 ], [ %39, %38 ], [ %51, %46 ], !dbg !74
  ret i16 %45, !dbg !75

46:                                               ; preds = %41, %46
  %47 = phi i64 [ %52, %46 ], [ %42, %41 ]
  %48 = phi i16 [ %51, %46 ], [ %43, %41 ]
  %49 = getelementptr inbounds i16, ptr %0, i64 %47, !dbg !67
  %50 = load i16, ptr %49, align 2, !dbg !67, !tbaa !68
  %51 = xor i16 %50, %48, !dbg !70
  %52 = add nuw nsw i64 %47, 1, !dbg !66
  %53 = icmp eq i64 %52, %5, !dbg !64
  br i1 %53, label %44, label %46, !dbg !65, !llvm.loop !76
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z11n03_min_i64PKli(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !77 {
  %3 = icmp sgt i32 %1, 0, !dbg !78
  br i1 %3, label %4, label %23, !dbg !79

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !78
  %6 = icmp ult i32 %1, 4, !dbg !79
  br i1 %6, label %20, label %7, !dbg !79

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !79
  br label %9, !dbg !79

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !80
  %11 = phi <4 x i64> [ <i64 9223372036854775807, i64 9223372036854775807, i64 9223372036854775807, i64 9223372036854775807>, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !81
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !82, !tbaa !33
  %14 = tail call <4 x i64> @llvm.smin.v4i64(<4 x i64> %13, <4 x i64> %11), !dbg !91
  %15 = add nuw i64 %10, 4, !dbg !80
  %16 = icmp eq i64 %15, %8, !dbg !80
  br i1 %16, label %17, label %9, !dbg !80, !llvm.loop !92

17:                                               ; preds = %9
  %18 = tail call i64 @llvm.vector.reduce.smin.v4i64(<4 x i64> %14), !dbg !79
  %19 = icmp eq i64 %8, %5, !dbg !79
  br i1 %19, label %23, label %20, !dbg !79

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi i64 [ 9223372036854775807, %4 ], [ %18, %17 ]
  br label %25, !dbg !79

23:                                               ; preds = %25, %17, %2
  %24 = phi i64 [ 9223372036854775807, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !94
  ret i64 %24, !dbg !95

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i64, ptr %0, i64 %26, !dbg !81
  %29 = load i64, ptr %28, align 8, !dbg !82, !tbaa !33
  %30 = tail call i64 @llvm.smin.i64(i64 %29, i64 %27), !dbg !91
  %31 = add nuw nsw i64 %26, 1, !dbg !80
  %32 = icmp eq i64 %31, %5, !dbg !78
  br i1 %32, label %23, label %25, !dbg !79, !llvm.loop !96
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z17n03_max_index_i32PKii(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !97 {
  %3 = icmp sgt i32 %1, 0, !dbg !98
  br i1 %3, label %4, label %30, !dbg !99

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !98
  %6 = and i64 %5, 7, !dbg !99
  %7 = icmp ult i32 %1, 8, !dbg !99
  br i1 %7, label %10, label %8, !dbg !99

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !99
  br label %32, !dbg !99

10:                                               ; preds = %32, %4
  %11 = phi i32 [ undef, %4 ], [ %91, %32 ]
  %12 = phi i64 [ 0, %4 ], [ %92, %32 ]
  %13 = phi i32 [ -1, %4 ], [ %91, %32 ]
  %14 = phi i32 [ -2147483648, %4 ], [ %89, %32 ]
  %15 = icmp eq i64 %6, 0, !dbg !99
  br i1 %15, label %30, label %16, !dbg !99

16:                                               ; preds = %10, %16
  %17 = phi i64 [ %27, %16 ], [ %12, %10 ]
  %18 = phi i32 [ %26, %16 ], [ %13, %10 ]
  %19 = phi i32 [ %24, %16 ], [ %14, %10 ]
  %20 = phi i64 [ %28, %16 ], [ 0, %10 ]
  %21 = getelementptr inbounds i32, ptr %0, i64 %17, !dbg !100
  %22 = load i32, ptr %21, align 4, !dbg !100, !tbaa !15
  %23 = icmp sgt i32 %22, %19, !dbg !101
  %24 = tail call i32 @llvm.smax.i32(i32 %22, i32 %19), !dbg !100
  %25 = trunc i64 %17 to i32, !dbg !100
  %26 = select i1 %23, i32 %25, i32 %18, !dbg !100
  %27 = add nuw nsw i64 %17, 1, !dbg !102
  %28 = add i64 %20, 1, !dbg !99
  %29 = icmp eq i64 %28, %6, !dbg !99
  br i1 %29, label %30, label %16, !dbg !99, !llvm.loop !103

30:                                               ; preds = %10, %16, %2
  %31 = phi i32 [ -1, %2 ], [ %11, %10 ], [ %26, %16 ], !dbg !105
  ret i32 %31, !dbg !106

32:                                               ; preds = %32, %8
  %33 = phi i64 [ 0, %8 ], [ %92, %32 ]
  %34 = phi i32 [ -1, %8 ], [ %91, %32 ]
  %35 = phi i32 [ -2147483648, %8 ], [ %89, %32 ]
  %36 = phi i64 [ 0, %8 ], [ %93, %32 ]
  %37 = getelementptr inbounds i32, ptr %0, i64 %33, !dbg !100
  %38 = load i32, ptr %37, align 4, !dbg !100, !tbaa !15
  %39 = icmp sgt i32 %38, %35, !dbg !101
  %40 = tail call i32 @llvm.smax.i32(i32 %38, i32 %35), !dbg !100
  %41 = trunc i64 %33 to i32, !dbg !100
  %42 = select i1 %39, i32 %41, i32 %34, !dbg !100
  %43 = or disjoint i64 %33, 1, !dbg !102
  %44 = getelementptr inbounds i32, ptr %0, i64 %43, !dbg !100
  %45 = load i32, ptr %44, align 4, !dbg !100, !tbaa !15
  %46 = icmp sgt i32 %45, %40, !dbg !101
  %47 = tail call i32 @llvm.smax.i32(i32 %45, i32 %40), !dbg !100
  %48 = trunc i64 %43 to i32, !dbg !100
  %49 = select i1 %46, i32 %48, i32 %42, !dbg !100
  %50 = or disjoint i64 %33, 2, !dbg !102
  %51 = getelementptr inbounds i32, ptr %0, i64 %50, !dbg !100
  %52 = load i32, ptr %51, align 4, !dbg !100, !tbaa !15
  %53 = icmp sgt i32 %52, %47, !dbg !101
  %54 = tail call i32 @llvm.smax.i32(i32 %52, i32 %47), !dbg !100
  %55 = trunc i64 %50 to i32, !dbg !100
  %56 = select i1 %53, i32 %55, i32 %49, !dbg !100
  %57 = or disjoint i64 %33, 3, !dbg !102
  %58 = getelementptr inbounds i32, ptr %0, i64 %57, !dbg !100
  %59 = load i32, ptr %58, align 4, !dbg !100, !tbaa !15
  %60 = icmp sgt i32 %59, %54, !dbg !101
  %61 = tail call i32 @llvm.smax.i32(i32 %59, i32 %54), !dbg !100
  %62 = trunc i64 %57 to i32, !dbg !100
  %63 = select i1 %60, i32 %62, i32 %56, !dbg !100
  %64 = or disjoint i64 %33, 4, !dbg !102
  %65 = getelementptr inbounds i32, ptr %0, i64 %64, !dbg !100
  %66 = load i32, ptr %65, align 4, !dbg !100, !tbaa !15
  %67 = icmp sgt i32 %66, %61, !dbg !101
  %68 = tail call i32 @llvm.smax.i32(i32 %66, i32 %61), !dbg !100
  %69 = trunc i64 %64 to i32, !dbg !100
  %70 = select i1 %67, i32 %69, i32 %63, !dbg !100
  %71 = or disjoint i64 %33, 5, !dbg !102
  %72 = getelementptr inbounds i32, ptr %0, i64 %71, !dbg !100
  %73 = load i32, ptr %72, align 4, !dbg !100, !tbaa !15
  %74 = icmp sgt i32 %73, %68, !dbg !101
  %75 = tail call i32 @llvm.smax.i32(i32 %73, i32 %68), !dbg !100
  %76 = trunc i64 %71 to i32, !dbg !100
  %77 = select i1 %74, i32 %76, i32 %70, !dbg !100
  %78 = or disjoint i64 %33, 6, !dbg !102
  %79 = getelementptr inbounds i32, ptr %0, i64 %78, !dbg !100
  %80 = load i32, ptr %79, align 4, !dbg !100, !tbaa !15
  %81 = icmp sgt i32 %80, %75, !dbg !101
  %82 = tail call i32 @llvm.smax.i32(i32 %80, i32 %75), !dbg !100
  %83 = trunc i64 %78 to i32, !dbg !100
  %84 = select i1 %81, i32 %83, i32 %77, !dbg !100
  %85 = or disjoint i64 %33, 7, !dbg !102
  %86 = getelementptr inbounds i32, ptr %0, i64 %85, !dbg !100
  %87 = load i32, ptr %86, align 4, !dbg !100, !tbaa !15
  %88 = icmp sgt i32 %87, %82, !dbg !101
  %89 = tail call i32 @llvm.smax.i32(i32 %87, i32 %82), !dbg !100
  %90 = trunc i64 %85 to i32, !dbg !100
  %91 = select i1 %88, i32 %90, i32 %84, !dbg !100
  %92 = add nuw nsw i64 %33, 8, !dbg !102
  %93 = add i64 %36, 8, !dbg !99
  %94 = icmp eq i64 %93, %9, !dbg !99
  br i1 %94, label %10, label %32, !dbg !99, !llvm.loop !107
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n03_multi_reducePKiiPi(ptr nocapture noundef readonly %0, i32 noundef %1, ptr nocapture noundef writeonly %2) local_unnamed_addr #1 !dbg !109 {
  %4 = icmp sgt i32 %1, 0, !dbg !110
  br i1 %4, label %5, label %32, !dbg !111

5:                                                ; preds = %3
  %6 = zext nneg i32 %1 to i64, !dbg !110
  %7 = icmp ult i32 %1, 8, !dbg !111
  br i1 %7, label %27, label %8, !dbg !111

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !111
  br label %10, !dbg !111

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %20, %10 ], !dbg !112
  %12 = phi <8 x i32> [ zeroinitializer, %8 ], [ %17, %10 ]
  %13 = phi <8 x i32> [ <i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648>, %8 ], [ %19, %10 ]
  %14 = phi <8 x i32> [ <i32 2147483647, i32 2147483647, i32 2147483647, i32 2147483647, i32 2147483647, i32 2147483647, i32 2147483647, i32 2147483647>, %8 ], [ %18, %10 ]
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !113
  %16 = load <8 x i32>, ptr %15, align 4, !dbg !113, !tbaa !15
  %17 = add <8 x i32> %16, %12, !dbg !114
  %18 = tail call <8 x i32> @llvm.smin.v8i32(<8 x i32> %16, <8 x i32> %14), !dbg !115
  %19 = tail call <8 x i32> @llvm.smax.v8i32(<8 x i32> %13, <8 x i32> %16), !dbg !116
  %20 = add nuw i64 %11, 8, !dbg !112
  %21 = icmp eq i64 %20, %9, !dbg !112
  br i1 %21, label %22, label %10, !dbg !112, !llvm.loop !117

22:                                               ; preds = %10
  %23 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %17), !dbg !111
  %24 = tail call i32 @llvm.vector.reduce.smax.v8i32(<8 x i32> %19), !dbg !111
  %25 = tail call i32 @llvm.vector.reduce.smin.v8i32(<8 x i32> %18), !dbg !111
  %26 = icmp eq i64 %9, %6, !dbg !111
  br i1 %26, label %32, label %27, !dbg !111

27:                                               ; preds = %5, %22
  %28 = phi i64 [ 0, %5 ], [ %9, %22 ]
  %29 = phi i32 [ 0, %5 ], [ %23, %22 ]
  %30 = phi i32 [ -2147483648, %5 ], [ %24, %22 ]
  %31 = phi i32 [ 2147483647, %5 ], [ %25, %22 ]
  br label %38, !dbg !111

32:                                               ; preds = %38, %22, %3
  %33 = phi i32 [ 2147483647, %3 ], [ %25, %22 ], [ %46, %38 ], !dbg !119
  %34 = phi i32 [ -2147483648, %3 ], [ %24, %22 ], [ %47, %38 ], !dbg !119
  %35 = phi i32 [ 0, %3 ], [ %23, %22 ], [ %45, %38 ], !dbg !119
  store i32 %35, ptr %2, align 4, !dbg !120, !tbaa !15
  %36 = getelementptr inbounds i32, ptr %2, i64 1, !dbg !121
  store i32 %33, ptr %36, align 4, !dbg !122, !tbaa !15
  %37 = getelementptr inbounds i32, ptr %2, i64 2, !dbg !123
  store i32 %34, ptr %37, align 4, !dbg !124, !tbaa !15
  ret void, !dbg !125

38:                                               ; preds = %27, %38
  %39 = phi i64 [ %48, %38 ], [ %28, %27 ]
  %40 = phi i32 [ %45, %38 ], [ %29, %27 ]
  %41 = phi i32 [ %47, %38 ], [ %30, %27 ]
  %42 = phi i32 [ %46, %38 ], [ %31, %27 ]
  %43 = getelementptr inbounds i32, ptr %0, i64 %39, !dbg !113
  %44 = load i32, ptr %43, align 4, !dbg !113, !tbaa !15
  %45 = add nsw i32 %44, %40, !dbg !114
  %46 = tail call i32 @llvm.smin.i32(i32 %44, i32 %42), !dbg !115
  %47 = tail call i32 @llvm.smax.i32(i32 %41, i32 %44), !dbg !116
  %48 = add nuw nsw i64 %39, 1, !dbg !112
  %49 = icmp eq i64 %48, %6, !dbg !110
  br i1 %49, label %32, label %38, !dbg !111, !llvm.loop !126
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.mul.v4i64(<4 x i64>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.and.v8i32(<8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.or.v4i64(<4 x i64>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.xor.v16i16(<16 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.xor.v8i16(<8 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.smin.v4i64(<4 x i64>, <4 x i64>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.smin.v4i64(<4 x i64>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smin.v8i32(<8 x i32>, <8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smax.v8i32(<8 x i32>, <8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.smax.v8i32(<8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.smin.v8i32(<8 x i32>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n03_int_reductions.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n03_sum_i32", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 21, scope: !8)
!12 = !DILocation(line: 8, column: 3, scope: !8)
!13 = !DILocation(line: 8, column: 26, scope: !8)
!14 = !DILocation(line: 8, column: 36, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 8, column: 33, scope: !8)
!20 = distinct !{!20, !12, !21, !22, !23, !24}
!21 = !DILocation(line: 8, column: 39, scope: !8)
!22 = !{!"llvm.loop.mustprogress"}
!23 = !{!"llvm.loop.isvectorized", i32 1}
!24 = !{!"llvm.loop.unroll.runtime.disable"}
!25 = !DILocation(line: 0, scope: !8)
!26 = !DILocation(line: 9, column: 3, scope: !8)
!27 = distinct !{!27, !12, !21, !22, !24, !23}
!28 = distinct !DISubprogram(name: "n03_prod_i64", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 14, column: 21, scope: !28)
!30 = !DILocation(line: 14, column: 3, scope: !28)
!31 = !DILocation(line: 14, column: 26, scope: !28)
!32 = !DILocation(line: 14, column: 36, scope: !28)
!33 = !{!34, !34, i64 0}
!34 = !{!"long", !17, i64 0}
!35 = !DILocation(line: 14, column: 33, scope: !28)
!36 = distinct !{!36, !30, !37, !22, !23, !24}
!37 = !DILocation(line: 14, column: 39, scope: !28)
!38 = !DILocation(line: 0, scope: !28)
!39 = !DILocation(line: 15, column: 3, scope: !28)
!40 = distinct !{!40, !30, !37, !22, !24, !23}
!41 = distinct !DISubprogram(name: "n03_and_u32", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 20, column: 21, scope: !41)
!43 = !DILocation(line: 20, column: 3, scope: !41)
!44 = !DILocation(line: 20, column: 26, scope: !41)
!45 = !DILocation(line: 20, column: 36, scope: !41)
!46 = !DILocation(line: 20, column: 33, scope: !41)
!47 = distinct !{!47, !43, !48, !22, !23, !24}
!48 = !DILocation(line: 20, column: 39, scope: !41)
!49 = !DILocation(line: 0, scope: !41)
!50 = !DILocation(line: 21, column: 3, scope: !41)
!51 = distinct !{!51, !43, !48, !22, !24, !23}
!52 = distinct !DISubprogram(name: "n03_or_u64", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = !DILocation(line: 26, column: 21, scope: !52)
!54 = !DILocation(line: 26, column: 3, scope: !52)
!55 = !DILocation(line: 26, column: 26, scope: !52)
!56 = !DILocation(line: 26, column: 36, scope: !52)
!57 = !DILocation(line: 26, column: 33, scope: !52)
!58 = distinct !{!58, !54, !59, !22, !23, !24}
!59 = !DILocation(line: 26, column: 39, scope: !52)
!60 = !DILocation(line: 0, scope: !52)
!61 = !DILocation(line: 27, column: 3, scope: !52)
!62 = distinct !{!62, !54, !59, !22, !24, !23}
!63 = distinct !DISubprogram(name: "n03_xor_u16", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = !DILocation(line: 32, column: 21, scope: !63)
!65 = !DILocation(line: 32, column: 3, scope: !63)
!66 = !DILocation(line: 32, column: 26, scope: !63)
!67 = !DILocation(line: 32, column: 36, scope: !63)
!68 = !{!69, !69, i64 0}
!69 = !{!"short", !17, i64 0}
!70 = !DILocation(line: 32, column: 33, scope: !63)
!71 = distinct !{!71, !65, !72, !22, !23, !24}
!72 = !DILocation(line: 32, column: 39, scope: !63)
!73 = distinct !{!73, !65, !72, !22, !23, !24}
!74 = !DILocation(line: 0, scope: !63)
!75 = !DILocation(line: 33, column: 3, scope: !63)
!76 = distinct !{!76, !65, !72, !22, !24, !23}
!77 = distinct !DISubprogram(name: "n03_min_i64", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!78 = !DILocation(line: 38, column: 21, scope: !77)
!79 = !DILocation(line: 38, column: 3, scope: !77)
!80 = !DILocation(line: 38, column: 26, scope: !77)
!81 = !DILocation(line: 38, column: 47, scope: !77)
!82 = !DILocation(line: 41, column: 12, scope: !83, inlinedAt: !85)
!83 = distinct !DISubprogram(name: "operator()<long, long>", scope: !84, file: !84, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!85 = distinct !DILocation(line: 30, column: 10, scope: !86, inlinedAt: !88)
!86 = distinct !DISubprogram(name: "min<long, std::__1::__less<void, void> >", scope: !87, file: !87, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/min.h", directory: "")
!88 = distinct !DILocation(line: 36, column: 10, scope: !89, inlinedAt: !90)
!89 = distinct !DISubprogram(name: "min<long>", scope: !87, file: !87, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = distinct !DILocation(line: 38, column: 35, scope: !77)
!91 = !DILocation(line: 38, column: 35, scope: !77)
!92 = distinct !{!92, !79, !93, !22, !23, !24}
!93 = !DILocation(line: 38, column: 51, scope: !77)
!94 = !DILocation(line: 0, scope: !77)
!95 = !DILocation(line: 39, column: 3, scope: !77)
!96 = distinct !{!96, !79, !93, !22, !24, !23}
!97 = distinct !DISubprogram(name: "n03_max_index_i32", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = !DILocation(line: 45, column: 21, scope: !97)
!99 = !DILocation(line: 45, column: 3, scope: !97)
!100 = !DILocation(line: 46, column: 9, scope: !97)
!101 = !DILocation(line: 46, column: 14, scope: !97)
!102 = !DILocation(line: 45, column: 26, scope: !97)
!103 = distinct !{!103, !104}
!104 = !{!"llvm.loop.unroll.disable"}
!105 = !DILocation(line: 0, scope: !97)
!106 = !DILocation(line: 47, column: 3, scope: !97)
!107 = distinct !{!107, !99, !108, !22}
!108 = !DILocation(line: 46, column: 46, scope: !97)
!109 = distinct !DISubprogram(name: "n03_multi_reduce", scope: !1, file: !1, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = !DILocation(line: 52, column: 21, scope: !109)
!111 = !DILocation(line: 52, column: 3, scope: !109)
!112 = !DILocation(line: 52, column: 26, scope: !109)
!113 = !DILocation(line: 53, column: 10, scope: !109)
!114 = !DILocation(line: 53, column: 7, scope: !109)
!115 = !DILocation(line: 54, column: 10, scope: !109)
!116 = !DILocation(line: 55, column: 10, scope: !109)
!117 = distinct !{!117, !111, !118, !22, !23, !24}
!118 = !DILocation(line: 56, column: 3, scope: !109)
!119 = !DILocation(line: 0, scope: !109)
!120 = !DILocation(line: 57, column: 10, scope: !109)
!121 = !DILocation(line: 57, column: 15, scope: !109)
!122 = !DILocation(line: 57, column: 22, scope: !109)
!123 = !DILocation(line: 57, column: 28, scope: !109)
!124 = !DILocation(line: 57, column: 35, scope: !109)
!125 = !DILocation(line: 58, column: 1, scope: !109)
!126 = distinct !{!126, !111, !118, !22, !24, !23}
