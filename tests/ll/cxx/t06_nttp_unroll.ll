; ModuleID = 't06_nttp_unroll.cpp'
source_filename = "t06_nttp_unroll.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z3firILm4EEvPfPKfRAT__S1_m = comdat any

$_Z3firILm8EEvPfPKfRAT__S1_m = comdat any

$_Z10shift_maskILi3ELj255EEvPjm = comdat any

$_Z10shift_maskILi16ELj32767EEvPjm = comdat any

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_Z3firILm4EEvPfPKfRAT__S1_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noundef nonnull align 4 dereferenceable(16) %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !8 {
  %5 = icmp eq i64 %3, 0, !dbg !11
  br i1 %5, label %46, label %6, !dbg !12

6:                                                ; preds = %4
  %7 = load float, ptr %2, align 4, !tbaa !13
  %8 = getelementptr inbounds [4 x float], ptr %2, i64 0, i64 1
  %9 = load float, ptr %8, align 4, !tbaa !13
  %10 = getelementptr inbounds [4 x float], ptr %2, i64 0, i64 2
  %11 = load float, ptr %10, align 4, !tbaa !13
  %12 = getelementptr inbounds [4 x float], ptr %2, i64 0, i64 3
  %13 = load float, ptr %12, align 4, !tbaa !13
  %14 = icmp ult i64 %3, 8, !dbg !12
  br i1 %14, label %44, label %15, !dbg !12

15:                                               ; preds = %6
  %16 = and i64 %3, -8, !dbg !12
  %17 = insertelement <8 x float> poison, float %7, i64 0, !dbg !12
  %18 = shufflevector <8 x float> %17, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !12
  %19 = insertelement <8 x float> poison, float %9, i64 0, !dbg !12
  %20 = shufflevector <8 x float> %19, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !12
  %21 = insertelement <8 x float> poison, float %11, i64 0, !dbg !12
  %22 = shufflevector <8 x float> %21, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !12
  %23 = insertelement <8 x float> poison, float %13, i64 0, !dbg !12
  %24 = shufflevector <8 x float> %23, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !12
  br label %25, !dbg !12

25:                                               ; preds = %25, %15
  %26 = phi i64 [ 0, %15 ], [ %40, %25 ], !dbg !17
  %27 = getelementptr float, ptr %1, i64 %26, !dbg !18
  %28 = load <8 x float>, ptr %27, align 4, !dbg !18, !tbaa !13
  %29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %18, <8 x float> %28, <8 x float> zeroinitializer), !dbg !25
  %30 = getelementptr float, ptr %27, i64 1, !dbg !26
  %31 = load <8 x float>, ptr %30, align 4, !dbg !26, !tbaa !13
  %32 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %20, <8 x float> %31, <8 x float> %29), !dbg !29
  %33 = getelementptr float, ptr %27, i64 2, !dbg !30
  %34 = load <8 x float>, ptr %33, align 4, !dbg !30, !tbaa !13
  %35 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %22, <8 x float> %34, <8 x float> %32), !dbg !33
  %36 = getelementptr float, ptr %27, i64 3, !dbg !34
  %37 = load <8 x float>, ptr %36, align 4, !dbg !34, !tbaa !13
  %38 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %24, <8 x float> %37, <8 x float> %35), !dbg !37
  %39 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !38
  store <8 x float> %38, ptr %39, align 4, !dbg !39, !tbaa !13
  %40 = add nuw i64 %26, 8, !dbg !17
  %41 = icmp eq i64 %40, %16, !dbg !17
  br i1 %41, label %42, label %25, !dbg !17, !llvm.loop !40

42:                                               ; preds = %25
  %43 = icmp eq i64 %16, %3, !dbg !12
  br i1 %43, label %46, label %44, !dbg !12

44:                                               ; preds = %6, %42
  %45 = phi i64 [ 0, %6 ], [ %16, %42 ]
  br label %47, !dbg !12

46:                                               ; preds = %47, %42, %4
  ret void, !dbg !45

47:                                               ; preds = %44, %47
  %48 = phi i64 [ %62, %47 ], [ %45, %44 ]
  %49 = getelementptr float, ptr %1, i64 %48, !dbg !18
  %50 = load float, ptr %49, align 4, !dbg !18, !tbaa !13
  %51 = tail call float @llvm.fmuladd.f32(float %7, float %50, float 0.000000e+00), !dbg !25
  %52 = getelementptr float, ptr %49, i64 1, !dbg !26
  %53 = load float, ptr %52, align 4, !dbg !26, !tbaa !13
  %54 = tail call float @llvm.fmuladd.f32(float %9, float %53, float %51), !dbg !29
  %55 = getelementptr float, ptr %49, i64 2, !dbg !30
  %56 = load float, ptr %55, align 4, !dbg !30, !tbaa !13
  %57 = tail call float @llvm.fmuladd.f32(float %11, float %56, float %54), !dbg !33
  %58 = getelementptr float, ptr %49, i64 3, !dbg !34
  %59 = load float, ptr %58, align 4, !dbg !34, !tbaa !13
  %60 = tail call float @llvm.fmuladd.f32(float %13, float %59, float %57), !dbg !37
  %61 = getelementptr inbounds float, ptr %0, i64 %48, !dbg !38
  store float %60, ptr %61, align 4, !dbg !39, !tbaa !13
  %62 = add nuw i64 %48, 1, !dbg !17
  %63 = icmp eq i64 %62, %3, !dbg !11
  br i1 %63, label %46, label %47, !dbg !12, !llvm.loop !46
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_Z3firILm8EEvPfPKfRAT__S1_m(ptr noalias noundef %0, ptr noalias noundef %1, ptr noundef nonnull align 4 dereferenceable(32) %2, i64 noundef %3) local_unnamed_addr #0 comdat !dbg !47 {
  %5 = icmp eq i64 %3, 0, !dbg !48
  br i1 %5, label %74, label %6, !dbg !49

6:                                                ; preds = %4
  %7 = load float, ptr %2, align 4, !tbaa !13
  %8 = getelementptr inbounds [8 x float], ptr %2, i64 0, i64 1
  %9 = load float, ptr %8, align 4, !tbaa !13
  %10 = getelementptr inbounds [8 x float], ptr %2, i64 0, i64 2
  %11 = load float, ptr %10, align 4, !tbaa !13
  %12 = getelementptr inbounds [8 x float], ptr %2, i64 0, i64 3
  %13 = load float, ptr %12, align 4, !tbaa !13
  %14 = getelementptr inbounds [8 x float], ptr %2, i64 0, i64 4
  %15 = load float, ptr %14, align 4, !tbaa !13
  %16 = getelementptr inbounds [8 x float], ptr %2, i64 0, i64 5
  %17 = load float, ptr %16, align 4, !tbaa !13
  %18 = getelementptr inbounds [8 x float], ptr %2, i64 0, i64 6
  %19 = load float, ptr %18, align 4, !tbaa !13
  %20 = getelementptr inbounds [8 x float], ptr %2, i64 0, i64 7
  %21 = load float, ptr %20, align 4, !tbaa !13
  %22 = icmp ult i64 %3, 8, !dbg !49
  br i1 %22, label %72, label %23, !dbg !49

23:                                               ; preds = %6
  %24 = and i64 %3, -8, !dbg !49
  %25 = insertelement <8 x float> poison, float %7, i64 0, !dbg !49
  %26 = shufflevector <8 x float> %25, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  %27 = insertelement <8 x float> poison, float %9, i64 0, !dbg !49
  %28 = shufflevector <8 x float> %27, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  %29 = insertelement <8 x float> poison, float %11, i64 0, !dbg !49
  %30 = shufflevector <8 x float> %29, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  %31 = insertelement <8 x float> poison, float %13, i64 0, !dbg !49
  %32 = shufflevector <8 x float> %31, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  %33 = insertelement <8 x float> poison, float %15, i64 0, !dbg !49
  %34 = shufflevector <8 x float> %33, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  %35 = insertelement <8 x float> poison, float %17, i64 0, !dbg !49
  %36 = shufflevector <8 x float> %35, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  %37 = insertelement <8 x float> poison, float %19, i64 0, !dbg !49
  %38 = shufflevector <8 x float> %37, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  %39 = insertelement <8 x float> poison, float %21, i64 0, !dbg !49
  %40 = shufflevector <8 x float> %39, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !49
  br label %41, !dbg !49

41:                                               ; preds = %41, %23
  %42 = phi i64 [ 0, %23 ], [ %68, %41 ], !dbg !50
  %43 = getelementptr float, ptr %1, i64 %42, !dbg !51
  %44 = load <8 x float>, ptr %43, align 4, !dbg !51, !tbaa !13
  %45 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %26, <8 x float> %44, <8 x float> zeroinitializer), !dbg !58
  %46 = getelementptr float, ptr %43, i64 1, !dbg !59
  %47 = load <8 x float>, ptr %46, align 4, !dbg !59, !tbaa !13
  %48 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %28, <8 x float> %47, <8 x float> %45), !dbg !62
  %49 = getelementptr float, ptr %43, i64 2, !dbg !63
  %50 = load <8 x float>, ptr %49, align 4, !dbg !63, !tbaa !13
  %51 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %30, <8 x float> %50, <8 x float> %48), !dbg !66
  %52 = getelementptr float, ptr %43, i64 3, !dbg !67
  %53 = load <8 x float>, ptr %52, align 4, !dbg !67, !tbaa !13
  %54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %32, <8 x float> %53, <8 x float> %51), !dbg !70
  %55 = getelementptr float, ptr %43, i64 4, !dbg !71
  %56 = load <8 x float>, ptr %55, align 4, !dbg !71, !tbaa !13
  %57 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %34, <8 x float> %56, <8 x float> %54), !dbg !74
  %58 = getelementptr float, ptr %43, i64 5, !dbg !75
  %59 = load <8 x float>, ptr %58, align 4, !dbg !75, !tbaa !13
  %60 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %36, <8 x float> %59, <8 x float> %57), !dbg !78
  %61 = getelementptr float, ptr %43, i64 6, !dbg !79
  %62 = load <8 x float>, ptr %61, align 4, !dbg !79, !tbaa !13
  %63 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %38, <8 x float> %62, <8 x float> %60), !dbg !82
  %64 = getelementptr float, ptr %43, i64 7, !dbg !83
  %65 = load <8 x float>, ptr %64, align 4, !dbg !83, !tbaa !13
  %66 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %40, <8 x float> %65, <8 x float> %63), !dbg !86
  %67 = getelementptr inbounds float, ptr %0, i64 %42, !dbg !87
  store <8 x float> %66, ptr %67, align 4, !dbg !88, !tbaa !13
  %68 = add nuw i64 %42, 8, !dbg !50
  %69 = icmp eq i64 %68, %24, !dbg !50
  br i1 %69, label %70, label %41, !dbg !50, !llvm.loop !89

70:                                               ; preds = %41
  %71 = icmp eq i64 %24, %3, !dbg !49
  br i1 %71, label %74, label %72, !dbg !49

72:                                               ; preds = %6, %70
  %73 = phi i64 [ 0, %6 ], [ %24, %70 ]
  br label %75, !dbg !49

74:                                               ; preds = %75, %70, %4
  ret void, !dbg !91

75:                                               ; preds = %72, %75
  %76 = phi i64 [ %102, %75 ], [ %73, %72 ]
  %77 = getelementptr float, ptr %1, i64 %76, !dbg !51
  %78 = load float, ptr %77, align 4, !dbg !51, !tbaa !13
  %79 = tail call float @llvm.fmuladd.f32(float %7, float %78, float 0.000000e+00), !dbg !58
  %80 = getelementptr float, ptr %77, i64 1, !dbg !59
  %81 = load float, ptr %80, align 4, !dbg !59, !tbaa !13
  %82 = tail call float @llvm.fmuladd.f32(float %9, float %81, float %79), !dbg !62
  %83 = getelementptr float, ptr %77, i64 2, !dbg !63
  %84 = load float, ptr %83, align 4, !dbg !63, !tbaa !13
  %85 = tail call float @llvm.fmuladd.f32(float %11, float %84, float %82), !dbg !66
  %86 = getelementptr float, ptr %77, i64 3, !dbg !67
  %87 = load float, ptr %86, align 4, !dbg !67, !tbaa !13
  %88 = tail call float @llvm.fmuladd.f32(float %13, float %87, float %85), !dbg !70
  %89 = getelementptr float, ptr %77, i64 4, !dbg !71
  %90 = load float, ptr %89, align 4, !dbg !71, !tbaa !13
  %91 = tail call float @llvm.fmuladd.f32(float %15, float %90, float %88), !dbg !74
  %92 = getelementptr float, ptr %77, i64 5, !dbg !75
  %93 = load float, ptr %92, align 4, !dbg !75, !tbaa !13
  %94 = tail call float @llvm.fmuladd.f32(float %17, float %93, float %91), !dbg !78
  %95 = getelementptr float, ptr %77, i64 6, !dbg !79
  %96 = load float, ptr %95, align 4, !dbg !79, !tbaa !13
  %97 = tail call float @llvm.fmuladd.f32(float %19, float %96, float %94), !dbg !82
  %98 = getelementptr float, ptr %77, i64 7, !dbg !83
  %99 = load float, ptr %98, align 4, !dbg !83, !tbaa !13
  %100 = tail call float @llvm.fmuladd.f32(float %21, float %99, float %97), !dbg !86
  %101 = getelementptr inbounds float, ptr %0, i64 %76, !dbg !87
  store float %100, ptr %101, align 4, !dbg !88, !tbaa !13
  %102 = add nuw i64 %76, 1, !dbg !50
  %103 = icmp eq i64 %102, %3, !dbg !48
  br i1 %103, label %74, label %75, !dbg !49, !llvm.loop !92
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z10shift_maskILi3ELj255EEvPjm(ptr noundef %0, i64 noundef %1) local_unnamed_addr #1 comdat !dbg !93 {
  %3 = icmp eq i64 %1, 0, !dbg !94
  br i1 %3, label %20, label %4, !dbg !95

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !95
  br i1 %5, label %18, label %6, !dbg !95

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !95
  br label %8, !dbg !95

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %14, %8 ], !dbg !96
  %10 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !97
  %11 = load <8 x i32>, ptr %10, align 4, !dbg !97, !tbaa !98
  %12 = lshr <8 x i32> %11, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>, !dbg !100
  %13 = and <8 x i32> %12, <i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255>, !dbg !101
  store <8 x i32> %13, ptr %10, align 4, !dbg !102, !tbaa !98
  %14 = add nuw i64 %9, 8, !dbg !96
  %15 = icmp eq i64 %14, %7, !dbg !96
  br i1 %15, label %16, label %8, !dbg !96, !llvm.loop !103

16:                                               ; preds = %8
  %17 = icmp eq i64 %7, %1, !dbg !95
  br i1 %17, label %20, label %18, !dbg !95

18:                                               ; preds = %4, %16
  %19 = phi i64 [ 0, %4 ], [ %7, %16 ]
  br label %21, !dbg !95

20:                                               ; preds = %21, %16, %2
  ret void, !dbg !105

21:                                               ; preds = %18, %21
  %22 = phi i64 [ %27, %21 ], [ %19, %18 ]
  %23 = getelementptr inbounds i32, ptr %0, i64 %22, !dbg !97
  %24 = load i32, ptr %23, align 4, !dbg !97, !tbaa !98
  %25 = lshr i32 %24, 3, !dbg !100
  %26 = and i32 %25, 255, !dbg !101
  store i32 %26, ptr %23, align 4, !dbg !102, !tbaa !98
  %27 = add nuw i64 %22, 1, !dbg !96
  %28 = icmp eq i64 %27, %1, !dbg !94
  br i1 %28, label %20, label %21, !dbg !95, !llvm.loop !106
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z10shift_maskILi16ELj32767EEvPjm(ptr noundef %0, i64 noundef %1) local_unnamed_addr #1 comdat !dbg !107 {
  %3 = icmp eq i64 %1, 0, !dbg !108
  br i1 %3, label %20, label %4, !dbg !109

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !109
  br i1 %5, label %18, label %6, !dbg !109

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !109
  br label %8, !dbg !109

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %14, %8 ], !dbg !110
  %10 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !111
  %11 = load <8 x i32>, ptr %10, align 4, !dbg !111, !tbaa !98
  %12 = lshr <8 x i32> %11, <i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16, i32 16>, !dbg !112
  %13 = and <8 x i32> %12, <i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767, i32 32767>, !dbg !113
  store <8 x i32> %13, ptr %10, align 4, !dbg !114, !tbaa !98
  %14 = add nuw i64 %9, 8, !dbg !110
  %15 = icmp eq i64 %14, %7, !dbg !110
  br i1 %15, label %16, label %8, !dbg !110, !llvm.loop !115

16:                                               ; preds = %8
  %17 = icmp eq i64 %7, %1, !dbg !109
  br i1 %17, label %20, label %18, !dbg !109

18:                                               ; preds = %4, %16
  %19 = phi i64 [ 0, %4 ], [ %7, %16 ]
  br label %21, !dbg !109

20:                                               ; preds = %21, %16, %2
  ret void, !dbg !117

21:                                               ; preds = %18, %21
  %22 = phi i64 [ %27, %21 ], [ %19, %18 ]
  %23 = getelementptr inbounds i32, ptr %0, i64 %22, !dbg !111
  %24 = load i32, ptr %23, align 4, !dbg !111, !tbaa !98
  %25 = lshr i32 %24, 16, !dbg !112
  %26 = and i32 %25, 32767, !dbg !113
  store i32 %26, ptr %23, align 4, !dbg !114, !tbaa !98
  %27 = add nuw i64 %22, 1, !dbg !110
  %28 = icmp eq i64 %27, %1, !dbg !108
  br i1 %28, label %20, label %21, !dbg !109, !llvm.loop !118
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z8t06_dot8RKNSt3__15arrayIdLm8EEES3_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(64) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(64) %1) local_unnamed_addr #2 !dbg !119 {
  %3 = load double, ptr %0, align 8, !dbg !120, !tbaa !125
  %4 = load double, ptr %1, align 8, !dbg !127, !tbaa !125
  %5 = getelementptr inbounds double, ptr %0, i64 1, !dbg !120
  %6 = load double, ptr %5, align 8, !dbg !120, !tbaa !125
  %7 = getelementptr inbounds double, ptr %1, i64 1, !dbg !127
  %8 = load double, ptr %7, align 8, !dbg !127, !tbaa !125
  %9 = getelementptr inbounds double, ptr %0, i64 2, !dbg !120
  %10 = load double, ptr %9, align 8, !dbg !120, !tbaa !125
  %11 = getelementptr inbounds double, ptr %1, i64 2, !dbg !127
  %12 = load double, ptr %11, align 8, !dbg !127, !tbaa !125
  %13 = getelementptr inbounds double, ptr %0, i64 3, !dbg !120
  %14 = load double, ptr %13, align 8, !dbg !120, !tbaa !125
  %15 = getelementptr inbounds double, ptr %1, i64 3, !dbg !127
  %16 = load double, ptr %15, align 8, !dbg !127, !tbaa !125
  %17 = getelementptr inbounds double, ptr %0, i64 4, !dbg !120
  %18 = load double, ptr %17, align 8, !dbg !120, !tbaa !125
  %19 = getelementptr inbounds double, ptr %1, i64 4, !dbg !127
  %20 = load double, ptr %19, align 8, !dbg !127, !tbaa !125
  %21 = getelementptr inbounds double, ptr %0, i64 5, !dbg !120
  %22 = load double, ptr %21, align 8, !dbg !120, !tbaa !125
  %23 = getelementptr inbounds double, ptr %1, i64 5, !dbg !127
  %24 = load double, ptr %23, align 8, !dbg !127, !tbaa !125
  %25 = getelementptr inbounds double, ptr %0, i64 6, !dbg !120
  %26 = load double, ptr %25, align 8, !dbg !120, !tbaa !125
  %27 = getelementptr inbounds double, ptr %1, i64 6, !dbg !127
  %28 = load double, ptr %27, align 8, !dbg !127, !tbaa !125
  %29 = getelementptr inbounds double, ptr %0, i64 7, !dbg !120
  %30 = load double, ptr %29, align 8, !dbg !120, !tbaa !125
  %31 = getelementptr inbounds double, ptr %1, i64 7, !dbg !127
  %32 = load double, ptr %31, align 8, !dbg !127, !tbaa !125
  %33 = tail call double @llvm.fmuladd.f64(double %30, double %32, double 0.000000e+00), !dbg !128
  %34 = tail call double @llvm.fmuladd.f64(double %26, double %28, double %33), !dbg !128
  %35 = tail call double @llvm.fmuladd.f64(double %22, double %24, double %34), !dbg !128
  %36 = tail call double @llvm.fmuladd.f64(double %18, double %20, double %35), !dbg !128
  %37 = tail call double @llvm.fmuladd.f64(double %14, double %16, double %36), !dbg !128
  %38 = tail call double @llvm.fmuladd.f64(double %10, double %12, double %37), !dbg !128
  %39 = tail call double @llvm.fmuladd.f64(double %6, double %8, double %38), !dbg !128
  %40 = tail call noundef double @llvm.fmuladd.f64(double %3, double %4, double %39), !dbg !128
  ret double %40, !dbg !129
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z9t06_dot16RKNSt3__15arrayIiLm16EEES3_(ptr nocapture noundef nonnull readonly align 4 dereferenceable(64) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(64) %1) local_unnamed_addr #2 !dbg !130 {
  %3 = load <16 x i32>, ptr %0, align 4, !dbg !131, !tbaa !98
  %4 = load <16 x i32>, ptr %1, align 4, !dbg !136, !tbaa !98
  %5 = mul nsw <16 x i32> %4, %3, !dbg !137
  %6 = tail call i32 @llvm.vector.reduce.add.v16i32(<16 x i32> %5), !dbg !138
  ret i32 %6, !dbg !139
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v16i32(<16 x i32>) #4

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t06_nttp_unroll.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "fir<4UL>", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 26, column: 29, scope: !8)
!12 = !DILocation(line: 26, column: 3, scope: !8)
!13 = !{!14, !14, i64 0}
!14 = !{!"float", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C++ TBAA"}
!17 = !DILocation(line: 26, column: 34, scope: !8)
!18 = !DILocation(line: 28, column: 53, scope: !19, inlinedAt: !20)
!19 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 0UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = distinct !DILocation(line: 18, column: 60, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "static_for_impl<4UL, (lambda at t06_nttp_unroll.cpp:28:22), 0UL, 1UL, 2UL, 3UL>", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!22 = distinct !DILocation(line: 21, column: 26, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "static_for<4UL, (lambda at t06_nttp_unroll.cpp:28:22)>", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = distinct !DILocation(line: 28, column: 5, scope: !8)
!25 = !DILocation(line: 28, column: 40, scope: !19, inlinedAt: !20)
!26 = !DILocation(line: 28, column: 53, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 1UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = distinct !DILocation(line: 18, column: 60, scope: !21, inlinedAt: !22)
!29 = !DILocation(line: 28, column: 40, scope: !27, inlinedAt: !28)
!30 = !DILocation(line: 28, column: 53, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 2UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = distinct !DILocation(line: 18, column: 60, scope: !21, inlinedAt: !22)
!33 = !DILocation(line: 28, column: 40, scope: !31, inlinedAt: !32)
!34 = !DILocation(line: 28, column: 53, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 3UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!36 = distinct !DILocation(line: 18, column: 60, scope: !21, inlinedAt: !22)
!37 = !DILocation(line: 28, column: 40, scope: !35, inlinedAt: !36)
!38 = !DILocation(line: 29, column: 5, scope: !8)
!39 = !DILocation(line: 29, column: 12, scope: !8)
!40 = distinct !{!40, !12, !41, !42, !43, !44}
!41 = !DILocation(line: 30, column: 3, scope: !8)
!42 = !{!"llvm.loop.mustprogress"}
!43 = !{!"llvm.loop.isvectorized", i32 1}
!44 = !{!"llvm.loop.unroll.runtime.disable"}
!45 = !DILocation(line: 31, column: 1, scope: !8)
!46 = distinct !{!46, !12, !41, !42, !44, !43}
!47 = distinct !DISubprogram(name: "fir<8UL>", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DILocation(line: 26, column: 29, scope: !47)
!49 = !DILocation(line: 26, column: 3, scope: !47)
!50 = !DILocation(line: 26, column: 34, scope: !47)
!51 = !DILocation(line: 28, column: 53, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 0UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!54 = distinct !DISubprogram(name: "static_for_impl<8UL, (lambda at t06_nttp_unroll.cpp:28:22), 0UL, 1UL, 2UL, 3UL, 4UL, 5UL, 6UL, 7UL>", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = distinct !DILocation(line: 21, column: 26, scope: !56, inlinedAt: !57)
!56 = distinct !DISubprogram(name: "static_for<8UL, (lambda at t06_nttp_unroll.cpp:28:22)>", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = distinct !DILocation(line: 28, column: 5, scope: !47)
!58 = !DILocation(line: 28, column: 40, scope: !52, inlinedAt: !53)
!59 = !DILocation(line: 28, column: 53, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 1UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!62 = !DILocation(line: 28, column: 40, scope: !60, inlinedAt: !61)
!63 = !DILocation(line: 28, column: 53, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 2UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!66 = !DILocation(line: 28, column: 40, scope: !64, inlinedAt: !65)
!67 = !DILocation(line: 28, column: 53, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 3UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!70 = !DILocation(line: 28, column: 40, scope: !68, inlinedAt: !69)
!71 = !DILocation(line: 28, column: 53, scope: !72, inlinedAt: !73)
!72 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 4UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!74 = !DILocation(line: 28, column: 40, scope: !72, inlinedAt: !73)
!75 = !DILocation(line: 28, column: 53, scope: !76, inlinedAt: !77)
!76 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 5UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!78 = !DILocation(line: 28, column: 40, scope: !76, inlinedAt: !77)
!79 = !DILocation(line: 28, column: 53, scope: !80, inlinedAt: !81)
!80 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 6UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!82 = !DILocation(line: 28, column: 40, scope: !80, inlinedAt: !81)
!83 = !DILocation(line: 28, column: 53, scope: !84, inlinedAt: !85)
!84 = distinct !DISubprogram(name: "operator()<std::__1::integral_constant<unsigned long, 7UL> >", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = distinct !DILocation(line: 18, column: 60, scope: !54, inlinedAt: !55)
!86 = !DILocation(line: 28, column: 40, scope: !84, inlinedAt: !85)
!87 = !DILocation(line: 29, column: 5, scope: !47)
!88 = !DILocation(line: 29, column: 12, scope: !47)
!89 = distinct !{!89, !49, !90, !42, !43, !44}
!90 = !DILocation(line: 30, column: 3, scope: !47)
!91 = !DILocation(line: 31, column: 1, scope: !47)
!92 = distinct !{!92, !49, !90, !42, !44, !43}
!93 = distinct !DISubprogram(name: "shift_mask<3, 255U>", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = !DILocation(line: 36, column: 29, scope: !93)
!95 = !DILocation(line: 36, column: 3, scope: !93)
!96 = !DILocation(line: 36, column: 34, scope: !93)
!97 = !DILocation(line: 36, column: 47, scope: !93)
!98 = !{!99, !99, i64 0}
!99 = !{!"int", !15, i64 0}
!100 = !DILocation(line: 36, column: 52, scope: !93)
!101 = !DILocation(line: 36, column: 62, scope: !93)
!102 = !DILocation(line: 36, column: 44, scope: !93)
!103 = distinct !{!103, !95, !104, !42, !43, !44}
!104 = !DILocation(line: 36, column: 64, scope: !93)
!105 = !DILocation(line: 37, column: 1, scope: !93)
!106 = distinct !{!106, !95, !104, !42, !44, !43}
!107 = distinct !DISubprogram(name: "shift_mask<16, 32767U>", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = !DILocation(line: 36, column: 29, scope: !107)
!109 = !DILocation(line: 36, column: 3, scope: !107)
!110 = !DILocation(line: 36, column: 34, scope: !107)
!111 = !DILocation(line: 36, column: 47, scope: !107)
!112 = !DILocation(line: 36, column: 52, scope: !107)
!113 = !DILocation(line: 36, column: 62, scope: !107)
!114 = !DILocation(line: 36, column: 44, scope: !107)
!115 = distinct !{!115, !109, !116, !42, !43, !44}
!116 = !DILocation(line: 36, column: 64, scope: !107)
!117 = !DILocation(line: 37, column: 1, scope: !107)
!118 = distinct !{!118, !109, !116, !42, !44, !43}
!119 = distinct !DISubprogram(name: "t06_dot8", scope: !1, file: !1, line: 53, type: !9, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = !DILocation(line: 9, column: 12, scope: !121, inlinedAt: !122)
!121 = distinct !DISubprogram(name: "dot_unrolled<double, 8UL, 0UL, 1UL, 2UL, 3UL, 4UL, 5UL, 6UL, 7UL>", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!122 = distinct !DILocation(line: 14, column: 10, scope: !123, inlinedAt: !124)
!123 = distinct !DISubprogram(name: "dot_fixed<double, 8UL>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!124 = distinct !DILocation(line: 53, column: 90, scope: !119)
!125 = !{!126, !126, i64 0}
!126 = !{!"double", !15, i64 0}
!127 = !DILocation(line: 9, column: 20, scope: !121, inlinedAt: !122)
!128 = !DILocation(line: 9, column: 29, scope: !121, inlinedAt: !122)
!129 = !DILocation(line: 53, column: 83, scope: !119)
!130 = distinct !DISubprogram(name: "t06_dot16", scope: !1, file: !1, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = !DILocation(line: 9, column: 12, scope: !132, inlinedAt: !133)
!132 = distinct !DISubprogram(name: "dot_unrolled<int, 16UL, 0UL, 1UL, 2UL, 3UL, 4UL, 5UL, 6UL, 7UL, 8UL, 9UL, 10UL, 11UL, 12UL, 13UL, 14UL, 15UL>", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!133 = distinct !DILocation(line: 14, column: 10, scope: !134, inlinedAt: !135)
!134 = distinct !DISubprogram(name: "dot_fixed<int, 16UL>", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!135 = distinct !DILocation(line: 54, column: 84, scope: !130)
!136 = !DILocation(line: 9, column: 20, scope: !132, inlinedAt: !133)
!137 = !DILocation(line: 9, column: 18, scope: !132, inlinedAt: !133)
!138 = !DILocation(line: 9, column: 29, scope: !132, inlinedAt: !133)
!139 = !DILocation(line: 54, column: 77, scope: !130)
