; ModuleID = 'n08_masked_ops.cpp'
source_filename = "n08_masked_ops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n08_masked_storePiPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %23, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = icmp ult i32 %2, 8, !dbg !12
  br i1 %7, label %21, label %8, !dbg !12

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !12
  br label %10, !dbg !12

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !13
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !14
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !14, !tbaa !15
  %14 = icmp sgt <8 x i32> %13, zeroinitializer, !dbg !19
  %15 = shl nuw nsw <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !20
  %16 = getelementptr i32, ptr %0, i64 %11, !dbg !21
  tail call void @llvm.masked.store.v8i32.p0(<8 x i32> %15, ptr %16, i32 4, <8 x i1> %14), !dbg !22, !tbaa !15
  %17 = add nuw i64 %11, 8, !dbg !13
  %18 = icmp eq i64 %17, %9, !dbg !13
  br i1 %18, label %19, label %10, !dbg !13, !llvm.loop !23

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !12
  br i1 %20, label %23, label %21, !dbg !12

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !12

23:                                               ; preds = %32, %19, %3
  ret void, !dbg !28

24:                                               ; preds = %21, %32
  %25 = phi i64 [ %33, %32 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !14
  %27 = load i32, ptr %26, align 4, !dbg !14, !tbaa !15
  %28 = icmp sgt i32 %27, 0, !dbg !19
  br i1 %28, label %29, label %32, !dbg !14

29:                                               ; preds = %24
  %30 = shl nuw nsw i32 %27, 1, !dbg !20
  %31 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !21
  store i32 %30, ptr %31, align 4, !dbg !22, !tbaa !15
  br label %32, !dbg !21

32:                                               ; preds = %24, %29
  %33 = add nuw nsw i64 %25, 1, !dbg !13
  %34 = icmp eq i64 %33, %6, !dbg !11
  br i1 %34, label %23, label %24, !dbg !12, !llvm.loop !29
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n08_masked_loadPfPKfS1_PKhi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, ptr noalias nocapture noundef readonly %3, i32 noundef %4) local_unnamed_addr #0 !dbg !30 {
  %6 = icmp sgt i32 %4, 0, !dbg !31
  br i1 %6, label %7, label %30, !dbg !32

7:                                                ; preds = %5
  %8 = zext nneg i32 %4 to i64, !dbg !31
  %9 = icmp ult i32 %4, 8, !dbg !32
  br i1 %9, label %28, label %10, !dbg !32

10:                                               ; preds = %7
  %11 = and i64 %8, 2147483640, !dbg !32
  br label %12, !dbg !32

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %24, %12 ], !dbg !33
  %14 = getelementptr inbounds i8, ptr %3, i64 %13, !dbg !34
  %15 = load <8 x i8>, ptr %14, align 1, !dbg !34, !tbaa !35
  %16 = icmp ne <8 x i8> %15, zeroinitializer, !dbg !34
  %17 = getelementptr float, ptr %1, i64 %13, !dbg !36
  %18 = tail call <8 x float> @llvm.masked.load.v8f32.p0(ptr %17, i32 4, <8 x i1> %16, <8 x float> poison), !dbg !36, !tbaa !37
  %19 = getelementptr float, ptr %2, i64 %13, !dbg !39
  %20 = tail call <8 x float> @llvm.masked.load.v8f32.p0(ptr %19, i32 4, <8 x i1> %16, <8 x float> poison), !dbg !39, !tbaa !37
  %21 = fadd <8 x float> %18, %20, !dbg !40
  %22 = select <8 x i1> %16, <8 x float> %21, <8 x float> zeroinitializer, !dbg !34
  %23 = getelementptr inbounds float, ptr %0, i64 %13, !dbg !41
  store <8 x float> %22, ptr %23, align 4, !dbg !42, !tbaa !37
  %24 = add nuw i64 %13, 8, !dbg !33
  %25 = icmp eq i64 %24, %11, !dbg !33
  br i1 %25, label %26, label %12, !dbg !33, !llvm.loop !43

26:                                               ; preds = %12
  %27 = icmp eq i64 %11, %8, !dbg !32
  br i1 %27, label %30, label %28, !dbg !32

28:                                               ; preds = %7, %26
  %29 = phi i64 [ 0, %7 ], [ %11, %26 ]
  br label %31, !dbg !32

30:                                               ; preds = %42, %26, %5
  ret void, !dbg !45

31:                                               ; preds = %28, %42
  %32 = phi i64 [ %45, %42 ], [ %29, %28 ]
  %33 = getelementptr inbounds i8, ptr %3, i64 %32, !dbg !34
  %34 = load i8, ptr %33, align 1, !dbg !34, !tbaa !35
  %35 = icmp eq i8 %34, 0, !dbg !34
  br i1 %35, label %42, label %36, !dbg !34

36:                                               ; preds = %31
  %37 = getelementptr inbounds float, ptr %1, i64 %32, !dbg !36
  %38 = load float, ptr %37, align 4, !dbg !36, !tbaa !37
  %39 = getelementptr inbounds float, ptr %2, i64 %32, !dbg !39
  %40 = load float, ptr %39, align 4, !dbg !39, !tbaa !37
  %41 = fadd float %38, %40, !dbg !40
  br label %42, !dbg !34

42:                                               ; preds = %31, %36
  %43 = phi float [ %41, %36 ], [ 0.000000e+00, %31 ], !dbg !34
  %44 = getelementptr inbounds float, ptr %0, i64 %32, !dbg !41
  store float %43, ptr %44, align 4, !dbg !42, !tbaa !37
  %45 = add nuw nsw i64 %32, 1, !dbg !33
  %46 = icmp eq i64 %45, %8, !dbg !31
  br i1 %46, label %30, label %31, !dbg !32, !llvm.loop !46
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z12n08_cond_sumPKlPKii(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #1 !dbg !47 {
  %4 = icmp sgt i32 %2, 0, !dbg !48
  br i1 %4, label %5, label %27, !dbg !49

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !48
  %7 = icmp ult i32 %2, 4, !dbg !49
  br i1 %7, label %24, label %8, !dbg !49

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !49
  br label %10, !dbg !49

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %19, %10 ], !dbg !50
  %12 = phi <4 x i64> [ zeroinitializer, %8 ], [ %18, %10 ]
  %13 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !51
  %14 = load <4 x i32>, ptr %13, align 4, !dbg !51, !tbaa !15
  %15 = trunc <4 x i32> %14 to <4 x i1>, !dbg !51
  %16 = getelementptr i64, ptr %0, i64 %11, !dbg !52
  %17 = tail call <4 x i64> @llvm.masked.load.v4i64.p0(ptr %16, i32 8, <4 x i1> %15, <4 x i64> zeroinitializer), !dbg !52, !tbaa !53
  %18 = add <4 x i64> %12, %17, !dbg !55
  %19 = add nuw i64 %11, 4, !dbg !50
  %20 = icmp eq i64 %19, %9, !dbg !50
  br i1 %20, label %21, label %10, !dbg !50, !llvm.loop !56

21:                                               ; preds = %10
  %22 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %18), !dbg !49
  %23 = icmp eq i64 %9, %6, !dbg !49
  br i1 %23, label %27, label %24, !dbg !49

24:                                               ; preds = %5, %21
  %25 = phi i64 [ 0, %5 ], [ %9, %21 ]
  %26 = phi i64 [ 0, %5 ], [ %22, %21 ]
  br label %29, !dbg !49

27:                                               ; preds = %40, %21, %3
  %28 = phi i64 [ 0, %3 ], [ %22, %21 ], [ %41, %40 ], !dbg !55
  ret i64 %28, !dbg !58

29:                                               ; preds = %24, %40
  %30 = phi i64 [ %42, %40 ], [ %25, %24 ]
  %31 = phi i64 [ %41, %40 ], [ %26, %24 ]
  %32 = getelementptr inbounds i32, ptr %1, i64 %30, !dbg !51
  %33 = load i32, ptr %32, align 4, !dbg !51, !tbaa !15
  %34 = and i32 %33, 1, !dbg !59
  %35 = icmp eq i32 %34, 0, !dbg !51
  br i1 %35, label %40, label %36, !dbg !51

36:                                               ; preds = %29
  %37 = getelementptr inbounds i64, ptr %0, i64 %30, !dbg !52
  %38 = load i64, ptr %37, align 8, !dbg !52, !tbaa !53
  %39 = add nsw i64 %38, %31, !dbg !60
  br label %40, !dbg !61

40:                                               ; preds = %29, %36
  %41 = phi i64 [ %39, %36 ], [ %31, %29 ], !dbg !55
  %42 = add nuw nsw i64 %30, 1, !dbg !50
  %43 = icmp eq i64 %42, %6, !dbg !48
  br i1 %43, label %27, label %29, !dbg !49, !llvm.loop !62
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12n08_cond_divPiPKiS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !63 {
  %5 = icmp sgt i32 %3, 0, !dbg !64
  br i1 %5, label %6, label %89, !dbg !65

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !64
  %8 = icmp ult i32 %3, 8, !dbg !65
  br i1 %8, label %87, label %9, !dbg !65

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !65
  br label %11, !dbg !65

11:                                               ; preds = %80, %9
  %12 = phi i64 [ 0, %9 ], [ %83, %80 ], !dbg !66
  %13 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !67
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !67, !tbaa !15
  %15 = icmp ne <8 x i32> %14, zeroinitializer, !dbg !68
  %16 = getelementptr i32, ptr %1, i64 %12, !dbg !69
  %17 = tail call <8 x i32> @llvm.masked.load.v8i32.p0(ptr %16, i32 4, <8 x i1> %15, <8 x i32> poison), !dbg !69, !tbaa !15
  %18 = extractelement <8 x i1> %15, i64 0, !dbg !69
  br i1 %18, label %19, label %24, !dbg !65

19:                                               ; preds = %11
  %20 = extractelement <8 x i32> %17, i64 0, !dbg !70
  %21 = extractelement <8 x i32> %14, i64 0, !dbg !70
  %22 = sdiv i32 %20, %21, !dbg !70
  %23 = insertelement <8 x i32> poison, i32 %22, i64 0, !dbg !70
  br label %24, !dbg !69

24:                                               ; preds = %19, %11
  %25 = phi <8 x i32> [ poison, %11 ], [ %23, %19 ], !dbg !70
  %26 = extractelement <8 x i1> %15, i64 1, !dbg !70
  br i1 %26, label %27, label %32, !dbg !70

27:                                               ; preds = %24
  %28 = extractelement <8 x i32> %17, i64 1, !dbg !70
  %29 = extractelement <8 x i32> %14, i64 1, !dbg !70
  %30 = sdiv i32 %28, %29, !dbg !70
  %31 = insertelement <8 x i32> %25, i32 %30, i64 1, !dbg !70
  br label %32, !dbg !70

32:                                               ; preds = %27, %24
  %33 = phi <8 x i32> [ %25, %24 ], [ %31, %27 ], !dbg !70
  %34 = extractelement <8 x i1> %15, i64 2, !dbg !70
  br i1 %34, label %35, label %40, !dbg !70

35:                                               ; preds = %32
  %36 = extractelement <8 x i32> %17, i64 2, !dbg !70
  %37 = extractelement <8 x i32> %14, i64 2, !dbg !70
  %38 = sdiv i32 %36, %37, !dbg !70
  %39 = insertelement <8 x i32> %33, i32 %38, i64 2, !dbg !70
  br label %40, !dbg !70

40:                                               ; preds = %35, %32
  %41 = phi <8 x i32> [ %33, %32 ], [ %39, %35 ], !dbg !70
  %42 = extractelement <8 x i1> %15, i64 3, !dbg !70
  br i1 %42, label %43, label %48, !dbg !70

43:                                               ; preds = %40
  %44 = extractelement <8 x i32> %17, i64 3, !dbg !70
  %45 = extractelement <8 x i32> %14, i64 3, !dbg !70
  %46 = sdiv i32 %44, %45, !dbg !70
  %47 = insertelement <8 x i32> %41, i32 %46, i64 3, !dbg !70
  br label %48, !dbg !70

48:                                               ; preds = %43, %40
  %49 = phi <8 x i32> [ %41, %40 ], [ %47, %43 ], !dbg !70
  %50 = extractelement <8 x i1> %15, i64 4, !dbg !70
  br i1 %50, label %51, label %56, !dbg !70

51:                                               ; preds = %48
  %52 = extractelement <8 x i32> %17, i64 4, !dbg !70
  %53 = extractelement <8 x i32> %14, i64 4, !dbg !70
  %54 = sdiv i32 %52, %53, !dbg !70
  %55 = insertelement <8 x i32> %49, i32 %54, i64 4, !dbg !70
  br label %56, !dbg !70

56:                                               ; preds = %51, %48
  %57 = phi <8 x i32> [ %49, %48 ], [ %55, %51 ], !dbg !70
  %58 = extractelement <8 x i1> %15, i64 5, !dbg !70
  br i1 %58, label %59, label %64, !dbg !70

59:                                               ; preds = %56
  %60 = extractelement <8 x i32> %17, i64 5, !dbg !70
  %61 = extractelement <8 x i32> %14, i64 5, !dbg !70
  %62 = sdiv i32 %60, %61, !dbg !70
  %63 = insertelement <8 x i32> %57, i32 %62, i64 5, !dbg !70
  br label %64, !dbg !70

64:                                               ; preds = %59, %56
  %65 = phi <8 x i32> [ %57, %56 ], [ %63, %59 ], !dbg !70
  %66 = extractelement <8 x i1> %15, i64 6, !dbg !70
  br i1 %66, label %67, label %72, !dbg !70

67:                                               ; preds = %64
  %68 = extractelement <8 x i32> %17, i64 6, !dbg !70
  %69 = extractelement <8 x i32> %14, i64 6, !dbg !70
  %70 = sdiv i32 %68, %69, !dbg !70
  %71 = insertelement <8 x i32> %65, i32 %70, i64 6, !dbg !70
  br label %72, !dbg !70

72:                                               ; preds = %67, %64
  %73 = phi <8 x i32> [ %65, %64 ], [ %71, %67 ], !dbg !70
  %74 = extractelement <8 x i1> %15, i64 7, !dbg !70
  br i1 %74, label %75, label %80, !dbg !70

75:                                               ; preds = %72
  %76 = extractelement <8 x i32> %17, i64 7, !dbg !70
  %77 = extractelement <8 x i32> %14, i64 7, !dbg !70
  %78 = sdiv i32 %76, %77, !dbg !70
  %79 = insertelement <8 x i32> %73, i32 %78, i64 7, !dbg !70
  br label %80, !dbg !70

80:                                               ; preds = %75, %72
  %81 = phi <8 x i32> [ %73, %72 ], [ %79, %75 ], !dbg !70
  %82 = getelementptr i32, ptr %0, i64 %12, !dbg !71
  tail call void @llvm.masked.store.v8i32.p0(<8 x i32> %81, ptr %82, i32 4, <8 x i1> %15), !dbg !72, !tbaa !15
  %83 = add nuw i64 %12, 8, !dbg !66
  %84 = icmp eq i64 %83, %10, !dbg !66
  br i1 %84, label %85, label %11, !dbg !66, !llvm.loop !73

85:                                               ; preds = %80
  %86 = icmp eq i64 %10, %7, !dbg !65
  br i1 %86, label %89, label %87, !dbg !65

87:                                               ; preds = %6, %85
  %88 = phi i64 [ 0, %6 ], [ %10, %85 ]
  br label %90, !dbg !65

89:                                               ; preds = %100, %85, %4
  ret void, !dbg !75

90:                                               ; preds = %87, %100
  %91 = phi i64 [ %101, %100 ], [ %88, %87 ]
  %92 = getelementptr inbounds i32, ptr %2, i64 %91, !dbg !67
  %93 = load i32, ptr %92, align 4, !dbg !67, !tbaa !15
  %94 = icmp eq i32 %93, 0, !dbg !68
  br i1 %94, label %100, label %95, !dbg !67

95:                                               ; preds = %90
  %96 = getelementptr inbounds i32, ptr %1, i64 %91, !dbg !69
  %97 = load i32, ptr %96, align 4, !dbg !69, !tbaa !15
  %98 = sdiv i32 %97, %93, !dbg !70
  %99 = getelementptr inbounds i32, ptr %0, i64 %91, !dbg !71
  store i32 %98, ptr %99, align 4, !dbg !72, !tbaa !15
  br label %100, !dbg !71

100:                                              ; preds = %90, %95
  %101 = add nuw nsw i64 %91, 1, !dbg !66
  %102 = icmp eq i64 %101, %7, !dbg !64
  br i1 %102, label %89, label %90, !dbg !65, !llvm.loop !76
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n08_select_chainPsPKsssi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i16 noundef signext %2, i16 noundef signext %3, i32 noundef %4) local_unnamed_addr #0 !dbg !77 {
  %6 = icmp sgt i32 %4, 0, !dbg !78
  br i1 %6, label %7, label %54, !dbg !79

7:                                                ; preds = %5
  %8 = zext nneg i32 %4 to i64, !dbg !78
  %9 = icmp ult i32 %4, 8, !dbg !79
  br i1 %9, label %52, label %10, !dbg !79

10:                                               ; preds = %7
  %11 = icmp ult i32 %4, 16, !dbg !79
  br i1 %11, label %33, label %12, !dbg !79

12:                                               ; preds = %10
  %13 = and i64 %8, 2147483632, !dbg !79
  %14 = insertelement <16 x i16> poison, i16 %2, i64 0, !dbg !79
  %15 = shufflevector <16 x i16> %14, <16 x i16> poison, <16 x i32> zeroinitializer, !dbg !79
  %16 = insertelement <16 x i16> poison, i16 %3, i64 0, !dbg !79
  %17 = shufflevector <16 x i16> %16, <16 x i16> poison, <16 x i32> zeroinitializer, !dbg !79
  br label %18, !dbg !79

18:                                               ; preds = %18, %12
  %19 = phi i64 [ 0, %12 ], [ %26, %18 ], !dbg !80
  %20 = getelementptr inbounds i16, ptr %1, i64 %19, !dbg !81
  %21 = load <16 x i16>, ptr %20, align 2, !dbg !81, !tbaa !82
  %22 = icmp slt <16 x i16> %21, %15, !dbg !84
  %23 = tail call <16 x i16> @llvm.smin.v16i16(<16 x i16> %21, <16 x i16> %17), !dbg !85
  %24 = select <16 x i1> %22, <16 x i16> %15, <16 x i16> %23, !dbg !85
  %25 = getelementptr inbounds i16, ptr %0, i64 %19, !dbg !86
  store <16 x i16> %24, ptr %25, align 2, !dbg !87, !tbaa !82
  %26 = add nuw i64 %19, 16, !dbg !80
  %27 = icmp eq i64 %26, %13, !dbg !80
  br i1 %27, label %28, label %18, !dbg !80, !llvm.loop !88

28:                                               ; preds = %18
  %29 = icmp eq i64 %13, %8, !dbg !79
  br i1 %29, label %54, label %30, !dbg !79

30:                                               ; preds = %28
  %31 = and i64 %8, 8, !dbg !79
  %32 = icmp eq i64 %31, 0, !dbg !79
  br i1 %32, label %52, label %33, !dbg !79

33:                                               ; preds = %10, %30
  %34 = phi i64 [ %13, %30 ], [ 0, %10 ]
  %35 = and i64 %8, 2147483640, !dbg !79
  %36 = insertelement <8 x i16> poison, i16 %2, i64 0, !dbg !79
  %37 = shufflevector <8 x i16> %36, <8 x i16> poison, <8 x i32> zeroinitializer, !dbg !79
  %38 = insertelement <8 x i16> poison, i16 %3, i64 0, !dbg !79
  %39 = shufflevector <8 x i16> %38, <8 x i16> poison, <8 x i32> zeroinitializer, !dbg !79
  br label %40, !dbg !79

40:                                               ; preds = %40, %33
  %41 = phi i64 [ %34, %33 ], [ %48, %40 ], !dbg !80
  %42 = getelementptr inbounds i16, ptr %1, i64 %41, !dbg !81
  %43 = load <8 x i16>, ptr %42, align 2, !dbg !81, !tbaa !82
  %44 = icmp slt <8 x i16> %43, %37, !dbg !84
  %45 = tail call <8 x i16> @llvm.smin.v8i16(<8 x i16> %43, <8 x i16> %39), !dbg !85
  %46 = select <8 x i1> %44, <8 x i16> %37, <8 x i16> %45, !dbg !85
  %47 = getelementptr inbounds i16, ptr %0, i64 %41, !dbg !86
  store <8 x i16> %46, ptr %47, align 2, !dbg !87, !tbaa !82
  %48 = add nuw i64 %41, 8, !dbg !80
  %49 = icmp eq i64 %48, %35, !dbg !80
  br i1 %49, label %50, label %40, !dbg !80, !llvm.loop !90

50:                                               ; preds = %40
  %51 = icmp eq i64 %35, %8, !dbg !79
  br i1 %51, label %54, label %52, !dbg !79

52:                                               ; preds = %7, %30, %50
  %53 = phi i64 [ 0, %7 ], [ %13, %30 ], [ %35, %50 ]
  br label %55, !dbg !79

54:                                               ; preds = %55, %28, %50, %5
  ret void, !dbg !91

55:                                               ; preds = %52, %55
  %56 = phi i64 [ %63, %55 ], [ %53, %52 ]
  %57 = getelementptr inbounds i16, ptr %1, i64 %56, !dbg !81
  %58 = load i16, ptr %57, align 2, !dbg !81, !tbaa !82
  %59 = icmp slt i16 %58, %2, !dbg !84
  %60 = tail call i16 @llvm.smin.i16(i16 %58, i16 %3), !dbg !85
  %61 = select i1 %59, i16 %2, i16 %60, !dbg !85
  %62 = getelementptr inbounds i16, ptr %0, i64 %56, !dbg !86
  store i16 %61, ptr %62, align 2, !dbg !87, !tbaa !82
  %63 = add nuw nsw i64 %56, 1, !dbg !80
  %64 = icmp eq i64 %63, %8, !dbg !78
  br i1 %64, label %54, label %55, !dbg !79, !llvm.loop !92
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z12n08_count_ifPKddi(ptr nocapture noundef readonly %0, double noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !93 {
  %4 = icmp sgt i32 %2, 0, !dbg !94
  br i1 %4, label %5, label %28, !dbg !95

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !94
  %7 = icmp ult i32 %2, 4, !dbg !95
  br i1 %7, label %25, label %8, !dbg !95

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !95
  %10 = insertelement <4 x double> poison, double %1, i64 0, !dbg !95
  %11 = shufflevector <4 x double> %10, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !95
  br label %12, !dbg !95

12:                                               ; preds = %12, %8
  %13 = phi i64 [ 0, %8 ], [ %20, %12 ], !dbg !96
  %14 = phi <4 x i32> [ zeroinitializer, %8 ], [ %19, %12 ]
  %15 = getelementptr inbounds double, ptr %0, i64 %13, !dbg !97
  %16 = load <4 x double>, ptr %15, align 8, !dbg !97, !tbaa !98
  %17 = fcmp ogt <4 x double> %16, %11, !dbg !100
  %18 = zext <4 x i1> %17 to <4 x i32>, !dbg !97
  %19 = add <4 x i32> %14, %18, !dbg !101
  %20 = add nuw i64 %13, 4, !dbg !96
  %21 = icmp eq i64 %20, %9, !dbg !96
  br i1 %21, label %22, label %12, !dbg !96, !llvm.loop !102

22:                                               ; preds = %12
  %23 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %19), !dbg !95
  %24 = icmp eq i64 %9, %6, !dbg !95
  br i1 %24, label %28, label %25, !dbg !95

25:                                               ; preds = %5, %22
  %26 = phi i64 [ 0, %5 ], [ %9, %22 ]
  %27 = phi i32 [ 0, %5 ], [ %23, %22 ]
  br label %30, !dbg !95

28:                                               ; preds = %30, %22, %3
  %29 = phi i32 [ 0, %3 ], [ %23, %22 ], [ %37, %30 ], !dbg !104
  ret i32 %29, !dbg !105

30:                                               ; preds = %25, %30
  %31 = phi i64 [ %38, %30 ], [ %26, %25 ]
  %32 = phi i32 [ %37, %30 ], [ %27, %25 ]
  %33 = getelementptr inbounds double, ptr %0, i64 %31, !dbg !97
  %34 = load double, ptr %33, align 8, !dbg !97, !tbaa !98
  %35 = fcmp ogt double %34, %1, !dbg !100
  %36 = zext i1 %35 to i32, !dbg !97
  %37 = add nuw nsw i32 %32, %36, !dbg !101
  %38 = add nuw nsw i64 %31, 1, !dbg !96
  %39 = icmp eq i64 %38, %6, !dbg !94
  br i1 %39, label %28, label %30, !dbg !95, !llvm.loop !106
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.smin.i16(i16, i16) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.masked.store.v8i32.p0(<8 x i32>, ptr nocapture, i32 immarg, <8 x i1>) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <8 x float> @llvm.masked.load.v8f32.p0(ptr nocapture, i32 immarg, <8 x i1>, <8 x float>) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <4 x i64> @llvm.masked.load.v4i64.p0(ptr nocapture, i32 immarg, <4 x i1>, <4 x i64>) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <8 x i32> @llvm.masked.load.v8i32.p0(ptr nocapture, i32 immarg, <8 x i1>, <8 x i32>) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.smin.v16i16(<16 x i16>, <16 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.smin.v8i16(<8 x i16>, <8 x i16>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n08_masked_ops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n08_masked_store", scope: !1, file: !1, line: 4, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 21, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 6, column: 26, scope: !8)
!14 = !DILocation(line: 7, column: 9, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 7, column: 14, scope: !8)
!20 = !DILocation(line: 7, column: 31, scope: !8)
!21 = !DILocation(line: 7, column: 19, scope: !8)
!22 = !DILocation(line: 7, column: 24, scope: !8)
!23 = distinct !{!23, !12, !24, !25, !26, !27}
!24 = !DILocation(line: 7, column: 33, scope: !8)
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{!"llvm.loop.isvectorized", i32 1}
!27 = !{!"llvm.loop.unroll.runtime.disable"}
!28 = !DILocation(line: 8, column: 1, scope: !8)
!29 = distinct !{!29, !12, !24, !25, !27, !26}
!30 = distinct !DISubprogram(name: "n08_masked_load", scope: !1, file: !1, line: 10, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 13, column: 21, scope: !30)
!32 = !DILocation(line: 13, column: 3, scope: !30)
!33 = !DILocation(line: 13, column: 26, scope: !30)
!34 = !DILocation(line: 14, column: 12, scope: !30)
!35 = !{!17, !17, i64 0}
!36 = !DILocation(line: 14, column: 19, scope: !30)
!37 = !{!38, !38, i64 0}
!38 = !{!"float", !17, i64 0}
!39 = !DILocation(line: 14, column: 26, scope: !30)
!40 = !DILocation(line: 14, column: 24, scope: !30)
!41 = !DILocation(line: 14, column: 5, scope: !30)
!42 = !DILocation(line: 14, column: 10, scope: !30)
!43 = distinct !{!43, !32, !44, !25, !26, !27}
!44 = !DILocation(line: 14, column: 33, scope: !30)
!45 = !DILocation(line: 15, column: 1, scope: !30)
!46 = distinct !{!46, !32, !44, !25, !27, !26}
!47 = distinct !DISubprogram(name: "n08_cond_sum", scope: !1, file: !1, line: 17, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DILocation(line: 20, column: 21, scope: !47)
!49 = !DILocation(line: 20, column: 3, scope: !47)
!50 = !DILocation(line: 20, column: 26, scope: !47)
!51 = !DILocation(line: 21, column: 9, scope: !47)
!52 = !DILocation(line: 21, column: 24, scope: !47)
!53 = !{!54, !54, i64 0}
!54 = !{!"long", !17, i64 0}
!55 = !DILocation(line: 0, scope: !47)
!56 = distinct !{!56, !49, !57, !25, !26, !27}
!57 = !DILocation(line: 21, column: 27, scope: !47)
!58 = !DILocation(line: 22, column: 3, scope: !47)
!59 = !DILocation(line: 21, column: 14, scope: !47)
!60 = !DILocation(line: 21, column: 21, scope: !47)
!61 = !DILocation(line: 21, column: 19, scope: !47)
!62 = distinct !{!62, !49, !57, !25, !27, !26}
!63 = distinct !DISubprogram(name: "n08_cond_div", scope: !1, file: !1, line: 25, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = !DILocation(line: 28, column: 21, scope: !63)
!65 = !DILocation(line: 28, column: 3, scope: !63)
!66 = !DILocation(line: 28, column: 26, scope: !63)
!67 = !DILocation(line: 29, column: 9, scope: !63)
!68 = !DILocation(line: 29, column: 14, scope: !63)
!69 = !DILocation(line: 29, column: 27, scope: !63)
!70 = !DILocation(line: 29, column: 32, scope: !63)
!71 = !DILocation(line: 29, column: 20, scope: !63)
!72 = !DILocation(line: 29, column: 25, scope: !63)
!73 = distinct !{!73, !65, !74, !25, !26, !27}
!74 = !DILocation(line: 29, column: 37, scope: !63)
!75 = !DILocation(line: 30, column: 1, scope: !63)
!76 = distinct !{!76, !65, !74, !25, !27, !26}
!77 = distinct !DISubprogram(name: "n08_select_chain", scope: !1, file: !1, line: 32, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!78 = !DILocation(line: 34, column: 21, scope: !77)
!79 = !DILocation(line: 34, column: 3, scope: !77)
!80 = !DILocation(line: 34, column: 26, scope: !77)
!81 = !DILocation(line: 35, column: 17, scope: !77)
!82 = !{!83, !83, i64 0}
!83 = !{!"short", !17, i64 0}
!84 = !DILocation(line: 36, column: 11, scope: !77)
!85 = !DILocation(line: 36, column: 9, scope: !77)
!86 = !DILocation(line: 38, column: 5, scope: !77)
!87 = !DILocation(line: 38, column: 10, scope: !77)
!88 = distinct !{!88, !79, !89, !25, !26, !27}
!89 = !DILocation(line: 39, column: 3, scope: !77)
!90 = distinct !{!90, !79, !89, !25, !26, !27}
!91 = !DILocation(line: 40, column: 1, scope: !77)
!92 = distinct !{!92, !79, !89, !25, !27, !26}
!93 = distinct !DISubprogram(name: "n08_count_if", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = !DILocation(line: 44, column: 21, scope: !93)
!95 = !DILocation(line: 44, column: 3, scope: !93)
!96 = !DILocation(line: 44, column: 26, scope: !93)
!97 = !DILocation(line: 44, column: 36, scope: !93)
!98 = !{!99, !99, i64 0}
!99 = !{!"double", !17, i64 0}
!100 = !DILocation(line: 44, column: 41, scope: !93)
!101 = !DILocation(line: 44, column: 33, scope: !93)
!102 = distinct !{!102, !95, !103, !25, !26, !27}
!103 = !DILocation(line: 44, column: 43, scope: !93)
!104 = !DILocation(line: 0, scope: !93)
!105 = !DILocation(line: 45, column: 3, scope: !93)
!106 = distinct !{!106, !95, !103, !25, !27, !26}
