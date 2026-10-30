; ModuleID = 'n13_bit_ops.cpp'
source_filename = "n13_bit_ops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n13_popcount_u32PhPKji(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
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
  %14 = tail call <8 x i32> @llvm.ctpop.v8i32(<8 x i32> %13), !dbg !19, !range !20
  %15 = trunc <8 x i32> %14 to <8 x i8>, !dbg !19
  %16 = getelementptr inbounds i8, ptr %0, i64 %11, !dbg !21
  store <8 x i8> %15, ptr %16, align 1, !dbg !22, !tbaa !23
  %17 = add nuw i64 %11, 8, !dbg !13
  %18 = icmp eq i64 %17, %9, !dbg !13
  br i1 %18, label %19, label %10, !dbg !13, !llvm.loop !24

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !12
  br i1 %20, label %23, label %21, !dbg !12

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !12

23:                                               ; preds = %24, %19, %3
  ret void, !dbg !29

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !14
  %27 = load i32, ptr %26, align 4, !dbg !14, !tbaa !15
  %28 = tail call i32 @llvm.ctpop.i32(i32 %27), !dbg !19, !range !20
  %29 = trunc i32 %28 to i8, !dbg !19
  %30 = getelementptr inbounds i8, ptr %0, i64 %25, !dbg !21
  store i8 %29, ptr %30, align 1, !dbg !22, !tbaa !23
  %31 = add nuw nsw i64 %25, 1, !dbg !13
  %32 = icmp eq i64 %31, %6, !dbg !11
  br i1 %32, label %23, label %24, !dbg !12, !llvm.loop !30
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.ctpop.i32(i32) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z18n13_popcount_totalPKmi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #2 !dbg !31 {
  %3 = icmp sgt i32 %1, 0, !dbg !32
  br i1 %3, label %4, label %24, !dbg !33

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !32
  %6 = icmp ult i32 %1, 4, !dbg !33
  br i1 %6, label %21, label %7, !dbg !33

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !33
  br label %9, !dbg !33

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %16, %9 ], !dbg !34
  %11 = phi <4 x i64> [ zeroinitializer, %7 ], [ %15, %9 ]
  %12 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !35
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !35, !tbaa !36
  %14 = tail call <4 x i64> @llvm.ctpop.v4i64(<4 x i64> %13), !dbg !38, !range !39
  %15 = add <4 x i64> %14, %11, !dbg !40
  %16 = add nuw i64 %10, 4, !dbg !34
  %17 = icmp eq i64 %16, %8, !dbg !34
  br i1 %17, label %18, label %9, !dbg !34, !llvm.loop !41

18:                                               ; preds = %9
  %19 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %15), !dbg !33
  %20 = icmp eq i64 %8, %5, !dbg !33
  br i1 %20, label %24, label %21, !dbg !33

21:                                               ; preds = %4, %18
  %22 = phi i64 [ 0, %4 ], [ %8, %18 ]
  %23 = phi i64 [ 0, %4 ], [ %19, %18 ]
  br label %26, !dbg !33

24:                                               ; preds = %26, %18, %2
  %25 = phi i64 [ 0, %2 ], [ %19, %18 ], [ %32, %26 ], !dbg !43
  ret i64 %25, !dbg !44

26:                                               ; preds = %21, %26
  %27 = phi i64 [ %33, %26 ], [ %22, %21 ]
  %28 = phi i64 [ %32, %26 ], [ %23, %21 ]
  %29 = getelementptr inbounds i64, ptr %0, i64 %27, !dbg !35
  %30 = load i64, ptr %29, align 8, !dbg !35, !tbaa !36
  %31 = tail call i64 @llvm.ctpop.i64(i64 %30), !dbg !38, !range !39
  %32 = add i64 %31, %28, !dbg !40
  %33 = add nuw nsw i64 %27, 1, !dbg !34
  %34 = icmp eq i64 %33, %5, !dbg !32
  br i1 %34, label %24, label %26, !dbg !33, !llvm.loop !45
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z11n13_clz_u32PiPKji(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !46 {
  %4 = icmp sgt i32 %2, 0, !dbg !47
  br i1 %4, label %5, label %22, !dbg !48

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !47
  %7 = icmp ult i32 %2, 8, !dbg !48
  br i1 %7, label %20, label %8, !dbg !48

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !48
  br label %10, !dbg !48

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !49
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !50
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !50, !tbaa !15
  %14 = tail call <8 x i32> @llvm.ctlz.v8i32(<8 x i32> %13, i1 false), !range !20
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !51
  store <8 x i32> %14, ptr %15, align 4, !dbg !52, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !49
  %17 = icmp eq i64 %16, %9, !dbg !49
  br i1 %17, label %18, label %10, !dbg !49, !llvm.loop !53

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !48
  br i1 %19, label %22, label %20, !dbg !48

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !48

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !55

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i32, ptr %1, i64 %24, !dbg !50
  %26 = load i32, ptr %25, align 4, !dbg !50, !tbaa !15
  %27 = tail call i32 @llvm.ctlz.i32(i32 %26, i1 false), !range !20
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !51
  store i32 %27, ptr %28, align 4, !dbg !52, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !49
  %30 = icmp eq i64 %29, %6, !dbg !47
  br i1 %30, label %22, label %23, !dbg !48, !llvm.loop !56
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.ctlz.i32(i32, i1 immarg) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z11n13_ctz_u64PlPKmi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !57 {
  %4 = icmp sgt i32 %2, 0, !dbg !58
  br i1 %4, label %5, label %22, !dbg !59

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !58
  %7 = icmp ult i32 %2, 4, !dbg !59
  br i1 %7, label %20, label %8, !dbg !59

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !59
  br label %10, !dbg !59

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !60
  %12 = getelementptr inbounds i64, ptr %1, i64 %11, !dbg !61
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !61, !tbaa !36
  %14 = tail call <4 x i64> @llvm.cttz.v4i64(<4 x i64> %13, i1 false), !range !39
  %15 = getelementptr inbounds i64, ptr %0, i64 %11, !dbg !62
  store <4 x i64> %14, ptr %15, align 8, !dbg !63, !tbaa !36
  %16 = add nuw i64 %11, 4, !dbg !60
  %17 = icmp eq i64 %16, %9, !dbg !60
  br i1 %17, label %18, label %10, !dbg !60, !llvm.loop !64

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !59
  br i1 %19, label %22, label %20, !dbg !59

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !59

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !66

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i64, ptr %1, i64 %24, !dbg !61
  %26 = load i64, ptr %25, align 8, !dbg !61, !tbaa !36
  %27 = tail call i64 @llvm.cttz.i64(i64 %26, i1 false), !range !39
  %28 = getelementptr inbounds i64, ptr %0, i64 %24, !dbg !62
  store i64 %27, ptr %28, align 8, !dbg !63, !tbaa !36
  %29 = add nuw nsw i64 %24, 1, !dbg !60
  %30 = icmp eq i64 %29, %6, !dbg !58
  br i1 %30, label %22, label %23, !dbg !59, !llvm.loop !67
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12n13_rotl_u32PjPKjS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !68 {
  %5 = icmp sgt i32 %3, 0, !dbg !69
  br i1 %5, label %6, label %25, !dbg !70

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !69
  %8 = icmp ult i32 %3, 8, !dbg !70
  br i1 %8, label %23, label %9, !dbg !70

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !70
  br label %11, !dbg !70

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %19, %11 ], !dbg !71
  %13 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !72
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !72, !tbaa !15
  %15 = getelementptr inbounds i32, ptr %1, i64 %12, !dbg !73
  %16 = load <8 x i32>, ptr %15, align 4, !dbg !73, !tbaa !15
  %17 = tail call <8 x i32> @llvm.fshl.v8i32(<8 x i32> %16, <8 x i32> %16, <8 x i32> %14), !dbg !74
  %18 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !75
  store <8 x i32> %17, ptr %18, align 4, !dbg !76, !tbaa !15
  %19 = add nuw i64 %12, 8, !dbg !71
  %20 = icmp eq i64 %19, %10, !dbg !71
  br i1 %20, label %21, label %11, !dbg !71, !llvm.loop !77

21:                                               ; preds = %11
  %22 = icmp eq i64 %10, %7, !dbg !70
  br i1 %22, label %25, label %23, !dbg !70

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %10, %21 ]
  br label %26, !dbg !70

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !79

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %34, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds i32, ptr %2, i64 %27, !dbg !72
  %29 = load i32, ptr %28, align 4, !dbg !72, !tbaa !15
  %30 = getelementptr inbounds i32, ptr %1, i64 %27, !dbg !73
  %31 = load i32, ptr %30, align 4, !dbg !73, !tbaa !15
  %32 = tail call i32 @llvm.fshl.i32(i32 %31, i32 %31, i32 %29), !dbg !74
  %33 = getelementptr inbounds i32, ptr %0, i64 %27, !dbg !75
  store i32 %32, ptr %33, align 4, !dbg !76, !tbaa !15
  %34 = add nuw nsw i64 %27, 1, !dbg !71
  %35 = icmp eq i64 %34, %7, !dbg !69
  br i1 %35, label %25, label %26, !dbg !70, !llvm.loop !80
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z20n13_rotr_u64_builtinPmPKmi(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !81 {
  %4 = icmp sgt i32 %2, 0, !dbg !82
  br i1 %4, label %5, label %22, !dbg !83

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !82
  %7 = icmp ult i32 %2, 4, !dbg !83
  br i1 %7, label %20, label %8, !dbg !83

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !83
  br label %10, !dbg !83

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !84
  %12 = getelementptr inbounds i64, ptr %1, i64 %11, !dbg !85
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !85, !tbaa !36
  %14 = tail call <4 x i64> @llvm.fshl.v4i64(<4 x i64> %13, <4 x i64> %13, <4 x i64> <i64 51, i64 51, i64 51, i64 51>), !dbg !86
  %15 = getelementptr inbounds i64, ptr %0, i64 %11, !dbg !87
  store <4 x i64> %14, ptr %15, align 8, !dbg !88, !tbaa !36
  %16 = add nuw i64 %11, 4, !dbg !84
  %17 = icmp eq i64 %16, %9, !dbg !84
  br i1 %17, label %18, label %10, !dbg !84, !llvm.loop !89

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !83
  br i1 %19, label %22, label %20, !dbg !83

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !83

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !91

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i64, ptr %1, i64 %24, !dbg !85
  %26 = load i64, ptr %25, align 8, !dbg !85, !tbaa !36
  %27 = tail call i64 @llvm.fshl.i64(i64 %26, i64 %26, i64 51), !dbg !86
  %28 = getelementptr inbounds i64, ptr %0, i64 %24, !dbg !87
  store i64 %27, ptr %28, align 8, !dbg !88, !tbaa !36
  %29 = add nuw nsw i64 %24, 1, !dbg !84
  %30 = icmp eq i64 %29, %6, !dbg !82
  br i1 %30, label %22, label %23, !dbg !83, !llvm.loop !92
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n13_bswap_u32PjPKji(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !93 {
  %4 = icmp sgt i32 %2, 0, !dbg !94
  br i1 %4, label %5, label %22, !dbg !95

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !94
  %7 = icmp ult i32 %2, 8, !dbg !95
  br i1 %7, label %20, label %8, !dbg !95

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !95
  br label %10, !dbg !95

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !96
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !97
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !97, !tbaa !15
  %14 = tail call <8 x i32> @llvm.bswap.v8i32(<8 x i32> %13), !dbg !98
  %15 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !99
  store <8 x i32> %14, ptr %15, align 4, !dbg !100, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !96
  %17 = icmp eq i64 %16, %9, !dbg !96
  br i1 %17, label %18, label %10, !dbg !96, !llvm.loop !101

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !95
  br i1 %19, label %22, label %20, !dbg !95

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !95

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !103

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds i32, ptr %1, i64 %24, !dbg !97
  %26 = load i32, ptr %25, align 4, !dbg !97, !tbaa !15
  %27 = tail call i32 @llvm.bswap.i32(i32 %26), !dbg !98
  %28 = getelementptr inbounds i32, ptr %0, i64 %24, !dbg !99
  store i32 %27, ptr %28, align 4, !dbg !100, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !96
  %30 = icmp eq i64 %29, %6, !dbg !94
  br i1 %30, label %22, label %23, !dbg !95, !llvm.loop !104
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.bswap.i32(i32) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z13n13_bswap_u16Pti(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !105 {
  %3 = icmp sgt i32 %1, 0, !dbg !106
  br i1 %3, label %4, label %37, !dbg !107

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !106
  %6 = icmp ult i32 %1, 8, !dbg !107
  br i1 %6, label %35, label %7, !dbg !107

7:                                                ; preds = %4
  %8 = icmp ult i32 %1, 16, !dbg !107
  br i1 %8, label %23, label %9, !dbg !107

9:                                                ; preds = %7
  %10 = and i64 %5, 2147483632, !dbg !107
  br label %11, !dbg !107

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %16, %11 ], !dbg !108
  %13 = getelementptr inbounds i16, ptr %0, i64 %12, !dbg !109
  %14 = load <16 x i16>, ptr %13, align 2, !dbg !109, !tbaa !110
  %15 = tail call <16 x i16> @llvm.bswap.v16i16(<16 x i16> %14), !dbg !112
  store <16 x i16> %15, ptr %13, align 2, !dbg !113, !tbaa !110
  %16 = add nuw i64 %12, 16, !dbg !108
  %17 = icmp eq i64 %16, %10, !dbg !108
  br i1 %17, label %18, label %11, !dbg !108, !llvm.loop !114

18:                                               ; preds = %11
  %19 = icmp eq i64 %10, %5, !dbg !107
  br i1 %19, label %37, label %20, !dbg !107

20:                                               ; preds = %18
  %21 = and i64 %5, 8, !dbg !107
  %22 = icmp eq i64 %21, 0, !dbg !107
  br i1 %22, label %35, label %23, !dbg !107

23:                                               ; preds = %7, %20
  %24 = phi i64 [ %10, %20 ], [ 0, %7 ]
  %25 = and i64 %5, 2147483640, !dbg !107
  br label %26, !dbg !107

26:                                               ; preds = %26, %23
  %27 = phi i64 [ %24, %23 ], [ %31, %26 ], !dbg !108
  %28 = getelementptr inbounds i16, ptr %0, i64 %27, !dbg !109
  %29 = load <8 x i16>, ptr %28, align 2, !dbg !109, !tbaa !110
  %30 = tail call <8 x i16> @llvm.bswap.v8i16(<8 x i16> %29), !dbg !112
  store <8 x i16> %30, ptr %28, align 2, !dbg !113, !tbaa !110
  %31 = add nuw i64 %27, 8, !dbg !108
  %32 = icmp eq i64 %31, %25, !dbg !108
  br i1 %32, label %33, label %26, !dbg !108, !llvm.loop !116

33:                                               ; preds = %26
  %34 = icmp eq i64 %25, %5, !dbg !107
  br i1 %34, label %37, label %35, !dbg !107

35:                                               ; preds = %4, %20, %33
  %36 = phi i64 [ 0, %4 ], [ %10, %20 ], [ %25, %33 ]
  br label %38, !dbg !107

37:                                               ; preds = %38, %18, %33, %2
  ret void, !dbg !117

38:                                               ; preds = %35, %38
  %39 = phi i64 [ %43, %38 ], [ %36, %35 ]
  %40 = getelementptr inbounds i16, ptr %0, i64 %39, !dbg !109
  %41 = load i16, ptr %40, align 2, !dbg !109, !tbaa !110
  %42 = tail call i16 @llvm.bswap.i16(i16 %41), !dbg !112
  store i16 %42, ptr %40, align 2, !dbg !113, !tbaa !110
  %43 = add nuw nsw i64 %39, 1, !dbg !108
  %44 = icmp eq i64 %43, %5, !dbg !106
  br i1 %44, label %37, label %38, !dbg !107, !llvm.loop !118
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.bswap.i16(i16) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z17n13_bitreverse_u8Phi(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !119 {
  %3 = icmp sgt i32 %1, 0, !dbg !120
  br i1 %3, label %4, label %37, !dbg !121

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !120
  %6 = icmp ult i32 %1, 16, !dbg !121
  br i1 %6, label %35, label %7, !dbg !121

7:                                                ; preds = %4
  %8 = icmp ult i32 %1, 32, !dbg !121
  br i1 %8, label %23, label %9, !dbg !121

9:                                                ; preds = %7
  %10 = and i64 %5, 2147483616, !dbg !121
  br label %11, !dbg !121

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %16, %11 ], !dbg !122
  %13 = getelementptr inbounds i8, ptr %0, i64 %12, !dbg !123
  %14 = load <32 x i8>, ptr %13, align 1, !dbg !123, !tbaa !23
  %15 = tail call <32 x i8> @llvm.bitreverse.v32i8(<32 x i8> %14), !dbg !124
  store <32 x i8> %15, ptr %13, align 1, !dbg !125, !tbaa !23
  %16 = add nuw i64 %12, 32, !dbg !122
  %17 = icmp eq i64 %16, %10, !dbg !122
  br i1 %17, label %18, label %11, !dbg !122, !llvm.loop !126

18:                                               ; preds = %11
  %19 = icmp eq i64 %10, %5, !dbg !121
  br i1 %19, label %37, label %20, !dbg !121

20:                                               ; preds = %18
  %21 = and i64 %5, 16, !dbg !121
  %22 = icmp eq i64 %21, 0, !dbg !121
  br i1 %22, label %35, label %23, !dbg !121

23:                                               ; preds = %7, %20
  %24 = phi i64 [ %10, %20 ], [ 0, %7 ]
  %25 = and i64 %5, 2147483632, !dbg !121
  br label %26, !dbg !121

26:                                               ; preds = %26, %23
  %27 = phi i64 [ %24, %23 ], [ %31, %26 ], !dbg !122
  %28 = getelementptr inbounds i8, ptr %0, i64 %27, !dbg !123
  %29 = load <16 x i8>, ptr %28, align 1, !dbg !123, !tbaa !23
  %30 = tail call <16 x i8> @llvm.bitreverse.v16i8(<16 x i8> %29), !dbg !124
  store <16 x i8> %30, ptr %28, align 1, !dbg !125, !tbaa !23
  %31 = add nuw i64 %27, 16, !dbg !122
  %32 = icmp eq i64 %31, %25, !dbg !122
  br i1 %32, label %33, label %26, !dbg !122, !llvm.loop !128

33:                                               ; preds = %26
  %34 = icmp eq i64 %25, %5, !dbg !121
  br i1 %34, label %37, label %35, !dbg !121

35:                                               ; preds = %4, %20, %33
  %36 = phi i64 [ 0, %4 ], [ %10, %20 ], [ %25, %33 ]
  br label %38, !dbg !121

37:                                               ; preds = %38, %18, %33, %2
  ret void, !dbg !129

38:                                               ; preds = %35, %38
  %39 = phi i64 [ %43, %38 ], [ %36, %35 ]
  %40 = getelementptr inbounds i8, ptr %0, i64 %39, !dbg !123
  %41 = load i8, ptr %40, align 1, !dbg !123, !tbaa !23
  %42 = tail call i8 @llvm.bitreverse.i8(i8 %41), !dbg !124
  store i8 %42, ptr %40, align 1, !dbg !125, !tbaa !23
  %43 = add nuw nsw i64 %39, 1, !dbg !122
  %44 = icmp eq i64 %43, %5, !dbg !120
  br i1 %44, label %37, label %38, !dbg !121, !llvm.loop !130
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.bitreverse.i8(i8) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z16n13_andnot_blendPmPKmS1_S1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, ptr noalias nocapture noundef readonly %3, i32 noundef %4) local_unnamed_addr #0 !dbg !131 {
  %6 = icmp sgt i32 %4, 0, !dbg !132
  br i1 %6, label %7, label %31, !dbg !133

7:                                                ; preds = %5
  %8 = zext nneg i32 %4 to i64, !dbg !132
  %9 = icmp ult i32 %4, 4, !dbg !133
  br i1 %9, label %29, label %10, !dbg !133

10:                                               ; preds = %7
  %11 = and i64 %8, 2147483644, !dbg !133
  br label %12, !dbg !133

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %25, %12 ], !dbg !134
  %14 = getelementptr inbounds i64, ptr %1, i64 %13, !dbg !135
  %15 = load <4 x i64>, ptr %14, align 8, !dbg !135, !tbaa !36
  %16 = getelementptr inbounds i64, ptr %3, i64 %13, !dbg !136
  %17 = load <4 x i64>, ptr %16, align 8, !dbg !136, !tbaa !36
  %18 = and <4 x i64> %17, %15, !dbg !137
  %19 = getelementptr inbounds i64, ptr %2, i64 %13, !dbg !138
  %20 = load <4 x i64>, ptr %19, align 8, !dbg !138, !tbaa !36
  %21 = xor <4 x i64> %17, <i64 -1, i64 -1, i64 -1, i64 -1>, !dbg !139
  %22 = and <4 x i64> %20, %21, !dbg !140
  %23 = or <4 x i64> %22, %18, !dbg !141
  %24 = getelementptr inbounds i64, ptr %0, i64 %13, !dbg !142
  store <4 x i64> %23, ptr %24, align 8, !dbg !143, !tbaa !36
  %25 = add nuw i64 %13, 4, !dbg !134
  %26 = icmp eq i64 %25, %11, !dbg !134
  br i1 %26, label %27, label %12, !dbg !134, !llvm.loop !144

27:                                               ; preds = %12
  %28 = icmp eq i64 %11, %8, !dbg !133
  br i1 %28, label %31, label %29, !dbg !133

29:                                               ; preds = %7, %27
  %30 = phi i64 [ 0, %7 ], [ %11, %27 ]
  br label %32, !dbg !133

31:                                               ; preds = %32, %27, %5
  ret void, !dbg !146

32:                                               ; preds = %29, %32
  %33 = phi i64 [ %45, %32 ], [ %30, %29 ]
  %34 = getelementptr inbounds i64, ptr %1, i64 %33, !dbg !135
  %35 = load i64, ptr %34, align 8, !dbg !135, !tbaa !36
  %36 = getelementptr inbounds i64, ptr %3, i64 %33, !dbg !136
  %37 = load i64, ptr %36, align 8, !dbg !136, !tbaa !36
  %38 = and i64 %37, %35, !dbg !137
  %39 = getelementptr inbounds i64, ptr %2, i64 %33, !dbg !138
  %40 = load i64, ptr %39, align 8, !dbg !138, !tbaa !36
  %41 = xor i64 %37, -1, !dbg !139
  %42 = and i64 %40, %41, !dbg !140
  %43 = or i64 %42, %38, !dbg !141
  %44 = getelementptr inbounds i64, ptr %0, i64 %33, !dbg !142
  store i64 %43, ptr %44, align 8, !dbg !143, !tbaa !36
  %45 = add nuw nsw i64 %33, 1, !dbg !134
  %46 = icmp eq i64 %45, %8, !dbg !132
  br i1 %46, label %31, label %32, !dbg !133, !llvm.loop !147
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.ctpop.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.ctpop.v4i64(<4 x i64>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.ctlz.v8i32(<8 x i32>, i1 immarg) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.cttz.v4i64(<4 x i64>, i1 immarg) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.fshl.v8i32(<8 x i32>, <8 x i32>, <8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.fshl.v4i64(<4 x i64>, <4 x i64>, <4 x i64>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.bswap.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.bswap.v16i16(<16 x i16>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.bswap.v8i16(<8 x i16>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <32 x i8> @llvm.bitreverse.v32i8(<32 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i8> @llvm.bitreverse.v16i8(<16 x i8>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n13_bit_ops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n13_popcount_u32", scope: !1, file: !1, line: 4, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 21, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 6, column: 26, scope: !8)
!14 = !DILocation(line: 6, column: 65, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 6, column: 46, scope: !8)
!20 = !{i32 0, i32 33}
!21 = !DILocation(line: 6, column: 31, scope: !8)
!22 = !DILocation(line: 6, column: 36, scope: !8)
!23 = !{!17, !17, i64 0}
!24 = distinct !{!24, !12, !25, !26, !27, !28}
!25 = !DILocation(line: 6, column: 70, scope: !8)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!"llvm.loop.isvectorized", i32 1}
!28 = !{!"llvm.loop.unroll.runtime.disable"}
!29 = !DILocation(line: 7, column: 1, scope: !8)
!30 = distinct !{!30, !12, !25, !26, !28, !27}
!31 = distinct !DISubprogram(name: "n13_popcount_total", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 11, column: 21, scope: !31)
!33 = !DILocation(line: 11, column: 3, scope: !31)
!34 = !DILocation(line: 11, column: 26, scope: !31)
!35 = !DILocation(line: 11, column: 57, scope: !31)
!36 = !{!37, !37, i64 0}
!37 = !{!"long", !17, i64 0}
!38 = !DILocation(line: 11, column: 36, scope: !31)
!39 = !{i64 0, i64 65}
!40 = !DILocation(line: 11, column: 33, scope: !31)
!41 = distinct !{!41, !33, !42, !26, !27, !28}
!42 = !DILocation(line: 11, column: 61, scope: !31)
!43 = !DILocation(line: 0, scope: !31)
!44 = !DILocation(line: 12, column: 3, scope: !31)
!45 = distinct !{!45, !33, !42, !26, !28, !27}
!46 = distinct !DISubprogram(name: "n13_clz_u32", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 16, column: 21, scope: !46)
!48 = !DILocation(line: 16, column: 3, scope: !46)
!49 = !DILocation(line: 16, column: 26, scope: !46)
!50 = !DILocation(line: 16, column: 38, scope: !46)
!51 = !DILocation(line: 16, column: 31, scope: !46)
!52 = !DILocation(line: 16, column: 36, scope: !46)
!53 = distinct !{!53, !48, !54, !26, !27, !28}
!54 = !DILocation(line: 16, column: 67, scope: !46)
!55 = !DILocation(line: 17, column: 1, scope: !46)
!56 = distinct !{!56, !48, !54, !26, !28, !27}
!57 = distinct !DISubprogram(name: "n13_ctz_u64", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = !DILocation(line: 20, column: 21, scope: !57)
!59 = !DILocation(line: 20, column: 3, scope: !57)
!60 = !DILocation(line: 20, column: 26, scope: !57)
!61 = !DILocation(line: 20, column: 38, scope: !57)
!62 = !DILocation(line: 20, column: 31, scope: !57)
!63 = !DILocation(line: 20, column: 36, scope: !57)
!64 = distinct !{!64, !59, !65, !26, !27, !28}
!65 = !DILocation(line: 20, column: 69, scope: !57)
!66 = !DILocation(line: 21, column: 1, scope: !57)
!67 = distinct !{!67, !59, !65, !26, !28, !27}
!68 = distinct !DISubprogram(name: "n13_rotl_u32", scope: !1, file: !1, line: 23, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DILocation(line: 25, column: 21, scope: !68)
!70 = !DILocation(line: 25, column: 3, scope: !68)
!71 = !DILocation(line: 25, column: 26, scope: !68)
!72 = !DILocation(line: 26, column: 18, scope: !68)
!73 = !DILocation(line: 27, column: 13, scope: !68)
!74 = !DILocation(line: 27, column: 24, scope: !68)
!75 = !DILocation(line: 27, column: 5, scope: !68)
!76 = !DILocation(line: 27, column: 10, scope: !68)
!77 = distinct !{!77, !70, !78, !26, !27, !28}
!78 = !DILocation(line: 28, column: 3, scope: !68)
!79 = !DILocation(line: 29, column: 1, scope: !68)
!80 = distinct !{!80, !70, !78, !26, !28, !27}
!81 = distinct !DISubprogram(name: "n13_rotr_u64_builtin", scope: !1, file: !1, line: 31, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!82 = !DILocation(line: 33, column: 21, scope: !81)
!83 = !DILocation(line: 33, column: 3, scope: !81)
!84 = !DILocation(line: 33, column: 26, scope: !81)
!85 = !DILocation(line: 33, column: 62, scope: !81)
!86 = !DILocation(line: 33, column: 38, scope: !81)
!87 = !DILocation(line: 33, column: 31, scope: !81)
!88 = !DILocation(line: 33, column: 36, scope: !81)
!89 = distinct !{!89, !83, !90, !26, !27, !28}
!90 = !DILocation(line: 33, column: 70, scope: !81)
!91 = !DILocation(line: 34, column: 1, scope: !81)
!92 = distinct !{!92, !83, !90, !26, !28, !27}
!93 = distinct !DISubprogram(name: "n13_bswap_u32", scope: !1, file: !1, line: 36, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = !DILocation(line: 38, column: 21, scope: !93)
!95 = !DILocation(line: 38, column: 3, scope: !93)
!96 = !DILocation(line: 38, column: 26, scope: !93)
!97 = !DILocation(line: 38, column: 56, scope: !93)
!98 = !DILocation(line: 38, column: 38, scope: !93)
!99 = !DILocation(line: 38, column: 31, scope: !93)
!100 = !DILocation(line: 38, column: 36, scope: !93)
!101 = distinct !{!101, !95, !102, !26, !27, !28}
!102 = !DILocation(line: 38, column: 60, scope: !93)
!103 = !DILocation(line: 39, column: 1, scope: !93)
!104 = distinct !{!104, !95, !102, !26, !28, !27}
!105 = distinct !DISubprogram(name: "n13_bswap_u16", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = !DILocation(line: 42, column: 21, scope: !105)
!107 = !DILocation(line: 42, column: 3, scope: !105)
!108 = !DILocation(line: 42, column: 26, scope: !105)
!109 = !DILocation(line: 42, column: 56, scope: !105)
!110 = !{!111, !111, i64 0}
!111 = !{!"short", !17, i64 0}
!112 = !DILocation(line: 42, column: 38, scope: !105)
!113 = !DILocation(line: 42, column: 36, scope: !105)
!114 = distinct !{!114, !107, !115, !26, !27, !28}
!115 = !DILocation(line: 42, column: 60, scope: !105)
!116 = distinct !{!116, !107, !115, !26, !27, !28}
!117 = !DILocation(line: 43, column: 1, scope: !105)
!118 = distinct !{!118, !107, !115, !26, !28, !27}
!119 = distinct !DISubprogram(name: "n13_bitreverse_u8", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = !DILocation(line: 46, column: 21, scope: !119)
!121 = !DILocation(line: 46, column: 3, scope: !119)
!122 = !DILocation(line: 46, column: 26, scope: !119)
!123 = !DILocation(line: 46, column: 60, scope: !119)
!124 = !DILocation(line: 46, column: 38, scope: !119)
!125 = !DILocation(line: 46, column: 36, scope: !119)
!126 = distinct !{!126, !121, !127, !26, !27, !28}
!127 = !DILocation(line: 46, column: 64, scope: !119)
!128 = distinct !{!128, !121, !127, !26, !27, !28}
!129 = !DILocation(line: 47, column: 1, scope: !119)
!130 = distinct !{!130, !121, !127, !26, !28, !27}
!131 = distinct !DISubprogram(name: "n13_andnot_blend", scope: !1, file: !1, line: 49, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!132 = !DILocation(line: 52, column: 21, scope: !131)
!133 = !DILocation(line: 52, column: 3, scope: !131)
!134 = !DILocation(line: 52, column: 26, scope: !131)
!135 = !DILocation(line: 52, column: 39, scope: !131)
!136 = !DILocation(line: 52, column: 46, scope: !131)
!137 = !DILocation(line: 52, column: 44, scope: !131)
!138 = !DILocation(line: 52, column: 55, scope: !131)
!139 = !DILocation(line: 52, column: 62, scope: !131)
!140 = !DILocation(line: 52, column: 60, scope: !131)
!141 = !DILocation(line: 52, column: 52, scope: !131)
!142 = !DILocation(line: 52, column: 31, scope: !131)
!143 = !DILocation(line: 52, column: 36, scope: !131)
!144 = distinct !{!144, !133, !145, !26, !27, !28}
!145 = !DILocation(line: 52, column: 67, scope: !131)
!146 = !DILocation(line: 53, column: 1, scope: !131)
!147 = distinct !{!147, !133, !145, !26, !28, !27}
