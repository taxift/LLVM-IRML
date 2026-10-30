; ModuleID = 'n04_float_reductions.cpp'
source_filename = "n04_float_reductions.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z14n04_sum_strictPKfi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = icmp sgt i32 %1, 0, !dbg !11
  br i1 %3, label %4, label %25, !dbg !12

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !11
  %6 = and i64 %5, 7, !dbg !12
  %7 = icmp ult i32 %1, 8, !dbg !12
  br i1 %7, label %10, label %8, !dbg !12

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !12
  br label %27, !dbg !12

10:                                               ; preds = %27, %4
  %11 = phi float [ undef, %4 ], [ %61, %27 ]
  %12 = phi i64 [ 0, %4 ], [ %62, %27 ]
  %13 = phi float [ 0.000000e+00, %4 ], [ %61, %27 ]
  %14 = icmp eq i64 %6, 0, !dbg !12
  br i1 %14, label %25, label %15, !dbg !12

15:                                               ; preds = %10, %15
  %16 = phi i64 [ %22, %15 ], [ %12, %10 ]
  %17 = phi float [ %21, %15 ], [ %13, %10 ]
  %18 = phi i64 [ %23, %15 ], [ 0, %10 ]
  %19 = getelementptr inbounds float, ptr %0, i64 %16, !dbg !13
  %20 = load float, ptr %19, align 4, !dbg !13, !tbaa !14
  %21 = fadd float %17, %20, !dbg !18
  %22 = add nuw nsw i64 %16, 1, !dbg !19
  %23 = add i64 %18, 1, !dbg !12
  %24 = icmp eq i64 %23, %6, !dbg !12
  br i1 %24, label %25, label %15, !dbg !12, !llvm.loop !20

25:                                               ; preds = %10, %15, %2
  %26 = phi float [ 0.000000e+00, %2 ], [ %11, %10 ], [ %21, %15 ], !dbg !22
  ret float %26, !dbg !23

27:                                               ; preds = %27, %8
  %28 = phi i64 [ 0, %8 ], [ %62, %27 ]
  %29 = phi float [ 0.000000e+00, %8 ], [ %61, %27 ]
  %30 = phi i64 [ 0, %8 ], [ %63, %27 ]
  %31 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !13
  %32 = load float, ptr %31, align 4, !dbg !13, !tbaa !14
  %33 = fadd float %29, %32, !dbg !18
  %34 = or disjoint i64 %28, 1, !dbg !19
  %35 = getelementptr inbounds float, ptr %0, i64 %34, !dbg !13
  %36 = load float, ptr %35, align 4, !dbg !13, !tbaa !14
  %37 = fadd float %33, %36, !dbg !18
  %38 = or disjoint i64 %28, 2, !dbg !19
  %39 = getelementptr inbounds float, ptr %0, i64 %38, !dbg !13
  %40 = load float, ptr %39, align 4, !dbg !13, !tbaa !14
  %41 = fadd float %37, %40, !dbg !18
  %42 = or disjoint i64 %28, 3, !dbg !19
  %43 = getelementptr inbounds float, ptr %0, i64 %42, !dbg !13
  %44 = load float, ptr %43, align 4, !dbg !13, !tbaa !14
  %45 = fadd float %41, %44, !dbg !18
  %46 = or disjoint i64 %28, 4, !dbg !19
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !13
  %48 = load float, ptr %47, align 4, !dbg !13, !tbaa !14
  %49 = fadd float %45, %48, !dbg !18
  %50 = or disjoint i64 %28, 5, !dbg !19
  %51 = getelementptr inbounds float, ptr %0, i64 %50, !dbg !13
  %52 = load float, ptr %51, align 4, !dbg !13, !tbaa !14
  %53 = fadd float %49, %52, !dbg !18
  %54 = or disjoint i64 %28, 6, !dbg !19
  %55 = getelementptr inbounds float, ptr %0, i64 %54, !dbg !13
  %56 = load float, ptr %55, align 4, !dbg !13, !tbaa !14
  %57 = fadd float %53, %56, !dbg !18
  %58 = or disjoint i64 %28, 7, !dbg !19
  %59 = getelementptr inbounds float, ptr %0, i64 %58, !dbg !13
  %60 = load float, ptr %59, align 4, !dbg !13, !tbaa !14
  %61 = fadd float %57, %60, !dbg !18
  %62 = add nuw nsw i64 %28, 8, !dbg !19
  %63 = add i64 %30, 8, !dbg !12
  %64 = icmp eq i64 %63, %9, !dbg !12
  br i1 %64, label %10, label %27, !dbg !12, !llvm.loop !24
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z14n04_sum_pragmaPKfi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !27 {
  %3 = icmp sgt i32 %1, 0, !dbg !28
  br i1 %3, label %4, label %23, !dbg !29

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !28
  %6 = icmp ult i32 %1, 8, !dbg !29
  br i1 %6, label %20, label %7, !dbg !29

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640, !dbg !29
  br label %9, !dbg !29

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !30
  %11 = phi <8 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds float, ptr %0, i64 %10, !dbg !31
  %13 = load <8 x float>, ptr %12, align 4, !dbg !31, !tbaa !14
  %14 = fadd <8 x float> %11, %13, !dbg !32
  %15 = add nuw i64 %10, 8, !dbg !30
  %16 = icmp eq i64 %15, %8, !dbg !30
  br i1 %16, label %17, label %9, !dbg !30, !llvm.loop !33

17:                                               ; preds = %9
  %18 = tail call float @llvm.vector.reduce.fadd.v8f32(float -0.000000e+00, <8 x float> %14), !dbg !29
  %19 = icmp eq i64 %8, %5, !dbg !29
  br i1 %19, label %23, label %20, !dbg !29

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi float [ 0.000000e+00, %4 ], [ %18, %17 ]
  br label %25, !dbg !29

23:                                               ; preds = %25, %17, %2
  %24 = phi float [ 0.000000e+00, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !37
  ret float %24, !dbg !38

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi float [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !31
  %29 = load float, ptr %28, align 4, !dbg !31, !tbaa !14
  %30 = fadd float %27, %29, !dbg !32
  %31 = add nuw nsw i64 %26, 1, !dbg !30
  %32 = icmp eq i64 %31, %5, !dbg !28
  br i1 %32, label %23, label %25, !dbg !29, !llvm.loop !39
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z13n04_prod_fastPKdi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !40 {
  %3 = icmp sgt i32 %1, 0, !dbg !41
  br i1 %3, label %4, label %23, !dbg !42

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !41
  %6 = icmp ult i32 %1, 4, !dbg !42
  br i1 %6, label %20, label %7, !dbg !42

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !42
  br label %9, !dbg !42

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !43
  %11 = phi <4 x double> [ <double 1.000000e+00, double 1.000000e+00, double 1.000000e+00, double 1.000000e+00>, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds double, ptr %0, i64 %10, !dbg !44
  %13 = load <4 x double>, ptr %12, align 8, !dbg !44, !tbaa !45
  %14 = fmul reassoc <4 x double> %11, %13, !dbg !47
  %15 = add nuw i64 %10, 4, !dbg !43
  %16 = icmp eq i64 %15, %8, !dbg !43
  br i1 %16, label %17, label %9, !dbg !43, !llvm.loop !48

17:                                               ; preds = %9
  %18 = tail call reassoc double @llvm.vector.reduce.fmul.v4f64(double 1.000000e+00, <4 x double> %14), !dbg !42
  %19 = icmp eq i64 %8, %5, !dbg !42
  br i1 %19, label %23, label %20, !dbg !42

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi double [ 1.000000e+00, %4 ], [ %18, %17 ]
  br label %25, !dbg !42

23:                                               ; preds = %25, %17, %2
  %24 = phi double [ 1.000000e+00, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !50
  ret double %24, !dbg !51

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi double [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds double, ptr %0, i64 %26, !dbg !44
  %29 = load double, ptr %28, align 8, !dbg !44, !tbaa !45
  %30 = fmul reassoc double %27, %29, !dbg !47
  %31 = add nuw nsw i64 %26, 1, !dbg !43
  %32 = icmp eq i64 %31, %5, !dbg !41
  br i1 %32, label %23, label %25, !dbg !42, !llvm.loop !52
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z9n04_max_fPKfi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !53 {
  %3 = icmp sgt i32 %1, 0, !dbg !54
  br i1 %3, label %4, label %25, !dbg !55

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !54
  %6 = and i64 %5, 7, !dbg !55
  %7 = icmp ult i32 %1, 8, !dbg !55
  br i1 %7, label %10, label %8, !dbg !55

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !55
  br label %27, !dbg !55

10:                                               ; preds = %27, %4
  %11 = phi float [ undef, %4 ], [ %61, %27 ]
  %12 = phi i64 [ 0, %4 ], [ %62, %27 ]
  %13 = phi float [ 0xFFF0000000000000, %4 ], [ %61, %27 ]
  %14 = icmp eq i64 %6, 0, !dbg !55
  br i1 %14, label %25, label %15, !dbg !55

15:                                               ; preds = %10, %15
  %16 = phi i64 [ %22, %15 ], [ %12, %10 ]
  %17 = phi float [ %21, %15 ], [ %13, %10 ]
  %18 = phi i64 [ %23, %15 ], [ 0, %10 ]
  %19 = getelementptr inbounds float, ptr %0, i64 %16, !dbg !56
  %20 = load float, ptr %19, align 4, !dbg !56, !tbaa !14
  %21 = tail call noundef float @llvm.maxnum.f32(float %17, float %20), !dbg !57
  %22 = add nuw nsw i64 %16, 1, !dbg !61
  %23 = add i64 %18, 1, !dbg !55
  %24 = icmp eq i64 %23, %6, !dbg !55
  br i1 %24, label %25, label %15, !dbg !55, !llvm.loop !62

25:                                               ; preds = %10, %15, %2
  %26 = phi float [ 0xFFF0000000000000, %2 ], [ %11, %10 ], [ %21, %15 ], !dbg !63
  ret float %26, !dbg !64

27:                                               ; preds = %27, %8
  %28 = phi i64 [ 0, %8 ], [ %62, %27 ]
  %29 = phi float [ 0xFFF0000000000000, %8 ], [ %61, %27 ]
  %30 = phi i64 [ 0, %8 ], [ %63, %27 ]
  %31 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !56
  %32 = load float, ptr %31, align 4, !dbg !56, !tbaa !14
  %33 = tail call noundef float @llvm.maxnum.f32(float %29, float %32), !dbg !57
  %34 = or disjoint i64 %28, 1, !dbg !61
  %35 = getelementptr inbounds float, ptr %0, i64 %34, !dbg !56
  %36 = load float, ptr %35, align 4, !dbg !56, !tbaa !14
  %37 = tail call noundef float @llvm.maxnum.f32(float %33, float %36), !dbg !57
  %38 = or disjoint i64 %28, 2, !dbg !61
  %39 = getelementptr inbounds float, ptr %0, i64 %38, !dbg !56
  %40 = load float, ptr %39, align 4, !dbg !56, !tbaa !14
  %41 = tail call noundef float @llvm.maxnum.f32(float %37, float %40), !dbg !57
  %42 = or disjoint i64 %28, 3, !dbg !61
  %43 = getelementptr inbounds float, ptr %0, i64 %42, !dbg !56
  %44 = load float, ptr %43, align 4, !dbg !56, !tbaa !14
  %45 = tail call noundef float @llvm.maxnum.f32(float %41, float %44), !dbg !57
  %46 = or disjoint i64 %28, 4, !dbg !61
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !56
  %48 = load float, ptr %47, align 4, !dbg !56, !tbaa !14
  %49 = tail call noundef float @llvm.maxnum.f32(float %45, float %48), !dbg !57
  %50 = or disjoint i64 %28, 5, !dbg !61
  %51 = getelementptr inbounds float, ptr %0, i64 %50, !dbg !56
  %52 = load float, ptr %51, align 4, !dbg !56, !tbaa !14
  %53 = tail call noundef float @llvm.maxnum.f32(float %49, float %52), !dbg !57
  %54 = or disjoint i64 %28, 6, !dbg !61
  %55 = getelementptr inbounds float, ptr %0, i64 %54, !dbg !56
  %56 = load float, ptr %55, align 4, !dbg !56, !tbaa !14
  %57 = tail call noundef float @llvm.maxnum.f32(float %53, float %56), !dbg !57
  %58 = or disjoint i64 %28, 7, !dbg !61
  %59 = getelementptr inbounds float, ptr %0, i64 %58, !dbg !56
  %60 = load float, ptr %59, align 4, !dbg !56, !tbaa !14
  %61 = tail call noundef float @llvm.maxnum.f32(float %57, float %60), !dbg !57
  %62 = add nuw nsw i64 %28, 8, !dbg !61
  %63 = add i64 %30, 8, !dbg !55
  %64 = icmp eq i64 %63, %9, !dbg !55
  br i1 %64, label %10, label %27, !dbg !55, !llvm.loop !65
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z9n04_min_dPKdi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !67 {
  %3 = icmp sgt i32 %1, 0, !dbg !68
  br i1 %3, label %4, label %26, !dbg !69

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !68
  %6 = and i64 %5, 7, !dbg !69
  %7 = icmp ult i32 %1, 8, !dbg !69
  br i1 %7, label %10, label %8, !dbg !69

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !69
  br label %28, !dbg !69

10:                                               ; preds = %28, %4
  %11 = phi double [ undef, %4 ], [ %70, %28 ]
  %12 = phi i64 [ 0, %4 ], [ %71, %28 ]
  %13 = phi double [ 0x7FF0000000000000, %4 ], [ %70, %28 ]
  %14 = icmp eq i64 %6, 0, !dbg !69
  br i1 %14, label %26, label %15, !dbg !69

15:                                               ; preds = %10, %15
  %16 = phi i64 [ %23, %15 ], [ %12, %10 ]
  %17 = phi double [ %22, %15 ], [ %13, %10 ]
  %18 = phi i64 [ %24, %15 ], [ 0, %10 ]
  %19 = getelementptr inbounds double, ptr %0, i64 %16, !dbg !70
  %20 = load double, ptr %19, align 8, !dbg !70, !tbaa !45
  %21 = fcmp olt double %20, %17, !dbg !71
  %22 = select i1 %21, double %20, double %17, !dbg !70
  %23 = add nuw nsw i64 %16, 1, !dbg !72
  %24 = add i64 %18, 1, !dbg !69
  %25 = icmp eq i64 %24, %6, !dbg !69
  br i1 %25, label %26, label %15, !dbg !69, !llvm.loop !73

26:                                               ; preds = %10, %15, %2
  %27 = phi double [ 0x7FF0000000000000, %2 ], [ %11, %10 ], [ %22, %15 ], !dbg !74
  ret double %27, !dbg !75

28:                                               ; preds = %28, %8
  %29 = phi i64 [ 0, %8 ], [ %71, %28 ]
  %30 = phi double [ 0x7FF0000000000000, %8 ], [ %70, %28 ]
  %31 = phi i64 [ 0, %8 ], [ %72, %28 ]
  %32 = getelementptr inbounds double, ptr %0, i64 %29, !dbg !70
  %33 = load double, ptr %32, align 8, !dbg !70, !tbaa !45
  %34 = fcmp olt double %33, %30, !dbg !71
  %35 = select i1 %34, double %33, double %30, !dbg !70
  %36 = or disjoint i64 %29, 1, !dbg !72
  %37 = getelementptr inbounds double, ptr %0, i64 %36, !dbg !70
  %38 = load double, ptr %37, align 8, !dbg !70, !tbaa !45
  %39 = fcmp olt double %38, %35, !dbg !71
  %40 = select i1 %39, double %38, double %35, !dbg !70
  %41 = or disjoint i64 %29, 2, !dbg !72
  %42 = getelementptr inbounds double, ptr %0, i64 %41, !dbg !70
  %43 = load double, ptr %42, align 8, !dbg !70, !tbaa !45
  %44 = fcmp olt double %43, %40, !dbg !71
  %45 = select i1 %44, double %43, double %40, !dbg !70
  %46 = or disjoint i64 %29, 3, !dbg !72
  %47 = getelementptr inbounds double, ptr %0, i64 %46, !dbg !70
  %48 = load double, ptr %47, align 8, !dbg !70, !tbaa !45
  %49 = fcmp olt double %48, %45, !dbg !71
  %50 = select i1 %49, double %48, double %45, !dbg !70
  %51 = or disjoint i64 %29, 4, !dbg !72
  %52 = getelementptr inbounds double, ptr %0, i64 %51, !dbg !70
  %53 = load double, ptr %52, align 8, !dbg !70, !tbaa !45
  %54 = fcmp olt double %53, %50, !dbg !71
  %55 = select i1 %54, double %53, double %50, !dbg !70
  %56 = or disjoint i64 %29, 5, !dbg !72
  %57 = getelementptr inbounds double, ptr %0, i64 %56, !dbg !70
  %58 = load double, ptr %57, align 8, !dbg !70, !tbaa !45
  %59 = fcmp olt double %58, %55, !dbg !71
  %60 = select i1 %59, double %58, double %55, !dbg !70
  %61 = or disjoint i64 %29, 6, !dbg !72
  %62 = getelementptr inbounds double, ptr %0, i64 %61, !dbg !70
  %63 = load double, ptr %62, align 8, !dbg !70, !tbaa !45
  %64 = fcmp olt double %63, %60, !dbg !71
  %65 = select i1 %64, double %63, double %60, !dbg !70
  %66 = or disjoint i64 %29, 7, !dbg !72
  %67 = getelementptr inbounds double, ptr %0, i64 %66, !dbg !70
  %68 = load double, ptr %67, align 8, !dbg !70, !tbaa !45
  %69 = fcmp olt double %68, %65, !dbg !71
  %70 = select i1 %69, double %68, double %65, !dbg !70
  %71 = add nuw nsw i64 %29, 8, !dbg !72
  %72 = add i64 %31, 8, !dbg !69
  %73 = icmp eq i64 %72, %9, !dbg !69
  br i1 %73, label %10, label %28, !dbg !69, !llvm.loop !76
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z14n04_sumsq_fastPKfi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !78 {
  %3 = icmp sgt i32 %1, 0, !dbg !79
  br i1 %3, label %4, label %25, !dbg !80

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !79
  %6 = icmp ult i32 %1, 4, !dbg !80
  br i1 %6, label %22, label %7, !dbg !80

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !80
  br label %9, !dbg !80

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %17, %9 ], !dbg !81
  %11 = phi <4 x double> [ <double 0.000000e+00, double -0.000000e+00, double -0.000000e+00, double -0.000000e+00>, %7 ], [ %16, %9 ]
  %12 = getelementptr inbounds float, ptr %0, i64 %10, !dbg !82
  %13 = load <4 x float>, ptr %12, align 4, !dbg !82, !tbaa !14
  %14 = fpext <4 x float> %13 to <4 x double>, !dbg !82
  %15 = fmul reassoc contract <4 x double> %14, %14, !dbg !83
  %16 = fadd reassoc contract <4 x double> %11, %15, !dbg !84
  %17 = add nuw i64 %10, 4, !dbg !81
  %18 = icmp eq i64 %17, %8, !dbg !81
  br i1 %18, label %19, label %9, !dbg !81, !llvm.loop !85

19:                                               ; preds = %9
  %20 = tail call reassoc contract double @llvm.vector.reduce.fadd.v4f64(double -0.000000e+00, <4 x double> %16), !dbg !80
  %21 = icmp eq i64 %8, %5, !dbg !80
  br i1 %21, label %25, label %22, !dbg !80

22:                                               ; preds = %4, %19
  %23 = phi i64 [ 0, %4 ], [ %8, %19 ]
  %24 = phi double [ 0.000000e+00, %4 ], [ %20, %19 ]
  br label %27, !dbg !80

25:                                               ; preds = %27, %19, %2
  %26 = phi double [ 0.000000e+00, %2 ], [ %20, %19 ], [ %34, %27 ], !dbg !87
  ret double %26, !dbg !88

27:                                               ; preds = %22, %27
  %28 = phi i64 [ %35, %27 ], [ %23, %22 ]
  %29 = phi double [ %34, %27 ], [ %24, %22 ]
  %30 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !82
  %31 = load float, ptr %30, align 4, !dbg !82, !tbaa !14
  %32 = fpext float %31 to double, !dbg !82
  %33 = fmul reassoc contract double %32, %32, !dbg !83
  %34 = fadd reassoc contract double %29, %33, !dbg !84
  %35 = add nuw nsw i64 %28, 1, !dbg !81
  %36 = icmp eq i64 %35, %5, !dbg !79
  br i1 %36, label %25, label %27, !dbg !80, !llvm.loop !89
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.v8f32(float, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.vector.reduce.fmul.v4f64(double, <4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.vector.reduce.fadd.v4f64(double, <4 x double>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n04_float_reductions.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n04_sum_strict", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 7, column: 21, scope: !8)
!12 = !DILocation(line: 7, column: 3, scope: !8)
!13 = !DILocation(line: 7, column: 36, scope: !8)
!14 = !{!15, !15, i64 0}
!15 = !{!"float", !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 7, column: 33, scope: !8)
!19 = !DILocation(line: 7, column: 26, scope: !8)
!20 = distinct !{!20, !21}
!21 = !{!"llvm.loop.unroll.disable"}
!22 = !DILocation(line: 0, scope: !8)
!23 = !DILocation(line: 8, column: 3, scope: !8)
!24 = distinct !{!24, !12, !25, !26}
!25 = !DILocation(line: 7, column: 39, scope: !8)
!26 = !{!"llvm.loop.mustprogress"}
!27 = distinct !DISubprogram(name: "n04_sum_pragma", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 14, column: 21, scope: !27)
!29 = !DILocation(line: 14, column: 3, scope: !27)
!30 = !DILocation(line: 14, column: 26, scope: !27)
!31 = !DILocation(line: 14, column: 36, scope: !27)
!32 = !DILocation(line: 14, column: 33, scope: !27)
!33 = distinct !{!33, !29, !34, !26, !35, !36}
!34 = !DILocation(line: 14, column: 39, scope: !27)
!35 = !{!"llvm.loop.isvectorized", i32 1}
!36 = !{!"llvm.loop.unroll.runtime.disable"}
!37 = !DILocation(line: 0, scope: !27)
!38 = !DILocation(line: 15, column: 3, scope: !27)
!39 = distinct !{!39, !29, !34, !26, !36, !35}
!40 = distinct !DISubprogram(name: "n04_prod_fast", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = !DILocation(line: 21, column: 21, scope: !40)
!42 = !DILocation(line: 21, column: 3, scope: !40)
!43 = !DILocation(line: 21, column: 26, scope: !40)
!44 = !DILocation(line: 21, column: 36, scope: !40)
!45 = !{!46, !46, i64 0}
!46 = !{!"double", !16, i64 0}
!47 = !DILocation(line: 21, column: 33, scope: !40)
!48 = distinct !{!48, !42, !49, !26, !35, !36}
!49 = !DILocation(line: 21, column: 39, scope: !40)
!50 = !DILocation(line: 0, scope: !40)
!51 = !DILocation(line: 22, column: 3, scope: !40)
!52 = distinct !{!52, !42, !49, !26, !36, !35}
!53 = distinct !DISubprogram(name: "n04_max_f", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!54 = !DILocation(line: 27, column: 21, scope: !53)
!55 = !DILocation(line: 27, column: 3, scope: !53)
!56 = !DILocation(line: 27, column: 48, scope: !53)
!57 = !DILocation(line: 29, column: 10, scope: !58, inlinedAt: !60)
!58 = distinct !DISubprogram(name: "fmax", scope: !59, file: !59, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!59 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/min_max.h", directory: "")
!60 = distinct !DILocation(line: 27, column: 35, scope: !53)
!61 = !DILocation(line: 27, column: 26, scope: !53)
!62 = distinct !{!62, !21}
!63 = !DILocation(line: 0, scope: !53)
!64 = !DILocation(line: 28, column: 3, scope: !53)
!65 = distinct !{!65, !55, !66, !26}
!66 = !DILocation(line: 27, column: 52, scope: !53)
!67 = distinct !DISubprogram(name: "n04_min_d", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 33, column: 21, scope: !67)
!69 = !DILocation(line: 33, column: 3, scope: !67)
!70 = !DILocation(line: 33, column: 35, scope: !67)
!71 = !DILocation(line: 33, column: 40, scope: !67)
!72 = !DILocation(line: 33, column: 26, scope: !67)
!73 = distinct !{!73, !21}
!74 = !DILocation(line: 0, scope: !67)
!75 = !DILocation(line: 34, column: 3, scope: !67)
!76 = distinct !{!76, !69, !77, !26}
!77 = !DILocation(line: 33, column: 53, scope: !67)
!78 = distinct !DISubprogram(name: "n04_sumsq_fast", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = !DILocation(line: 40, column: 21, scope: !78)
!80 = !DILocation(line: 40, column: 3, scope: !78)
!81 = !DILocation(line: 40, column: 26, scope: !78)
!82 = !DILocation(line: 40, column: 43, scope: !78)
!83 = !DILocation(line: 40, column: 49, scope: !78)
!84 = !DILocation(line: 40, column: 33, scope: !78)
!85 = distinct !{!85, !80, !86, !26, !35, !36}
!86 = !DILocation(line: 40, column: 62, scope: !78)
!87 = !DILocation(line: 0, scope: !78)
!88 = !DILocation(line: 41, column: 3, scope: !78)
!89 = distinct !{!89, !80, !86, !26, !36, !35}
