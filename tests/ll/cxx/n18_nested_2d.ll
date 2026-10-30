; ModuleID = 'n18_nested_2d.cpp'
source_filename = "n18_nested_2d.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10n18_matmulRA64_A64_fRA64_A64_KfS5_(ptr noalias nocapture noundef nonnull align 4 dereferenceable(16384) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(16384) %1, ptr nocapture noundef nonnull readonly align 4 dereferenceable(16384) %2) local_unnamed_addr #0 !dbg !8 {
  br label %4, !dbg !11

4:                                                ; preds = %3, %23
  %5 = phi i64 [ 0, %3 ], [ %24, %23 ]
  %6 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 0
  %7 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 8
  %8 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 16
  %9 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 24
  %10 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 32
  %11 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 40
  %12 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 48
  %13 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %5, i64 56
  %14 = load <8 x float>, ptr %6, align 4, !tbaa !12
  %15 = load <8 x float>, ptr %7, align 4, !tbaa !12
  %16 = load <8 x float>, ptr %8, align 4, !tbaa !12
  %17 = load <8 x float>, ptr %9, align 4, !tbaa !12
  %18 = load <8 x float>, ptr %10, align 4, !tbaa !12
  %19 = load <8 x float>, ptr %11, align 4, !tbaa !12
  %20 = load <8 x float>, ptr %12, align 4, !tbaa !12
  %21 = load <8 x float>, ptr %13, align 4, !tbaa !12
  br label %26, !dbg !16

22:                                               ; preds = %23
  ret void, !dbg !17

23:                                               ; preds = %26
  store <8 x float> %42, ptr %6, align 4, !dbg !18, !tbaa !12
  store <8 x float> %45, ptr %7, align 4, !dbg !18, !tbaa !12
  store <8 x float> %48, ptr %8, align 4, !dbg !18, !tbaa !12
  store <8 x float> %51, ptr %9, align 4, !dbg !18, !tbaa !12
  store <8 x float> %54, ptr %10, align 4, !dbg !18, !tbaa !12
  store <8 x float> %57, ptr %11, align 4, !dbg !18, !tbaa !12
  store <8 x float> %60, ptr %12, align 4, !dbg !18, !tbaa !12
  store <8 x float> %63, ptr %13, align 4, !dbg !18, !tbaa !12
  %24 = add nuw nsw i64 %5, 1, !dbg !19
  %25 = icmp eq i64 %24, 64, !dbg !20
  br i1 %25, label %22, label %4, !dbg !11, !llvm.loop !21

26:                                               ; preds = %26, %4
  %27 = phi <8 x float> [ %21, %4 ], [ %63, %26 ]
  %28 = phi <8 x float> [ %20, %4 ], [ %60, %26 ]
  %29 = phi <8 x float> [ %19, %4 ], [ %57, %26 ]
  %30 = phi <8 x float> [ %18, %4 ], [ %54, %26 ]
  %31 = phi <8 x float> [ %17, %4 ], [ %51, %26 ]
  %32 = phi <8 x float> [ %16, %4 ], [ %48, %26 ]
  %33 = phi <8 x float> [ %15, %4 ], [ %45, %26 ]
  %34 = phi <8 x float> [ %14, %4 ], [ %42, %26 ]
  %35 = phi i64 [ 0, %4 ], [ %64, %26 ]
  %36 = getelementptr inbounds [64 x [64 x float]], ptr %1, i64 0, i64 %5, i64 %35, !dbg !24
  %37 = load float, ptr %36, align 4, !dbg !24, !tbaa !12
  %38 = insertelement <8 x float> poison, float %37, i64 0, !dbg !25
  %39 = shufflevector <8 x float> %38, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !25
  %40 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 0, !dbg !26
  %41 = load <8 x float>, ptr %40, align 4, !dbg !26, !tbaa !12
  %42 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %41, <8 x float> %34), !dbg !18
  %43 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 8, !dbg !26
  %44 = load <8 x float>, ptr %43, align 4, !dbg !26, !tbaa !12
  %45 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %44, <8 x float> %33), !dbg !18
  %46 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 16, !dbg !26
  %47 = load <8 x float>, ptr %46, align 4, !dbg !26, !tbaa !12
  %48 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %47, <8 x float> %32), !dbg !18
  %49 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 24, !dbg !26
  %50 = load <8 x float>, ptr %49, align 4, !dbg !26, !tbaa !12
  %51 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %50, <8 x float> %31), !dbg !18
  %52 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 32, !dbg !26
  %53 = load <8 x float>, ptr %52, align 4, !dbg !26, !tbaa !12
  %54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %53, <8 x float> %30), !dbg !18
  %55 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 40, !dbg !26
  %56 = load <8 x float>, ptr %55, align 4, !dbg !26, !tbaa !12
  %57 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %56, <8 x float> %29), !dbg !18
  %58 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 48, !dbg !26
  %59 = load <8 x float>, ptr %58, align 4, !dbg !26, !tbaa !12
  %60 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %59, <8 x float> %28), !dbg !18
  %61 = getelementptr inbounds [64 x [64 x float]], ptr %2, i64 0, i64 %35, i64 56, !dbg !26
  %62 = load <8 x float>, ptr %61, align 4, !dbg !26, !tbaa !12
  %63 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %39, <8 x float> %62, <8 x float> %27), !dbg !18
  %64 = add nuw nsw i64 %35, 1, !dbg !27
  %65 = icmp eq i64 %64, 64, !dbg !28
  br i1 %65, label %23, label %26, !dbg !16, !llvm.loop !29
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n18_transposeRA64_A64_iRA64_A64_Ki(ptr noalias nocapture noundef nonnull writeonly align 4 dereferenceable(16384) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(16384) %1) local_unnamed_addr #0 !dbg !30 {
  br label %3, !dbg !31

3:                                                ; preds = %3, %2
  %4 = phi i64 [ 0, %2 ], [ %29, %3 ]
  %5 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 0, !dbg !32
  %6 = load <8 x i32>, ptr %5, align 4, !dbg !32, !tbaa !33
  %7 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %6, <8 x ptr> %7, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %8 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 8, !dbg !32
  %9 = load <8 x i32>, ptr %8, align 4, !dbg !32, !tbaa !33
  %10 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %9, <8 x ptr> %10, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %11 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 16, !dbg !32
  %12 = load <8 x i32>, ptr %11, align 4, !dbg !32, !tbaa !33
  %13 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 16, i64 17, i64 18, i64 19, i64 20, i64 21, i64 22, i64 23>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %12, <8 x ptr> %13, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %14 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 24, !dbg !32
  %15 = load <8 x i32>, ptr %14, align 4, !dbg !32, !tbaa !33
  %16 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 24, i64 25, i64 26, i64 27, i64 28, i64 29, i64 30, i64 31>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %15, <8 x ptr> %16, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %17 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 32, !dbg !32
  %18 = load <8 x i32>, ptr %17, align 4, !dbg !32, !tbaa !33
  %19 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 32, i64 33, i64 34, i64 35, i64 36, i64 37, i64 38, i64 39>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %18, <8 x ptr> %19, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %20 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 40, !dbg !32
  %21 = load <8 x i32>, ptr %20, align 4, !dbg !32, !tbaa !33
  %22 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 40, i64 41, i64 42, i64 43, i64 44, i64 45, i64 46, i64 47>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %21, <8 x ptr> %22, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %23 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 48, !dbg !32
  %24 = load <8 x i32>, ptr %23, align 4, !dbg !32, !tbaa !33
  %25 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 48, i64 49, i64 50, i64 51, i64 52, i64 53, i64 54, i64 55>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %24, <8 x ptr> %25, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %26 = getelementptr inbounds [64 x [64 x i32]], ptr %1, i64 0, i64 %4, i64 56, !dbg !32
  %27 = load <8 x i32>, ptr %26, align 4, !dbg !32, !tbaa !33
  %28 = getelementptr inbounds [64 x [64 x i32]], ptr %0, i64 0, <8 x i64> <i64 56, i64 57, i64 58, i64 59, i64 60, i64 61, i64 62, i64 63>, i64 %4, !dbg !32
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %27, <8 x ptr> %28, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !35, !tbaa !33
  %29 = add nuw nsw i64 %4, 1, !dbg !36
  %30 = icmp eq i64 %29, 64, !dbg !37
  br i1 %30, label %31, label %3, !dbg !31, !llvm.loop !38

31:                                               ; preds = %3
  ret void, !dbg !40
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12n18_stencil5PdPKdii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !41 {
  %5 = icmp sgt i32 %2, 2, !dbg !42
  %6 = icmp sgt i32 %3, 2
  %7 = and i1 %5, %6, !dbg !43
  br i1 %7, label %8, label %76, !dbg !43

8:                                                ; preds = %4
  %9 = add i32 %2, -1
  %10 = add nsw i32 %3, -1
  %11 = zext nneg i32 %3 to i64, !dbg !43
  %12 = zext nneg i32 %9 to i64, !dbg !42
  %13 = zext i32 %10 to i64
  %14 = add nsw i64 %13, -1, !dbg !43
  %15 = icmp ult i64 %14, 4
  %16 = and i64 %14, -4
  %17 = or disjoint i64 %16, 1
  %18 = icmp eq i64 %14, %16
  br label %19, !dbg !43

19:                                               ; preds = %8, %74
  %20 = phi i64 [ 1, %8 ], [ %24, %74 ]
  %21 = mul nsw i64 %20, %11
  %22 = add nsw i64 %20, -1
  %23 = mul nsw i64 %22, %11
  %24 = add nuw nsw i64 %20, 1, !dbg !44
  %25 = mul nsw i64 %24, %11
  %26 = getelementptr double, ptr %1, i64 %23, !dbg !45
  %27 = getelementptr double, ptr %1, i64 %25, !dbg !45
  br i1 %15, label %51, label %28, !dbg !45

28:                                               ; preds = %19, %28
  %29 = phi i64 [ %48, %28 ], [ 0, %19 ]
  %30 = or disjoint i64 %29, 1, !dbg !45
  %31 = add nuw nsw i64 %30, %21, !dbg !46
  %32 = getelementptr inbounds double, ptr %1, i64 %31, !dbg !47
  %33 = load <4 x double>, ptr %32, align 8, !dbg !47, !tbaa !48
  %34 = getelementptr double, ptr %26, i64 %30, !dbg !50
  %35 = load <4 x double>, ptr %34, align 8, !dbg !50, !tbaa !48
  %36 = fadd <4 x double> %33, %35, !dbg !51
  %37 = getelementptr double, ptr %27, i64 %30, !dbg !52
  %38 = load <4 x double>, ptr %37, align 8, !dbg !52, !tbaa !48
  %39 = fadd <4 x double> %36, %38, !dbg !53
  %40 = getelementptr double, ptr %32, i64 -1, !dbg !54
  %41 = load <4 x double>, ptr %40, align 8, !dbg !54, !tbaa !48
  %42 = fadd <4 x double> %39, %41, !dbg !55
  %43 = getelementptr double, ptr %32, i64 1, !dbg !56
  %44 = load <4 x double>, ptr %43, align 8, !dbg !56, !tbaa !48
  %45 = fadd <4 x double> %42, %44, !dbg !57
  %46 = fmul <4 x double> %45, <double 2.000000e-01, double 2.000000e-01, double 2.000000e-01, double 2.000000e-01>, !dbg !58
  %47 = getelementptr inbounds double, ptr %0, i64 %31, !dbg !59
  store <4 x double> %46, ptr %47, align 8, !dbg !60, !tbaa !48
  %48 = add nuw i64 %29, 4
  %49 = icmp eq i64 %48, %16
  br i1 %49, label %50, label %28, !llvm.loop !61

50:                                               ; preds = %28
  br i1 %18, label %74, label %51, !dbg !45

51:                                               ; preds = %19, %50
  %52 = phi i64 [ 1, %19 ], [ %17, %50 ]
  br label %53, !dbg !45

53:                                               ; preds = %51, %53
  %54 = phi i64 [ %72, %53 ], [ %52, %51 ]
  %55 = add nuw nsw i64 %54, %21, !dbg !46
  %56 = getelementptr inbounds double, ptr %1, i64 %55, !dbg !47
  %57 = load double, ptr %56, align 8, !dbg !47, !tbaa !48
  %58 = getelementptr double, ptr %26, i64 %54, !dbg !50
  %59 = load double, ptr %58, align 8, !dbg !50, !tbaa !48
  %60 = fadd double %57, %59, !dbg !51
  %61 = getelementptr double, ptr %27, i64 %54, !dbg !52
  %62 = load double, ptr %61, align 8, !dbg !52, !tbaa !48
  %63 = fadd double %60, %62, !dbg !53
  %64 = getelementptr double, ptr %56, i64 -1, !dbg !54
  %65 = load double, ptr %64, align 8, !dbg !54, !tbaa !48
  %66 = fadd double %63, %65, !dbg !55
  %67 = getelementptr double, ptr %56, i64 1, !dbg !56
  %68 = load double, ptr %67, align 8, !dbg !56, !tbaa !48
  %69 = fadd double %66, %68, !dbg !57
  %70 = fmul double %69, 2.000000e-01, !dbg !58
  %71 = getelementptr inbounds double, ptr %0, i64 %55, !dbg !59
  store double %70, ptr %71, align 8, !dbg !60, !tbaa !48
  %72 = add nuw nsw i64 %54, 1, !dbg !65
  %73 = icmp eq i64 %72, %13, !dbg !66
  br i1 %73, label %74, label %53, !dbg !45, !llvm.loop !67

74:                                               ; preds = %53, %50
  %75 = icmp eq i64 %24, %12, !dbg !42
  br i1 %75, label %76, label %19, !dbg !43, !llvm.loop !68

76:                                               ; preds = %74, %4
  ret void, !dbg !69
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12n18_row_sumsPlPKsii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !70 {
  %5 = icmp sgt i32 %2, 0, !dbg !71
  br i1 %5, label %6, label %50, !dbg !72

6:                                                ; preds = %4
  %7 = icmp sgt i32 %3, 0
  %8 = zext nneg i32 %2 to i64, !dbg !73
  br i1 %7, label %11, label %9, !dbg !74

9:                                                ; preds = %6
  %10 = shl nuw nsw i64 %8, 3, !dbg !72
  tail call void @llvm.memset.p0.i64(ptr align 8 %0, i8 0, i64 %10, i1 false), !dbg !75, !tbaa !76
  br label %50, !dbg !78

11:                                               ; preds = %6
  %12 = zext nneg i32 %3 to i64
  %13 = icmp ult i32 %3, 4
  %14 = and i64 %12, 2147483644
  %15 = icmp eq i64 %14, %12
  br label %16, !dbg !72

16:                                               ; preds = %11, %45
  %17 = phi i64 [ 0, %11 ], [ %48, %45 ]
  %18 = trunc i64 %17 to i32, !dbg !74
  %19 = mul i32 %18, %3, !dbg !74
  %20 = zext i32 %19 to i64, !dbg !74
  %21 = getelementptr i16, ptr %1, i64 %20, !dbg !74
  br i1 %13, label %33, label %22, !dbg !74

22:                                               ; preds = %16, %22
  %23 = phi i64 [ %29, %22 ], [ 0, %16 ], !dbg !79
  %24 = phi <4 x i64> [ %28, %22 ], [ zeroinitializer, %16 ]
  %25 = getelementptr i16, ptr %21, i64 %23, !dbg !80
  %26 = load <4 x i16>, ptr %25, align 2, !dbg !80, !tbaa !81
  %27 = sext <4 x i16> %26 to <4 x i64>, !dbg !80
  %28 = add <4 x i64> %24, %27, !dbg !83
  %29 = add nuw i64 %23, 4, !dbg !79
  %30 = icmp eq i64 %29, %14, !dbg !79
  br i1 %30, label %31, label %22, !dbg !79, !llvm.loop !84

31:                                               ; preds = %22
  %32 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %28), !dbg !74
  br i1 %15, label %45, label %33, !dbg !74

33:                                               ; preds = %16, %31
  %34 = phi i64 [ 0, %16 ], [ %14, %31 ]
  %35 = phi i64 [ 0, %16 ], [ %32, %31 ]
  br label %36, !dbg !74

36:                                               ; preds = %33, %36
  %37 = phi i64 [ %43, %36 ], [ %34, %33 ]
  %38 = phi i64 [ %42, %36 ], [ %35, %33 ]
  %39 = getelementptr i16, ptr %21, i64 %37, !dbg !80
  %40 = load i16, ptr %39, align 2, !dbg !80, !tbaa !81
  %41 = sext i16 %40 to i64, !dbg !80
  %42 = add nsw i64 %38, %41, !dbg !83
  %43 = add nuw nsw i64 %37, 1, !dbg !79
  %44 = icmp eq i64 %43, %12, !dbg !86
  br i1 %44, label %45, label %36, !dbg !74, !llvm.loop !87

45:                                               ; preds = %36, %31
  %46 = phi i64 [ %32, %31 ], [ %42, %36 ], !dbg !83
  %47 = getelementptr inbounds i64, ptr %0, i64 %17, !dbg !88
  store i64 %46, ptr %47, align 8, !dbg !75, !tbaa !76
  %48 = add nuw nsw i64 %17, 1, !dbg !89
  %49 = icmp eq i64 %48, %8, !dbg !71
  br i1 %49, label %50, label %16, !dbg !72, !llvm.loop !90

50:                                               ; preds = %45, %9, %4
  ret void, !dbg !78
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12n18_col_sumsPiPKiii(ptr noalias nocapture noundef %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !92 {
  %5 = icmp sgt i32 %3, 0, !dbg !93
  br i1 %5, label %6, label %46, !dbg !94

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !94
  %8 = shl nuw nsw i64 %7, 2, !dbg !94
  tail call void @llvm.memset.p0.i64(ptr align 4 %0, i8 0, i64 %8, i1 false), !dbg !95, !tbaa !33
  %9 = icmp sgt i32 %2, 0, !dbg !96
  br i1 %9, label %10, label %46, !dbg !97

10:                                               ; preds = %6
  %11 = zext nneg i32 %2 to i64, !dbg !96
  %12 = zext nneg i32 %3 to i64
  %13 = icmp ult i32 %3, 8
  %14 = and i64 %12, 2147483640
  %15 = icmp eq i64 %14, %12
  br label %16, !dbg !97

16:                                               ; preds = %10, %43
  %17 = phi i64 [ 0, %10 ], [ %44, %43 ]
  %18 = trunc i64 %17 to i32, !dbg !98
  %19 = mul i32 %18, %3, !dbg !98
  %20 = zext i32 %19 to i64, !dbg !98
  %21 = getelementptr i32, ptr %1, i64 %20, !dbg !98
  br i1 %13, label %32, label %22, !dbg !98

22:                                               ; preds = %16, %22
  %23 = phi i64 [ %29, %22 ], [ 0, %16 ], !dbg !99
  %24 = getelementptr i32, ptr %21, i64 %23, !dbg !100
  %25 = load <8 x i32>, ptr %24, align 4, !dbg !100, !tbaa !33
  %26 = getelementptr inbounds i32, ptr %0, i64 %23, !dbg !101
  %27 = load <8 x i32>, ptr %26, align 4, !dbg !102, !tbaa !33
  %28 = add nsw <8 x i32> %27, %25, !dbg !102
  store <8 x i32> %28, ptr %26, align 4, !dbg !102, !tbaa !33
  %29 = add nuw i64 %23, 8, !dbg !99
  %30 = icmp eq i64 %29, %14, !dbg !99
  br i1 %30, label %31, label %22, !dbg !99, !llvm.loop !103

31:                                               ; preds = %22
  br i1 %15, label %43, label %32, !dbg !98

32:                                               ; preds = %16, %31
  %33 = phi i64 [ 0, %16 ], [ %14, %31 ]
  br label %34, !dbg !98

34:                                               ; preds = %32, %34
  %35 = phi i64 [ %41, %34 ], [ %33, %32 ]
  %36 = getelementptr i32, ptr %21, i64 %35, !dbg !100
  %37 = load i32, ptr %36, align 4, !dbg !100, !tbaa !33
  %38 = getelementptr inbounds i32, ptr %0, i64 %35, !dbg !101
  %39 = load i32, ptr %38, align 4, !dbg !102, !tbaa !33
  %40 = add nsw i32 %39, %37, !dbg !102
  store i32 %40, ptr %38, align 4, !dbg !102, !tbaa !33
  %41 = add nuw nsw i64 %35, 1, !dbg !99
  %42 = icmp eq i64 %41, %12, !dbg !105
  br i1 %42, label %43, label %34, !dbg !98, !llvm.loop !106

43:                                               ; preds = %34, %31
  %44 = add nuw nsw i64 %17, 1, !dbg !107
  %45 = icmp eq i64 %44, %11, !dbg !96
  br i1 %45, label %46, label %16, !dbg !97, !llvm.loop !108

46:                                               ; preds = %43, %4, %6
  ret void, !dbg !109
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n18_triangularRA64_A64_ff(ptr nocapture noundef nonnull align 4 dereferenceable(16384) %0, float noundef %1) local_unnamed_addr #0 !dbg !110 {
  %3 = insertelement <8 x float> poison, float %1, i64 0
  %4 = shufflevector <8 x float> %3, <8 x float> poison, <8 x i32> zeroinitializer
  br label %5, !dbg !111

5:                                                ; preds = %2, %23
  %6 = phi i64 [ 0, %2 ], [ %24, %23 ]
  %7 = phi i64 [ 1, %2 ], [ %25, %23 ]
  %8 = icmp ult i64 %7, 8, !dbg !112
  br i1 %8, label %20, label %9, !dbg !112

9:                                                ; preds = %5
  %10 = and i64 %7, 9223372036854775800, !dbg !112
  br label %11, !dbg !112

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %16, %11 ], !dbg !113
  %13 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 %12, !dbg !114
  %14 = load <8 x float>, ptr %13, align 4, !dbg !115, !tbaa !12
  %15 = fmul <8 x float> %14, %4, !dbg !115
  store <8 x float> %15, ptr %13, align 4, !dbg !115, !tbaa !12
  %16 = add nuw i64 %12, 8, !dbg !113
  %17 = icmp eq i64 %16, %10, !dbg !113
  br i1 %17, label %18, label %11, !dbg !113, !llvm.loop !116

18:                                               ; preds = %11
  %19 = icmp eq i64 %7, %10, !dbg !112
  br i1 %19, label %23, label %20, !dbg !112

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %10, %18 ]
  br label %27, !dbg !112

22:                                               ; preds = %23
  ret void, !dbg !118

23:                                               ; preds = %27, %18
  %24 = add nuw nsw i64 %6, 1, !dbg !119
  %25 = add nuw nsw i64 %7, 1, !dbg !111
  %26 = icmp eq i64 %24, 64, !dbg !120
  br i1 %26, label %22, label %5, !dbg !111, !llvm.loop !121

27:                                               ; preds = %20, %27
  %28 = phi i64 [ %32, %27 ], [ %21, %20 ]
  %29 = getelementptr inbounds [64 x [64 x float]], ptr %0, i64 0, i64 %6, i64 %28, !dbg !114
  %30 = load float, ptr %29, align 4, !dbg !115, !tbaa !12
  %31 = fmul float %30, %1, !dbg !115
  store float %31, ptr %29, align 4, !dbg !115, !tbaa !12
  %32 = add nuw nsw i64 %28, 1, !dbg !113
  %33 = icmp eq i64 %32, %7, !dbg !122
  br i1 %33, label %23, label %27, !dbg !112, !llvm.loop !123
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(write)
declare void @llvm.masked.scatter.v8i32.v8p0(<8 x i32>, <8 x ptr>, i32 immarg, <8 x i1>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(write) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n18_nested_2d.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n18_matmul", scope: !1, file: !1, line: 6, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 3, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"float", !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !DILocation(line: 9, column: 5, scope: !8)
!17 = !DILocation(line: 13, column: 1, scope: !8)
!18 = !DILocation(line: 11, column: 45, scope: !8)
!19 = !DILocation(line: 8, column: 28, scope: !8)
!20 = !DILocation(line: 8, column: 21, scope: !8)
!21 = distinct !{!21, !11, !22, !23}
!22 = !DILocation(line: 12, column: 5, scope: !8)
!23 = !{!"llvm.loop.mustprogress"}
!24 = !DILocation(line: 10, column: 19, scope: !8)
!25 = !DILocation(line: 11, column: 7, scope: !8)
!26 = !DILocation(line: 11, column: 54, scope: !8)
!27 = !DILocation(line: 9, column: 30, scope: !8)
!28 = !DILocation(line: 9, column: 23, scope: !8)
!29 = distinct !{!29, !16, !22, !23}
!30 = distinct !DISubprogram(name: "n18_transpose", scope: !1, file: !1, line: 15, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 17, column: 3, scope: !30)
!32 = !DILocation(line: 18, column: 45, scope: !30)
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !14, i64 0}
!35 = !DILocation(line: 18, column: 43, scope: !30)
!36 = !DILocation(line: 17, column: 28, scope: !30)
!37 = !DILocation(line: 17, column: 21, scope: !30)
!38 = distinct !{!38, !31, !39, !23}
!39 = !DILocation(line: 18, column: 51, scope: !30)
!40 = !DILocation(line: 19, column: 1, scope: !30)
!41 = distinct !DISubprogram(name: "n18_stencil5", scope: !1, file: !1, line: 21, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 23, column: 21, scope: !41)
!43 = !DILocation(line: 23, column: 3, scope: !41)
!44 = !DILocation(line: 23, column: 33, scope: !41)
!45 = !DILocation(line: 24, column: 5, scope: !41)
!46 = !DILocation(line: 25, column: 46, scope: !41)
!47 = !DILocation(line: 25, column: 34, scope: !41)
!48 = !{!49, !49, i64 0}
!49 = !{!"double", !14, i64 0}
!50 = !DILocation(line: 25, column: 53, scope: !41)
!51 = !DILocation(line: 25, column: 51, scope: !41)
!52 = !DILocation(line: 26, column: 34, scope: !41)
!53 = !DILocation(line: 25, column: 76, scope: !41)
!54 = !DILocation(line: 26, column: 59, scope: !41)
!55 = !DILocation(line: 26, column: 57, scope: !41)
!56 = !DILocation(line: 27, column: 34, scope: !41)
!57 = !DILocation(line: 26, column: 80, scope: !41)
!58 = !DILocation(line: 25, column: 31, scope: !41)
!59 = !DILocation(line: 25, column: 7, scope: !41)
!60 = !DILocation(line: 25, column: 25, scope: !41)
!61 = distinct !{!61, !45, !62, !23, !63, !64}
!62 = !DILocation(line: 27, column: 54, scope: !41)
!63 = !{!"llvm.loop.isvectorized", i32 1}
!64 = !{!"llvm.loop.unroll.runtime.disable"}
!65 = !DILocation(line: 24, column: 35, scope: !41)
!66 = !DILocation(line: 24, column: 23, scope: !41)
!67 = distinct !{!67, !45, !62, !23, !64, !63}
!68 = distinct !{!68, !43, !62, !23}
!69 = !DILocation(line: 28, column: 1, scope: !41)
!70 = distinct !DISubprogram(name: "n18_row_sums", scope: !1, file: !1, line: 30, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = !DILocation(line: 32, column: 21, scope: !70)
!72 = !DILocation(line: 32, column: 3, scope: !70)
!73 = !DILocation(line: 32, scope: !70)
!74 = !DILocation(line: 34, column: 5, scope: !70)
!75 = !DILocation(line: 35, column: 10, scope: !70)
!76 = !{!77, !77, i64 0}
!77 = !{!"long", !14, i64 0}
!78 = !DILocation(line: 37, column: 1, scope: !70)
!79 = !DILocation(line: 34, column: 31, scope: !70)
!80 = !DILocation(line: 34, column: 41, scope: !70)
!81 = !{!82, !82, i64 0}
!82 = !{!"short", !14, i64 0}
!83 = !DILocation(line: 34, column: 38, scope: !70)
!84 = distinct !{!84, !74, !85, !23, !63, !64}
!85 = !DILocation(line: 34, column: 55, scope: !70)
!86 = !DILocation(line: 34, column: 23, scope: !70)
!87 = distinct !{!87, !74, !85, !23, !64, !63}
!88 = !DILocation(line: 35, column: 5, scope: !70)
!89 = !DILocation(line: 32, column: 29, scope: !70)
!90 = distinct !{!90, !72, !91, !23}
!91 = !DILocation(line: 36, column: 3, scope: !70)
!92 = distinct !DISubprogram(name: "n18_col_sums", scope: !1, file: !1, line: 39, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DILocation(line: 41, column: 21, scope: !92)
!94 = !DILocation(line: 41, column: 3, scope: !92)
!95 = !DILocation(line: 41, column: 39, scope: !92)
!96 = !DILocation(line: 42, column: 21, scope: !92)
!97 = !DILocation(line: 42, column: 3, scope: !92)
!98 = !DILocation(line: 43, column: 5, scope: !92)
!99 = !DILocation(line: 43, column: 31, scope: !92)
!100 = !DILocation(line: 43, column: 44, scope: !92)
!101 = !DILocation(line: 43, column: 36, scope: !92)
!102 = !DILocation(line: 43, column: 41, scope: !92)
!103 = distinct !{!103, !98, !104, !23, !63, !64}
!104 = !DILocation(line: 43, column: 58, scope: !92)
!105 = !DILocation(line: 43, column: 23, scope: !92)
!106 = distinct !{!106, !98, !104, !23, !64, !63}
!107 = !DILocation(line: 42, column: 29, scope: !92)
!108 = distinct !{!108, !97, !104, !23}
!109 = !DILocation(line: 44, column: 1, scope: !92)
!110 = distinct !DISubprogram(name: "n18_triangular", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!111 = !DILocation(line: 48, column: 3, scope: !110)
!112 = !DILocation(line: 49, column: 5, scope: !110)
!113 = !DILocation(line: 49, column: 29, scope: !110)
!114 = !DILocation(line: 49, column: 34, scope: !110)
!115 = !DILocation(line: 49, column: 42, scope: !110)
!116 = distinct !{!116, !112, !117, !23, !63, !64}
!117 = !DILocation(line: 49, column: 45, scope: !110)
!118 = !DILocation(line: 50, column: 1, scope: !110)
!119 = !DILocation(line: 48, column: 28, scope: !110)
!120 = !DILocation(line: 48, column: 21, scope: !110)
!121 = distinct !{!121, !111, !117, !23}
!122 = !DILocation(line: 49, column: 23, scope: !110)
!123 = distinct !{!123, !112, !117, !23, !64, !63}
