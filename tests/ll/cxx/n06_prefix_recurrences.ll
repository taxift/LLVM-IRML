; ModuleID = 'n06_prefix_recurrences.cpp'
source_filename = "n06_prefix_recurrences.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n06_prefix_sum_i32Pii(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = icmp sgt i32 %1, 1, !dbg !11
  br i1 %3, label %4, label %34, !dbg !12

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !11
  %6 = load i32, ptr %0, align 4
  %7 = add nsw i64 %5, -1, !dbg !12
  %8 = add nsw i64 %5, -2, !dbg !12
  %9 = and i64 %7, 7, !dbg !12
  %10 = icmp ult i64 %8, 7, !dbg !12
  br i1 %10, label %20, label %11, !dbg !12

11:                                               ; preds = %4
  %12 = and i64 %7, -8, !dbg !12
  %13 = getelementptr i32, ptr %0, i64 1, !dbg !12
  %14 = getelementptr i32, ptr %0, i64 2, !dbg !12
  %15 = getelementptr i32, ptr %0, i64 3, !dbg !12
  %16 = getelementptr i32, ptr %0, i64 4, !dbg !12
  %17 = getelementptr i32, ptr %0, i64 5, !dbg !12
  %18 = getelementptr i32, ptr %0, i64 6, !dbg !12
  %19 = getelementptr i32, ptr %0, i64 7, !dbg !12
  br label %35, !dbg !12

20:                                               ; preds = %35, %4
  %21 = phi i32 [ %6, %4 ], [ %62, %35 ]
  %22 = phi i64 [ 1, %4 ], [ %63, %35 ]
  %23 = icmp eq i64 %9, 0, !dbg !12
  br i1 %23, label %34, label %24, !dbg !12

24:                                               ; preds = %20, %24
  %25 = phi i32 [ %30, %24 ], [ %21, %20 ]
  %26 = phi i64 [ %31, %24 ], [ %22, %20 ]
  %27 = phi i64 [ %32, %24 ], [ 0, %20 ]
  %28 = getelementptr i32, ptr %0, i64 %26, !dbg !13
  %29 = load i32, ptr %28, align 4, !dbg !14, !tbaa !15
  %30 = add nsw i32 %29, %25, !dbg !14
  store i32 %30, ptr %28, align 4, !dbg !14, !tbaa !15
  %31 = add nuw nsw i64 %26, 1, !dbg !19
  %32 = add i64 %27, 1, !dbg !12
  %33 = icmp eq i64 %32, %9, !dbg !12
  br i1 %33, label %34, label %24, !dbg !12, !llvm.loop !20

34:                                               ; preds = %20, %24, %2
  ret void, !dbg !22

35:                                               ; preds = %35, %11
  %36 = phi i32 [ %6, %11 ], [ %62, %35 ]
  %37 = phi i64 [ 1, %11 ], [ %63, %35 ]
  %38 = phi i64 [ 0, %11 ], [ %64, %35 ]
  %39 = getelementptr i32, ptr %0, i64 %37, !dbg !13
  %40 = load i32, ptr %39, align 4, !dbg !14, !tbaa !15
  %41 = add nsw i32 %40, %36, !dbg !14
  store i32 %41, ptr %39, align 4, !dbg !14, !tbaa !15
  %42 = getelementptr i32, ptr %13, i64 %37, !dbg !13
  %43 = load i32, ptr %42, align 4, !dbg !14, !tbaa !15
  %44 = add nsw i32 %43, %41, !dbg !14
  store i32 %44, ptr %42, align 4, !dbg !14, !tbaa !15
  %45 = getelementptr i32, ptr %14, i64 %37, !dbg !13
  %46 = load i32, ptr %45, align 4, !dbg !14, !tbaa !15
  %47 = add nsw i32 %46, %44, !dbg !14
  store i32 %47, ptr %45, align 4, !dbg !14, !tbaa !15
  %48 = getelementptr i32, ptr %15, i64 %37, !dbg !13
  %49 = load i32, ptr %48, align 4, !dbg !14, !tbaa !15
  %50 = add nsw i32 %49, %47, !dbg !14
  store i32 %50, ptr %48, align 4, !dbg !14, !tbaa !15
  %51 = getelementptr i32, ptr %16, i64 %37, !dbg !13
  %52 = load i32, ptr %51, align 4, !dbg !14, !tbaa !15
  %53 = add nsw i32 %52, %50, !dbg !14
  store i32 %53, ptr %51, align 4, !dbg !14, !tbaa !15
  %54 = getelementptr i32, ptr %17, i64 %37, !dbg !13
  %55 = load i32, ptr %54, align 4, !dbg !14, !tbaa !15
  %56 = add nsw i32 %55, %53, !dbg !14
  store i32 %56, ptr %54, align 4, !dbg !14, !tbaa !15
  %57 = getelementptr i32, ptr %18, i64 %37, !dbg !13
  %58 = load i32, ptr %57, align 4, !dbg !14, !tbaa !15
  %59 = add nsw i32 %58, %56, !dbg !14
  store i32 %59, ptr %57, align 4, !dbg !14, !tbaa !15
  %60 = getelementptr i32, ptr %19, i64 %37, !dbg !13
  %61 = load i32, ptr %60, align 4, !dbg !14, !tbaa !15
  %62 = add nsw i32 %61, %59, !dbg !14
  store i32 %62, ptr %60, align 4, !dbg !14, !tbaa !15
  %63 = add nuw nsw i64 %37, 8, !dbg !19
  %64 = add i64 %38, 8, !dbg !12
  %65 = icmp eq i64 %64, %12, !dbg !12
  br i1 %65, label %20, label %35, !dbg !12, !llvm.loop !23
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n06_prefix_sum_outPlPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !26 {
  %4 = icmp sgt i32 %2, 0, !dbg !27
  br i1 %4, label %5, label %27, !dbg !28

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !27
  %7 = and i64 %6, 7, !dbg !28
  %8 = icmp ult i32 %2, 8, !dbg !28
  br i1 %8, label %11, label %9, !dbg !28

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483640, !dbg !28
  br label %28, !dbg !28

11:                                               ; preds = %28, %5
  %12 = phi i64 [ 0, %5 ], [ %79, %28 ]
  %13 = phi i64 [ 0, %5 ], [ %77, %28 ]
  %14 = icmp eq i64 %7, 0, !dbg !28
  br i1 %14, label %27, label %15, !dbg !28

15:                                               ; preds = %11, %15
  %16 = phi i64 [ %24, %15 ], [ %12, %11 ]
  %17 = phi i64 [ %22, %15 ], [ %13, %11 ]
  %18 = phi i64 [ %25, %15 ], [ 0, %11 ]
  %19 = getelementptr inbounds i32, ptr %1, i64 %16, !dbg !29
  %20 = load i32, ptr %19, align 4, !dbg !29, !tbaa !15
  %21 = sext i32 %20 to i64, !dbg !29
  %22 = add nsw i64 %17, %21, !dbg !30
  %23 = getelementptr inbounds i64, ptr %0, i64 %16, !dbg !31
  store i64 %22, ptr %23, align 8, !dbg !32, !tbaa !33
  %24 = add nuw nsw i64 %16, 1, !dbg !35
  %25 = add i64 %18, 1, !dbg !28
  %26 = icmp eq i64 %25, %7, !dbg !28
  br i1 %26, label %27, label %15, !dbg !28, !llvm.loop !36

27:                                               ; preds = %11, %15, %3
  ret void, !dbg !37

28:                                               ; preds = %28, %9
  %29 = phi i64 [ 0, %9 ], [ %79, %28 ]
  %30 = phi i64 [ 0, %9 ], [ %77, %28 ]
  %31 = phi i64 [ 0, %9 ], [ %80, %28 ]
  %32 = getelementptr inbounds i32, ptr %1, i64 %29, !dbg !29
  %33 = load i32, ptr %32, align 4, !dbg !29, !tbaa !15
  %34 = sext i32 %33 to i64, !dbg !29
  %35 = add nsw i64 %30, %34, !dbg !30
  %36 = getelementptr inbounds i64, ptr %0, i64 %29, !dbg !31
  store i64 %35, ptr %36, align 8, !dbg !32, !tbaa !33
  %37 = or disjoint i64 %29, 1, !dbg !35
  %38 = getelementptr inbounds i32, ptr %1, i64 %37, !dbg !29
  %39 = load i32, ptr %38, align 4, !dbg !29, !tbaa !15
  %40 = sext i32 %39 to i64, !dbg !29
  %41 = add nsw i64 %35, %40, !dbg !30
  %42 = getelementptr inbounds i64, ptr %0, i64 %37, !dbg !31
  store i64 %41, ptr %42, align 8, !dbg !32, !tbaa !33
  %43 = or disjoint i64 %29, 2, !dbg !35
  %44 = getelementptr inbounds i32, ptr %1, i64 %43, !dbg !29
  %45 = load i32, ptr %44, align 4, !dbg !29, !tbaa !15
  %46 = sext i32 %45 to i64, !dbg !29
  %47 = add nsw i64 %41, %46, !dbg !30
  %48 = getelementptr inbounds i64, ptr %0, i64 %43, !dbg !31
  store i64 %47, ptr %48, align 8, !dbg !32, !tbaa !33
  %49 = or disjoint i64 %29, 3, !dbg !35
  %50 = getelementptr inbounds i32, ptr %1, i64 %49, !dbg !29
  %51 = load i32, ptr %50, align 4, !dbg !29, !tbaa !15
  %52 = sext i32 %51 to i64, !dbg !29
  %53 = add nsw i64 %47, %52, !dbg !30
  %54 = getelementptr inbounds i64, ptr %0, i64 %49, !dbg !31
  store i64 %53, ptr %54, align 8, !dbg !32, !tbaa !33
  %55 = or disjoint i64 %29, 4, !dbg !35
  %56 = getelementptr inbounds i32, ptr %1, i64 %55, !dbg !29
  %57 = load i32, ptr %56, align 4, !dbg !29, !tbaa !15
  %58 = sext i32 %57 to i64, !dbg !29
  %59 = add nsw i64 %53, %58, !dbg !30
  %60 = getelementptr inbounds i64, ptr %0, i64 %55, !dbg !31
  store i64 %59, ptr %60, align 8, !dbg !32, !tbaa !33
  %61 = or disjoint i64 %29, 5, !dbg !35
  %62 = getelementptr inbounds i32, ptr %1, i64 %61, !dbg !29
  %63 = load i32, ptr %62, align 4, !dbg !29, !tbaa !15
  %64 = sext i32 %63 to i64, !dbg !29
  %65 = add nsw i64 %59, %64, !dbg !30
  %66 = getelementptr inbounds i64, ptr %0, i64 %61, !dbg !31
  store i64 %65, ptr %66, align 8, !dbg !32, !tbaa !33
  %67 = or disjoint i64 %29, 6, !dbg !35
  %68 = getelementptr inbounds i32, ptr %1, i64 %67, !dbg !29
  %69 = load i32, ptr %68, align 4, !dbg !29, !tbaa !15
  %70 = sext i32 %69 to i64, !dbg !29
  %71 = add nsw i64 %65, %70, !dbg !30
  %72 = getelementptr inbounds i64, ptr %0, i64 %67, !dbg !31
  store i64 %71, ptr %72, align 8, !dbg !32, !tbaa !33
  %73 = or disjoint i64 %29, 7, !dbg !35
  %74 = getelementptr inbounds i32, ptr %1, i64 %73, !dbg !29
  %75 = load i32, ptr %74, align 4, !dbg !29, !tbaa !15
  %76 = sext i32 %75 to i64, !dbg !29
  %77 = add nsw i64 %71, %76, !dbg !30
  %78 = getelementptr inbounds i64, ptr %0, i64 %73, !dbg !31
  store i64 %77, ptr %78, align 8, !dbg !32, !tbaa !33
  %79 = add nuw nsw i64 %29, 8, !dbg !35
  %80 = add i64 %31, 8, !dbg !28
  %81 = icmp eq i64 %80, %10, !dbg !28
  br i1 %81, label %11, label %28, !dbg !28, !llvm.loop !38
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n06_iir_filterPfPKffi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, float noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !40 {
  %5 = icmp sgt i32 %3, 0, !dbg !41
  br i1 %5, label %6, label %27, !dbg !42

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !41
  %8 = and i64 %7, 7, !dbg !42
  %9 = icmp ult i32 %3, 8, !dbg !42
  br i1 %9, label %12, label %10, !dbg !42

10:                                               ; preds = %6
  %11 = and i64 %7, 2147483640, !dbg !42
  br label %28, !dbg !42

12:                                               ; preds = %28, %6
  %13 = phi i64 [ 0, %6 ], [ %71, %28 ]
  %14 = phi float [ 0.000000e+00, %6 ], [ %69, %28 ]
  %15 = icmp eq i64 %8, 0, !dbg !42
  br i1 %15, label %27, label %16, !dbg !42

16:                                               ; preds = %12, %16
  %17 = phi i64 [ %24, %16 ], [ %13, %12 ]
  %18 = phi float [ %22, %16 ], [ %14, %12 ]
  %19 = phi i64 [ %25, %16 ], [ 0, %12 ]
  %20 = getelementptr inbounds float, ptr %1, i64 %17, !dbg !43
  %21 = load float, ptr %20, align 4, !dbg !43, !tbaa !44
  %22 = tail call float @llvm.fmuladd.f32(float %2, float %18, float %21), !dbg !46
  %23 = getelementptr inbounds float, ptr %0, i64 %17, !dbg !47
  store float %22, ptr %23, align 4, !dbg !48, !tbaa !44
  %24 = add nuw nsw i64 %17, 1, !dbg !49
  %25 = add i64 %19, 1, !dbg !42
  %26 = icmp eq i64 %25, %8, !dbg !42
  br i1 %26, label %27, label %16, !dbg !42, !llvm.loop !50

27:                                               ; preds = %12, %16, %4
  ret void, !dbg !51

28:                                               ; preds = %28, %10
  %29 = phi i64 [ 0, %10 ], [ %71, %28 ]
  %30 = phi float [ 0.000000e+00, %10 ], [ %69, %28 ]
  %31 = phi i64 [ 0, %10 ], [ %72, %28 ]
  %32 = getelementptr inbounds float, ptr %1, i64 %29, !dbg !43
  %33 = load float, ptr %32, align 4, !dbg !43, !tbaa !44
  %34 = tail call float @llvm.fmuladd.f32(float %2, float %30, float %33), !dbg !46
  %35 = getelementptr inbounds float, ptr %0, i64 %29, !dbg !47
  store float %34, ptr %35, align 4, !dbg !48, !tbaa !44
  %36 = or disjoint i64 %29, 1, !dbg !49
  %37 = getelementptr inbounds float, ptr %1, i64 %36, !dbg !43
  %38 = load float, ptr %37, align 4, !dbg !43, !tbaa !44
  %39 = tail call float @llvm.fmuladd.f32(float %2, float %34, float %38), !dbg !46
  %40 = getelementptr inbounds float, ptr %0, i64 %36, !dbg !47
  store float %39, ptr %40, align 4, !dbg !48, !tbaa !44
  %41 = or disjoint i64 %29, 2, !dbg !49
  %42 = getelementptr inbounds float, ptr %1, i64 %41, !dbg !43
  %43 = load float, ptr %42, align 4, !dbg !43, !tbaa !44
  %44 = tail call float @llvm.fmuladd.f32(float %2, float %39, float %43), !dbg !46
  %45 = getelementptr inbounds float, ptr %0, i64 %41, !dbg !47
  store float %44, ptr %45, align 4, !dbg !48, !tbaa !44
  %46 = or disjoint i64 %29, 3, !dbg !49
  %47 = getelementptr inbounds float, ptr %1, i64 %46, !dbg !43
  %48 = load float, ptr %47, align 4, !dbg !43, !tbaa !44
  %49 = tail call float @llvm.fmuladd.f32(float %2, float %44, float %48), !dbg !46
  %50 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !47
  store float %49, ptr %50, align 4, !dbg !48, !tbaa !44
  %51 = or disjoint i64 %29, 4, !dbg !49
  %52 = getelementptr inbounds float, ptr %1, i64 %51, !dbg !43
  %53 = load float, ptr %52, align 4, !dbg !43, !tbaa !44
  %54 = tail call float @llvm.fmuladd.f32(float %2, float %49, float %53), !dbg !46
  %55 = getelementptr inbounds float, ptr %0, i64 %51, !dbg !47
  store float %54, ptr %55, align 4, !dbg !48, !tbaa !44
  %56 = or disjoint i64 %29, 5, !dbg !49
  %57 = getelementptr inbounds float, ptr %1, i64 %56, !dbg !43
  %58 = load float, ptr %57, align 4, !dbg !43, !tbaa !44
  %59 = tail call float @llvm.fmuladd.f32(float %2, float %54, float %58), !dbg !46
  %60 = getelementptr inbounds float, ptr %0, i64 %56, !dbg !47
  store float %59, ptr %60, align 4, !dbg !48, !tbaa !44
  %61 = or disjoint i64 %29, 6, !dbg !49
  %62 = getelementptr inbounds float, ptr %1, i64 %61, !dbg !43
  %63 = load float, ptr %62, align 4, !dbg !43, !tbaa !44
  %64 = tail call float @llvm.fmuladd.f32(float %2, float %59, float %63), !dbg !46
  %65 = getelementptr inbounds float, ptr %0, i64 %61, !dbg !47
  store float %64, ptr %65, align 4, !dbg !48, !tbaa !44
  %66 = or disjoint i64 %29, 7, !dbg !49
  %67 = getelementptr inbounds float, ptr %1, i64 %66, !dbg !43
  %68 = load float, ptr %67, align 4, !dbg !43, !tbaa !44
  %69 = tail call float @llvm.fmuladd.f32(float %2, float %64, float %68), !dbg !46
  %70 = getelementptr inbounds float, ptr %0, i64 %66, !dbg !47
  store float %69, ptr %70, align 4, !dbg !48, !tbaa !44
  %71 = add nuw nsw i64 %29, 8, !dbg !49
  %72 = add i64 %31, 8, !dbg !42
  %73 = icmp eq i64 %72, %11, !dbg !42
  br i1 %73, label %12, label %28, !dbg !42, !llvm.loop !52
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n06_dist2_depPii(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !54 {
  %3 = icmp sgt i32 %1, 2, !dbg !55
  br i1 %3, label %4, label %25, !dbg !56

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !55
  %6 = add nsw i64 %5, -2, !dbg !56
  %7 = icmp ult i64 %6, 2, !dbg !56
  br i1 %7, label %23, label %8, !dbg !56

8:                                                ; preds = %4
  %9 = and i64 %6, -2, !dbg !56
  %10 = add nsw i64 %9, 2, !dbg !56
  %11 = load <2 x i32>, ptr %0, align 4
  %12 = getelementptr i32, ptr %0, i64 2, !dbg !56
  br label %13, !dbg !56

13:                                               ; preds = %13, %8
  %14 = phi <2 x i32> [ %11, %8 ], [ %18, %13 ]
  %15 = phi i64 [ 0, %8 ], [ %19, %13 ]
  %16 = getelementptr i32, ptr %12, i64 %15, !dbg !57
  %17 = mul nsw <2 x i32> %14, <i32 3, i32 3>, !dbg !58
  %18 = add nsw <2 x i32> %17, <i32 1, i32 1>, !dbg !59
  store <2 x i32> %18, ptr %16, align 4, !dbg !60, !tbaa !15
  %19 = add nuw i64 %15, 2
  %20 = icmp eq i64 %19, %9
  br i1 %20, label %21, label %13, !llvm.loop !61

21:                                               ; preds = %13
  %22 = icmp eq i64 %6, %9, !dbg !56
  br i1 %22, label %25, label %23, !dbg !56

23:                                               ; preds = %4, %21
  %24 = phi i64 [ 2, %4 ], [ %10, %21 ]
  br label %26, !dbg !56

25:                                               ; preds = %26, %21, %2
  ret void, !dbg !65

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %33, %26 ], [ %24, %23 ]
  %28 = getelementptr i32, ptr %0, i64 %27, !dbg !57
  %29 = getelementptr i32, ptr %28, i64 -2, !dbg !57
  %30 = load i32, ptr %29, align 4, !dbg !57, !tbaa !15
  %31 = mul nsw i32 %30, 3, !dbg !58
  %32 = add nsw i32 %31, 1, !dbg !59
  store i32 %32, ptr %28, align 4, !dbg !60, !tbaa !15
  %33 = add nuw nsw i64 %27, 1, !dbg !66
  %34 = icmp eq i64 %33, %5, !dbg !55
  br i1 %34, label %25, label %26, !dbg !56, !llvm.loop !67
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n06_forward_dep_okPii(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !68 {
  %3 = icmp sgt i32 %1, 1, !dbg !69
  br i1 %3, label %4, label %23, !dbg !70

4:                                                ; preds = %2
  %5 = add nsw i32 %1, -1
  %6 = zext nneg i32 %5 to i64, !dbg !69
  %7 = icmp ult i32 %1, 9, !dbg !70
  br i1 %7, label %21, label %8, !dbg !70

8:                                                ; preds = %4
  %9 = and i64 %6, 2147483640, !dbg !70
  br label %10, !dbg !70

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !71
  %12 = or disjoint i64 %11, 1, !dbg !71
  %13 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !72
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !72, !tbaa !15
  %15 = add nsw <8 x i32> %14, <i32 7, i32 7, i32 7, i32 7, i32 7, i32 7, i32 7, i32 7>, !dbg !73
  %16 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !74
  store <8 x i32> %15, ptr %16, align 4, !dbg !75, !tbaa !15
  %17 = add nuw i64 %11, 8, !dbg !71
  %18 = icmp eq i64 %17, %9, !dbg !71
  br i1 %18, label %19, label %10, !dbg !71, !llvm.loop !76

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !70
  br i1 %20, label %23, label %21, !dbg !70

21:                                               ; preds = %4, %19
  %22 = phi i64 [ 0, %4 ], [ %9, %19 ]
  br label %24, !dbg !70

23:                                               ; preds = %24, %19, %2
  ret void, !dbg !78

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %26, %24 ], [ %22, %21 ]
  %26 = add nuw nsw i64 %25, 1, !dbg !71
  %27 = getelementptr inbounds i32, ptr %0, i64 %26, !dbg !72
  %28 = load i32, ptr %27, align 4, !dbg !72, !tbaa !15
  %29 = add nsw i32 %28, 7, !dbg !73
  %30 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !74
  store i32 %29, ptr %30, align 4, !dbg !75, !tbaa !15
  %31 = icmp eq i64 %26, %6, !dbg !69
  br i1 %31, label %23, label %24, !dbg !70, !llvm.loop !79
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local noundef i32 @_Z7n06_lcgPjji(ptr nocapture noundef writeonly %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !80 {
  %4 = icmp sgt i32 %2, 0, !dbg !81
  br i1 %4, label %5, label %26, !dbg !82

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !81
  %7 = and i64 %6, 7, !dbg !82
  %8 = icmp ult i32 %2, 8, !dbg !82
  br i1 %8, label %11, label %9, !dbg !82

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483640, !dbg !82
  br label %28, !dbg !82

11:                                               ; preds = %28, %5
  %12 = phi i32 [ undef, %5 ], [ %61, %28 ]
  %13 = phi i64 [ 0, %5 ], [ %63, %28 ]
  %14 = phi i32 [ %1, %5 ], [ %61, %28 ]
  %15 = icmp eq i64 %7, 0, !dbg !82
  br i1 %15, label %26, label %16, !dbg !82

16:                                               ; preds = %11, %16
  %17 = phi i64 [ %23, %16 ], [ %13, %11 ]
  %18 = phi i32 [ %21, %16 ], [ %14, %11 ]
  %19 = phi i64 [ %24, %16 ], [ 0, %11 ]
  %20 = mul i32 %18, 1664525, !dbg !83
  %21 = add i32 %20, 1013904223, !dbg !84
  %22 = getelementptr inbounds i32, ptr %0, i64 %17, !dbg !85
  store i32 %21, ptr %22, align 4, !dbg !86, !tbaa !15
  %23 = add nuw nsw i64 %17, 1, !dbg !87
  %24 = add i64 %19, 1, !dbg !82
  %25 = icmp eq i64 %24, %7, !dbg !82
  br i1 %25, label %26, label %16, !dbg !82, !llvm.loop !88

26:                                               ; preds = %11, %16, %3
  %27 = phi i32 [ %1, %3 ], [ %12, %11 ], [ %21, %16 ]
  ret i32 %27, !dbg !89

28:                                               ; preds = %28, %9
  %29 = phi i64 [ 0, %9 ], [ %63, %28 ]
  %30 = phi i32 [ %1, %9 ], [ %61, %28 ]
  %31 = phi i64 [ 0, %9 ], [ %64, %28 ]
  %32 = mul i32 %30, 1664525, !dbg !83
  %33 = add i32 %32, 1013904223, !dbg !84
  %34 = getelementptr inbounds i32, ptr %0, i64 %29, !dbg !85
  store i32 %33, ptr %34, align 4, !dbg !86, !tbaa !15
  %35 = or disjoint i64 %29, 1, !dbg !87
  %36 = mul i32 %33, 1664525, !dbg !83
  %37 = add i32 %36, 1013904223, !dbg !84
  %38 = getelementptr inbounds i32, ptr %0, i64 %35, !dbg !85
  store i32 %37, ptr %38, align 4, !dbg !86, !tbaa !15
  %39 = or disjoint i64 %29, 2, !dbg !87
  %40 = mul i32 %37, 1664525, !dbg !83
  %41 = add i32 %40, 1013904223, !dbg !84
  %42 = getelementptr inbounds i32, ptr %0, i64 %39, !dbg !85
  store i32 %41, ptr %42, align 4, !dbg !86, !tbaa !15
  %43 = or disjoint i64 %29, 3, !dbg !87
  %44 = mul i32 %41, 1664525, !dbg !83
  %45 = add i32 %44, 1013904223, !dbg !84
  %46 = getelementptr inbounds i32, ptr %0, i64 %43, !dbg !85
  store i32 %45, ptr %46, align 4, !dbg !86, !tbaa !15
  %47 = or disjoint i64 %29, 4, !dbg !87
  %48 = mul i32 %45, 1664525, !dbg !83
  %49 = add i32 %48, 1013904223, !dbg !84
  %50 = getelementptr inbounds i32, ptr %0, i64 %47, !dbg !85
  store i32 %49, ptr %50, align 4, !dbg !86, !tbaa !15
  %51 = or disjoint i64 %29, 5, !dbg !87
  %52 = mul i32 %49, 1664525, !dbg !83
  %53 = add i32 %52, 1013904223, !dbg !84
  %54 = getelementptr inbounds i32, ptr %0, i64 %51, !dbg !85
  store i32 %53, ptr %54, align 4, !dbg !86, !tbaa !15
  %55 = or disjoint i64 %29, 6, !dbg !87
  %56 = mul i32 %53, 1664525, !dbg !83
  %57 = add i32 %56, 1013904223, !dbg !84
  %58 = getelementptr inbounds i32, ptr %0, i64 %55, !dbg !85
  store i32 %57, ptr %58, align 4, !dbg !86, !tbaa !15
  %59 = or disjoint i64 %29, 7, !dbg !87
  %60 = mul i32 %57, 1664525, !dbg !83
  %61 = add i32 %60, 1013904223, !dbg !84
  %62 = getelementptr inbounds i32, ptr %0, i64 %59, !dbg !85
  store i32 %61, ptr %62, align 4, !dbg !86, !tbaa !15
  %63 = add nuw nsw i64 %29, 8, !dbg !87
  %64 = add i64 %31, 8, !dbg !82
  %65 = icmp eq i64 %64, %10, !dbg !82
  br i1 %65, label %11, label %28, !dbg !82, !llvm.loop !90
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z19n06_first_order_recPiPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !92 {
  %4 = icmp sgt i32 %2, 0, !dbg !93
  br i1 %4, label %5, label %26, !dbg !94

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !93
  %7 = icmp ult i32 %2, 8, !dbg !94
  br i1 %7, label %23, label %8, !dbg !94

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !94
  br label %10, !dbg !94

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %18, %10 ], !dbg !95
  %12 = phi <8 x i32> [ <i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 0>, %8 ], [ %14, %10 ]
  %13 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !96
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !96, !tbaa !15
  %15 = shufflevector <8 x i32> %12, <8 x i32> %14, <8 x i32> <i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14>
  %16 = sub nsw <8 x i32> %14, %15, !dbg !97
  %17 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !98
  store <8 x i32> %16, ptr %17, align 4, !dbg !99, !tbaa !15
  %18 = add nuw i64 %11, 8, !dbg !95
  %19 = icmp eq i64 %18, %9, !dbg !95
  br i1 %19, label %20, label %10, !dbg !95, !llvm.loop !100

20:                                               ; preds = %10
  %21 = icmp eq i64 %9, %6, !dbg !94
  %22 = extractelement <8 x i32> %14, i64 7, !dbg !94
  br i1 %21, label %26, label %23, !dbg !94

23:                                               ; preds = %5, %20
  %24 = phi i64 [ %9, %20 ], [ 0, %5 ]
  %25 = phi i32 [ %22, %20 ], [ 0, %5 ]
  br label %27, !dbg !94

26:                                               ; preds = %27, %20, %3
  ret void, !dbg !102

27:                                               ; preds = %23, %27
  %28 = phi i64 [ %34, %27 ], [ %24, %23 ]
  %29 = phi i32 [ %31, %27 ], [ %25, %23 ]
  %30 = getelementptr inbounds i32, ptr %1, i64 %28, !dbg !96
  %31 = load i32, ptr %30, align 4, !dbg !96, !tbaa !15
  %32 = sub nsw i32 %31, %29, !dbg !97
  %33 = getelementptr inbounds i32, ptr %0, i64 %28, !dbg !98
  store i32 %32, ptr %33, align 4, !dbg !99, !tbaa !15
  %34 = add nuw nsw i64 %28, 1, !dbg !95
  %35 = icmp eq i64 %34, %6, !dbg !93
  br i1 %35, label %26, label %27, !dbg !94, !llvm.loop !103
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n06_prefix_recurrences.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n06_prefix_sum_i32", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 21, scope: !8)
!12 = !DILocation(line: 5, column: 3, scope: !8)
!13 = !DILocation(line: 5, column: 39, scope: !8)
!14 = !DILocation(line: 5, column: 36, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 5, column: 26, scope: !8)
!20 = distinct !{!20, !21}
!21 = !{!"llvm.loop.unroll.disable"}
!22 = !DILocation(line: 6, column: 1, scope: !8)
!23 = distinct !{!23, !12, !24, !25}
!24 = !DILocation(line: 5, column: 46, scope: !8)
!25 = !{!"llvm.loop.mustprogress"}
!26 = distinct !DISubprogram(name: "n06_prefix_sum_out", scope: !1, file: !1, line: 8, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = !DILocation(line: 11, column: 21, scope: !26)
!28 = !DILocation(line: 11, column: 3, scope: !26)
!29 = !DILocation(line: 11, column: 40, scope: !26)
!30 = !DILocation(line: 11, column: 37, scope: !26)
!31 = !DILocation(line: 11, column: 47, scope: !26)
!32 = !DILocation(line: 11, column: 54, scope: !26)
!33 = !{!34, !34, i64 0}
!34 = !{!"long", !17, i64 0}
!35 = !DILocation(line: 11, column: 26, scope: !26)
!36 = distinct !{!36, !21}
!37 = !DILocation(line: 12, column: 1, scope: !26)
!38 = distinct !{!38, !28, !39, !25}
!39 = !DILocation(line: 11, column: 61, scope: !26)
!40 = distinct !DISubprogram(name: "n06_iir_filter", scope: !1, file: !1, line: 14, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = !DILocation(line: 17, column: 21, scope: !40)
!42 = !DILocation(line: 17, column: 3, scope: !40)
!43 = !DILocation(line: 17, column: 51, scope: !40)
!44 = !{!45, !45, i64 0}
!45 = !{!"float", !17, i64 0}
!46 = !DILocation(line: 17, column: 49, scope: !40)
!47 = !DILocation(line: 17, column: 57, scope: !40)
!48 = !DILocation(line: 17, column: 62, scope: !40)
!49 = !DILocation(line: 17, column: 26, scope: !40)
!50 = distinct !{!50, !21}
!51 = !DILocation(line: 18, column: 1, scope: !40)
!52 = distinct !{!52, !42, !53, !25}
!53 = !DILocation(line: 17, column: 70, scope: !40)
!54 = distinct !DISubprogram(name: "n06_dist2_dep", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DILocation(line: 22, column: 21, scope: !54)
!56 = !DILocation(line: 22, column: 3, scope: !54)
!57 = !DILocation(line: 22, column: 38, scope: !54)
!58 = !DILocation(line: 22, column: 47, scope: !54)
!59 = !DILocation(line: 22, column: 51, scope: !54)
!60 = !DILocation(line: 22, column: 36, scope: !54)
!61 = distinct !{!61, !56, !62, !25, !63, !64}
!62 = !DILocation(line: 22, column: 53, scope: !54)
!63 = !{!"llvm.loop.isvectorized", i32 1}
!64 = !{!"llvm.loop.unroll.runtime.disable"}
!65 = !DILocation(line: 23, column: 1, scope: !54)
!66 = !DILocation(line: 22, column: 26, scope: !54)
!67 = distinct !{!67, !56, !62, !25, !64, !63}
!68 = distinct !DISubprogram(name: "n06_forward_dep_ok", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DILocation(line: 27, column: 21, scope: !68)
!70 = !DILocation(line: 27, column: 3, scope: !68)
!71 = !DILocation(line: 27, column: 46, scope: !68)
!72 = !DILocation(line: 27, column: 42, scope: !68)
!73 = !DILocation(line: 27, column: 51, scope: !68)
!74 = !DILocation(line: 27, column: 35, scope: !68)
!75 = !DILocation(line: 27, column: 40, scope: !68)
!76 = distinct !{!76, !70, !77, !25, !63, !64}
!77 = !DILocation(line: 27, column: 53, scope: !68)
!78 = !DILocation(line: 28, column: 1, scope: !68)
!79 = distinct !{!79, !70, !77, !25, !64, !63}
!80 = distinct !DISubprogram(name: "n06_lcg", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = !DILocation(line: 31, column: 21, scope: !80)
!82 = !DILocation(line: 31, column: 3, scope: !80)
!83 = !DILocation(line: 31, column: 45, scope: !80)
!84 = !DILocation(line: 31, column: 56, scope: !80)
!85 = !DILocation(line: 31, column: 71, scope: !80)
!86 = !DILocation(line: 31, column: 78, scope: !80)
!87 = !DILocation(line: 31, column: 26, scope: !80)
!88 = distinct !{!88, !21}
!89 = !DILocation(line: 32, column: 3, scope: !80)
!90 = distinct !{!90, !82, !91, !25}
!91 = !DILocation(line: 31, column: 86, scope: !80)
!92 = distinct !DISubprogram(name: "n06_first_order_rec", scope: !1, file: !1, line: 35, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DILocation(line: 39, column: 21, scope: !92)
!94 = !DILocation(line: 39, column: 3, scope: !92)
!95 = !DILocation(line: 39, column: 26, scope: !92)
!96 = !DILocation(line: 39, column: 40, scope: !92)
!97 = !DILocation(line: 39, column: 45, scope: !92)
!98 = !DILocation(line: 39, column: 33, scope: !92)
!99 = !DILocation(line: 39, column: 38, scope: !92)
!100 = distinct !{!100, !94, !101, !25, !63, !64}
!101 = !DILocation(line: 39, column: 66, scope: !92)
!102 = !DILocation(line: 40, column: 1, scope: !92)
!103 = distinct !{!103, !94, !101, !25, !64, !63}
