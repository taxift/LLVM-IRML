; ModuleID = 'n20_pragmas_restrict.cpp'
source_filename = "n20_pragmas_restrict.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n20_maybe_aliasPiPKii(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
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
define dso_local void @_Z12n20_restrictPiPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !31 {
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
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !35
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !35, !tbaa !15
  %14 = add nsw <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !36
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !37
  store <8 x i32> %14, ptr %15, align 4, !dbg !38, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !34
  %17 = icmp eq i64 %16, %9, !dbg !34
  br i1 %17, label %18, label %10, !dbg !34, !llvm.loop !39

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !33
  br i1 %19, label %22, label %20, !dbg !33

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !33

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !41

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i32, ptr %1, i64 %24, !dbg !35
  %26 = load i32, ptr %25, align 4, !dbg !35, !tbaa !15
  %27 = add nsw i32 %26, 1, !dbg !36
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !37
  store i32 %27, ptr %28, align 4, !dbg !38, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !34
  %30 = icmp eq i64 %29, %6, !dbg !32
  br i1 %30, label %22, label %23, !dbg !33, !llvm.loop !42
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z11n20_width16PhPKhi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !43 {
  %4 = icmp sgt i32 %2, 0, !dbg !44
  br i1 %4, label %5, label %23, !dbg !45

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !44
  %7 = icmp ult i32 %2, 16, !dbg !45
  br i1 %7, label %21, label %8, !dbg !45

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483632, !dbg !45
  br label %10, !dbg !45

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !46
  %12 = getelementptr inbounds i8, ptr %1, i64 %11, !dbg !47
  %13 = load <16 x i8>, ptr %12, align 1, !dbg !47, !tbaa !48
  %14 = mul <16 x i8> %13, <i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5, i8 5>, !dbg !49
  %15 = add <16 x i8> %14, <i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3>, !dbg !50
  %16 = getelementptr inbounds i8, ptr %0, i64 %11, !dbg !51
  store <16 x i8> %15, ptr %16, align 1, !dbg !52, !tbaa !48
  %17 = add nuw i64 %11, 16, !dbg !46
  %18 = icmp eq i64 %17, %9, !dbg !46
  br i1 %18, label %19, label %10, !dbg !46, !llvm.loop !53

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !45
  br i1 %20, label %23, label %21, !dbg !45

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !45

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !55

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i8, ptr %1, i64 %25, !dbg !47
  %27 = load i8, ptr %26, align 1, !dbg !47, !tbaa !48
  %28 = mul i8 %27, 5, !dbg !49
  %29 = add i8 %28, 3, !dbg !50
  %30 = getelementptr inbounds i8, ptr %0, i64 %25, !dbg !51
  store i8 %29, ptr %30, align 1, !dbg !52, !tbaa !48
  %31 = add nuw nsw i64 %25, 1, !dbg !46
  %32 = icmp eq i64 %31, %6, !dbg !44
  br i1 %32, label %23, label %24, !dbg !45, !llvm.loop !56
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n20_width16_i64PlPKli(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !57 {
  %4 = icmp sgt i32 %2, 0, !dbg !58
  br i1 %4, label %5, label %23, !dbg !59

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !58
  %7 = icmp ult i32 %2, 16, !dbg !59
  br i1 %7, label %21, label %8, !dbg !59

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483632, !dbg !59
  br label %10, !dbg !59

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !60
  %12 = getelementptr inbounds i64, ptr %1, i64 %11, !dbg !61
  %13 = load <16 x i64>, ptr %12, align 8, !dbg !61, !tbaa !62
  %14 = mul nsw <16 x i64> %13, <i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3, i64 3>, !dbg !64
  %15 = add nsw <16 x i64> %14, <i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1, i64 -1>, !dbg !65
  %16 = getelementptr inbounds i64, ptr %0, i64 %11, !dbg !66
  store <16 x i64> %15, ptr %16, align 8, !dbg !67, !tbaa !62
  %17 = add nuw i64 %11, 16, !dbg !60
  %18 = icmp eq i64 %17, %9, !dbg !60
  br i1 %18, label %19, label %10, !dbg !60, !llvm.loop !68

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !59
  br i1 %20, label %23, label %21, !dbg !59

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !59

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !70

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i64, ptr %1, i64 %25, !dbg !61
  %27 = load i64, ptr %26, align 8, !dbg !61, !tbaa !62
  %28 = mul nsw i64 %27, 3, !dbg !64
  %29 = add nsw i64 %28, -1, !dbg !65
  %30 = getelementptr inbounds i64, ptr %0, i64 %25, !dbg !66
  store i64 %29, ptr %30, align 8, !dbg !67, !tbaa !62
  %31 = add nuw nsw i64 %25, 1, !dbg !60
  %32 = icmp eq i64 %31, %6, !dbg !58
  br i1 %32, label %23, label %24, !dbg !59, !llvm.loop !71
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n20_interleave4PfPKffi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, float noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !72 {
  %5 = icmp sgt i32 %3, 0, !dbg !73
  br i1 %5, label %6, label %25, !dbg !74

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !73
  %8 = icmp ult i32 %3, 8, !dbg !74
  br i1 %8, label %23, label %9, !dbg !74

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !74
  %11 = insertelement <8 x float> poison, float %2, i64 0, !dbg !74
  %12 = shufflevector <8 x float> %11, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !74
  br label %13, !dbg !74

13:                                               ; preds = %13, %9
  %14 = phi i64 [ 0, %9 ], [ %19, %13 ], !dbg !75
  %15 = getelementptr inbounds float, ptr %1, i64 %14, !dbg !76
  %16 = load <8 x float>, ptr %15, align 4, !dbg !76, !tbaa !77
  %17 = fmul <8 x float> %16, %12, !dbg !79
  %18 = getelementptr inbounds float, ptr %0, i64 %14, !dbg !80
  store <8 x float> %17, ptr %18, align 4, !dbg !81, !tbaa !77
  %19 = add nuw i64 %14, 8, !dbg !75
  %20 = icmp eq i64 %19, %10, !dbg !75
  br i1 %20, label %21, label %13, !dbg !75, !llvm.loop !82

21:                                               ; preds = %13
  %22 = icmp eq i64 %10, %7, !dbg !74
  br i1 %22, label %25, label %23, !dbg !74

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %10, %21 ]
  br label %26, !dbg !74

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !84

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %32, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !76
  %29 = load float, ptr %28, align 4, !dbg !76, !tbaa !77
  %30 = fmul float %29, %2, !dbg !79
  %31 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !80
  store float %30, ptr %31, align 4, !dbg !81, !tbaa !77
  %32 = add nuw nsw i64 %27, 1, !dbg !75
  %33 = icmp eq i64 %32, %7, !dbg !73
  br i1 %33, label %25, label %26, !dbg !74, !llvm.loop !85
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z11n20_disablePsPKsi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !86 {
  %4 = icmp sgt i32 %2, 0, !dbg !87
  br i1 %4, label %5, label %24, !dbg !88

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !87
  %7 = and i64 %6, 7, !dbg !88
  %8 = icmp ult i32 %2, 8, !dbg !88
  br i1 %8, label %11, label %9, !dbg !88

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483640, !dbg !88
  br label %25, !dbg !88

11:                                               ; preds = %25, %5
  %12 = phi i64 [ 0, %5 ], [ %67, %25 ]
  %13 = icmp eq i64 %7, 0, !dbg !88
  br i1 %13, label %24, label %14, !dbg !88

14:                                               ; preds = %11, %14
  %15 = phi i64 [ %21, %14 ], [ %12, %11 ]
  %16 = phi i64 [ %22, %14 ], [ 0, %11 ]
  %17 = getelementptr inbounds i16, ptr %1, i64 %15, !dbg !89
  %18 = load i16, ptr %17, align 2, !dbg !89, !tbaa !90
  %19 = add i16 %18, -2, !dbg !92
  %20 = getelementptr inbounds i16, ptr %0, i64 %15, !dbg !93
  store i16 %19, ptr %20, align 2, !dbg !94, !tbaa !90
  %21 = add nuw nsw i64 %15, 1, !dbg !95
  %22 = add i64 %16, 1, !dbg !88
  %23 = icmp eq i64 %22, %7, !dbg !88
  br i1 %23, label %24, label %14, !dbg !88, !llvm.loop !96

24:                                               ; preds = %11, %14, %3
  ret void, !dbg !97

25:                                               ; preds = %25, %9
  %26 = phi i64 [ 0, %9 ], [ %67, %25 ]
  %27 = phi i64 [ 0, %9 ], [ %68, %25 ]
  %28 = getelementptr inbounds i16, ptr %1, i64 %26, !dbg !89
  %29 = load i16, ptr %28, align 2, !dbg !89, !tbaa !90
  %30 = add i16 %29, -2, !dbg !92
  %31 = getelementptr inbounds i16, ptr %0, i64 %26, !dbg !93
  store i16 %30, ptr %31, align 2, !dbg !94, !tbaa !90
  %32 = or disjoint i64 %26, 1, !dbg !95
  %33 = getelementptr inbounds i16, ptr %1, i64 %32, !dbg !89
  %34 = load i16, ptr %33, align 2, !dbg !89, !tbaa !90
  %35 = add i16 %34, -2, !dbg !92
  %36 = getelementptr inbounds i16, ptr %0, i64 %32, !dbg !93
  store i16 %35, ptr %36, align 2, !dbg !94, !tbaa !90
  %37 = or disjoint i64 %26, 2, !dbg !95
  %38 = getelementptr inbounds i16, ptr %1, i64 %37, !dbg !89
  %39 = load i16, ptr %38, align 2, !dbg !89, !tbaa !90
  %40 = add i16 %39, -2, !dbg !92
  %41 = getelementptr inbounds i16, ptr %0, i64 %37, !dbg !93
  store i16 %40, ptr %41, align 2, !dbg !94, !tbaa !90
  %42 = or disjoint i64 %26, 3, !dbg !95
  %43 = getelementptr inbounds i16, ptr %1, i64 %42, !dbg !89
  %44 = load i16, ptr %43, align 2, !dbg !89, !tbaa !90
  %45 = add i16 %44, -2, !dbg !92
  %46 = getelementptr inbounds i16, ptr %0, i64 %42, !dbg !93
  store i16 %45, ptr %46, align 2, !dbg !94, !tbaa !90
  %47 = or disjoint i64 %26, 4, !dbg !95
  %48 = getelementptr inbounds i16, ptr %1, i64 %47, !dbg !89
  %49 = load i16, ptr %48, align 2, !dbg !89, !tbaa !90
  %50 = add i16 %49, -2, !dbg !92
  %51 = getelementptr inbounds i16, ptr %0, i64 %47, !dbg !93
  store i16 %50, ptr %51, align 2, !dbg !94, !tbaa !90
  %52 = or disjoint i64 %26, 5, !dbg !95
  %53 = getelementptr inbounds i16, ptr %1, i64 %52, !dbg !89
  %54 = load i16, ptr %53, align 2, !dbg !89, !tbaa !90
  %55 = add i16 %54, -2, !dbg !92
  %56 = getelementptr inbounds i16, ptr %0, i64 %52, !dbg !93
  store i16 %55, ptr %56, align 2, !dbg !94, !tbaa !90
  %57 = or disjoint i64 %26, 6, !dbg !95
  %58 = getelementptr inbounds i16, ptr %1, i64 %57, !dbg !89
  %59 = load i16, ptr %58, align 2, !dbg !89, !tbaa !90
  %60 = add i16 %59, -2, !dbg !92
  %61 = getelementptr inbounds i16, ptr %0, i64 %57, !dbg !93
  store i16 %60, ptr %61, align 2, !dbg !94, !tbaa !90
  %62 = or disjoint i64 %26, 7, !dbg !95
  %63 = getelementptr inbounds i16, ptr %1, i64 %62, !dbg !89
  %64 = load i16, ptr %63, align 2, !dbg !89, !tbaa !90
  %65 = add i16 %64, -2, !dbg !92
  %66 = getelementptr inbounds i16, ptr %0, i64 %62, !dbg !93
  store i16 %65, ptr %66, align 2, !dbg !94, !tbaa !90
  %67 = add nuw nsw i64 %26, 8, !dbg !95
  %68 = add i64 %27, 8, !dbg !88
  %69 = icmp eq i64 %68, %10, !dbg !88
  br i1 %69, label %11, label %25, !dbg !88, !llvm.loop !98
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n20_scalable_fixedPtPKti(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !101 {
  %4 = icmp sgt i32 %2, 0, !dbg !102
  br i1 %4, label %5, label %22, !dbg !103

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !102
  %7 = icmp ult i32 %2, 8, !dbg !103
  br i1 %7, label %20, label %8, !dbg !103

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !103
  br label %10, !dbg !103

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !104
  %12 = getelementptr inbounds i16, ptr %1, i64 %11, !dbg !105
  %13 = load <8 x i16>, ptr %12, align 2, !dbg !105, !tbaa !90
  %14 = or <8 x i16> %13, <i16 -32768, i16 -32768, i16 -32768, i16 -32768, i16 -32768, i16 -32768, i16 -32768, i16 -32768>, !dbg !106
  %15 = getelementptr inbounds i16, ptr %0, i64 %11, !dbg !107
  store <8 x i16> %14, ptr %15, align 2, !dbg !108, !tbaa !90
  %16 = add nuw i64 %11, 8, !dbg !104
  %17 = icmp eq i64 %16, %9, !dbg !104
  br i1 %17, label %18, label %10, !dbg !104, !llvm.loop !109

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !103
  br i1 %19, label %22, label %20, !dbg !103

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !103

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !111

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i16, ptr %1, i64 %24, !dbg !105
  %26 = load i16, ptr %25, align 2, !dbg !105, !tbaa !90
  %27 = or i16 %26, -32768, !dbg !106
  %28 = getelementptr inbounds i16, ptr %0, i64 %24, !dbg !107
  store i16 %27, ptr %28, align 2, !dbg !108, !tbaa !90
  %29 = add nuw nsw i64 %24, 1, !dbg !104
  %30 = icmp eq i64 %29, %6, !dbg !102
  br i1 %30, label %22, label %23, !dbg !103, !llvm.loop !112
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n20_predicatePiPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !113 {
  %4 = icmp sgt i32 %2, 0, !dbg !114
  br i1 %4, label %5, label %24, !dbg !115

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !114
  %7 = add nuw nsw i64 %6, 7, !dbg !115
  %8 = and i64 %7, 4294967288, !dbg !115
  %9 = add nsw i64 %6, -1, !dbg !115
  %10 = insertelement <8 x i64> poison, i64 %9, i64 0, !dbg !115
  %11 = shufflevector <8 x i64> %10, <8 x i64> poison, <8 x i32> zeroinitializer, !dbg !115
  br label %12, !dbg !115

12:                                               ; preds = %12, %5
  %13 = phi i64 [ 0, %5 ], [ %22, %12 ], !dbg !116
  %14 = insertelement <8 x i64> poison, i64 %13, i64 0, !dbg !115
  %15 = shufflevector <8 x i64> %14, <8 x i64> poison, <8 x i32> zeroinitializer, !dbg !115
  %16 = or disjoint <8 x i64> %15, <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, !dbg !115
  %17 = icmp ule <8 x i64> %16, %11
  %18 = getelementptr inbounds i32, ptr %1, i64 %13, !dbg !117
  %19 = tail call <8 x i32> @llvm.masked.load.v8i32.p0(ptr %18, i32 4, <8 x i1> %17, <8 x i32> poison), !dbg !117, !tbaa !15
  %20 = xor <8 x i32> %19, <i32 85, i32 85, i32 85, i32 85, i32 85, i32 85, i32 85, i32 85>, !dbg !118
  %21 = getelementptr inbounds i32, ptr %0, i64 %13, !dbg !119
  tail call void @llvm.masked.store.v8i32.p0(<8 x i32> %20, ptr %21, i32 4, <8 x i1> %17), !dbg !120, !tbaa !15
  %22 = add i64 %13, 8, !dbg !116
  %23 = icmp eq i64 %22, %8, !dbg !116
  br i1 %23, label %24, label %12, !dbg !116, !llvm.loop !121

24:                                               ; preds = %12, %3
  ret void, !dbg !123
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n20_distributePiS_PKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !124 {
  %5 = icmp sgt i32 %3, 1, !dbg !125
  br i1 %5, label %6, label %32, !dbg !126

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !125
  %8 = load i32, ptr %1, align 4
  %9 = add nsw i64 %7, -1, !dbg !126
  %10 = add nsw i64 %7, -2, !dbg !126
  %11 = and i64 %9, 3, !dbg !126
  %12 = icmp ult i64 %10, 3, !dbg !126
  br i1 %12, label %15, label %13, !dbg !126

13:                                               ; preds = %6
  %14 = and i64 %9, -4, !dbg !126
  br label %33, !dbg !126

15:                                               ; preds = %33, %6
  %16 = phi i32 [ %8, %6 ], [ %63, %33 ]
  %17 = phi i64 [ 1, %6 ], [ %64, %33 ]
  %18 = icmp eq i64 %11, 0, !dbg !126
  br i1 %18, label %32, label %19, !dbg !126

19:                                               ; preds = %15, %19
  %20 = phi i32 [ %28, %19 ], [ %16, %15 ]
  %21 = phi i64 [ %29, %19 ], [ %17, %15 ]
  %22 = phi i64 [ %30, %19 ], [ 0, %15 ]
  %23 = getelementptr inbounds i32, ptr %2, i64 %21, !dbg !127
  %24 = load i32, ptr %23, align 4, !dbg !127, !tbaa !15
  %25 = shl nsw i32 %24, 1, !dbg !128
  %26 = getelementptr inbounds i32, ptr %0, i64 %21, !dbg !129
  store i32 %25, ptr %26, align 4, !dbg !130, !tbaa !15
  %27 = getelementptr i32, ptr %1, i64 %21, !dbg !131
  %28 = add nsw i32 %20, %24, !dbg !132
  store i32 %28, ptr %27, align 4, !dbg !133, !tbaa !15
  %29 = add nuw nsw i64 %21, 1, !dbg !134
  %30 = add i64 %22, 1, !dbg !126
  %31 = icmp eq i64 %30, %11, !dbg !126
  br i1 %31, label %32, label %19, !dbg !126, !llvm.loop !135

32:                                               ; preds = %15, %19, %4
  ret void, !dbg !136

33:                                               ; preds = %33, %13
  %34 = phi i32 [ %8, %13 ], [ %63, %33 ]
  %35 = phi i64 [ 1, %13 ], [ %64, %33 ]
  %36 = phi i64 [ 0, %13 ], [ %65, %33 ]
  %37 = getelementptr inbounds i32, ptr %2, i64 %35, !dbg !127
  %38 = load i32, ptr %37, align 4, !dbg !127, !tbaa !15
  %39 = shl nsw i32 %38, 1, !dbg !128
  %40 = getelementptr inbounds i32, ptr %0, i64 %35, !dbg !129
  store i32 %39, ptr %40, align 4, !dbg !130, !tbaa !15
  %41 = getelementptr i32, ptr %1, i64 %35, !dbg !131
  %42 = add nsw i32 %34, %38, !dbg !132
  store i32 %42, ptr %41, align 4, !dbg !133, !tbaa !15
  %43 = add nuw nsw i64 %35, 1, !dbg !134
  %44 = getelementptr inbounds i32, ptr %2, i64 %43, !dbg !127
  %45 = load i32, ptr %44, align 4, !dbg !127, !tbaa !15
  %46 = shl nsw i32 %45, 1, !dbg !128
  %47 = getelementptr inbounds i32, ptr %0, i64 %43, !dbg !129
  store i32 %46, ptr %47, align 4, !dbg !130, !tbaa !15
  %48 = getelementptr i32, ptr %1, i64 %43, !dbg !131
  %49 = add nsw i32 %42, %45, !dbg !132
  store i32 %49, ptr %48, align 4, !dbg !133, !tbaa !15
  %50 = add nuw nsw i64 %35, 2, !dbg !134
  %51 = getelementptr inbounds i32, ptr %2, i64 %50, !dbg !127
  %52 = load i32, ptr %51, align 4, !dbg !127, !tbaa !15
  %53 = shl nsw i32 %52, 1, !dbg !128
  %54 = getelementptr inbounds i32, ptr %0, i64 %50, !dbg !129
  store i32 %53, ptr %54, align 4, !dbg !130, !tbaa !15
  %55 = getelementptr i32, ptr %1, i64 %50, !dbg !131
  %56 = add nsw i32 %49, %52, !dbg !132
  store i32 %56, ptr %55, align 4, !dbg !133, !tbaa !15
  %57 = add nuw nsw i64 %35, 3, !dbg !134
  %58 = getelementptr inbounds i32, ptr %2, i64 %57, !dbg !127
  %59 = load i32, ptr %58, align 4, !dbg !127, !tbaa !15
  %60 = shl nsw i32 %59, 1, !dbg !128
  %61 = getelementptr inbounds i32, ptr %0, i64 %57, !dbg !129
  store i32 %60, ptr %61, align 4, !dbg !130, !tbaa !15
  %62 = getelementptr i32, ptr %1, i64 %57, !dbg !131
  %63 = add nsw i32 %56, %59, !dbg !132
  store i32 %63, ptr %62, align 4, !dbg !133, !tbaa !15
  %64 = add nuw nsw i64 %35, 4, !dbg !134
  %65 = add i64 %36, 4, !dbg !126
  %66 = icmp eq i64 %65, %14, !dbg !126
  br i1 %66, label %15, label %33, !dbg !126, !llvm.loop !137
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <8 x i32> @llvm.masked.load.v8i32.p0(ptr nocapture, i32 immarg, <8 x i1>, <8 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.masked.store.v8i32.p0(<8 x i32>, ptr nocapture, i32 immarg, <8 x i1>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n20_pragmas_restrict.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n20_maybe_alias", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 21, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 6, column: 26, scope: !8)
!14 = !DILocation(line: 6, column: 38, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 6, column: 43, scope: !8)
!20 = !DILocation(line: 6, column: 31, scope: !8)
!21 = !DILocation(line: 6, column: 36, scope: !8)
!22 = distinct !{!22, !12, !23, !24, !25, !26}
!23 = !DILocation(line: 6, column: 45, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = distinct !{!27, !28}
!28 = !{!"llvm.loop.unroll.disable"}
!29 = !DILocation(line: 7, column: 1, scope: !8)
!30 = distinct !{!30, !12, !23, !24, !25}
!31 = distinct !DISubprogram(name: "n20_restrict", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 10, column: 21, scope: !31)
!33 = !DILocation(line: 10, column: 3, scope: !31)
!34 = !DILocation(line: 10, column: 26, scope: !31)
!35 = !DILocation(line: 10, column: 38, scope: !31)
!36 = !DILocation(line: 10, column: 43, scope: !31)
!37 = !DILocation(line: 10, column: 31, scope: !31)
!38 = !DILocation(line: 10, column: 36, scope: !31)
!39 = distinct !{!39, !33, !40, !24, !25, !26}
!40 = !DILocation(line: 10, column: 45, scope: !31)
!41 = !DILocation(line: 11, column: 1, scope: !31)
!42 = distinct !{!42, !33, !40, !24, !26, !25}
!43 = distinct !DISubprogram(name: "n20_width16", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = !DILocation(line: 15, column: 21, scope: !43)
!45 = !DILocation(line: 15, column: 3, scope: !43)
!46 = !DILocation(line: 15, column: 26, scope: !43)
!47 = !DILocation(line: 15, column: 46, scope: !43)
!48 = !{!17, !17, i64 0}
!49 = !DILocation(line: 15, column: 51, scope: !43)
!50 = !DILocation(line: 15, column: 55, scope: !43)
!51 = !DILocation(line: 15, column: 31, scope: !43)
!52 = !DILocation(line: 15, column: 36, scope: !43)
!53 = distinct !{!53, !45, !54, !24, !25, !26}
!54 = !DILocation(line: 15, column: 58, scope: !43)
!55 = !DILocation(line: 16, column: 1, scope: !43)
!56 = distinct !{!56, !45, !54, !24, !26, !25}
!57 = distinct !DISubprogram(name: "n20_width16_i64", scope: !1, file: !1, line: 18, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = !DILocation(line: 22, column: 21, scope: !57)
!59 = !DILocation(line: 22, column: 3, scope: !57)
!60 = !DILocation(line: 22, column: 26, scope: !57)
!61 = !DILocation(line: 22, column: 38, scope: !57)
!62 = !{!63, !63, i64 0}
!63 = !{!"long", !17, i64 0}
!64 = !DILocation(line: 22, column: 43, scope: !57)
!65 = !DILocation(line: 22, column: 47, scope: !57)
!66 = !DILocation(line: 22, column: 31, scope: !57)
!67 = !DILocation(line: 22, column: 36, scope: !57)
!68 = distinct !{!68, !59, !69, !24, !25, !26}
!69 = !DILocation(line: 22, column: 49, scope: !57)
!70 = !DILocation(line: 23, column: 1, scope: !57)
!71 = distinct !{!71, !59, !69, !24, !26, !25}
!72 = distinct !DISubprogram(name: "n20_interleave4", scope: !1, file: !1, line: 25, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 28, column: 21, scope: !72)
!74 = !DILocation(line: 28, column: 3, scope: !72)
!75 = !DILocation(line: 28, column: 26, scope: !72)
!76 = !DILocation(line: 28, column: 38, scope: !72)
!77 = !{!78, !78, i64 0}
!78 = !{!"float", !17, i64 0}
!79 = !DILocation(line: 28, column: 43, scope: !72)
!80 = !DILocation(line: 28, column: 31, scope: !72)
!81 = !DILocation(line: 28, column: 36, scope: !72)
!82 = distinct !{!82, !74, !83, !24, !25, !26}
!83 = !DILocation(line: 28, column: 45, scope: !72)
!84 = !DILocation(line: 29, column: 1, scope: !72)
!85 = distinct !{!85, !74, !83, !24, !26, !25}
!86 = distinct !DISubprogram(name: "n20_disable", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = !DILocation(line: 33, column: 21, scope: !86)
!88 = !DILocation(line: 33, column: 3, scope: !86)
!89 = !DILocation(line: 33, column: 46, scope: !86)
!90 = !{!91, !91, i64 0}
!91 = !{!"short", !17, i64 0}
!92 = !DILocation(line: 33, column: 51, scope: !86)
!93 = !DILocation(line: 33, column: 31, scope: !86)
!94 = !DILocation(line: 33, column: 36, scope: !86)
!95 = !DILocation(line: 33, column: 26, scope: !86)
!96 = distinct !{!96, !28}
!97 = !DILocation(line: 34, column: 1, scope: !86)
!98 = distinct !{!98, !88, !99, !24, !100}
!99 = !DILocation(line: 33, column: 54, scope: !86)
!100 = !{!"llvm.loop.vectorize.width", i32 1}
!101 = distinct !DISubprogram(name: "n20_scalable_fixed", scope: !1, file: !1, line: 36, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = !DILocation(line: 39, column: 21, scope: !101)
!103 = !DILocation(line: 39, column: 3, scope: !101)
!104 = !DILocation(line: 39, column: 26, scope: !101)
!105 = !DILocation(line: 39, column: 47, scope: !101)
!106 = !DILocation(line: 39, column: 52, scope: !101)
!107 = !DILocation(line: 39, column: 31, scope: !101)
!108 = !DILocation(line: 39, column: 36, scope: !101)
!109 = distinct !{!109, !103, !110, !24, !25, !26}
!110 = !DILocation(line: 39, column: 61, scope: !101)
!111 = !DILocation(line: 40, column: 1, scope: !101)
!112 = distinct !{!112, !103, !110, !24, !26, !25}
!113 = distinct !DISubprogram(name: "n20_predicate", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!114 = !DILocation(line: 44, column: 21, scope: !113)
!115 = !DILocation(line: 44, column: 3, scope: !113)
!116 = !DILocation(line: 44, column: 26, scope: !113)
!117 = !DILocation(line: 44, column: 38, scope: !113)
!118 = !DILocation(line: 44, column: 43, scope: !113)
!119 = !DILocation(line: 44, column: 31, scope: !113)
!120 = !DILocation(line: 44, column: 36, scope: !113)
!121 = distinct !{!121, !115, !122, !24, !25, !26}
!122 = !DILocation(line: 44, column: 45, scope: !113)
!123 = !DILocation(line: 45, column: 1, scope: !113)
!124 = distinct !DISubprogram(name: "n20_distribute", scope: !1, file: !1, line: 47, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!125 = !DILocation(line: 50, column: 21, scope: !124)
!126 = !DILocation(line: 50, column: 3, scope: !124)
!127 = !DILocation(line: 51, column: 12, scope: !124)
!128 = !DILocation(line: 51, column: 17, scope: !124)
!129 = !DILocation(line: 51, column: 5, scope: !124)
!130 = !DILocation(line: 51, column: 10, scope: !124)
!131 = !DILocation(line: 52, column: 12, scope: !124)
!132 = !DILocation(line: 52, column: 21, scope: !124)
!133 = !DILocation(line: 52, column: 10, scope: !124)
!134 = !DILocation(line: 50, column: 26, scope: !124)
!135 = distinct !{!135, !28}
!136 = !DILocation(line: 54, column: 1, scope: !124)
!137 = distinct !{!137, !126, !138, !24, !139}
!138 = !DILocation(line: 53, column: 3, scope: !124)
!139 = !{!"llvm.loop.distribute.enable", i1 true}
