; ModuleID = 'n17_histogram.cpp'
source_filename = "n17_histogram.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z11n17_hist_u8RA256_jPKhi(ptr nocapture noundef nonnull align 4 dereferenceable(1024) %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %26, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = and i64 %6, 7, !dbg !12
  %8 = icmp ult i32 %2, 8, !dbg !12
  br i1 %8, label %11, label %9, !dbg !12

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483640, !dbg !12
  br label %27, !dbg !12

11:                                               ; preds = %27, %5
  %12 = phi i64 [ 0, %5 ], [ %85, %27 ]
  %13 = icmp eq i64 %7, 0, !dbg !12
  br i1 %13, label %26, label %14, !dbg !12

14:                                               ; preds = %11, %14
  %15 = phi i64 [ %23, %14 ], [ %12, %11 ]
  %16 = phi i64 [ %24, %14 ], [ 0, %11 ]
  %17 = getelementptr inbounds i8, ptr %1, i64 %15, !dbg !13
  %18 = load i8, ptr %17, align 1, !dbg !13, !tbaa !14
  %19 = zext i8 %18 to i64, !dbg !17
  %20 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %19, !dbg !17
  %21 = load i32, ptr %20, align 4, !dbg !18, !tbaa !19
  %22 = add i32 %21, 1, !dbg !18
  store i32 %22, ptr %20, align 4, !dbg !18, !tbaa !19
  %23 = add nuw nsw i64 %15, 1, !dbg !21
  %24 = add i64 %16, 1, !dbg !12
  %25 = icmp eq i64 %24, %7, !dbg !12
  br i1 %25, label %26, label %14, !dbg !12, !llvm.loop !22

26:                                               ; preds = %11, %14, %3
  ret void, !dbg !24

27:                                               ; preds = %27, %9
  %28 = phi i64 [ 0, %9 ], [ %85, %27 ]
  %29 = phi i64 [ 0, %9 ], [ %86, %27 ]
  %30 = getelementptr inbounds i8, ptr %1, i64 %28, !dbg !13
  %31 = load i8, ptr %30, align 1, !dbg !13, !tbaa !14
  %32 = zext i8 %31 to i64, !dbg !17
  %33 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %32, !dbg !17
  %34 = load i32, ptr %33, align 4, !dbg !18, !tbaa !19
  %35 = add i32 %34, 1, !dbg !18
  store i32 %35, ptr %33, align 4, !dbg !18, !tbaa !19
  %36 = or disjoint i64 %28, 1, !dbg !21
  %37 = getelementptr inbounds i8, ptr %1, i64 %36, !dbg !13
  %38 = load i8, ptr %37, align 1, !dbg !13, !tbaa !14
  %39 = zext i8 %38 to i64, !dbg !17
  %40 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %39, !dbg !17
  %41 = load i32, ptr %40, align 4, !dbg !18, !tbaa !19
  %42 = add i32 %41, 1, !dbg !18
  store i32 %42, ptr %40, align 4, !dbg !18, !tbaa !19
  %43 = or disjoint i64 %28, 2, !dbg !21
  %44 = getelementptr inbounds i8, ptr %1, i64 %43, !dbg !13
  %45 = load i8, ptr %44, align 1, !dbg !13, !tbaa !14
  %46 = zext i8 %45 to i64, !dbg !17
  %47 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %46, !dbg !17
  %48 = load i32, ptr %47, align 4, !dbg !18, !tbaa !19
  %49 = add i32 %48, 1, !dbg !18
  store i32 %49, ptr %47, align 4, !dbg !18, !tbaa !19
  %50 = or disjoint i64 %28, 3, !dbg !21
  %51 = getelementptr inbounds i8, ptr %1, i64 %50, !dbg !13
  %52 = load i8, ptr %51, align 1, !dbg !13, !tbaa !14
  %53 = zext i8 %52 to i64, !dbg !17
  %54 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %53, !dbg !17
  %55 = load i32, ptr %54, align 4, !dbg !18, !tbaa !19
  %56 = add i32 %55, 1, !dbg !18
  store i32 %56, ptr %54, align 4, !dbg !18, !tbaa !19
  %57 = or disjoint i64 %28, 4, !dbg !21
  %58 = getelementptr inbounds i8, ptr %1, i64 %57, !dbg !13
  %59 = load i8, ptr %58, align 1, !dbg !13, !tbaa !14
  %60 = zext i8 %59 to i64, !dbg !17
  %61 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %60, !dbg !17
  %62 = load i32, ptr %61, align 4, !dbg !18, !tbaa !19
  %63 = add i32 %62, 1, !dbg !18
  store i32 %63, ptr %61, align 4, !dbg !18, !tbaa !19
  %64 = or disjoint i64 %28, 5, !dbg !21
  %65 = getelementptr inbounds i8, ptr %1, i64 %64, !dbg !13
  %66 = load i8, ptr %65, align 1, !dbg !13, !tbaa !14
  %67 = zext i8 %66 to i64, !dbg !17
  %68 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %67, !dbg !17
  %69 = load i32, ptr %68, align 4, !dbg !18, !tbaa !19
  %70 = add i32 %69, 1, !dbg !18
  store i32 %70, ptr %68, align 4, !dbg !18, !tbaa !19
  %71 = or disjoint i64 %28, 6, !dbg !21
  %72 = getelementptr inbounds i8, ptr %1, i64 %71, !dbg !13
  %73 = load i8, ptr %72, align 1, !dbg !13, !tbaa !14
  %74 = zext i8 %73 to i64, !dbg !17
  %75 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %74, !dbg !17
  %76 = load i32, ptr %75, align 4, !dbg !18, !tbaa !19
  %77 = add i32 %76, 1, !dbg !18
  store i32 %77, ptr %75, align 4, !dbg !18, !tbaa !19
  %78 = or disjoint i64 %28, 7, !dbg !21
  %79 = getelementptr inbounds i8, ptr %1, i64 %78, !dbg !13
  %80 = load i8, ptr %79, align 1, !dbg !13, !tbaa !14
  %81 = zext i8 %80 to i64, !dbg !17
  %82 = getelementptr inbounds [256 x i32], ptr %0, i64 0, i64 %81, !dbg !17
  %83 = load i32, ptr %82, align 4, !dbg !18, !tbaa !19
  %84 = add i32 %83, 1, !dbg !18
  store i32 %84, ptr %82, align 4, !dbg !18, !tbaa !19
  %85 = add nuw nsw i64 %28, 8, !dbg !21
  %86 = add i64 %29, 8, !dbg !12
  %87 = icmp eq i64 %86, %10, !dbg !12
  br i1 %87, label %11, label %27, !dbg !12, !llvm.loop !25
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z17n17_hist_weightedPfPKiPKfi(ptr noalias nocapture noundef %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !27 {
  %5 = icmp sgt i32 %3, 0, !dbg !28
  br i1 %5, label %6, label %29, !dbg !29

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !28
  %8 = and i64 %7, 3, !dbg !29
  %9 = icmp ult i32 %3, 4, !dbg !29
  br i1 %9, label %12, label %10, !dbg !29

10:                                               ; preds = %6
  %11 = and i64 %7, 2147483644, !dbg !29
  br label %30, !dbg !29

12:                                               ; preds = %30, %6
  %13 = phi i64 [ 0, %6 ], [ %68, %30 ]
  %14 = icmp eq i64 %8, 0, !dbg !29
  br i1 %14, label %29, label %15, !dbg !29

15:                                               ; preds = %12, %15
  %16 = phi i64 [ %26, %15 ], [ %13, %12 ]
  %17 = phi i64 [ %27, %15 ], [ 0, %12 ]
  %18 = getelementptr inbounds float, ptr %2, i64 %16, !dbg !30
  %19 = load float, ptr %18, align 4, !dbg !30, !tbaa !31
  %20 = getelementptr inbounds i32, ptr %1, i64 %16, !dbg !33
  %21 = load i32, ptr %20, align 4, !dbg !33, !tbaa !19
  %22 = sext i32 %21 to i64, !dbg !34
  %23 = getelementptr inbounds float, ptr %0, i64 %22, !dbg !34
  %24 = load float, ptr %23, align 4, !dbg !35, !tbaa !31
  %25 = fadd float %19, %24, !dbg !35
  store float %25, ptr %23, align 4, !dbg !35, !tbaa !31
  %26 = add nuw nsw i64 %16, 1, !dbg !36
  %27 = add i64 %17, 1, !dbg !29
  %28 = icmp eq i64 %27, %8, !dbg !29
  br i1 %28, label %29, label %15, !dbg !29, !llvm.loop !37

29:                                               ; preds = %12, %15, %4
  ret void, !dbg !38

30:                                               ; preds = %30, %10
  %31 = phi i64 [ 0, %10 ], [ %68, %30 ]
  %32 = phi i64 [ 0, %10 ], [ %69, %30 ]
  %33 = getelementptr inbounds float, ptr %2, i64 %31, !dbg !30
  %34 = load float, ptr %33, align 4, !dbg !30, !tbaa !31
  %35 = getelementptr inbounds i32, ptr %1, i64 %31, !dbg !33
  %36 = load i32, ptr %35, align 4, !dbg !33, !tbaa !19
  %37 = sext i32 %36 to i64, !dbg !34
  %38 = getelementptr inbounds float, ptr %0, i64 %37, !dbg !34
  %39 = load float, ptr %38, align 4, !dbg !35, !tbaa !31
  %40 = fadd float %34, %39, !dbg !35
  store float %40, ptr %38, align 4, !dbg !35, !tbaa !31
  %41 = or disjoint i64 %31, 1, !dbg !36
  %42 = getelementptr inbounds float, ptr %2, i64 %41, !dbg !30
  %43 = load float, ptr %42, align 4, !dbg !30, !tbaa !31
  %44 = getelementptr inbounds i32, ptr %1, i64 %41, !dbg !33
  %45 = load i32, ptr %44, align 4, !dbg !33, !tbaa !19
  %46 = sext i32 %45 to i64, !dbg !34
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !34
  %48 = load float, ptr %47, align 4, !dbg !35, !tbaa !31
  %49 = fadd float %43, %48, !dbg !35
  store float %49, ptr %47, align 4, !dbg !35, !tbaa !31
  %50 = or disjoint i64 %31, 2, !dbg !36
  %51 = getelementptr inbounds float, ptr %2, i64 %50, !dbg !30
  %52 = load float, ptr %51, align 4, !dbg !30, !tbaa !31
  %53 = getelementptr inbounds i32, ptr %1, i64 %50, !dbg !33
  %54 = load i32, ptr %53, align 4, !dbg !33, !tbaa !19
  %55 = sext i32 %54 to i64, !dbg !34
  %56 = getelementptr inbounds float, ptr %0, i64 %55, !dbg !34
  %57 = load float, ptr %56, align 4, !dbg !35, !tbaa !31
  %58 = fadd float %52, %57, !dbg !35
  store float %58, ptr %56, align 4, !dbg !35, !tbaa !31
  %59 = or disjoint i64 %31, 3, !dbg !36
  %60 = getelementptr inbounds float, ptr %2, i64 %59, !dbg !30
  %61 = load float, ptr %60, align 4, !dbg !30, !tbaa !31
  %62 = getelementptr inbounds i32, ptr %1, i64 %59, !dbg !33
  %63 = load i32, ptr %62, align 4, !dbg !33, !tbaa !19
  %64 = sext i32 %63 to i64, !dbg !34
  %65 = getelementptr inbounds float, ptr %0, i64 %64, !dbg !34
  %66 = load float, ptr %65, align 4, !dbg !35, !tbaa !31
  %67 = fadd float %61, %66, !dbg !35
  store float %67, ptr %65, align 4, !dbg !35, !tbaa !31
  %68 = add nuw nsw i64 %31, 4, !dbg !36
  %69 = add nuw i64 %32, 4, !dbg !29
  %70 = icmp eq i64 %69, %11, !dbg !29
  br i1 %70, label %12, label %30, !dbg !29, !llvm.loop !39
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n17_hist_binnedPiPKfffii(ptr noalias nocapture noundef %0, ptr noalias nocapture noundef readonly %1, float noundef %2, float noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !41 {
  %7 = icmp sgt i32 %5, 0, !dbg !42
  br i1 %7, label %8, label %31, !dbg !43

8:                                                ; preds = %6
  %9 = zext nneg i32 %5 to i64, !dbg !42
  %10 = and i64 %9, 1, !dbg !43
  %11 = icmp eq i32 %5, 1, !dbg !43
  br i1 %11, label %14, label %12, !dbg !43

12:                                               ; preds = %8
  %13 = and i64 %9, 2147483646, !dbg !43
  br label %32, !dbg !43

14:                                               ; preds = %63, %8
  %15 = phi i64 [ 0, %8 ], [ %64, %63 ]
  %16 = icmp eq i64 %10, 0, !dbg !44
  br i1 %16, label %31, label %17, !dbg !44

17:                                               ; preds = %14
  %18 = getelementptr inbounds float, ptr %1, i64 %15, !dbg !45
  %19 = load float, ptr %18, align 4, !dbg !45, !tbaa !31
  %20 = fsub float %19, %2, !dbg !46
  %21 = fmul float %20, %3, !dbg !47
  %22 = fptosi float %21 to i32, !dbg !48
  %23 = icmp sgt i32 %22, -1, !dbg !49
  %24 = icmp slt i32 %22, %4
  %25 = and i1 %23, %24, !dbg !44
  br i1 %25, label %26, label %31, !dbg !44

26:                                               ; preds = %17
  %27 = zext nneg i32 %22 to i64
  %28 = getelementptr inbounds i32, ptr %0, i64 %27, !dbg !50
  %29 = load i32, ptr %28, align 4, !dbg !51, !tbaa !19
  %30 = add nsw i32 %29, 1, !dbg !51
  store i32 %30, ptr %28, align 4, !dbg !51, !tbaa !19
  br label %31, !dbg !50

31:                                               ; preds = %14, %26, %17, %6
  ret void, !dbg !52

32:                                               ; preds = %63, %12
  %33 = phi i64 [ 0, %12 ], [ %64, %63 ]
  %34 = phi i64 [ 0, %12 ], [ %65, %63 ]
  %35 = getelementptr inbounds float, ptr %1, i64 %33, !dbg !45
  %36 = load float, ptr %35, align 4, !dbg !45, !tbaa !31
  %37 = fsub float %36, %2, !dbg !46
  %38 = fmul float %37, %3, !dbg !47
  %39 = fptosi float %38 to i32, !dbg !48
  %40 = icmp sgt i32 %39, -1, !dbg !49
  %41 = icmp slt i32 %39, %4
  %42 = and i1 %40, %41, !dbg !44
  br i1 %42, label %43, label %48, !dbg !44

43:                                               ; preds = %32
  %44 = zext nneg i32 %39 to i64
  %45 = getelementptr inbounds i32, ptr %0, i64 %44, !dbg !50
  %46 = load i32, ptr %45, align 4, !dbg !51, !tbaa !19
  %47 = add nsw i32 %46, 1, !dbg !51
  store i32 %47, ptr %45, align 4, !dbg !51, !tbaa !19
  br label %48, !dbg !50

48:                                               ; preds = %43, %32
  %49 = or disjoint i64 %33, 1, !dbg !53
  %50 = getelementptr inbounds float, ptr %1, i64 %49, !dbg !45
  %51 = load float, ptr %50, align 4, !dbg !45, !tbaa !31
  %52 = fsub float %51, %2, !dbg !46
  %53 = fmul float %52, %3, !dbg !47
  %54 = fptosi float %53 to i32, !dbg !48
  %55 = icmp sgt i32 %54, -1, !dbg !49
  %56 = icmp slt i32 %54, %4
  %57 = and i1 %55, %56, !dbg !44
  br i1 %57, label %58, label %63, !dbg !44

58:                                               ; preds = %48
  %59 = zext nneg i32 %54 to i64
  %60 = getelementptr inbounds i32, ptr %0, i64 %59, !dbg !50
  %61 = load i32, ptr %60, align 4, !dbg !51, !tbaa !19
  %62 = add nsw i32 %61, 1, !dbg !51
  store i32 %62, ptr %60, align 4, !dbg !51, !tbaa !19
  br label %63, !dbg !50

63:                                               ; preds = %58, %48
  %64 = add nuw nsw i64 %33, 2, !dbg !53
  %65 = add i64 %34, 2, !dbg !43
  %66 = icmp eq i64 %65, %13, !dbg !43
  br i1 %66, label %14, label %32, !dbg !43, !llvm.loop !54
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z19n17_hist_privatizedRA16_jPKhi(ptr nocapture noundef nonnull align 4 dereferenceable(64) %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !56 {
  %4 = icmp sgt i32 %2, 0
  br i1 %4, label %5, label %582, !dbg !57

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !58
  %7 = icmp ult i32 %2, 8, !dbg !57
  br i1 %7, label %24, label %8, !dbg !57

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !57
  br label %10, !dbg !57

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %19, %10 ], !dbg !59
  %12 = phi <8 x i32> [ zeroinitializer, %8 ], [ %18, %10 ]
  %13 = getelementptr inbounds i8, ptr %1, i64 %11, !dbg !60
  %14 = load <8 x i8>, ptr %13, align 1, !dbg !60, !tbaa !14
  %15 = and <8 x i8> %14, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %16 = icmp eq <8 x i8> %15, zeroinitializer, !dbg !62
  %17 = zext <8 x i1> %16 to <8 x i32>, !dbg !63
  %18 = add <8 x i32> %12, %17, !dbg !64
  %19 = add nuw i64 %11, 8, !dbg !59
  %20 = icmp eq i64 %19, %9, !dbg !59
  br i1 %20, label %21, label %10, !dbg !59, !llvm.loop !65

21:                                               ; preds = %10
  %22 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %18), !dbg !57
  %23 = icmp eq i64 %9, %6, !dbg !57
  br i1 %23, label %38, label %24, !dbg !57

24:                                               ; preds = %5, %21
  %25 = phi i64 [ 0, %5 ], [ %9, %21 ]
  %26 = phi i32 [ 0, %5 ], [ %22, %21 ]
  br label %27, !dbg !57

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %36, %27 ], [ %25, %24 ]
  %29 = phi i32 [ %35, %27 ], [ %26, %24 ]
  %30 = getelementptr inbounds i8, ptr %1, i64 %28, !dbg !60
  %31 = load i8, ptr %30, align 1, !dbg !60, !tbaa !14
  %32 = and i8 %31, 15, !dbg !61
  %33 = icmp eq i8 %32, 0, !dbg !62
  %34 = zext i1 %33 to i32, !dbg !63
  %35 = add i32 %29, %34, !dbg !64
  %36 = add nuw nsw i64 %28, 1, !dbg !59
  %37 = icmp eq i64 %36, %6, !dbg !58
  br i1 %37, label %38, label %27, !dbg !57, !llvm.loop !69

38:                                               ; preds = %27, %21
  %39 = phi i32 [ %22, %21 ], [ %35, %27 ], !dbg !64
  %40 = load i32, ptr %0, align 4, !dbg !70, !tbaa !19
  %41 = add i32 %40, %39, !dbg !70
  store i32 %41, ptr %0, align 4, !dbg !70, !tbaa !19
  %42 = icmp ult i32 %2, 8, !dbg !57
  br i1 %42, label %59, label %43, !dbg !57

43:                                               ; preds = %38
  %44 = and i64 %6, 2147483640, !dbg !57
  br label %45, !dbg !57

45:                                               ; preds = %45, %43
  %46 = phi i64 [ 0, %43 ], [ %54, %45 ], !dbg !59
  %47 = phi <8 x i32> [ zeroinitializer, %43 ], [ %53, %45 ]
  %48 = getelementptr inbounds i8, ptr %1, i64 %46, !dbg !60
  %49 = load <8 x i8>, ptr %48, align 1, !dbg !60, !tbaa !14
  %50 = and <8 x i8> %49, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %51 = icmp eq <8 x i8> %50, <i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1>, !dbg !62
  %52 = zext <8 x i1> %51 to <8 x i32>, !dbg !63
  %53 = add <8 x i32> %47, %52, !dbg !64
  %54 = add nuw i64 %46, 8, !dbg !59
  %55 = icmp eq i64 %54, %44, !dbg !59
  br i1 %55, label %56, label %45, !dbg !59, !llvm.loop !71

56:                                               ; preds = %45
  %57 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %53), !dbg !57
  %58 = icmp eq i64 %44, %6, !dbg !57
  br i1 %58, label %73, label %59, !dbg !57

59:                                               ; preds = %38, %56
  %60 = phi i64 [ 0, %38 ], [ %44, %56 ]
  %61 = phi i32 [ 0, %38 ], [ %57, %56 ]
  br label %62, !dbg !57

62:                                               ; preds = %59, %62
  %63 = phi i64 [ %71, %62 ], [ %60, %59 ]
  %64 = phi i32 [ %70, %62 ], [ %61, %59 ]
  %65 = getelementptr inbounds i8, ptr %1, i64 %63, !dbg !60
  %66 = load i8, ptr %65, align 1, !dbg !60, !tbaa !14
  %67 = and i8 %66, 15, !dbg !61
  %68 = icmp eq i8 %67, 1, !dbg !62
  %69 = zext i1 %68 to i32, !dbg !63
  %70 = add i32 %64, %69, !dbg !64
  %71 = add nuw nsw i64 %63, 1, !dbg !59
  %72 = icmp eq i64 %71, %6, !dbg !58
  br i1 %72, label %73, label %62, !dbg !57, !llvm.loop !72

73:                                               ; preds = %62, %56
  %74 = phi i32 [ %57, %56 ], [ %70, %62 ], !dbg !64
  %75 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 1, !dbg !73
  %76 = load i32, ptr %75, align 4, !dbg !70, !tbaa !19
  %77 = add i32 %76, %74, !dbg !70
  store i32 %77, ptr %75, align 4, !dbg !70, !tbaa !19
  %78 = icmp ult i32 %2, 8, !dbg !57
  br i1 %78, label %95, label %79, !dbg !57

79:                                               ; preds = %73
  %80 = and i64 %6, 2147483640, !dbg !57
  br label %81, !dbg !57

81:                                               ; preds = %81, %79
  %82 = phi i64 [ 0, %79 ], [ %90, %81 ], !dbg !59
  %83 = phi <8 x i32> [ zeroinitializer, %79 ], [ %89, %81 ]
  %84 = getelementptr inbounds i8, ptr %1, i64 %82, !dbg !60
  %85 = load <8 x i8>, ptr %84, align 1, !dbg !60, !tbaa !14
  %86 = and <8 x i8> %85, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %87 = icmp eq <8 x i8> %86, <i8 2, i8 2, i8 2, i8 2, i8 2, i8 2, i8 2, i8 2>, !dbg !62
  %88 = zext <8 x i1> %87 to <8 x i32>, !dbg !63
  %89 = add <8 x i32> %83, %88, !dbg !64
  %90 = add nuw i64 %82, 8, !dbg !59
  %91 = icmp eq i64 %90, %80, !dbg !59
  br i1 %91, label %92, label %81, !dbg !59, !llvm.loop !74

92:                                               ; preds = %81
  %93 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %89), !dbg !57
  %94 = icmp eq i64 %80, %6, !dbg !57
  br i1 %94, label %109, label %95, !dbg !57

95:                                               ; preds = %73, %92
  %96 = phi i64 [ 0, %73 ], [ %80, %92 ]
  %97 = phi i32 [ 0, %73 ], [ %93, %92 ]
  br label %98, !dbg !57

98:                                               ; preds = %95, %98
  %99 = phi i64 [ %107, %98 ], [ %96, %95 ]
  %100 = phi i32 [ %106, %98 ], [ %97, %95 ]
  %101 = getelementptr inbounds i8, ptr %1, i64 %99, !dbg !60
  %102 = load i8, ptr %101, align 1, !dbg !60, !tbaa !14
  %103 = and i8 %102, 15, !dbg !61
  %104 = icmp eq i8 %103, 2, !dbg !62
  %105 = zext i1 %104 to i32, !dbg !63
  %106 = add i32 %100, %105, !dbg !64
  %107 = add nuw nsw i64 %99, 1, !dbg !59
  %108 = icmp eq i64 %107, %6, !dbg !58
  br i1 %108, label %109, label %98, !dbg !57, !llvm.loop !75

109:                                              ; preds = %98, %92
  %110 = phi i32 [ %93, %92 ], [ %106, %98 ], !dbg !64
  %111 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 2, !dbg !73
  %112 = load i32, ptr %111, align 4, !dbg !70, !tbaa !19
  %113 = add i32 %112, %110, !dbg !70
  store i32 %113, ptr %111, align 4, !dbg !70, !tbaa !19
  %114 = icmp ult i32 %2, 8, !dbg !57
  br i1 %114, label %131, label %115, !dbg !57

115:                                              ; preds = %109
  %116 = and i64 %6, 2147483640, !dbg !57
  br label %117, !dbg !57

117:                                              ; preds = %117, %115
  %118 = phi i64 [ 0, %115 ], [ %126, %117 ], !dbg !59
  %119 = phi <8 x i32> [ zeroinitializer, %115 ], [ %125, %117 ]
  %120 = getelementptr inbounds i8, ptr %1, i64 %118, !dbg !60
  %121 = load <8 x i8>, ptr %120, align 1, !dbg !60, !tbaa !14
  %122 = and <8 x i8> %121, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %123 = icmp eq <8 x i8> %122, <i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3>, !dbg !62
  %124 = zext <8 x i1> %123 to <8 x i32>, !dbg !63
  %125 = add <8 x i32> %119, %124, !dbg !64
  %126 = add nuw i64 %118, 8, !dbg !59
  %127 = icmp eq i64 %126, %116, !dbg !59
  br i1 %127, label %128, label %117, !dbg !59, !llvm.loop !76

128:                                              ; preds = %117
  %129 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %125), !dbg !57
  %130 = icmp eq i64 %116, %6, !dbg !57
  br i1 %130, label %145, label %131, !dbg !57

131:                                              ; preds = %109, %128
  %132 = phi i64 [ 0, %109 ], [ %116, %128 ]
  %133 = phi i32 [ 0, %109 ], [ %129, %128 ]
  br label %134, !dbg !57

134:                                              ; preds = %131, %134
  %135 = phi i64 [ %143, %134 ], [ %132, %131 ]
  %136 = phi i32 [ %142, %134 ], [ %133, %131 ]
  %137 = getelementptr inbounds i8, ptr %1, i64 %135, !dbg !60
  %138 = load i8, ptr %137, align 1, !dbg !60, !tbaa !14
  %139 = and i8 %138, 15, !dbg !61
  %140 = icmp eq i8 %139, 3, !dbg !62
  %141 = zext i1 %140 to i32, !dbg !63
  %142 = add i32 %136, %141, !dbg !64
  %143 = add nuw nsw i64 %135, 1, !dbg !59
  %144 = icmp eq i64 %143, %6, !dbg !58
  br i1 %144, label %145, label %134, !dbg !57, !llvm.loop !77

145:                                              ; preds = %134, %128
  %146 = phi i32 [ %129, %128 ], [ %142, %134 ], !dbg !64
  %147 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 3, !dbg !73
  %148 = load i32, ptr %147, align 4, !dbg !70, !tbaa !19
  %149 = add i32 %148, %146, !dbg !70
  store i32 %149, ptr %147, align 4, !dbg !70, !tbaa !19
  %150 = icmp ult i32 %2, 8, !dbg !57
  br i1 %150, label %167, label %151, !dbg !57

151:                                              ; preds = %145
  %152 = and i64 %6, 2147483640, !dbg !57
  br label %153, !dbg !57

153:                                              ; preds = %153, %151
  %154 = phi i64 [ 0, %151 ], [ %162, %153 ], !dbg !59
  %155 = phi <8 x i32> [ zeroinitializer, %151 ], [ %161, %153 ]
  %156 = getelementptr inbounds i8, ptr %1, i64 %154, !dbg !60
  %157 = load <8 x i8>, ptr %156, align 1, !dbg !60, !tbaa !14
  %158 = and <8 x i8> %157, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %159 = icmp eq <8 x i8> %158, <i8 4, i8 4, i8 4, i8 4, i8 4, i8 4, i8 4, i8 4>, !dbg !62
  %160 = zext <8 x i1> %159 to <8 x i32>, !dbg !63
  %161 = add <8 x i32> %155, %160, !dbg !64
  %162 = add nuw i64 %154, 8, !dbg !59
  %163 = icmp eq i64 %162, %152, !dbg !59
  br i1 %163, label %164, label %153, !dbg !59, !llvm.loop !78

164:                                              ; preds = %153
  %165 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %161), !dbg !57
  %166 = icmp eq i64 %152, %6, !dbg !57
  br i1 %166, label %181, label %167, !dbg !57

167:                                              ; preds = %145, %164
  %168 = phi i64 [ 0, %145 ], [ %152, %164 ]
  %169 = phi i32 [ 0, %145 ], [ %165, %164 ]
  br label %170, !dbg !57

170:                                              ; preds = %167, %170
  %171 = phi i64 [ %179, %170 ], [ %168, %167 ]
  %172 = phi i32 [ %178, %170 ], [ %169, %167 ]
  %173 = getelementptr inbounds i8, ptr %1, i64 %171, !dbg !60
  %174 = load i8, ptr %173, align 1, !dbg !60, !tbaa !14
  %175 = and i8 %174, 15, !dbg !61
  %176 = icmp eq i8 %175, 4, !dbg !62
  %177 = zext i1 %176 to i32, !dbg !63
  %178 = add i32 %172, %177, !dbg !64
  %179 = add nuw nsw i64 %171, 1, !dbg !59
  %180 = icmp eq i64 %179, %6, !dbg !58
  br i1 %180, label %181, label %170, !dbg !57, !llvm.loop !79

181:                                              ; preds = %170, %164
  %182 = phi i32 [ %165, %164 ], [ %178, %170 ], !dbg !64
  %183 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 4, !dbg !73
  %184 = load i32, ptr %183, align 4, !dbg !70, !tbaa !19
  %185 = add i32 %184, %182, !dbg !70
  store i32 %185, ptr %183, align 4, !dbg !70, !tbaa !19
  %186 = icmp ult i32 %2, 8, !dbg !57
  br i1 %186, label %203, label %187, !dbg !57

187:                                              ; preds = %181
  %188 = and i64 %6, 2147483640, !dbg !57
  br label %189, !dbg !57

189:                                              ; preds = %189, %187
  %190 = phi i64 [ 0, %187 ], [ %198, %189 ], !dbg !59
  %191 = phi <8 x i32> [ zeroinitializer, %187 ], [ %197, %189 ]
  %192 = getelementptr inbounds i8, ptr %1, i64 %190, !dbg !60
  %193 = load <8 x i8>, ptr %192, align 1, !dbg !60, !tbaa !14
  %194 = and <8 x i8> %193, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %195 = icmp eq <8 x i8> %194, <i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5>, !dbg !62
  %196 = zext <8 x i1> %195 to <8 x i32>, !dbg !63
  %197 = add <8 x i32> %191, %196, !dbg !64
  %198 = add nuw i64 %190, 8, !dbg !59
  %199 = icmp eq i64 %198, %188, !dbg !59
  br i1 %199, label %200, label %189, !dbg !59, !llvm.loop !80

200:                                              ; preds = %189
  %201 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %197), !dbg !57
  %202 = icmp eq i64 %188, %6, !dbg !57
  br i1 %202, label %217, label %203, !dbg !57

203:                                              ; preds = %181, %200
  %204 = phi i64 [ 0, %181 ], [ %188, %200 ]
  %205 = phi i32 [ 0, %181 ], [ %201, %200 ]
  br label %206, !dbg !57

206:                                              ; preds = %203, %206
  %207 = phi i64 [ %215, %206 ], [ %204, %203 ]
  %208 = phi i32 [ %214, %206 ], [ %205, %203 ]
  %209 = getelementptr inbounds i8, ptr %1, i64 %207, !dbg !60
  %210 = load i8, ptr %209, align 1, !dbg !60, !tbaa !14
  %211 = and i8 %210, 15, !dbg !61
  %212 = icmp eq i8 %211, 5, !dbg !62
  %213 = zext i1 %212 to i32, !dbg !63
  %214 = add i32 %208, %213, !dbg !64
  %215 = add nuw nsw i64 %207, 1, !dbg !59
  %216 = icmp eq i64 %215, %6, !dbg !58
  br i1 %216, label %217, label %206, !dbg !57, !llvm.loop !81

217:                                              ; preds = %206, %200
  %218 = phi i32 [ %201, %200 ], [ %214, %206 ], !dbg !64
  %219 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 5, !dbg !73
  %220 = load i32, ptr %219, align 4, !dbg !70, !tbaa !19
  %221 = add i32 %220, %218, !dbg !70
  store i32 %221, ptr %219, align 4, !dbg !70, !tbaa !19
  %222 = icmp ult i32 %2, 8, !dbg !57
  br i1 %222, label %239, label %223, !dbg !57

223:                                              ; preds = %217
  %224 = and i64 %6, 2147483640, !dbg !57
  br label %225, !dbg !57

225:                                              ; preds = %225, %223
  %226 = phi i64 [ 0, %223 ], [ %234, %225 ], !dbg !59
  %227 = phi <8 x i32> [ zeroinitializer, %223 ], [ %233, %225 ]
  %228 = getelementptr inbounds i8, ptr %1, i64 %226, !dbg !60
  %229 = load <8 x i8>, ptr %228, align 1, !dbg !60, !tbaa !14
  %230 = and <8 x i8> %229, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %231 = icmp eq <8 x i8> %230, <i8 6, i8 6, i8 6, i8 6, i8 6, i8 6, i8 6, i8 6>, !dbg !62
  %232 = zext <8 x i1> %231 to <8 x i32>, !dbg !63
  %233 = add <8 x i32> %227, %232, !dbg !64
  %234 = add nuw i64 %226, 8, !dbg !59
  %235 = icmp eq i64 %234, %224, !dbg !59
  br i1 %235, label %236, label %225, !dbg !59, !llvm.loop !82

236:                                              ; preds = %225
  %237 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %233), !dbg !57
  %238 = icmp eq i64 %224, %6, !dbg !57
  br i1 %238, label %253, label %239, !dbg !57

239:                                              ; preds = %217, %236
  %240 = phi i64 [ 0, %217 ], [ %224, %236 ]
  %241 = phi i32 [ 0, %217 ], [ %237, %236 ]
  br label %242, !dbg !57

242:                                              ; preds = %239, %242
  %243 = phi i64 [ %251, %242 ], [ %240, %239 ]
  %244 = phi i32 [ %250, %242 ], [ %241, %239 ]
  %245 = getelementptr inbounds i8, ptr %1, i64 %243, !dbg !60
  %246 = load i8, ptr %245, align 1, !dbg !60, !tbaa !14
  %247 = and i8 %246, 15, !dbg !61
  %248 = icmp eq i8 %247, 6, !dbg !62
  %249 = zext i1 %248 to i32, !dbg !63
  %250 = add i32 %244, %249, !dbg !64
  %251 = add nuw nsw i64 %243, 1, !dbg !59
  %252 = icmp eq i64 %251, %6, !dbg !58
  br i1 %252, label %253, label %242, !dbg !57, !llvm.loop !83

253:                                              ; preds = %242, %236
  %254 = phi i32 [ %237, %236 ], [ %250, %242 ], !dbg !64
  %255 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 6, !dbg !73
  %256 = load i32, ptr %255, align 4, !dbg !70, !tbaa !19
  %257 = add i32 %256, %254, !dbg !70
  store i32 %257, ptr %255, align 4, !dbg !70, !tbaa !19
  %258 = icmp ult i32 %2, 8, !dbg !57
  br i1 %258, label %275, label %259, !dbg !57

259:                                              ; preds = %253
  %260 = and i64 %6, 2147483640, !dbg !57
  br label %261, !dbg !57

261:                                              ; preds = %261, %259
  %262 = phi i64 [ 0, %259 ], [ %270, %261 ], !dbg !59
  %263 = phi <8 x i32> [ zeroinitializer, %259 ], [ %269, %261 ]
  %264 = getelementptr inbounds i8, ptr %1, i64 %262, !dbg !60
  %265 = load <8 x i8>, ptr %264, align 1, !dbg !60, !tbaa !14
  %266 = and <8 x i8> %265, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %267 = icmp eq <8 x i8> %266, <i8 7, i8 7, i8 7, i8 7, i8 7, i8 7, i8 7, i8 7>, !dbg !62
  %268 = zext <8 x i1> %267 to <8 x i32>, !dbg !63
  %269 = add <8 x i32> %263, %268, !dbg !64
  %270 = add nuw i64 %262, 8, !dbg !59
  %271 = icmp eq i64 %270, %260, !dbg !59
  br i1 %271, label %272, label %261, !dbg !59, !llvm.loop !84

272:                                              ; preds = %261
  %273 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %269), !dbg !57
  %274 = icmp eq i64 %260, %6, !dbg !57
  br i1 %274, label %289, label %275, !dbg !57

275:                                              ; preds = %253, %272
  %276 = phi i64 [ 0, %253 ], [ %260, %272 ]
  %277 = phi i32 [ 0, %253 ], [ %273, %272 ]
  br label %278, !dbg !57

278:                                              ; preds = %275, %278
  %279 = phi i64 [ %287, %278 ], [ %276, %275 ]
  %280 = phi i32 [ %286, %278 ], [ %277, %275 ]
  %281 = getelementptr inbounds i8, ptr %1, i64 %279, !dbg !60
  %282 = load i8, ptr %281, align 1, !dbg !60, !tbaa !14
  %283 = and i8 %282, 15, !dbg !61
  %284 = icmp eq i8 %283, 7, !dbg !62
  %285 = zext i1 %284 to i32, !dbg !63
  %286 = add i32 %280, %285, !dbg !64
  %287 = add nuw nsw i64 %279, 1, !dbg !59
  %288 = icmp eq i64 %287, %6, !dbg !58
  br i1 %288, label %289, label %278, !dbg !57, !llvm.loop !85

289:                                              ; preds = %278, %272
  %290 = phi i32 [ %273, %272 ], [ %286, %278 ], !dbg !64
  %291 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 7, !dbg !73
  %292 = load i32, ptr %291, align 4, !dbg !70, !tbaa !19
  %293 = add i32 %292, %290, !dbg !70
  store i32 %293, ptr %291, align 4, !dbg !70, !tbaa !19
  %294 = icmp ult i32 %2, 8, !dbg !57
  br i1 %294, label %311, label %295, !dbg !57

295:                                              ; preds = %289
  %296 = and i64 %6, 2147483640, !dbg !57
  br label %297, !dbg !57

297:                                              ; preds = %297, %295
  %298 = phi i64 [ 0, %295 ], [ %306, %297 ], !dbg !59
  %299 = phi <8 x i32> [ zeroinitializer, %295 ], [ %305, %297 ]
  %300 = getelementptr inbounds i8, ptr %1, i64 %298, !dbg !60
  %301 = load <8 x i8>, ptr %300, align 1, !dbg !60, !tbaa !14
  %302 = and <8 x i8> %301, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %303 = icmp eq <8 x i8> %302, <i8 8, i8 8, i8 8, i8 8, i8 8, i8 8, i8 8, i8 8>, !dbg !62
  %304 = zext <8 x i1> %303 to <8 x i32>, !dbg !63
  %305 = add <8 x i32> %299, %304, !dbg !64
  %306 = add nuw i64 %298, 8, !dbg !59
  %307 = icmp eq i64 %306, %296, !dbg !59
  br i1 %307, label %308, label %297, !dbg !59, !llvm.loop !86

308:                                              ; preds = %297
  %309 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %305), !dbg !57
  %310 = icmp eq i64 %296, %6, !dbg !57
  br i1 %310, label %325, label %311, !dbg !57

311:                                              ; preds = %289, %308
  %312 = phi i64 [ 0, %289 ], [ %296, %308 ]
  %313 = phi i32 [ 0, %289 ], [ %309, %308 ]
  br label %314, !dbg !57

314:                                              ; preds = %311, %314
  %315 = phi i64 [ %323, %314 ], [ %312, %311 ]
  %316 = phi i32 [ %322, %314 ], [ %313, %311 ]
  %317 = getelementptr inbounds i8, ptr %1, i64 %315, !dbg !60
  %318 = load i8, ptr %317, align 1, !dbg !60, !tbaa !14
  %319 = and i8 %318, 15, !dbg !61
  %320 = icmp eq i8 %319, 8, !dbg !62
  %321 = zext i1 %320 to i32, !dbg !63
  %322 = add i32 %316, %321, !dbg !64
  %323 = add nuw nsw i64 %315, 1, !dbg !59
  %324 = icmp eq i64 %323, %6, !dbg !58
  br i1 %324, label %325, label %314, !dbg !57, !llvm.loop !87

325:                                              ; preds = %314, %308
  %326 = phi i32 [ %309, %308 ], [ %322, %314 ], !dbg !64
  %327 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 8, !dbg !73
  %328 = load i32, ptr %327, align 4, !dbg !70, !tbaa !19
  %329 = add i32 %328, %326, !dbg !70
  store i32 %329, ptr %327, align 4, !dbg !70, !tbaa !19
  %330 = icmp ult i32 %2, 8, !dbg !57
  br i1 %330, label %347, label %331, !dbg !57

331:                                              ; preds = %325
  %332 = and i64 %6, 2147483640, !dbg !57
  br label %333, !dbg !57

333:                                              ; preds = %333, %331
  %334 = phi i64 [ 0, %331 ], [ %342, %333 ], !dbg !59
  %335 = phi <8 x i32> [ zeroinitializer, %331 ], [ %341, %333 ]
  %336 = getelementptr inbounds i8, ptr %1, i64 %334, !dbg !60
  %337 = load <8 x i8>, ptr %336, align 1, !dbg !60, !tbaa !14
  %338 = and <8 x i8> %337, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %339 = icmp eq <8 x i8> %338, <i8 9, i8 9, i8 9, i8 9, i8 9, i8 9, i8 9, i8 9>, !dbg !62
  %340 = zext <8 x i1> %339 to <8 x i32>, !dbg !63
  %341 = add <8 x i32> %335, %340, !dbg !64
  %342 = add nuw i64 %334, 8, !dbg !59
  %343 = icmp eq i64 %342, %332, !dbg !59
  br i1 %343, label %344, label %333, !dbg !59, !llvm.loop !88

344:                                              ; preds = %333
  %345 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %341), !dbg !57
  %346 = icmp eq i64 %332, %6, !dbg !57
  br i1 %346, label %361, label %347, !dbg !57

347:                                              ; preds = %325, %344
  %348 = phi i64 [ 0, %325 ], [ %332, %344 ]
  %349 = phi i32 [ 0, %325 ], [ %345, %344 ]
  br label %350, !dbg !57

350:                                              ; preds = %347, %350
  %351 = phi i64 [ %359, %350 ], [ %348, %347 ]
  %352 = phi i32 [ %358, %350 ], [ %349, %347 ]
  %353 = getelementptr inbounds i8, ptr %1, i64 %351, !dbg !60
  %354 = load i8, ptr %353, align 1, !dbg !60, !tbaa !14
  %355 = and i8 %354, 15, !dbg !61
  %356 = icmp eq i8 %355, 9, !dbg !62
  %357 = zext i1 %356 to i32, !dbg !63
  %358 = add i32 %352, %357, !dbg !64
  %359 = add nuw nsw i64 %351, 1, !dbg !59
  %360 = icmp eq i64 %359, %6, !dbg !58
  br i1 %360, label %361, label %350, !dbg !57, !llvm.loop !89

361:                                              ; preds = %350, %344
  %362 = phi i32 [ %345, %344 ], [ %358, %350 ], !dbg !64
  %363 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 9, !dbg !73
  %364 = load i32, ptr %363, align 4, !dbg !70, !tbaa !19
  %365 = add i32 %364, %362, !dbg !70
  store i32 %365, ptr %363, align 4, !dbg !70, !tbaa !19
  %366 = icmp ult i32 %2, 8, !dbg !57
  br i1 %366, label %383, label %367, !dbg !57

367:                                              ; preds = %361
  %368 = and i64 %6, 2147483640, !dbg !57
  br label %369, !dbg !57

369:                                              ; preds = %369, %367
  %370 = phi i64 [ 0, %367 ], [ %378, %369 ], !dbg !59
  %371 = phi <8 x i32> [ zeroinitializer, %367 ], [ %377, %369 ]
  %372 = getelementptr inbounds i8, ptr %1, i64 %370, !dbg !60
  %373 = load <8 x i8>, ptr %372, align 1, !dbg !60, !tbaa !14
  %374 = and <8 x i8> %373, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %375 = icmp eq <8 x i8> %374, <i8 10, i8 10, i8 10, i8 10, i8 10, i8 10, i8 10, i8 10>, !dbg !62
  %376 = zext <8 x i1> %375 to <8 x i32>, !dbg !63
  %377 = add <8 x i32> %371, %376, !dbg !64
  %378 = add nuw i64 %370, 8, !dbg !59
  %379 = icmp eq i64 %378, %368, !dbg !59
  br i1 %379, label %380, label %369, !dbg !59, !llvm.loop !90

380:                                              ; preds = %369
  %381 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %377), !dbg !57
  %382 = icmp eq i64 %368, %6, !dbg !57
  br i1 %382, label %397, label %383, !dbg !57

383:                                              ; preds = %361, %380
  %384 = phi i64 [ 0, %361 ], [ %368, %380 ]
  %385 = phi i32 [ 0, %361 ], [ %381, %380 ]
  br label %386, !dbg !57

386:                                              ; preds = %383, %386
  %387 = phi i64 [ %395, %386 ], [ %384, %383 ]
  %388 = phi i32 [ %394, %386 ], [ %385, %383 ]
  %389 = getelementptr inbounds i8, ptr %1, i64 %387, !dbg !60
  %390 = load i8, ptr %389, align 1, !dbg !60, !tbaa !14
  %391 = and i8 %390, 15, !dbg !61
  %392 = icmp eq i8 %391, 10, !dbg !62
  %393 = zext i1 %392 to i32, !dbg !63
  %394 = add i32 %388, %393, !dbg !64
  %395 = add nuw nsw i64 %387, 1, !dbg !59
  %396 = icmp eq i64 %395, %6, !dbg !58
  br i1 %396, label %397, label %386, !dbg !57, !llvm.loop !91

397:                                              ; preds = %386, %380
  %398 = phi i32 [ %381, %380 ], [ %394, %386 ], !dbg !64
  %399 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 10, !dbg !73
  %400 = load i32, ptr %399, align 4, !dbg !70, !tbaa !19
  %401 = add i32 %400, %398, !dbg !70
  store i32 %401, ptr %399, align 4, !dbg !70, !tbaa !19
  %402 = icmp ult i32 %2, 8, !dbg !57
  br i1 %402, label %419, label %403, !dbg !57

403:                                              ; preds = %397
  %404 = and i64 %6, 2147483640, !dbg !57
  br label %405, !dbg !57

405:                                              ; preds = %405, %403
  %406 = phi i64 [ 0, %403 ], [ %414, %405 ], !dbg !59
  %407 = phi <8 x i32> [ zeroinitializer, %403 ], [ %413, %405 ]
  %408 = getelementptr inbounds i8, ptr %1, i64 %406, !dbg !60
  %409 = load <8 x i8>, ptr %408, align 1, !dbg !60, !tbaa !14
  %410 = and <8 x i8> %409, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %411 = icmp eq <8 x i8> %410, <i8 11, i8 11, i8 11, i8 11, i8 11, i8 11, i8 11, i8 11>, !dbg !62
  %412 = zext <8 x i1> %411 to <8 x i32>, !dbg !63
  %413 = add <8 x i32> %407, %412, !dbg !64
  %414 = add nuw i64 %406, 8, !dbg !59
  %415 = icmp eq i64 %414, %404, !dbg !59
  br i1 %415, label %416, label %405, !dbg !59, !llvm.loop !92

416:                                              ; preds = %405
  %417 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %413), !dbg !57
  %418 = icmp eq i64 %404, %6, !dbg !57
  br i1 %418, label %433, label %419, !dbg !57

419:                                              ; preds = %397, %416
  %420 = phi i64 [ 0, %397 ], [ %404, %416 ]
  %421 = phi i32 [ 0, %397 ], [ %417, %416 ]
  br label %422, !dbg !57

422:                                              ; preds = %419, %422
  %423 = phi i64 [ %431, %422 ], [ %420, %419 ]
  %424 = phi i32 [ %430, %422 ], [ %421, %419 ]
  %425 = getelementptr inbounds i8, ptr %1, i64 %423, !dbg !60
  %426 = load i8, ptr %425, align 1, !dbg !60, !tbaa !14
  %427 = and i8 %426, 15, !dbg !61
  %428 = icmp eq i8 %427, 11, !dbg !62
  %429 = zext i1 %428 to i32, !dbg !63
  %430 = add i32 %424, %429, !dbg !64
  %431 = add nuw nsw i64 %423, 1, !dbg !59
  %432 = icmp eq i64 %431, %6, !dbg !58
  br i1 %432, label %433, label %422, !dbg !57, !llvm.loop !93

433:                                              ; preds = %422, %416
  %434 = phi i32 [ %417, %416 ], [ %430, %422 ], !dbg !64
  %435 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 11, !dbg !73
  %436 = load i32, ptr %435, align 4, !dbg !70, !tbaa !19
  %437 = add i32 %436, %434, !dbg !70
  store i32 %437, ptr %435, align 4, !dbg !70, !tbaa !19
  %438 = icmp ult i32 %2, 8, !dbg !57
  br i1 %438, label %455, label %439, !dbg !57

439:                                              ; preds = %433
  %440 = and i64 %6, 2147483640, !dbg !57
  br label %441, !dbg !57

441:                                              ; preds = %441, %439
  %442 = phi i64 [ 0, %439 ], [ %450, %441 ], !dbg !59
  %443 = phi <8 x i32> [ zeroinitializer, %439 ], [ %449, %441 ]
  %444 = getelementptr inbounds i8, ptr %1, i64 %442, !dbg !60
  %445 = load <8 x i8>, ptr %444, align 1, !dbg !60, !tbaa !14
  %446 = and <8 x i8> %445, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %447 = icmp eq <8 x i8> %446, <i8 12, i8 12, i8 12, i8 12, i8 12, i8 12, i8 12, i8 12>, !dbg !62
  %448 = zext <8 x i1> %447 to <8 x i32>, !dbg !63
  %449 = add <8 x i32> %443, %448, !dbg !64
  %450 = add nuw i64 %442, 8, !dbg !59
  %451 = icmp eq i64 %450, %440, !dbg !59
  br i1 %451, label %452, label %441, !dbg !59, !llvm.loop !94

452:                                              ; preds = %441
  %453 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %449), !dbg !57
  %454 = icmp eq i64 %440, %6, !dbg !57
  br i1 %454, label %469, label %455, !dbg !57

455:                                              ; preds = %433, %452
  %456 = phi i64 [ 0, %433 ], [ %440, %452 ]
  %457 = phi i32 [ 0, %433 ], [ %453, %452 ]
  br label %458, !dbg !57

458:                                              ; preds = %455, %458
  %459 = phi i64 [ %467, %458 ], [ %456, %455 ]
  %460 = phi i32 [ %466, %458 ], [ %457, %455 ]
  %461 = getelementptr inbounds i8, ptr %1, i64 %459, !dbg !60
  %462 = load i8, ptr %461, align 1, !dbg !60, !tbaa !14
  %463 = and i8 %462, 15, !dbg !61
  %464 = icmp eq i8 %463, 12, !dbg !62
  %465 = zext i1 %464 to i32, !dbg !63
  %466 = add i32 %460, %465, !dbg !64
  %467 = add nuw nsw i64 %459, 1, !dbg !59
  %468 = icmp eq i64 %467, %6, !dbg !58
  br i1 %468, label %469, label %458, !dbg !57, !llvm.loop !95

469:                                              ; preds = %458, %452
  %470 = phi i32 [ %453, %452 ], [ %466, %458 ], !dbg !64
  %471 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 12, !dbg !73
  %472 = load i32, ptr %471, align 4, !dbg !70, !tbaa !19
  %473 = add i32 %472, %470, !dbg !70
  store i32 %473, ptr %471, align 4, !dbg !70, !tbaa !19
  %474 = icmp ult i32 %2, 8, !dbg !57
  br i1 %474, label %491, label %475, !dbg !57

475:                                              ; preds = %469
  %476 = and i64 %6, 2147483640, !dbg !57
  br label %477, !dbg !57

477:                                              ; preds = %477, %475
  %478 = phi i64 [ 0, %475 ], [ %486, %477 ], !dbg !59
  %479 = phi <8 x i32> [ zeroinitializer, %475 ], [ %485, %477 ]
  %480 = getelementptr inbounds i8, ptr %1, i64 %478, !dbg !60
  %481 = load <8 x i8>, ptr %480, align 1, !dbg !60, !tbaa !14
  %482 = and <8 x i8> %481, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %483 = icmp eq <8 x i8> %482, <i8 13, i8 13, i8 13, i8 13, i8 13, i8 13, i8 13, i8 13>, !dbg !62
  %484 = zext <8 x i1> %483 to <8 x i32>, !dbg !63
  %485 = add <8 x i32> %479, %484, !dbg !64
  %486 = add nuw i64 %478, 8, !dbg !59
  %487 = icmp eq i64 %486, %476, !dbg !59
  br i1 %487, label %488, label %477, !dbg !59, !llvm.loop !96

488:                                              ; preds = %477
  %489 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %485), !dbg !57
  %490 = icmp eq i64 %476, %6, !dbg !57
  br i1 %490, label %505, label %491, !dbg !57

491:                                              ; preds = %469, %488
  %492 = phi i64 [ 0, %469 ], [ %476, %488 ]
  %493 = phi i32 [ 0, %469 ], [ %489, %488 ]
  br label %494, !dbg !57

494:                                              ; preds = %491, %494
  %495 = phi i64 [ %503, %494 ], [ %492, %491 ]
  %496 = phi i32 [ %502, %494 ], [ %493, %491 ]
  %497 = getelementptr inbounds i8, ptr %1, i64 %495, !dbg !60
  %498 = load i8, ptr %497, align 1, !dbg !60, !tbaa !14
  %499 = and i8 %498, 15, !dbg !61
  %500 = icmp eq i8 %499, 13, !dbg !62
  %501 = zext i1 %500 to i32, !dbg !63
  %502 = add i32 %496, %501, !dbg !64
  %503 = add nuw nsw i64 %495, 1, !dbg !59
  %504 = icmp eq i64 %503, %6, !dbg !58
  br i1 %504, label %505, label %494, !dbg !57, !llvm.loop !97

505:                                              ; preds = %494, %488
  %506 = phi i32 [ %489, %488 ], [ %502, %494 ], !dbg !64
  %507 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 13, !dbg !73
  %508 = load i32, ptr %507, align 4, !dbg !70, !tbaa !19
  %509 = add i32 %508, %506, !dbg !70
  store i32 %509, ptr %507, align 4, !dbg !70, !tbaa !19
  %510 = icmp ult i32 %2, 8, !dbg !57
  br i1 %510, label %527, label %511, !dbg !57

511:                                              ; preds = %505
  %512 = and i64 %6, 2147483640, !dbg !57
  br label %513, !dbg !57

513:                                              ; preds = %513, %511
  %514 = phi i64 [ 0, %511 ], [ %522, %513 ], !dbg !59
  %515 = phi <8 x i32> [ zeroinitializer, %511 ], [ %521, %513 ]
  %516 = getelementptr inbounds i8, ptr %1, i64 %514, !dbg !60
  %517 = load <8 x i8>, ptr %516, align 1, !dbg !60, !tbaa !14
  %518 = and <8 x i8> %517, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %519 = icmp eq <8 x i8> %518, <i8 14, i8 14, i8 14, i8 14, i8 14, i8 14, i8 14, i8 14>, !dbg !62
  %520 = zext <8 x i1> %519 to <8 x i32>, !dbg !63
  %521 = add <8 x i32> %515, %520, !dbg !64
  %522 = add nuw i64 %514, 8, !dbg !59
  %523 = icmp eq i64 %522, %512, !dbg !59
  br i1 %523, label %524, label %513, !dbg !59, !llvm.loop !98

524:                                              ; preds = %513
  %525 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %521), !dbg !57
  %526 = icmp eq i64 %512, %6, !dbg !57
  br i1 %526, label %541, label %527, !dbg !57

527:                                              ; preds = %505, %524
  %528 = phi i64 [ 0, %505 ], [ %512, %524 ]
  %529 = phi i32 [ 0, %505 ], [ %525, %524 ]
  br label %530, !dbg !57

530:                                              ; preds = %527, %530
  %531 = phi i64 [ %539, %530 ], [ %528, %527 ]
  %532 = phi i32 [ %538, %530 ], [ %529, %527 ]
  %533 = getelementptr inbounds i8, ptr %1, i64 %531, !dbg !60
  %534 = load i8, ptr %533, align 1, !dbg !60, !tbaa !14
  %535 = and i8 %534, 15, !dbg !61
  %536 = icmp eq i8 %535, 14, !dbg !62
  %537 = zext i1 %536 to i32, !dbg !63
  %538 = add i32 %532, %537, !dbg !64
  %539 = add nuw nsw i64 %531, 1, !dbg !59
  %540 = icmp eq i64 %539, %6, !dbg !58
  br i1 %540, label %541, label %530, !dbg !57, !llvm.loop !99

541:                                              ; preds = %530, %524
  %542 = phi i32 [ %525, %524 ], [ %538, %530 ], !dbg !64
  %543 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 14, !dbg !73
  %544 = load i32, ptr %543, align 4, !dbg !70, !tbaa !19
  %545 = add i32 %544, %542, !dbg !70
  store i32 %545, ptr %543, align 4, !dbg !70, !tbaa !19
  %546 = icmp ult i32 %2, 8, !dbg !57
  br i1 %546, label %563, label %547, !dbg !57

547:                                              ; preds = %541
  %548 = and i64 %6, 2147483640, !dbg !57
  br label %549, !dbg !57

549:                                              ; preds = %549, %547
  %550 = phi i64 [ 0, %547 ], [ %558, %549 ], !dbg !59
  %551 = phi <8 x i32> [ zeroinitializer, %547 ], [ %557, %549 ]
  %552 = getelementptr inbounds i8, ptr %1, i64 %550, !dbg !60
  %553 = load <8 x i8>, ptr %552, align 1, !dbg !60, !tbaa !14
  %554 = and <8 x i8> %553, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !61
  %555 = icmp eq <8 x i8> %554, <i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15, i8 15>, !dbg !62
  %556 = zext <8 x i1> %555 to <8 x i32>, !dbg !63
  %557 = add <8 x i32> %551, %556, !dbg !64
  %558 = add nuw i64 %550, 8, !dbg !59
  %559 = icmp eq i64 %558, %548, !dbg !59
  br i1 %559, label %560, label %549, !dbg !59, !llvm.loop !100

560:                                              ; preds = %549
  %561 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %557), !dbg !57
  %562 = icmp eq i64 %548, %6, !dbg !57
  br i1 %562, label %577, label %563, !dbg !57

563:                                              ; preds = %541, %560
  %564 = phi i64 [ 0, %541 ], [ %548, %560 ]
  %565 = phi i32 [ 0, %541 ], [ %561, %560 ]
  br label %566, !dbg !57

566:                                              ; preds = %563, %566
  %567 = phi i64 [ %575, %566 ], [ %564, %563 ]
  %568 = phi i32 [ %574, %566 ], [ %565, %563 ]
  %569 = getelementptr inbounds i8, ptr %1, i64 %567, !dbg !60
  %570 = load i8, ptr %569, align 1, !dbg !60, !tbaa !14
  %571 = and i8 %570, 15, !dbg !61
  %572 = icmp eq i8 %571, 15, !dbg !62
  %573 = zext i1 %572 to i32, !dbg !63
  %574 = add i32 %568, %573, !dbg !64
  %575 = add nuw nsw i64 %567, 1, !dbg !59
  %576 = icmp eq i64 %575, %6, !dbg !58
  br i1 %576, label %577, label %566, !dbg !57, !llvm.loop !101

577:                                              ; preds = %566, %560
  %578 = phi i32 [ %561, %560 ], [ %574, %566 ], !dbg !64
  %579 = getelementptr inbounds [16 x i32], ptr %0, i64 0, i64 15, !dbg !73
  %580 = load i32, ptr %579, align 4, !dbg !70, !tbaa !19
  %581 = add i32 %580, %578, !dbg !70
  store i32 %581, ptr %579, align 4, !dbg !70, !tbaa !19
  br label %582, !dbg !102

582:                                              ; preds = %3, %577
  ret void, !dbg !102
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n17_scatter_maxPiPKiS1_i(ptr noalias nocapture noundef %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !103 {
  %5 = icmp sgt i32 %3, 0, !dbg !104
  br i1 %5, label %6, label %31, !dbg !105

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !104
  %8 = and i64 %7, 3, !dbg !105
  %9 = icmp ult i32 %3, 4, !dbg !105
  br i1 %9, label %12, label %10, !dbg !105

10:                                               ; preds = %6
  %11 = and i64 %7, 2147483644, !dbg !105
  br label %32, !dbg !105

12:                                               ; preds = %77, %6
  %13 = phi i64 [ 0, %6 ], [ %78, %77 ]
  %14 = icmp eq i64 %8, 0, !dbg !106
  br i1 %14, label %31, label %15, !dbg !106

15:                                               ; preds = %12, %27
  %16 = phi i64 [ %28, %27 ], [ %13, %12 ]
  %17 = phi i64 [ %29, %27 ], [ 0, %12 ]
  %18 = getelementptr inbounds i32, ptr %2, i64 %16, !dbg !106
  %19 = load i32, ptr %18, align 4, !dbg !106, !tbaa !19
  %20 = getelementptr inbounds i32, ptr %1, i64 %16, !dbg !107
  %21 = load i32, ptr %20, align 4, !dbg !107, !tbaa !19
  %22 = sext i32 %21 to i64, !dbg !108
  %23 = getelementptr inbounds i32, ptr %0, i64 %22, !dbg !108
  %24 = load i32, ptr %23, align 4, !dbg !108, !tbaa !19
  %25 = icmp sgt i32 %19, %24, !dbg !109
  br i1 %25, label %26, label %27, !dbg !106

26:                                               ; preds = %15
  store i32 %19, ptr %23, align 4, !dbg !110, !tbaa !19
  br label %27, !dbg !111

27:                                               ; preds = %26, %15
  %28 = add nuw nsw i64 %16, 1, !dbg !112
  %29 = add i64 %17, 1, !dbg !105
  %30 = icmp eq i64 %29, %8, !dbg !105
  br i1 %30, label %31, label %15, !dbg !105, !llvm.loop !113

31:                                               ; preds = %12, %27, %4
  ret void, !dbg !114

32:                                               ; preds = %77, %10
  %33 = phi i64 [ 0, %10 ], [ %78, %77 ]
  %34 = phi i64 [ 0, %10 ], [ %79, %77 ]
  %35 = getelementptr inbounds i32, ptr %2, i64 %33, !dbg !106
  %36 = load i32, ptr %35, align 4, !dbg !106, !tbaa !19
  %37 = getelementptr inbounds i32, ptr %1, i64 %33, !dbg !107
  %38 = load i32, ptr %37, align 4, !dbg !107, !tbaa !19
  %39 = sext i32 %38 to i64, !dbg !108
  %40 = getelementptr inbounds i32, ptr %0, i64 %39, !dbg !108
  %41 = load i32, ptr %40, align 4, !dbg !108, !tbaa !19
  %42 = icmp sgt i32 %36, %41, !dbg !109
  br i1 %42, label %43, label %44, !dbg !106

43:                                               ; preds = %32
  store i32 %36, ptr %40, align 4, !dbg !110, !tbaa !19
  br label %44, !dbg !111

44:                                               ; preds = %32, %43
  %45 = or disjoint i64 %33, 1, !dbg !112
  %46 = getelementptr inbounds i32, ptr %2, i64 %45, !dbg !106
  %47 = load i32, ptr %46, align 4, !dbg !106, !tbaa !19
  %48 = getelementptr inbounds i32, ptr %1, i64 %45, !dbg !107
  %49 = load i32, ptr %48, align 4, !dbg !107, !tbaa !19
  %50 = sext i32 %49 to i64, !dbg !108
  %51 = getelementptr inbounds i32, ptr %0, i64 %50, !dbg !108
  %52 = load i32, ptr %51, align 4, !dbg !108, !tbaa !19
  %53 = icmp sgt i32 %47, %52, !dbg !109
  br i1 %53, label %54, label %55, !dbg !106

54:                                               ; preds = %44
  store i32 %47, ptr %51, align 4, !dbg !110, !tbaa !19
  br label %55, !dbg !111

55:                                               ; preds = %54, %44
  %56 = or disjoint i64 %33, 2, !dbg !112
  %57 = getelementptr inbounds i32, ptr %2, i64 %56, !dbg !106
  %58 = load i32, ptr %57, align 4, !dbg !106, !tbaa !19
  %59 = getelementptr inbounds i32, ptr %1, i64 %56, !dbg !107
  %60 = load i32, ptr %59, align 4, !dbg !107, !tbaa !19
  %61 = sext i32 %60 to i64, !dbg !108
  %62 = getelementptr inbounds i32, ptr %0, i64 %61, !dbg !108
  %63 = load i32, ptr %62, align 4, !dbg !108, !tbaa !19
  %64 = icmp sgt i32 %58, %63, !dbg !109
  br i1 %64, label %65, label %66, !dbg !106

65:                                               ; preds = %55
  store i32 %58, ptr %62, align 4, !dbg !110, !tbaa !19
  br label %66, !dbg !111

66:                                               ; preds = %65, %55
  %67 = or disjoint i64 %33, 3, !dbg !112
  %68 = getelementptr inbounds i32, ptr %2, i64 %67, !dbg !106
  %69 = load i32, ptr %68, align 4, !dbg !106, !tbaa !19
  %70 = getelementptr inbounds i32, ptr %1, i64 %67, !dbg !107
  %71 = load i32, ptr %70, align 4, !dbg !107, !tbaa !19
  %72 = sext i32 %71 to i64, !dbg !108
  %73 = getelementptr inbounds i32, ptr %0, i64 %72, !dbg !108
  %74 = load i32, ptr %73, align 4, !dbg !108, !tbaa !19
  %75 = icmp sgt i32 %69, %74, !dbg !109
  br i1 %75, label %76, label %77, !dbg !106

76:                                               ; preds = %66
  store i32 %69, ptr %73, align 4, !dbg !110, !tbaa !19
  br label %77, !dbg !111

77:                                               ; preds = %76, %66
  %78 = add nuw nsw i64 %33, 4, !dbg !112
  %79 = add nuw i64 %34, 4, !dbg !105
  %80 = icmp eq i64 %79, %11, !dbg !105
  br i1 %80, label %12, label %32, !dbg !105, !llvm.loop !115
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n17_histogram.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n17_hist_u8", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 21, scope: !8)
!12 = !DILocation(line: 5, column: 3, scope: !8)
!13 = !DILocation(line: 5, column: 33, scope: !8)
!14 = !{!15, !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C++ TBAA"}
!17 = !DILocation(line: 5, column: 31, scope: !8)
!18 = !DILocation(line: 5, column: 38, scope: !8)
!19 = !{!20, !20, i64 0}
!20 = !{!"int", !15, i64 0}
!21 = !DILocation(line: 5, column: 26, scope: !8)
!22 = distinct !{!22, !23}
!23 = !{!"llvm.loop.unroll.disable"}
!24 = !DILocation(line: 6, column: 1, scope: !8)
!25 = distinct !{!25, !12, !18, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = distinct !DISubprogram(name: "n17_hist_weighted", scope: !1, file: !1, line: 8, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 10, column: 21, scope: !27)
!29 = !DILocation(line: 10, column: 3, scope: !27)
!30 = !DILocation(line: 10, column: 44, scope: !27)
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !15, i64 0}
!33 = !DILocation(line: 10, column: 33, scope: !27)
!34 = !DILocation(line: 10, column: 31, scope: !27)
!35 = !DILocation(line: 10, column: 41, scope: !27)
!36 = !DILocation(line: 10, column: 26, scope: !27)
!37 = distinct !{!37, !23}
!38 = !DILocation(line: 11, column: 1, scope: !27)
!39 = distinct !{!39, !29, !40, !26}
!40 = !DILocation(line: 10, column: 47, scope: !27)
!41 = distinct !DISubprogram(name: "n17_hist_binned", scope: !1, file: !1, line: 13, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 15, column: 21, scope: !41)
!43 = !DILocation(line: 15, column: 3, scope: !41)
!44 = !DILocation(line: 17, column: 16, scope: !41)
!45 = !DILocation(line: 16, column: 18, scope: !41)
!46 = !DILocation(line: 16, column: 23, scope: !41)
!47 = !DILocation(line: 16, column: 29, scope: !41)
!48 = !DILocation(line: 16, column: 17, scope: !41)
!49 = !DILocation(line: 17, column: 11, scope: !41)
!50 = !DILocation(line: 17, column: 27, scope: !41)
!51 = !DILocation(line: 17, column: 31, scope: !41)
!52 = !DILocation(line: 19, column: 1, scope: !41)
!53 = !DILocation(line: 15, column: 26, scope: !41)
!54 = distinct !{!54, !43, !55, !26}
!55 = !DILocation(line: 18, column: 3, scope: !41)
!56 = distinct !DISubprogram(name: "n17_hist_privatized", scope: !1, file: !1, line: 21, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 26, column: 5, scope: !56)
!58 = !DILocation(line: 26, column: 23, scope: !56)
!59 = !DILocation(line: 26, column: 28, scope: !56)
!60 = !DILocation(line: 26, column: 39, scope: !56)
!61 = !DILocation(line: 26, column: 44, scope: !56)
!62 = !DILocation(line: 26, column: 50, scope: !56)
!63 = !DILocation(line: 26, column: 38, scope: !56)
!64 = !DILocation(line: 26, column: 35, scope: !56)
!65 = distinct !{!65, !57, !66, !26, !67, !68}
!66 = !DILocation(line: 26, column: 53, scope: !56)
!67 = !{!"llvm.loop.isvectorized", i32 1}
!68 = !{!"llvm.loop.unroll.runtime.disable"}
!69 = distinct !{!69, !57, !66, !26, !68, !67}
!70 = !DILocation(line: 27, column: 10, scope: !56)
!71 = distinct !{!71, !57, !66, !26, !67, !68}
!72 = distinct !{!72, !57, !66, !26, !68, !67}
!73 = !DILocation(line: 27, column: 5, scope: !56)
!74 = distinct !{!74, !57, !66, !26, !67, !68}
!75 = distinct !{!75, !57, !66, !26, !68, !67}
!76 = distinct !{!76, !57, !66, !26, !67, !68}
!77 = distinct !{!77, !57, !66, !26, !68, !67}
!78 = distinct !{!78, !57, !66, !26, !67, !68}
!79 = distinct !{!79, !57, !66, !26, !68, !67}
!80 = distinct !{!80, !57, !66, !26, !67, !68}
!81 = distinct !{!81, !57, !66, !26, !68, !67}
!82 = distinct !{!82, !57, !66, !26, !67, !68}
!83 = distinct !{!83, !57, !66, !26, !68, !67}
!84 = distinct !{!84, !57, !66, !26, !67, !68}
!85 = distinct !{!85, !57, !66, !26, !68, !67}
!86 = distinct !{!86, !57, !66, !26, !67, !68}
!87 = distinct !{!87, !57, !66, !26, !68, !67}
!88 = distinct !{!88, !57, !66, !26, !67, !68}
!89 = distinct !{!89, !57, !66, !26, !68, !67}
!90 = distinct !{!90, !57, !66, !26, !67, !68}
!91 = distinct !{!91, !57, !66, !26, !68, !67}
!92 = distinct !{!92, !57, !66, !26, !67, !68}
!93 = distinct !{!93, !57, !66, !26, !68, !67}
!94 = distinct !{!94, !57, !66, !26, !67, !68}
!95 = distinct !{!95, !57, !66, !26, !68, !67}
!96 = distinct !{!96, !57, !66, !26, !67, !68}
!97 = distinct !{!97, !57, !66, !26, !68, !67}
!98 = distinct !{!98, !57, !66, !26, !67, !68}
!99 = distinct !{!99, !57, !66, !26, !68, !67}
!100 = distinct !{!100, !57, !66, !26, !67, !68}
!101 = distinct !{!101, !57, !66, !26, !68, !67}
!102 = !DILocation(line: 29, column: 1, scope: !56)
!103 = distinct !DISubprogram(name: "n17_scatter_max", scope: !1, file: !1, line: 31, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = !DILocation(line: 33, column: 21, scope: !103)
!105 = !DILocation(line: 33, column: 3, scope: !103)
!106 = !DILocation(line: 34, column: 9, scope: !103)
!107 = !DILocation(line: 34, column: 18, scope: !103)
!108 = !DILocation(line: 34, column: 16, scope: !103)
!109 = !DILocation(line: 34, column: 14, scope: !103)
!110 = !DILocation(line: 34, column: 37, scope: !103)
!111 = !DILocation(line: 34, column: 27, scope: !103)
!112 = !DILocation(line: 33, column: 26, scope: !103)
!113 = distinct !{!113, !23}
!114 = !DILocation(line: 35, column: 1, scope: !103)
!115 = distinct !{!115, !105, !116, !26}
!116 = !DILocation(line: 34, column: 42, scope: !103)
