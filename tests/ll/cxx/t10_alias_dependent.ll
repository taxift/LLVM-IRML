; ModuleID = 't10_alias_dependent.cpp'
source_filename = "t10_alias_dependent.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Holder = type { i32 }
%struct.Holder.0 = type { float }

$_ZN4AlgoI9ContainerIi12AllocatorishIiEEE9scale_allEPim = comdat any

$_ZN4AlgoI9ContainerIf12AllocatorishIfEEE9scale_allEPfm = comdat any

$_Z11convert_sumIiEdPK6HolderIT_Em = comdat any

$_Z11convert_sumIfEdPK6HolderIT_Em = comdat any

$_Z11to_unsignedIiEvPu15__make_unsignedIT_EPKS0_m = comdat any

$_Z11to_unsignedIlEvPu15__make_unsignedIT_EPKS0_m = comdat any

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_ZN4AlgoI9ContainerIi12AllocatorishIiEEE9scale_allEPim(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !8 {
  %3 = icmp eq i64 %1, 0, !dbg !11
  br i1 %3, label %19, label %4, !dbg !12

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !12
  br i1 %5, label %17, label %6, !dbg !12

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !12
  br label %8, !dbg !12

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %13, %8 ], !dbg !13
  %10 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !14
  %11 = load <8 x i32>, ptr %10, align 4, !dbg !14, !tbaa !15
  %12 = mul nsw <8 x i32> %11, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>, !dbg !19
  store <8 x i32> %12, ptr %10, align 4, !dbg !22, !tbaa !15
  %13 = add nuw i64 %9, 8, !dbg !13
  %14 = icmp eq i64 %13, %7, !dbg !13
  br i1 %14, label %15, label %8, !dbg !13, !llvm.loop !23

15:                                               ; preds = %8
  %16 = icmp eq i64 %7, %1, !dbg !12
  br i1 %16, label %19, label %17, !dbg !12

17:                                               ; preds = %4, %15
  %18 = phi i64 [ 0, %4 ], [ %7, %15 ]
  br label %20, !dbg !12

19:                                               ; preds = %20, %15, %2
  ret void, !dbg !28

20:                                               ; preds = %17, %20
  %21 = phi i64 [ %25, %20 ], [ %18, %17 ]
  %22 = getelementptr inbounds i32, ptr %0, i64 %21, !dbg !14
  %23 = load i32, ptr %22, align 4, !dbg !14, !tbaa !15
  %24 = mul nsw i32 %23, 3, !dbg !19
  store i32 %24, ptr %22, align 4, !dbg !22, !tbaa !15
  %25 = add nuw i64 %21, 1, !dbg !13
  %26 = icmp eq i64 %25, %1, !dbg !11
  br i1 %26, label %19, label %20, !dbg !12, !llvm.loop !29
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_ZN4AlgoI9ContainerIf12AllocatorishIfEEE9scale_allEPfm(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !30 {
  %3 = icmp eq i64 %1, 0, !dbg !31
  br i1 %3, label %19, label %4, !dbg !32

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !32
  br i1 %5, label %17, label %6, !dbg !32

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !32
  br label %8, !dbg !32

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %13, %8 ], !dbg !33
  %10 = getelementptr inbounds float, ptr %0, i64 %9, !dbg !34
  %11 = load <8 x float>, ptr %10, align 4, !dbg !34, !tbaa !35
  %12 = fmul <8 x float> %11, <float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00>, !dbg !37
  store <8 x float> %12, ptr %10, align 4, !dbg !40, !tbaa !35
  %13 = add nuw i64 %9, 8, !dbg !33
  %14 = icmp eq i64 %13, %7, !dbg !33
  br i1 %14, label %15, label %8, !dbg !33, !llvm.loop !41

15:                                               ; preds = %8
  %16 = icmp eq i64 %7, %1, !dbg !32
  br i1 %16, label %19, label %17, !dbg !32

17:                                               ; preds = %4, %15
  %18 = phi i64 [ 0, %4 ], [ %7, %15 ]
  br label %20, !dbg !32

19:                                               ; preds = %20, %15, %2
  ret void, !dbg !43

20:                                               ; preds = %17, %20
  %21 = phi i64 [ %25, %20 ], [ %18, %17 ]
  %22 = getelementptr inbounds float, ptr %0, i64 %21, !dbg !34
  %23 = load float, ptr %22, align 4, !dbg !34, !tbaa !35
  %24 = fmul float %23, 3.000000e+00, !dbg !37
  store float %24, ptr %22, align 4, !dbg !40, !tbaa !35
  %25 = add nuw i64 %21, 1, !dbg !33
  %26 = icmp eq i64 %25, %1, !dbg !31
  br i1 %26, label %19, label %20, !dbg !32, !llvm.loop !44
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef double @_Z11convert_sumIiEdPK6HolderIT_Em(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !45 {
  %3 = icmp eq i64 %1, 0, !dbg !46
  br i1 %3, label %25, label %4, !dbg !47

4:                                                ; preds = %2
  %5 = and i64 %1, 7, !dbg !47
  %6 = icmp ult i64 %1, 8, !dbg !47
  br i1 %6, label %9, label %7, !dbg !47

7:                                                ; preds = %4
  %8 = and i64 %1, -8, !dbg !47
  br label %27, !dbg !47

9:                                                ; preds = %27, %4
  %10 = phi double [ undef, %4 ], [ %69, %27 ]
  %11 = phi i64 [ 0, %4 ], [ %70, %27 ]
  %12 = phi double [ 0.000000e+00, %4 ], [ %69, %27 ]
  %13 = icmp eq i64 %5, 0, !dbg !47
  br i1 %13, label %25, label %14, !dbg !47

14:                                               ; preds = %9, %14
  %15 = phi i64 [ %22, %14 ], [ %11, %9 ]
  %16 = phi double [ %21, %14 ], [ %12, %9 ]
  %17 = phi i64 [ %23, %14 ], [ 0, %9 ]
  %18 = getelementptr inbounds %struct.Holder, ptr %0, i64 %15, !dbg !48
  %19 = load i32, ptr %18, align 4, !dbg !49, !tbaa !52
  %20 = sitofp i32 %19 to double, !dbg !49
  %21 = fadd double %16, %20, !dbg !54
  %22 = add nuw i64 %15, 1, !dbg !55
  %23 = add i64 %17, 1, !dbg !47
  %24 = icmp eq i64 %23, %5, !dbg !47
  br i1 %24, label %25, label %14, !dbg !47, !llvm.loop !56

25:                                               ; preds = %9, %14, %2
  %26 = phi double [ 0.000000e+00, %2 ], [ %10, %9 ], [ %21, %14 ], !dbg !58
  ret double %26, !dbg !59

27:                                               ; preds = %27, %7
  %28 = phi i64 [ 0, %7 ], [ %70, %27 ]
  %29 = phi double [ 0.000000e+00, %7 ], [ %69, %27 ]
  %30 = phi i64 [ 0, %7 ], [ %71, %27 ]
  %31 = getelementptr inbounds %struct.Holder, ptr %0, i64 %28, !dbg !48
  %32 = load i32, ptr %31, align 4, !dbg !49, !tbaa !52
  %33 = sitofp i32 %32 to double, !dbg !49
  %34 = fadd double %29, %33, !dbg !54
  %35 = or disjoint i64 %28, 1, !dbg !55
  %36 = getelementptr inbounds %struct.Holder, ptr %0, i64 %35, !dbg !48
  %37 = load i32, ptr %36, align 4, !dbg !49, !tbaa !52
  %38 = sitofp i32 %37 to double, !dbg !49
  %39 = fadd double %34, %38, !dbg !54
  %40 = or disjoint i64 %28, 2, !dbg !55
  %41 = getelementptr inbounds %struct.Holder, ptr %0, i64 %40, !dbg !48
  %42 = load i32, ptr %41, align 4, !dbg !49, !tbaa !52
  %43 = sitofp i32 %42 to double, !dbg !49
  %44 = fadd double %39, %43, !dbg !54
  %45 = or disjoint i64 %28, 3, !dbg !55
  %46 = getelementptr inbounds %struct.Holder, ptr %0, i64 %45, !dbg !48
  %47 = load i32, ptr %46, align 4, !dbg !49, !tbaa !52
  %48 = sitofp i32 %47 to double, !dbg !49
  %49 = fadd double %44, %48, !dbg !54
  %50 = or disjoint i64 %28, 4, !dbg !55
  %51 = getelementptr inbounds %struct.Holder, ptr %0, i64 %50, !dbg !48
  %52 = load i32, ptr %51, align 4, !dbg !49, !tbaa !52
  %53 = sitofp i32 %52 to double, !dbg !49
  %54 = fadd double %49, %53, !dbg !54
  %55 = or disjoint i64 %28, 5, !dbg !55
  %56 = getelementptr inbounds %struct.Holder, ptr %0, i64 %55, !dbg !48
  %57 = load i32, ptr %56, align 4, !dbg !49, !tbaa !52
  %58 = sitofp i32 %57 to double, !dbg !49
  %59 = fadd double %54, %58, !dbg !54
  %60 = or disjoint i64 %28, 6, !dbg !55
  %61 = getelementptr inbounds %struct.Holder, ptr %0, i64 %60, !dbg !48
  %62 = load i32, ptr %61, align 4, !dbg !49, !tbaa !52
  %63 = sitofp i32 %62 to double, !dbg !49
  %64 = fadd double %59, %63, !dbg !54
  %65 = or disjoint i64 %28, 7, !dbg !55
  %66 = getelementptr inbounds %struct.Holder, ptr %0, i64 %65, !dbg !48
  %67 = load i32, ptr %66, align 4, !dbg !49, !tbaa !52
  %68 = sitofp i32 %67 to double, !dbg !49
  %69 = fadd double %64, %68, !dbg !54
  %70 = add nuw i64 %28, 8, !dbg !55
  %71 = add i64 %30, 8, !dbg !47
  %72 = icmp eq i64 %71, %8, !dbg !47
  br i1 %72, label %9, label %27, !dbg !47, !llvm.loop !60
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef double @_Z11convert_sumIfEdPK6HolderIT_Em(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 comdat !dbg !62 {
  %3 = icmp eq i64 %1, 0, !dbg !63
  br i1 %3, label %25, label %4, !dbg !64

4:                                                ; preds = %2
  %5 = and i64 %1, 7, !dbg !64
  %6 = icmp ult i64 %1, 8, !dbg !64
  br i1 %6, label %9, label %7, !dbg !64

7:                                                ; preds = %4
  %8 = and i64 %1, -8, !dbg !64
  br label %27, !dbg !64

9:                                                ; preds = %27, %4
  %10 = phi double [ undef, %4 ], [ %69, %27 ]
  %11 = phi i64 [ 0, %4 ], [ %70, %27 ]
  %12 = phi double [ 0.000000e+00, %4 ], [ %69, %27 ]
  %13 = icmp eq i64 %5, 0, !dbg !64
  br i1 %13, label %25, label %14, !dbg !64

14:                                               ; preds = %9, %14
  %15 = phi i64 [ %22, %14 ], [ %11, %9 ]
  %16 = phi double [ %21, %14 ], [ %12, %9 ]
  %17 = phi i64 [ %23, %14 ], [ 0, %9 ]
  %18 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %15, !dbg !65
  %19 = load float, ptr %18, align 4, !dbg !66, !tbaa !69
  %20 = fpext float %19 to double, !dbg !66
  %21 = fadd double %16, %20, !dbg !71
  %22 = add nuw i64 %15, 1, !dbg !72
  %23 = add i64 %17, 1, !dbg !64
  %24 = icmp eq i64 %23, %5, !dbg !64
  br i1 %24, label %25, label %14, !dbg !64, !llvm.loop !73

25:                                               ; preds = %9, %14, %2
  %26 = phi double [ 0.000000e+00, %2 ], [ %10, %9 ], [ %21, %14 ], !dbg !74
  ret double %26, !dbg !75

27:                                               ; preds = %27, %7
  %28 = phi i64 [ 0, %7 ], [ %70, %27 ]
  %29 = phi double [ 0.000000e+00, %7 ], [ %69, %27 ]
  %30 = phi i64 [ 0, %7 ], [ %71, %27 ]
  %31 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %28, !dbg !65
  %32 = load float, ptr %31, align 4, !dbg !66, !tbaa !69
  %33 = fpext float %32 to double, !dbg !66
  %34 = fadd double %29, %33, !dbg !71
  %35 = or disjoint i64 %28, 1, !dbg !72
  %36 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %35, !dbg !65
  %37 = load float, ptr %36, align 4, !dbg !66, !tbaa !69
  %38 = fpext float %37 to double, !dbg !66
  %39 = fadd double %34, %38, !dbg !71
  %40 = or disjoint i64 %28, 2, !dbg !72
  %41 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %40, !dbg !65
  %42 = load float, ptr %41, align 4, !dbg !66, !tbaa !69
  %43 = fpext float %42 to double, !dbg !66
  %44 = fadd double %39, %43, !dbg !71
  %45 = or disjoint i64 %28, 3, !dbg !72
  %46 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %45, !dbg !65
  %47 = load float, ptr %46, align 4, !dbg !66, !tbaa !69
  %48 = fpext float %47 to double, !dbg !66
  %49 = fadd double %44, %48, !dbg !71
  %50 = or disjoint i64 %28, 4, !dbg !72
  %51 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %50, !dbg !65
  %52 = load float, ptr %51, align 4, !dbg !66, !tbaa !69
  %53 = fpext float %52 to double, !dbg !66
  %54 = fadd double %49, %53, !dbg !71
  %55 = or disjoint i64 %28, 5, !dbg !72
  %56 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %55, !dbg !65
  %57 = load float, ptr %56, align 4, !dbg !66, !tbaa !69
  %58 = fpext float %57 to double, !dbg !66
  %59 = fadd double %54, %58, !dbg !71
  %60 = or disjoint i64 %28, 6, !dbg !72
  %61 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %60, !dbg !65
  %62 = load float, ptr %61, align 4, !dbg !66, !tbaa !69
  %63 = fpext float %62 to double, !dbg !66
  %64 = fadd double %59, %63, !dbg !71
  %65 = or disjoint i64 %28, 7, !dbg !72
  %66 = getelementptr inbounds %struct.Holder.0, ptr %0, i64 %65, !dbg !65
  %67 = load float, ptr %66, align 4, !dbg !66, !tbaa !69
  %68 = fpext float %67 to double, !dbg !66
  %69 = fadd double %64, %68, !dbg !71
  %70 = add nuw i64 %28, 8, !dbg !72
  %71 = add i64 %30, 8, !dbg !64
  %72 = icmp eq i64 %71, %8, !dbg !64
  br i1 %72, label %9, label %27, !dbg !64, !llvm.loop !76
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z11to_unsignedIiEvPu15__make_unsignedIT_EPKS0_m(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2) local_unnamed_addr #1 comdat !dbg !78 {
  %4 = icmp eq i64 %2, 0, !dbg !79
  br i1 %4, label %21, label %5, !dbg !80

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 8, !dbg !80
  br i1 %6, label %19, label %7, !dbg !80

7:                                                ; preds = %5
  %8 = and i64 %2, -8, !dbg !80
  br label %9, !dbg !80

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !81
  %11 = getelementptr inbounds i32, ptr %1, i64 %10, !dbg !82
  %12 = load <8 x i32>, ptr %11, align 4, !dbg !82, !tbaa !15
  %13 = mul <8 x i32> %12, <i32 -1640531535, i32 -1640531535, i32 -1640531535, i32 -1640531535, i32 -1640531535, i32 -1640531535, i32 -1640531535, i32 -1640531535>, !dbg !83
  %14 = getelementptr inbounds i32, ptr %0, i64 %10, !dbg !84
  store <8 x i32> %13, ptr %14, align 4, !dbg !85, !tbaa !15
  %15 = add nuw i64 %10, 8, !dbg !81
  %16 = icmp eq i64 %15, %8, !dbg !81
  br i1 %16, label %17, label %9, !dbg !81, !llvm.loop !86

17:                                               ; preds = %9
  %18 = icmp eq i64 %8, %2, !dbg !80
  br i1 %18, label %21, label %19, !dbg !80

19:                                               ; preds = %5, %17
  %20 = phi i64 [ 0, %5 ], [ %8, %17 ]
  br label %22, !dbg !80

21:                                               ; preds = %22, %17, %3
  ret void, !dbg !88

22:                                               ; preds = %19, %22
  %23 = phi i64 [ %28, %22 ], [ %20, %19 ]
  %24 = getelementptr inbounds i32, ptr %1, i64 %23, !dbg !82
  %25 = load i32, ptr %24, align 4, !dbg !82, !tbaa !15
  %26 = mul i32 %25, -1640531535, !dbg !83
  %27 = getelementptr inbounds i32, ptr %0, i64 %23, !dbg !84
  store i32 %26, ptr %27, align 4, !dbg !85, !tbaa !15
  %28 = add nuw i64 %23, 1, !dbg !81
  %29 = icmp eq i64 %28, %2, !dbg !79
  br i1 %29, label %21, label %22, !dbg !80, !llvm.loop !89
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z11to_unsignedIlEvPu15__make_unsignedIT_EPKS0_m(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2) local_unnamed_addr #1 comdat !dbg !90 {
  %4 = icmp eq i64 %2, 0, !dbg !91
  br i1 %4, label %21, label %5, !dbg !92

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 4, !dbg !92
  br i1 %6, label %19, label %7, !dbg !92

7:                                                ; preds = %5
  %8 = and i64 %2, -4, !dbg !92
  br label %9, !dbg !92

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !93
  %11 = getelementptr inbounds i64, ptr %1, i64 %10, !dbg !94
  %12 = load <4 x i64>, ptr %11, align 8, !dbg !94, !tbaa !95
  %13 = mul <4 x i64> %12, <i64 2654435761, i64 2654435761, i64 2654435761, i64 2654435761>, !dbg !97
  %14 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !98
  store <4 x i64> %13, ptr %14, align 8, !dbg !99, !tbaa !95
  %15 = add nuw i64 %10, 4, !dbg !93
  %16 = icmp eq i64 %15, %8, !dbg !93
  br i1 %16, label %17, label %9, !dbg !93, !llvm.loop !100

17:                                               ; preds = %9
  %18 = icmp eq i64 %8, %2, !dbg !92
  br i1 %18, label %21, label %19, !dbg !92

19:                                               ; preds = %5, %17
  %20 = phi i64 [ 0, %5 ], [ %8, %17 ]
  br label %22, !dbg !92

21:                                               ; preds = %22, %17, %3
  ret void, !dbg !102

22:                                               ; preds = %19, %22
  %23 = phi i64 [ %28, %22 ], [ %20, %19 ]
  %24 = getelementptr inbounds i64, ptr %1, i64 %23, !dbg !94
  %25 = load i64, ptr %24, align 8, !dbg !94, !tbaa !95
  %26 = mul i64 %25, 2654435761, !dbg !97
  %27 = getelementptr inbounds i64, ptr %0, i64 %23, !dbg !98
  store i64 %26, ptr %27, align 8, !dbg !99, !tbaa !95
  %28 = add nuw i64 %23, 1, !dbg !93
  %29 = icmp eq i64 %28, %2, !dbg !91
  br i1 %29, label %21, label %22, !dbg !92, !llvm.loop !103
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16t10_scale_floatsPfm(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #2 !dbg !104 {
  %3 = icmp eq i64 %1, 0, !dbg !105
  br i1 %3, label %26, label %4, !dbg !107

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !107
  br i1 %5, label %17, label %6, !dbg !107

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !107
  br label %8, !dbg !107

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %13, %8 ], !dbg !108
  %10 = getelementptr inbounds float, ptr %0, i64 %9, !dbg !109
  %11 = load <8 x float>, ptr %10, align 4, !dbg !109, !tbaa !35
  %12 = fmul <8 x float> %11, <float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00, float 3.000000e+00>, !dbg !110
  store <8 x float> %12, ptr %10, align 4, !dbg !112, !tbaa !35
  %13 = add nuw i64 %9, 8, !dbg !108
  %14 = icmp eq i64 %13, %7, !dbg !108
  br i1 %14, label %15, label %8, !dbg !108, !llvm.loop !113

15:                                               ; preds = %8
  %16 = icmp eq i64 %7, %1, !dbg !107
  br i1 %16, label %26, label %17, !dbg !107

17:                                               ; preds = %4, %15
  %18 = phi i64 [ 0, %4 ], [ %7, %15 ]
  br label %19, !dbg !107

19:                                               ; preds = %17, %19
  %20 = phi i64 [ %24, %19 ], [ %18, %17 ]
  %21 = getelementptr inbounds float, ptr %0, i64 %20, !dbg !109
  %22 = load float, ptr %21, align 4, !dbg !109, !tbaa !35
  %23 = fmul float %22, 3.000000e+00, !dbg !110
  store float %23, ptr %21, align 4, !dbg !112, !tbaa !35
  %24 = add nuw i64 %20, 1, !dbg !108
  %25 = icmp eq i64 %24, %1, !dbg !105
  br i1 %25, label %26, label %19, !dbg !107, !llvm.loop !115

26:                                               ; preds = %19, %15, %2
  ret void, !dbg !116
}

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t10_alias_dependent.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "scale_all", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 34, column: 41, scope: !8)
!12 = !DILocation(line: 34, column: 5, scope: !8)
!13 = !DILocation(line: 34, column: 46, scope: !8)
!14 = !DILocation(line: 35, column: 35, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 21, column: 44, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "scale<3UL>", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = distinct !DILocation(line: 35, column: 14, scope: !8)
!22 = !DILocation(line: 35, column: 12, scope: !8)
!23 = distinct !{!23, !12, !24, !25, !26, !27}
!24 = !DILocation(line: 35, column: 39, scope: !8)
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{!"llvm.loop.isvectorized", i32 1}
!27 = !{!"llvm.loop.unroll.runtime.disable"}
!28 = !DILocation(line: 36, column: 3, scope: !8)
!29 = distinct !{!29, !12, !24, !25, !27, !26}
!30 = distinct !DISubprogram(name: "scale_all", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 34, column: 41, scope: !30)
!32 = !DILocation(line: 34, column: 5, scope: !30)
!33 = !DILocation(line: 34, column: 46, scope: !30)
!34 = !DILocation(line: 35, column: 35, scope: !30)
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !17, i64 0}
!37 = !DILocation(line: 21, column: 44, scope: !38, inlinedAt: !39)
!38 = distinct !DISubprogram(name: "scale<3UL>", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = distinct !DILocation(line: 35, column: 14, scope: !30)
!40 = !DILocation(line: 35, column: 12, scope: !30)
!41 = distinct !{!41, !32, !42, !25, !26, !27}
!42 = !DILocation(line: 35, column: 39, scope: !30)
!43 = !DILocation(line: 36, column: 3, scope: !30)
!44 = distinct !{!44, !32, !42, !25, !27, !26}
!45 = distinct !DISubprogram(name: "convert_sum<int>", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DILocation(line: 48, column: 29, scope: !45)
!47 = !DILocation(line: 48, column: 3, scope: !45)
!48 = !DILocation(line: 48, column: 44, scope: !45)
!49 = !DILocation(line: 41, column: 62, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "as<double>", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 48, column: 58, scope: !45)
!52 = !{!53, !16, i64 0}
!53 = !{!"_ZTS6HolderIiE", !16, i64 0}
!54 = !DILocation(line: 48, column: 41, scope: !45)
!55 = !DILocation(line: 48, column: 34, scope: !45)
!56 = distinct !{!56, !57}
!57 = !{!"llvm.loop.unroll.disable"}
!58 = !DILocation(line: 0, scope: !45)
!59 = !DILocation(line: 49, column: 3, scope: !45)
!60 = distinct !{!60, !47, !61, !25}
!61 = !DILocation(line: 48, column: 69, scope: !45)
!62 = distinct !DISubprogram(name: "convert_sum<float>", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 48, column: 29, scope: !62)
!64 = !DILocation(line: 48, column: 3, scope: !62)
!65 = !DILocation(line: 48, column: 44, scope: !62)
!66 = !DILocation(line: 41, column: 62, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "as<double>", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = distinct !DILocation(line: 48, column: 58, scope: !62)
!69 = !{!70, !36, i64 0}
!70 = !{!"_ZTS6HolderIfE", !36, i64 0}
!71 = !DILocation(line: 48, column: 41, scope: !62)
!72 = !DILocation(line: 48, column: 34, scope: !62)
!73 = distinct !{!73, !57}
!74 = !DILocation(line: 0, scope: !62)
!75 = !DILocation(line: 49, column: 3, scope: !62)
!76 = distinct !{!76, !64, !77, !25}
!77 = !DILocation(line: 48, column: 69, scope: !62)
!78 = distinct !DISubprogram(name: "to_unsigned<int>", scope: !1, file: !1, line: 53, type: !9, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = !DILocation(line: 54, column: 29, scope: !78)
!80 = !DILocation(line: 54, column: 3, scope: !78)
!81 = !DILocation(line: 54, column: 34, scope: !78)
!82 = !DILocation(line: 55, column: 42, scope: !78)
!83 = !DILocation(line: 55, column: 49, scope: !78)
!84 = !DILocation(line: 55, column: 5, scope: !78)
!85 = !DILocation(line: 55, column: 12, scope: !78)
!86 = distinct !{!86, !80, !87, !25, !26, !27}
!87 = !DILocation(line: 55, column: 51, scope: !78)
!88 = !DILocation(line: 56, column: 1, scope: !78)
!89 = distinct !{!89, !80, !87, !25, !27, !26}
!90 = distinct !DISubprogram(name: "to_unsigned<long>", scope: !1, file: !1, line: 53, type: !9, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = !DILocation(line: 54, column: 29, scope: !90)
!92 = !DILocation(line: 54, column: 3, scope: !90)
!93 = !DILocation(line: 54, column: 34, scope: !90)
!94 = !DILocation(line: 55, column: 42, scope: !90)
!95 = !{!96, !96, i64 0}
!96 = !{!"long", !17, i64 0}
!97 = !DILocation(line: 55, column: 49, scope: !90)
!98 = !DILocation(line: 55, column: 5, scope: !90)
!99 = !DILocation(line: 55, column: 12, scope: !90)
!100 = distinct !{!100, !92, !101, !25, !26, !27}
!101 = !DILocation(line: 55, column: 51, scope: !90)
!102 = !DILocation(line: 56, column: 1, scope: !90)
!103 = distinct !{!103, !92, !101, !25, !27, !26}
!104 = distinct !DISubprogram(name: "t10_scale_floats", scope: !1, file: !1, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!105 = !DILocation(line: 34, column: 41, scope: !30, inlinedAt: !106)
!106 = distinct !DILocation(line: 70, column: 50, scope: !104)
!107 = !DILocation(line: 34, column: 5, scope: !30, inlinedAt: !106)
!108 = !DILocation(line: 34, column: 46, scope: !30, inlinedAt: !106)
!109 = !DILocation(line: 35, column: 35, scope: !30, inlinedAt: !106)
!110 = !DILocation(line: 21, column: 44, scope: !38, inlinedAt: !111)
!111 = distinct !DILocation(line: 35, column: 14, scope: !30, inlinedAt: !106)
!112 = !DILocation(line: 35, column: 12, scope: !30, inlinedAt: !106)
!113 = distinct !{!113, !107, !114, !25, !26, !27}
!114 = !DILocation(line: 35, column: 39, scope: !30, inlinedAt: !106)
!115 = distinct !{!115, !107, !114, !25, !27, !26}
!116 = !DILocation(line: 70, column: 77, scope: !104)
