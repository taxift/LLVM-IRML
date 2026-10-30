; ModuleID = 'v12_alias.cpp'
source_filename = "v12_alias.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z11maybe_aliasPiS_i(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %43, !dbg !12

5:                                                ; preds = %3
  %6 = ptrtoint ptr %0 to i64, !dbg !11
  %7 = ptrtoint ptr %1 to i64, !dbg !11
  %8 = zext nneg i32 %2 to i64, !dbg !11
  %9 = icmp ult i32 %2, 8, !dbg !12
  %10 = sub i64 %6, %7, !dbg !12
  %11 = icmp ult i64 %10, 128, !dbg !12
  %12 = or i1 %9, %11, !dbg !12
  br i1 %12, label %25, label %13, !dbg !12

13:                                               ; preds = %5
  %14 = and i64 %8, 2147483640, !dbg !12
  br label %15, !dbg !12

15:                                               ; preds = %15, %13
  %16 = phi i64 [ 0, %13 ], [ %21, %15 ], !dbg !13
  %17 = getelementptr inbounds i32, ptr %1, i64 %16, !dbg !14
  %18 = load <8 x i32>, ptr %17, align 4, !dbg !14, !tbaa !15
  %19 = add nsw <8 x i32> %18, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !19
  %20 = getelementptr inbounds i32, ptr %0, i64 %16, !dbg !20
  store <8 x i32> %19, ptr %20, align 4, !dbg !21, !tbaa !15
  %21 = add nuw i64 %16, 8, !dbg !13
  %22 = icmp eq i64 %21, %14, !dbg !13
  br i1 %22, label %23, label %15, !dbg !13, !llvm.loop !22

23:                                               ; preds = %15
  %24 = icmp eq i64 %14, %8, !dbg !12
  br i1 %24, label %43, label %25, !dbg !12

25:                                               ; preds = %5, %23
  %26 = phi i64 [ 0, %5 ], [ %14, %23 ]
  %27 = and i64 %8, 7, !dbg !12
  %28 = icmp eq i64 %27, 0, !dbg !12
  br i1 %28, label %39, label %29, !dbg !12

29:                                               ; preds = %25, %29
  %30 = phi i64 [ %36, %29 ], [ %26, %25 ]
  %31 = phi i64 [ %37, %29 ], [ 0, %25 ]
  %32 = getelementptr inbounds i32, ptr %1, i64 %30, !dbg !14
  %33 = load i32, ptr %32, align 4, !dbg !14, !tbaa !15
  %34 = add nsw i32 %33, 1, !dbg !19
  %35 = getelementptr inbounds i32, ptr %0, i64 %30, !dbg !20
  store i32 %34, ptr %35, align 4, !dbg !21, !tbaa !15
  %36 = add nuw nsw i64 %30, 1, !dbg !13
  %37 = add i64 %31, 1, !dbg !12
  %38 = icmp eq i64 %37, %27, !dbg !12
  br i1 %38, label %39, label %29, !dbg !12, !llvm.loop !27

39:                                               ; preds = %29, %25
  %40 = phi i64 [ %26, %25 ], [ %36, %29 ]
  %41 = sub nsw i64 %26, %8, !dbg !12
  %42 = icmp ugt i64 %41, -8, !dbg !12
  br i1 %42, label %43, label %44, !dbg !12

43:                                               ; preds = %39, %44, %23, %3
  ret void, !dbg !29

44:                                               ; preds = %39, %44
  %45 = phi i64 [ %85, %44 ], [ %40, %39 ]
  %46 = getelementptr inbounds i32, ptr %1, i64 %45, !dbg !14
  %47 = load i32, ptr %46, align 4, !dbg !14, !tbaa !15
  %48 = add nsw i32 %47, 1, !dbg !19
  %49 = getelementptr inbounds i32, ptr %0, i64 %45, !dbg !20
  store i32 %48, ptr %49, align 4, !dbg !21, !tbaa !15
  %50 = add nuw nsw i64 %45, 1, !dbg !13
  %51 = getelementptr inbounds i32, ptr %1, i64 %50, !dbg !14
  %52 = load i32, ptr %51, align 4, !dbg !14, !tbaa !15
  %53 = add nsw i32 %52, 1, !dbg !19
  %54 = getelementptr inbounds i32, ptr %0, i64 %50, !dbg !20
  store i32 %53, ptr %54, align 4, !dbg !21, !tbaa !15
  %55 = add nuw nsw i64 %45, 2, !dbg !13
  %56 = getelementptr inbounds i32, ptr %1, i64 %55, !dbg !14
  %57 = load i32, ptr %56, align 4, !dbg !14, !tbaa !15
  %58 = add nsw i32 %57, 1, !dbg !19
  %59 = getelementptr inbounds i32, ptr %0, i64 %55, !dbg !20
  store i32 %58, ptr %59, align 4, !dbg !21, !tbaa !15
  %60 = add nuw nsw i64 %45, 3, !dbg !13
  %61 = getelementptr inbounds i32, ptr %1, i64 %60, !dbg !14
  %62 = load i32, ptr %61, align 4, !dbg !14, !tbaa !15
  %63 = add nsw i32 %62, 1, !dbg !19
  %64 = getelementptr inbounds i32, ptr %0, i64 %60, !dbg !20
  store i32 %63, ptr %64, align 4, !dbg !21, !tbaa !15
  %65 = add nuw nsw i64 %45, 4, !dbg !13
  %66 = getelementptr inbounds i32, ptr %1, i64 %65, !dbg !14
  %67 = load i32, ptr %66, align 4, !dbg !14, !tbaa !15
  %68 = add nsw i32 %67, 1, !dbg !19
  %69 = getelementptr inbounds i32, ptr %0, i64 %65, !dbg !20
  store i32 %68, ptr %69, align 4, !dbg !21, !tbaa !15
  %70 = add nuw nsw i64 %45, 5, !dbg !13
  %71 = getelementptr inbounds i32, ptr %1, i64 %70, !dbg !14
  %72 = load i32, ptr %71, align 4, !dbg !14, !tbaa !15
  %73 = add nsw i32 %72, 1, !dbg !19
  %74 = getelementptr inbounds i32, ptr %0, i64 %70, !dbg !20
  store i32 %73, ptr %74, align 4, !dbg !21, !tbaa !15
  %75 = add nuw nsw i64 %45, 6, !dbg !13
  %76 = getelementptr inbounds i32, ptr %1, i64 %75, !dbg !14
  %77 = load i32, ptr %76, align 4, !dbg !14, !tbaa !15
  %78 = add nsw i32 %77, 1, !dbg !19
  %79 = getelementptr inbounds i32, ptr %0, i64 %75, !dbg !20
  store i32 %78, ptr %79, align 4, !dbg !21, !tbaa !15
  %80 = add nuw nsw i64 %45, 7, !dbg !13
  %81 = getelementptr inbounds i32, ptr %1, i64 %80, !dbg !14
  %82 = load i32, ptr %81, align 4, !dbg !14, !tbaa !15
  %83 = add nsw i32 %82, 1, !dbg !19
  %84 = getelementptr inbounds i32, ptr %0, i64 %80, !dbg !20
  store i32 %83, ptr %84, align 4, !dbg !21, !tbaa !15
  %85 = add nuw nsw i64 %45, 8, !dbg !13
  %86 = icmp eq i64 %85, %8, !dbg !11
  br i1 %86, label %43, label %44, !dbg !12, !llvm.loop !30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z3revPfPKfi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !31 {
  %4 = icmp sgt i32 %2, 0, !dbg !32
  br i1 %4, label %5, label %26, !dbg !33

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !33
  %7 = zext nneg i32 %2 to i64, !dbg !32
  %8 = getelementptr float, ptr %1, i64 %6, !dbg !33
  %9 = icmp ult i32 %2, 8, !dbg !33
  br i1 %9, label %24, label %10, !dbg !33

10:                                               ; preds = %5
  %11 = and i64 %7, 2147483640, !dbg !33
  %12 = getelementptr float, ptr %8, i64 -7, !dbg !33
  br label %13, !dbg !33

13:                                               ; preds = %13, %10
  %14 = phi i64 [ 0, %10 ], [ %20, %13 ], !dbg !34
  %15 = xor i64 %14, -1, !dbg !35
  %16 = getelementptr float, ptr %12, i64 %15, !dbg !36
  %17 = load <8 x float>, ptr %16, align 4, !dbg !36, !tbaa !37
  %18 = shufflevector <8 x float> %17, <8 x float> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>, !dbg !36
  %19 = getelementptr inbounds float, ptr %0, i64 %14, !dbg !39
  store <8 x float> %18, ptr %19, align 4, !dbg !40, !tbaa !37
  %20 = add nuw i64 %14, 8, !dbg !34
  %21 = icmp eq i64 %20, %11, !dbg !34
  br i1 %21, label %22, label %13, !dbg !34, !llvm.loop !41

22:                                               ; preds = %13
  %23 = icmp eq i64 %11, %7, !dbg !33
  br i1 %23, label %26, label %24, !dbg !33

24:                                               ; preds = %5, %22
  %25 = phi i64 [ 0, %5 ], [ %11, %22 ]
  br label %27, !dbg !33

26:                                               ; preds = %27, %22, %3
  ret void, !dbg !43

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %33, %27 ], [ %25, %24 ]
  %29 = xor i64 %28, -1, !dbg !35
  %30 = getelementptr float, ptr %8, i64 %29, !dbg !36
  %31 = load float, ptr %30, align 4, !dbg !36, !tbaa !37
  %32 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !39
  store float %31, ptr %32, align 4, !dbg !40, !tbaa !37
  %33 = add nuw nsw i64 %28, 1, !dbg !34
  %34 = icmp eq i64 %33, %7, !dbg !32
  br i1 %34, label %26, label %27, !dbg !33, !llvm.loop !44
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z10early_exitPKii(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 !dbg !45 {
  %3 = icmp sgt i32 %1, 0, !dbg !46
  br i1 %3, label %4, label %16, !dbg !47

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !46
  br label %6, !dbg !47

6:                                                ; preds = %4, %11
  %7 = phi i64 [ 0, %4 ], [ %12, %11 ]
  %8 = getelementptr inbounds i32, ptr %0, i64 %7, !dbg !48
  %9 = load i32, ptr %8, align 4, !dbg !48, !tbaa !15
  %10 = icmp eq i32 %9, 42, !dbg !49
  br i1 %10, label %14, label %11, !dbg !48

11:                                               ; preds = %6
  %12 = add nuw nsw i64 %7, 1, !dbg !50
  %13 = icmp eq i64 %12, %5, !dbg !46
  br i1 %13, label %16, label %6, !dbg !47, !llvm.loop !51

14:                                               ; preds = %6
  %15 = trunc i64 %7 to i32
  br label %16, !dbg !53

16:                                               ; preds = %11, %14, %2
  %17 = phi i32 [ -1, %2 ], [ %15, %14 ], [ -1, %11 ]
  ret i32 %17, !dbg !53
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z6prefixPii(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !54 {
  %3 = icmp sgt i32 %1, 1, !dbg !55
  br i1 %3, label %4, label %34, !dbg !56

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !55
  %6 = load i32, ptr %0, align 4
  %7 = add nsw i64 %5, -1, !dbg !56
  %8 = add nsw i64 %5, -2, !dbg !56
  %9 = and i64 %7, 7, !dbg !56
  %10 = icmp ult i64 %8, 7, !dbg !56
  br i1 %10, label %20, label %11, !dbg !56

11:                                               ; preds = %4
  %12 = and i64 %7, -8, !dbg !56
  %13 = getelementptr i32, ptr %0, i64 1, !dbg !56
  %14 = getelementptr i32, ptr %0, i64 2, !dbg !56
  %15 = getelementptr i32, ptr %0, i64 3, !dbg !56
  %16 = getelementptr i32, ptr %0, i64 4, !dbg !56
  %17 = getelementptr i32, ptr %0, i64 5, !dbg !56
  %18 = getelementptr i32, ptr %0, i64 6, !dbg !56
  %19 = getelementptr i32, ptr %0, i64 7, !dbg !56
  br label %35, !dbg !56

20:                                               ; preds = %35, %4
  %21 = phi i32 [ %6, %4 ], [ %62, %35 ]
  %22 = phi i64 [ 1, %4 ], [ %63, %35 ]
  %23 = icmp eq i64 %9, 0, !dbg !56
  br i1 %23, label %34, label %24, !dbg !56

24:                                               ; preds = %20, %24
  %25 = phi i32 [ %30, %24 ], [ %21, %20 ]
  %26 = phi i64 [ %31, %24 ], [ %22, %20 ]
  %27 = phi i64 [ %32, %24 ], [ 0, %20 ]
  %28 = getelementptr i32, ptr %0, i64 %26, !dbg !57
  %29 = load i32, ptr %28, align 4, !dbg !58, !tbaa !15
  %30 = add nsw i32 %29, %25, !dbg !58
  store i32 %30, ptr %28, align 4, !dbg !58, !tbaa !15
  %31 = add nuw nsw i64 %26, 1, !dbg !59
  %32 = add i64 %27, 1, !dbg !56
  %33 = icmp eq i64 %32, %9, !dbg !56
  br i1 %33, label %34, label %24, !dbg !56, !llvm.loop !60

34:                                               ; preds = %20, %24, %2
  ret void, !dbg !61

35:                                               ; preds = %35, %11
  %36 = phi i32 [ %6, %11 ], [ %62, %35 ]
  %37 = phi i64 [ 1, %11 ], [ %63, %35 ]
  %38 = phi i64 [ 0, %11 ], [ %64, %35 ]
  %39 = getelementptr i32, ptr %0, i64 %37, !dbg !57
  %40 = load i32, ptr %39, align 4, !dbg !58, !tbaa !15
  %41 = add nsw i32 %40, %36, !dbg !58
  store i32 %41, ptr %39, align 4, !dbg !58, !tbaa !15
  %42 = getelementptr i32, ptr %13, i64 %37, !dbg !57
  %43 = load i32, ptr %42, align 4, !dbg !58, !tbaa !15
  %44 = add nsw i32 %43, %41, !dbg !58
  store i32 %44, ptr %42, align 4, !dbg !58, !tbaa !15
  %45 = getelementptr i32, ptr %14, i64 %37, !dbg !57
  %46 = load i32, ptr %45, align 4, !dbg !58, !tbaa !15
  %47 = add nsw i32 %46, %44, !dbg !58
  store i32 %47, ptr %45, align 4, !dbg !58, !tbaa !15
  %48 = getelementptr i32, ptr %15, i64 %37, !dbg !57
  %49 = load i32, ptr %48, align 4, !dbg !58, !tbaa !15
  %50 = add nsw i32 %49, %47, !dbg !58
  store i32 %50, ptr %48, align 4, !dbg !58, !tbaa !15
  %51 = getelementptr i32, ptr %16, i64 %37, !dbg !57
  %52 = load i32, ptr %51, align 4, !dbg !58, !tbaa !15
  %53 = add nsw i32 %52, %50, !dbg !58
  store i32 %53, ptr %51, align 4, !dbg !58, !tbaa !15
  %54 = getelementptr i32, ptr %17, i64 %37, !dbg !57
  %55 = load i32, ptr %54, align 4, !dbg !58, !tbaa !15
  %56 = add nsw i32 %55, %53, !dbg !58
  store i32 %56, ptr %54, align 4, !dbg !58, !tbaa !15
  %57 = getelementptr i32, ptr %18, i64 %37, !dbg !57
  %58 = load i32, ptr %57, align 4, !dbg !58, !tbaa !15
  %59 = add nsw i32 %58, %56, !dbg !58
  store i32 %59, ptr %57, align 4, !dbg !58, !tbaa !15
  %60 = getelementptr i32, ptr %19, i64 %37, !dbg !57
  %61 = load i32, ptr %60, align 4, !dbg !58, !tbaa !15
  %62 = add nsw i32 %61, %59, !dbg !58
  store i32 %62, ptr %60, align 4, !dbg !58, !tbaa !15
  %63 = add nuw nsw i64 %37, 8, !dbg !59
  %64 = add i64 %38, 8, !dbg !56
  %65 = icmp eq i64 %64, %12, !dbg !56
  br i1 %65, label %20, label %35, !dbg !56, !llvm.loop !62
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14unaligned_tailPcPKci(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !64 {
  %4 = icmp sgt i32 %2, 0, !dbg !65
  br i1 %4, label %5, label %40, !dbg !66

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !65
  %7 = icmp ult i32 %2, 16, !dbg !66
  br i1 %7, label %38, label %8, !dbg !66

8:                                                ; preds = %5
  %9 = icmp ult i32 %2, 32, !dbg !66
  br i1 %9, label %25, label %10, !dbg !66

10:                                               ; preds = %8
  %11 = and i64 %6, 2147483616, !dbg !66
  br label %12, !dbg !66

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %18, %12 ], !dbg !67
  %14 = getelementptr inbounds i8, ptr %1, i64 %13, !dbg !68
  %15 = load <32 x i8>, ptr %14, align 1, !dbg !68, !tbaa !69
  %16 = or <32 x i8> %15, <i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32>, !dbg !70
  %17 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !71
  store <32 x i8> %16, ptr %17, align 1, !dbg !72, !tbaa !69
  %18 = add nuw i64 %13, 32, !dbg !67
  %19 = icmp eq i64 %18, %11, !dbg !67
  br i1 %19, label %20, label %12, !dbg !67, !llvm.loop !73

20:                                               ; preds = %12
  %21 = icmp eq i64 %11, %6, !dbg !66
  br i1 %21, label %40, label %22, !dbg !66

22:                                               ; preds = %20
  %23 = and i64 %6, 16, !dbg !66
  %24 = icmp eq i64 %23, 0, !dbg !66
  br i1 %24, label %38, label %25, !dbg !66

25:                                               ; preds = %8, %22
  %26 = phi i64 [ %11, %22 ], [ 0, %8 ]
  %27 = and i64 %6, 2147483632, !dbg !66
  br label %28, !dbg !66

28:                                               ; preds = %28, %25
  %29 = phi i64 [ %26, %25 ], [ %34, %28 ], !dbg !67
  %30 = getelementptr inbounds i8, ptr %1, i64 %29, !dbg !68
  %31 = load <16 x i8>, ptr %30, align 1, !dbg !68, !tbaa !69
  %32 = or <16 x i8> %31, <i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32>, !dbg !70
  %33 = getelementptr inbounds i8, ptr %0, i64 %29, !dbg !71
  store <16 x i8> %32, ptr %33, align 1, !dbg !72, !tbaa !69
  %34 = add nuw i64 %29, 16, !dbg !67
  %35 = icmp eq i64 %34, %27, !dbg !67
  br i1 %35, label %36, label %28, !dbg !67, !llvm.loop !75

36:                                               ; preds = %28
  %37 = icmp eq i64 %27, %6, !dbg !66
  br i1 %37, label %40, label %38, !dbg !66

38:                                               ; preds = %5, %22, %36
  %39 = phi i64 [ 0, %5 ], [ %11, %22 ], [ %27, %36 ]
  br label %41, !dbg !66

40:                                               ; preds = %41, %20, %36, %3
  ret void, !dbg !76

41:                                               ; preds = %38, %41
  %42 = phi i64 [ %47, %41 ], [ %39, %38 ]
  %43 = getelementptr inbounds i8, ptr %1, i64 %42, !dbg !68
  %44 = load i8, ptr %43, align 1, !dbg !68, !tbaa !69
  %45 = or i8 %44, 32, !dbg !70
  %46 = getelementptr inbounds i8, ptr %0, i64 %42, !dbg !71
  store i8 %45, ptr %46, align 1, !dbg !72, !tbaa !69
  %47 = add nuw nsw i64 %42, 1, !dbg !67
  %48 = icmp eq i64 %47, %6, !dbg !65
  br i1 %48, label %40, label %41, !dbg !66, !llvm.loop !77
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v12_alias.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "maybe_alias", scope: !1, file: !1, line: 1, type: !9, scopeLine: 1, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 1, column: 61, scope: !8)
!12 = !DILocation(line: 1, column: 43, scope: !8)
!13 = !DILocation(line: 1, column: 66, scope: !8)
!14 = !DILocation(line: 1, column: 78, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 1, column: 83, scope: !8)
!20 = !DILocation(line: 1, column: 71, scope: !8)
!21 = !DILocation(line: 1, column: 76, scope: !8)
!22 = distinct !{!22, !12, !23, !24, !25, !26}
!23 = !DILocation(line: 1, column: 85, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = distinct !{!27, !28}
!28 = !{!"llvm.loop.unroll.disable"}
!29 = !DILocation(line: 1, column: 88, scope: !8)
!30 = distinct !{!30, !12, !23, !24, !25}
!31 = distinct !DISubprogram(name: "rev", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 2, column: 74, scope: !31)
!33 = !DILocation(line: 2, column: 56, scope: !31)
!34 = !DILocation(line: 2, column: 79, scope: !31)
!35 = !DILocation(line: 2, column: 99, scope: !31)
!36 = !DILocation(line: 2, column: 91, scope: !31)
!37 = !{!38, !38, i64 0}
!38 = !{!"float", !17, i64 0}
!39 = !DILocation(line: 2, column: 84, scope: !31)
!40 = !DILocation(line: 2, column: 89, scope: !31)
!41 = distinct !{!41, !33, !42, !24, !25, !26}
!42 = !DILocation(line: 2, column: 102, scope: !31)
!43 = !DILocation(line: 2, column: 105, scope: !31)
!44 = distinct !{!44, !33, !42, !24, !26, !25}
!45 = distinct !DISubprogram(name: "early_exit", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DILocation(line: 3, column: 57, scope: !45)
!47 = !DILocation(line: 3, column: 39, scope: !45)
!48 = !DILocation(line: 3, column: 71, scope: !45)
!49 = !DILocation(line: 3, column: 76, scope: !45)
!50 = !DILocation(line: 3, column: 62, scope: !45)
!51 = distinct !{!51, !47, !52, !24}
!52 = !DILocation(line: 3, column: 90, scope: !45)
!53 = !DILocation(line: 3, column: 104, scope: !45)
!54 = distinct !DISubprogram(name: "prefix", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DILocation(line: 4, column: 48, scope: !54)
!56 = !DILocation(line: 4, column: 30, scope: !54)
!57 = !DILocation(line: 4, column: 66, scope: !54)
!58 = !DILocation(line: 4, column: 63, scope: !54)
!59 = !DILocation(line: 4, column: 53, scope: !54)
!60 = distinct !{!60, !28}
!61 = !DILocation(line: 4, column: 76, scope: !54)
!62 = distinct !{!62, !56, !63, !24}
!63 = !DILocation(line: 4, column: 73, scope: !54)
!64 = distinct !DISubprogram(name: "unaligned_tail", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = !DILocation(line: 5, column: 83, scope: !64)
!66 = !DILocation(line: 5, column: 65, scope: !64)
!67 = !DILocation(line: 5, column: 88, scope: !64)
!68 = !DILocation(line: 5, column: 100, scope: !64)
!69 = !{!17, !17, i64 0}
!70 = !DILocation(line: 5, column: 105, scope: !64)
!71 = !DILocation(line: 5, column: 93, scope: !64)
!72 = !DILocation(line: 5, column: 98, scope: !64)
!73 = distinct !{!73, !66, !74, !24, !25, !26}
!74 = !DILocation(line: 5, column: 107, scope: !64)
!75 = distinct !{!75, !66, !74, !24, !25, !26}
!76 = !DILocation(line: 5, column: 113, scope: !64)
!77 = distinct !{!77, !66, !74, !24, !26, !25}
