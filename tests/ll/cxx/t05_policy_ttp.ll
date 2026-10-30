; ModuleID = 't05_policy_ttp.cpp'
source_filename = "t05_policy_ttp.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%class.Accumulator = type { %struct.HeapStorage, i64 }
%struct.HeapStorage = type { ptr, i64 }
%class.Accumulator.0 = type { %struct.InlineStorage, i64 }
%struct.InlineStorage = type { [64 x float], i64 }
%class.Accumulator.1 = type { %struct.HeapStorage.2, i64 }
%struct.HeapStorage.2 = type { ptr, i64 }

$_ZN11AccumulatorId11HeapStorage7NoCheck9SumReduceE4pushEd = comdat any

$_ZNK11AccumulatorId11HeapStorage7NoCheck9SumReduceE6reduceEv = comdat any

$_ZNK11AccumulatorId11HeapStorage7NoCheck9SumReduceE4sizeEv = comdat any

$_ZN11AccumulatorIf13InlineStorage8Saturate9MaxReduceE4pushEf = comdat any

$_ZNK11AccumulatorIf13InlineStorage8Saturate9MaxReduceE6reduceEv = comdat any

$_ZNK11AccumulatorIf13InlineStorage8Saturate9MaxReduceE4sizeEv = comdat any

$_ZN11AccumulatorIi11HeapStorage8Saturate9SumReduceE4pushEi = comdat any

$_ZNK11AccumulatorIi11HeapStorage8Saturate9SumReduceE6reduceEv = comdat any

$_ZNK11AccumulatorIi11HeapStorage8Saturate9SumReduceE4sizeEv = comdat any

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_ZN11AccumulatorId11HeapStorage7NoCheck9SumReduceE4pushEd(ptr noundef nonnull align 8 dereferenceable(24) %0, double noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !8 {
  %3 = getelementptr inbounds %class.Accumulator, ptr %0, i64 0, i32 1, !dbg !11
  %4 = load i64, ptr %3, align 8, !dbg !11, !tbaa !12
  %5 = getelementptr inbounds %struct.HeapStorage, ptr %0, i64 0, i32 1, !dbg !19
  %6 = load i64, ptr %5, align 8, !dbg !19, !tbaa !20
  %7 = icmp eq i64 %4, %6, !dbg !21
  br i1 %7, label %8, label %96, !dbg !11

8:                                                ; preds = %2
  %9 = icmp eq i64 %4, 0, !dbg !22
  %10 = shl i64 %4, 1
  %11 = select i1 %9, i64 16, i64 %10, !dbg !22
  %12 = icmp ult i64 %4, %11, !dbg !23
  br i1 %12, label %13, label %96, !dbg !26

13:                                               ; preds = %8
  %14 = icmp ugt i64 %11, 2305843009213693951, !dbg !27
  %15 = shl i64 %11, 3, !dbg !27
  %16 = select i1 %14, i64 -1, i64 %15, !dbg !27
  %17 = tail call noalias noundef nonnull ptr @_Znam(i64 noundef %16) #7, !dbg !27
  %18 = load ptr, ptr %0, align 8, !dbg !28, !tbaa !29
  br i1 %9, label %55, label %19, !dbg !30

19:                                               ; preds = %13
  %20 = ptrtoint ptr %18 to i64, !dbg !30
  %21 = ptrtoint ptr %17 to i64, !dbg !28
  %22 = icmp ult i64 %4, 8, !dbg !30
  %23 = sub i64 %21, %20, !dbg !30
  %24 = icmp ult i64 %23, 128, !dbg !30
  %25 = select i1 %22, i1 true, i1 %24, !dbg !30
  br i1 %25, label %37, label %26, !dbg !30

26:                                               ; preds = %19
  %27 = and i64 %4, -4, !dbg !30
  br label %28, !dbg !30

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %33, %28 ], !dbg !31
  %30 = getelementptr inbounds double, ptr %18, i64 %29, !dbg !32
  %31 = load <4 x double>, ptr %30, align 8, !dbg !32, !tbaa !33
  %32 = getelementptr inbounds double, ptr %17, i64 %29, !dbg !35
  store <4 x double> %31, ptr %32, align 8, !dbg !36, !tbaa !33
  %33 = add nuw i64 %29, 4, !dbg !31
  %34 = icmp eq i64 %33, %27, !dbg !31
  br i1 %34, label %35, label %28, !dbg !31, !llvm.loop !37

35:                                               ; preds = %28
  %36 = icmp eq i64 %4, %27, !dbg !30
  br i1 %36, label %92, label %37, !dbg !30

37:                                               ; preds = %19, %35
  %38 = phi i64 [ 0, %19 ], [ %27, %35 ]
  %39 = sub i64 %4, %38, !dbg !30
  %40 = and i64 %39, 7, !dbg !30
  %41 = icmp eq i64 %40, 0, !dbg !30
  br i1 %41, label %51, label %42, !dbg !30

42:                                               ; preds = %37, %42
  %43 = phi i64 [ %48, %42 ], [ %38, %37 ]
  %44 = phi i64 [ %49, %42 ], [ 0, %37 ]
  %45 = getelementptr inbounds double, ptr %18, i64 %43, !dbg !32
  %46 = load double, ptr %45, align 8, !dbg !32, !tbaa !33
  %47 = getelementptr inbounds double, ptr %17, i64 %43, !dbg !35
  store double %46, ptr %47, align 8, !dbg !36, !tbaa !33
  %48 = add nuw i64 %43, 1, !dbg !31
  %49 = add i64 %44, 1, !dbg !30
  %50 = icmp eq i64 %49, %40, !dbg !30
  br i1 %50, label %51, label %42, !dbg !30, !llvm.loop !42

51:                                               ; preds = %42, %37
  %52 = phi i64 [ %38, %37 ], [ %48, %42 ]
  %53 = sub i64 %38, %4, !dbg !30
  %54 = icmp ugt i64 %53, -8, !dbg !30
  br i1 %54, label %92, label %57, !dbg !30

55:                                               ; preds = %13
  %56 = icmp eq ptr %18, null, !dbg !44
  br i1 %56, label %94, label %92, !dbg !44

57:                                               ; preds = %51, %57
  %58 = phi i64 [ %90, %57 ], [ %52, %51 ]
  %59 = getelementptr inbounds double, ptr %18, i64 %58, !dbg !32
  %60 = load double, ptr %59, align 8, !dbg !32, !tbaa !33
  %61 = getelementptr inbounds double, ptr %17, i64 %58, !dbg !35
  store double %60, ptr %61, align 8, !dbg !36, !tbaa !33
  %62 = add nuw i64 %58, 1, !dbg !31
  %63 = getelementptr inbounds double, ptr %18, i64 %62, !dbg !32
  %64 = load double, ptr %63, align 8, !dbg !32, !tbaa !33
  %65 = getelementptr inbounds double, ptr %17, i64 %62, !dbg !35
  store double %64, ptr %65, align 8, !dbg !36, !tbaa !33
  %66 = add nuw i64 %58, 2, !dbg !31
  %67 = getelementptr inbounds double, ptr %18, i64 %66, !dbg !32
  %68 = load double, ptr %67, align 8, !dbg !32, !tbaa !33
  %69 = getelementptr inbounds double, ptr %17, i64 %66, !dbg !35
  store double %68, ptr %69, align 8, !dbg !36, !tbaa !33
  %70 = add nuw i64 %58, 3, !dbg !31
  %71 = getelementptr inbounds double, ptr %18, i64 %70, !dbg !32
  %72 = load double, ptr %71, align 8, !dbg !32, !tbaa !33
  %73 = getelementptr inbounds double, ptr %17, i64 %70, !dbg !35
  store double %72, ptr %73, align 8, !dbg !36, !tbaa !33
  %74 = add nuw i64 %58, 4, !dbg !31
  %75 = getelementptr inbounds double, ptr %18, i64 %74, !dbg !32
  %76 = load double, ptr %75, align 8, !dbg !32, !tbaa !33
  %77 = getelementptr inbounds double, ptr %17, i64 %74, !dbg !35
  store double %76, ptr %77, align 8, !dbg !36, !tbaa !33
  %78 = add nuw i64 %58, 5, !dbg !31
  %79 = getelementptr inbounds double, ptr %18, i64 %78, !dbg !32
  %80 = load double, ptr %79, align 8, !dbg !32, !tbaa !33
  %81 = getelementptr inbounds double, ptr %17, i64 %78, !dbg !35
  store double %80, ptr %81, align 8, !dbg !36, !tbaa !33
  %82 = add nuw i64 %58, 6, !dbg !31
  %83 = getelementptr inbounds double, ptr %18, i64 %82, !dbg !32
  %84 = load double, ptr %83, align 8, !dbg !32, !tbaa !33
  %85 = getelementptr inbounds double, ptr %17, i64 %82, !dbg !35
  store double %84, ptr %85, align 8, !dbg !36, !tbaa !33
  %86 = add nuw i64 %58, 7, !dbg !31
  %87 = getelementptr inbounds double, ptr %18, i64 %86, !dbg !32
  %88 = load double, ptr %87, align 8, !dbg !32, !tbaa !33
  %89 = getelementptr inbounds double, ptr %17, i64 %86, !dbg !35
  store double %88, ptr %89, align 8, !dbg !36, !tbaa !33
  %90 = add nuw i64 %58, 8, !dbg !31
  %91 = icmp eq i64 %90, %4, !dbg !45
  br i1 %91, label %92, label %57, !dbg !30, !llvm.loop !46

92:                                               ; preds = %51, %57, %35, %55
  tail call void @_ZdaPv(ptr noundef nonnull %18) #8, !dbg !44
  %93 = load i64, ptr %3, align 8, !dbg !47, !tbaa !12
  br label %94, !dbg !44

94:                                               ; preds = %92, %55
  %95 = phi i64 [ %93, %92 ], [ 0, %55 ], !dbg !47
  store ptr %17, ptr %0, align 8, !dbg !48, !tbaa !29
  store i64 %11, ptr %5, align 8, !dbg !49, !tbaa !20
  br label %96, !dbg !50

96:                                               ; preds = %94, %8, %2
  %97 = phi i64 [ %95, %94 ], [ %4, %8 ], [ %4, %2 ], !dbg !47
  %98 = load ptr, ptr %0, align 8, !dbg !51, !tbaa !29
  %99 = add i64 %97, 1, !dbg !47
  store i64 %99, ptr %3, align 8, !dbg !47, !tbaa !12
  %100 = getelementptr inbounds double, ptr %98, i64 %97, !dbg !52
  store double %1, ptr %100, align 8, !dbg !53, !tbaa !33
  ret void, !dbg !54
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef double @_ZNK11AccumulatorId11HeapStorage7NoCheck9SumReduceE6reduceEv(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #0 comdat align 2 !dbg !55 {
  %2 = getelementptr inbounds %class.Accumulator, ptr %0, i64 0, i32 1
  %3 = load i64, ptr %2, align 8, !tbaa !12
  %4 = icmp eq i64 %3, 0, !dbg !56
  br i1 %4, label %26, label %5, !dbg !57

5:                                                ; preds = %1
  %6 = load ptr, ptr %0, align 8, !tbaa !29
  %7 = and i64 %3, 7, !dbg !57
  %8 = icmp ult i64 %3, 8, !dbg !57
  br i1 %8, label %11, label %9, !dbg !57

9:                                                ; preds = %5
  %10 = and i64 %3, -8, !dbg !57
  br label %28, !dbg !57

11:                                               ; preds = %28, %5
  %12 = phi double [ undef, %5 ], [ %62, %28 ]
  %13 = phi i64 [ 0, %5 ], [ %63, %28 ]
  %14 = phi double [ 0.000000e+00, %5 ], [ %62, %28 ]
  %15 = icmp eq i64 %7, 0, !dbg !57
  br i1 %15, label %26, label %16, !dbg !57

16:                                               ; preds = %11, %16
  %17 = phi i64 [ %23, %16 ], [ %13, %11 ]
  %18 = phi double [ %22, %16 ], [ %14, %11 ]
  %19 = phi i64 [ %24, %16 ], [ 0, %11 ]
  %20 = getelementptr inbounds double, ptr %6, i64 %17, !dbg !58
  %21 = load double, ptr %20, align 8, !dbg !58, !tbaa !33
  %22 = fadd double %18, %21, !dbg !59
  %23 = add nuw i64 %17, 1, !dbg !62
  %24 = add i64 %19, 1, !dbg !57
  %25 = icmp eq i64 %24, %7, !dbg !57
  br i1 %25, label %26, label %16, !dbg !57, !llvm.loop !63

26:                                               ; preds = %11, %16, %1
  %27 = phi double [ 0.000000e+00, %1 ], [ %12, %11 ], [ %22, %16 ], !dbg !64
  ret double %27, !dbg !65

28:                                               ; preds = %28, %9
  %29 = phi i64 [ 0, %9 ], [ %63, %28 ]
  %30 = phi double [ 0.000000e+00, %9 ], [ %62, %28 ]
  %31 = phi i64 [ 0, %9 ], [ %64, %28 ]
  %32 = getelementptr inbounds double, ptr %6, i64 %29, !dbg !58
  %33 = load double, ptr %32, align 8, !dbg !58, !tbaa !33
  %34 = fadd double %30, %33, !dbg !59
  %35 = or disjoint i64 %29, 1, !dbg !62
  %36 = getelementptr inbounds double, ptr %6, i64 %35, !dbg !58
  %37 = load double, ptr %36, align 8, !dbg !58, !tbaa !33
  %38 = fadd double %34, %37, !dbg !59
  %39 = or disjoint i64 %29, 2, !dbg !62
  %40 = getelementptr inbounds double, ptr %6, i64 %39, !dbg !58
  %41 = load double, ptr %40, align 8, !dbg !58, !tbaa !33
  %42 = fadd double %38, %41, !dbg !59
  %43 = or disjoint i64 %29, 3, !dbg !62
  %44 = getelementptr inbounds double, ptr %6, i64 %43, !dbg !58
  %45 = load double, ptr %44, align 8, !dbg !58, !tbaa !33
  %46 = fadd double %42, %45, !dbg !59
  %47 = or disjoint i64 %29, 4, !dbg !62
  %48 = getelementptr inbounds double, ptr %6, i64 %47, !dbg !58
  %49 = load double, ptr %48, align 8, !dbg !58, !tbaa !33
  %50 = fadd double %46, %49, !dbg !59
  %51 = or disjoint i64 %29, 5, !dbg !62
  %52 = getelementptr inbounds double, ptr %6, i64 %51, !dbg !58
  %53 = load double, ptr %52, align 8, !dbg !58, !tbaa !33
  %54 = fadd double %50, %53, !dbg !59
  %55 = or disjoint i64 %29, 6, !dbg !62
  %56 = getelementptr inbounds double, ptr %6, i64 %55, !dbg !58
  %57 = load double, ptr %56, align 8, !dbg !58, !tbaa !33
  %58 = fadd double %54, %57, !dbg !59
  %59 = or disjoint i64 %29, 7, !dbg !62
  %60 = getelementptr inbounds double, ptr %6, i64 %59, !dbg !58
  %61 = load double, ptr %60, align 8, !dbg !58, !tbaa !33
  %62 = fadd double %58, %61, !dbg !59
  %63 = add nuw i64 %29, 8, !dbg !62
  %64 = add i64 %31, 8, !dbg !57
  %65 = icmp eq i64 %64, %10, !dbg !57
  br i1 %65, label %11, label %28, !dbg !57, !llvm.loop !66
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_ZNK11AccumulatorId11HeapStorage7NoCheck9SumReduceE4sizeEv(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #2 comdat align 2 !dbg !68 {
  %2 = getelementptr inbounds %class.Accumulator, ptr %0, i64 0, i32 1, !dbg !69
  %3 = load i64, ptr %2, align 8, !dbg !69, !tbaa !12
  ret i64 %3, !dbg !70
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_ZN11AccumulatorIf13InlineStorage8Saturate9MaxReduceE4pushEf(ptr noundef nonnull align 8 dereferenceable(272) %0, float noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !71 {
  %3 = getelementptr inbounds %class.Accumulator.0, ptr %0, i64 0, i32 1, !dbg !72
  %4 = load i64, ptr %3, align 8, !dbg !72, !tbaa !73
  %5 = getelementptr inbounds %struct.InlineStorage, ptr %0, i64 0, i32 1, !dbg !76
  %6 = load i64, ptr %5, align 8, !dbg !76, !tbaa !77
  %7 = icmp ult i64 %4, %6, !dbg !78
  br i1 %7, label %8, label %11, !dbg !81

8:                                                ; preds = %2
  %9 = add nuw i64 %4, 1, !dbg !82
  store i64 %9, ptr %3, align 8, !dbg !82, !tbaa !73
  %10 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %4, !dbg !83
  store float %1, ptr %10, align 4, !dbg !84, !tbaa !85
  br label %11, !dbg !83

11:                                               ; preds = %8, %2
  ret void, !dbg !87
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef float @_ZNK11AccumulatorIf13InlineStorage8Saturate9MaxReduceE6reduceEv(ptr noundef nonnull align 8 dereferenceable(272) %0) local_unnamed_addr #0 comdat align 2 !dbg !88 {
  %2 = getelementptr inbounds %class.Accumulator.0, ptr %0, i64 0, i32 1
  %3 = load i64, ptr %2, align 8, !tbaa !73
  %4 = icmp eq i64 %3, 0, !dbg !89
  br i1 %4, label %26, label %5, !dbg !90

5:                                                ; preds = %1
  %6 = and i64 %3, 7, !dbg !90
  %7 = icmp ult i64 %3, 8, !dbg !90
  br i1 %7, label %10, label %8, !dbg !90

8:                                                ; preds = %5
  %9 = and i64 %3, -8, !dbg !90
  br label %28, !dbg !90

10:                                               ; preds = %28, %5
  %11 = phi float [ undef, %5 ], [ %70, %28 ]
  %12 = phi i64 [ 0, %5 ], [ %71, %28 ]
  %13 = phi float [ 0xC6293E5940000000, %5 ], [ %70, %28 ]
  %14 = icmp eq i64 %6, 0, !dbg !90
  br i1 %14, label %26, label %15, !dbg !90

15:                                               ; preds = %10, %15
  %16 = phi i64 [ %23, %15 ], [ %12, %10 ]
  %17 = phi float [ %22, %15 ], [ %13, %10 ]
  %18 = phi i64 [ %24, %15 ], [ 0, %10 ]
  %19 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %16, !dbg !91
  %20 = load float, ptr %19, align 4, !dbg !91, !tbaa !85
  %21 = fcmp ogt float %17, %20, !dbg !92
  %22 = select i1 %21, float %17, float %20, !dbg !95
  %23 = add nuw i64 %16, 1, !dbg !96
  %24 = add i64 %18, 1, !dbg !90
  %25 = icmp eq i64 %24, %6, !dbg !90
  br i1 %25, label %26, label %15, !dbg !90, !llvm.loop !97

26:                                               ; preds = %10, %15, %1
  %27 = phi float [ 0xC6293E5940000000, %1 ], [ %11, %10 ], [ %22, %15 ], !dbg !98
  ret float %27, !dbg !99

28:                                               ; preds = %28, %8
  %29 = phi i64 [ 0, %8 ], [ %71, %28 ]
  %30 = phi float [ 0xC6293E5940000000, %8 ], [ %70, %28 ]
  %31 = phi i64 [ 0, %8 ], [ %72, %28 ]
  %32 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %29, !dbg !91
  %33 = load float, ptr %32, align 8, !dbg !91, !tbaa !85
  %34 = fcmp ogt float %30, %33, !dbg !92
  %35 = select i1 %34, float %30, float %33, !dbg !95
  %36 = or disjoint i64 %29, 1, !dbg !96
  %37 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %36, !dbg !91
  %38 = load float, ptr %37, align 4, !dbg !91, !tbaa !85
  %39 = fcmp ogt float %35, %38, !dbg !92
  %40 = select i1 %39, float %35, float %38, !dbg !95
  %41 = or disjoint i64 %29, 2, !dbg !96
  %42 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %41, !dbg !91
  %43 = load float, ptr %42, align 8, !dbg !91, !tbaa !85
  %44 = fcmp ogt float %40, %43, !dbg !92
  %45 = select i1 %44, float %40, float %43, !dbg !95
  %46 = or disjoint i64 %29, 3, !dbg !96
  %47 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %46, !dbg !91
  %48 = load float, ptr %47, align 4, !dbg !91, !tbaa !85
  %49 = fcmp ogt float %45, %48, !dbg !92
  %50 = select i1 %49, float %45, float %48, !dbg !95
  %51 = or disjoint i64 %29, 4, !dbg !96
  %52 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %51, !dbg !91
  %53 = load float, ptr %52, align 8, !dbg !91, !tbaa !85
  %54 = fcmp ogt float %50, %53, !dbg !92
  %55 = select i1 %54, float %50, float %53, !dbg !95
  %56 = or disjoint i64 %29, 5, !dbg !96
  %57 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %56, !dbg !91
  %58 = load float, ptr %57, align 4, !dbg !91, !tbaa !85
  %59 = fcmp ogt float %55, %58, !dbg !92
  %60 = select i1 %59, float %55, float %58, !dbg !95
  %61 = or disjoint i64 %29, 6, !dbg !96
  %62 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %61, !dbg !91
  %63 = load float, ptr %62, align 8, !dbg !91, !tbaa !85
  %64 = fcmp ogt float %60, %63, !dbg !92
  %65 = select i1 %64, float %60, float %63, !dbg !95
  %66 = or disjoint i64 %29, 7, !dbg !96
  %67 = getelementptr inbounds [64 x float], ptr %0, i64 0, i64 %66, !dbg !91
  %68 = load float, ptr %67, align 4, !dbg !91, !tbaa !85
  %69 = fcmp ogt float %65, %68, !dbg !92
  %70 = select i1 %69, float %65, float %68, !dbg !95
  %71 = add nuw i64 %29, 8, !dbg !96
  %72 = add i64 %31, 8, !dbg !90
  %73 = icmp eq i64 %72, %9, !dbg !90
  br i1 %73, label %10, label %28, !dbg !90, !llvm.loop !100
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_ZNK11AccumulatorIf13InlineStorage8Saturate9MaxReduceE4sizeEv(ptr noundef nonnull align 8 dereferenceable(272) %0) local_unnamed_addr #2 comdat align 2 !dbg !102 {
  %2 = getelementptr inbounds %class.Accumulator.0, ptr %0, i64 0, i32 1, !dbg !103
  %3 = load i64, ptr %2, align 8, !dbg !103, !tbaa !73
  ret i64 %3, !dbg !104
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local void @_ZN11AccumulatorIi11HeapStorage8Saturate9SumReduceE4pushEi(ptr noundef nonnull align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !105 {
  %3 = getelementptr inbounds %class.Accumulator.1, ptr %0, i64 0, i32 1, !dbg !106
  %4 = load i64, ptr %3, align 8, !dbg !106, !tbaa !107
  %5 = getelementptr inbounds %struct.HeapStorage.2, ptr %0, i64 0, i32 1, !dbg !110
  %6 = load i64, ptr %5, align 8, !dbg !110, !tbaa !111
  %7 = icmp eq i64 %4, %6, !dbg !112
  br i1 %7, label %8, label %95, !dbg !106

8:                                                ; preds = %2
  %9 = icmp eq i64 %4, 0, !dbg !113
  %10 = shl i64 %4, 1
  %11 = select i1 %9, i64 16, i64 %10, !dbg !113
  %12 = icmp ult i64 %4, %11, !dbg !114
  br i1 %12, label %13, label %103, !dbg !117

13:                                               ; preds = %8
  %14 = icmp ugt i64 %11, 4611686018427387903, !dbg !118
  %15 = shl i64 %11, 2, !dbg !118
  %16 = select i1 %14, i64 -1, i64 %15, !dbg !118
  %17 = tail call noalias noundef nonnull ptr @_Znam(i64 noundef %16) #7, !dbg !118
  %18 = load ptr, ptr %0, align 8, !dbg !119, !tbaa !120
  br i1 %9, label %54, label %19, !dbg !121

19:                                               ; preds = %13
  %20 = ptrtoint ptr %18 to i64, !dbg !121
  %21 = ptrtoint ptr %17 to i64, !dbg !119
  %22 = icmp ult i64 %4, 8, !dbg !121
  %23 = sub i64 %21, %20, !dbg !121
  %24 = icmp ult i64 %23, 128, !dbg !121
  %25 = select i1 %22, i1 true, i1 %24, !dbg !121
  br i1 %25, label %37, label %26, !dbg !121

26:                                               ; preds = %19
  %27 = and i64 %4, -8, !dbg !121
  br label %28, !dbg !121

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %33, %28 ], !dbg !122
  %30 = getelementptr inbounds i32, ptr %18, i64 %29, !dbg !123
  %31 = load <8 x i32>, ptr %30, align 4, !dbg !123, !tbaa !124
  %32 = getelementptr inbounds i32, ptr %17, i64 %29, !dbg !126
  store <8 x i32> %31, ptr %32, align 4, !dbg !127, !tbaa !124
  %33 = add nuw i64 %29, 8, !dbg !122
  %34 = icmp eq i64 %33, %27, !dbg !122
  br i1 %34, label %35, label %28, !dbg !122, !llvm.loop !128

35:                                               ; preds = %28
  %36 = icmp eq i64 %4, %27, !dbg !121
  br i1 %36, label %91, label %37, !dbg !121

37:                                               ; preds = %19, %35
  %38 = phi i64 [ 0, %19 ], [ %27, %35 ]
  %39 = and i64 %4, 7, !dbg !121
  %40 = icmp eq i64 %39, 0, !dbg !121
  br i1 %40, label %50, label %41, !dbg !121

41:                                               ; preds = %37, %41
  %42 = phi i64 [ %47, %41 ], [ %38, %37 ]
  %43 = phi i64 [ %48, %41 ], [ 0, %37 ]
  %44 = getelementptr inbounds i32, ptr %18, i64 %42, !dbg !123
  %45 = load i32, ptr %44, align 4, !dbg !123, !tbaa !124
  %46 = getelementptr inbounds i32, ptr %17, i64 %42, !dbg !126
  store i32 %45, ptr %46, align 4, !dbg !127, !tbaa !124
  %47 = add nuw i64 %42, 1, !dbg !122
  %48 = add i64 %43, 1, !dbg !121
  %49 = icmp eq i64 %48, %39, !dbg !121
  br i1 %49, label %50, label %41, !dbg !121, !llvm.loop !130

50:                                               ; preds = %41, %37
  %51 = phi i64 [ %38, %37 ], [ %47, %41 ]
  %52 = sub i64 %38, %4, !dbg !121
  %53 = icmp ugt i64 %52, -8, !dbg !121
  br i1 %53, label %91, label %56, !dbg !121

54:                                               ; preds = %13
  %55 = icmp eq ptr %18, null, !dbg !131
  br i1 %55, label %93, label %91, !dbg !131

56:                                               ; preds = %50, %56
  %57 = phi i64 [ %89, %56 ], [ %51, %50 ]
  %58 = getelementptr inbounds i32, ptr %18, i64 %57, !dbg !123
  %59 = load i32, ptr %58, align 4, !dbg !123, !tbaa !124
  %60 = getelementptr inbounds i32, ptr %17, i64 %57, !dbg !126
  store i32 %59, ptr %60, align 4, !dbg !127, !tbaa !124
  %61 = add nuw i64 %57, 1, !dbg !122
  %62 = getelementptr inbounds i32, ptr %18, i64 %61, !dbg !123
  %63 = load i32, ptr %62, align 4, !dbg !123, !tbaa !124
  %64 = getelementptr inbounds i32, ptr %17, i64 %61, !dbg !126
  store i32 %63, ptr %64, align 4, !dbg !127, !tbaa !124
  %65 = add nuw i64 %57, 2, !dbg !122
  %66 = getelementptr inbounds i32, ptr %18, i64 %65, !dbg !123
  %67 = load i32, ptr %66, align 4, !dbg !123, !tbaa !124
  %68 = getelementptr inbounds i32, ptr %17, i64 %65, !dbg !126
  store i32 %67, ptr %68, align 4, !dbg !127, !tbaa !124
  %69 = add nuw i64 %57, 3, !dbg !122
  %70 = getelementptr inbounds i32, ptr %18, i64 %69, !dbg !123
  %71 = load i32, ptr %70, align 4, !dbg !123, !tbaa !124
  %72 = getelementptr inbounds i32, ptr %17, i64 %69, !dbg !126
  store i32 %71, ptr %72, align 4, !dbg !127, !tbaa !124
  %73 = add nuw i64 %57, 4, !dbg !122
  %74 = getelementptr inbounds i32, ptr %18, i64 %73, !dbg !123
  %75 = load i32, ptr %74, align 4, !dbg !123, !tbaa !124
  %76 = getelementptr inbounds i32, ptr %17, i64 %73, !dbg !126
  store i32 %75, ptr %76, align 4, !dbg !127, !tbaa !124
  %77 = add nuw i64 %57, 5, !dbg !122
  %78 = getelementptr inbounds i32, ptr %18, i64 %77, !dbg !123
  %79 = load i32, ptr %78, align 4, !dbg !123, !tbaa !124
  %80 = getelementptr inbounds i32, ptr %17, i64 %77, !dbg !126
  store i32 %79, ptr %80, align 4, !dbg !127, !tbaa !124
  %81 = add nuw i64 %57, 6, !dbg !122
  %82 = getelementptr inbounds i32, ptr %18, i64 %81, !dbg !123
  %83 = load i32, ptr %82, align 4, !dbg !123, !tbaa !124
  %84 = getelementptr inbounds i32, ptr %17, i64 %81, !dbg !126
  store i32 %83, ptr %84, align 4, !dbg !127, !tbaa !124
  %85 = add nuw i64 %57, 7, !dbg !122
  %86 = getelementptr inbounds i32, ptr %18, i64 %85, !dbg !123
  %87 = load i32, ptr %86, align 4, !dbg !123, !tbaa !124
  %88 = getelementptr inbounds i32, ptr %17, i64 %85, !dbg !126
  store i32 %87, ptr %88, align 4, !dbg !127, !tbaa !124
  %89 = add nuw i64 %57, 8, !dbg !122
  %90 = icmp eq i64 %89, %4, !dbg !132
  br i1 %90, label %91, label %56, !dbg !121, !llvm.loop !133

91:                                               ; preds = %50, %56, %35, %54
  tail call void @_ZdaPv(ptr noundef nonnull %18) #8, !dbg !131
  %92 = load i64, ptr %3, align 8, !dbg !134, !tbaa !107
  br label %93, !dbg !131

93:                                               ; preds = %91, %54
  %94 = phi i64 [ %92, %91 ], [ 0, %54 ], !dbg !134
  store ptr %17, ptr %0, align 8, !dbg !135, !tbaa !120
  store i64 %11, ptr %5, align 8, !dbg !136, !tbaa !111
  br label %95, !dbg !137

95:                                               ; preds = %93, %2
  %96 = phi i64 [ %11, %93 ], [ %6, %2 ], !dbg !138
  %97 = phi i64 [ %94, %93 ], [ %4, %2 ], !dbg !134
  %98 = icmp ult i64 %97, %96, !dbg !139
  br i1 %98, label %99, label %103, !dbg !141

99:                                               ; preds = %95
  %100 = load ptr, ptr %0, align 8, !dbg !142, !tbaa !120
  %101 = add nuw i64 %97, 1, !dbg !143
  store i64 %101, ptr %3, align 8, !dbg !143, !tbaa !107
  %102 = getelementptr inbounds i32, ptr %100, i64 %97, !dbg !144
  store i32 %1, ptr %102, align 4, !dbg !145, !tbaa !124
  br label %103, !dbg !144

103:                                              ; preds = %8, %99, %95
  ret void, !dbg !146
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef i32 @_ZNK11AccumulatorIi11HeapStorage8Saturate9SumReduceE6reduceEv(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #0 comdat align 2 !dbg !147 {
  %2 = getelementptr inbounds %class.Accumulator.1, ptr %0, i64 0, i32 1
  %3 = load i64, ptr %2, align 8, !tbaa !107
  %4 = icmp eq i64 %3, 0, !dbg !148
  br i1 %4, label %24, label %5, !dbg !149

5:                                                ; preds = %1
  %6 = load ptr, ptr %0, align 8, !tbaa !120
  %7 = icmp ult i64 %3, 8, !dbg !149
  br i1 %7, label %21, label %8, !dbg !149

8:                                                ; preds = %5
  %9 = and i64 %3, -8, !dbg !149
  br label %10, !dbg !149

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !150
  %12 = phi <8 x i32> [ zeroinitializer, %8 ], [ %15, %10 ]
  %13 = getelementptr inbounds i32, ptr %6, i64 %11, !dbg !151
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !151, !tbaa !124
  %15 = add <8 x i32> %14, %12, !dbg !152
  %16 = add nuw i64 %11, 8, !dbg !150
  %17 = icmp eq i64 %16, %9, !dbg !150
  br i1 %17, label %18, label %10, !dbg !150, !llvm.loop !155

18:                                               ; preds = %10
  %19 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %15), !dbg !149
  %20 = icmp eq i64 %3, %9, !dbg !149
  br i1 %20, label %24, label %21, !dbg !149

21:                                               ; preds = %5, %18
  %22 = phi i64 [ 0, %5 ], [ %9, %18 ]
  %23 = phi i32 [ 0, %5 ], [ %19, %18 ]
  br label %26, !dbg !149

24:                                               ; preds = %26, %18, %1
  %25 = phi i32 [ 0, %1 ], [ %19, %18 ], [ %31, %26 ], !dbg !157
  ret i32 %25, !dbg !158

26:                                               ; preds = %21, %26
  %27 = phi i64 [ %32, %26 ], [ %22, %21 ]
  %28 = phi i32 [ %31, %26 ], [ %23, %21 ]
  %29 = getelementptr inbounds i32, ptr %6, i64 %27, !dbg !151
  %30 = load i32, ptr %29, align 4, !dbg !151, !tbaa !124
  %31 = add nsw i32 %30, %28, !dbg !152
  %32 = add nuw i64 %27, 1, !dbg !150
  %33 = icmp eq i64 %32, %3, !dbg !148
  br i1 %33, label %24, label %26, !dbg !149, !llvm.loop !159
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_ZNK11AccumulatorIi11HeapStorage8Saturate9SumReduceE4sizeEv(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #2 comdat align 2 !dbg !160 {
  %2 = getelementptr inbounds %class.Accumulator.1, ptr %0, i64 0, i32 1, !dbg !161
  %3 = load i64, ptr %2, align 8, !dbg !161, !tbaa !107
  ret i64 %3, !dbg !162
}

; Function Attrs: mustprogress uwtable
define dso_local noundef double @_Z7t05_sumPKdm(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !163 {
  %3 = icmp eq i64 %1, 0, !dbg !164
  br i1 %3, label %165, label %42, !dbg !165

4:                                                ; preds = %4, %143
  %5 = phi i64 [ 0, %143 ], [ %39, %4 ]
  %6 = phi double [ 0.000000e+00, %143 ], [ %38, %4 ]
  %7 = phi i64 [ 0, %143 ], [ %40, %4 ]
  %8 = getelementptr inbounds double, ptr %135, i64 %5, !dbg !166
  %9 = load double, ptr %8, align 8, !dbg !166, !tbaa !33
  %10 = fadd double %6, %9, !dbg !168
  %11 = or disjoint i64 %5, 1, !dbg !170
  %12 = getelementptr inbounds double, ptr %135, i64 %11, !dbg !166
  %13 = load double, ptr %12, align 8, !dbg !166, !tbaa !33
  %14 = fadd double %10, %13, !dbg !168
  %15 = or disjoint i64 %5, 2, !dbg !170
  %16 = getelementptr inbounds double, ptr %135, i64 %15, !dbg !166
  %17 = load double, ptr %16, align 8, !dbg !166, !tbaa !33
  %18 = fadd double %14, %17, !dbg !168
  %19 = or disjoint i64 %5, 3, !dbg !170
  %20 = getelementptr inbounds double, ptr %135, i64 %19, !dbg !166
  %21 = load double, ptr %20, align 8, !dbg !166, !tbaa !33
  %22 = fadd double %18, %21, !dbg !168
  %23 = or disjoint i64 %5, 4, !dbg !170
  %24 = getelementptr inbounds double, ptr %135, i64 %23, !dbg !166
  %25 = load double, ptr %24, align 8, !dbg !166, !tbaa !33
  %26 = fadd double %22, %25, !dbg !168
  %27 = or disjoint i64 %5, 5, !dbg !170
  %28 = getelementptr inbounds double, ptr %135, i64 %27, !dbg !166
  %29 = load double, ptr %28, align 8, !dbg !166, !tbaa !33
  %30 = fadd double %26, %29, !dbg !168
  %31 = or disjoint i64 %5, 6, !dbg !170
  %32 = getelementptr inbounds double, ptr %135, i64 %31, !dbg !166
  %33 = load double, ptr %32, align 8, !dbg !166, !tbaa !33
  %34 = fadd double %30, %33, !dbg !168
  %35 = or disjoint i64 %5, 7, !dbg !170
  %36 = getelementptr inbounds double, ptr %135, i64 %35, !dbg !166
  %37 = load double, ptr %36, align 8, !dbg !166, !tbaa !33
  %38 = fadd double %34, %37, !dbg !168
  %39 = add nuw i64 %5, 8, !dbg !170
  %40 = add i64 %7, 8, !dbg !171
  %41 = icmp eq i64 %40, %144, !dbg !171
  br i1 %41, label %148, label %4, !dbg !171, !llvm.loop !172

42:                                               ; preds = %2, %134
  %43 = phi i64 [ %137, %134 ], [ 0, %2 ]
  %44 = phi i64 [ %136, %134 ], [ 0, %2 ]
  %45 = phi ptr [ %135, %134 ], [ null, %2 ]
  %46 = ptrtoint ptr %45 to i64, !dbg !174
  %47 = getelementptr inbounds double, ptr %0, i64 %43, !dbg !174
  %48 = load double, ptr %47, align 8, !dbg !174, !tbaa !33
  %49 = icmp eq i64 %43, %44, !dbg !175
  br i1 %49, label %50, label %134, !dbg !177

50:                                               ; preds = %42
  %51 = icmp eq i64 %43, 0, !dbg !178
  %52 = shl i64 %43, 1
  %53 = select i1 %51, i64 16, i64 %52, !dbg !178
  %54 = icmp ult i64 %43, %53, !dbg !179
  br i1 %54, label %55, label %134, !dbg !181

55:                                               ; preds = %50
  %56 = icmp ugt i64 %53, 2305843009213693951, !dbg !182
  %57 = shl i64 %53, 3, !dbg !182
  %58 = select i1 %56, i64 -1, i64 %57, !dbg !182
  %59 = invoke noalias noundef nonnull ptr @_Znam(i64 noundef %58) #7
          to label %60 unwind label %145, !dbg !182

60:                                               ; preds = %55
  br i1 %51, label %96, label %61, !dbg !183

61:                                               ; preds = %60
  %62 = ptrtoint ptr %59 to i64, !dbg !183
  %63 = icmp ult i64 %43, 4, !dbg !183
  %64 = sub i64 %62, %46, !dbg !183
  %65 = icmp ult i64 %64, 128, !dbg !183
  %66 = or i1 %63, %65, !dbg !183
  br i1 %66, label %78, label %67, !dbg !183

67:                                               ; preds = %61
  %68 = and i64 %43, -4, !dbg !183
  br label %69, !dbg !183

69:                                               ; preds = %69, %67
  %70 = phi i64 [ 0, %67 ], [ %74, %69 ], !dbg !184
  %71 = getelementptr inbounds double, ptr %45, i64 %70, !dbg !185
  %72 = load <4 x double>, ptr %71, align 8, !dbg !185, !tbaa !33
  %73 = getelementptr inbounds double, ptr %59, i64 %70, !dbg !186
  store <4 x double> %72, ptr %73, align 8, !dbg !187, !tbaa !33
  %74 = add nuw i64 %70, 4, !dbg !184
  %75 = icmp eq i64 %74, %68, !dbg !184
  br i1 %75, label %76, label %69, !dbg !184, !llvm.loop !188

76:                                               ; preds = %69
  %77 = icmp eq i64 %43, %68, !dbg !183
  br i1 %77, label %133, label %78, !dbg !183

78:                                               ; preds = %61, %76
  %79 = phi i64 [ 0, %61 ], [ %68, %76 ]
  %80 = sub i64 %43, %79, !dbg !183
  %81 = and i64 %80, 7, !dbg !183
  %82 = icmp eq i64 %81, 0, !dbg !183
  br i1 %82, label %92, label %83, !dbg !183

83:                                               ; preds = %78, %83
  %84 = phi i64 [ %89, %83 ], [ %79, %78 ]
  %85 = phi i64 [ %90, %83 ], [ 0, %78 ]
  %86 = getelementptr inbounds double, ptr %45, i64 %84, !dbg !185
  %87 = load double, ptr %86, align 8, !dbg !185, !tbaa !33
  %88 = getelementptr inbounds double, ptr %59, i64 %84, !dbg !186
  store double %87, ptr %88, align 8, !dbg !187, !tbaa !33
  %89 = add nuw i64 %84, 1, !dbg !184
  %90 = add i64 %85, 1, !dbg !183
  %91 = icmp eq i64 %90, %81, !dbg !183
  br i1 %91, label %92, label %83, !dbg !183, !llvm.loop !190

92:                                               ; preds = %83, %78
  %93 = phi i64 [ %79, %78 ], [ %89, %83 ]
  %94 = sub i64 %79, %43, !dbg !183
  %95 = icmp ugt i64 %94, -8, !dbg !183
  br i1 %95, label %133, label %98, !dbg !183

96:                                               ; preds = %60
  %97 = icmp eq ptr %45, null, !dbg !191
  br i1 %97, label %134, label %133, !dbg !191

98:                                               ; preds = %92, %98
  %99 = phi i64 [ %131, %98 ], [ %93, %92 ]
  %100 = getelementptr inbounds double, ptr %45, i64 %99, !dbg !185
  %101 = load double, ptr %100, align 8, !dbg !185, !tbaa !33
  %102 = getelementptr inbounds double, ptr %59, i64 %99, !dbg !186
  store double %101, ptr %102, align 8, !dbg !187, !tbaa !33
  %103 = add nuw i64 %99, 1, !dbg !184
  %104 = getelementptr inbounds double, ptr %45, i64 %103, !dbg !185
  %105 = load double, ptr %104, align 8, !dbg !185, !tbaa !33
  %106 = getelementptr inbounds double, ptr %59, i64 %103, !dbg !186
  store double %105, ptr %106, align 8, !dbg !187, !tbaa !33
  %107 = add nuw i64 %99, 2, !dbg !184
  %108 = getelementptr inbounds double, ptr %45, i64 %107, !dbg !185
  %109 = load double, ptr %108, align 8, !dbg !185, !tbaa !33
  %110 = getelementptr inbounds double, ptr %59, i64 %107, !dbg !186
  store double %109, ptr %110, align 8, !dbg !187, !tbaa !33
  %111 = add nuw i64 %99, 3, !dbg !184
  %112 = getelementptr inbounds double, ptr %45, i64 %111, !dbg !185
  %113 = load double, ptr %112, align 8, !dbg !185, !tbaa !33
  %114 = getelementptr inbounds double, ptr %59, i64 %111, !dbg !186
  store double %113, ptr %114, align 8, !dbg !187, !tbaa !33
  %115 = add nuw i64 %99, 4, !dbg !184
  %116 = getelementptr inbounds double, ptr %45, i64 %115, !dbg !185
  %117 = load double, ptr %116, align 8, !dbg !185, !tbaa !33
  %118 = getelementptr inbounds double, ptr %59, i64 %115, !dbg !186
  store double %117, ptr %118, align 8, !dbg !187, !tbaa !33
  %119 = add nuw i64 %99, 5, !dbg !184
  %120 = getelementptr inbounds double, ptr %45, i64 %119, !dbg !185
  %121 = load double, ptr %120, align 8, !dbg !185, !tbaa !33
  %122 = getelementptr inbounds double, ptr %59, i64 %119, !dbg !186
  store double %121, ptr %122, align 8, !dbg !187, !tbaa !33
  %123 = add nuw i64 %99, 6, !dbg !184
  %124 = getelementptr inbounds double, ptr %45, i64 %123, !dbg !185
  %125 = load double, ptr %124, align 8, !dbg !185, !tbaa !33
  %126 = getelementptr inbounds double, ptr %59, i64 %123, !dbg !186
  store double %125, ptr %126, align 8, !dbg !187, !tbaa !33
  %127 = add nuw i64 %99, 7, !dbg !184
  %128 = getelementptr inbounds double, ptr %45, i64 %127, !dbg !185
  %129 = load double, ptr %128, align 8, !dbg !185, !tbaa !33
  %130 = getelementptr inbounds double, ptr %59, i64 %127, !dbg !186
  store double %129, ptr %130, align 8, !dbg !187, !tbaa !33
  %131 = add nuw i64 %99, 8, !dbg !184
  %132 = icmp eq i64 %131, %43, !dbg !192
  br i1 %132, label %133, label %98, !dbg !183, !llvm.loop !193

133:                                              ; preds = %92, %98, %76, %96
  tail call void @_ZdaPv(ptr noundef nonnull %45) #8, !dbg !191
  br label %134, !dbg !191

134:                                              ; preds = %50, %42, %133, %96
  %135 = phi ptr [ %45, %50 ], [ %45, %42 ], [ %59, %133 ], [ %59, %96 ], !dbg !194
  %136 = phi i64 [ %43, %50 ], [ %44, %42 ], [ %53, %133 ], [ 16, %96 ], !dbg !194
  %137 = add nuw i64 %43, 1, !dbg !195
  %138 = getelementptr inbounds double, ptr %135, i64 %43, !dbg !196
  store double %48, ptr %138, align 8, !dbg !197, !tbaa !33
  %139 = icmp eq i64 %137, %1, !dbg !164
  br i1 %139, label %140, label %42, !dbg !165, !llvm.loop !198

140:                                              ; preds = %134
  %141 = and i64 %1, 7, !dbg !171
  %142 = icmp ult i64 %1, 8, !dbg !171
  br i1 %142, label %148, label %143, !dbg !171

143:                                              ; preds = %140
  %144 = and i64 %1, -8, !dbg !171
  br label %4, !dbg !171

145:                                              ; preds = %55
  %146 = landingpad { ptr, i32 }
          cleanup, !dbg !200
  %147 = icmp eq ptr %45, null, !dbg !201
  br i1 %147, label %168, label %167, !dbg !201

148:                                              ; preds = %4, %140
  %149 = phi double [ undef, %140 ], [ %38, %4 ]
  %150 = phi i64 [ 0, %140 ], [ %39, %4 ]
  %151 = phi double [ 0.000000e+00, %140 ], [ %38, %4 ]
  %152 = icmp eq i64 %141, 0, !dbg !171
  br i1 %152, label %163, label %153, !dbg !171

153:                                              ; preds = %148, %153
  %154 = phi i64 [ %160, %153 ], [ %150, %148 ]
  %155 = phi double [ %159, %153 ], [ %151, %148 ]
  %156 = phi i64 [ %161, %153 ], [ 0, %148 ]
  %157 = getelementptr inbounds double, ptr %135, i64 %154, !dbg !166
  %158 = load double, ptr %157, align 8, !dbg !166, !tbaa !33
  %159 = fadd double %155, %158, !dbg !168
  %160 = add nuw i64 %154, 1, !dbg !170
  %161 = add i64 %156, 1, !dbg !171
  %162 = icmp eq i64 %161, %141, !dbg !171
  br i1 %162, label %163, label %153, !dbg !171, !llvm.loop !204

163:                                              ; preds = %153, %148
  %164 = phi double [ %149, %148 ], [ %159, %153 ], !dbg !168
  tail call void @_ZdaPv(ptr noundef nonnull %135) #8, !dbg !205
  br label %165, !dbg !205

165:                                              ; preds = %2, %163
  %166 = phi double [ %164, %163 ], [ 0.000000e+00, %2 ]
  ret double %166, !dbg !200

167:                                              ; preds = %145
  tail call void @_ZdaPv(ptr noundef nonnull %45) #8, !dbg !201
  br label %168, !dbg !201

168:                                              ; preds = %145, %167
  resume { ptr, i32 } %146, !dbg !200
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z14t05_max_inlinePKfm(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #3 !dbg !207 {
  %3 = alloca %class.Accumulator.0, align 8
  call void @llvm.lifetime.start.p0(i64 272, ptr nonnull %3) #9, !dbg !208
  %4 = icmp eq i64 %1, 0, !dbg !209
  br i1 %4, label %72, label %5, !dbg !210

5:                                                ; preds = %2
  %6 = and i64 %1, 3, !dbg !210
  %7 = icmp ult i64 %1, 4, !dbg !210
  br i1 %7, label %116, label %8, !dbg !210

8:                                                ; preds = %5
  %9 = and i64 %1, -4, !dbg !210
  br label %74, !dbg !210

10:                                               ; preds = %10, %141
  %11 = phi i64 [ 0, %141 ], [ %53, %10 ]
  %12 = phi float [ 0xC6293E5940000000, %141 ], [ %52, %10 ]
  %13 = phi i64 [ 0, %141 ], [ %54, %10 ]
  %14 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %11, !dbg !211
  %15 = load float, ptr %14, align 8, !dbg !211, !tbaa !85
  %16 = fcmp ogt float %12, %15, !dbg !213
  %17 = select i1 %16, float %12, float %15, !dbg !215
  %18 = or disjoint i64 %11, 1, !dbg !216
  %19 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %18, !dbg !211
  %20 = load float, ptr %19, align 4, !dbg !211, !tbaa !85
  %21 = fcmp ogt float %17, %20, !dbg !213
  %22 = select i1 %21, float %17, float %20, !dbg !215
  %23 = or disjoint i64 %11, 2, !dbg !216
  %24 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %23, !dbg !211
  %25 = load float, ptr %24, align 8, !dbg !211, !tbaa !85
  %26 = fcmp ogt float %22, %25, !dbg !213
  %27 = select i1 %26, float %22, float %25, !dbg !215
  %28 = or disjoint i64 %11, 3, !dbg !216
  %29 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %28, !dbg !211
  %30 = load float, ptr %29, align 4, !dbg !211, !tbaa !85
  %31 = fcmp ogt float %27, %30, !dbg !213
  %32 = select i1 %31, float %27, float %30, !dbg !215
  %33 = or disjoint i64 %11, 4, !dbg !216
  %34 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %33, !dbg !211
  %35 = load float, ptr %34, align 8, !dbg !211, !tbaa !85
  %36 = fcmp ogt float %32, %35, !dbg !213
  %37 = select i1 %36, float %32, float %35, !dbg !215
  %38 = or disjoint i64 %11, 5, !dbg !216
  %39 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %38, !dbg !211
  %40 = load float, ptr %39, align 4, !dbg !211, !tbaa !85
  %41 = fcmp ogt float %37, %40, !dbg !213
  %42 = select i1 %41, float %37, float %40, !dbg !215
  %43 = or disjoint i64 %11, 6, !dbg !216
  %44 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %43, !dbg !211
  %45 = load float, ptr %44, align 8, !dbg !211, !tbaa !85
  %46 = fcmp ogt float %42, %45, !dbg !213
  %47 = select i1 %46, float %42, float %45, !dbg !215
  %48 = or disjoint i64 %11, 7, !dbg !216
  %49 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %48, !dbg !211
  %50 = load float, ptr %49, align 4, !dbg !211, !tbaa !85
  %51 = fcmp ogt float %47, %50, !dbg !213
  %52 = select i1 %51, float %47, float %50, !dbg !215
  %53 = add nuw i64 %11, 8, !dbg !216
  %54 = add i64 %13, 8, !dbg !217
  %55 = icmp eq i64 %54, %142, !dbg !217
  br i1 %55, label %56, label %10, !dbg !217, !llvm.loop !218

56:                                               ; preds = %10, %136
  %57 = phi float [ undef, %136 ], [ %52, %10 ]
  %58 = phi i64 [ 0, %136 ], [ %53, %10 ]
  %59 = phi float [ 0xC6293E5940000000, %136 ], [ %52, %10 ]
  %60 = icmp eq i64 %139, 0, !dbg !217
  br i1 %60, label %72, label %61, !dbg !217

61:                                               ; preds = %56, %61
  %62 = phi i64 [ %69, %61 ], [ %58, %56 ]
  %63 = phi float [ %68, %61 ], [ %59, %56 ]
  %64 = phi i64 [ %70, %61 ], [ 0, %56 ]
  %65 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %62, !dbg !211
  %66 = load float, ptr %65, align 4, !dbg !211, !tbaa !85
  %67 = fcmp ogt float %63, %66, !dbg !213
  %68 = select i1 %67, float %63, float %66, !dbg !215
  %69 = add nuw i64 %62, 1, !dbg !216
  %70 = add i64 %64, 1, !dbg !217
  %71 = icmp eq i64 %70, %139, !dbg !217
  br i1 %71, label %72, label %61, !dbg !217, !llvm.loop !220

72:                                               ; preds = %56, %61, %2
  %73 = phi float [ 0xC6293E5940000000, %2 ], [ %57, %56 ], [ %68, %61 ], !dbg !221
  call void @llvm.lifetime.end.p0(i64 272, ptr nonnull %3) #9, !dbg !222
  ret float %73, !dbg !223

74:                                               ; preds = %111, %8
  %75 = phi i64 [ 0, %8 ], [ %113, %111 ]
  %76 = phi i64 [ 0, %8 ], [ %112, %111 ]
  %77 = phi i64 [ 0, %8 ], [ %114, %111 ]
  %78 = icmp ult i64 %76, 64, !dbg !224
  br i1 %78, label %79, label %84, !dbg !227

79:                                               ; preds = %74
  %80 = getelementptr inbounds float, ptr %0, i64 %75, !dbg !228
  %81 = load float, ptr %80, align 4, !dbg !228, !tbaa !85
  %82 = add nuw nsw i64 %76, 1, !dbg !229
  %83 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %76, !dbg !230
  store float %81, ptr %83, align 4, !dbg !231, !tbaa !85
  br label %84, !dbg !230

84:                                               ; preds = %74, %79
  %85 = phi i64 [ %76, %74 ], [ %82, %79 ]
  %86 = icmp ult i64 %85, 64, !dbg !224
  br i1 %86, label %87, label %93, !dbg !227

87:                                               ; preds = %84
  %88 = or disjoint i64 %75, 1, !dbg !232
  %89 = getelementptr inbounds float, ptr %0, i64 %88, !dbg !228
  %90 = load float, ptr %89, align 4, !dbg !228, !tbaa !85
  %91 = add nuw nsw i64 %85, 1, !dbg !229
  %92 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %85, !dbg !230
  store float %90, ptr %92, align 4, !dbg !231, !tbaa !85
  br label %93, !dbg !230

93:                                               ; preds = %87, %84
  %94 = phi i64 [ %85, %84 ], [ %91, %87 ]
  %95 = icmp ult i64 %94, 64, !dbg !224
  br i1 %95, label %96, label %102, !dbg !227

96:                                               ; preds = %93
  %97 = or disjoint i64 %75, 2, !dbg !232
  %98 = getelementptr inbounds float, ptr %0, i64 %97, !dbg !228
  %99 = load float, ptr %98, align 4, !dbg !228, !tbaa !85
  %100 = add nuw nsw i64 %94, 1, !dbg !229
  %101 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %94, !dbg !230
  store float %99, ptr %101, align 4, !dbg !231, !tbaa !85
  br label %102, !dbg !230

102:                                              ; preds = %96, %93
  %103 = phi i64 [ %94, %93 ], [ %100, %96 ]
  %104 = icmp ult i64 %103, 64, !dbg !224
  br i1 %104, label %105, label %111, !dbg !227

105:                                              ; preds = %102
  %106 = or disjoint i64 %75, 3, !dbg !232
  %107 = getelementptr inbounds float, ptr %0, i64 %106, !dbg !228
  %108 = load float, ptr %107, align 4, !dbg !228, !tbaa !85
  %109 = add nuw nsw i64 %103, 1, !dbg !229
  %110 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %103, !dbg !230
  store float %108, ptr %110, align 4, !dbg !231, !tbaa !85
  br label %111, !dbg !230

111:                                              ; preds = %105, %102
  %112 = phi i64 [ %103, %102 ], [ %109, %105 ]
  %113 = add nuw i64 %75, 4, !dbg !232
  %114 = add i64 %77, 4, !dbg !210
  %115 = icmp eq i64 %114, %9, !dbg !210
  br i1 %115, label %116, label %74, !dbg !210, !llvm.loop !233

116:                                              ; preds = %111, %5
  %117 = phi i64 [ undef, %5 ], [ %112, %111 ]
  %118 = phi i64 [ 0, %5 ], [ %113, %111 ]
  %119 = phi i64 [ 0, %5 ], [ %112, %111 ]
  %120 = icmp eq i64 %6, 0, !dbg !227
  br i1 %120, label %136, label %121, !dbg !227

121:                                              ; preds = %116, %131
  %122 = phi i64 [ %133, %131 ], [ %118, %116 ]
  %123 = phi i64 [ %132, %131 ], [ %119, %116 ]
  %124 = phi i64 [ %134, %131 ], [ 0, %116 ]
  %125 = icmp ult i64 %123, 64, !dbg !224
  br i1 %125, label %126, label %131, !dbg !227

126:                                              ; preds = %121
  %127 = getelementptr inbounds float, ptr %0, i64 %122, !dbg !228
  %128 = load float, ptr %127, align 4, !dbg !228, !tbaa !85
  %129 = add nuw nsw i64 %123, 1, !dbg !229
  %130 = getelementptr inbounds [64 x float], ptr %3, i64 0, i64 %123, !dbg !230
  store float %128, ptr %130, align 4, !dbg !231, !tbaa !85
  br label %131, !dbg !230

131:                                              ; preds = %126, %121
  %132 = phi i64 [ %123, %121 ], [ %129, %126 ]
  %133 = add nuw i64 %122, 1, !dbg !232
  %134 = add i64 %124, 1, !dbg !210
  %135 = icmp eq i64 %134, %6, !dbg !210
  br i1 %135, label %136, label %121, !dbg !210, !llvm.loop !235

136:                                              ; preds = %131, %116
  %137 = phi i64 [ %117, %116 ], [ %132, %131 ]
  %138 = add i64 %137, -1, !dbg !217
  %139 = and i64 %137, 7, !dbg !217
  %140 = icmp ult i64 %138, 7, !dbg !217
  br i1 %140, label %56, label %141, !dbg !217

141:                                              ; preds = %136
  %142 = and i64 %137, -8, !dbg !217
  br label %10, !dbg !217
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdaPv(ptr noundef) local_unnamed_addr #4

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znam(i64 noundef) local_unnamed_addr #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #6

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { builtin allocsize(0) }
attributes #8 = { builtin nounwind }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t05_policy_ttp.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "push", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 41, column: 9, scope: !8)
!12 = !{!13, !18, i64 16}
!13 = !{!"_ZTS11AccumulatorId11HeapStorage7NoCheck9SumReduceE", !14, i64 0, !18, i64 16}
!14 = !{!"_ZTS11HeapStorageIdE", !15, i64 0, !18, i64 8}
!15 = !{!"any pointer", !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !{!"long", !16, i64 0}
!19 = !DILocation(line: 41, column: 21, scope: !8)
!20 = !{!14, !18, i64 8}
!21 = !DILocation(line: 41, column: 12, scope: !8)
!22 = !DILocation(line: 41, column: 40, scope: !8)
!23 = !DILocation(line: 11, column: 11, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "reserve", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = distinct !DILocation(line: 41, column: 32, scope: !8)
!26 = !DILocation(line: 11, column: 9, scope: !24, inlinedAt: !25)
!27 = !DILocation(line: 12, column: 13, scope: !24, inlinedAt: !25)
!28 = !DILocation(line: 14, column: 14, scope: !24, inlinedAt: !25)
!29 = !{!14, !15, i64 0}
!30 = !DILocation(line: 13, column: 5, scope: !24, inlinedAt: !25)
!31 = !DILocation(line: 13, column: 38, scope: !24, inlinedAt: !25)
!32 = !DILocation(line: 13, column: 51, scope: !24, inlinedAt: !25)
!33 = !{!34, !34, i64 0}
!34 = !{!"double", !16, i64 0}
!35 = !DILocation(line: 13, column: 43, scope: !24, inlinedAt: !25)
!36 = !DILocation(line: 13, column: 49, scope: !24, inlinedAt: !25)
!37 = distinct !{!37, !30, !38, !39, !40, !41}
!38 = !DILocation(line: 13, column: 56, scope: !24, inlinedAt: !25)
!39 = !{!"llvm.loop.mustprogress"}
!40 = !{!"llvm.loop.isvectorized", i32 1}
!41 = !{!"llvm.loop.unroll.runtime.disable"}
!42 = distinct !{!42, !43}
!43 = !{!"llvm.loop.unroll.disable"}
!44 = !DILocation(line: 14, column: 5, scope: !24, inlinedAt: !25)
!45 = !DILocation(line: 13, column: 31, scope: !24, inlinedAt: !25)
!46 = distinct !{!46, !30, !38, !39, !40}
!47 = !DILocation(line: 42, column: 47, scope: !8)
!48 = !DILocation(line: 15, column: 9, scope: !24, inlinedAt: !25)
!49 = !DILocation(line: 16, column: 9, scope: !24, inlinedAt: !25)
!50 = !DILocation(line: 17, column: 3, scope: !24, inlinedAt: !25)
!51 = !DILocation(line: 42, column: 41, scope: !8)
!52 = !DILocation(line: 42, column: 35, scope: !8)
!53 = !DILocation(line: 42, column: 51, scope: !8)
!54 = !DILocation(line: 43, column: 3, scope: !8)
!55 = distinct !DISubprogram(name: "reduce", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = !DILocation(line: 46, column: 31, scope: !55)
!57 = !DILocation(line: 46, column: 5, scope: !55)
!58 = !DILocation(line: 46, column: 69, scope: !55)
!59 = !DILocation(line: 33, column: 110, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "step", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = distinct !DILocation(line: 46, column: 48, scope: !55)
!62 = !DILocation(line: 46, column: 37, scope: !55)
!63 = distinct !{!63, !43}
!64 = !DILocation(line: 0, scope: !55)
!65 = !DILocation(line: 47, column: 5, scope: !55)
!66 = distinct !{!66, !57, !67, !39}
!67 = !DILocation(line: 46, column: 81, scope: !55)
!68 = distinct !DISubprogram(name: "size", scope: !1, file: !1, line: 49, type: !9, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DILocation(line: 49, column: 37, scope: !68)
!70 = !DILocation(line: 49, column: 30, scope: !68)
!71 = distinct !DISubprogram(name: "push", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = !DILocation(line: 41, column: 9, scope: !71)
!73 = !{!74, !18, i64 264}
!74 = !{!"_ZTS11AccumulatorIf13InlineStorage8Saturate9MaxReduceE", !75, i64 0, !18, i64 264}
!75 = !{!"_ZTS13InlineStorageIfE", !16, i64 0, !18, i64 256}
!76 = !DILocation(line: 41, column: 21, scope: !71)
!77 = !{!75, !18, i64 256}
!78 = !DILocation(line: 30, column: 77, scope: !79, inlinedAt: !80)
!79 = distinct !DISubprogram(name: "ok", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!80 = distinct !DILocation(line: 42, column: 9, scope: !71)
!81 = !DILocation(line: 42, column: 9, scope: !71)
!82 = !DILocation(line: 42, column: 47, scope: !71)
!83 = !DILocation(line: 42, column: 35, scope: !71)
!84 = !DILocation(line: 42, column: 51, scope: !71)
!85 = !{!86, !86, i64 0}
!86 = !{!"float", !16, i64 0}
!87 = !DILocation(line: 43, column: 3, scope: !71)
!88 = distinct !DISubprogram(name: "reduce", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = !DILocation(line: 46, column: 31, scope: !88)
!90 = !DILocation(line: 46, column: 5, scope: !88)
!91 = !DILocation(line: 46, column: 69, scope: !88)
!92 = !DILocation(line: 34, column: 114, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "step", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 46, column: 48, scope: !88)
!95 = !DILocation(line: 34, column: 112, scope: !93, inlinedAt: !94)
!96 = !DILocation(line: 46, column: 37, scope: !88)
!97 = distinct !{!97, !43}
!98 = !DILocation(line: 0, scope: !88)
!99 = !DILocation(line: 47, column: 5, scope: !88)
!100 = distinct !{!100, !90, !101, !39}
!101 = !DILocation(line: 46, column: 81, scope: !88)
!102 = distinct !DISubprogram(name: "size", scope: !1, file: !1, line: 49, type: !9, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!103 = !DILocation(line: 49, column: 37, scope: !102)
!104 = !DILocation(line: 49, column: 30, scope: !102)
!105 = distinct !DISubprogram(name: "push", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = !DILocation(line: 41, column: 9, scope: !105)
!107 = !{!108, !18, i64 16}
!108 = !{!"_ZTS11AccumulatorIi11HeapStorage8Saturate9SumReduceE", !109, i64 0, !18, i64 16}
!109 = !{!"_ZTS11HeapStorageIiE", !15, i64 0, !18, i64 8}
!110 = !DILocation(line: 41, column: 21, scope: !105)
!111 = !{!109, !18, i64 8}
!112 = !DILocation(line: 41, column: 12, scope: !105)
!113 = !DILocation(line: 41, column: 40, scope: !105)
!114 = !DILocation(line: 11, column: 11, scope: !115, inlinedAt: !116)
!115 = distinct !DISubprogram(name: "reserve", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!116 = distinct !DILocation(line: 41, column: 32, scope: !105)
!117 = !DILocation(line: 11, column: 9, scope: !115, inlinedAt: !116)
!118 = !DILocation(line: 12, column: 13, scope: !115, inlinedAt: !116)
!119 = !DILocation(line: 14, column: 14, scope: !115, inlinedAt: !116)
!120 = !{!109, !15, i64 0}
!121 = !DILocation(line: 13, column: 5, scope: !115, inlinedAt: !116)
!122 = !DILocation(line: 13, column: 38, scope: !115, inlinedAt: !116)
!123 = !DILocation(line: 13, column: 51, scope: !115, inlinedAt: !116)
!124 = !{!125, !125, i64 0}
!125 = !{!"int", !16, i64 0}
!126 = !DILocation(line: 13, column: 43, scope: !115, inlinedAt: !116)
!127 = !DILocation(line: 13, column: 49, scope: !115, inlinedAt: !116)
!128 = distinct !{!128, !121, !129, !39, !40, !41}
!129 = !DILocation(line: 13, column: 56, scope: !115, inlinedAt: !116)
!130 = distinct !{!130, !43}
!131 = !DILocation(line: 14, column: 5, scope: !115, inlinedAt: !116)
!132 = !DILocation(line: 13, column: 31, scope: !115, inlinedAt: !116)
!133 = distinct !{!133, !121, !129, !39, !40}
!134 = !DILocation(line: 42, column: 19, scope: !105)
!135 = !DILocation(line: 15, column: 9, scope: !115, inlinedAt: !116)
!136 = !DILocation(line: 16, column: 9, scope: !115, inlinedAt: !116)
!137 = !DILocation(line: 17, column: 3, scope: !115, inlinedAt: !116)
!138 = !DILocation(line: 42, column: 29, scope: !105)
!139 = !DILocation(line: 30, column: 77, scope: !79, inlinedAt: !140)
!140 = distinct !DILocation(line: 42, column: 9, scope: !105)
!141 = !DILocation(line: 42, column: 9, scope: !105)
!142 = !DILocation(line: 42, column: 41, scope: !105)
!143 = !DILocation(line: 42, column: 47, scope: !105)
!144 = !DILocation(line: 42, column: 35, scope: !105)
!145 = !DILocation(line: 42, column: 51, scope: !105)
!146 = !DILocation(line: 43, column: 3, scope: !105)
!147 = distinct !DISubprogram(name: "reduce", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!148 = !DILocation(line: 46, column: 31, scope: !147)
!149 = !DILocation(line: 46, column: 5, scope: !147)
!150 = !DILocation(line: 46, column: 37, scope: !147)
!151 = !DILocation(line: 46, column: 69, scope: !147)
!152 = !DILocation(line: 33, column: 110, scope: !153, inlinedAt: !154)
!153 = distinct !DISubprogram(name: "step", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!154 = distinct !DILocation(line: 46, column: 48, scope: !147)
!155 = distinct !{!155, !149, !156, !39, !40, !41}
!156 = !DILocation(line: 46, column: 81, scope: !147)
!157 = !DILocation(line: 0, scope: !147)
!158 = !DILocation(line: 47, column: 5, scope: !147)
!159 = distinct !{!159, !149, !156, !39, !41, !40}
!160 = distinct !DISubprogram(name: "size", scope: !1, file: !1, line: 49, type: !9, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!161 = !DILocation(line: 49, column: 37, scope: !160)
!162 = !DILocation(line: 49, column: 30, scope: !160)
!163 = distinct !DISubprogram(name: "t05_sum", scope: !1, file: !1, line: 56, type: !9, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!164 = !DILocation(line: 58, column: 29, scope: !163)
!165 = !DILocation(line: 58, column: 3, scope: !163)
!166 = !DILocation(line: 46, column: 69, scope: !55, inlinedAt: !167)
!167 = distinct !DILocation(line: 59, column: 14, scope: !163)
!168 = !DILocation(line: 33, column: 110, scope: !60, inlinedAt: !169)
!169 = distinct !DILocation(line: 46, column: 48, scope: !55, inlinedAt: !167)
!170 = !DILocation(line: 46, column: 37, scope: !55, inlinedAt: !167)
!171 = !DILocation(line: 46, column: 5, scope: !55, inlinedAt: !167)
!172 = distinct !{!172, !171, !173, !39}
!173 = !DILocation(line: 46, column: 81, scope: !55, inlinedAt: !167)
!174 = !DILocation(line: 58, column: 48, scope: !163)
!175 = !DILocation(line: 41, column: 12, scope: !8, inlinedAt: !176)
!176 = distinct !DILocation(line: 58, column: 43, scope: !163)
!177 = !DILocation(line: 41, column: 9, scope: !8, inlinedAt: !176)
!178 = !DILocation(line: 41, column: 40, scope: !8, inlinedAt: !176)
!179 = !DILocation(line: 11, column: 11, scope: !24, inlinedAt: !180)
!180 = distinct !DILocation(line: 41, column: 32, scope: !8, inlinedAt: !176)
!181 = !DILocation(line: 11, column: 9, scope: !24, inlinedAt: !180)
!182 = !DILocation(line: 12, column: 13, scope: !24, inlinedAt: !180)
!183 = !DILocation(line: 13, column: 5, scope: !24, inlinedAt: !180)
!184 = !DILocation(line: 13, column: 38, scope: !24, inlinedAt: !180)
!185 = !DILocation(line: 13, column: 51, scope: !24, inlinedAt: !180)
!186 = !DILocation(line: 13, column: 43, scope: !24, inlinedAt: !180)
!187 = !DILocation(line: 13, column: 49, scope: !24, inlinedAt: !180)
!188 = distinct !{!188, !183, !189, !39, !40, !41}
!189 = !DILocation(line: 13, column: 56, scope: !24, inlinedAt: !180)
!190 = distinct !{!190, !43}
!191 = !DILocation(line: 14, column: 5, scope: !24, inlinedAt: !180)
!192 = !DILocation(line: 13, column: 31, scope: !24, inlinedAt: !180)
!193 = distinct !{!193, !183, !189, !39, !40}
!194 = !DILocation(line: 0, scope: !163)
!195 = !DILocation(line: 58, column: 34, scope: !163)
!196 = !DILocation(line: 42, column: 35, scope: !8, inlinedAt: !176)
!197 = !DILocation(line: 42, column: 51, scope: !8, inlinedAt: !176)
!198 = distinct !{!198, !165, !199, !39}
!199 = !DILocation(line: 58, column: 52, scope: !163)
!200 = !DILocation(line: 60, column: 1, scope: !163)
!201 = !DILocation(line: 18, column: 20, scope: !202, inlinedAt: !203)
!202 = distinct !DISubprogram(name: "~HeapStorage", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!203 = distinct !DILocation(line: 60, column: 1, scope: !163)
!204 = distinct !{!204, !43}
!205 = !DILocation(line: 18, column: 20, scope: !202, inlinedAt: !206)
!206 = distinct !DILocation(line: 60, column: 1, scope: !163)
!207 = distinct !DISubprogram(name: "t05_max_inline", scope: !1, file: !1, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!208 = !DILocation(line: 63, column: 3, scope: !207)
!209 = !DILocation(line: 64, column: 29, scope: !207)
!210 = !DILocation(line: 64, column: 3, scope: !207)
!211 = !DILocation(line: 46, column: 69, scope: !88, inlinedAt: !212)
!212 = distinct !DILocation(line: 65, column: 14, scope: !207)
!213 = !DILocation(line: 34, column: 114, scope: !93, inlinedAt: !214)
!214 = distinct !DILocation(line: 46, column: 48, scope: !88, inlinedAt: !212)
!215 = !DILocation(line: 34, column: 112, scope: !93, inlinedAt: !214)
!216 = !DILocation(line: 46, column: 37, scope: !88, inlinedAt: !212)
!217 = !DILocation(line: 46, column: 5, scope: !88, inlinedAt: !212)
!218 = distinct !{!218, !217, !219, !39}
!219 = !DILocation(line: 46, column: 81, scope: !88, inlinedAt: !212)
!220 = distinct !{!220, !43}
!221 = !DILocation(line: 0, scope: !88, inlinedAt: !212)
!222 = !DILocation(line: 66, column: 1, scope: !207)
!223 = !DILocation(line: 65, column: 3, scope: !207)
!224 = !DILocation(line: 30, column: 77, scope: !79, inlinedAt: !225)
!225 = distinct !DILocation(line: 42, column: 9, scope: !71, inlinedAt: !226)
!226 = distinct !DILocation(line: 64, column: 43, scope: !207)
!227 = !DILocation(line: 42, column: 9, scope: !71, inlinedAt: !226)
!228 = !DILocation(line: 64, column: 48, scope: !207)
!229 = !DILocation(line: 42, column: 47, scope: !71, inlinedAt: !226)
!230 = !DILocation(line: 42, column: 35, scope: !71, inlinedAt: !226)
!231 = !DILocation(line: 42, column: 51, scope: !71, inlinedAt: !226)
!232 = !DILocation(line: 64, column: 34, scope: !207)
!233 = distinct !{!233, !210, !234, !39}
!234 = !DILocation(line: 64, column: 52, scope: !207)
!235 = distinct !{!235, !43}
