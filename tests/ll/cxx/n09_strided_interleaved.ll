; ModuleID = 'n09_strided_interleaved.cpp'
source_filename = "n09_strided_interleaved.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z17n09_deinterleave2PfS_PKfi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef writeonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = icmp sgt i32 %3, 0, !dbg !11
  br i1 %5, label %6, label %26, !dbg !12

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !11
  %8 = icmp ult i32 %3, 8, !dbg !12
  br i1 %8, label %24, label %9, !dbg !12

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !12
  br label %11, !dbg !12

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %20, %11 ], !dbg !13
  %13 = shl nuw nsw i64 %12, 1, !dbg !14
  %14 = getelementptr inbounds float, ptr %2, i64 %13, !dbg !15
  %15 = load <16 x float>, ptr %14, align 4, !dbg !15, !tbaa !16
  %16 = shufflevector <16 x float> %15, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>, !dbg !15
  %17 = shufflevector <16 x float> %15, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>, !dbg !15
  %18 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !20
  store <8 x float> %16, ptr %18, align 4, !dbg !21, !tbaa !16
  %19 = getelementptr inbounds float, ptr %1, i64 %12, !dbg !22
  store <8 x float> %17, ptr %19, align 4, !dbg !23, !tbaa !16
  %20 = add nuw i64 %12, 8, !dbg !13
  %21 = icmp eq i64 %20, %10, !dbg !13
  br i1 %21, label %22, label %11, !dbg !13, !llvm.loop !24

22:                                               ; preds = %11
  %23 = icmp eq i64 %10, %7, !dbg !12
  br i1 %23, label %26, label %24, !dbg !12

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !12

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !29

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %37, %27 ], [ %25, %24 ]
  %29 = shl nuw nsw i64 %28, 1, !dbg !14
  %30 = getelementptr inbounds float, ptr %2, i64 %29, !dbg !15
  %31 = load float, ptr %30, align 4, !dbg !15, !tbaa !16
  %32 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !20
  store float %31, ptr %32, align 4, !dbg !21, !tbaa !16
  %33 = or disjoint i64 %29, 1, !dbg !30
  %34 = getelementptr inbounds float, ptr %2, i64 %33, !dbg !31
  %35 = load float, ptr %34, align 4, !dbg !31, !tbaa !16
  %36 = getelementptr inbounds float, ptr %1, i64 %28, !dbg !22
  store float %35, ptr %36, align 4, !dbg !23, !tbaa !16
  %37 = add nuw nsw i64 %28, 1, !dbg !13
  %38 = icmp eq i64 %37, %7, !dbg !11
  br i1 %38, label %26, label %27, !dbg !12, !llvm.loop !32
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n09_rgb_to_grayPhPKhi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !33 {
  %4 = icmp sgt i32 %2, 0, !dbg !34
  br i1 %4, label %5, label %66, !dbg !35

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !34
  %7 = icmp ult i32 %2, 16, !dbg !35
  br i1 %7, label %64, label %8, !dbg !35

8:                                                ; preds = %5
  %9 = icmp ult i32 %2, 32, !dbg !35
  br i1 %9, label %38, label %10, !dbg !35

10:                                               ; preds = %8
  %11 = and i64 %6, 2147483616, !dbg !35
  br label %12, !dbg !35

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %31, %12 ], !dbg !36
  %14 = mul nuw nsw i64 %13, 3, !dbg !37
  %15 = getelementptr inbounds i8, ptr %1, i64 %14, !dbg !38
  %16 = load <96 x i8>, ptr %15, align 1, !dbg !38, !tbaa !39
  %17 = shufflevector <96 x i8> %16, <96 x i8> poison, <32 x i32> <i32 0, i32 3, i32 6, i32 9, i32 12, i32 15, i32 18, i32 21, i32 24, i32 27, i32 30, i32 33, i32 36, i32 39, i32 42, i32 45, i32 48, i32 51, i32 54, i32 57, i32 60, i32 63, i32 66, i32 69, i32 72, i32 75, i32 78, i32 81, i32 84, i32 87, i32 90, i32 93>, !dbg !38
  %18 = shufflevector <96 x i8> %16, <96 x i8> poison, <32 x i32> <i32 1, i32 4, i32 7, i32 10, i32 13, i32 16, i32 19, i32 22, i32 25, i32 28, i32 31, i32 34, i32 37, i32 40, i32 43, i32 46, i32 49, i32 52, i32 55, i32 58, i32 61, i32 64, i32 67, i32 70, i32 73, i32 76, i32 79, i32 82, i32 85, i32 88, i32 91, i32 94>, !dbg !38
  %19 = shufflevector <96 x i8> %16, <96 x i8> poison, <32 x i32> <i32 2, i32 5, i32 8, i32 11, i32 14, i32 17, i32 20, i32 23, i32 26, i32 29, i32 32, i32 35, i32 38, i32 41, i32 44, i32 47, i32 50, i32 53, i32 56, i32 59, i32 62, i32 65, i32 68, i32 71, i32 74, i32 77, i32 80, i32 83, i32 86, i32 89, i32 92, i32 95>, !dbg !38
  %20 = zext <32 x i8> %17 to <32 x i32>, !dbg !38
  %21 = zext <32 x i8> %18 to <32 x i32>, !dbg !40
  %22 = zext <32 x i8> %19 to <32 x i32>, !dbg !41
  %23 = mul nuw nsw <32 x i32> %20, <i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77>, !dbg !42
  %24 = mul nuw nsw <32 x i32> %21, <i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150>, !dbg !43
  %25 = add nuw nsw <32 x i32> %24, %23, !dbg !44
  %26 = mul nuw nsw <32 x i32> %22, <i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29>, !dbg !45
  %27 = add nuw nsw <32 x i32> %25, %26, !dbg !46
  %28 = lshr <32 x i32> %27, <i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8>, !dbg !47
  %29 = trunc <32 x i32> %28 to <32 x i8>, !dbg !48
  %30 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !49
  store <32 x i8> %29, ptr %30, align 1, !dbg !50, !tbaa !39
  %31 = add nuw i64 %13, 32, !dbg !36
  %32 = icmp eq i64 %31, %11, !dbg !36
  br i1 %32, label %33, label %12, !dbg !36, !llvm.loop !51

33:                                               ; preds = %12
  %34 = icmp eq i64 %11, %6, !dbg !35
  br i1 %34, label %66, label %35, !dbg !35

35:                                               ; preds = %33
  %36 = and i64 %6, 16, !dbg !35
  %37 = icmp eq i64 %36, 0, !dbg !35
  br i1 %37, label %64, label %38, !dbg !35

38:                                               ; preds = %8, %35
  %39 = phi i64 [ %11, %35 ], [ 0, %8 ]
  %40 = and i64 %6, 2147483632, !dbg !35
  br label %41, !dbg !35

41:                                               ; preds = %41, %38
  %42 = phi i64 [ %39, %38 ], [ %60, %41 ], !dbg !36
  %43 = mul nuw nsw i64 %42, 3, !dbg !37
  %44 = getelementptr inbounds i8, ptr %1, i64 %43, !dbg !38
  %45 = load <48 x i8>, ptr %44, align 1, !dbg !38, !tbaa !39
  %46 = shufflevector <48 x i8> %45, <48 x i8> poison, <16 x i32> <i32 0, i32 3, i32 6, i32 9, i32 12, i32 15, i32 18, i32 21, i32 24, i32 27, i32 30, i32 33, i32 36, i32 39, i32 42, i32 45>, !dbg !38
  %47 = shufflevector <48 x i8> %45, <48 x i8> poison, <16 x i32> <i32 1, i32 4, i32 7, i32 10, i32 13, i32 16, i32 19, i32 22, i32 25, i32 28, i32 31, i32 34, i32 37, i32 40, i32 43, i32 46>, !dbg !38
  %48 = shufflevector <48 x i8> %45, <48 x i8> poison, <16 x i32> <i32 2, i32 5, i32 8, i32 11, i32 14, i32 17, i32 20, i32 23, i32 26, i32 29, i32 32, i32 35, i32 38, i32 41, i32 44, i32 47>, !dbg !38
  %49 = zext <16 x i8> %46 to <16 x i32>, !dbg !38
  %50 = zext <16 x i8> %47 to <16 x i32>, !dbg !40
  %51 = zext <16 x i8> %48 to <16 x i32>, !dbg !41
  %52 = mul nuw nsw <16 x i32> %49, <i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77, i32 77>, !dbg !42
  %53 = mul nuw nsw <16 x i32> %50, <i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150, i32 150>, !dbg !43
  %54 = add nuw nsw <16 x i32> %53, %52, !dbg !44
  %55 = mul nuw nsw <16 x i32> %51, <i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29, i32 29>, !dbg !45
  %56 = add nuw nsw <16 x i32> %54, %55, !dbg !46
  %57 = lshr <16 x i32> %56, <i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8>, !dbg !47
  %58 = trunc <16 x i32> %57 to <16 x i8>, !dbg !48
  %59 = getelementptr inbounds i8, ptr %0, i64 %42, !dbg !49
  store <16 x i8> %58, ptr %59, align 1, !dbg !50, !tbaa !39
  %60 = add nuw i64 %42, 16, !dbg !36
  %61 = icmp eq i64 %60, %40, !dbg !36
  br i1 %61, label %62, label %41, !dbg !36, !llvm.loop !53

62:                                               ; preds = %41
  %63 = icmp eq i64 %40, %6, !dbg !35
  br i1 %63, label %66, label %64, !dbg !35

64:                                               ; preds = %5, %35, %62
  %65 = phi i64 [ 0, %5 ], [ %11, %35 ], [ %40, %62 ]
  br label %67, !dbg !35

66:                                               ; preds = %67, %33, %62, %3
  ret void, !dbg !54

67:                                               ; preds = %64, %67
  %68 = phi i64 [ %87, %67 ], [ %65, %64 ]
  %69 = mul nuw nsw i64 %68, 3, !dbg !37
  %70 = getelementptr inbounds i8, ptr %1, i64 %69, !dbg !38
  %71 = load i8, ptr %70, align 1, !dbg !38, !tbaa !39
  %72 = zext i8 %71 to i32, !dbg !38
  %73 = getelementptr i8, ptr %70, i64 1, !dbg !40
  %74 = load i8, ptr %73, align 1, !dbg !40, !tbaa !39
  %75 = zext i8 %74 to i32, !dbg !40
  %76 = getelementptr i8, ptr %70, i64 2, !dbg !41
  %77 = load i8, ptr %76, align 1, !dbg !41, !tbaa !39
  %78 = zext i8 %77 to i32, !dbg !41
  %79 = mul nuw nsw i32 %72, 77, !dbg !42
  %80 = mul nuw nsw i32 %75, 150, !dbg !43
  %81 = add nuw nsw i32 %80, %79, !dbg !44
  %82 = mul nuw nsw i32 %78, 29, !dbg !45
  %83 = add nuw nsw i32 %81, %82, !dbg !46
  %84 = lshr i32 %83, 8, !dbg !47
  %85 = trunc i32 %84 to i8, !dbg !48
  %86 = getelementptr inbounds i8, ptr %0, i64 %68, !dbg !49
  store i8 %85, ptr %86, align 1, !dbg !50, !tbaa !39
  %87 = add nuw nsw i64 %68, 1, !dbg !36
  %88 = icmp eq i64 %87, %6, !dbg !34
  br i1 %88, label %66, label %67, !dbg !35, !llvm.loop !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n09_rgba_premulPhi(ptr noalias nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !56 {
  %3 = icmp sgt i32 %1, 0, !dbg !57
  br i1 %3, label %4, label %308, !dbg !58

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !57
  %6 = icmp ult i32 %1, 8, !dbg !58
  br i1 %6, label %306, label %7, !dbg !58

7:                                                ; preds = %4
  %8 = icmp ult i32 %1, 16, !dbg !58
  br i1 %8, label %193, label %9, !dbg !58

9:                                                ; preds = %7
  %10 = and i64 %5, 2147483632, !dbg !58
  %11 = getelementptr i8, ptr %0, i64 -3, !dbg !58
  br label %12, !dbg !58

12:                                               ; preds = %12, %9
  %13 = phi i64 [ 0, %9 ], [ %185, %12 ], !dbg !59
  %14 = phi <16 x i64> [ <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7, i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, %9 ], [ %186, %12 ]
  %15 = shl nsw <16 x i64> %14, <i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2>, !dbg !60
  %16 = extractelement <16 x i64> %15, i64 0, !dbg !61
  %17 = or disjoint i64 %16, 3, !dbg !61
  %18 = getelementptr i8, ptr %11, i64 %17, !dbg !62
  %19 = load <64 x i8>, ptr %18, align 1, !dbg !62, !tbaa !39
  %20 = shufflevector <64 x i8> %19, <64 x i8> poison, <16 x i32> <i32 0, i32 4, i32 8, i32 12, i32 16, i32 20, i32 24, i32 28, i32 32, i32 36, i32 40, i32 44, i32 48, i32 52, i32 56, i32 60>, !dbg !62
  %21 = shufflevector <64 x i8> %19, <64 x i8> poison, <16 x i32> <i32 1, i32 5, i32 9, i32 13, i32 17, i32 21, i32 25, i32 29, i32 33, i32 37, i32 41, i32 45, i32 49, i32 53, i32 57, i32 61>, !dbg !62
  %22 = shufflevector <64 x i8> %19, <64 x i8> poison, <16 x i32> <i32 2, i32 6, i32 10, i32 14, i32 18, i32 22, i32 26, i32 30, i32 34, i32 38, i32 42, i32 46, i32 50, i32 54, i32 58, i32 62>, !dbg !62
  %23 = shufflevector <64 x i8> %19, <64 x i8> poison, <16 x i32> <i32 3, i32 7, i32 11, i32 15, i32 19, i32 23, i32 27, i32 31, i32 35, i32 39, i32 43, i32 47, i32 51, i32 55, i32 59, i32 63>, !dbg !62
  %24 = zext <16 x i8> %23 to <16 x i32>, !dbg !62
  %25 = getelementptr inbounds i8, ptr %0, i64 %16, !dbg !63
  %26 = extractelement <16 x i64> %15, i64 1, !dbg !63
  %27 = getelementptr inbounds i8, ptr %0, i64 %26, !dbg !63
  %28 = extractelement <16 x i64> %15, i64 2, !dbg !63
  %29 = getelementptr inbounds i8, ptr %0, i64 %28, !dbg !63
  %30 = extractelement <16 x i64> %15, i64 3, !dbg !63
  %31 = getelementptr inbounds i8, ptr %0, i64 %30, !dbg !63
  %32 = extractelement <16 x i64> %15, i64 4, !dbg !63
  %33 = getelementptr inbounds i8, ptr %0, i64 %32, !dbg !63
  %34 = extractelement <16 x i64> %15, i64 5, !dbg !63
  %35 = getelementptr inbounds i8, ptr %0, i64 %34, !dbg !63
  %36 = extractelement <16 x i64> %15, i64 6, !dbg !63
  %37 = getelementptr inbounds i8, ptr %0, i64 %36, !dbg !63
  %38 = extractelement <16 x i64> %15, i64 7, !dbg !63
  %39 = getelementptr inbounds i8, ptr %0, i64 %38, !dbg !63
  %40 = extractelement <16 x i64> %15, i64 8, !dbg !63
  %41 = getelementptr inbounds i8, ptr %0, i64 %40, !dbg !63
  %42 = extractelement <16 x i64> %15, i64 9, !dbg !63
  %43 = getelementptr inbounds i8, ptr %0, i64 %42, !dbg !63
  %44 = extractelement <16 x i64> %15, i64 10, !dbg !63
  %45 = getelementptr inbounds i8, ptr %0, i64 %44, !dbg !63
  %46 = extractelement <16 x i64> %15, i64 11, !dbg !63
  %47 = getelementptr inbounds i8, ptr %0, i64 %46, !dbg !63
  %48 = extractelement <16 x i64> %15, i64 12, !dbg !63
  %49 = getelementptr inbounds i8, ptr %0, i64 %48, !dbg !63
  %50 = extractelement <16 x i64> %15, i64 13, !dbg !63
  %51 = getelementptr inbounds i8, ptr %0, i64 %50, !dbg !63
  %52 = extractelement <16 x i64> %15, i64 14, !dbg !63
  %53 = getelementptr inbounds i8, ptr %0, i64 %52, !dbg !63
  %54 = extractelement <16 x i64> %15, i64 15, !dbg !63
  %55 = getelementptr inbounds i8, ptr %0, i64 %54, !dbg !63
  %56 = zext <16 x i8> %20 to <16 x i32>, !dbg !63
  %57 = mul nuw nsw <16 x i32> %56, %24, !dbg !64
  %58 = trunc <16 x i32> %57 to <16 x i16>, !dbg !65
  %59 = udiv <16 x i16> %58, <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>, !dbg !65
  %60 = trunc <16 x i16> %59 to <16 x i8>, !dbg !63
  %61 = extractelement <16 x i8> %60, i64 0, !dbg !66
  store i8 %61, ptr %25, align 1, !dbg !66, !tbaa !39
  %62 = extractelement <16 x i8> %60, i64 1, !dbg !66
  store i8 %62, ptr %27, align 1, !dbg !66, !tbaa !39
  %63 = extractelement <16 x i8> %60, i64 2, !dbg !66
  store i8 %63, ptr %29, align 1, !dbg !66, !tbaa !39
  %64 = extractelement <16 x i8> %60, i64 3, !dbg !66
  store i8 %64, ptr %31, align 1, !dbg !66, !tbaa !39
  %65 = extractelement <16 x i8> %60, i64 4, !dbg !66
  store i8 %65, ptr %33, align 1, !dbg !66, !tbaa !39
  %66 = extractelement <16 x i8> %60, i64 5, !dbg !66
  store i8 %66, ptr %35, align 1, !dbg !66, !tbaa !39
  %67 = extractelement <16 x i8> %60, i64 6, !dbg !66
  store i8 %67, ptr %37, align 1, !dbg !66, !tbaa !39
  %68 = extractelement <16 x i8> %60, i64 7, !dbg !66
  store i8 %68, ptr %39, align 1, !dbg !66, !tbaa !39
  %69 = extractelement <16 x i8> %60, i64 8, !dbg !66
  store i8 %69, ptr %41, align 1, !dbg !66, !tbaa !39
  %70 = extractelement <16 x i8> %60, i64 9, !dbg !66
  store i8 %70, ptr %43, align 1, !dbg !66, !tbaa !39
  %71 = extractelement <16 x i8> %60, i64 10, !dbg !66
  store i8 %71, ptr %45, align 1, !dbg !66, !tbaa !39
  %72 = extractelement <16 x i8> %60, i64 11, !dbg !66
  store i8 %72, ptr %47, align 1, !dbg !66, !tbaa !39
  %73 = extractelement <16 x i8> %60, i64 12, !dbg !66
  store i8 %73, ptr %49, align 1, !dbg !66, !tbaa !39
  %74 = extractelement <16 x i8> %60, i64 13, !dbg !66
  store i8 %74, ptr %51, align 1, !dbg !66, !tbaa !39
  %75 = extractelement <16 x i8> %60, i64 14, !dbg !66
  store i8 %75, ptr %53, align 1, !dbg !66, !tbaa !39
  %76 = extractelement <16 x i8> %60, i64 15, !dbg !66
  store i8 %76, ptr %55, align 1, !dbg !66, !tbaa !39
  %77 = or disjoint <16 x i64> %15, <i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1>, !dbg !67
  %78 = extractelement <16 x i64> %77, i64 0, !dbg !68
  %79 = getelementptr inbounds i8, ptr %0, i64 %78, !dbg !68
  %80 = extractelement <16 x i64> %77, i64 1, !dbg !68
  %81 = getelementptr inbounds i8, ptr %0, i64 %80, !dbg !68
  %82 = extractelement <16 x i64> %77, i64 2, !dbg !68
  %83 = getelementptr inbounds i8, ptr %0, i64 %82, !dbg !68
  %84 = extractelement <16 x i64> %77, i64 3, !dbg !68
  %85 = getelementptr inbounds i8, ptr %0, i64 %84, !dbg !68
  %86 = extractelement <16 x i64> %77, i64 4, !dbg !68
  %87 = getelementptr inbounds i8, ptr %0, i64 %86, !dbg !68
  %88 = extractelement <16 x i64> %77, i64 5, !dbg !68
  %89 = getelementptr inbounds i8, ptr %0, i64 %88, !dbg !68
  %90 = extractelement <16 x i64> %77, i64 6, !dbg !68
  %91 = getelementptr inbounds i8, ptr %0, i64 %90, !dbg !68
  %92 = extractelement <16 x i64> %77, i64 7, !dbg !68
  %93 = getelementptr inbounds i8, ptr %0, i64 %92, !dbg !68
  %94 = extractelement <16 x i64> %77, i64 8, !dbg !68
  %95 = getelementptr inbounds i8, ptr %0, i64 %94, !dbg !68
  %96 = extractelement <16 x i64> %77, i64 9, !dbg !68
  %97 = getelementptr inbounds i8, ptr %0, i64 %96, !dbg !68
  %98 = extractelement <16 x i64> %77, i64 10, !dbg !68
  %99 = getelementptr inbounds i8, ptr %0, i64 %98, !dbg !68
  %100 = extractelement <16 x i64> %77, i64 11, !dbg !68
  %101 = getelementptr inbounds i8, ptr %0, i64 %100, !dbg !68
  %102 = extractelement <16 x i64> %77, i64 12, !dbg !68
  %103 = getelementptr inbounds i8, ptr %0, i64 %102, !dbg !68
  %104 = extractelement <16 x i64> %77, i64 13, !dbg !68
  %105 = getelementptr inbounds i8, ptr %0, i64 %104, !dbg !68
  %106 = extractelement <16 x i64> %77, i64 14, !dbg !68
  %107 = getelementptr inbounds i8, ptr %0, i64 %106, !dbg !68
  %108 = extractelement <16 x i64> %77, i64 15, !dbg !68
  %109 = getelementptr inbounds i8, ptr %0, i64 %108, !dbg !68
  %110 = zext <16 x i8> %21 to <16 x i32>, !dbg !68
  %111 = mul nuw nsw <16 x i32> %110, %24, !dbg !69
  %112 = trunc <16 x i32> %111 to <16 x i16>, !dbg !70
  %113 = udiv <16 x i16> %112, <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>, !dbg !70
  %114 = trunc <16 x i16> %113 to <16 x i8>, !dbg !68
  %115 = extractelement <16 x i8> %114, i64 0, !dbg !71
  store i8 %115, ptr %79, align 1, !dbg !71, !tbaa !39
  %116 = extractelement <16 x i8> %114, i64 1, !dbg !71
  store i8 %116, ptr %81, align 1, !dbg !71, !tbaa !39
  %117 = extractelement <16 x i8> %114, i64 2, !dbg !71
  store i8 %117, ptr %83, align 1, !dbg !71, !tbaa !39
  %118 = extractelement <16 x i8> %114, i64 3, !dbg !71
  store i8 %118, ptr %85, align 1, !dbg !71, !tbaa !39
  %119 = extractelement <16 x i8> %114, i64 4, !dbg !71
  store i8 %119, ptr %87, align 1, !dbg !71, !tbaa !39
  %120 = extractelement <16 x i8> %114, i64 5, !dbg !71
  store i8 %120, ptr %89, align 1, !dbg !71, !tbaa !39
  %121 = extractelement <16 x i8> %114, i64 6, !dbg !71
  store i8 %121, ptr %91, align 1, !dbg !71, !tbaa !39
  %122 = extractelement <16 x i8> %114, i64 7, !dbg !71
  store i8 %122, ptr %93, align 1, !dbg !71, !tbaa !39
  %123 = extractelement <16 x i8> %114, i64 8, !dbg !71
  store i8 %123, ptr %95, align 1, !dbg !71, !tbaa !39
  %124 = extractelement <16 x i8> %114, i64 9, !dbg !71
  store i8 %124, ptr %97, align 1, !dbg !71, !tbaa !39
  %125 = extractelement <16 x i8> %114, i64 10, !dbg !71
  store i8 %125, ptr %99, align 1, !dbg !71, !tbaa !39
  %126 = extractelement <16 x i8> %114, i64 11, !dbg !71
  store i8 %126, ptr %101, align 1, !dbg !71, !tbaa !39
  %127 = extractelement <16 x i8> %114, i64 12, !dbg !71
  store i8 %127, ptr %103, align 1, !dbg !71, !tbaa !39
  %128 = extractelement <16 x i8> %114, i64 13, !dbg !71
  store i8 %128, ptr %105, align 1, !dbg !71, !tbaa !39
  %129 = extractelement <16 x i8> %114, i64 14, !dbg !71
  store i8 %129, ptr %107, align 1, !dbg !71, !tbaa !39
  %130 = extractelement <16 x i8> %114, i64 15, !dbg !71
  store i8 %130, ptr %109, align 1, !dbg !71, !tbaa !39
  %131 = or disjoint <16 x i64> %15, <i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2>, !dbg !72
  %132 = extractelement <16 x i64> %131, i64 0, !dbg !73
  %133 = getelementptr inbounds i8, ptr %0, i64 %132, !dbg !73
  %134 = extractelement <16 x i64> %131, i64 1, !dbg !73
  %135 = getelementptr inbounds i8, ptr %0, i64 %134, !dbg !73
  %136 = extractelement <16 x i64> %131, i64 2, !dbg !73
  %137 = getelementptr inbounds i8, ptr %0, i64 %136, !dbg !73
  %138 = extractelement <16 x i64> %131, i64 3, !dbg !73
  %139 = getelementptr inbounds i8, ptr %0, i64 %138, !dbg !73
  %140 = extractelement <16 x i64> %131, i64 4, !dbg !73
  %141 = getelementptr inbounds i8, ptr %0, i64 %140, !dbg !73
  %142 = extractelement <16 x i64> %131, i64 5, !dbg !73
  %143 = getelementptr inbounds i8, ptr %0, i64 %142, !dbg !73
  %144 = extractelement <16 x i64> %131, i64 6, !dbg !73
  %145 = getelementptr inbounds i8, ptr %0, i64 %144, !dbg !73
  %146 = extractelement <16 x i64> %131, i64 7, !dbg !73
  %147 = getelementptr inbounds i8, ptr %0, i64 %146, !dbg !73
  %148 = extractelement <16 x i64> %131, i64 8, !dbg !73
  %149 = getelementptr inbounds i8, ptr %0, i64 %148, !dbg !73
  %150 = extractelement <16 x i64> %131, i64 9, !dbg !73
  %151 = getelementptr inbounds i8, ptr %0, i64 %150, !dbg !73
  %152 = extractelement <16 x i64> %131, i64 10, !dbg !73
  %153 = getelementptr inbounds i8, ptr %0, i64 %152, !dbg !73
  %154 = extractelement <16 x i64> %131, i64 11, !dbg !73
  %155 = getelementptr inbounds i8, ptr %0, i64 %154, !dbg !73
  %156 = extractelement <16 x i64> %131, i64 12, !dbg !73
  %157 = getelementptr inbounds i8, ptr %0, i64 %156, !dbg !73
  %158 = extractelement <16 x i64> %131, i64 13, !dbg !73
  %159 = getelementptr inbounds i8, ptr %0, i64 %158, !dbg !73
  %160 = extractelement <16 x i64> %131, i64 14, !dbg !73
  %161 = getelementptr inbounds i8, ptr %0, i64 %160, !dbg !73
  %162 = extractelement <16 x i64> %131, i64 15, !dbg !73
  %163 = getelementptr inbounds i8, ptr %0, i64 %162, !dbg !73
  %164 = zext <16 x i8> %22 to <16 x i32>, !dbg !73
  %165 = mul nuw nsw <16 x i32> %164, %24, !dbg !74
  %166 = trunc <16 x i32> %165 to <16 x i16>, !dbg !75
  %167 = udiv <16 x i16> %166, <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>, !dbg !75
  %168 = trunc <16 x i16> %167 to <16 x i8>, !dbg !73
  %169 = extractelement <16 x i8> %168, i64 0, !dbg !76
  store i8 %169, ptr %133, align 1, !dbg !76, !tbaa !39
  %170 = extractelement <16 x i8> %168, i64 1, !dbg !76
  store i8 %170, ptr %135, align 1, !dbg !76, !tbaa !39
  %171 = extractelement <16 x i8> %168, i64 2, !dbg !76
  store i8 %171, ptr %137, align 1, !dbg !76, !tbaa !39
  %172 = extractelement <16 x i8> %168, i64 3, !dbg !76
  store i8 %172, ptr %139, align 1, !dbg !76, !tbaa !39
  %173 = extractelement <16 x i8> %168, i64 4, !dbg !76
  store i8 %173, ptr %141, align 1, !dbg !76, !tbaa !39
  %174 = extractelement <16 x i8> %168, i64 5, !dbg !76
  store i8 %174, ptr %143, align 1, !dbg !76, !tbaa !39
  %175 = extractelement <16 x i8> %168, i64 6, !dbg !76
  store i8 %175, ptr %145, align 1, !dbg !76, !tbaa !39
  %176 = extractelement <16 x i8> %168, i64 7, !dbg !76
  store i8 %176, ptr %147, align 1, !dbg !76, !tbaa !39
  %177 = extractelement <16 x i8> %168, i64 8, !dbg !76
  store i8 %177, ptr %149, align 1, !dbg !76, !tbaa !39
  %178 = extractelement <16 x i8> %168, i64 9, !dbg !76
  store i8 %178, ptr %151, align 1, !dbg !76, !tbaa !39
  %179 = extractelement <16 x i8> %168, i64 10, !dbg !76
  store i8 %179, ptr %153, align 1, !dbg !76, !tbaa !39
  %180 = extractelement <16 x i8> %168, i64 11, !dbg !76
  store i8 %180, ptr %155, align 1, !dbg !76, !tbaa !39
  %181 = extractelement <16 x i8> %168, i64 12, !dbg !76
  store i8 %181, ptr %157, align 1, !dbg !76, !tbaa !39
  %182 = extractelement <16 x i8> %168, i64 13, !dbg !76
  store i8 %182, ptr %159, align 1, !dbg !76, !tbaa !39
  %183 = extractelement <16 x i8> %168, i64 14, !dbg !76
  store i8 %183, ptr %161, align 1, !dbg !76, !tbaa !39
  %184 = extractelement <16 x i8> %168, i64 15, !dbg !76
  store i8 %184, ptr %163, align 1, !dbg !76, !tbaa !39
  %185 = add nuw i64 %13, 16, !dbg !59
  %186 = add <16 x i64> %14, <i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16, i64 16>
  %187 = icmp eq i64 %185, %10, !dbg !59
  br i1 %187, label %188, label %12, !dbg !59, !llvm.loop !77

188:                                              ; preds = %12
  %189 = icmp eq i64 %10, %5, !dbg !58
  br i1 %189, label %308, label %190, !dbg !58

190:                                              ; preds = %188
  %191 = and i64 %5, 8, !dbg !58
  %192 = icmp eq i64 %191, 0, !dbg !58
  br i1 %192, label %306, label %193, !dbg !58

193:                                              ; preds = %7, %190
  %194 = phi i64 [ %10, %190 ], [ 0, %7 ]
  %195 = and i64 %5, 2147483640, !dbg !58
  %196 = insertelement <8 x i64> poison, i64 %194, i64 0, !dbg !58
  %197 = shufflevector <8 x i64> %196, <8 x i64> poison, <8 x i32> zeroinitializer, !dbg !58
  %198 = or disjoint <8 x i64> %197, <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, !dbg !58
  %199 = getelementptr i8, ptr %0, i64 -3, !dbg !58
  br label %200, !dbg !58

200:                                              ; preds = %200, %193
  %201 = phi i64 [ %194, %193 ], [ %301, %200 ], !dbg !59
  %202 = phi <8 x i64> [ %198, %193 ], [ %302, %200 ]
  %203 = shl nsw <8 x i64> %202, <i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2>, !dbg !60
  %204 = extractelement <8 x i64> %203, i64 0, !dbg !61
  %205 = or disjoint i64 %204, 3, !dbg !61
  %206 = getelementptr i8, ptr %199, i64 %205, !dbg !62
  %207 = load <32 x i8>, ptr %206, align 1, !dbg !62, !tbaa !39
  %208 = shufflevector <32 x i8> %207, <32 x i8> poison, <8 x i32> <i32 0, i32 4, i32 8, i32 12, i32 16, i32 20, i32 24, i32 28>, !dbg !62
  %209 = shufflevector <32 x i8> %207, <32 x i8> poison, <8 x i32> <i32 1, i32 5, i32 9, i32 13, i32 17, i32 21, i32 25, i32 29>, !dbg !62
  %210 = shufflevector <32 x i8> %207, <32 x i8> poison, <8 x i32> <i32 2, i32 6, i32 10, i32 14, i32 18, i32 22, i32 26, i32 30>, !dbg !62
  %211 = shufflevector <32 x i8> %207, <32 x i8> poison, <8 x i32> <i32 3, i32 7, i32 11, i32 15, i32 19, i32 23, i32 27, i32 31>, !dbg !62
  %212 = zext <8 x i8> %211 to <8 x i32>, !dbg !62
  %213 = getelementptr inbounds i8, ptr %0, i64 %204, !dbg !63
  %214 = extractelement <8 x i64> %203, i64 1, !dbg !63
  %215 = getelementptr inbounds i8, ptr %0, i64 %214, !dbg !63
  %216 = extractelement <8 x i64> %203, i64 2, !dbg !63
  %217 = getelementptr inbounds i8, ptr %0, i64 %216, !dbg !63
  %218 = extractelement <8 x i64> %203, i64 3, !dbg !63
  %219 = getelementptr inbounds i8, ptr %0, i64 %218, !dbg !63
  %220 = extractelement <8 x i64> %203, i64 4, !dbg !63
  %221 = getelementptr inbounds i8, ptr %0, i64 %220, !dbg !63
  %222 = extractelement <8 x i64> %203, i64 5, !dbg !63
  %223 = getelementptr inbounds i8, ptr %0, i64 %222, !dbg !63
  %224 = extractelement <8 x i64> %203, i64 6, !dbg !63
  %225 = getelementptr inbounds i8, ptr %0, i64 %224, !dbg !63
  %226 = extractelement <8 x i64> %203, i64 7, !dbg !63
  %227 = getelementptr inbounds i8, ptr %0, i64 %226, !dbg !63
  %228 = zext <8 x i8> %208 to <8 x i32>, !dbg !63
  %229 = mul nuw nsw <8 x i32> %228, %212, !dbg !64
  %230 = trunc <8 x i32> %229 to <8 x i16>, !dbg !65
  %231 = udiv <8 x i16> %230, <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>, !dbg !65
  %232 = trunc <8 x i16> %231 to <8 x i8>, !dbg !63
  %233 = extractelement <8 x i8> %232, i64 0, !dbg !66
  store i8 %233, ptr %213, align 1, !dbg !66, !tbaa !39
  %234 = extractelement <8 x i8> %232, i64 1, !dbg !66
  store i8 %234, ptr %215, align 1, !dbg !66, !tbaa !39
  %235 = extractelement <8 x i8> %232, i64 2, !dbg !66
  store i8 %235, ptr %217, align 1, !dbg !66, !tbaa !39
  %236 = extractelement <8 x i8> %232, i64 3, !dbg !66
  store i8 %236, ptr %219, align 1, !dbg !66, !tbaa !39
  %237 = extractelement <8 x i8> %232, i64 4, !dbg !66
  store i8 %237, ptr %221, align 1, !dbg !66, !tbaa !39
  %238 = extractelement <8 x i8> %232, i64 5, !dbg !66
  store i8 %238, ptr %223, align 1, !dbg !66, !tbaa !39
  %239 = extractelement <8 x i8> %232, i64 6, !dbg !66
  store i8 %239, ptr %225, align 1, !dbg !66, !tbaa !39
  %240 = extractelement <8 x i8> %232, i64 7, !dbg !66
  store i8 %240, ptr %227, align 1, !dbg !66, !tbaa !39
  %241 = or disjoint <8 x i64> %203, <i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1>, !dbg !67
  %242 = extractelement <8 x i64> %241, i64 0, !dbg !68
  %243 = getelementptr inbounds i8, ptr %0, i64 %242, !dbg !68
  %244 = extractelement <8 x i64> %241, i64 1, !dbg !68
  %245 = getelementptr inbounds i8, ptr %0, i64 %244, !dbg !68
  %246 = extractelement <8 x i64> %241, i64 2, !dbg !68
  %247 = getelementptr inbounds i8, ptr %0, i64 %246, !dbg !68
  %248 = extractelement <8 x i64> %241, i64 3, !dbg !68
  %249 = getelementptr inbounds i8, ptr %0, i64 %248, !dbg !68
  %250 = extractelement <8 x i64> %241, i64 4, !dbg !68
  %251 = getelementptr inbounds i8, ptr %0, i64 %250, !dbg !68
  %252 = extractelement <8 x i64> %241, i64 5, !dbg !68
  %253 = getelementptr inbounds i8, ptr %0, i64 %252, !dbg !68
  %254 = extractelement <8 x i64> %241, i64 6, !dbg !68
  %255 = getelementptr inbounds i8, ptr %0, i64 %254, !dbg !68
  %256 = extractelement <8 x i64> %241, i64 7, !dbg !68
  %257 = getelementptr inbounds i8, ptr %0, i64 %256, !dbg !68
  %258 = zext <8 x i8> %209 to <8 x i32>, !dbg !68
  %259 = mul nuw nsw <8 x i32> %258, %212, !dbg !69
  %260 = trunc <8 x i32> %259 to <8 x i16>, !dbg !70
  %261 = udiv <8 x i16> %260, <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>, !dbg !70
  %262 = trunc <8 x i16> %261 to <8 x i8>, !dbg !68
  %263 = extractelement <8 x i8> %262, i64 0, !dbg !71
  store i8 %263, ptr %243, align 1, !dbg !71, !tbaa !39
  %264 = extractelement <8 x i8> %262, i64 1, !dbg !71
  store i8 %264, ptr %245, align 1, !dbg !71, !tbaa !39
  %265 = extractelement <8 x i8> %262, i64 2, !dbg !71
  store i8 %265, ptr %247, align 1, !dbg !71, !tbaa !39
  %266 = extractelement <8 x i8> %262, i64 3, !dbg !71
  store i8 %266, ptr %249, align 1, !dbg !71, !tbaa !39
  %267 = extractelement <8 x i8> %262, i64 4, !dbg !71
  store i8 %267, ptr %251, align 1, !dbg !71, !tbaa !39
  %268 = extractelement <8 x i8> %262, i64 5, !dbg !71
  store i8 %268, ptr %253, align 1, !dbg !71, !tbaa !39
  %269 = extractelement <8 x i8> %262, i64 6, !dbg !71
  store i8 %269, ptr %255, align 1, !dbg !71, !tbaa !39
  %270 = extractelement <8 x i8> %262, i64 7, !dbg !71
  store i8 %270, ptr %257, align 1, !dbg !71, !tbaa !39
  %271 = or disjoint <8 x i64> %203, <i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2, i64 2>, !dbg !72
  %272 = extractelement <8 x i64> %271, i64 0, !dbg !73
  %273 = getelementptr inbounds i8, ptr %0, i64 %272, !dbg !73
  %274 = extractelement <8 x i64> %271, i64 1, !dbg !73
  %275 = getelementptr inbounds i8, ptr %0, i64 %274, !dbg !73
  %276 = extractelement <8 x i64> %271, i64 2, !dbg !73
  %277 = getelementptr inbounds i8, ptr %0, i64 %276, !dbg !73
  %278 = extractelement <8 x i64> %271, i64 3, !dbg !73
  %279 = getelementptr inbounds i8, ptr %0, i64 %278, !dbg !73
  %280 = extractelement <8 x i64> %271, i64 4, !dbg !73
  %281 = getelementptr inbounds i8, ptr %0, i64 %280, !dbg !73
  %282 = extractelement <8 x i64> %271, i64 5, !dbg !73
  %283 = getelementptr inbounds i8, ptr %0, i64 %282, !dbg !73
  %284 = extractelement <8 x i64> %271, i64 6, !dbg !73
  %285 = getelementptr inbounds i8, ptr %0, i64 %284, !dbg !73
  %286 = extractelement <8 x i64> %271, i64 7, !dbg !73
  %287 = getelementptr inbounds i8, ptr %0, i64 %286, !dbg !73
  %288 = zext <8 x i8> %210 to <8 x i32>, !dbg !73
  %289 = mul nuw nsw <8 x i32> %288, %212, !dbg !74
  %290 = trunc <8 x i32> %289 to <8 x i16>, !dbg !75
  %291 = udiv <8 x i16> %290, <i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255, i16 255>, !dbg !75
  %292 = trunc <8 x i16> %291 to <8 x i8>, !dbg !73
  %293 = extractelement <8 x i8> %292, i64 0, !dbg !76
  store i8 %293, ptr %273, align 1, !dbg !76, !tbaa !39
  %294 = extractelement <8 x i8> %292, i64 1, !dbg !76
  store i8 %294, ptr %275, align 1, !dbg !76, !tbaa !39
  %295 = extractelement <8 x i8> %292, i64 2, !dbg !76
  store i8 %295, ptr %277, align 1, !dbg !76, !tbaa !39
  %296 = extractelement <8 x i8> %292, i64 3, !dbg !76
  store i8 %296, ptr %279, align 1, !dbg !76, !tbaa !39
  %297 = extractelement <8 x i8> %292, i64 4, !dbg !76
  store i8 %297, ptr %281, align 1, !dbg !76, !tbaa !39
  %298 = extractelement <8 x i8> %292, i64 5, !dbg !76
  store i8 %298, ptr %283, align 1, !dbg !76, !tbaa !39
  %299 = extractelement <8 x i8> %292, i64 6, !dbg !76
  store i8 %299, ptr %285, align 1, !dbg !76, !tbaa !39
  %300 = extractelement <8 x i8> %292, i64 7, !dbg !76
  store i8 %300, ptr %287, align 1, !dbg !76, !tbaa !39
  %301 = add nuw i64 %201, 8, !dbg !59
  %302 = add <8 x i64> %202, <i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8>
  %303 = icmp eq i64 %301, %195, !dbg !59
  br i1 %303, label %304, label %200, !dbg !59, !llvm.loop !79

304:                                              ; preds = %200
  %305 = icmp eq i64 %195, %5, !dbg !58
  br i1 %305, label %308, label %306, !dbg !58

306:                                              ; preds = %4, %190, %304
  %307 = phi i64 [ 0, %4 ], [ %10, %190 ], [ %195, %304 ]
  br label %309, !dbg !58

308:                                              ; preds = %309, %188, %304, %2
  ret void, !dbg !80

309:                                              ; preds = %306, %309
  %310 = phi i64 [ %339, %309 ], [ %307, %306 ]
  %311 = shl nsw i64 %310, 2, !dbg !60
  %312 = or disjoint i64 %311, 3, !dbg !61
  %313 = getelementptr inbounds i8, ptr %0, i64 %312, !dbg !62
  %314 = load i8, ptr %313, align 1, !dbg !62, !tbaa !39
  %315 = zext i8 %314 to i32, !dbg !62
  %316 = getelementptr inbounds i8, ptr %0, i64 %311, !dbg !63
  %317 = load i8, ptr %316, align 1, !dbg !63, !tbaa !39
  %318 = zext i8 %317 to i32, !dbg !63
  %319 = mul nuw nsw i32 %318, %315, !dbg !64
  %320 = trunc i32 %319 to i16, !dbg !65
  %321 = udiv i16 %320, 255, !dbg !65
  %322 = trunc i16 %321 to i8, !dbg !63
  store i8 %322, ptr %316, align 1, !dbg !66, !tbaa !39
  %323 = or disjoint i64 %311, 1, !dbg !67
  %324 = getelementptr inbounds i8, ptr %0, i64 %323, !dbg !68
  %325 = load i8, ptr %324, align 1, !dbg !68, !tbaa !39
  %326 = zext i8 %325 to i32, !dbg !68
  %327 = mul nuw nsw i32 %326, %315, !dbg !69
  %328 = trunc i32 %327 to i16, !dbg !70
  %329 = udiv i16 %328, 255, !dbg !70
  %330 = trunc i16 %329 to i8, !dbg !68
  store i8 %330, ptr %324, align 1, !dbg !71, !tbaa !39
  %331 = or disjoint i64 %311, 2, !dbg !72
  %332 = getelementptr inbounds i8, ptr %0, i64 %331, !dbg !73
  %333 = load i8, ptr %332, align 1, !dbg !73, !tbaa !39
  %334 = zext i8 %333 to i32, !dbg !73
  %335 = mul nuw nsw i32 %334, %315, !dbg !74
  %336 = trunc i32 %335 to i16, !dbg !75
  %337 = udiv i16 %336, 255, !dbg !75
  %338 = trunc i16 %337 to i8, !dbg !73
  store i8 %338, ptr %332, align 1, !dbg !76, !tbaa !39
  %339 = add nuw nsw i64 %310, 1, !dbg !59
  %340 = icmp eq i64 %339, %5, !dbg !57
  br i1 %340, label %308, label %309, !dbg !58, !llvm.loop !81
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z15n09_stride8_sumPKli(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 !dbg !82 {
  %3 = icmp sgt i32 %1, 0, !dbg !83
  br i1 %3, label %4, label %28, !dbg !84

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !83
  %6 = icmp ult i32 %1, 5, !dbg !84
  br i1 %6, label %25, label %7, !dbg !84

7:                                                ; preds = %4
  %8 = and i64 %5, 3, !dbg !84
  %9 = icmp eq i64 %8, 0, !dbg !84
  %10 = select i1 %9, i64 4, i64 %8, !dbg !84
  %11 = sub nsw i64 %5, %10, !dbg !84
  br label %12, !dbg !84

12:                                               ; preds = %12, %7
  %13 = phi i64 [ 0, %7 ], [ %20, %12 ], !dbg !85
  %14 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %7 ], [ %21, %12 ]
  %15 = phi <4 x i64> [ zeroinitializer, %7 ], [ %19, %12 ]
  %16 = shl nsw <4 x i64> %14, <i64 3, i64 3, i64 3, i64 3>, !dbg !86
  %17 = getelementptr inbounds i64, ptr %0, <4 x i64> %16, !dbg !86
  %18 = tail call <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr> %17, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>, <4 x i64> poison), !dbg !87, !tbaa !88
  %19 = add <4 x i64> %18, %15, !dbg !90
  %20 = add nuw i64 %13, 4, !dbg !85
  %21 = add <4 x i64> %14, <i64 4, i64 4, i64 4, i64 4>
  %22 = icmp eq i64 %20, %11, !dbg !85
  br i1 %22, label %23, label %12, !dbg !85, !llvm.loop !91

23:                                               ; preds = %12
  %24 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %19), !dbg !84
  br label %25, !dbg !84

25:                                               ; preds = %4, %23
  %26 = phi i64 [ 0, %4 ], [ %11, %23 ]
  %27 = phi i64 [ 0, %4 ], [ %24, %23 ]
  br label %30, !dbg !84

28:                                               ; preds = %30, %2
  %29 = phi i64 [ 0, %2 ], [ %36, %30 ], !dbg !93
  ret i64 %29, !dbg !94

30:                                               ; preds = %25, %30
  %31 = phi i64 [ %37, %30 ], [ %26, %25 ]
  %32 = phi i64 [ %36, %30 ], [ %27, %25 ]
  %33 = shl nsw i64 %31, 3, !dbg !86
  %34 = getelementptr inbounds i64, ptr %0, i64 %33, !dbg !87
  %35 = load i64, ptr %34, align 8, !dbg !87, !tbaa !88
  %36 = add nsw i64 %35, %32, !dbg !90
  %37 = add nuw nsw i64 %31, 1, !dbg !85
  %38 = icmp eq i64 %37, %5, !dbg !83
  br i1 %38, label %28, label %30, !dbg !84, !llvm.loop !95
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n09_complex_mulPfPKfS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !96 {
  %5 = icmp sgt i32 %3, 0, !dbg !97
  br i1 %5, label %6, label %37, !dbg !98

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !97
  %8 = icmp ult i32 %3, 8, !dbg !98
  br i1 %8, label %35, label %9, !dbg !98

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !98
  %11 = getelementptr float, ptr %0, i64 -1, !dbg !98
  br label %12, !dbg !98

12:                                               ; preds = %12, %9
  %13 = phi i64 [ 0, %9 ], [ %31, %12 ], !dbg !99
  %14 = shl nuw nsw i64 %13, 1, !dbg !100
  %15 = getelementptr inbounds float, ptr %1, i64 %14, !dbg !101
  %16 = load <16 x float>, ptr %15, align 4, !dbg !101, !tbaa !16
  %17 = shufflevector <16 x float> %16, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>, !dbg !101
  %18 = shufflevector <16 x float> %16, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>, !dbg !101
  %19 = or disjoint i64 %14, 1, !dbg !102
  %20 = getelementptr inbounds float, ptr %2, i64 %14, !dbg !103
  %21 = load <16 x float>, ptr %20, align 4, !dbg !103, !tbaa !16
  %22 = shufflevector <16 x float> %21, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>, !dbg !103
  %23 = shufflevector <16 x float> %21, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>, !dbg !103
  %24 = fneg <8 x float> %18, !dbg !104
  %25 = fmul <8 x float> %23, %24, !dbg !104
  %26 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %17, <8 x float> %22, <8 x float> %25), !dbg !104
  %27 = fmul <8 x float> %18, %22, !dbg !105
  %28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %17, <8 x float> %23, <8 x float> %27), !dbg !106
  %29 = getelementptr float, ptr %11, i64 %19, !dbg !107
  %30 = shufflevector <8 x float> %26, <8 x float> %28, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>, !dbg !108
  store <16 x float> %30, ptr %29, align 4, !dbg !108, !tbaa !16
  %31 = add nuw i64 %13, 8, !dbg !99
  %32 = icmp eq i64 %31, %10, !dbg !99
  br i1 %32, label %33, label %12, !dbg !99, !llvm.loop !109

33:                                               ; preds = %12
  %34 = icmp eq i64 %10, %7, !dbg !98
  br i1 %34, label %37, label %35, !dbg !98

35:                                               ; preds = %6, %33
  %36 = phi i64 [ 0, %6 ], [ %10, %33 ]
  br label %38, !dbg !98

37:                                               ; preds = %38, %33, %4
  ret void, !dbg !111

38:                                               ; preds = %35, %38
  %39 = phi i64 [ %57, %38 ], [ %36, %35 ]
  %40 = shl nuw nsw i64 %39, 1, !dbg !100
  %41 = getelementptr inbounds float, ptr %1, i64 %40, !dbg !101
  %42 = load float, ptr %41, align 4, !dbg !101, !tbaa !16
  %43 = or disjoint i64 %40, 1, !dbg !102
  %44 = getelementptr inbounds float, ptr %1, i64 %43, !dbg !112
  %45 = load float, ptr %44, align 4, !dbg !112, !tbaa !16
  %46 = getelementptr inbounds float, ptr %2, i64 %40, !dbg !103
  %47 = fneg float %45, !dbg !104
  %48 = getelementptr inbounds float, ptr %0, i64 %40, !dbg !113
  %49 = load <2 x float>, ptr %46, align 4, !dbg !103, !tbaa !16
  %50 = insertelement <2 x float> poison, float %45, i64 0, !dbg !104
  %51 = insertelement <2 x float> %50, float %47, i64 1, !dbg !104
  %52 = fmul <2 x float> %49, %51, !dbg !104
  %53 = shufflevector <2 x float> %52, <2 x float> poison, <2 x i32> <i32 1, i32 0>, !dbg !104
  %54 = insertelement <2 x float> poison, float %42, i64 0, !dbg !104
  %55 = shufflevector <2 x float> %54, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !104
  %56 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %55, <2 x float> %49, <2 x float> %53), !dbg !104
  store <2 x float> %56, ptr %48, align 4, !dbg !114, !tbaa !16
  %57 = add nuw nsw i64 %39, 1, !dbg !99
  %58 = icmp eq i64 %57, %7, !dbg !97
  br i1 %58, label %37, label %38, !dbg !98, !llvm.loop !115
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z15n09_interleave4PsPKsS1_S1_S1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, ptr noalias nocapture noundef readonly %3, ptr noalias nocapture noundef readonly %4, i32 noundef %5) local_unnamed_addr #0 !dbg !116 {
  %7 = icmp sgt i32 %5, 0, !dbg !117
  br i1 %7, label %8, label %65, !dbg !118

8:                                                ; preds = %6
  %9 = zext nneg i32 %5 to i64, !dbg !117
  %10 = icmp ult i32 %5, 8, !dbg !118
  br i1 %10, label %63, label %11, !dbg !118

11:                                               ; preds = %8
  %12 = icmp ult i32 %5, 16, !dbg !118
  br i1 %12, label %39, label %13, !dbg !118

13:                                               ; preds = %11
  %14 = and i64 %9, 2147483632, !dbg !118
  %15 = getelementptr i16, ptr %0, i64 -3, !dbg !118
  br label %16, !dbg !118

16:                                               ; preds = %16, %13
  %17 = phi i64 [ 0, %13 ], [ %32, %16 ], !dbg !119
  %18 = getelementptr inbounds i16, ptr %1, i64 %17, !dbg !120
  %19 = load <16 x i16>, ptr %18, align 2, !dbg !120, !tbaa !121
  %20 = shl nsw i64 %17, 2, !dbg !123
  %21 = getelementptr inbounds i16, ptr %2, i64 %17, !dbg !124
  %22 = load <16 x i16>, ptr %21, align 2, !dbg !124, !tbaa !121
  %23 = getelementptr inbounds i16, ptr %3, i64 %17, !dbg !125
  %24 = load <16 x i16>, ptr %23, align 2, !dbg !125, !tbaa !121
  %25 = getelementptr inbounds i16, ptr %4, i64 %17, !dbg !126
  %26 = load <16 x i16>, ptr %25, align 2, !dbg !126, !tbaa !121
  %27 = or disjoint i64 %20, 3, !dbg !127
  %28 = getelementptr i16, ptr %15, i64 %27, !dbg !128
  %29 = shufflevector <16 x i16> %19, <16 x i16> %22, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>, !dbg !129
  %30 = shufflevector <16 x i16> %24, <16 x i16> %26, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>, !dbg !129
  %31 = shufflevector <32 x i16> %29, <32 x i16> %30, <64 x i32> <i32 0, i32 16, i32 32, i32 48, i32 1, i32 17, i32 33, i32 49, i32 2, i32 18, i32 34, i32 50, i32 3, i32 19, i32 35, i32 51, i32 4, i32 20, i32 36, i32 52, i32 5, i32 21, i32 37, i32 53, i32 6, i32 22, i32 38, i32 54, i32 7, i32 23, i32 39, i32 55, i32 8, i32 24, i32 40, i32 56, i32 9, i32 25, i32 41, i32 57, i32 10, i32 26, i32 42, i32 58, i32 11, i32 27, i32 43, i32 59, i32 12, i32 28, i32 44, i32 60, i32 13, i32 29, i32 45, i32 61, i32 14, i32 30, i32 46, i32 62, i32 15, i32 31, i32 47, i32 63>, !dbg !129
  store <64 x i16> %31, ptr %28, align 2, !dbg !129, !tbaa !121
  %32 = add nuw i64 %17, 16, !dbg !119
  %33 = icmp eq i64 %32, %14, !dbg !119
  br i1 %33, label %34, label %16, !dbg !119, !llvm.loop !130

34:                                               ; preds = %16
  %35 = icmp eq i64 %14, %9, !dbg !118
  br i1 %35, label %65, label %36, !dbg !118

36:                                               ; preds = %34
  %37 = and i64 %9, 8, !dbg !118
  %38 = icmp eq i64 %37, 0, !dbg !118
  br i1 %38, label %63, label %39, !dbg !118

39:                                               ; preds = %11, %36
  %40 = phi i64 [ %14, %36 ], [ 0, %11 ]
  %41 = and i64 %9, 2147483640, !dbg !118
  %42 = getelementptr i16, ptr %0, i64 -3, !dbg !118
  br label %43, !dbg !118

43:                                               ; preds = %43, %39
  %44 = phi i64 [ %40, %39 ], [ %59, %43 ], !dbg !119
  %45 = getelementptr inbounds i16, ptr %1, i64 %44, !dbg !120
  %46 = load <8 x i16>, ptr %45, align 2, !dbg !120, !tbaa !121
  %47 = shl nsw i64 %44, 2, !dbg !123
  %48 = getelementptr inbounds i16, ptr %2, i64 %44, !dbg !124
  %49 = load <8 x i16>, ptr %48, align 2, !dbg !124, !tbaa !121
  %50 = getelementptr inbounds i16, ptr %3, i64 %44, !dbg !125
  %51 = load <8 x i16>, ptr %50, align 2, !dbg !125, !tbaa !121
  %52 = getelementptr inbounds i16, ptr %4, i64 %44, !dbg !126
  %53 = load <8 x i16>, ptr %52, align 2, !dbg !126, !tbaa !121
  %54 = or disjoint i64 %47, 3, !dbg !127
  %55 = getelementptr i16, ptr %42, i64 %54, !dbg !128
  %56 = shufflevector <8 x i16> %46, <8 x i16> %49, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>, !dbg !129
  %57 = shufflevector <8 x i16> %51, <8 x i16> %53, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>, !dbg !129
  %58 = shufflevector <16 x i16> %56, <16 x i16> %57, <32 x i32> <i32 0, i32 8, i32 16, i32 24, i32 1, i32 9, i32 17, i32 25, i32 2, i32 10, i32 18, i32 26, i32 3, i32 11, i32 19, i32 27, i32 4, i32 12, i32 20, i32 28, i32 5, i32 13, i32 21, i32 29, i32 6, i32 14, i32 22, i32 30, i32 7, i32 15, i32 23, i32 31>, !dbg !129
  store <32 x i16> %58, ptr %55, align 2, !dbg !129, !tbaa !121
  %59 = add nuw i64 %44, 8, !dbg !119
  %60 = icmp eq i64 %59, %41, !dbg !119
  br i1 %60, label %61, label %43, !dbg !119, !llvm.loop !132

61:                                               ; preds = %43
  %62 = icmp eq i64 %41, %9, !dbg !118
  br i1 %62, label %65, label %63, !dbg !118

63:                                               ; preds = %8, %36, %61
  %64 = phi i64 [ 0, %8 ], [ %14, %36 ], [ %41, %61 ]
  br label %66, !dbg !118

65:                                               ; preds = %66, %34, %61, %6
  ret void, !dbg !133

66:                                               ; preds = %63, %66
  %67 = phi i64 [ %84, %66 ], [ %64, %63 ]
  %68 = getelementptr inbounds i16, ptr %1, i64 %67, !dbg !120
  %69 = load i16, ptr %68, align 2, !dbg !120, !tbaa !121
  %70 = shl nsw i64 %67, 2, !dbg !123
  %71 = getelementptr inbounds i16, ptr %0, i64 %70, !dbg !134
  store i16 %69, ptr %71, align 2, !dbg !135, !tbaa !121
  %72 = getelementptr inbounds i16, ptr %2, i64 %67, !dbg !124
  %73 = load i16, ptr %72, align 2, !dbg !124, !tbaa !121
  %74 = or disjoint i64 %70, 1, !dbg !136
  %75 = getelementptr inbounds i16, ptr %0, i64 %74, !dbg !137
  store i16 %73, ptr %75, align 2, !dbg !138, !tbaa !121
  %76 = getelementptr inbounds i16, ptr %3, i64 %67, !dbg !125
  %77 = load i16, ptr %76, align 2, !dbg !125, !tbaa !121
  %78 = or disjoint i64 %70, 2, !dbg !139
  %79 = getelementptr inbounds i16, ptr %0, i64 %78, !dbg !140
  store i16 %77, ptr %79, align 2, !dbg !141, !tbaa !121
  %80 = getelementptr inbounds i16, ptr %4, i64 %67, !dbg !126
  %81 = load i16, ptr %80, align 2, !dbg !126, !tbaa !121
  %82 = or disjoint i64 %70, 3, !dbg !127
  %83 = getelementptr inbounds i16, ptr %0, i64 %82, !dbg !128
  store i16 %81, ptr %83, align 2, !dbg !129, !tbaa !121
  %84 = add nuw nsw i64 %67, 1, !dbg !119
  %85 = icmp eq i64 %84, %9, !dbg !117
  br i1 %85, label %65, label %66, !dbg !118, !llvm.loop !142
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z18n09_runtime_stridePiPKiii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !143 {
  %5 = icmp sgt i32 %3, 0, !dbg !144
  br i1 %5, label %6, label %42, !dbg !145

6:                                                ; preds = %4
  %7 = sext i32 %2 to i64, !dbg !145
  %8 = zext nneg i32 %3 to i64, !dbg !144
  %9 = icmp ugt i32 %3, 7, !dbg !145
  %10 = icmp eq i32 %2, 1, !dbg !145
  %11 = and i1 %9, %10, !dbg !145
  br i1 %11, label %12, label %24, !dbg !145

12:                                               ; preds = %6
  %13 = and i64 %8, 2147483640, !dbg !145
  br label %14, !dbg !145

14:                                               ; preds = %14, %12
  %15 = phi i64 [ 0, %12 ], [ %20, %14 ], !dbg !146
  %16 = mul nuw nsw i64 %15, %7, !dbg !147
  %17 = getelementptr inbounds i32, ptr %1, i64 %16, !dbg !148
  %18 = load <8 x i32>, ptr %17, align 4, !dbg !148, !tbaa !149
  %19 = getelementptr inbounds i32, ptr %0, i64 %15, !dbg !151
  store <8 x i32> %18, ptr %19, align 4, !dbg !152, !tbaa !149
  %20 = add nuw i64 %15, 8, !dbg !146
  %21 = icmp eq i64 %20, %13, !dbg !146
  br i1 %21, label %22, label %14, !dbg !146, !llvm.loop !153

22:                                               ; preds = %14
  %23 = icmp eq i64 %13, %8, !dbg !145
  br i1 %23, label %42, label %24, !dbg !145

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %13, %22 ]
  %26 = and i64 %8, 7, !dbg !145
  %27 = icmp eq i64 %26, 0, !dbg !145
  br i1 %27, label %38, label %28, !dbg !145

28:                                               ; preds = %24, %28
  %29 = phi i64 [ %35, %28 ], [ %25, %24 ]
  %30 = phi i64 [ %36, %28 ], [ 0, %24 ]
  %31 = mul nsw i64 %29, %7, !dbg !147
  %32 = getelementptr inbounds i32, ptr %1, i64 %31, !dbg !148
  %33 = load i32, ptr %32, align 4, !dbg !148, !tbaa !149
  %34 = getelementptr inbounds i32, ptr %0, i64 %29, !dbg !151
  store i32 %33, ptr %34, align 4, !dbg !152, !tbaa !149
  %35 = add nuw nsw i64 %29, 1, !dbg !146
  %36 = add i64 %30, 1, !dbg !145
  %37 = icmp eq i64 %36, %26, !dbg !145
  br i1 %37, label %38, label %28, !dbg !145, !llvm.loop !155

38:                                               ; preds = %28, %24
  %39 = phi i64 [ %25, %24 ], [ %35, %28 ]
  %40 = sub nsw i64 %25, %8, !dbg !145
  %41 = icmp ugt i64 %40, -8, !dbg !145
  br i1 %41, label %42, label %43, !dbg !145

42:                                               ; preds = %38, %43, %22, %4
  ret void, !dbg !157

43:                                               ; preds = %38, %43
  %44 = phi i64 [ %84, %43 ], [ %39, %38 ]
  %45 = mul nsw i64 %44, %7, !dbg !147
  %46 = getelementptr inbounds i32, ptr %1, i64 %45, !dbg !148
  %47 = load i32, ptr %46, align 4, !dbg !148, !tbaa !149
  %48 = getelementptr inbounds i32, ptr %0, i64 %44, !dbg !151
  store i32 %47, ptr %48, align 4, !dbg !152, !tbaa !149
  %49 = add nuw nsw i64 %44, 1, !dbg !146
  %50 = mul nsw i64 %49, %7, !dbg !147
  %51 = getelementptr inbounds i32, ptr %1, i64 %50, !dbg !148
  %52 = load i32, ptr %51, align 4, !dbg !148, !tbaa !149
  %53 = getelementptr inbounds i32, ptr %0, i64 %49, !dbg !151
  store i32 %52, ptr %53, align 4, !dbg !152, !tbaa !149
  %54 = add nuw nsw i64 %44, 2, !dbg !146
  %55 = mul nsw i64 %54, %7, !dbg !147
  %56 = getelementptr inbounds i32, ptr %1, i64 %55, !dbg !148
  %57 = load i32, ptr %56, align 4, !dbg !148, !tbaa !149
  %58 = getelementptr inbounds i32, ptr %0, i64 %54, !dbg !151
  store i32 %57, ptr %58, align 4, !dbg !152, !tbaa !149
  %59 = add nuw nsw i64 %44, 3, !dbg !146
  %60 = mul nsw i64 %59, %7, !dbg !147
  %61 = getelementptr inbounds i32, ptr %1, i64 %60, !dbg !148
  %62 = load i32, ptr %61, align 4, !dbg !148, !tbaa !149
  %63 = getelementptr inbounds i32, ptr %0, i64 %59, !dbg !151
  store i32 %62, ptr %63, align 4, !dbg !152, !tbaa !149
  %64 = add nuw nsw i64 %44, 4, !dbg !146
  %65 = mul nsw i64 %64, %7, !dbg !147
  %66 = getelementptr inbounds i32, ptr %1, i64 %65, !dbg !148
  %67 = load i32, ptr %66, align 4, !dbg !148, !tbaa !149
  %68 = getelementptr inbounds i32, ptr %0, i64 %64, !dbg !151
  store i32 %67, ptr %68, align 4, !dbg !152, !tbaa !149
  %69 = add nuw nsw i64 %44, 5, !dbg !146
  %70 = mul nsw i64 %69, %7, !dbg !147
  %71 = getelementptr inbounds i32, ptr %1, i64 %70, !dbg !148
  %72 = load i32, ptr %71, align 4, !dbg !148, !tbaa !149
  %73 = getelementptr inbounds i32, ptr %0, i64 %69, !dbg !151
  store i32 %72, ptr %73, align 4, !dbg !152, !tbaa !149
  %74 = add nuw nsw i64 %44, 6, !dbg !146
  %75 = mul nsw i64 %74, %7, !dbg !147
  %76 = getelementptr inbounds i32, ptr %1, i64 %75, !dbg !148
  %77 = load i32, ptr %76, align 4, !dbg !148, !tbaa !149
  %78 = getelementptr inbounds i32, ptr %0, i64 %74, !dbg !151
  store i32 %77, ptr %78, align 4, !dbg !152, !tbaa !149
  %79 = add nuw nsw i64 %44, 7, !dbg !146
  %80 = mul nsw i64 %79, %7, !dbg !147
  %81 = getelementptr inbounds i32, ptr %1, i64 %80, !dbg !148
  %82 = load i32, ptr %81, align 4, !dbg !148, !tbaa !149
  %83 = getelementptr inbounds i32, ptr %0, i64 %79, !dbg !151
  store i32 %82, ptr %83, align 4, !dbg !152, !tbaa !149
  %84 = add nuw nsw i64 %44, 8, !dbg !146
  %85 = icmp eq i64 %84, %8, !dbg !144
  br i1 %85, label %42, label %43, !dbg !145, !llvm.loop !158
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr>, i32 immarg, <4 x i1>, <4 x i64>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x float> @llvm.fmuladd.v2f32(<2 x float>, <2 x float>, <2 x float>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(read) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n09_strided_interleaved.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n09_deinterleave2", scope: !1, file: !1, line: 4, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 21, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 6, column: 26, scope: !8)
!14 = !DILocation(line: 6, column: 45, scope: !8)
!15 = !DILocation(line: 6, column: 41, scope: !8)
!16 = !{!17, !17, i64 0}
!17 = !{!"float", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !DILocation(line: 6, column: 33, scope: !8)
!21 = !DILocation(line: 6, column: 39, scope: !8)
!22 = !DILocation(line: 6, column: 51, scope: !8)
!23 = !DILocation(line: 6, column: 57, scope: !8)
!24 = distinct !{!24, !12, !25, !26, !27, !28}
!25 = !DILocation(line: 6, column: 73, scope: !8)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!"llvm.loop.isvectorized", i32 1}
!28 = !{!"llvm.loop.unroll.runtime.disable"}
!29 = !DILocation(line: 7, column: 1, scope: !8)
!30 = !DILocation(line: 6, column: 67, scope: !8)
!31 = !DILocation(line: 6, column: 59, scope: !8)
!32 = distinct !{!32, !12, !25, !26, !28, !27}
!33 = distinct !DISubprogram(name: "n09_rgb_to_gray", scope: !1, file: !1, line: 9, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 11, column: 21, scope: !33)
!35 = !DILocation(line: 11, column: 3, scope: !33)
!36 = !DILocation(line: 11, column: 26, scope: !33)
!37 = !DILocation(line: 12, column: 24, scope: !33)
!38 = !DILocation(line: 12, column: 18, scope: !33)
!39 = !{!18, !18, i64 0}
!40 = !DILocation(line: 12, column: 35, scope: !33)
!41 = !DILocation(line: 12, column: 55, scope: !33)
!42 = !DILocation(line: 13, column: 24, scope: !33)
!43 = !DILocation(line: 13, column: 34, scope: !33)
!44 = !DILocation(line: 13, column: 28, scope: !33)
!45 = !DILocation(line: 13, column: 44, scope: !33)
!46 = !DILocation(line: 13, column: 39, scope: !33)
!47 = !DILocation(line: 13, column: 49, scope: !33)
!48 = !DILocation(line: 13, column: 20, scope: !33)
!49 = !DILocation(line: 13, column: 5, scope: !33)
!50 = !DILocation(line: 13, column: 10, scope: !33)
!51 = distinct !{!51, !35, !52, !26, !27, !28}
!52 = !DILocation(line: 14, column: 3, scope: !33)
!53 = distinct !{!53, !35, !52, !26, !27, !28}
!54 = !DILocation(line: 15, column: 1, scope: !33)
!55 = distinct !{!55, !35, !52, !26, !28, !27}
!56 = distinct !DISubprogram(name: "n09_rgba_premul", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 18, column: 21, scope: !56)
!58 = !DILocation(line: 18, column: 3, scope: !56)
!59 = !DILocation(line: 18, column: 26, scope: !56)
!60 = !DILocation(line: 19, column: 22, scope: !56)
!61 = !DILocation(line: 19, column: 26, scope: !56)
!62 = !DILocation(line: 19, column: 18, scope: !56)
!63 = !DILocation(line: 20, column: 28, scope: !56)
!64 = !DILocation(line: 20, column: 41, scope: !56)
!65 = !DILocation(line: 20, column: 45, scope: !56)
!66 = !DILocation(line: 20, column: 18, scope: !56)
!67 = !DILocation(line: 21, column: 36, scope: !56)
!68 = !DILocation(line: 21, column: 28, scope: !56)
!69 = !DILocation(line: 21, column: 41, scope: !56)
!70 = !DILocation(line: 21, column: 45, scope: !56)
!71 = !DILocation(line: 21, column: 18, scope: !56)
!72 = !DILocation(line: 22, column: 36, scope: !56)
!73 = !DILocation(line: 22, column: 28, scope: !56)
!74 = !DILocation(line: 22, column: 41, scope: !56)
!75 = !DILocation(line: 22, column: 45, scope: !56)
!76 = !DILocation(line: 22, column: 18, scope: !56)
!77 = distinct !{!77, !58, !78, !26, !27, !28}
!78 = !DILocation(line: 23, column: 3, scope: !56)
!79 = distinct !{!79, !58, !78, !26, !27, !28}
!80 = !DILocation(line: 24, column: 1, scope: !56)
!81 = distinct !{!81, !58, !78, !26, !28, !27}
!82 = distinct !DISubprogram(name: "n09_stride8_sum", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = !DILocation(line: 28, column: 21, scope: !82)
!84 = !DILocation(line: 28, column: 3, scope: !82)
!85 = !DILocation(line: 28, column: 26, scope: !82)
!86 = !DILocation(line: 28, column: 40, scope: !82)
!87 = !DILocation(line: 28, column: 36, scope: !82)
!88 = !{!89, !89, i64 0}
!89 = !{!"long", !18, i64 0}
!90 = !DILocation(line: 28, column: 33, scope: !82)
!91 = distinct !{!91, !84, !92, !26, !27, !28}
!92 = !DILocation(line: 28, column: 43, scope: !82)
!93 = !DILocation(line: 0, scope: !82)
!94 = !DILocation(line: 29, column: 3, scope: !82)
!95 = distinct !{!95, !84, !92, !26, !28, !27}
!96 = distinct !DISubprogram(name: "n09_complex_mul", scope: !1, file: !1, line: 32, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = !DILocation(line: 34, column: 21, scope: !96)
!98 = !DILocation(line: 34, column: 3, scope: !96)
!99 = !DILocation(line: 34, column: 26, scope: !96)
!100 = !DILocation(line: 35, column: 20, scope: !96)
!101 = !DILocation(line: 35, column: 16, scope: !96)
!102 = !DILocation(line: 35, column: 39, scope: !96)
!103 = !DILocation(line: 35, column: 50, scope: !96)
!104 = !DILocation(line: 36, column: 24, scope: !96)
!105 = !DILocation(line: 37, column: 33, scope: !96)
!106 = !DILocation(line: 37, column: 28, scope: !96)
!107 = !DILocation(line: 37, column: 5, scope: !96)
!108 = !DILocation(line: 37, column: 18, scope: !96)
!109 = distinct !{!109, !98, !110, !26, !27, !28}
!110 = !DILocation(line: 38, column: 3, scope: !96)
!111 = !DILocation(line: 39, column: 1, scope: !96)
!112 = !DILocation(line: 35, column: 31, scope: !96)
!113 = !DILocation(line: 36, column: 5, scope: !96)
!114 = !DILocation(line: 36, column: 14, scope: !96)
!115 = distinct !{!115, !98, !110, !26, !28, !27}
!116 = distinct !DISubprogram(name: "n09_interleave4", scope: !1, file: !1, line: 41, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = !DILocation(line: 44, column: 21, scope: !116)
!118 = !DILocation(line: 44, column: 3, scope: !116)
!119 = !DILocation(line: 44, column: 26, scope: !116)
!120 = !DILocation(line: 45, column: 16, scope: !116)
!121 = !{!122, !122, i64 0}
!122 = !{!"short", !18, i64 0}
!123 = !DILocation(line: 45, column: 9, scope: !116)
!124 = !DILocation(line: 45, column: 37, scope: !116)
!125 = !DILocation(line: 45, column: 58, scope: !116)
!126 = !DILocation(line: 45, column: 79, scope: !116)
!127 = !DILocation(line: 45, column: 72, scope: !116)
!128 = !DILocation(line: 45, column: 64, scope: !116)
!129 = !DILocation(line: 45, column: 77, scope: !116)
!130 = distinct !{!130, !118, !131, !26, !27, !28}
!131 = !DILocation(line: 46, column: 3, scope: !116)
!132 = distinct !{!132, !118, !131, !26, !27, !28}
!133 = !DILocation(line: 47, column: 1, scope: !116)
!134 = !DILocation(line: 45, column: 5, scope: !116)
!135 = !DILocation(line: 45, column: 14, scope: !116)
!136 = !DILocation(line: 45, column: 30, scope: !116)
!137 = !DILocation(line: 45, column: 22, scope: !116)
!138 = !DILocation(line: 45, column: 35, scope: !116)
!139 = !DILocation(line: 45, column: 51, scope: !116)
!140 = !DILocation(line: 45, column: 43, scope: !116)
!141 = !DILocation(line: 45, column: 56, scope: !116)
!142 = distinct !{!142, !118, !131, !26, !28, !27}
!143 = distinct !DISubprogram(name: "n09_runtime_stride", scope: !1, file: !1, line: 49, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!144 = !DILocation(line: 51, column: 21, scope: !143)
!145 = !DILocation(line: 51, column: 3, scope: !143)
!146 = !DILocation(line: 51, column: 26, scope: !143)
!147 = !DILocation(line: 51, column: 42, scope: !143)
!148 = !DILocation(line: 51, column: 38, scope: !143)
!149 = !{!150, !150, i64 0}
!150 = !{!"int", !18, i64 0}
!151 = !DILocation(line: 51, column: 31, scope: !143)
!152 = !DILocation(line: 51, column: 36, scope: !143)
!153 = distinct !{!153, !145, !154, !26, !27, !28}
!154 = !DILocation(line: 51, column: 50, scope: !143)
!155 = distinct !{!155, !156}
!156 = !{!"llvm.loop.unroll.disable"}
!157 = !DILocation(line: 52, column: 1, scope: !143)
!158 = distinct !{!158, !145, !154, !26, !27}
