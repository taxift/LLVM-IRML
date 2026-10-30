; ModuleID = 't08_if_constexpr_kernels.cpp'
source_filename = "t08_if_constexpr_kernels.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z6kernelIaEvPT_PKS0_S3_m = comdat any

$_Z6reduceIaEDaPKT_m = comdat any

$_Z9type_nameIaEPKcv = comdat any

$_Z6kernelIsEvPT_PKS0_S3_m = comdat any

$_Z6reduceIsEDaPKT_m = comdat any

$_Z9type_nameIsEPKcv = comdat any

$_Z6kernelIiEvPT_PKS0_S3_m = comdat any

$_Z6reduceIiEDaPKT_m = comdat any

$_Z9type_nameIiEPKcv = comdat any

$_Z6kernelIlEvPT_PKS0_S3_m = comdat any

$_Z6reduceIlEDaPKT_m = comdat any

$_Z9type_nameIlEPKcv = comdat any

$_Z6kernelIfEvPT_PKS0_S3_m = comdat any

$_Z6reduceIfEDaPKT_m = comdat any

$_Z9type_nameIfEPKcv = comdat any

$_Z6kernelIdEvPT_PKS0_S3_m = comdat any

$_Z6reduceIdEDaPKT_m = comdat any

$_Z9type_nameIdEPKcv = comdat any

@.str = private unnamed_addr constant [3 x i8] c"i8\00", align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"i16\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"i32\00", align 1
@.str.3 = private unnamed_addr constant [4 x i8] c"i64\00", align 1
@.str.4 = private unnamed_addr constant [4 x i8] c"f32\00", align 1
@.str.5 = private unnamed_addr constant [4 x i8] c"f64\00", align 1
@reltable._Z8t08_namei = private unnamed_addr constant [5 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str to i64), i64 ptrtoint (ptr @reltable._Z8t08_namei to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.1 to i64), i64 ptrtoint (ptr @reltable._Z8t08_namei to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.2 to i64), i64 ptrtoint (ptr @reltable._Z8t08_namei to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.3 to i64), i64 ptrtoint (ptr @reltable._Z8t08_namei to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.4 to i64), i64 ptrtoint (ptr @reltable._Z8t08_namei to i64)) to i32)], align 4

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z6kernelIaEvPT_PKS0_S3_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noalias noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !8 {
  %5 = icmp eq i64 %3, 0, !dbg !11
  br i1 %5, label %44, label %6, !dbg !12

6:                                                ; preds = %4
  %7 = icmp ult i64 %3, 16, !dbg !12
  br i1 %7, label %42, label %8, !dbg !12

8:                                                ; preds = %6
  %9 = icmp ult i64 %3, 32, !dbg !12
  br i1 %9, label %27, label %10, !dbg !12

10:                                               ; preds = %8
  %11 = and i64 %3, -32, !dbg !12
  br label %12, !dbg !12

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %20, %12 ], !dbg !13
  %14 = getelementptr inbounds i8, ptr %1, i64 %13, !dbg !14
  %15 = load <32 x i8>, ptr %14, align 1, !dbg !14, !tbaa !15
  %16 = getelementptr inbounds i8, ptr %2, i64 %13, !dbg !18
  %17 = load <32 x i8>, ptr %16, align 1, !dbg !18, !tbaa !15
  %18 = tail call <32 x i8> @llvm.sadd.sat.v32i8(<32 x i8> %15, <32 x i8> %17), !dbg !19
  %19 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !20
  store <32 x i8> %18, ptr %19, align 1, !dbg !21, !tbaa !15
  %20 = add nuw i64 %13, 32, !dbg !13
  %21 = icmp eq i64 %20, %11, !dbg !13
  br i1 %21, label %22, label %12, !dbg !13, !llvm.loop !22

22:                                               ; preds = %12
  %23 = icmp eq i64 %11, %3, !dbg !12
  br i1 %23, label %44, label %24, !dbg !12

24:                                               ; preds = %22
  %25 = and i64 %3, 16, !dbg !12
  %26 = icmp eq i64 %25, 0, !dbg !12
  br i1 %26, label %42, label %27, !dbg !12

27:                                               ; preds = %8, %24
  %28 = phi i64 [ %11, %24 ], [ 0, %8 ]
  %29 = and i64 %3, -16, !dbg !12
  br label %30, !dbg !12

30:                                               ; preds = %30, %27
  %31 = phi i64 [ %28, %27 ], [ %38, %30 ], !dbg !13
  %32 = getelementptr inbounds i8, ptr %1, i64 %31, !dbg !14
  %33 = load <16 x i8>, ptr %32, align 1, !dbg !14, !tbaa !15
  %34 = getelementptr inbounds i8, ptr %2, i64 %31, !dbg !18
  %35 = load <16 x i8>, ptr %34, align 1, !dbg !18, !tbaa !15
  %36 = tail call <16 x i8> @llvm.sadd.sat.v16i8(<16 x i8> %33, <16 x i8> %35), !dbg !19
  %37 = getelementptr inbounds i8, ptr %0, i64 %31, !dbg !20
  store <16 x i8> %36, ptr %37, align 1, !dbg !21, !tbaa !15
  %38 = add nuw i64 %31, 16, !dbg !13
  %39 = icmp eq i64 %38, %29, !dbg !13
  br i1 %39, label %40, label %30, !dbg !13, !llvm.loop !27

40:                                               ; preds = %30
  %41 = icmp eq i64 %29, %3, !dbg !12
  br i1 %41, label %44, label %42, !dbg !12

42:                                               ; preds = %6, %24, %40
  %43 = phi i64 [ 0, %6 ], [ %11, %24 ], [ %29, %40 ]
  br label %45, !dbg !12

44:                                               ; preds = %45, %22, %40, %4
  ret void, !dbg !28

45:                                               ; preds = %42, %45
  %46 = phi i64 [ %53, %45 ], [ %43, %42 ]
  %47 = getelementptr inbounds i8, ptr %1, i64 %46, !dbg !14
  %48 = load i8, ptr %47, align 1, !dbg !14, !tbaa !15
  %49 = getelementptr inbounds i8, ptr %2, i64 %46, !dbg !18
  %50 = load i8, ptr %49, align 1, !dbg !18, !tbaa !15
  %51 = tail call i8 @llvm.sadd.sat.i8(i8 %48, i8 %50), !dbg !19
  %52 = getelementptr inbounds i8, ptr %0, i64 %46, !dbg !20
  store i8 %51, ptr %52, align 1, !dbg !21, !tbaa !15
  %53 = add nuw i64 %46, 1, !dbg !13
  %54 = icmp eq i64 %53, %3, !dbg !11
  br i1 %54, label %44, label %45, !dbg !12, !llvm.loop !29
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_Z6reduceIaEDaPKT_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !30 {
  %3 = icmp eq i64 %1, 0, !dbg !31
  br i1 %3, label %23, label %4, !dbg !32

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 4, !dbg !32
  br i1 %5, label %20, label %6, !dbg !32

6:                                                ; preds = %4
  %7 = and i64 %1, -4, !dbg !32
  br label %8, !dbg !32

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %15, %8 ], !dbg !33
  %10 = phi <4 x i64> [ zeroinitializer, %6 ], [ %14, %8 ]
  %11 = getelementptr inbounds i8, ptr %0, i64 %9, !dbg !34
  %12 = load <4 x i8>, ptr %11, align 1, !dbg !34, !tbaa !15
  %13 = sext <4 x i8> %12 to <4 x i64>, !dbg !34
  %14 = add <4 x i64> %10, %13, !dbg !35
  %15 = add nuw i64 %9, 4, !dbg !33
  %16 = icmp eq i64 %15, %7, !dbg !33
  br i1 %16, label %17, label %8, !dbg !33, !llvm.loop !36

17:                                               ; preds = %8
  %18 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %14), !dbg !32
  %19 = icmp eq i64 %7, %1, !dbg !32
  br i1 %19, label %23, label %20, !dbg !32

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %7, %17 ]
  %22 = phi i64 [ 0, %4 ], [ %18, %17 ]
  br label %25, !dbg !32

23:                                               ; preds = %25, %17, %2
  %24 = phi i64 [ 0, %2 ], [ %18, %17 ], [ %31, %25 ], !dbg !38
  ret i64 %24, !dbg !39

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %32, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %31, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i8, ptr %0, i64 %26, !dbg !34
  %29 = load i8, ptr %28, align 1, !dbg !34, !tbaa !15
  %30 = sext i8 %29 to i64, !dbg !34
  %31 = add nsw i64 %27, %30, !dbg !35
  %32 = add nuw i64 %26, 1, !dbg !33
  %33 = icmp eq i64 %32, %1, !dbg !31
  br i1 %33, label %23, label %25, !dbg !32, !llvm.loop !40
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef ptr @_Z9type_nameIaEPKcv() local_unnamed_addr #0 comdat !dbg !41 {
  ret ptr @.str, !dbg !42
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z6kernelIsEvPT_PKS0_S3_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noalias noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !43 {
  %5 = icmp eq i64 %3, 0, !dbg !44
  br i1 %5, label %44, label %6, !dbg !45

6:                                                ; preds = %4
  %7 = icmp ult i64 %3, 8, !dbg !45
  br i1 %7, label %42, label %8, !dbg !45

8:                                                ; preds = %6
  %9 = icmp ult i64 %3, 16, !dbg !45
  br i1 %9, label %27, label %10, !dbg !45

10:                                               ; preds = %8
  %11 = and i64 %3, -16, !dbg !45
  br label %12, !dbg !45

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %20, %12 ], !dbg !46
  %14 = getelementptr inbounds i16, ptr %1, i64 %13, !dbg !47
  %15 = load <16 x i16>, ptr %14, align 2, !dbg !47, !tbaa !48
  %16 = getelementptr inbounds i16, ptr %2, i64 %13, !dbg !50
  %17 = load <16 x i16>, ptr %16, align 2, !dbg !50, !tbaa !48
  %18 = tail call <16 x i16> @llvm.sadd.sat.v16i16(<16 x i16> %15, <16 x i16> %17), !dbg !51
  %19 = getelementptr inbounds i16, ptr %0, i64 %13, !dbg !52
  store <16 x i16> %18, ptr %19, align 2, !dbg !53, !tbaa !48
  %20 = add nuw i64 %13, 16, !dbg !46
  %21 = icmp eq i64 %20, %11, !dbg !46
  br i1 %21, label %22, label %12, !dbg !46, !llvm.loop !54

22:                                               ; preds = %12
  %23 = icmp eq i64 %11, %3, !dbg !45
  br i1 %23, label %44, label %24, !dbg !45

24:                                               ; preds = %22
  %25 = and i64 %3, 8, !dbg !45
  %26 = icmp eq i64 %25, 0, !dbg !45
  br i1 %26, label %42, label %27, !dbg !45

27:                                               ; preds = %8, %24
  %28 = phi i64 [ %11, %24 ], [ 0, %8 ]
  %29 = and i64 %3, -8, !dbg !45
  br label %30, !dbg !45

30:                                               ; preds = %30, %27
  %31 = phi i64 [ %28, %27 ], [ %38, %30 ], !dbg !46
  %32 = getelementptr inbounds i16, ptr %1, i64 %31, !dbg !47
  %33 = load <8 x i16>, ptr %32, align 2, !dbg !47, !tbaa !48
  %34 = getelementptr inbounds i16, ptr %2, i64 %31, !dbg !50
  %35 = load <8 x i16>, ptr %34, align 2, !dbg !50, !tbaa !48
  %36 = tail call <8 x i16> @llvm.sadd.sat.v8i16(<8 x i16> %33, <8 x i16> %35), !dbg !51
  %37 = getelementptr inbounds i16, ptr %0, i64 %31, !dbg !52
  store <8 x i16> %36, ptr %37, align 2, !dbg !53, !tbaa !48
  %38 = add nuw i64 %31, 8, !dbg !46
  %39 = icmp eq i64 %38, %29, !dbg !46
  br i1 %39, label %40, label %30, !dbg !46, !llvm.loop !56

40:                                               ; preds = %30
  %41 = icmp eq i64 %29, %3, !dbg !45
  br i1 %41, label %44, label %42, !dbg !45

42:                                               ; preds = %6, %24, %40
  %43 = phi i64 [ 0, %6 ], [ %11, %24 ], [ %29, %40 ]
  br label %45, !dbg !45

44:                                               ; preds = %45, %22, %40, %4
  ret void, !dbg !57

45:                                               ; preds = %42, %45
  %46 = phi i64 [ %53, %45 ], [ %43, %42 ]
  %47 = getelementptr inbounds i16, ptr %1, i64 %46, !dbg !47
  %48 = load i16, ptr %47, align 2, !dbg !47, !tbaa !48
  %49 = getelementptr inbounds i16, ptr %2, i64 %46, !dbg !50
  %50 = load i16, ptr %49, align 2, !dbg !50, !tbaa !48
  %51 = tail call i16 @llvm.sadd.sat.i16(i16 %48, i16 %50), !dbg !51
  %52 = getelementptr inbounds i16, ptr %0, i64 %46, !dbg !52
  store i16 %51, ptr %52, align 2, !dbg !53, !tbaa !48
  %53 = add nuw i64 %46, 1, !dbg !46
  %54 = icmp eq i64 %53, %3, !dbg !44
  br i1 %54, label %44, label %45, !dbg !45, !llvm.loop !58
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_Z6reduceIsEDaPKT_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !59 {
  %3 = icmp eq i64 %1, 0, !dbg !60
  br i1 %3, label %23, label %4, !dbg !61

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 4, !dbg !61
  br i1 %5, label %20, label %6, !dbg !61

6:                                                ; preds = %4
  %7 = and i64 %1, -4, !dbg !61
  br label %8, !dbg !61

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %15, %8 ], !dbg !62
  %10 = phi <4 x i64> [ zeroinitializer, %6 ], [ %14, %8 ]
  %11 = getelementptr inbounds i16, ptr %0, i64 %9, !dbg !63
  %12 = load <4 x i16>, ptr %11, align 2, !dbg !63, !tbaa !48
  %13 = sext <4 x i16> %12 to <4 x i64>, !dbg !63
  %14 = add <4 x i64> %10, %13, !dbg !64
  %15 = add nuw i64 %9, 4, !dbg !62
  %16 = icmp eq i64 %15, %7, !dbg !62
  br i1 %16, label %17, label %8, !dbg !62, !llvm.loop !65

17:                                               ; preds = %8
  %18 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %14), !dbg !61
  %19 = icmp eq i64 %7, %1, !dbg !61
  br i1 %19, label %23, label %20, !dbg !61

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %7, %17 ]
  %22 = phi i64 [ 0, %4 ], [ %18, %17 ]
  br label %25, !dbg !61

23:                                               ; preds = %25, %17, %2
  %24 = phi i64 [ 0, %2 ], [ %18, %17 ], [ %31, %25 ], !dbg !67
  ret i64 %24, !dbg !68

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %32, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %31, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i16, ptr %0, i64 %26, !dbg !63
  %29 = load i16, ptr %28, align 2, !dbg !63, !tbaa !48
  %30 = sext i16 %29 to i64, !dbg !63
  %31 = add nsw i64 %27, %30, !dbg !64
  %32 = add nuw i64 %26, 1, !dbg !62
  %33 = icmp eq i64 %32, %1, !dbg !60
  br i1 %33, label %23, label %25, !dbg !61, !llvm.loop !69
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef ptr @_Z9type_nameIsEPKcv() local_unnamed_addr #0 comdat !dbg !70 {
  ret ptr @.str.1, !dbg !71
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z6kernelIiEvPT_PKS0_S3_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noalias noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !72 {
  %5 = icmp eq i64 %3, 0, !dbg !73
  br i1 %5, label %25, label %6, !dbg !74

6:                                                ; preds = %4
  %7 = icmp ult i64 %3, 8, !dbg !74
  br i1 %7, label %23, label %8, !dbg !74

8:                                                ; preds = %6
  %9 = and i64 %3, -8, !dbg !74
  br label %10, !dbg !74

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %19, %10 ], !dbg !75
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !76
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !76, !tbaa !77
  %14 = getelementptr inbounds i32, ptr %2, i64 %11, !dbg !79
  %15 = load <8 x i32>, ptr %14, align 4, !dbg !79, !tbaa !77
  %16 = add nsw <8 x i32> %15, %13, !dbg !80
  %17 = ashr <8 x i32> %16, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !81
  %18 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !82
  store <8 x i32> %17, ptr %18, align 4, !dbg !83, !tbaa !77
  %19 = add nuw i64 %11, 8, !dbg !75
  %20 = icmp eq i64 %19, %9, !dbg !75
  br i1 %20, label %21, label %10, !dbg !75, !llvm.loop !84

21:                                               ; preds = %10
  %22 = icmp eq i64 %9, %3, !dbg !74
  br i1 %22, label %25, label %23, !dbg !74

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %9, %21 ]
  br label %26, !dbg !74

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !86

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %35, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds i32, ptr %1, i64 %27, !dbg !76
  %29 = load i32, ptr %28, align 4, !dbg !76, !tbaa !77
  %30 = getelementptr inbounds i32, ptr %2, i64 %27, !dbg !79
  %31 = load i32, ptr %30, align 4, !dbg !79, !tbaa !77
  %32 = add nsw i32 %31, %29, !dbg !80
  %33 = ashr i32 %32, 1, !dbg !81
  %34 = getelementptr inbounds i32, ptr %0, i64 %27, !dbg !82
  store i32 %33, ptr %34, align 4, !dbg !83, !tbaa !77
  %35 = add nuw i64 %27, 1, !dbg !75
  %36 = icmp eq i64 %35, %3, !dbg !73
  br i1 %36, label %25, label %26, !dbg !74, !llvm.loop !87
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_Z6reduceIiEDaPKT_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !88 {
  %3 = icmp eq i64 %1, 0, !dbg !89
  br i1 %3, label %23, label %4, !dbg !90

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 4, !dbg !90
  br i1 %5, label %20, label %6, !dbg !90

6:                                                ; preds = %4
  %7 = and i64 %1, -4, !dbg !90
  br label %8, !dbg !90

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %15, %8 ], !dbg !91
  %10 = phi <4 x i64> [ zeroinitializer, %6 ], [ %14, %8 ]
  %11 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !92
  %12 = load <4 x i32>, ptr %11, align 4, !dbg !92, !tbaa !77
  %13 = sext <4 x i32> %12 to <4 x i64>, !dbg !92
  %14 = add <4 x i64> %10, %13, !dbg !93
  %15 = add nuw i64 %9, 4, !dbg !91
  %16 = icmp eq i64 %15, %7, !dbg !91
  br i1 %16, label %17, label %8, !dbg !91, !llvm.loop !94

17:                                               ; preds = %8
  %18 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %14), !dbg !90
  %19 = icmp eq i64 %7, %1, !dbg !90
  br i1 %19, label %23, label %20, !dbg !90

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %7, %17 ]
  %22 = phi i64 [ 0, %4 ], [ %18, %17 ]
  br label %25, !dbg !90

23:                                               ; preds = %25, %17, %2
  %24 = phi i64 [ 0, %2 ], [ %18, %17 ], [ %31, %25 ], !dbg !96
  ret i64 %24, !dbg !97

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %32, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %31, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i32, ptr %0, i64 %26, !dbg !92
  %29 = load i32, ptr %28, align 4, !dbg !92, !tbaa !77
  %30 = sext i32 %29 to i64, !dbg !92
  %31 = add nsw i64 %27, %30, !dbg !93
  %32 = add nuw i64 %26, 1, !dbg !91
  %33 = icmp eq i64 %32, %1, !dbg !89
  br i1 %33, label %23, label %25, !dbg !90, !llvm.loop !98
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef ptr @_Z9type_nameIiEPKcv() local_unnamed_addr #0 comdat !dbg !99 {
  ret ptr @.str.2, !dbg !100
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z6kernelIlEvPT_PKS0_S3_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noalias noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !101 {
  %5 = icmp eq i64 %3, 0, !dbg !102
  br i1 %5, label %25, label %6, !dbg !103

6:                                                ; preds = %4
  %7 = icmp ult i64 %3, 4, !dbg !103
  br i1 %7, label %23, label %8, !dbg !103

8:                                                ; preds = %6
  %9 = and i64 %3, -4, !dbg !103
  br label %10, !dbg !103

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %19, %10 ], !dbg !104
  %12 = getelementptr inbounds i64, ptr %1, i64 %11, !dbg !105
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !105, !tbaa !106
  %14 = getelementptr inbounds i64, ptr %2, i64 %11, !dbg !108
  %15 = load <4 x i64>, ptr %14, align 8, !dbg !108, !tbaa !106
  %16 = shl <4 x i64> %15, <i64 3, i64 3, i64 3, i64 3>, !dbg !109
  %17 = xor <4 x i64> %16, %13, !dbg !110
  %18 = getelementptr inbounds i64, ptr %0, i64 %11, !dbg !111
  store <4 x i64> %17, ptr %18, align 8, !dbg !112, !tbaa !106
  %19 = add nuw i64 %11, 4, !dbg !104
  %20 = icmp eq i64 %19, %9, !dbg !104
  br i1 %20, label %21, label %10, !dbg !104, !llvm.loop !113

21:                                               ; preds = %10
  %22 = icmp eq i64 %9, %3, !dbg !103
  br i1 %22, label %25, label %23, !dbg !103

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %9, %21 ]
  br label %26, !dbg !103

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !115

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %35, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds i64, ptr %1, i64 %27, !dbg !105
  %29 = load i64, ptr %28, align 8, !dbg !105, !tbaa !106
  %30 = getelementptr inbounds i64, ptr %2, i64 %27, !dbg !108
  %31 = load i64, ptr %30, align 8, !dbg !108, !tbaa !106
  %32 = shl i64 %31, 3, !dbg !109
  %33 = xor i64 %32, %29, !dbg !110
  %34 = getelementptr inbounds i64, ptr %0, i64 %27, !dbg !111
  store i64 %33, ptr %34, align 8, !dbg !112, !tbaa !106
  %35 = add nuw i64 %27, 1, !dbg !104
  %36 = icmp eq i64 %35, %3, !dbg !102
  br i1 %36, label %25, label %26, !dbg !103, !llvm.loop !116
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_Z6reduceIlEDaPKT_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !117 {
  %3 = icmp eq i64 %1, 0, !dbg !118
  br i1 %3, label %22, label %4, !dbg !119

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 4, !dbg !119
  br i1 %5, label %19, label %6, !dbg !119

6:                                                ; preds = %4
  %7 = and i64 %1, -4, !dbg !119
  br label %8, !dbg !119

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %14, %8 ], !dbg !120
  %10 = phi <4 x i64> [ zeroinitializer, %6 ], [ %13, %8 ]
  %11 = getelementptr inbounds i64, ptr %0, i64 %9, !dbg !121
  %12 = load <4 x i64>, ptr %11, align 8, !dbg !121, !tbaa !106
  %13 = add <4 x i64> %12, %10, !dbg !122
  %14 = add nuw i64 %9, 4, !dbg !120
  %15 = icmp eq i64 %14, %7, !dbg !120
  br i1 %15, label %16, label %8, !dbg !120, !llvm.loop !123

16:                                               ; preds = %8
  %17 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %13), !dbg !119
  %18 = icmp eq i64 %7, %1, !dbg !119
  br i1 %18, label %22, label %19, !dbg !119

19:                                               ; preds = %4, %16
  %20 = phi i64 [ 0, %4 ], [ %7, %16 ]
  %21 = phi i64 [ 0, %4 ], [ %17, %16 ]
  br label %24, !dbg !119

22:                                               ; preds = %24, %16, %2
  %23 = phi i64 [ 0, %2 ], [ %17, %16 ], [ %29, %24 ], !dbg !125
  ret i64 %23, !dbg !126

24:                                               ; preds = %19, %24
  %25 = phi i64 [ %30, %24 ], [ %20, %19 ]
  %26 = phi i64 [ %29, %24 ], [ %21, %19 ]
  %27 = getelementptr inbounds i64, ptr %0, i64 %25, !dbg !121
  %28 = load i64, ptr %27, align 8, !dbg !121, !tbaa !106
  %29 = add nsw i64 %28, %26, !dbg !122
  %30 = add nuw i64 %25, 1, !dbg !120
  %31 = icmp eq i64 %30, %1, !dbg !118
  br i1 %31, label %22, label %24, !dbg !119, !llvm.loop !127
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef ptr @_Z9type_nameIlEPKcv() local_unnamed_addr #0 comdat !dbg !128 {
  ret ptr @.str.3, !dbg !129
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z6kernelIfEvPT_PKS0_S3_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noalias noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !130 {
  %5 = icmp eq i64 %3, 0, !dbg !131
  br i1 %5, label %25, label %6, !dbg !132

6:                                                ; preds = %4
  %7 = icmp ult i64 %3, 8, !dbg !132
  br i1 %7, label %23, label %8, !dbg !132

8:                                                ; preds = %6
  %9 = and i64 %3, -8, !dbg !132
  br label %10, !dbg !132

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %19, %10 ], !dbg !133
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !134
  %13 = load <8 x float>, ptr %12, align 4, !dbg !134, !tbaa !135
  %14 = getelementptr inbounds float, ptr %2, i64 %11, !dbg !137
  %15 = load <8 x float>, ptr %14, align 4, !dbg !137, !tbaa !135
  %16 = fmul <8 x float> %13, <float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01>, !dbg !138
  %17 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %13, <8 x float> %15, <8 x float> %16), !dbg !139
  %18 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !140
  store <8 x float> %17, ptr %18, align 4, !dbg !141, !tbaa !135
  %19 = add nuw i64 %11, 8, !dbg !133
  %20 = icmp eq i64 %19, %9, !dbg !133
  br i1 %20, label %21, label %10, !dbg !133, !llvm.loop !142

21:                                               ; preds = %10
  %22 = icmp eq i64 %9, %3, !dbg !132
  br i1 %22, label %25, label %23, !dbg !132

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %9, %21 ]
  br label %26, !dbg !132

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !144

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %35, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !134
  %29 = load float, ptr %28, align 4, !dbg !134, !tbaa !135
  %30 = getelementptr inbounds float, ptr %2, i64 %27, !dbg !137
  %31 = load float, ptr %30, align 4, !dbg !137, !tbaa !135
  %32 = fmul float %29, 5.000000e-01, !dbg !138
  %33 = tail call float @llvm.fmuladd.f32(float %29, float %31, float %32), !dbg !139
  %34 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !140
  store float %33, ptr %34, align 4, !dbg !141, !tbaa !135
  %35 = add nuw i64 %27, 1, !dbg !133
  %36 = icmp eq i64 %35, %3, !dbg !131
  br i1 %36, label %25, label %26, !dbg !132, !llvm.loop !145
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef float @_Z6reduceIfEDaPKT_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !146 {
  %3 = load float, ptr %0, align 4, !dbg !147, !tbaa !135
  %4 = icmp ugt i64 %1, 1, !dbg !148
  br i1 %4, label %5, label %35, !dbg !149

5:                                                ; preds = %2
  %6 = add i64 %1, -1, !dbg !149
  %7 = add i64 %1, -2, !dbg !149
  %8 = and i64 %6, 7, !dbg !149
  %9 = icmp ult i64 %7, 7, !dbg !149
  br i1 %9, label %19, label %10, !dbg !149

10:                                               ; preds = %5
  %11 = and i64 %6, -8, !dbg !149
  %12 = getelementptr float, ptr %0, i64 1, !dbg !149
  %13 = getelementptr float, ptr %0, i64 2, !dbg !149
  %14 = getelementptr float, ptr %0, i64 3, !dbg !149
  %15 = getelementptr float, ptr %0, i64 4, !dbg !149
  %16 = getelementptr float, ptr %0, i64 5, !dbg !149
  %17 = getelementptr float, ptr %0, i64 6, !dbg !149
  %18 = getelementptr float, ptr %0, i64 7, !dbg !149
  br label %37, !dbg !149

19:                                               ; preds = %37, %5
  %20 = phi float [ undef, %5 ], [ %72, %37 ]
  %21 = phi i64 [ 1, %5 ], [ %73, %37 ]
  %22 = phi float [ %3, %5 ], [ %72, %37 ]
  %23 = icmp eq i64 %8, 0, !dbg !149
  br i1 %23, label %35, label %24, !dbg !149

24:                                               ; preds = %19, %24
  %25 = phi i64 [ %32, %24 ], [ %21, %19 ]
  %26 = phi float [ %31, %24 ], [ %22, %19 ]
  %27 = phi i64 [ %33, %24 ], [ 0, %19 ]
  %28 = getelementptr inbounds float, ptr %0, i64 %25, !dbg !150
  %29 = load float, ptr %28, align 4, !dbg !150, !tbaa !135
  %30 = fcmp ogt float %29, %26, !dbg !151
  %31 = select i1 %30, float %29, float %26, !dbg !150
  %32 = add nuw i64 %25, 1, !dbg !152
  %33 = add i64 %27, 1, !dbg !149
  %34 = icmp eq i64 %33, %8, !dbg !149
  br i1 %34, label %35, label %24, !dbg !149, !llvm.loop !153

35:                                               ; preds = %19, %24, %2
  %36 = phi float [ %3, %2 ], [ %20, %19 ], [ %31, %24 ], !dbg !155
  ret float %36, !dbg !156

37:                                               ; preds = %37, %10
  %38 = phi i64 [ 1, %10 ], [ %73, %37 ]
  %39 = phi float [ %3, %10 ], [ %72, %37 ]
  %40 = phi i64 [ 0, %10 ], [ %74, %37 ]
  %41 = getelementptr inbounds float, ptr %0, i64 %38, !dbg !150
  %42 = load float, ptr %41, align 4, !dbg !150, !tbaa !135
  %43 = fcmp ogt float %42, %39, !dbg !151
  %44 = select i1 %43, float %42, float %39, !dbg !150
  %45 = getelementptr float, ptr %12, i64 %38, !dbg !150
  %46 = load float, ptr %45, align 4, !dbg !150, !tbaa !135
  %47 = fcmp ogt float %46, %44, !dbg !151
  %48 = select i1 %47, float %46, float %44, !dbg !150
  %49 = getelementptr float, ptr %13, i64 %38, !dbg !150
  %50 = load float, ptr %49, align 4, !dbg !150, !tbaa !135
  %51 = fcmp ogt float %50, %48, !dbg !151
  %52 = select i1 %51, float %50, float %48, !dbg !150
  %53 = getelementptr float, ptr %14, i64 %38, !dbg !150
  %54 = load float, ptr %53, align 4, !dbg !150, !tbaa !135
  %55 = fcmp ogt float %54, %52, !dbg !151
  %56 = select i1 %55, float %54, float %52, !dbg !150
  %57 = getelementptr float, ptr %15, i64 %38, !dbg !150
  %58 = load float, ptr %57, align 4, !dbg !150, !tbaa !135
  %59 = fcmp ogt float %58, %56, !dbg !151
  %60 = select i1 %59, float %58, float %56, !dbg !150
  %61 = getelementptr float, ptr %16, i64 %38, !dbg !150
  %62 = load float, ptr %61, align 4, !dbg !150, !tbaa !135
  %63 = fcmp ogt float %62, %60, !dbg !151
  %64 = select i1 %63, float %62, float %60, !dbg !150
  %65 = getelementptr float, ptr %17, i64 %38, !dbg !150
  %66 = load float, ptr %65, align 4, !dbg !150, !tbaa !135
  %67 = fcmp ogt float %66, %64, !dbg !151
  %68 = select i1 %67, float %66, float %64, !dbg !150
  %69 = getelementptr float, ptr %18, i64 %38, !dbg !150
  %70 = load float, ptr %69, align 4, !dbg !150, !tbaa !135
  %71 = fcmp ogt float %70, %68, !dbg !151
  %72 = select i1 %71, float %70, float %68, !dbg !150
  %73 = add nuw i64 %38, 8, !dbg !152
  %74 = add i64 %40, 8, !dbg !149
  %75 = icmp eq i64 %74, %11, !dbg !149
  br i1 %75, label %19, label %37, !dbg !149, !llvm.loop !157
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef ptr @_Z9type_nameIfEPKcv() local_unnamed_addr #0 comdat !dbg !159 {
  ret ptr @.str.4, !dbg !160
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z6kernelIdEvPT_PKS0_S3_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noalias noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !161 {
  %5 = icmp eq i64 %3, 0, !dbg !162
  br i1 %5, label %25, label %6, !dbg !163

6:                                                ; preds = %4
  %7 = icmp ult i64 %3, 4, !dbg !163
  br i1 %7, label %23, label %8, !dbg !163

8:                                                ; preds = %6
  %9 = and i64 %3, -4, !dbg !163
  br label %10, !dbg !163

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %19, %10 ], !dbg !164
  %12 = getelementptr inbounds double, ptr %1, i64 %11, !dbg !165
  %13 = load <4 x double>, ptr %12, align 8, !dbg !165, !tbaa !166
  %14 = getelementptr inbounds double, ptr %2, i64 %11, !dbg !168
  %15 = load <4 x double>, ptr %14, align 8, !dbg !168, !tbaa !166
  %16 = fmul <4 x double> %13, <double 5.000000e-01, double 5.000000e-01, double 5.000000e-01, double 5.000000e-01>, !dbg !169
  %17 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %13, <4 x double> %15, <4 x double> %16), !dbg !170
  %18 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !171
  store <4 x double> %17, ptr %18, align 8, !dbg !172, !tbaa !166
  %19 = add nuw i64 %11, 4, !dbg !164
  %20 = icmp eq i64 %19, %9, !dbg !164
  br i1 %20, label %21, label %10, !dbg !164, !llvm.loop !173

21:                                               ; preds = %10
  %22 = icmp eq i64 %9, %3, !dbg !163
  br i1 %22, label %25, label %23, !dbg !163

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %9, %21 ]
  br label %26, !dbg !163

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !175

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %35, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds double, ptr %1, i64 %27, !dbg !165
  %29 = load double, ptr %28, align 8, !dbg !165, !tbaa !166
  %30 = getelementptr inbounds double, ptr %2, i64 %27, !dbg !168
  %31 = load double, ptr %30, align 8, !dbg !168, !tbaa !166
  %32 = fmul double %29, 5.000000e-01, !dbg !169
  %33 = tail call double @llvm.fmuladd.f64(double %29, double %31, double %32), !dbg !170
  %34 = getelementptr inbounds double, ptr %0, i64 %27, !dbg !171
  store double %33, ptr %34, align 8, !dbg !172, !tbaa !166
  %35 = add nuw i64 %27, 1, !dbg !164
  %36 = icmp eq i64 %35, %3, !dbg !162
  br i1 %36, label %25, label %26, !dbg !163, !llvm.loop !176
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #1

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef double @_Z6reduceIdEDaPKT_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !177 {
  %3 = load double, ptr %0, align 8, !dbg !178, !tbaa !166
  %4 = icmp ugt i64 %1, 1, !dbg !179
  br i1 %4, label %5, label %35, !dbg !180

5:                                                ; preds = %2
  %6 = add i64 %1, -1, !dbg !180
  %7 = add i64 %1, -2, !dbg !180
  %8 = and i64 %6, 7, !dbg !180
  %9 = icmp ult i64 %7, 7, !dbg !180
  br i1 %9, label %19, label %10, !dbg !180

10:                                               ; preds = %5
  %11 = and i64 %6, -8, !dbg !180
  %12 = getelementptr double, ptr %0, i64 1, !dbg !180
  %13 = getelementptr double, ptr %0, i64 2, !dbg !180
  %14 = getelementptr double, ptr %0, i64 3, !dbg !180
  %15 = getelementptr double, ptr %0, i64 4, !dbg !180
  %16 = getelementptr double, ptr %0, i64 5, !dbg !180
  %17 = getelementptr double, ptr %0, i64 6, !dbg !180
  %18 = getelementptr double, ptr %0, i64 7, !dbg !180
  br label %37, !dbg !180

19:                                               ; preds = %37, %5
  %20 = phi double [ undef, %5 ], [ %72, %37 ]
  %21 = phi i64 [ 1, %5 ], [ %73, %37 ]
  %22 = phi double [ %3, %5 ], [ %72, %37 ]
  %23 = icmp eq i64 %8, 0, !dbg !180
  br i1 %23, label %35, label %24, !dbg !180

24:                                               ; preds = %19, %24
  %25 = phi i64 [ %32, %24 ], [ %21, %19 ]
  %26 = phi double [ %31, %24 ], [ %22, %19 ]
  %27 = phi i64 [ %33, %24 ], [ 0, %19 ]
  %28 = getelementptr inbounds double, ptr %0, i64 %25, !dbg !181
  %29 = load double, ptr %28, align 8, !dbg !181, !tbaa !166
  %30 = fcmp ogt double %29, %26, !dbg !182
  %31 = select i1 %30, double %29, double %26, !dbg !181
  %32 = add nuw i64 %25, 1, !dbg !183
  %33 = add i64 %27, 1, !dbg !180
  %34 = icmp eq i64 %33, %8, !dbg !180
  br i1 %34, label %35, label %24, !dbg !180, !llvm.loop !184

35:                                               ; preds = %19, %24, %2
  %36 = phi double [ %3, %2 ], [ %20, %19 ], [ %31, %24 ], !dbg !185
  ret double %36, !dbg !186

37:                                               ; preds = %37, %10
  %38 = phi i64 [ 1, %10 ], [ %73, %37 ]
  %39 = phi double [ %3, %10 ], [ %72, %37 ]
  %40 = phi i64 [ 0, %10 ], [ %74, %37 ]
  %41 = getelementptr inbounds double, ptr %0, i64 %38, !dbg !181
  %42 = load double, ptr %41, align 8, !dbg !181, !tbaa !166
  %43 = fcmp ogt double %42, %39, !dbg !182
  %44 = select i1 %43, double %42, double %39, !dbg !181
  %45 = getelementptr double, ptr %12, i64 %38, !dbg !181
  %46 = load double, ptr %45, align 8, !dbg !181, !tbaa !166
  %47 = fcmp ogt double %46, %44, !dbg !182
  %48 = select i1 %47, double %46, double %44, !dbg !181
  %49 = getelementptr double, ptr %13, i64 %38, !dbg !181
  %50 = load double, ptr %49, align 8, !dbg !181, !tbaa !166
  %51 = fcmp ogt double %50, %48, !dbg !182
  %52 = select i1 %51, double %50, double %48, !dbg !181
  %53 = getelementptr double, ptr %14, i64 %38, !dbg !181
  %54 = load double, ptr %53, align 8, !dbg !181, !tbaa !166
  %55 = fcmp ogt double %54, %52, !dbg !182
  %56 = select i1 %55, double %54, double %52, !dbg !181
  %57 = getelementptr double, ptr %15, i64 %38, !dbg !181
  %58 = load double, ptr %57, align 8, !dbg !181, !tbaa !166
  %59 = fcmp ogt double %58, %56, !dbg !182
  %60 = select i1 %59, double %58, double %56, !dbg !181
  %61 = getelementptr double, ptr %16, i64 %38, !dbg !181
  %62 = load double, ptr %61, align 8, !dbg !181, !tbaa !166
  %63 = fcmp ogt double %62, %60, !dbg !182
  %64 = select i1 %63, double %62, double %60, !dbg !181
  %65 = getelementptr double, ptr %17, i64 %38, !dbg !181
  %66 = load double, ptr %65, align 8, !dbg !181, !tbaa !166
  %67 = fcmp ogt double %66, %64, !dbg !182
  %68 = select i1 %67, double %66, double %64, !dbg !181
  %69 = getelementptr double, ptr %18, i64 %38, !dbg !181
  %70 = load double, ptr %69, align 8, !dbg !181, !tbaa !166
  %71 = fcmp ogt double %70, %68, !dbg !182
  %72 = select i1 %71, double %70, double %68, !dbg !181
  %73 = add nuw i64 %38, 8, !dbg !183
  %74 = add i64 %40, 8, !dbg !180
  %75 = icmp eq i64 %74, %11, !dbg !180
  br i1 %75, label %19, label %37, !dbg !180, !llvm.loop !187
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef ptr @_Z9type_nameIdEPKcv() local_unnamed_addr #0 comdat !dbg !189 {
  ret ptr @.str.5, !dbg !190
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @_Z8t08_namei(i32 noundef %0) local_unnamed_addr #2 !dbg !191 {
  %2 = icmp ult i32 %0, 5, !dbg !192
  br i1 %2, label %3, label %7, !dbg !192

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !192
  %5 = shl i64 %4, 2, !dbg !192
  %6 = call ptr @llvm.load.relative.i64(ptr @reltable._Z8t08_namei, i64 %5), !dbg !192
  br label %7, !dbg !192

7:                                                ; preds = %1, %3
  %8 = phi ptr [ %6, %3 ], [ @.str.5, %1 ], !dbg !193
  ret ptr %8, !dbg !194
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.sadd.sat.i8(i8, i8) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.sadd.sat.i16(i16, i16) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <32 x i8> @llvm.sadd.sat.v32i8(<32 x i8>, <32 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i8> @llvm.sadd.sat.v16i8(<16 x i8>, <16 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.sadd.sat.v16i16(<16 x i16>, <16 x i16>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.sadd.sat.v8i16(<8 x i16>, <8 x i16>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare ptr @llvm.load.relative.i64(ptr, i64) #4

attributes #0 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t08_if_constexpr_kernels.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "kernel<signed char>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 14, column: 29, scope: !8)
!12 = !DILocation(line: 14, column: 3, scope: !8)
!13 = !DILocation(line: 14, column: 34, scope: !8)
!14 = !DILocation(line: 18, column: 31, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 18, column: 49, scope: !8)
!19 = !DILocation(line: 20, column: 31, scope: !8)
!20 = !DILocation(line: 20, column: 7, scope: !8)
!21 = !DILocation(line: 20, column: 14, scope: !8)
!22 = distinct !{!22, !12, !23, !24, !25, !26}
!23 = !DILocation(line: 26, column: 3, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = distinct !{!27, !12, !23, !24, !25, !26}
!28 = !DILocation(line: 27, column: 1, scope: !8)
!29 = distinct !{!29, !12, !23, !24, !26, !25}
!30 = distinct !DISubprogram(name: "reduce<signed char>", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 33, column: 31, scope: !30)
!32 = !DILocation(line: 33, column: 5, scope: !30)
!33 = !DILocation(line: 33, column: 36, scope: !30)
!34 = !DILocation(line: 33, column: 46, scope: !30)
!35 = !DILocation(line: 33, column: 43, scope: !30)
!36 = distinct !{!36, !32, !37, !24, !25, !26}
!37 = !DILocation(line: 33, column: 49, scope: !30)
!38 = !DILocation(line: 0, scope: !30)
!39 = !DILocation(line: 34, column: 5, scope: !30)
!40 = distinct !{!40, !32, !37, !24, !26, !25}
!41 = distinct !DISubprogram(name: "type_name<signed char>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 44, column: 49, scope: !41)
!43 = distinct !DISubprogram(name: "kernel<short>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = !DILocation(line: 14, column: 29, scope: !43)
!45 = !DILocation(line: 14, column: 3, scope: !43)
!46 = !DILocation(line: 14, column: 34, scope: !43)
!47 = !DILocation(line: 18, column: 31, scope: !43)
!48 = !{!49, !49, i64 0}
!49 = !{!"short", !16, i64 0}
!50 = !DILocation(line: 18, column: 49, scope: !43)
!51 = !DILocation(line: 20, column: 31, scope: !43)
!52 = !DILocation(line: 20, column: 7, scope: !43)
!53 = !DILocation(line: 20, column: 14, scope: !43)
!54 = distinct !{!54, !45, !55, !24, !25, !26}
!55 = !DILocation(line: 26, column: 3, scope: !43)
!56 = distinct !{!56, !45, !55, !24, !25, !26}
!57 = !DILocation(line: 27, column: 1, scope: !43)
!58 = distinct !{!58, !45, !55, !24, !26, !25}
!59 = distinct !DISubprogram(name: "reduce<short>", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = !DILocation(line: 33, column: 31, scope: !59)
!61 = !DILocation(line: 33, column: 5, scope: !59)
!62 = !DILocation(line: 33, column: 36, scope: !59)
!63 = !DILocation(line: 33, column: 46, scope: !59)
!64 = !DILocation(line: 33, column: 43, scope: !59)
!65 = distinct !{!65, !61, !66, !24, !25, !26}
!66 = !DILocation(line: 33, column: 49, scope: !59)
!67 = !DILocation(line: 0, scope: !59)
!68 = !DILocation(line: 34, column: 5, scope: !59)
!69 = distinct !{!69, !61, !66, !24, !26, !25}
!70 = distinct !DISubprogram(name: "type_name<short>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = !DILocation(line: 45, column: 55, scope: !70)
!72 = distinct !DISubprogram(name: "kernel<int>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 14, column: 29, scope: !72)
!74 = !DILocation(line: 14, column: 3, scope: !72)
!75 = !DILocation(line: 14, column: 34, scope: !72)
!76 = !DILocation(line: 22, column: 32, scope: !72)
!77 = !{!78, !78, i64 0}
!78 = !{!"int", !16, i64 0}
!79 = !DILocation(line: 22, column: 39, scope: !72)
!80 = !DILocation(line: 22, column: 37, scope: !72)
!81 = !DILocation(line: 22, column: 45, scope: !72)
!82 = !DILocation(line: 22, column: 7, scope: !72)
!83 = !DILocation(line: 22, column: 14, scope: !72)
!84 = distinct !{!84, !74, !85, !24, !25, !26}
!85 = !DILocation(line: 26, column: 3, scope: !72)
!86 = !DILocation(line: 27, column: 1, scope: !72)
!87 = distinct !{!87, !74, !85, !24, !26, !25}
!88 = distinct !DISubprogram(name: "reduce<int>", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = !DILocation(line: 33, column: 31, scope: !88)
!90 = !DILocation(line: 33, column: 5, scope: !88)
!91 = !DILocation(line: 33, column: 36, scope: !88)
!92 = !DILocation(line: 33, column: 46, scope: !88)
!93 = !DILocation(line: 33, column: 43, scope: !88)
!94 = distinct !{!94, !90, !95, !24, !25, !26}
!95 = !DILocation(line: 33, column: 49, scope: !88)
!96 = !DILocation(line: 0, scope: !88)
!97 = !DILocation(line: 34, column: 5, scope: !88)
!98 = distinct !{!98, !90, !95, !24, !26, !25}
!99 = distinct !DISubprogram(name: "type_name<int>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DILocation(line: 46, column: 55, scope: !99)
!101 = distinct !DISubprogram(name: "kernel<long>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = !DILocation(line: 14, column: 29, scope: !101)
!103 = !DILocation(line: 14, column: 3, scope: !101)
!104 = !DILocation(line: 14, column: 34, scope: !101)
!105 = !DILocation(line: 24, column: 16, scope: !101)
!106 = !{!107, !107, i64 0}
!107 = !{!"long", !16, i64 0}
!108 = !DILocation(line: 24, column: 24, scope: !101)
!109 = !DILocation(line: 24, column: 29, scope: !101)
!110 = !DILocation(line: 24, column: 21, scope: !101)
!111 = !DILocation(line: 24, column: 7, scope: !101)
!112 = !DILocation(line: 24, column: 14, scope: !101)
!113 = distinct !{!113, !103, !114, !24, !25, !26}
!114 = !DILocation(line: 26, column: 3, scope: !101)
!115 = !DILocation(line: 27, column: 1, scope: !101)
!116 = distinct !{!116, !103, !114, !24, !26, !25}
!117 = distinct !DISubprogram(name: "reduce<long>", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!118 = !DILocation(line: 33, column: 31, scope: !117)
!119 = !DILocation(line: 33, column: 5, scope: !117)
!120 = !DILocation(line: 33, column: 36, scope: !117)
!121 = !DILocation(line: 33, column: 46, scope: !117)
!122 = !DILocation(line: 33, column: 43, scope: !117)
!123 = distinct !{!123, !119, !124, !24, !25, !26}
!124 = !DILocation(line: 33, column: 49, scope: !117)
!125 = !DILocation(line: 0, scope: !117)
!126 = !DILocation(line: 34, column: 5, scope: !117)
!127 = distinct !{!127, !119, !124, !24, !26, !25}
!128 = distinct !DISubprogram(name: "type_name<long>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = !DILocation(line: 47, column: 55, scope: !128)
!130 = distinct !DISubprogram(name: "kernel<float>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = !DILocation(line: 14, column: 29, scope: !130)
!132 = !DILocation(line: 14, column: 3, scope: !130)
!133 = !DILocation(line: 14, column: 34, scope: !130)
!134 = !DILocation(line: 16, column: 16, scope: !130)
!135 = !{!136, !136, i64 0}
!136 = !{!"float", !16, i64 0}
!137 = !DILocation(line: 16, column: 23, scope: !130)
!138 = !DILocation(line: 16, column: 37, scope: !130)
!139 = !DILocation(line: 16, column: 28, scope: !130)
!140 = !DILocation(line: 16, column: 7, scope: !130)
!141 = !DILocation(line: 16, column: 14, scope: !130)
!142 = distinct !{!142, !132, !143, !24, !25, !26}
!143 = !DILocation(line: 26, column: 3, scope: !130)
!144 = !DILocation(line: 27, column: 1, scope: !130)
!145 = distinct !{!145, !132, !143, !24, !26, !25}
!146 = distinct !DISubprogram(name: "reduce<float>", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = !DILocation(line: 36, column: 11, scope: !146)
!148 = !DILocation(line: 37, column: 31, scope: !146)
!149 = !DILocation(line: 37, column: 5, scope: !146)
!150 = !DILocation(line: 37, column: 45, scope: !146)
!151 = !DILocation(line: 37, column: 50, scope: !146)
!152 = !DILocation(line: 37, column: 36, scope: !146)
!153 = distinct !{!153, !154}
!154 = !{!"llvm.loop.unroll.disable"}
!155 = !DILocation(line: 0, scope: !146)
!156 = !DILocation(line: 38, column: 5, scope: !146)
!157 = distinct !{!157, !149, !158, !24}
!158 = !DILocation(line: 37, column: 63, scope: !146)
!159 = distinct !DISubprogram(name: "type_name<float>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!160 = !DILocation(line: 48, column: 48, scope: !159)
!161 = distinct !DISubprogram(name: "kernel<double>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = !DILocation(line: 14, column: 29, scope: !161)
!163 = !DILocation(line: 14, column: 3, scope: !161)
!164 = !DILocation(line: 14, column: 34, scope: !161)
!165 = !DILocation(line: 16, column: 16, scope: !161)
!166 = !{!167, !167, i64 0}
!167 = !{!"double", !16, i64 0}
!168 = !DILocation(line: 16, column: 23, scope: !161)
!169 = !DILocation(line: 16, column: 37, scope: !161)
!170 = !DILocation(line: 16, column: 28, scope: !161)
!171 = !DILocation(line: 16, column: 7, scope: !161)
!172 = !DILocation(line: 16, column: 14, scope: !161)
!173 = distinct !{!173, !163, !174, !24, !25, !26}
!174 = !DILocation(line: 26, column: 3, scope: !161)
!175 = !DILocation(line: 27, column: 1, scope: !161)
!176 = distinct !{!176, !163, !174, !24, !26, !25}
!177 = distinct !DISubprogram(name: "reduce<double>", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!178 = !DILocation(line: 36, column: 11, scope: !177)
!179 = !DILocation(line: 37, column: 31, scope: !177)
!180 = !DILocation(line: 37, column: 5, scope: !177)
!181 = !DILocation(line: 37, column: 45, scope: !177)
!182 = !DILocation(line: 37, column: 50, scope: !177)
!183 = !DILocation(line: 37, column: 36, scope: !177)
!184 = distinct !{!184, !154}
!185 = !DILocation(line: 0, scope: !177)
!186 = !DILocation(line: 38, column: 5, scope: !177)
!187 = distinct !{!187, !180, !188, !24}
!188 = !DILocation(line: 37, column: 63, scope: !177)
!189 = distinct !DISubprogram(name: "type_name<double>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!190 = !DILocation(line: 49, column: 8, scope: !189)
!191 = distinct !DISubprogram(name: "t08_name", scope: !1, file: !1, line: 64, type: !9, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!192 = !DILocation(line: 65, column: 3, scope: !191)
!193 = !DILocation(line: 0, scope: !191)
!194 = !DILocation(line: 73, column: 1, scope: !191)
