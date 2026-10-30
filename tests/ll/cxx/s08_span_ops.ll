; ModuleID = 's08_span_ops.cpp'
source_filename = "s08_span_ops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z8span_dotNSt3__14spanIKfLm18446744073709551615EEES2_(ptr nocapture readonly %0, i64 %1, ptr nocapture readonly %2, i64 %3) local_unnamed_addr #0 !dbg !8 {
  %5 = tail call i64 @llvm.umin.i64(i64 %1, i64 %3), !dbg !11
  %6 = icmp eq i64 %5, 0, !dbg !12
  br i1 %6, label %29, label %7, !dbg !13

7:                                                ; preds = %4
  %8 = and i64 %5, 7, !dbg !13
  %9 = icmp ult i64 %5, 8, !dbg !13
  br i1 %9, label %12, label %10, !dbg !13

10:                                               ; preds = %7
  %11 = and i64 %5, -8, !dbg !13
  br label %31, !dbg !13

12:                                               ; preds = %31, %7
  %13 = phi float [ undef, %7 ], [ %81, %31 ]
  %14 = phi i64 [ 0, %7 ], [ %82, %31 ]
  %15 = phi float [ 0.000000e+00, %7 ], [ %81, %31 ]
  %16 = icmp eq i64 %8, 0, !dbg !13
  br i1 %16, label %29, label %17, !dbg !13

17:                                               ; preds = %12, %17
  %18 = phi i64 [ %26, %17 ], [ %14, %12 ]
  %19 = phi float [ %25, %17 ], [ %15, %12 ]
  %20 = phi i64 [ %27, %17 ], [ 0, %12 ]
  %21 = getelementptr inbounds float, ptr %0, i64 %18, !dbg !14
  %22 = load float, ptr %21, align 4, !dbg !18, !tbaa !19
  %23 = getelementptr inbounds float, ptr %2, i64 %18, !dbg !23
  %24 = load float, ptr %23, align 4, !dbg !25, !tbaa !19
  %25 = tail call float @llvm.fmuladd.f32(float %22, float %24, float %19), !dbg !26
  %26 = add nuw i64 %18, 1, !dbg !27
  %27 = add i64 %20, 1, !dbg !13
  %28 = icmp eq i64 %27, %8, !dbg !13
  br i1 %28, label %29, label %17, !dbg !13, !llvm.loop !28

29:                                               ; preds = %12, %17, %4
  %30 = phi float [ 0.000000e+00, %4 ], [ %13, %12 ], [ %25, %17 ], !dbg !30
  ret float %30, !dbg !31

31:                                               ; preds = %31, %10
  %32 = phi i64 [ 0, %10 ], [ %82, %31 ]
  %33 = phi float [ 0.000000e+00, %10 ], [ %81, %31 ]
  %34 = phi i64 [ 0, %10 ], [ %83, %31 ]
  %35 = getelementptr inbounds float, ptr %0, i64 %32, !dbg !14
  %36 = load float, ptr %35, align 4, !dbg !18, !tbaa !19
  %37 = getelementptr inbounds float, ptr %2, i64 %32, !dbg !23
  %38 = load float, ptr %37, align 4, !dbg !25, !tbaa !19
  %39 = tail call float @llvm.fmuladd.f32(float %36, float %38, float %33), !dbg !26
  %40 = or disjoint i64 %32, 1, !dbg !27
  %41 = getelementptr inbounds float, ptr %0, i64 %40, !dbg !14
  %42 = load float, ptr %41, align 4, !dbg !18, !tbaa !19
  %43 = getelementptr inbounds float, ptr %2, i64 %40, !dbg !23
  %44 = load float, ptr %43, align 4, !dbg !25, !tbaa !19
  %45 = tail call float @llvm.fmuladd.f32(float %42, float %44, float %39), !dbg !26
  %46 = or disjoint i64 %32, 2, !dbg !27
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !14
  %48 = load float, ptr %47, align 4, !dbg !18, !tbaa !19
  %49 = getelementptr inbounds float, ptr %2, i64 %46, !dbg !23
  %50 = load float, ptr %49, align 4, !dbg !25, !tbaa !19
  %51 = tail call float @llvm.fmuladd.f32(float %48, float %50, float %45), !dbg !26
  %52 = or disjoint i64 %32, 3, !dbg !27
  %53 = getelementptr inbounds float, ptr %0, i64 %52, !dbg !14
  %54 = load float, ptr %53, align 4, !dbg !18, !tbaa !19
  %55 = getelementptr inbounds float, ptr %2, i64 %52, !dbg !23
  %56 = load float, ptr %55, align 4, !dbg !25, !tbaa !19
  %57 = tail call float @llvm.fmuladd.f32(float %54, float %56, float %51), !dbg !26
  %58 = or disjoint i64 %32, 4, !dbg !27
  %59 = getelementptr inbounds float, ptr %0, i64 %58, !dbg !14
  %60 = load float, ptr %59, align 4, !dbg !18, !tbaa !19
  %61 = getelementptr inbounds float, ptr %2, i64 %58, !dbg !23
  %62 = load float, ptr %61, align 4, !dbg !25, !tbaa !19
  %63 = tail call float @llvm.fmuladd.f32(float %60, float %62, float %57), !dbg !26
  %64 = or disjoint i64 %32, 5, !dbg !27
  %65 = getelementptr inbounds float, ptr %0, i64 %64, !dbg !14
  %66 = load float, ptr %65, align 4, !dbg !18, !tbaa !19
  %67 = getelementptr inbounds float, ptr %2, i64 %64, !dbg !23
  %68 = load float, ptr %67, align 4, !dbg !25, !tbaa !19
  %69 = tail call float @llvm.fmuladd.f32(float %66, float %68, float %63), !dbg !26
  %70 = or disjoint i64 %32, 6, !dbg !27
  %71 = getelementptr inbounds float, ptr %0, i64 %70, !dbg !14
  %72 = load float, ptr %71, align 4, !dbg !18, !tbaa !19
  %73 = getelementptr inbounds float, ptr %2, i64 %70, !dbg !23
  %74 = load float, ptr %73, align 4, !dbg !25, !tbaa !19
  %75 = tail call float @llvm.fmuladd.f32(float %72, float %74, float %69), !dbg !26
  %76 = or disjoint i64 %32, 7, !dbg !27
  %77 = getelementptr inbounds float, ptr %0, i64 %76, !dbg !14
  %78 = load float, ptr %77, align 4, !dbg !18, !tbaa !19
  %79 = getelementptr inbounds float, ptr %2, i64 %76, !dbg !23
  %80 = load float, ptr %79, align 4, !dbg !25, !tbaa !19
  %81 = tail call float @llvm.fmuladd.f32(float %78, float %80, float %75), !dbg !26
  %82 = add nuw i64 %32, 8, !dbg !27
  %83 = add i64 %34, 8, !dbg !13
  %84 = icmp eq i64 %83, %11, !dbg !13
  br i1 %84, label %12, label %31, !dbg !13, !llvm.loop !32
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10span_saxpyNSt3__14spanIfLm18446744073709551615EEENS0_IKfLm18446744073709551615EEEf(ptr nocapture %0, i64 %1, ptr nocapture readonly %2, i64 %3, float noundef %4) local_unnamed_addr #2 !dbg !35 {
  %6 = freeze i64 %3, !dbg !36
  %7 = tail call i64 @llvm.umin.i64(i64 %1, i64 %6), !dbg !36
  %8 = icmp eq i64 %7, 0, !dbg !37
  br i1 %8, label %52, label %9, !dbg !37

9:                                                ; preds = %5
  %10 = icmp ult i64 %7, 8, !dbg !38
  br i1 %10, label %33, label %11, !dbg !38

11:                                               ; preds = %9
  %12 = shl i64 %7, 2, !dbg !38
  %13 = getelementptr i8, ptr %0, i64 %12, !dbg !38
  %14 = getelementptr i8, ptr %2, i64 %12, !dbg !38
  %15 = icmp ugt ptr %14, %0, !dbg !38
  %16 = icmp ugt ptr %13, %2, !dbg !38
  %17 = and i1 %15, %16, !dbg !38
  br i1 %17, label %33, label %18, !dbg !38

18:                                               ; preds = %11
  %19 = and i64 %7, -8, !dbg !38
  %20 = insertelement <8 x float> poison, float %4, i64 0, !dbg !38
  %21 = shufflevector <8 x float> %20, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !38
  br label %22, !dbg !38

22:                                               ; preds = %22, %18
  %23 = phi i64 [ 0, %18 ], [ %29, %22 ], !dbg !39
  %24 = getelementptr inbounds float, ptr %2, i64 %23, !dbg !40
  %25 = load <8 x float>, ptr %24, align 4, !dbg !42, !tbaa !19, !alias.scope !43
  %26 = getelementptr inbounds float, ptr %0, i64 %23, !dbg !46
  %27 = load <8 x float>, ptr %26, align 4, !dbg !49, !tbaa !19, !alias.scope !50, !noalias !43
  %28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %21, <8 x float> %25, <8 x float> %27), !dbg !49
  store <8 x float> %28, ptr %26, align 4, !dbg !49, !tbaa !19, !alias.scope !50, !noalias !43
  %29 = add nuw i64 %23, 8, !dbg !39
  %30 = icmp eq i64 %29, %19, !dbg !39
  br i1 %30, label %31, label %22, !dbg !39, !llvm.loop !52

31:                                               ; preds = %22
  %32 = icmp eq i64 %7, %19, !dbg !37
  br i1 %32, label %52, label %33, !dbg !37

33:                                               ; preds = %11, %9, %31
  %34 = phi i64 [ 0, %11 ], [ 0, %9 ], [ %19, %31 ]
  %35 = and i64 %7, 7, !dbg !38
  %36 = icmp eq i64 %35, 0, !dbg !38
  br i1 %36, label %48, label %37, !dbg !38

37:                                               ; preds = %33, %37
  %38 = phi i64 [ %45, %37 ], [ %34, %33 ]
  %39 = phi i64 [ %46, %37 ], [ 0, %33 ]
  %40 = getelementptr inbounds float, ptr %2, i64 %38, !dbg !40
  %41 = load float, ptr %40, align 4, !dbg !42, !tbaa !19
  %42 = getelementptr inbounds float, ptr %0, i64 %38, !dbg !46
  %43 = load float, ptr %42, align 4, !dbg !49, !tbaa !19
  %44 = tail call float @llvm.fmuladd.f32(float %4, float %41, float %43), !dbg !49
  store float %44, ptr %42, align 4, !dbg !49, !tbaa !19
  %45 = add nuw i64 %38, 1, !dbg !39
  %46 = add i64 %39, 1, !dbg !37
  %47 = icmp eq i64 %46, %35, !dbg !37
  br i1 %47, label %48, label %37, !dbg !37, !llvm.loop !56

48:                                               ; preds = %37, %33
  %49 = phi i64 [ %34, %33 ], [ %45, %37 ]
  %50 = sub i64 %34, %7, !dbg !38
  %51 = icmp ugt i64 %50, -8, !dbg !38
  br i1 %51, label %52, label %53, !dbg !38

52:                                               ; preds = %48, %53, %31, %5
  ret void, !dbg !57

53:                                               ; preds = %48, %53
  %54 = phi i64 [ %102, %53 ], [ %49, %48 ]
  %55 = getelementptr inbounds float, ptr %2, i64 %54, !dbg !40
  %56 = load float, ptr %55, align 4, !dbg !42, !tbaa !19
  %57 = getelementptr inbounds float, ptr %0, i64 %54, !dbg !46
  %58 = load float, ptr %57, align 4, !dbg !49, !tbaa !19
  %59 = tail call float @llvm.fmuladd.f32(float %4, float %56, float %58), !dbg !49
  store float %59, ptr %57, align 4, !dbg !49, !tbaa !19
  %60 = add nuw i64 %54, 1, !dbg !39
  %61 = getelementptr inbounds float, ptr %2, i64 %60, !dbg !40
  %62 = load float, ptr %61, align 4, !dbg !42, !tbaa !19
  %63 = getelementptr inbounds float, ptr %0, i64 %60, !dbg !46
  %64 = load float, ptr %63, align 4, !dbg !49, !tbaa !19
  %65 = tail call float @llvm.fmuladd.f32(float %4, float %62, float %64), !dbg !49
  store float %65, ptr %63, align 4, !dbg !49, !tbaa !19
  %66 = add nuw i64 %54, 2, !dbg !39
  %67 = getelementptr inbounds float, ptr %2, i64 %66, !dbg !40
  %68 = load float, ptr %67, align 4, !dbg !42, !tbaa !19
  %69 = getelementptr inbounds float, ptr %0, i64 %66, !dbg !46
  %70 = load float, ptr %69, align 4, !dbg !49, !tbaa !19
  %71 = tail call float @llvm.fmuladd.f32(float %4, float %68, float %70), !dbg !49
  store float %71, ptr %69, align 4, !dbg !49, !tbaa !19
  %72 = add nuw i64 %54, 3, !dbg !39
  %73 = getelementptr inbounds float, ptr %2, i64 %72, !dbg !40
  %74 = load float, ptr %73, align 4, !dbg !42, !tbaa !19
  %75 = getelementptr inbounds float, ptr %0, i64 %72, !dbg !46
  %76 = load float, ptr %75, align 4, !dbg !49, !tbaa !19
  %77 = tail call float @llvm.fmuladd.f32(float %4, float %74, float %76), !dbg !49
  store float %77, ptr %75, align 4, !dbg !49, !tbaa !19
  %78 = add nuw i64 %54, 4, !dbg !39
  %79 = getelementptr inbounds float, ptr %2, i64 %78, !dbg !40
  %80 = load float, ptr %79, align 4, !dbg !42, !tbaa !19
  %81 = getelementptr inbounds float, ptr %0, i64 %78, !dbg !46
  %82 = load float, ptr %81, align 4, !dbg !49, !tbaa !19
  %83 = tail call float @llvm.fmuladd.f32(float %4, float %80, float %82), !dbg !49
  store float %83, ptr %81, align 4, !dbg !49, !tbaa !19
  %84 = add nuw i64 %54, 5, !dbg !39
  %85 = getelementptr inbounds float, ptr %2, i64 %84, !dbg !40
  %86 = load float, ptr %85, align 4, !dbg !42, !tbaa !19
  %87 = getelementptr inbounds float, ptr %0, i64 %84, !dbg !46
  %88 = load float, ptr %87, align 4, !dbg !49, !tbaa !19
  %89 = tail call float @llvm.fmuladd.f32(float %4, float %86, float %88), !dbg !49
  store float %89, ptr %87, align 4, !dbg !49, !tbaa !19
  %90 = add nuw i64 %54, 6, !dbg !39
  %91 = getelementptr inbounds float, ptr %2, i64 %90, !dbg !40
  %92 = load float, ptr %91, align 4, !dbg !42, !tbaa !19
  %93 = getelementptr inbounds float, ptr %0, i64 %90, !dbg !46
  %94 = load float, ptr %93, align 4, !dbg !49, !tbaa !19
  %95 = tail call float @llvm.fmuladd.f32(float %4, float %92, float %94), !dbg !49
  store float %95, ptr %93, align 4, !dbg !49, !tbaa !19
  %96 = add nuw i64 %54, 7, !dbg !39
  %97 = getelementptr inbounds float, ptr %2, i64 %96, !dbg !40
  %98 = load float, ptr %97, align 4, !dbg !42, !tbaa !19
  %99 = getelementptr inbounds float, ptr %0, i64 %96, !dbg !46
  %100 = load float, ptr %99, align 4, !dbg !49, !tbaa !19
  %101 = tail call float @llvm.fmuladd.f32(float %4, float %98, float %100), !dbg !49
  store float %101, ptr %99, align 4, !dbg !49, !tbaa !19
  %102 = add nuw i64 %54, 8, !dbg !39
  %103 = icmp eq i64 %102, %7, !dbg !37
  br i1 %103, label %52, label %53, !dbg !37, !llvm.loop !58
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z16span_subspan_sumNSt3__14spanIKiLm18446744073709551615EEE(ptr readonly %0, i64 %1) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !59 {
  %3 = icmp ult i64 %1, 4, !dbg !60
  br i1 %3, label %48, label %4, !dbg !61

4:                                                ; preds = %2
  %5 = getelementptr inbounds i32, ptr %0, i64 1, !dbg !62
  %6 = getelementptr i32, ptr %5, i64 %1, !dbg !65
  %7 = getelementptr i32, ptr %6, i64 -2, !dbg !65
  %8 = icmp eq ptr %5, %7, !dbg !68
  br i1 %8, label %33, label %9, !dbg !74

9:                                                ; preds = %4
  %10 = add i64 %1, 4611686018427387901, !dbg !75
  %11 = and i64 %10, 4611686018427387903, !dbg !75
  %12 = add nuw nsw i64 %11, 1, !dbg !75
  %13 = icmp ult i64 %11, 7, !dbg !75
  br i1 %13, label %30, label %14, !dbg !75

14:                                               ; preds = %9
  %15 = and i64 %12, 9223372036854775800, !dbg !75
  %16 = shl i64 %15, 2, !dbg !75
  %17 = getelementptr i8, ptr %5, i64 %16, !dbg !75
  br label %18, !dbg !75

18:                                               ; preds = %18, %14
  %19 = phi i64 [ 0, %14 ], [ %25, %18 ]
  %20 = phi <8 x i32> [ zeroinitializer, %14 ], [ %24, %18 ]
  %21 = shl i64 %19, 2, !dbg !75
  %22 = getelementptr i8, ptr %5, i64 %21, !dbg !75
  %23 = load <8 x i32>, ptr %22, align 4, !dbg !74, !tbaa !76
  %24 = add <8 x i32> %23, %20, !dbg !78
  %25 = add nuw i64 %19, 8
  %26 = icmp eq i64 %25, %15
  br i1 %26, label %27, label %18, !llvm.loop !79

27:                                               ; preds = %18
  %28 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %24), !dbg !74
  %29 = icmp eq i64 %12, %15, !dbg !74
  br i1 %29, label %33, label %30, !dbg !74

30:                                               ; preds = %9, %27
  %31 = phi i32 [ 0, %9 ], [ %28, %27 ]
  %32 = phi ptr [ %5, %9 ], [ %17, %27 ]
  br label %41, !dbg !75

33:                                               ; preds = %41, %27, %4
  %34 = phi i32 [ 0, %4 ], [ %28, %27 ], [ %45, %41 ], !dbg !81
  %35 = load i32, ptr %0, align 4, !dbg !82, !tbaa !76
  %36 = add nsw i32 %35, %34, !dbg !83
  %37 = getelementptr inbounds i32, ptr %0, i64 %1, !dbg !84
  %38 = getelementptr inbounds i32, ptr %37, i64 -1, !dbg !87
  %39 = load i32, ptr %38, align 4, !dbg !88, !tbaa !76
  %40 = sub i32 %36, %39, !dbg !89
  br label %48

41:                                               ; preds = %30, %41
  %42 = phi i32 [ %45, %41 ], [ %31, %30 ]
  %43 = phi ptr [ %46, %41 ], [ %32, %30 ]
  %44 = load i32, ptr %43, align 4, !dbg !74, !tbaa !76
  %45 = add nsw i32 %44, %42, !dbg !78
  %46 = getelementptr inbounds i32, ptr %43, i64 1, !dbg !90
  %47 = icmp eq ptr %46, %7, !dbg !68
  br i1 %47, label %33, label %41, !dbg !74, !llvm.loop !93

48:                                               ; preds = %2, %33
  %49 = phi i32 [ %40, %33 ], [ 0, %2 ], !dbg !81
  ret i32 %49, !dbg !94
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @_Z10span_fixedNSt3__14spanIiLm8EEE(ptr nocapture %0) local_unnamed_addr #4 !dbg !95 {
  %2 = load <8 x i32>, ptr %0, align 4, !dbg !96, !tbaa !76
  %3 = add nsw <8 x i32> %2, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !96
  store <8 x i32> %3, ptr %0, align 4, !dbg !96, !tbaa !76
  %4 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %3), !dbg !97
  ret i32 %4, !dbg !98
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z15span_from_arrayv() local_unnamed_addr #5 !dbg !99 {
  ret i32 44, !dbg !100
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z10span_bytesNSt3__14spanIKdLm18446744073709551615EEE(ptr nocapture readnone %0, i64 %1) local_unnamed_addr #5 personality ptr @__gxx_personality_v0 !dbg !101 {
  %3 = shl i64 %1, 3, !dbg !102
  ret i64 %3, !dbg !109
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #6

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s08_span_ops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "span_dot", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 7, column: 19, scope: !8)
!12 = !DILocation(line: 8, column: 29, scope: !8)
!13 = !DILocation(line: 8, column: 3, scope: !8)
!14 = !DILocation(line: 495, column: 12, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "operator[]", scope: !16, file: !16, line: 493, type: !9, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!16 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/span", directory: "")
!17 = distinct !DILocation(line: 8, column: 44, scope: !8)
!18 = !DILocation(line: 8, column: 44, scope: !8)
!19 = !{!20, !20, i64 0}
!20 = !{!"float", !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !DILocation(line: 495, column: 12, scope: !15, inlinedAt: !24)
!24 = distinct !DILocation(line: 8, column: 51, scope: !8)
!25 = !DILocation(line: 8, column: 51, scope: !8)
!26 = !DILocation(line: 8, column: 41, scope: !8)
!27 = !DILocation(line: 8, column: 34, scope: !8)
!28 = distinct !{!28, !29}
!29 = !{!"llvm.loop.unroll.disable"}
!30 = !DILocation(line: 0, scope: !8)
!31 = !DILocation(line: 9, column: 3, scope: !8)
!32 = distinct !{!32, !13, !33, !34}
!33 = !DILocation(line: 8, column: 54, scope: !8)
!34 = !{!"llvm.loop.mustprogress"}
!35 = distinct !DISubprogram(name: "span_saxpy", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!36 = !DILocation(line: 13, column: 8, scope: !35)
!37 = !DILocation(line: 13, column: 40, scope: !35)
!38 = !DILocation(line: 13, column: 3, scope: !35)
!39 = !DILocation(line: 13, column: 57, scope: !35)
!40 = !DILocation(line: 495, column: 12, scope: !15, inlinedAt: !41)
!41 = distinct !DILocation(line: 13, column: 74, scope: !35)
!42 = !DILocation(line: 13, column: 74, scope: !35)
!43 = !{!44}
!44 = distinct !{!44, !45}
!45 = distinct !{!45, !"LVerDomain"}
!46 = !DILocation(line: 495, column: 12, scope: !47, inlinedAt: !48)
!47 = distinct !DISubprogram(name: "operator[]", scope: !16, file: !16, line: 493, type: !9, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = distinct !DILocation(line: 13, column: 62, scope: !35)
!49 = !DILocation(line: 13, column: 67, scope: !35)
!50 = !{!51}
!51 = distinct !{!51, !45}
!52 = distinct !{!52, !38, !53, !34, !54, !55}
!53 = !DILocation(line: 13, column: 77, scope: !35)
!54 = !{!"llvm.loop.isvectorized", i32 1}
!55 = !{!"llvm.loop.unroll.runtime.disable"}
!56 = distinct !{!56, !29}
!57 = !DILocation(line: 14, column: 1, scope: !35)
!58 = distinct !{!58, !38, !53, !34, !54}
!59 = distinct !DISubprogram(name: "span_subspan_sum", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = !DILocation(line: 17, column: 16, scope: !59)
!61 = !DILocation(line: 17, column: 7, scope: !59)
!62 = !DILocation(line: 482, column: 9, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "subspan", scope: !16, file: !16, line: 480, type: !9, scopeLine: 480, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 19, column: 18, scope: !59)
!65 = !DILocation(line: 530, column: 28, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "end", scope: !16, file: !16, line: 526, type: !9, scopeLine: 526, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = distinct !DILocation(line: 19, column: 14, scope: !59)
!68 = !DILocation(line: 109, column: 21, scope: !69, inlinedAt: !71)
!69 = distinct !DISubprogram(name: "operator==<const int *>", scope: !70, file: !70, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!71 = distinct !DILocation(line: 133, column: 16, scope: !72, inlinedAt: !73)
!72 = distinct !DISubprogram(name: "operator!=<const int *>", scope: !70, file: !70, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = distinct !DILocation(line: 19, column: 14, scope: !59)
!74 = !DILocation(line: 19, column: 14, scope: !59)
!75 = !DILocation(line: 19, column: 3, scope: !59)
!76 = !{!77, !77, i64 0}
!77 = !{!"int", !21, i64 0}
!78 = !DILocation(line: 19, column: 46, scope: !59)
!79 = distinct !{!79, !75, !80, !54, !55}
!80 = !DILocation(line: 19, column: 49, scope: !59)
!81 = !DILocation(line: 0, scope: !59)
!82 = !DILocation(line: 20, column: 14, scope: !59)
!83 = !DILocation(line: 20, column: 12, scope: !59)
!84 = !DILocation(line: 468, column: 20, scope: !85, inlinedAt: !86)
!85 = distinct !DISubprogram(name: "last", scope: !16, file: !16, line: 466, type: !9, scopeLine: 466, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = distinct !DILocation(line: 20, column: 32, scope: !59)
!87 = !DILocation(line: 468, column: 29, scope: !85, inlinedAt: !86)
!88 = !DILocation(line: 20, column: 30, scope: !59)
!89 = !DILocation(line: 20, column: 28, scope: !59)
!90 = !DILocation(line: 53, column: 5, scope: !91, inlinedAt: !92)
!91 = distinct !DISubprogram(name: "operator++", scope: !70, file: !70, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = distinct !DILocation(line: 19, column: 14, scope: !59)
!93 = distinct !{!93, !75, !80, !55, !54}
!94 = !DILocation(line: 21, column: 1, scope: !59)
!95 = distinct !DISubprogram(name: "span_fixed", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = !DILocation(line: 25, column: 24, scope: !95)
!97 = !DILocation(line: 25, column: 32, scope: !95)
!98 = !DILocation(line: 26, column: 3, scope: !95)
!99 = distinct !DISubprogram(name: "span_from_array", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DILocation(line: 31, column: 3, scope: !99)
!101 = distinct !DISubprogram(name: "span_bytes", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = !DILocation(line: 490, column: 90, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "size_bytes", scope: !16, file: !16, line: 490, type: !9, scopeLine: 490, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 537, column: 52, scope: !105, inlinedAt: !106)
!105 = distinct !DISubprogram(name: "__as_bytes", scope: !16, file: !16, line: 536, type: !9, scopeLine: 536, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = distinct !DILocation(line: 558, column: 14, scope: !107, inlinedAt: !108)
!107 = distinct !DISubprogram(name: "as_bytes<const double, 18446744073709551615UL>", scope: !16, file: !16, line: 557, type: !9, scopeLine: 557, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = distinct !DILocation(line: 35, column: 10, scope: !101)
!109 = !DILocation(line: 35, column: 3, scope: !101)
