; ModuleID = 't12_concepts.cpp'
source_filename = "t12_concepts.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z3sumITk10ArithmeticiQgestT_Li4EES0_PKS0_m = comdat any

$_Z3sumITk10ArithmeticdQgestT_Li4EES0_PKS0_m = comdat any

$_Z3sumITkNSt3__18integralEsET_PKS1_mQltstS1_Li4E = comdat any

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i32 @_Z3sumITk10ArithmeticiQgestT_Li4EES0_PKS0_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !8 {
  %3 = icmp eq i64 %1, 0, !dbg !11
  br i1 %3, label %22, label %4, !dbg !12

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !12
  br i1 %5, label %19, label %6, !dbg !12

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !12
  br label %8, !dbg !12

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %14, %8 ], !dbg !13
  %10 = phi <8 x i32> [ zeroinitializer, %6 ], [ %13, %8 ]
  %11 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !14
  %12 = load <8 x i32>, ptr %11, align 4, !dbg !14, !tbaa !15
  %13 = add <8 x i32> %12, %10, !dbg !19
  %14 = add nuw i64 %9, 8, !dbg !13
  %15 = icmp eq i64 %14, %7, !dbg !13
  br i1 %15, label %16, label %8, !dbg !13, !llvm.loop !20

16:                                               ; preds = %8
  %17 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %13), !dbg !12
  %18 = icmp eq i64 %7, %1, !dbg !12
  br i1 %18, label %22, label %19, !dbg !12

19:                                               ; preds = %4, %16
  %20 = phi i64 [ 0, %4 ], [ %7, %16 ]
  %21 = phi i32 [ 0, %4 ], [ %17, %16 ]
  br label %24, !dbg !12

22:                                               ; preds = %24, %16, %2
  %23 = phi i32 [ 0, %2 ], [ %17, %16 ], [ %29, %24 ], !dbg !25
  ret i32 %23, !dbg !26

24:                                               ; preds = %19, %24
  %25 = phi i64 [ %30, %24 ], [ %20, %19 ]
  %26 = phi i32 [ %29, %24 ], [ %21, %19 ]
  %27 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !14
  %28 = load i32, ptr %27, align 4, !dbg !14, !tbaa !15
  %29 = add nsw i32 %28, %26, !dbg !19
  %30 = add nuw i64 %25, 1, !dbg !13
  %31 = icmp eq i64 %30, %1, !dbg !11
  br i1 %31, label %22, label %24, !dbg !12, !llvm.loop !27
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef double @_Z3sumITk10ArithmeticdQgestT_Li4EES0_PKS0_m(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !28 {
  %3 = icmp eq i64 %1, 0, !dbg !29
  br i1 %3, label %24, label %4, !dbg !30

4:                                                ; preds = %2
  %5 = and i64 %1, 7, !dbg !30
  %6 = icmp ult i64 %1, 8, !dbg !30
  br i1 %6, label %9, label %7, !dbg !30

7:                                                ; preds = %4
  %8 = and i64 %1, -8, !dbg !30
  br label %26, !dbg !30

9:                                                ; preds = %26, %4
  %10 = phi double [ undef, %4 ], [ %60, %26 ]
  %11 = phi i64 [ 0, %4 ], [ %61, %26 ]
  %12 = phi double [ 0.000000e+00, %4 ], [ %60, %26 ]
  %13 = icmp eq i64 %5, 0, !dbg !30
  br i1 %13, label %24, label %14, !dbg !30

14:                                               ; preds = %9, %14
  %15 = phi i64 [ %21, %14 ], [ %11, %9 ]
  %16 = phi double [ %20, %14 ], [ %12, %9 ]
  %17 = phi i64 [ %22, %14 ], [ 0, %9 ]
  %18 = getelementptr inbounds double, ptr %0, i64 %15, !dbg !31
  %19 = load double, ptr %18, align 8, !dbg !31, !tbaa !32
  %20 = fadd double %16, %19, !dbg !34
  %21 = add nuw i64 %15, 1, !dbg !35
  %22 = add i64 %17, 1, !dbg !30
  %23 = icmp eq i64 %22, %5, !dbg !30
  br i1 %23, label %24, label %14, !dbg !30, !llvm.loop !36

24:                                               ; preds = %9, %14, %2
  %25 = phi double [ 0.000000e+00, %2 ], [ %10, %9 ], [ %20, %14 ], !dbg !38
  ret double %25, !dbg !39

26:                                               ; preds = %26, %7
  %27 = phi i64 [ 0, %7 ], [ %61, %26 ]
  %28 = phi double [ 0.000000e+00, %7 ], [ %60, %26 ]
  %29 = phi i64 [ 0, %7 ], [ %62, %26 ]
  %30 = getelementptr inbounds double, ptr %0, i64 %27, !dbg !31
  %31 = load double, ptr %30, align 8, !dbg !31, !tbaa !32
  %32 = fadd double %28, %31, !dbg !34
  %33 = or disjoint i64 %27, 1, !dbg !35
  %34 = getelementptr inbounds double, ptr %0, i64 %33, !dbg !31
  %35 = load double, ptr %34, align 8, !dbg !31, !tbaa !32
  %36 = fadd double %32, %35, !dbg !34
  %37 = or disjoint i64 %27, 2, !dbg !35
  %38 = getelementptr inbounds double, ptr %0, i64 %37, !dbg !31
  %39 = load double, ptr %38, align 8, !dbg !31, !tbaa !32
  %40 = fadd double %36, %39, !dbg !34
  %41 = or disjoint i64 %27, 3, !dbg !35
  %42 = getelementptr inbounds double, ptr %0, i64 %41, !dbg !31
  %43 = load double, ptr %42, align 8, !dbg !31, !tbaa !32
  %44 = fadd double %40, %43, !dbg !34
  %45 = or disjoint i64 %27, 4, !dbg !35
  %46 = getelementptr inbounds double, ptr %0, i64 %45, !dbg !31
  %47 = load double, ptr %46, align 8, !dbg !31, !tbaa !32
  %48 = fadd double %44, %47, !dbg !34
  %49 = or disjoint i64 %27, 5, !dbg !35
  %50 = getelementptr inbounds double, ptr %0, i64 %49, !dbg !31
  %51 = load double, ptr %50, align 8, !dbg !31, !tbaa !32
  %52 = fadd double %48, %51, !dbg !34
  %53 = or disjoint i64 %27, 6, !dbg !35
  %54 = getelementptr inbounds double, ptr %0, i64 %53, !dbg !31
  %55 = load double, ptr %54, align 8, !dbg !31, !tbaa !32
  %56 = fadd double %52, %55, !dbg !34
  %57 = or disjoint i64 %27, 7, !dbg !35
  %58 = getelementptr inbounds double, ptr %0, i64 %57, !dbg !31
  %59 = load double, ptr %58, align 8, !dbg !31, !tbaa !32
  %60 = fadd double %56, %59, !dbg !34
  %61 = add nuw i64 %27, 8, !dbg !35
  %62 = add i64 %29, 8, !dbg !30
  %63 = icmp eq i64 %62, %8, !dbg !30
  br i1 %63, label %9, label %26, !dbg !30, !llvm.loop !40
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef signext i16 @_Z3sumITkNSt3__18integralEsET_PKS1_mQltstS1_Li4E(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !42 {
  %3 = icmp eq i64 %1, 0, !dbg !43
  br i1 %3, label %43, label %4, !dbg !44

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !44
  br i1 %5, label %40, label %6, !dbg !44

6:                                                ; preds = %4
  %7 = icmp ult i64 %1, 16, !dbg !44
  br i1 %7, label %24, label %8, !dbg !44

8:                                                ; preds = %6
  %9 = and i64 %1, -16, !dbg !44
  br label %10, !dbg !44

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !45
  %12 = phi <16 x i16> [ zeroinitializer, %8 ], [ %15, %10 ]
  %13 = getelementptr inbounds i16, ptr %0, i64 %11, !dbg !46
  %14 = load <16 x i16>, ptr %13, align 2, !dbg !46, !tbaa !47
  %15 = add <16 x i16> %14, %12, !dbg !49
  %16 = add nuw i64 %11, 16, !dbg !45
  %17 = icmp eq i64 %16, %9, !dbg !45
  br i1 %17, label %18, label %10, !dbg !45, !llvm.loop !50

18:                                               ; preds = %10
  %19 = tail call i16 @llvm.vector.reduce.add.v16i16(<16 x i16> %15), !dbg !44
  %20 = icmp eq i64 %9, %1, !dbg !44
  br i1 %20, label %43, label %21, !dbg !44

21:                                               ; preds = %18
  %22 = and i64 %1, 8, !dbg !44
  %23 = icmp eq i64 %22, 0, !dbg !44
  br i1 %23, label %40, label %24, !dbg !44

24:                                               ; preds = %6, %21
  %25 = phi i16 [ 0, %6 ], [ %19, %21 ]
  %26 = phi i64 [ 0, %6 ], [ %9, %21 ]
  %27 = and i64 %1, -8, !dbg !44
  %28 = insertelement <8 x i16> <i16 poison, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0>, i16 %25, i64 0, !dbg !44
  br label %29, !dbg !44

29:                                               ; preds = %29, %24
  %30 = phi i64 [ %26, %24 ], [ %35, %29 ], !dbg !45
  %31 = phi <8 x i16> [ %28, %24 ], [ %34, %29 ]
  %32 = getelementptr inbounds i16, ptr %0, i64 %30, !dbg !46
  %33 = load <8 x i16>, ptr %32, align 2, !dbg !46, !tbaa !47
  %34 = add <8 x i16> %33, %31, !dbg !49
  %35 = add nuw i64 %30, 8, !dbg !45
  %36 = icmp eq i64 %35, %27, !dbg !45
  br i1 %36, label %37, label %29, !dbg !45, !llvm.loop !52

37:                                               ; preds = %29
  %38 = tail call i16 @llvm.vector.reduce.add.v8i16(<8 x i16> %34), !dbg !44
  %39 = icmp eq i64 %27, %1, !dbg !44
  br i1 %39, label %43, label %40, !dbg !44

40:                                               ; preds = %4, %21, %37
  %41 = phi i64 [ 0, %4 ], [ %9, %21 ], [ %27, %37 ]
  %42 = phi i16 [ 0, %4 ], [ %19, %21 ], [ %38, %37 ]
  br label %45, !dbg !44

43:                                               ; preds = %45, %18, %37, %2
  %44 = phi i16 [ 0, %2 ], [ %19, %18 ], [ %38, %37 ], [ %50, %45 ], !dbg !53
  ret i16 %44, !dbg !54

45:                                               ; preds = %40, %45
  %46 = phi i64 [ %51, %45 ], [ %41, %40 ]
  %47 = phi i16 [ %50, %45 ], [ %42, %40 ]
  %48 = getelementptr inbounds i16, ptr %0, i64 %46, !dbg !46
  %49 = load i16, ptr %48, align 2, !dbg !46, !tbaa !47
  %50 = add i16 %49, %47, !dbg !49
  %51 = add nuw i64 %46, 1, !dbg !45
  %52 = icmp eq i64 %51, %1, !dbg !43
  br i1 %52, label %43, label %45, !dbg !44, !llvm.loop !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16t12_clamp_floatsPfmff(ptr nocapture noundef %0, i64 noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #1 !dbg !56 {
  %5 = icmp eq i64 %1, 0, !dbg !57
  br i1 %5, label %38, label %6, !dbg !60

6:                                                ; preds = %4
  %7 = icmp ult i64 %1, 8, !dbg !60
  br i1 %7, label %26, label %8, !dbg !60

8:                                                ; preds = %6
  %9 = and i64 %1, -8, !dbg !60
  %10 = insertelement <8 x float> poison, float %2, i64 0, !dbg !60
  %11 = shufflevector <8 x float> %10, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !60
  %12 = insertelement <8 x float> poison, float %3, i64 0, !dbg !60
  %13 = shufflevector <8 x float> %12, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !60
  br label %14, !dbg !60

14:                                               ; preds = %14, %8
  %15 = phi i64 [ 0, %8 ], [ %22, %14 ], !dbg !61
  %16 = getelementptr inbounds float, ptr %0, i64 %15, !dbg !62
  %17 = load <8 x float>, ptr %16, align 4, !dbg !62, !tbaa !63
  %18 = fcmp olt <8 x float> %17, %11, !dbg !65
  %19 = fcmp ogt <8 x float> %17, %13, !dbg !70
  %20 = select <8 x i1> %19, <8 x float> %13, <8 x float> %17, !dbg !70
  %21 = select <8 x i1> %18, <8 x float> %11, <8 x float> %20, !dbg !70
  store <8 x float> %21, ptr %16, align 4, !dbg !71, !tbaa !63
  %22 = add nuw i64 %15, 8, !dbg !61
  %23 = icmp eq i64 %22, %9, !dbg !61
  br i1 %23, label %24, label %14, !dbg !61, !llvm.loop !72

24:                                               ; preds = %14
  %25 = icmp eq i64 %9, %1, !dbg !60
  br i1 %25, label %38, label %26, !dbg !60

26:                                               ; preds = %6, %24
  %27 = phi i64 [ 0, %6 ], [ %9, %24 ]
  br label %28, !dbg !60

28:                                               ; preds = %26, %28
  %29 = phi i64 [ %36, %28 ], [ %27, %26 ]
  %30 = getelementptr inbounds float, ptr %0, i64 %29, !dbg !62
  %31 = load float, ptr %30, align 4, !dbg !62, !tbaa !63
  %32 = fcmp olt float %31, %2, !dbg !65
  %33 = fcmp ogt float %31, %3, !dbg !70
  %34 = select i1 %33, float %3, float %31, !dbg !70
  %35 = select i1 %32, float %2, float %34, !dbg !70
  store float %35, ptr %30, align 4, !dbg !71, !tbaa !63
  %36 = add nuw i64 %29, 1, !dbg !61
  %37 = icmp eq i64 %36, %1, !dbg !57
  br i1 %37, label %38, label %28, !dbg !60, !llvm.loop !74

38:                                               ; preds = %28, %24, %4
  ret void, !dbg !75
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15t12_square_intsPim(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #1 !dbg !76 {
  %3 = icmp eq i64 %1, 0, !dbg !77
  br i1 %3, label %26, label %4, !dbg !80

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !80
  br i1 %5, label %17, label %6, !dbg !80

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !80
  br label %8, !dbg !80

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %13, %8 ], !dbg !81
  %10 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !82
  %11 = load <8 x i32>, ptr %10, align 4, !dbg !82, !tbaa !15
  %12 = mul nsw <8 x i32> %11, %11, !dbg !83
  store <8 x i32> %12, ptr %10, align 4, !dbg !86, !tbaa !15
  %13 = add nuw i64 %9, 8, !dbg !81
  %14 = icmp eq i64 %13, %7, !dbg !81
  br i1 %14, label %15, label %8, !dbg !81, !llvm.loop !87

15:                                               ; preds = %8
  %16 = icmp eq i64 %7, %1, !dbg !80
  br i1 %16, label %26, label %17, !dbg !80

17:                                               ; preds = %4, %15
  %18 = phi i64 [ 0, %4 ], [ %7, %15 ]
  br label %19, !dbg !80

19:                                               ; preds = %17, %19
  %20 = phi i64 [ %24, %19 ], [ %18, %17 ]
  %21 = getelementptr inbounds i32, ptr %0, i64 %20, !dbg !82
  %22 = load i32, ptr %21, align 4, !dbg !82, !tbaa !15
  %23 = mul nsw i32 %22, %22, !dbg !83
  store i32 %23, ptr %21, align 4, !dbg !86, !tbaa !15
  %24 = add nuw i64 %20, 1, !dbg !81
  %25 = icmp eq i64 %24, %1, !dbg !77
  br i1 %25, label %26, label %19, !dbg !80, !llvm.loop !89

26:                                               ; preds = %19, %15, %2
  ret void, !dbg !90
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z11t12_arr_maxRK3ArrIiLm32EE(ptr nocapture noundef nonnull readonly align 4 dereferenceable(128) %0) local_unnamed_addr #2 !dbg !91 {
  %2 = load <32 x i32>, ptr %0, align 4, !dbg !92, !tbaa !15
  %3 = tail call i32 @llvm.vector.reduce.smax.v32i32(<32 x i32> %2), !dbg !95
  ret i32 %3, !dbg !96
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z12t12_arr_maxdRK3ArrIdLm12EE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(96) %0) local_unnamed_addr #2 !dbg !97 {
  %2 = load double, ptr %0, align 8, !dbg !98, !tbaa !32
  %3 = getelementptr inbounds double, ptr %0, i64 1, !dbg !101
  %4 = load double, ptr %3, align 8, !dbg !101, !tbaa !32
  %5 = fcmp ogt double %4, %2, !dbg !102
  %6 = select i1 %5, double %4, double %2, !dbg !101
  %7 = getelementptr inbounds double, ptr %0, i64 2, !dbg !101
  %8 = load double, ptr %7, align 8, !dbg !101, !tbaa !32
  %9 = fcmp ogt double %8, %6, !dbg !102
  %10 = select i1 %9, double %8, double %6, !dbg !101
  %11 = getelementptr inbounds double, ptr %0, i64 3, !dbg !101
  %12 = load double, ptr %11, align 8, !dbg !101, !tbaa !32
  %13 = fcmp ogt double %12, %10, !dbg !102
  %14 = select i1 %13, double %12, double %10, !dbg !101
  %15 = getelementptr inbounds double, ptr %0, i64 4, !dbg !101
  %16 = load double, ptr %15, align 8, !dbg !101, !tbaa !32
  %17 = fcmp ogt double %16, %14, !dbg !102
  %18 = select i1 %17, double %16, double %14, !dbg !101
  %19 = getelementptr inbounds double, ptr %0, i64 5, !dbg !101
  %20 = load double, ptr %19, align 8, !dbg !101, !tbaa !32
  %21 = fcmp ogt double %20, %18, !dbg !102
  %22 = select i1 %21, double %20, double %18, !dbg !101
  %23 = getelementptr inbounds double, ptr %0, i64 6, !dbg !101
  %24 = load double, ptr %23, align 8, !dbg !101, !tbaa !32
  %25 = fcmp ogt double %24, %22, !dbg !102
  %26 = select i1 %25, double %24, double %22, !dbg !101
  %27 = getelementptr inbounds double, ptr %0, i64 7, !dbg !101
  %28 = load double, ptr %27, align 8, !dbg !101, !tbaa !32
  %29 = fcmp ogt double %28, %26, !dbg !102
  %30 = select i1 %29, double %28, double %26, !dbg !101
  %31 = getelementptr inbounds double, ptr %0, i64 8, !dbg !101
  %32 = load double, ptr %31, align 8, !dbg !101, !tbaa !32
  %33 = fcmp ogt double %32, %30, !dbg !102
  %34 = select i1 %33, double %32, double %30, !dbg !101
  %35 = getelementptr inbounds double, ptr %0, i64 9, !dbg !101
  %36 = load double, ptr %35, align 8, !dbg !101, !tbaa !32
  %37 = fcmp ogt double %36, %34, !dbg !102
  %38 = select i1 %37, double %36, double %34, !dbg !101
  %39 = getelementptr inbounds double, ptr %0, i64 10, !dbg !101
  %40 = load double, ptr %39, align 8, !dbg !101, !tbaa !32
  %41 = fcmp ogt double %40, %38, !dbg !102
  %42 = select i1 %41, double %40, double %38, !dbg !101
  %43 = getelementptr inbounds double, ptr %0, i64 11, !dbg !101
  %44 = load double, ptr %43, align 8, !dbg !101, !tbaa !32
  %45 = fcmp ogt double %44, %42, !dbg !102
  %46 = select i1 %45, double %44, double %42, !dbg !101
  ret double %46, !dbg !103
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.add.v16i16(<16 x i16>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.add.v8i16(<8 x i16>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.smax.v32i32(<32 x i32>) #3

attributes #0 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t12_concepts.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "sum<int>", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 28, column: 29, scope: !8)
!12 = !DILocation(line: 28, column: 3, scope: !8)
!13 = !DILocation(line: 28, column: 34, scope: !8)
!14 = !DILocation(line: 28, column: 44, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 28, column: 41, scope: !8)
!20 = distinct !{!20, !12, !21, !22, !23, !24}
!21 = !DILocation(line: 28, column: 47, scope: !8)
!22 = !{!"llvm.loop.mustprogress"}
!23 = !{!"llvm.loop.isvectorized", i32 1}
!24 = !{!"llvm.loop.unroll.runtime.disable"}
!25 = !DILocation(line: 0, scope: !8)
!26 = !DILocation(line: 29, column: 3, scope: !8)
!27 = distinct !{!27, !12, !21, !22, !24, !23}
!28 = distinct !DISubprogram(name: "sum<double>", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 28, column: 29, scope: !28)
!30 = !DILocation(line: 28, column: 3, scope: !28)
!31 = !DILocation(line: 28, column: 44, scope: !28)
!32 = !{!33, !33, i64 0}
!33 = !{!"double", !17, i64 0}
!34 = !DILocation(line: 28, column: 41, scope: !28)
!35 = !DILocation(line: 28, column: 34, scope: !28)
!36 = distinct !{!36, !37}
!37 = !{!"llvm.loop.unroll.disable"}
!38 = !DILocation(line: 0, scope: !28)
!39 = !DILocation(line: 29, column: 3, scope: !28)
!40 = distinct !{!40, !30, !41, !22}
!41 = !DILocation(line: 28, column: 47, scope: !28)
!42 = distinct !DISubprogram(name: "sum<short>", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = !DILocation(line: 35, column: 29, scope: !42)
!44 = !DILocation(line: 35, column: 3, scope: !42)
!45 = !DILocation(line: 35, column: 34, scope: !42)
!46 = !DILocation(line: 35, column: 44, scope: !42)
!47 = !{!48, !48, i64 0}
!48 = !{!"short", !17, i64 0}
!49 = !DILocation(line: 35, column: 41, scope: !42)
!50 = distinct !{!50, !44, !51, !22, !23, !24}
!51 = !DILocation(line: 35, column: 47, scope: !42)
!52 = distinct !{!52, !44, !51, !22, !23, !24}
!53 = !DILocation(line: 0, scope: !42)
!54 = !DILocation(line: 36, column: 3, scope: !42)
!55 = distinct !{!55, !44, !51, !22, !24, !23}
!56 = distinct !DISubprogram(name: "t12_clamp_floats", scope: !1, file: !1, line: 59, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 21, column: 29, scope: !58, inlinedAt: !59)
!58 = distinct !DISubprogram(name: "map_inplace<float, (lambda at t12_concepts.cpp:61:21)>", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!59 = distinct !DILocation(line: 61, column: 3, scope: !56)
!60 = !DILocation(line: 21, column: 3, scope: !58, inlinedAt: !59)
!61 = !DILocation(line: 21, column: 34, scope: !58, inlinedAt: !59)
!62 = !DILocation(line: 21, column: 48, scope: !58, inlinedAt: !59)
!63 = !{!64, !64, i64 0}
!64 = !{!"float", !17, i64 0}
!65 = !DILocation(line: 60, column: 68, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "operator()<float>", scope: !1, file: !1, line: 60, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = distinct !DILocation(line: 61, column: 43, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 61, type: !9, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = distinct !DILocation(line: 21, column: 46, scope: !58, inlinedAt: !59)
!70 = !DILocation(line: 60, column: 66, scope: !66, inlinedAt: !67)
!71 = !DILocation(line: 21, column: 44, scope: !58, inlinedAt: !59)
!72 = distinct !{!72, !60, !73, !22, !23, !24}
!73 = !DILocation(line: 21, column: 52, scope: !58, inlinedAt: !59)
!74 = distinct !{!74, !60, !73, !22, !24, !23}
!75 = !DILocation(line: 62, column: 1, scope: !56)
!76 = distinct !DISubprogram(name: "t12_square_ints", scope: !1, file: !1, line: 64, type: !9, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = !DILocation(line: 21, column: 29, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "map_inplace<int, (lambda at t12_concepts.cpp:65:13)>", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = distinct !DILocation(line: 66, column: 3, scope: !76)
!80 = !DILocation(line: 21, column: 3, scope: !78, inlinedAt: !79)
!81 = !DILocation(line: 21, column: 34, scope: !78, inlinedAt: !79)
!82 = !DILocation(line: 21, column: 48, scope: !78, inlinedAt: !79)
!83 = !DILocation(line: 65, column: 54, scope: !84, inlinedAt: !85)
!84 = distinct !DISubprogram(name: "operator()<int>", scope: !1, file: !1, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = distinct !DILocation(line: 21, column: 46, scope: !78, inlinedAt: !79)
!86 = !DILocation(line: 21, column: 44, scope: !78, inlinedAt: !79)
!87 = distinct !{!87, !80, !88, !22, !23, !24}
!88 = !DILocation(line: 21, column: 52, scope: !78, inlinedAt: !79)
!89 = distinct !{!89, !80, !88, !22, !24, !23}
!90 = !DILocation(line: 67, column: 1, scope: !76)
!91 = distinct !DISubprogram(name: "t12_arr_max", scope: !1, file: !1, line: 69, type: !9, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = !DILocation(line: 42, column: 12, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "range_max<Arr<int, 32UL> >", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 69, column: 49, scope: !91)
!95 = !DILocation(line: 43, column: 50, scope: !93, inlinedAt: !94)
!96 = !DILocation(line: 69, column: 42, scope: !91)
!97 = distinct !DISubprogram(name: "t12_arr_maxd", scope: !1, file: !1, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = !DILocation(line: 42, column: 12, scope: !99, inlinedAt: !100)
!99 = distinct !DISubprogram(name: "range_max<Arr<double, 12UL> >", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = distinct !DILocation(line: 70, column: 56, scope: !97)
!101 = !DILocation(line: 43, column: 50, scope: !99, inlinedAt: !100)
!102 = !DILocation(line: 43, column: 55, scope: !99, inlinedAt: !100)
!103 = !DILocation(line: 70, column: 49, scope: !97)
