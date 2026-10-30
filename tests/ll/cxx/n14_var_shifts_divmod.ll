; ModuleID = 'n14_var_shifts_divmod.cpp'
source_filename = "n14_var_shifts_divmod.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n14_shl_var_u32PjPKjS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = icmp sgt i32 %3, 0, !dbg !11
  br i1 %5, label %6, label %26, !dbg !12

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !11
  %8 = icmp ult i32 %3, 8, !dbg !12
  br i1 %8, label %24, label %9, !dbg !12

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !12
  br label %11, !dbg !12

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %20, %11 ], !dbg !13
  %13 = getelementptr inbounds i32, ptr %1, i64 %12, !dbg !14
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !14, !tbaa !15
  %15 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !19
  %16 = load <8 x i32>, ptr %15, align 4, !dbg !19, !tbaa !15
  %17 = and <8 x i32> %16, <i32 31, i32 31, i32 31, i32 31, i32 31, i32 31, i32 31, i32 31>, !dbg !20
  %18 = shl <8 x i32> %14, %17, !dbg !21
  %19 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !22
  store <8 x i32> %18, ptr %19, align 4, !dbg !23, !tbaa !15
  %20 = add nuw i64 %12, 8, !dbg !13
  %21 = icmp eq i64 %20, %10, !dbg !13
  br i1 %21, label %22, label %11, !dbg !13, !llvm.loop !24

22:                                               ; preds = %11
  %23 = icmp eq i64 %10, %7, !dbg !12
  br i1 %23, label %26, label %24, !dbg !12

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !12

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !29

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %36, %27 ], [ %25, %24 ]
  %29 = getelementptr inbounds i32, ptr %1, i64 %28, !dbg !14
  %30 = load i32, ptr %29, align 4, !dbg !14, !tbaa !15
  %31 = getelementptr inbounds i32, ptr %2, i64 %28, !dbg !19
  %32 = load i32, ptr %31, align 4, !dbg !19, !tbaa !15
  %33 = and i32 %32, 31, !dbg !20
  %34 = shl i32 %30, %33, !dbg !21
  %35 = getelementptr inbounds i32, ptr %0, i64 %28, !dbg !22
  store i32 %34, ptr %35, align 4, !dbg !23, !tbaa !15
  %36 = add nuw nsw i64 %28, 1, !dbg !13
  %37 = icmp eq i64 %36, %7, !dbg !11
  br i1 %37, label %26, label %27, !dbg !12, !llvm.loop !30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n14_ashr_var_i16PsPKsS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !31 {
  %5 = icmp sgt i32 %3, 0, !dbg !32
  br i1 %5, label %6, label %47, !dbg !33

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !32
  %8 = icmp ult i32 %3, 8, !dbg !33
  br i1 %8, label %45, label %9, !dbg !33

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 16, !dbg !33
  br i1 %10, label %29, label %11, !dbg !33

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483632, !dbg !33
  br label %13, !dbg !33

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %22, %13 ], !dbg !34
  %15 = getelementptr inbounds i16, ptr %1, i64 %14, !dbg !35
  %16 = load <16 x i16>, ptr %15, align 2, !dbg !35, !tbaa !36
  %17 = getelementptr inbounds i16, ptr %2, i64 %14, !dbg !38
  %18 = load <16 x i16>, ptr %17, align 2, !dbg !38, !tbaa !36
  %19 = and <16 x i16> %18, <i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15>, !dbg !39
  %20 = ashr <16 x i16> %16, %19, !dbg !40
  %21 = getelementptr inbounds i16, ptr %0, i64 %14, !dbg !41
  store <16 x i16> %20, ptr %21, align 2, !dbg !42, !tbaa !36
  %22 = add nuw i64 %14, 16, !dbg !34
  %23 = icmp eq i64 %22, %12, !dbg !34
  br i1 %23, label %24, label %13, !dbg !34, !llvm.loop !43

24:                                               ; preds = %13
  %25 = icmp eq i64 %12, %7, !dbg !33
  br i1 %25, label %47, label %26, !dbg !33

26:                                               ; preds = %24
  %27 = and i64 %7, 8, !dbg !33
  %28 = icmp eq i64 %27, 0, !dbg !33
  br i1 %28, label %45, label %29, !dbg !33

29:                                               ; preds = %9, %26
  %30 = phi i64 [ %12, %26 ], [ 0, %9 ]
  %31 = and i64 %7, 2147483640, !dbg !33
  br label %32, !dbg !33

32:                                               ; preds = %32, %29
  %33 = phi i64 [ %30, %29 ], [ %41, %32 ], !dbg !34
  %34 = getelementptr inbounds i16, ptr %1, i64 %33, !dbg !35
  %35 = load <8 x i16>, ptr %34, align 2, !dbg !35, !tbaa !36
  %36 = getelementptr inbounds i16, ptr %2, i64 %33, !dbg !38
  %37 = load <8 x i16>, ptr %36, align 2, !dbg !38, !tbaa !36
  %38 = and <8 x i16> %37, <i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15, i16 15>, !dbg !39
  %39 = ashr <8 x i16> %35, %38, !dbg !40
  %40 = getelementptr inbounds i16, ptr %0, i64 %33, !dbg !41
  store <8 x i16> %39, ptr %40, align 2, !dbg !42, !tbaa !36
  %41 = add nuw i64 %33, 8, !dbg !34
  %42 = icmp eq i64 %41, %31, !dbg !34
  br i1 %42, label %43, label %32, !dbg !34, !llvm.loop !45

43:                                               ; preds = %32
  %44 = icmp eq i64 %31, %7, !dbg !33
  br i1 %44, label %47, label %45, !dbg !33

45:                                               ; preds = %6, %26, %43
  %46 = phi i64 [ 0, %6 ], [ %12, %26 ], [ %31, %43 ]
  br label %48, !dbg !33

47:                                               ; preds = %48, %24, %43, %4
  ret void, !dbg !46

48:                                               ; preds = %45, %48
  %49 = phi i64 [ %57, %48 ], [ %46, %45 ]
  %50 = getelementptr inbounds i16, ptr %1, i64 %49, !dbg !35
  %51 = load i16, ptr %50, align 2, !dbg !35, !tbaa !36
  %52 = getelementptr inbounds i16, ptr %2, i64 %49, !dbg !38
  %53 = load i16, ptr %52, align 2, !dbg !38, !tbaa !36
  %54 = and i16 %53, 15, !dbg !39
  %55 = ashr i16 %51, %54, !dbg !40
  %56 = getelementptr inbounds i16, ptr %0, i64 %49, !dbg !41
  store i16 %55, ptr %56, align 2, !dbg !42, !tbaa !36
  %57 = add nuw nsw i64 %49, 1, !dbg !34
  %58 = icmp eq i64 %57, %7, !dbg !32
  br i1 %58, label %47, label %48, !dbg !33, !llvm.loop !47
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n14_lshr_var_u64PmPKmPKhi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !48 {
  %5 = icmp sgt i32 %3, 0, !dbg !49
  br i1 %5, label %6, label %27, !dbg !50

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !49
  %8 = icmp ult i32 %3, 4, !dbg !50
  br i1 %8, label %25, label %9, !dbg !50

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483644, !dbg !50
  br label %11, !dbg !50

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %21, %11 ], !dbg !51
  %13 = getelementptr inbounds i64, ptr %1, i64 %12, !dbg !52
  %14 = load <4 x i64>, ptr %13, align 8, !dbg !52, !tbaa !53
  %15 = getelementptr inbounds i8, ptr %2, i64 %12, !dbg !55
  %16 = load <4 x i8>, ptr %15, align 1, !dbg !55, !tbaa !56
  %17 = and <4 x i8> %16, <i8 63, i8 63, i8 63, i8 63>, !dbg !57
  %18 = zext nneg <4 x i8> %17 to <4 x i64>, !dbg !58
  %19 = lshr <4 x i64> %14, %18, !dbg !58
  %20 = getelementptr inbounds i64, ptr %0, i64 %12, !dbg !59
  store <4 x i64> %19, ptr %20, align 8, !dbg !60, !tbaa !53
  %21 = add nuw i64 %12, 4, !dbg !51
  %22 = icmp eq i64 %21, %10, !dbg !51
  br i1 %22, label %23, label %11, !dbg !51, !llvm.loop !61

23:                                               ; preds = %11
  %24 = icmp eq i64 %10, %7, !dbg !50
  br i1 %24, label %27, label %25, !dbg !50

25:                                               ; preds = %6, %23
  %26 = phi i64 [ 0, %6 ], [ %10, %23 ]
  br label %28, !dbg !50

27:                                               ; preds = %28, %23, %4
  ret void, !dbg !63

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %38, %28 ], [ %26, %25 ]
  %30 = getelementptr inbounds i64, ptr %1, i64 %29, !dbg !52
  %31 = load i64, ptr %30, align 8, !dbg !52, !tbaa !53
  %32 = getelementptr inbounds i8, ptr %2, i64 %29, !dbg !55
  %33 = load i8, ptr %32, align 1, !dbg !55, !tbaa !56
  %34 = and i8 %33, 63, !dbg !57
  %35 = zext nneg i8 %34 to i64, !dbg !58
  %36 = lshr i64 %31, %35, !dbg !58
  %37 = getelementptr inbounds i64, ptr %0, i64 %29, !dbg !59
  store i64 %36, ptr %37, align 8, !dbg !60, !tbaa !53
  %38 = add nuw nsw i64 %29, 1, !dbg !51
  %39 = icmp eq i64 %38, %7, !dbg !49
  br i1 %39, label %27, label %28, !dbg !50, !llvm.loop !64
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z17n14_shift_uniformPiii(ptr nocapture noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !65 {
  %4 = icmp sgt i32 %2, 0, !dbg !66
  br i1 %4, label %5, label %23, !dbg !67

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !66
  %7 = icmp ult i32 %2, 8, !dbg !67
  br i1 %7, label %21, label %8, !dbg !67

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !67
  %10 = insertelement <8 x i32> poison, i32 %1, i64 0, !dbg !67
  %11 = shufflevector <8 x i32> %10, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !67
  br label %12, !dbg !67

12:                                               ; preds = %12, %8
  %13 = phi i64 [ 0, %8 ], [ %17, %12 ], !dbg !68
  %14 = getelementptr inbounds i32, ptr %0, i64 %13, !dbg !69
  %15 = load <8 x i32>, ptr %14, align 4, !dbg !69, !tbaa !15
  %16 = ashr <8 x i32> %15, %11, !dbg !70
  store <8 x i32> %16, ptr %14, align 4, !dbg !71, !tbaa !15
  %17 = add nuw i64 %13, 8, !dbg !68
  %18 = icmp eq i64 %17, %9, !dbg !68
  br i1 %18, label %19, label %12, !dbg !68, !llvm.loop !72

19:                                               ; preds = %12
  %20 = icmp eq i64 %9, %6, !dbg !67
  br i1 %20, label %23, label %21, !dbg !67

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !67

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !74

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %29, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !69
  %27 = load i32, ptr %26, align 4, !dbg !69, !tbaa !15
  %28 = ashr i32 %27, %1, !dbg !70
  store i32 %28, ptr %26, align 4, !dbg !71, !tbaa !15
  %29 = add nuw nsw i64 %25, 1, !dbg !68
  %30 = icmp eq i64 %29, %6, !dbg !66
  br i1 %30, label %23, label %24, !dbg !67, !llvm.loop !75
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12n14_div7_i32PiPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !76 {
  %4 = icmp sgt i32 %2, 0, !dbg !77
  br i1 %4, label %5, label %22, !dbg !78

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !77
  %7 = icmp ult i32 %2, 8, !dbg !78
  br i1 %7, label %20, label %8, !dbg !78

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !78
  br label %10, !dbg !78

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !79
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !80
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !80, !tbaa !15
  %14 = sdiv <8 x i32> %13, <i32 7, i32 7, i32 7, i32 7, i32 7, i32 7, i32 7, i32 7>, !dbg !81
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !82
  store <8 x i32> %14, ptr %15, align 4, !dbg !83, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !79
  %17 = icmp eq i64 %16, %9, !dbg !79
  br i1 %17, label %18, label %10, !dbg !79, !llvm.loop !84

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !78
  br i1 %19, label %22, label %20, !dbg !78

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !78

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !86

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i32, ptr %1, i64 %24, !dbg !80
  %26 = load i32, ptr %25, align 4, !dbg !80, !tbaa !15
  %27 = sdiv i32 %26, 7, !dbg !81
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !82
  store i32 %27, ptr %28, align 4, !dbg !83, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !79
  %30 = icmp eq i64 %29, %6, !dbg !77
  br i1 %30, label %22, label %23, !dbg !78, !llvm.loop !87
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n14_mod10_u32PjPKji(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !88 {
  %4 = icmp sgt i32 %2, 0, !dbg !89
  br i1 %4, label %5, label %22, !dbg !90

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !89
  %7 = icmp ult i32 %2, 8, !dbg !90
  br i1 %7, label %20, label %8, !dbg !90

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !90
  br label %10, !dbg !90

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !91
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !92
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !92, !tbaa !15
  %14 = urem <8 x i32> %13, <i32 10, i32 10, i32 10, i32 10, i32 10, i32 10, i32 10, i32 10>, !dbg !93
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !94
  store <8 x i32> %14, ptr %15, align 4, !dbg !95, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !91
  %17 = icmp eq i64 %16, %9, !dbg !91
  br i1 %17, label %18, label %10, !dbg !91, !llvm.loop !96

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !90
  br i1 %19, label %22, label %20, !dbg !90

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !90

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !98

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i32, ptr %1, i64 %24, !dbg !92
  %26 = load i32, ptr %25, align 4, !dbg !92, !tbaa !15
  %27 = urem i32 %26, 10, !dbg !93
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !94
  store i32 %27, ptr %28, align 4, !dbg !95, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !91
  %30 = icmp eq i64 %29, %6, !dbg !89
  br i1 %30, label %22, label %23, !dbg !90, !llvm.loop !99
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z19n14_div_pow2_signedPlPKli(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !100 {
  %4 = icmp sgt i32 %2, 0, !dbg !101
  br i1 %4, label %5, label %22, !dbg !102

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !101
  %7 = icmp ult i32 %2, 4, !dbg !102
  br i1 %7, label %20, label %8, !dbg !102

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !102
  br label %10, !dbg !102

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !103
  %12 = getelementptr inbounds i64, ptr %1, i64 %11, !dbg !104
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !104, !tbaa !53
  %14 = sdiv <4 x i64> %13, <i64 16, i64 16, i64 16, i64 16>, !dbg !105
  %15 = getelementptr inbounds i64, ptr %0, i64 %11, !dbg !106
  store <4 x i64> %14, ptr %15, align 8, !dbg !107, !tbaa !53
  %16 = add nuw i64 %11, 4, !dbg !103
  %17 = icmp eq i64 %16, %9, !dbg !103
  br i1 %17, label %18, label %10, !dbg !103, !llvm.loop !108

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !102
  br i1 %19, label %22, label %20, !dbg !102

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !102

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !110

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i64, ptr %1, i64 %24, !dbg !104
  %26 = load i64, ptr %25, align 8, !dbg !104, !tbaa !53
  %27 = sdiv i64 %26, 16, !dbg !105
  %28 = getelementptr inbounds i64, ptr %0, i64 %24, !dbg !106
  store i64 %27, ptr %28, align 8, !dbg !107, !tbaa !53
  %29 = add nuw nsw i64 %24, 1, !dbg !103
  %30 = icmp eq i64 %29, %6, !dbg !101
  br i1 %30, label %22, label %23, !dbg !102, !llvm.loop !111
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n14_divmod_u16PtS_PKti(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef writeonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !112 {
  %5 = icmp sgt i32 %3, 0, !dbg !113
  br i1 %5, label %6, label %49, !dbg !114

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !113
  %8 = icmp ult i32 %3, 8, !dbg !114
  br i1 %8, label %47, label %9, !dbg !114

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 16, !dbg !114
  br i1 %10, label %30, label %11, !dbg !114

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483632, !dbg !114
  br label %13, !dbg !114

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %23, %13 ], !dbg !115
  %15 = getelementptr inbounds i16, ptr %2, i64 %14, !dbg !116
  %16 = load <16 x i16>, ptr %15, align 2, !dbg !116, !tbaa !36
  %17 = freeze <16 x i16> %16
  %18 = udiv <16 x i16> %17, <i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100>
  %19 = getelementptr inbounds i16, ptr %0, i64 %14, !dbg !117
  store <16 x i16> %18, ptr %19, align 2, !dbg !118, !tbaa !36
  %20 = mul <16 x i16> %18, <i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100>
  %21 = sub <16 x i16> %17, %20
  %22 = getelementptr inbounds i16, ptr %1, i64 %14, !dbg !119
  store <16 x i16> %21, ptr %22, align 2, !dbg !120, !tbaa !36
  %23 = add nuw i64 %14, 16, !dbg !115
  %24 = icmp eq i64 %23, %12, !dbg !115
  br i1 %24, label %25, label %13, !dbg !115, !llvm.loop !121

25:                                               ; preds = %13
  %26 = icmp eq i64 %12, %7, !dbg !114
  br i1 %26, label %49, label %27, !dbg !114

27:                                               ; preds = %25
  %28 = and i64 %7, 8, !dbg !114
  %29 = icmp eq i64 %28, 0, !dbg !114
  br i1 %29, label %47, label %30, !dbg !114

30:                                               ; preds = %9, %27
  %31 = phi i64 [ %12, %27 ], [ 0, %9 ]
  %32 = and i64 %7, 2147483640, !dbg !114
  br label %33, !dbg !114

33:                                               ; preds = %33, %30
  %34 = phi i64 [ %31, %30 ], [ %43, %33 ], !dbg !115
  %35 = getelementptr inbounds i16, ptr %2, i64 %34, !dbg !116
  %36 = load <8 x i16>, ptr %35, align 2, !dbg !116, !tbaa !36
  %37 = freeze <8 x i16> %36
  %38 = udiv <8 x i16> %37, <i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100>
  %39 = getelementptr inbounds i16, ptr %0, i64 %34, !dbg !117
  store <8 x i16> %38, ptr %39, align 2, !dbg !118, !tbaa !36
  %40 = mul <8 x i16> %38, <i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100, i16 100>
  %41 = sub <8 x i16> %37, %40
  %42 = getelementptr inbounds i16, ptr %1, i64 %34, !dbg !119
  store <8 x i16> %41, ptr %42, align 2, !dbg !120, !tbaa !36
  %43 = add nuw i64 %34, 8, !dbg !115
  %44 = icmp eq i64 %43, %32, !dbg !115
  br i1 %44, label %45, label %33, !dbg !115, !llvm.loop !123

45:                                               ; preds = %33
  %46 = icmp eq i64 %32, %7, !dbg !114
  br i1 %46, label %49, label %47, !dbg !114

47:                                               ; preds = %6, %27, %45
  %48 = phi i64 [ 0, %6 ], [ %12, %27 ], [ %32, %45 ]
  br label %50, !dbg !114

49:                                               ; preds = %50, %25, %45, %4
  ret void, !dbg !124

50:                                               ; preds = %47, %50
  %51 = phi i64 [ %58, %50 ], [ %48, %47 ]
  %52 = getelementptr inbounds i16, ptr %2, i64 %51, !dbg !116
  %53 = load i16, ptr %52, align 2, !dbg !116, !tbaa !36
  %54 = udiv i16 %53, 100
  %55 = getelementptr inbounds i16, ptr %0, i64 %51, !dbg !117
  store i16 %54, ptr %55, align 2, !dbg !118, !tbaa !36
  %56 = urem i16 %53, 100
  %57 = getelementptr inbounds i16, ptr %1, i64 %51, !dbg !119
  store i16 %56, ptr %57, align 2, !dbg !120, !tbaa !36
  %58 = add nuw nsw i64 %51, 1, !dbg !115
  %59 = icmp eq i64 %58, %7, !dbg !113
  br i1 %59, label %49, label %50, !dbg !114, !llvm.loop !125
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n14_div_by_varPiPKiii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !126 {
  %5 = icmp sgt i32 %3, 0, !dbg !127
  br i1 %5, label %6, label %25, !dbg !128

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !127
  %8 = and i64 %7, 3, !dbg !128
  %9 = icmp ult i32 %3, 4, !dbg !128
  br i1 %9, label %12, label %10, !dbg !128

10:                                               ; preds = %6
  %11 = and i64 %7, 2147483644, !dbg !128
  br label %26, !dbg !128

12:                                               ; preds = %26, %6
  %13 = phi i64 [ 0, %6 ], [ %48, %26 ]
  %14 = icmp eq i64 %8, 0, !dbg !128
  br i1 %14, label %25, label %15, !dbg !128

15:                                               ; preds = %12, %15
  %16 = phi i64 [ %22, %15 ], [ %13, %12 ]
  %17 = phi i64 [ %23, %15 ], [ 0, %12 ]
  %18 = getelementptr inbounds i32, ptr %1, i64 %16, !dbg !129
  %19 = load i32, ptr %18, align 4, !dbg !129, !tbaa !15
  %20 = sdiv i32 %19, %2, !dbg !130
  %21 = getelementptr inbounds i32, ptr %0, i64 %16, !dbg !131
  store i32 %20, ptr %21, align 4, !dbg !132, !tbaa !15
  %22 = add nuw nsw i64 %16, 1, !dbg !133
  %23 = add i64 %17, 1, !dbg !128
  %24 = icmp eq i64 %23, %8, !dbg !128
  br i1 %24, label %25, label %15, !dbg !128, !llvm.loop !134

25:                                               ; preds = %12, %15, %4
  ret void, !dbg !136

26:                                               ; preds = %26, %10
  %27 = phi i64 [ 0, %10 ], [ %48, %26 ]
  %28 = phi i64 [ 0, %10 ], [ %49, %26 ]
  %29 = getelementptr inbounds i32, ptr %1, i64 %27, !dbg !129
  %30 = load i32, ptr %29, align 4, !dbg !129, !tbaa !15
  %31 = sdiv i32 %30, %2, !dbg !130
  %32 = getelementptr inbounds i32, ptr %0, i64 %27, !dbg !131
  store i32 %31, ptr %32, align 4, !dbg !132, !tbaa !15
  %33 = or disjoint i64 %27, 1, !dbg !133
  %34 = getelementptr inbounds i32, ptr %1, i64 %33, !dbg !129
  %35 = load i32, ptr %34, align 4, !dbg !129, !tbaa !15
  %36 = sdiv i32 %35, %2, !dbg !130
  %37 = getelementptr inbounds i32, ptr %0, i64 %33, !dbg !131
  store i32 %36, ptr %37, align 4, !dbg !132, !tbaa !15
  %38 = or disjoint i64 %27, 2, !dbg !133
  %39 = getelementptr inbounds i32, ptr %1, i64 %38, !dbg !129
  %40 = load i32, ptr %39, align 4, !dbg !129, !tbaa !15
  %41 = sdiv i32 %40, %2, !dbg !130
  %42 = getelementptr inbounds i32, ptr %0, i64 %38, !dbg !131
  store i32 %41, ptr %42, align 4, !dbg !132, !tbaa !15
  %43 = or disjoint i64 %27, 3, !dbg !133
  %44 = getelementptr inbounds i32, ptr %1, i64 %43, !dbg !129
  %45 = load i32, ptr %44, align 4, !dbg !129, !tbaa !15
  %46 = sdiv i32 %45, %2, !dbg !130
  %47 = getelementptr inbounds i32, ptr %0, i64 %43, !dbg !131
  store i32 %46, ptr %47, align 4, !dbg !132, !tbaa !15
  %48 = add nuw nsw i64 %27, 4, !dbg !133
  %49 = add i64 %28, 4, !dbg !128
  %50 = icmp eq i64 %49, %11, !dbg !128
  br i1 %50, label %12, label %26, !dbg !128, !llvm.loop !137
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n14_mod_neg3_i8PaPKai(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !139 {
  %4 = icmp sgt i32 %2, 0, !dbg !140
  br i1 %4, label %5, label %40, !dbg !141

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !140
  %7 = icmp ult i32 %2, 16, !dbg !141
  br i1 %7, label %38, label %8, !dbg !141

8:                                                ; preds = %5
  %9 = icmp ult i32 %2, 32, !dbg !141
  br i1 %9, label %25, label %10, !dbg !141

10:                                               ; preds = %8
  %11 = and i64 %6, 2147483616, !dbg !141
  br label %12, !dbg !141

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %18, %12 ], !dbg !142
  %14 = getelementptr inbounds i8, ptr %1, i64 %13, !dbg !143
  %15 = load <32 x i8>, ptr %14, align 1, !dbg !143, !tbaa !56
  %16 = srem <32 x i8> %15, <i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3>, !dbg !144
  %17 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !145
  store <32 x i8> %16, ptr %17, align 1, !dbg !146, !tbaa !56
  %18 = add nuw i64 %13, 32, !dbg !142
  %19 = icmp eq i64 %18, %11, !dbg !142
  br i1 %19, label %20, label %12, !dbg !142, !llvm.loop !147

20:                                               ; preds = %12
  %21 = icmp eq i64 %11, %6, !dbg !141
  br i1 %21, label %40, label %22, !dbg !141

22:                                               ; preds = %20
  %23 = and i64 %6, 16, !dbg !141
  %24 = icmp eq i64 %23, 0, !dbg !141
  br i1 %24, label %38, label %25, !dbg !141

25:                                               ; preds = %8, %22
  %26 = phi i64 [ %11, %22 ], [ 0, %8 ]
  %27 = and i64 %6, 2147483632, !dbg !141
  br label %28, !dbg !141

28:                                               ; preds = %28, %25
  %29 = phi i64 [ %26, %25 ], [ %34, %28 ], !dbg !142
  %30 = getelementptr inbounds i8, ptr %1, i64 %29, !dbg !143
  %31 = load <16 x i8>, ptr %30, align 1, !dbg !143, !tbaa !56
  %32 = srem <16 x i8> %31, <i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3, i8 3>, !dbg !144
  %33 = getelementptr inbounds i8, ptr %0, i64 %29, !dbg !145
  store <16 x i8> %32, ptr %33, align 1, !dbg !146, !tbaa !56
  %34 = add nuw i64 %29, 16, !dbg !142
  %35 = icmp eq i64 %34, %27, !dbg !142
  br i1 %35, label %36, label %28, !dbg !142, !llvm.loop !149

36:                                               ; preds = %28
  %37 = icmp eq i64 %27, %6, !dbg !141
  br i1 %37, label %40, label %38, !dbg !141

38:                                               ; preds = %5, %22, %36
  %39 = phi i64 [ 0, %5 ], [ %11, %22 ], [ %27, %36 ]
  br label %41, !dbg !141

40:                                               ; preds = %41, %20, %36, %3
  ret void, !dbg !150

41:                                               ; preds = %38, %41
  %42 = phi i64 [ %47, %41 ], [ %39, %38 ]
  %43 = getelementptr inbounds i8, ptr %1, i64 %42, !dbg !143
  %44 = load i8, ptr %43, align 1, !dbg !143, !tbaa !56
  %45 = srem i8 %44, 3, !dbg !144
  %46 = getelementptr inbounds i8, ptr %0, i64 %42, !dbg !145
  store i8 %45, ptr %46, align 1, !dbg !146, !tbaa !56
  %47 = add nuw nsw i64 %42, 1, !dbg !142
  %48 = icmp eq i64 %47, %6, !dbg !140
  br i1 %48, label %40, label %41, !dbg !141, !llvm.loop !151
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n14_var_shifts_divmod.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n14_shl_var_u32", scope: !1, file: !1, line: 4, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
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
!19 = !DILocation(line: 6, column: 47, scope: !8)
!20 = !DILocation(line: 6, column: 52, scope: !8)
!21 = !DILocation(line: 6, column: 43, scope: !8)
!22 = !DILocation(line: 6, column: 31, scope: !8)
!23 = !DILocation(line: 6, column: 36, scope: !8)
!24 = distinct !{!24, !12, !25, !26, !27, !28}
!25 = !DILocation(line: 6, column: 56, scope: !8)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!"llvm.loop.isvectorized", i32 1}
!28 = !{!"llvm.loop.unroll.runtime.disable"}
!29 = !DILocation(line: 7, column: 1, scope: !8)
!30 = distinct !{!30, !12, !25, !26, !28, !27}
!31 = distinct !DISubprogram(name: "n14_ashr_var_i16", scope: !1, file: !1, line: 9, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 11, column: 21, scope: !31)
!33 = !DILocation(line: 11, column: 3, scope: !31)
!34 = !DILocation(line: 11, column: 26, scope: !31)
!35 = !DILocation(line: 11, column: 46, scope: !31)
!36 = !{!37, !37, i64 0}
!37 = !{!"short", !17, i64 0}
!38 = !DILocation(line: 11, column: 55, scope: !31)
!39 = !DILocation(line: 11, column: 60, scope: !31)
!40 = !DILocation(line: 11, column: 51, scope: !31)
!41 = !DILocation(line: 11, column: 31, scope: !31)
!42 = !DILocation(line: 11, column: 36, scope: !31)
!43 = distinct !{!43, !33, !44, !26, !27, !28}
!44 = !DILocation(line: 11, column: 65, scope: !31)
!45 = distinct !{!45, !33, !44, !26, !27, !28}
!46 = !DILocation(line: 12, column: 1, scope: !31)
!47 = distinct !{!47, !33, !44, !26, !28, !27}
!48 = distinct !DISubprogram(name: "n14_lshr_var_u64", scope: !1, file: !1, line: 14, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DILocation(line: 16, column: 21, scope: !48)
!50 = !DILocation(line: 16, column: 3, scope: !48)
!51 = !DILocation(line: 16, column: 26, scope: !48)
!52 = !DILocation(line: 16, column: 38, scope: !48)
!53 = !{!54, !54, i64 0}
!54 = !{!"long", !17, i64 0}
!55 = !DILocation(line: 16, column: 47, scope: !48)
!56 = !{!17, !17, i64 0}
!57 = !DILocation(line: 16, column: 52, scope: !48)
!58 = !DILocation(line: 16, column: 43, scope: !48)
!59 = !DILocation(line: 16, column: 31, scope: !48)
!60 = !DILocation(line: 16, column: 36, scope: !48)
!61 = distinct !{!61, !50, !62, !26, !27, !28}
!62 = !DILocation(line: 16, column: 56, scope: !48)
!63 = !DILocation(line: 17, column: 1, scope: !48)
!64 = distinct !{!64, !50, !62, !26, !28, !27}
!65 = distinct !DISubprogram(name: "n14_shift_uniform", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = !DILocation(line: 20, column: 21, scope: !65)
!67 = !DILocation(line: 20, column: 3, scope: !65)
!68 = !DILocation(line: 20, column: 26, scope: !65)
!69 = !DILocation(line: 20, column: 38, scope: !65)
!70 = !DILocation(line: 20, column: 43, scope: !65)
!71 = !DILocation(line: 20, column: 36, scope: !65)
!72 = distinct !{!72, !67, !73, !26, !27, !28}
!73 = !DILocation(line: 20, column: 46, scope: !65)
!74 = !DILocation(line: 21, column: 1, scope: !65)
!75 = distinct !{!75, !67, !73, !26, !28, !27}
!76 = distinct !DISubprogram(name: "n14_div7_i32", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = !DILocation(line: 24, column: 21, scope: !76)
!78 = !DILocation(line: 24, column: 3, scope: !76)
!79 = !DILocation(line: 24, column: 26, scope: !76)
!80 = !DILocation(line: 24, column: 38, scope: !76)
!81 = !DILocation(line: 24, column: 43, scope: !76)
!82 = !DILocation(line: 24, column: 31, scope: !76)
!83 = !DILocation(line: 24, column: 36, scope: !76)
!84 = distinct !{!84, !78, !85, !26, !27, !28}
!85 = !DILocation(line: 24, column: 45, scope: !76)
!86 = !DILocation(line: 25, column: 1, scope: !76)
!87 = distinct !{!87, !78, !85, !26, !28, !27}
!88 = distinct !DISubprogram(name: "n14_mod10_u32", scope: !1, file: !1, line: 27, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = !DILocation(line: 29, column: 21, scope: !88)
!90 = !DILocation(line: 29, column: 3, scope: !88)
!91 = !DILocation(line: 29, column: 26, scope: !88)
!92 = !DILocation(line: 29, column: 38, scope: !88)
!93 = !DILocation(line: 29, column: 43, scope: !88)
!94 = !DILocation(line: 29, column: 31, scope: !88)
!95 = !DILocation(line: 29, column: 36, scope: !88)
!96 = distinct !{!96, !90, !97, !26, !27, !28}
!97 = !DILocation(line: 29, column: 45, scope: !88)
!98 = !DILocation(line: 30, column: 1, scope: !88)
!99 = distinct !{!99, !90, !97, !26, !28, !27}
!100 = distinct !DISubprogram(name: "n14_div_pow2_signed", scope: !1, file: !1, line: 32, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = !DILocation(line: 34, column: 21, scope: !100)
!102 = !DILocation(line: 34, column: 3, scope: !100)
!103 = !DILocation(line: 34, column: 26, scope: !100)
!104 = !DILocation(line: 34, column: 38, scope: !100)
!105 = !DILocation(line: 34, column: 43, scope: !100)
!106 = !DILocation(line: 34, column: 31, scope: !100)
!107 = !DILocation(line: 34, column: 36, scope: !100)
!108 = distinct !{!108, !102, !109, !26, !27, !28}
!109 = !DILocation(line: 34, column: 45, scope: !100)
!110 = !DILocation(line: 35, column: 1, scope: !100)
!111 = distinct !{!111, !102, !109, !26, !28, !27}
!112 = distinct !DISubprogram(name: "n14_divmod_u16", scope: !1, file: !1, line: 37, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!113 = !DILocation(line: 39, column: 21, scope: !112)
!114 = !DILocation(line: 39, column: 3, scope: !112)
!115 = !DILocation(line: 39, column: 26, scope: !112)
!116 = !DILocation(line: 39, column: 40, scope: !112)
!117 = !DILocation(line: 39, column: 33, scope: !112)
!118 = !DILocation(line: 39, column: 38, scope: !112)
!119 = !DILocation(line: 39, column: 52, scope: !112)
!120 = !DILocation(line: 39, column: 57, scope: !112)
!121 = distinct !{!121, !114, !122, !26, !27, !28}
!122 = !DILocation(line: 39, column: 71, scope: !112)
!123 = distinct !{!123, !114, !122, !26, !27, !28}
!124 = !DILocation(line: 40, column: 1, scope: !112)
!125 = distinct !{!125, !114, !122, !26, !28, !27}
!126 = distinct !DISubprogram(name: "n14_div_by_var", scope: !1, file: !1, line: 42, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = !DILocation(line: 45, column: 21, scope: !126)
!128 = !DILocation(line: 45, column: 3, scope: !126)
!129 = !DILocation(line: 45, column: 38, scope: !126)
!130 = !DILocation(line: 45, column: 43, scope: !126)
!131 = !DILocation(line: 45, column: 31, scope: !126)
!132 = !DILocation(line: 45, column: 36, scope: !126)
!133 = !DILocation(line: 45, column: 26, scope: !126)
!134 = distinct !{!134, !135}
!135 = !{!"llvm.loop.unroll.disable"}
!136 = !DILocation(line: 46, column: 1, scope: !126)
!137 = distinct !{!137, !128, !138, !26}
!138 = !DILocation(line: 45, column: 45, scope: !126)
!139 = distinct !DISubprogram(name: "n14_mod_neg3_i8", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!140 = !DILocation(line: 49, column: 21, scope: !139)
!141 = !DILocation(line: 49, column: 3, scope: !139)
!142 = !DILocation(line: 49, column: 26, scope: !139)
!143 = !DILocation(line: 49, column: 45, scope: !139)
!144 = !DILocation(line: 49, column: 50, scope: !139)
!145 = !DILocation(line: 49, column: 31, scope: !139)
!146 = !DILocation(line: 49, column: 36, scope: !139)
!147 = distinct !{!147, !141, !148, !26, !27, !28}
!148 = !DILocation(line: 49, column: 54, scope: !139)
!149 = distinct !{!149, !141, !148, !26, !27, !28}
!150 = !DILocation(line: 50, column: 1, scope: !139)
!151 = distinct !{!151, !141, !148, !26, !28, !27}
