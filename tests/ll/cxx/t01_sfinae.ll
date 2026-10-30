; ModuleID = 't01_sfinae.cpp'
source_filename = "t01_sfinae.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z15transform_arrayIiEvPT_PKS0_m = comdat any

$_Z15transform_arrayItEvPT_PKS0_m = comdat any

$_Z15transform_arrayIfEvPT_PKS0_m = comdat any

$_Z15transform_arrayIdEvPT_PKS0_m = comdat any

$_Z11sum_widenedIilENSt3__19enable_ifIXsr3stdE15is_arithmetic_vIT_EET0_E4typeEPKS2_m = comdat any

$_Z11sum_widenedIfdENSt3__19enable_ifIXsr3stdE15is_arithmetic_vIT_EET0_E4typeEPKS2_m = comdat any

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_Z15transform_arrayIiEvPT_PKS0_m(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat !dbg !8 {
  %4 = icmp eq i64 %2, 0, !dbg !11
  br i1 %4, label %23, label %5, !dbg !12

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 8, !dbg !12
  br i1 %6, label %21, label %7, !dbg !12

7:                                                ; preds = %5
  %8 = and i64 %2, -8, !dbg !12
  br label %9, !dbg !12

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %17, %9 ], !dbg !13
  %11 = getelementptr inbounds i32, ptr %1, i64 %10, !dbg !14
  %12 = load <8 x i32>, ptr %11, align 4, !dbg !14, !tbaa !15
  %13 = ashr <8 x i32> %12, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !19
  %14 = xor <8 x i32> %13, %12, !dbg !22
  %15 = add nsw <8 x i32> %14, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>, !dbg !23
  %16 = getelementptr inbounds i32, ptr %0, i64 %10, !dbg !24
  store <8 x i32> %15, ptr %16, align 4, !dbg !25, !tbaa !15
  %17 = add nuw i64 %10, 8, !dbg !13
  %18 = icmp eq i64 %17, %8, !dbg !13
  br i1 %18, label %19, label %9, !dbg !13, !llvm.loop !26

19:                                               ; preds = %9
  %20 = icmp eq i64 %8, %2, !dbg !12
  br i1 %20, label %23, label %21, !dbg !12

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %8, %19 ]
  br label %24, !dbg !12

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !31

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %32, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !14
  %27 = load i32, ptr %26, align 4, !dbg !14, !tbaa !15
  %28 = ashr i32 %27, 1, !dbg !19
  %29 = xor i32 %28, %27, !dbg !22
  %30 = add nsw i32 %29, 3, !dbg !23
  %31 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !24
  store i32 %30, ptr %31, align 4, !dbg !25, !tbaa !15
  %32 = add nuw i64 %25, 1, !dbg !13
  %33 = icmp eq i64 %32, %2, !dbg !11
  br i1 %33, label %23, label %24, !dbg !12, !llvm.loop !32
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_Z15transform_arrayItEvPT_PKS0_m(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat !dbg !33 {
  %4 = icmp eq i64 %2, 0, !dbg !34
  br i1 %4, label %43, label %5, !dbg !35

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 8, !dbg !35
  br i1 %6, label %41, label %7, !dbg !35

7:                                                ; preds = %5
  %8 = icmp ult i64 %2, 16, !dbg !35
  br i1 %8, label %26, label %9, !dbg !35

9:                                                ; preds = %7
  %10 = and i64 %2, -16, !dbg !35
  br label %11, !dbg !35

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %19, %11 ], !dbg !36
  %13 = getelementptr inbounds i16, ptr %1, i64 %12, !dbg !37
  %14 = load <16 x i16>, ptr %13, align 2, !dbg !37, !tbaa !38
  %15 = lshr <16 x i16> %14, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>
  %16 = xor <16 x i16> %15, %14, !dbg !40
  %17 = add <16 x i16> %16, <i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3>, !dbg !43
  %18 = getelementptr inbounds i16, ptr %0, i64 %12, !dbg !44
  store <16 x i16> %17, ptr %18, align 2, !dbg !45, !tbaa !38
  %19 = add nuw i64 %12, 16, !dbg !36
  %20 = icmp eq i64 %19, %10, !dbg !36
  br i1 %20, label %21, label %11, !dbg !36, !llvm.loop !46

21:                                               ; preds = %11
  %22 = icmp eq i64 %10, %2, !dbg !35
  br i1 %22, label %43, label %23, !dbg !35

23:                                               ; preds = %21
  %24 = and i64 %2, 8, !dbg !35
  %25 = icmp eq i64 %24, 0, !dbg !35
  br i1 %25, label %41, label %26, !dbg !35

26:                                               ; preds = %7, %23
  %27 = phi i64 [ %10, %23 ], [ 0, %7 ]
  %28 = and i64 %2, -8, !dbg !35
  br label %29, !dbg !35

29:                                               ; preds = %29, %26
  %30 = phi i64 [ %27, %26 ], [ %37, %29 ], !dbg !36
  %31 = getelementptr inbounds i16, ptr %1, i64 %30, !dbg !37
  %32 = load <8 x i16>, ptr %31, align 2, !dbg !37, !tbaa !38
  %33 = lshr <8 x i16> %32, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>
  %34 = xor <8 x i16> %33, %32, !dbg !40
  %35 = add <8 x i16> %34, <i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3>, !dbg !43
  %36 = getelementptr inbounds i16, ptr %0, i64 %30, !dbg !44
  store <8 x i16> %35, ptr %36, align 2, !dbg !45, !tbaa !38
  %37 = add nuw i64 %30, 8, !dbg !36
  %38 = icmp eq i64 %37, %28, !dbg !36
  br i1 %38, label %39, label %29, !dbg !36, !llvm.loop !48

39:                                               ; preds = %29
  %40 = icmp eq i64 %28, %2, !dbg !35
  br i1 %40, label %43, label %41, !dbg !35

41:                                               ; preds = %5, %23, %39
  %42 = phi i64 [ 0, %5 ], [ %10, %23 ], [ %28, %39 ]
  br label %44, !dbg !35

43:                                               ; preds = %44, %21, %39, %3
  ret void, !dbg !49

44:                                               ; preds = %41, %44
  %45 = phi i64 [ %52, %44 ], [ %42, %41 ]
  %46 = getelementptr inbounds i16, ptr %1, i64 %45, !dbg !37
  %47 = load i16, ptr %46, align 2, !dbg !37, !tbaa !38
  %48 = lshr i16 %47, 1
  %49 = xor i16 %48, %47, !dbg !40
  %50 = add i16 %49, 3, !dbg !43
  %51 = getelementptr inbounds i16, ptr %0, i64 %45, !dbg !44
  store i16 %50, ptr %51, align 2, !dbg !45, !tbaa !38
  %52 = add nuw i64 %45, 1, !dbg !36
  %53 = icmp eq i64 %52, %2, !dbg !34
  br i1 %53, label %43, label %44, !dbg !35, !llvm.loop !50
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_Z15transform_arrayIfEvPT_PKS0_m(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat !dbg !51 {
  %4 = icmp eq i64 %2, 0, !dbg !52
  br i1 %4, label %21, label %5, !dbg !53

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 8, !dbg !53
  br i1 %6, label %19, label %7, !dbg !53

7:                                                ; preds = %5
  %8 = and i64 %2, -8, !dbg !53
  br label %9, !dbg !53

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !54
  %11 = getelementptr inbounds float, ptr %1, i64 %10, !dbg !55
  %12 = load <8 x float>, ptr %11, align 4, !dbg !55, !tbaa !56
  %13 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %12, <8 x float> <float 1.500000e+00, float 1.500000e+00, float 1.500000e+00, float 1.500000e+00, float 1.500000e+00, float 1.500000e+00, float 1.500000e+00, float 1.500000e+00>, <8 x float> <float 2.500000e-01, float 2.500000e-01, float 2.500000e-01, float 2.500000e-01, float 2.500000e-01, float 2.500000e-01, float 2.500000e-01, float 2.500000e-01>), !dbg !58
  %14 = getelementptr inbounds float, ptr %0, i64 %10, !dbg !61
  store <8 x float> %13, ptr %14, align 4, !dbg !62, !tbaa !56
  %15 = add nuw i64 %10, 8, !dbg !54
  %16 = icmp eq i64 %15, %8, !dbg !54
  br i1 %16, label %17, label %9, !dbg !54, !llvm.loop !63

17:                                               ; preds = %9
  %18 = icmp eq i64 %8, %2, !dbg !53
  br i1 %18, label %21, label %19, !dbg !53

19:                                               ; preds = %5, %17
  %20 = phi i64 [ 0, %5 ], [ %8, %17 ]
  br label %22, !dbg !53

21:                                               ; preds = %22, %17, %3
  ret void, !dbg !65

22:                                               ; preds = %19, %22
  %23 = phi i64 [ %28, %22 ], [ %20, %19 ]
  %24 = getelementptr inbounds float, ptr %1, i64 %23, !dbg !55
  %25 = load float, ptr %24, align 4, !dbg !55, !tbaa !56
  %26 = tail call noundef float @llvm.fmuladd.f32(float %25, float 1.500000e+00, float 2.500000e-01), !dbg !58
  %27 = getelementptr inbounds float, ptr %0, i64 %23, !dbg !61
  store float %26, ptr %27, align 4, !dbg !62, !tbaa !56
  %28 = add nuw i64 %23, 1, !dbg !54
  %29 = icmp eq i64 %28, %2, !dbg !52
  br i1 %29, label %21, label %22, !dbg !53, !llvm.loop !66
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_Z15transform_arrayIdEvPT_PKS0_m(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat !dbg !67 {
  %4 = icmp eq i64 %2, 0, !dbg !68
  br i1 %4, label %21, label %5, !dbg !69

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 4, !dbg !69
  br i1 %6, label %19, label %7, !dbg !69

7:                                                ; preds = %5
  %8 = and i64 %2, -4, !dbg !69
  br label %9, !dbg !69

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !70
  %11 = getelementptr inbounds double, ptr %1, i64 %10, !dbg !71
  %12 = load <4 x double>, ptr %11, align 8, !dbg !71, !tbaa !72
  %13 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %12, <4 x double> <double 1.500000e+00, double 1.500000e+00, double 1.500000e+00, double 1.500000e+00>, <4 x double> <double 2.500000e-01, double 2.500000e-01, double 2.500000e-01, double 2.500000e-01>), !dbg !74
  %14 = getelementptr inbounds double, ptr %0, i64 %10, !dbg !77
  store <4 x double> %13, ptr %14, align 8, !dbg !78, !tbaa !72
  %15 = add nuw i64 %10, 4, !dbg !70
  %16 = icmp eq i64 %15, %8, !dbg !70
  br i1 %16, label %17, label %9, !dbg !70, !llvm.loop !79

17:                                               ; preds = %9
  %18 = icmp eq i64 %8, %2, !dbg !69
  br i1 %18, label %21, label %19, !dbg !69

19:                                               ; preds = %5, %17
  %20 = phi i64 [ 0, %5 ], [ %8, %17 ]
  br label %22, !dbg !69

21:                                               ; preds = %22, %17, %3
  ret void, !dbg !81

22:                                               ; preds = %19, %22
  %23 = phi i64 [ %28, %22 ], [ %20, %19 ]
  %24 = getelementptr inbounds double, ptr %1, i64 %23, !dbg !71
  %25 = load double, ptr %24, align 8, !dbg !71, !tbaa !72
  %26 = tail call noundef double @llvm.fmuladd.f64(double %25, double 1.500000e+00, double 2.500000e-01), !dbg !74
  %27 = getelementptr inbounds double, ptr %0, i64 %23, !dbg !77
  store double %26, ptr %27, align 8, !dbg !78, !tbaa !72
  %28 = add nuw i64 %23, 1, !dbg !70
  %29 = icmp eq i64 %28, %2, !dbg !68
  br i1 %29, label %21, label %22, !dbg !69, !llvm.loop !82
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_Z11sum_widenedIilENSt3__19enable_ifIXsr3stdE15is_arithmetic_vIT_EET0_E4typeEPKS2_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #1 comdat !dbg !83 {
  %3 = icmp eq i64 %1, 0, !dbg !84
  br i1 %3, label %23, label %4, !dbg !85

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 4, !dbg !85
  br i1 %5, label %20, label %6, !dbg !85

6:                                                ; preds = %4
  %7 = and i64 %1, -4, !dbg !85
  br label %8, !dbg !85

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %15, %8 ], !dbg !86
  %10 = phi <4 x i64> [ zeroinitializer, %6 ], [ %14, %8 ]
  %11 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !87
  %12 = load <4 x i32>, ptr %11, align 4, !dbg !87, !tbaa !15
  %13 = sext <4 x i32> %12 to <4 x i64>, !dbg !87
  %14 = add <4 x i64> %10, %13, !dbg !88
  %15 = add nuw i64 %9, 4, !dbg !86
  %16 = icmp eq i64 %15, %7, !dbg !86
  br i1 %16, label %17, label %8, !dbg !86, !llvm.loop !89

17:                                               ; preds = %8
  %18 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %14), !dbg !85
  %19 = icmp eq i64 %7, %1, !dbg !85
  br i1 %19, label %23, label %20, !dbg !85

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %7, %17 ]
  %22 = phi i64 [ 0, %4 ], [ %18, %17 ]
  br label %25, !dbg !85

23:                                               ; preds = %25, %17, %2
  %24 = phi i64 [ 0, %2 ], [ %18, %17 ], [ %31, %25 ], !dbg !91
  ret i64 %24, !dbg !92

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %32, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %31, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i32, ptr %0, i64 %26, !dbg !87
  %29 = load i32, ptr %28, align 4, !dbg !87, !tbaa !15
  %30 = sext i32 %29 to i64, !dbg !87
  %31 = add nsw i64 %27, %30, !dbg !88
  %32 = add nuw i64 %26, 1, !dbg !86
  %33 = icmp eq i64 %32, %1, !dbg !84
  br i1 %33, label %23, label %25, !dbg !85, !llvm.loop !93
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef double @_Z11sum_widenedIfdENSt3__19enable_ifIXsr3stdE15is_arithmetic_vIT_EET0_E4typeEPKS2_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #1 comdat !dbg !94 {
  %3 = icmp eq i64 %1, 0, !dbg !95
  br i1 %3, label %25, label %4, !dbg !96

4:                                                ; preds = %2
  %5 = and i64 %1, 7, !dbg !96
  %6 = icmp ult i64 %1, 8, !dbg !96
  br i1 %6, label %9, label %7, !dbg !96

7:                                                ; preds = %4
  %8 = and i64 %1, -8, !dbg !96
  br label %27, !dbg !96

9:                                                ; preds = %27, %4
  %10 = phi double [ undef, %4 ], [ %69, %27 ]
  %11 = phi i64 [ 0, %4 ], [ %70, %27 ]
  %12 = phi double [ 0.000000e+00, %4 ], [ %69, %27 ]
  %13 = icmp eq i64 %5, 0, !dbg !96
  br i1 %13, label %25, label %14, !dbg !96

14:                                               ; preds = %9, %14
  %15 = phi i64 [ %22, %14 ], [ %11, %9 ]
  %16 = phi double [ %21, %14 ], [ %12, %9 ]
  %17 = phi i64 [ %23, %14 ], [ 0, %9 ]
  %18 = getelementptr inbounds float, ptr %0, i64 %15, !dbg !97
  %19 = load float, ptr %18, align 4, !dbg !97, !tbaa !56
  %20 = fpext float %19 to double, !dbg !97
  %21 = fadd double %16, %20, !dbg !98
  %22 = add nuw i64 %15, 1, !dbg !99
  %23 = add i64 %17, 1, !dbg !96
  %24 = icmp eq i64 %23, %5, !dbg !96
  br i1 %24, label %25, label %14, !dbg !96, !llvm.loop !100

25:                                               ; preds = %9, %14, %2
  %26 = phi double [ 0.000000e+00, %2 ], [ %10, %9 ], [ %21, %14 ], !dbg !102
  ret double %26, !dbg !103

27:                                               ; preds = %27, %7
  %28 = phi i64 [ 0, %7 ], [ %70, %27 ]
  %29 = phi double [ 0.000000e+00, %7 ], [ %69, %27 ]
  %30 = phi i64 [ 0, %7 ], [ %71, %27 ]
  %31 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !97
  %32 = load float, ptr %31, align 4, !dbg !97, !tbaa !56
  %33 = fpext float %32 to double, !dbg !97
  %34 = fadd double %29, %33, !dbg !98
  %35 = or disjoint i64 %28, 1, !dbg !99
  %36 = getelementptr inbounds float, ptr %0, i64 %35, !dbg !97
  %37 = load float, ptr %36, align 4, !dbg !97, !tbaa !56
  %38 = fpext float %37 to double, !dbg !97
  %39 = fadd double %34, %38, !dbg !98
  %40 = or disjoint i64 %28, 2, !dbg !99
  %41 = getelementptr inbounds float, ptr %0, i64 %40, !dbg !97
  %42 = load float, ptr %41, align 4, !dbg !97, !tbaa !56
  %43 = fpext float %42 to double, !dbg !97
  %44 = fadd double %39, %43, !dbg !98
  %45 = or disjoint i64 %28, 3, !dbg !99
  %46 = getelementptr inbounds float, ptr %0, i64 %45, !dbg !97
  %47 = load float, ptr %46, align 4, !dbg !97, !tbaa !56
  %48 = fpext float %47 to double, !dbg !97
  %49 = fadd double %44, %48, !dbg !98
  %50 = or disjoint i64 %28, 4, !dbg !99
  %51 = getelementptr inbounds float, ptr %0, i64 %50, !dbg !97
  %52 = load float, ptr %51, align 4, !dbg !97, !tbaa !56
  %53 = fpext float %52 to double, !dbg !97
  %54 = fadd double %49, %53, !dbg !98
  %55 = or disjoint i64 %28, 5, !dbg !99
  %56 = getelementptr inbounds float, ptr %0, i64 %55, !dbg !97
  %57 = load float, ptr %56, align 4, !dbg !97, !tbaa !56
  %58 = fpext float %57 to double, !dbg !97
  %59 = fadd double %54, %58, !dbg !98
  %60 = or disjoint i64 %28, 6, !dbg !99
  %61 = getelementptr inbounds float, ptr %0, i64 %60, !dbg !97
  %62 = load float, ptr %61, align 4, !dbg !97, !tbaa !56
  %63 = fpext float %62 to double, !dbg !97
  %64 = fadd double %59, %63, !dbg !98
  %65 = or disjoint i64 %28, 7, !dbg !99
  %66 = getelementptr inbounds float, ptr %0, i64 %65, !dbg !97
  %67 = load float, ptr %66, align 4, !dbg !97, !tbaa !56
  %68 = fpext float %67 to double, !dbg !97
  %69 = fadd double %64, %68, !dbg !98
  %70 = add nuw i64 %28, 8, !dbg !99
  %71 = add i64 %30, 8, !dbg !96
  %72 = icmp eq i64 %71, %8, !dbg !96
  br i1 %72, label %9, label %27, !dbg !96, !llvm.loop !104
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @t01_lengths() local_unnamed_addr #2 !dbg !106 {
  ret i64 26, !dbg !107
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #4

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t01_sfinae.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "transform_array<int>", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 41, column: 29, scope: !8)
!12 = !DILocation(line: 41, column: 3, scope: !8)
!13 = !DILocation(line: 41, column: 34, scope: !8)
!14 = !DILocation(line: 42, column: 29, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 10, column: 33, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "transform_elem<int>", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = distinct !DILocation(line: 42, column: 14, scope: !8)
!22 = !DILocation(line: 10, column: 28, scope: !20, inlinedAt: !21)
!23 = !DILocation(line: 10, column: 40, scope: !20, inlinedAt: !21)
!24 = !DILocation(line: 42, column: 5, scope: !8)
!25 = !DILocation(line: 42, column: 12, scope: !8)
!26 = distinct !{!26, !12, !27, !28, !29, !30}
!27 = !DILocation(line: 42, column: 35, scope: !8)
!28 = !{!"llvm.loop.mustprogress"}
!29 = !{!"llvm.loop.isvectorized", i32 1}
!30 = !{!"llvm.loop.unroll.runtime.disable"}
!31 = !DILocation(line: 43, column: 1, scope: !8)
!32 = distinct !{!32, !12, !27, !28, !30, !29}
!33 = distinct !DISubprogram(name: "transform_array<unsigned short>", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 41, column: 29, scope: !33)
!35 = !DILocation(line: 41, column: 3, scope: !33)
!36 = !DILocation(line: 41, column: 34, scope: !33)
!37 = !DILocation(line: 42, column: 29, scope: !33)
!38 = !{!39, !39, i64 0}
!39 = !{!"short", !17, i64 0}
!40 = !DILocation(line: 10, column: 28, scope: !41, inlinedAt: !42)
!41 = distinct !DISubprogram(name: "transform_elem<unsigned short>", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = distinct !DILocation(line: 42, column: 14, scope: !33)
!43 = !DILocation(line: 10, column: 40, scope: !41, inlinedAt: !42)
!44 = !DILocation(line: 42, column: 5, scope: !33)
!45 = !DILocation(line: 42, column: 12, scope: !33)
!46 = distinct !{!46, !35, !47, !28, !29, !30}
!47 = !DILocation(line: 42, column: 35, scope: !33)
!48 = distinct !{!48, !35, !47, !28, !29, !30}
!49 = !DILocation(line: 43, column: 1, scope: !33)
!50 = distinct !{!50, !35, !47, !28, !30, !29}
!51 = distinct !DISubprogram(name: "transform_array<float>", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DILocation(line: 41, column: 29, scope: !51)
!53 = !DILocation(line: 41, column: 3, scope: !51)
!54 = !DILocation(line: 41, column: 34, scope: !51)
!55 = !DILocation(line: 42, column: 29, scope: !51)
!56 = !{!57, !57, i64 0}
!57 = !{!"float", !17, i64 0}
!58 = !DILocation(line: 17, column: 21, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "transform_elem<float>", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 42, column: 14, scope: !51)
!61 = !DILocation(line: 42, column: 5, scope: !51)
!62 = !DILocation(line: 42, column: 12, scope: !51)
!63 = distinct !{!63, !53, !64, !28, !29, !30}
!64 = !DILocation(line: 42, column: 35, scope: !51)
!65 = !DILocation(line: 43, column: 1, scope: !51)
!66 = distinct !{!66, !53, !64, !28, !30, !29}
!67 = distinct !DISubprogram(name: "transform_array<double>", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 41, column: 29, scope: !67)
!69 = !DILocation(line: 41, column: 3, scope: !67)
!70 = !DILocation(line: 41, column: 34, scope: !67)
!71 = !DILocation(line: 42, column: 29, scope: !67)
!72 = !{!73, !73, i64 0}
!73 = !{!"double", !17, i64 0}
!74 = !DILocation(line: 17, column: 21, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "transform_elem<double>", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = distinct !DILocation(line: 42, column: 14, scope: !67)
!77 = !DILocation(line: 42, column: 5, scope: !67)
!78 = !DILocation(line: 42, column: 12, scope: !67)
!79 = distinct !{!79, !69, !80, !28, !29, !30}
!80 = !DILocation(line: 42, column: 35, scope: !67)
!81 = !DILocation(line: 43, column: 1, scope: !67)
!82 = distinct !{!82, !69, !80, !28, !30, !29}
!83 = distinct !DISubprogram(name: "sum_widened<int, long>", scope: !1, file: !1, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = !DILocation(line: 49, column: 29, scope: !83)
!85 = !DILocation(line: 49, column: 3, scope: !83)
!86 = !DILocation(line: 49, column: 34, scope: !83)
!87 = !DILocation(line: 50, column: 27, scope: !83)
!88 = !DILocation(line: 50, column: 7, scope: !83)
!89 = distinct !{!89, !85, !90, !28, !29, !30}
!90 = !DILocation(line: 50, column: 31, scope: !83)
!91 = !DILocation(line: 0, scope: !83)
!92 = !DILocation(line: 51, column: 3, scope: !83)
!93 = distinct !{!93, !85, !90, !28, !30, !29}
!94 = distinct !DISubprogram(name: "sum_widened<float, double>", scope: !1, file: !1, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DILocation(line: 49, column: 29, scope: !94)
!96 = !DILocation(line: 49, column: 3, scope: !94)
!97 = !DILocation(line: 50, column: 27, scope: !94)
!98 = !DILocation(line: 50, column: 7, scope: !94)
!99 = !DILocation(line: 49, column: 34, scope: !94)
!100 = distinct !{!100, !101}
!101 = !{!"llvm.loop.unroll.disable"}
!102 = !DILocation(line: 0, scope: !94)
!103 = !DILocation(line: 51, column: 3, scope: !94)
!104 = distinct !{!104, !96, !105, !28}
!105 = !DILocation(line: 50, column: 31, scope: !94)
!106 = distinct !DISubprogram(name: "t01_lengths", scope: !1, file: !1, line: 61, type: !9, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = !DILocation(line: 64, column: 3, scope: !106)
