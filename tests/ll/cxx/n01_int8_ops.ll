; ModuleID = 'n01_int8_ops.cpp'
source_filename = "n01_int8_ops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n01_add_sat_u8PhPKhS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = icmp sgt i32 %3, 0, !dbg !11
  br i1 %5, label %6, label %53, !dbg !12

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !11
  %8 = icmp ult i32 %3, 16, !dbg !12
  br i1 %8, label %51, label %9, !dbg !12

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 32, !dbg !12
  br i1 %10, label %32, label %11, !dbg !12

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483616, !dbg !12
  br label %13, !dbg !12

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %25, %13 ], !dbg !13
  %15 = getelementptr inbounds i8, ptr %1, i64 %14, !dbg !14
  %16 = load <32 x i8>, ptr %15, align 1, !dbg !14, !tbaa !15
  %17 = zext <32 x i8> %16 to <32 x i32>, !dbg !14
  %18 = getelementptr inbounds i8, ptr %2, i64 %14, !dbg !18
  %19 = load <32 x i8>, ptr %18, align 1, !dbg !18, !tbaa !15
  %20 = zext <32 x i8> %19 to <32 x i32>, !dbg !18
  %21 = add nuw nsw <32 x i32> %20, %17, !dbg !19
  %22 = tail call <32 x i32> @llvm.umin.v32i32(<32 x i32> %21, <32 x i32> <i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255>), !dbg !20
  %23 = trunc <32 x i32> %22 to <32 x i8>, !dbg !20
  %24 = getelementptr inbounds i8, ptr %0, i64 %14, !dbg !21
  store <32 x i8> %23, ptr %24, align 1, !dbg !22, !tbaa !15
  %25 = add nuw i64 %14, 32, !dbg !13
  %26 = icmp eq i64 %25, %12, !dbg !13
  br i1 %26, label %27, label %13, !dbg !13, !llvm.loop !23

27:                                               ; preds = %13
  %28 = icmp eq i64 %12, %7, !dbg !12
  br i1 %28, label %53, label %29, !dbg !12

29:                                               ; preds = %27
  %30 = and i64 %7, 16, !dbg !12
  %31 = icmp eq i64 %30, 0, !dbg !12
  br i1 %31, label %51, label %32, !dbg !12

32:                                               ; preds = %9, %29
  %33 = phi i64 [ %12, %29 ], [ 0, %9 ]
  %34 = and i64 %7, 2147483632, !dbg !12
  br label %35, !dbg !12

35:                                               ; preds = %35, %32
  %36 = phi i64 [ %33, %32 ], [ %47, %35 ], !dbg !13
  %37 = getelementptr inbounds i8, ptr %1, i64 %36, !dbg !14
  %38 = load <16 x i8>, ptr %37, align 1, !dbg !14, !tbaa !15
  %39 = zext <16 x i8> %38 to <16 x i32>, !dbg !14
  %40 = getelementptr inbounds i8, ptr %2, i64 %36, !dbg !18
  %41 = load <16 x i8>, ptr %40, align 1, !dbg !18, !tbaa !15
  %42 = zext <16 x i8> %41 to <16 x i32>, !dbg !18
  %43 = add nuw nsw <16 x i32> %42, %39, !dbg !19
  %44 = tail call <16 x i32> @llvm.umin.v16i32(<16 x i32> %43, <16 x i32> <i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255, i32 255>), !dbg !20
  %45 = trunc <16 x i32> %44 to <16 x i8>, !dbg !20
  %46 = getelementptr inbounds i8, ptr %0, i64 %36, !dbg !21
  store <16 x i8> %45, ptr %46, align 1, !dbg !22, !tbaa !15
  %47 = add nuw i64 %36, 16, !dbg !13
  %48 = icmp eq i64 %47, %34, !dbg !13
  br i1 %48, label %49, label %35, !dbg !13, !llvm.loop !28

49:                                               ; preds = %35
  %50 = icmp eq i64 %34, %7, !dbg !12
  br i1 %50, label %53, label %51, !dbg !12

51:                                               ; preds = %6, %29, %49
  %52 = phi i64 [ 0, %6 ], [ %12, %29 ], [ %34, %49 ]
  br label %54, !dbg !12

53:                                               ; preds = %54, %27, %49, %4
  ret void, !dbg !29

54:                                               ; preds = %51, %54
  %55 = phi i64 [ %66, %54 ], [ %52, %51 ]
  %56 = getelementptr inbounds i8, ptr %1, i64 %55, !dbg !14
  %57 = load i8, ptr %56, align 1, !dbg !14, !tbaa !15
  %58 = zext i8 %57 to i32, !dbg !14
  %59 = getelementptr inbounds i8, ptr %2, i64 %55, !dbg !18
  %60 = load i8, ptr %59, align 1, !dbg !18, !tbaa !15
  %61 = zext i8 %60 to i32, !dbg !18
  %62 = add nuw nsw i32 %61, %58, !dbg !19
  %63 = tail call i32 @llvm.umin.i32(i32 %62, i32 255), !dbg !20
  %64 = trunc i32 %63 to i8, !dbg !20
  %65 = getelementptr inbounds i8, ptr %0, i64 %55, !dbg !21
  store i8 %64, ptr %65, align 1, !dbg !22, !tbaa !15
  %66 = add nuw nsw i64 %55, 1, !dbg !13
  %67 = icmp eq i64 %66, %7, !dbg !11
  br i1 %67, label %53, label %54, !dbg !12, !llvm.loop !30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z14n01_sub_sat_i8PaPKaS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !31 {
  %5 = icmp sgt i32 %3, 0, !dbg !32
  br i1 %5, label %6, label %45, !dbg !33

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !32
  %8 = icmp ult i32 %3, 16, !dbg !33
  br i1 %8, label %43, label %9, !dbg !33

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 32, !dbg !33
  br i1 %10, label %28, label %11, !dbg !33

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483616, !dbg !33
  br label %13, !dbg !33

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %21, %13 ], !dbg !34
  %15 = getelementptr inbounds i8, ptr %1, i64 %14, !dbg !35
  %16 = load <32 x i8>, ptr %15, align 1, !dbg !35, !tbaa !15
  %17 = getelementptr inbounds i8, ptr %2, i64 %14, !dbg !36
  %18 = load <32 x i8>, ptr %17, align 1, !dbg !36, !tbaa !15
  %19 = tail call <32 x i8> @llvm.ssub.sat.v32i8(<32 x i8> %16, <32 x i8> %18), !dbg !37
  %20 = getelementptr inbounds i8, ptr %0, i64 %14, !dbg !38
  store <32 x i8> %19, ptr %20, align 1, !dbg !39, !tbaa !15
  %21 = add nuw i64 %14, 32, !dbg !34
  %22 = icmp eq i64 %21, %12, !dbg !34
  br i1 %22, label %23, label %13, !dbg !34, !llvm.loop !40

23:                                               ; preds = %13
  %24 = icmp eq i64 %12, %7, !dbg !33
  br i1 %24, label %45, label %25, !dbg !33

25:                                               ; preds = %23
  %26 = and i64 %7, 16, !dbg !33
  %27 = icmp eq i64 %26, 0, !dbg !33
  br i1 %27, label %43, label %28, !dbg !33

28:                                               ; preds = %9, %25
  %29 = phi i64 [ %12, %25 ], [ 0, %9 ]
  %30 = and i64 %7, 2147483632, !dbg !33
  br label %31, !dbg !33

31:                                               ; preds = %31, %28
  %32 = phi i64 [ %29, %28 ], [ %39, %31 ], !dbg !34
  %33 = getelementptr inbounds i8, ptr %1, i64 %32, !dbg !35
  %34 = load <16 x i8>, ptr %33, align 1, !dbg !35, !tbaa !15
  %35 = getelementptr inbounds i8, ptr %2, i64 %32, !dbg !36
  %36 = load <16 x i8>, ptr %35, align 1, !dbg !36, !tbaa !15
  %37 = tail call <16 x i8> @llvm.ssub.sat.v16i8(<16 x i8> %34, <16 x i8> %36), !dbg !37
  %38 = getelementptr inbounds i8, ptr %0, i64 %32, !dbg !38
  store <16 x i8> %37, ptr %38, align 1, !dbg !39, !tbaa !15
  %39 = add nuw i64 %32, 16, !dbg !34
  %40 = icmp eq i64 %39, %30, !dbg !34
  br i1 %40, label %41, label %31, !dbg !34, !llvm.loop !42

41:                                               ; preds = %31
  %42 = icmp eq i64 %30, %7, !dbg !33
  br i1 %42, label %45, label %43, !dbg !33

43:                                               ; preds = %6, %25, %41
  %44 = phi i64 [ 0, %6 ], [ %12, %25 ], [ %30, %41 ]
  br label %46, !dbg !33

45:                                               ; preds = %46, %23, %41, %4
  ret void, !dbg !43

46:                                               ; preds = %43, %46
  %47 = phi i64 [ %54, %46 ], [ %44, %43 ]
  %48 = getelementptr inbounds i8, ptr %1, i64 %47, !dbg !35
  %49 = load i8, ptr %48, align 1, !dbg !35, !tbaa !15
  %50 = getelementptr inbounds i8, ptr %2, i64 %47, !dbg !36
  %51 = load i8, ptr %50, align 1, !dbg !36, !tbaa !15
  %52 = tail call i8 @llvm.ssub.sat.i8(i8 %49, i8 %51), !dbg !37
  %53 = getelementptr inbounds i8, ptr %0, i64 %47, !dbg !38
  store i8 %52, ptr %53, align 1, !dbg !39, !tbaa !15
  %54 = add nuw nsw i64 %47, 1, !dbg !34
  %55 = icmp eq i64 %54, %7, !dbg !32
  br i1 %55, label %45, label %46, !dbg !33, !llvm.loop !44
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z16n01_sum_widen_i8PKai(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 !dbg !45 {
  %3 = icmp sgt i32 %1, 0, !dbg !46
  br i1 %3, label %4, label %24, !dbg !47

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !46
  %6 = icmp ult i32 %1, 8, !dbg !47
  br i1 %6, label %21, label %7, !dbg !47

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640, !dbg !47
  br label %9, !dbg !47

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %16, %9 ], !dbg !48
  %11 = phi <8 x i32> [ zeroinitializer, %7 ], [ %15, %9 ]
  %12 = getelementptr inbounds i8, ptr %0, i64 %10, !dbg !49
  %13 = load <8 x i8>, ptr %12, align 1, !dbg !49, !tbaa !15
  %14 = sext <8 x i8> %13 to <8 x i32>, !dbg !49
  %15 = add <8 x i32> %11, %14, !dbg !50
  %16 = add nuw i64 %10, 8, !dbg !48
  %17 = icmp eq i64 %16, %8, !dbg !48
  br i1 %17, label %18, label %9, !dbg !48, !llvm.loop !51

18:                                               ; preds = %9
  %19 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %15), !dbg !47
  %20 = icmp eq i64 %8, %5, !dbg !47
  br i1 %20, label %24, label %21, !dbg !47

21:                                               ; preds = %4, %18
  %22 = phi i64 [ 0, %4 ], [ %8, %18 ]
  %23 = phi i32 [ 0, %4 ], [ %19, %18 ]
  br label %26, !dbg !47

24:                                               ; preds = %26, %18, %2
  %25 = phi i32 [ 0, %2 ], [ %19, %18 ], [ %32, %26 ], !dbg !53
  ret i32 %25, !dbg !54

26:                                               ; preds = %21, %26
  %27 = phi i64 [ %33, %26 ], [ %22, %21 ]
  %28 = phi i32 [ %32, %26 ], [ %23, %21 ]
  %29 = getelementptr inbounds i8, ptr %0, i64 %27, !dbg !49
  %30 = load i8, ptr %29, align 1, !dbg !49, !tbaa !15
  %31 = sext i8 %30 to i32, !dbg !49
  %32 = add nsw i32 %28, %31, !dbg !50
  %33 = add nuw nsw i64 %27, 1, !dbg !48
  %34 = icmp eq i64 %33, %5, !dbg !46
  br i1 %34, label %24, label %26, !dbg !47, !llvm.loop !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z10n01_sad_u8PKhS0_i(ptr noalias nocapture noundef readonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #1 !dbg !56 {
  %4 = icmp sgt i32 %2, 0, !dbg !57
  br i1 %4, label %5, label %30, !dbg !58

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !57
  %7 = icmp ult i32 %2, 8, !dbg !58
  br i1 %7, label %27, label %8, !dbg !58

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !58
  br label %10, !dbg !58

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %22, %10 ], !dbg !59
  %12 = phi <8 x i32> [ zeroinitializer, %8 ], [ %21, %10 ]
  %13 = getelementptr inbounds i8, ptr %0, i64 %11, !dbg !60
  %14 = load <8 x i8>, ptr %13, align 1, !dbg !60, !tbaa !15
  %15 = zext <8 x i8> %14 to <8 x i32>, !dbg !60
  %16 = getelementptr inbounds i8, ptr %1, i64 %11, !dbg !61
  %17 = load <8 x i8>, ptr %16, align 1, !dbg !61, !tbaa !15
  %18 = zext <8 x i8> %17 to <8 x i32>, !dbg !61
  %19 = sub nsw <8 x i32> %15, %18, !dbg !62
  %20 = tail call <8 x i32> @llvm.abs.v8i32(<8 x i32> %19, i1 true), !dbg !63
  %21 = add <8 x i32> %20, %12, !dbg !64
  %22 = add nuw i64 %11, 8, !dbg !59
  %23 = icmp eq i64 %22, %9, !dbg !59
  br i1 %23, label %24, label %10, !dbg !59, !llvm.loop !65

24:                                               ; preds = %10
  %25 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %21), !dbg !58
  %26 = icmp eq i64 %9, %6, !dbg !58
  br i1 %26, label %30, label %27, !dbg !58

27:                                               ; preds = %5, %24
  %28 = phi i64 [ 0, %5 ], [ %9, %24 ]
  %29 = phi i32 [ 0, %5 ], [ %25, %24 ]
  br label %32, !dbg !58

30:                                               ; preds = %32, %24, %3
  %31 = phi i32 [ 0, %3 ], [ %25, %24 ], [ %43, %32 ], !dbg !67
  ret i32 %31, !dbg !68

32:                                               ; preds = %27, %32
  %33 = phi i64 [ %44, %32 ], [ %28, %27 ]
  %34 = phi i32 [ %43, %32 ], [ %29, %27 ]
  %35 = getelementptr inbounds i8, ptr %0, i64 %33, !dbg !60
  %36 = load i8, ptr %35, align 1, !dbg !60, !tbaa !15
  %37 = zext i8 %36 to i32, !dbg !60
  %38 = getelementptr inbounds i8, ptr %1, i64 %33, !dbg !61
  %39 = load i8, ptr %38, align 1, !dbg !61, !tbaa !15
  %40 = zext i8 %39 to i32, !dbg !61
  %41 = sub nsw i32 %37, %40, !dbg !62
  %42 = tail call i32 @llvm.abs.i32(i32 %41, i1 true), !dbg !63
  %43 = add i32 %42, %34, !dbg !64
  %44 = add nuw nsw i64 %33, 1, !dbg !59
  %45 = icmp eq i64 %44, %6, !dbg !57
  br i1 %45, label %30, label %32, !dbg !58, !llvm.loop !69
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10n01_avg_u8PhPKhS1_i(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !70 {
  %5 = icmp sgt i32 %3, 0, !dbg !71
  br i1 %5, label %6, label %55, !dbg !72

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !71
  %8 = icmp ult i32 %3, 16, !dbg !72
  br i1 %8, label %53, label %9, !dbg !72

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 32, !dbg !72
  br i1 %10, label %33, label %11, !dbg !72

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483616, !dbg !72
  br label %13, !dbg !72

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %26, %13 ], !dbg !73
  %15 = getelementptr inbounds i8, ptr %1, i64 %14, !dbg !74
  %16 = load <32 x i8>, ptr %15, align 1, !dbg !74, !tbaa !15
  %17 = zext <32 x i8> %16 to <32 x i16>, !dbg !74
  %18 = getelementptr inbounds i8, ptr %2, i64 %14, !dbg !75
  %19 = load <32 x i8>, ptr %18, align 1, !dbg !75, !tbaa !15
  %20 = zext <32 x i8> %19 to <32 x i16>, !dbg !75
  %21 = add nuw nsw <32 x i16> %17, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>, !dbg !76
  %22 = add nuw nsw <32 x i16> %21, %20, !dbg !77
  %23 = lshr <32 x i16> %22, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>, !dbg !78
  %24 = trunc <32 x i16> %23 to <32 x i8>, !dbg !79
  %25 = getelementptr inbounds i8, ptr %0, i64 %14, !dbg !80
  store <32 x i8> %24, ptr %25, align 1, !dbg !81, !tbaa !15
  %26 = add nuw i64 %14, 32, !dbg !73
  %27 = icmp eq i64 %26, %12, !dbg !73
  br i1 %27, label %28, label %13, !dbg !73, !llvm.loop !82

28:                                               ; preds = %13
  %29 = icmp eq i64 %12, %7, !dbg !72
  br i1 %29, label %55, label %30, !dbg !72

30:                                               ; preds = %28
  %31 = and i64 %7, 16, !dbg !72
  %32 = icmp eq i64 %31, 0, !dbg !72
  br i1 %32, label %53, label %33, !dbg !72

33:                                               ; preds = %9, %30
  %34 = phi i64 [ %12, %30 ], [ 0, %9 ]
  %35 = and i64 %7, 2147483632, !dbg !72
  br label %36, !dbg !72

36:                                               ; preds = %36, %33
  %37 = phi i64 [ %34, %33 ], [ %49, %36 ], !dbg !73
  %38 = getelementptr inbounds i8, ptr %1, i64 %37, !dbg !74
  %39 = load <16 x i8>, ptr %38, align 1, !dbg !74, !tbaa !15
  %40 = zext <16 x i8> %39 to <16 x i16>, !dbg !74
  %41 = getelementptr inbounds i8, ptr %2, i64 %37, !dbg !75
  %42 = load <16 x i8>, ptr %41, align 1, !dbg !75, !tbaa !15
  %43 = zext <16 x i8> %42 to <16 x i16>, !dbg !75
  %44 = add nuw nsw <16 x i16> %40, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>, !dbg !76
  %45 = add nuw nsw <16 x i16> %44, %43, !dbg !77
  %46 = lshr <16 x i16> %45, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>, !dbg !78
  %47 = trunc <16 x i16> %46 to <16 x i8>, !dbg !79
  %48 = getelementptr inbounds i8, ptr %0, i64 %37, !dbg !80
  store <16 x i8> %47, ptr %48, align 1, !dbg !81, !tbaa !15
  %49 = add nuw i64 %37, 16, !dbg !73
  %50 = icmp eq i64 %49, %35, !dbg !73
  br i1 %50, label %51, label %36, !dbg !73, !llvm.loop !84

51:                                               ; preds = %36
  %52 = icmp eq i64 %35, %7, !dbg !72
  br i1 %52, label %55, label %53, !dbg !72

53:                                               ; preds = %6, %30, %51
  %54 = phi i64 [ 0, %6 ], [ %12, %30 ], [ %35, %51 ]
  br label %56, !dbg !72

55:                                               ; preds = %56, %28, %51, %4
  ret void, !dbg !85

56:                                               ; preds = %53, %56
  %57 = phi i64 [ %69, %56 ], [ %54, %53 ]
  %58 = getelementptr inbounds i8, ptr %1, i64 %57, !dbg !74
  %59 = load i8, ptr %58, align 1, !dbg !74, !tbaa !15
  %60 = zext i8 %59 to i16, !dbg !74
  %61 = getelementptr inbounds i8, ptr %2, i64 %57, !dbg !75
  %62 = load i8, ptr %61, align 1, !dbg !75, !tbaa !15
  %63 = zext i8 %62 to i16, !dbg !75
  %64 = add nuw nsw i16 %60, 1, !dbg !76
  %65 = add nuw nsw i16 %64, %63, !dbg !77
  %66 = lshr i16 %65, 1, !dbg !78
  %67 = trunc i16 %66 to i8, !dbg !79
  %68 = getelementptr inbounds i8, ptr %0, i64 %57, !dbg !80
  store i8 %67, ptr %68, align 1, !dbg !81, !tbaa !15
  %69 = add nuw nsw i64 %57, 1, !dbg !73
  %70 = icmp eq i64 %69, %7, !dbg !71
  br i1 %70, label %55, label %56, !dbg !72, !llvm.loop !86
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef signext i8 @_Z10n01_max_i8PKai(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 !dbg !87 {
  %3 = icmp sgt i32 %1, 0, !dbg !88
  br i1 %3, label %4, label %45, !dbg !89

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !88
  %6 = icmp ult i32 %1, 16, !dbg !89
  br i1 %6, label %42, label %7, !dbg !89

7:                                                ; preds = %4
  %8 = icmp ult i32 %1, 32, !dbg !89
  br i1 %8, label %25, label %9, !dbg !89

9:                                                ; preds = %7
  %10 = and i64 %5, 2147483616, !dbg !89
  br label %11, !dbg !89

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %17, %11 ], !dbg !90
  %13 = phi <32 x i8> [ <i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128, i8 -128>, %9 ], [ %16, %11 ]
  %14 = getelementptr inbounds i8, ptr %0, i64 %12, !dbg !91
  %15 = load <32 x i8>, ptr %14, align 1, !dbg !92, !tbaa !15
  %16 = tail call <32 x i8> @llvm.smax.v32i8(<32 x i8> %13, <32 x i8> %15), !dbg !101
  %17 = add nuw i64 %12, 32, !dbg !90
  %18 = icmp eq i64 %17, %10, !dbg !90
  br i1 %18, label %19, label %11, !dbg !90, !llvm.loop !102

19:                                               ; preds = %11
  %20 = tail call i8 @llvm.vector.reduce.smax.v32i8(<32 x i8> %16), !dbg !89
  %21 = icmp eq i64 %10, %5, !dbg !89
  br i1 %21, label %45, label %22, !dbg !89

22:                                               ; preds = %19
  %23 = and i64 %5, 16, !dbg !89
  %24 = icmp eq i64 %23, 0, !dbg !89
  br i1 %24, label %42, label %25, !dbg !89

25:                                               ; preds = %7, %22
  %26 = phi i8 [ -128, %7 ], [ %20, %22 ]
  %27 = phi i64 [ 0, %7 ], [ %10, %22 ]
  %28 = and i64 %5, 2147483632, !dbg !89
  %29 = insertelement <16 x i8> poison, i8 %26, i64 0, !dbg !89
  %30 = shufflevector <16 x i8> %29, <16 x i8> poison, <16 x i32> zeroinitializer, !dbg !89
  br label %31, !dbg !89

31:                                               ; preds = %31, %25
  %32 = phi i64 [ %27, %25 ], [ %37, %31 ], !dbg !90
  %33 = phi <16 x i8> [ %30, %25 ], [ %36, %31 ]
  %34 = getelementptr inbounds i8, ptr %0, i64 %32, !dbg !91
  %35 = load <16 x i8>, ptr %34, align 1, !dbg !92, !tbaa !15
  %36 = tail call <16 x i8> @llvm.smax.v16i8(<16 x i8> %33, <16 x i8> %35), !dbg !101
  %37 = add nuw i64 %32, 16, !dbg !90
  %38 = icmp eq i64 %37, %28, !dbg !90
  br i1 %38, label %39, label %31, !dbg !90, !llvm.loop !104

39:                                               ; preds = %31
  %40 = tail call i8 @llvm.vector.reduce.smax.v16i8(<16 x i8> %36), !dbg !89
  %41 = icmp eq i64 %28, %5, !dbg !89
  br i1 %41, label %45, label %42, !dbg !89

42:                                               ; preds = %4, %22, %39
  %43 = phi i64 [ 0, %4 ], [ %10, %22 ], [ %28, %39 ]
  %44 = phi i8 [ -128, %4 ], [ %20, %22 ], [ %40, %39 ]
  br label %47, !dbg !89

45:                                               ; preds = %47, %19, %39, %2
  %46 = phi i8 [ -128, %2 ], [ %20, %19 ], [ %40, %39 ], [ %52, %47 ], !dbg !105
  ret i8 %46, !dbg !106

47:                                               ; preds = %42, %47
  %48 = phi i64 [ %53, %47 ], [ %43, %42 ]
  %49 = phi i8 [ %52, %47 ], [ %44, %42 ]
  %50 = getelementptr inbounds i8, ptr %0, i64 %48, !dbg !91
  %51 = load i8, ptr %50, align 1, !dbg !92, !tbaa !15
  %52 = tail call i8 @llvm.smax.i8(i8 %49, i8 %51), !dbg !101
  %53 = add nuw nsw i64 %48, 1, !dbg !90
  %54 = icmp eq i64 %53, %5, !dbg !88
  br i1 %54, label %45, label %47, !dbg !89, !llvm.loop !107
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ssub.sat.i8(i8, i8) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.smax.i8(i8, i8) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <32 x i32> @llvm.umin.v32i32(<32 x i32>, <32 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i32> @llvm.umin.v16i32(<16 x i32>, <16 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <32 x i8> @llvm.ssub.sat.v32i8(<32 x i8>, <32 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i8> @llvm.ssub.sat.v16i8(<16 x i8>, <16 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.abs.v8i32(<8 x i32>, i1 immarg) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <32 x i8> @llvm.smax.v32i8(<32 x i8>, <32 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.smax.v32i8(<32 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i8> @llvm.smax.v16i8(<16 x i8>, <16 x i8>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.smax.v16i8(<16 x i8>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n01_int8_ops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n01_add_sat_u8", scope: !1, file: !1, line: 6, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 21, scope: !8)
!12 = !DILocation(line: 8, column: 3, scope: !8)
!13 = !DILocation(line: 8, column: 26, scope: !8)
!14 = !DILocation(line: 9, column: 27, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 9, column: 44, scope: !8)
!19 = !DILocation(line: 9, column: 33, scope: !8)
!20 = !DILocation(line: 10, column: 12, scope: !8)
!21 = !DILocation(line: 10, column: 5, scope: !8)
!22 = !DILocation(line: 10, column: 10, scope: !8)
!23 = distinct !{!23, !12, !24, !25, !26, !27}
!24 = !DILocation(line: 11, column: 3, scope: !8)
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{!"llvm.loop.isvectorized", i32 1}
!27 = !{!"llvm.loop.unroll.runtime.disable"}
!28 = distinct !{!28, !12, !24, !25, !26, !27}
!29 = !DILocation(line: 12, column: 1, scope: !8)
!30 = distinct !{!30, !12, !24, !25, !27, !26}
!31 = distinct !DISubprogram(name: "n01_sub_sat_i8", scope: !1, file: !1, line: 14, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 16, column: 21, scope: !31)
!33 = !DILocation(line: 16, column: 3, scope: !31)
!34 = !DILocation(line: 16, column: 26, scope: !31)
!35 = !DILocation(line: 17, column: 17, scope: !31)
!36 = !DILocation(line: 17, column: 29, scope: !31)
!37 = !DILocation(line: 18, column: 19, scope: !31)
!38 = !DILocation(line: 18, column: 5, scope: !31)
!39 = !DILocation(line: 18, column: 10, scope: !31)
!40 = distinct !{!40, !33, !41, !25, !26, !27}
!41 = !DILocation(line: 19, column: 3, scope: !31)
!42 = distinct !{!42, !33, !41, !25, !26, !27}
!43 = !DILocation(line: 20, column: 1, scope: !31)
!44 = distinct !{!44, !33, !41, !25, !27, !26}
!45 = distinct !DISubprogram(name: "n01_sum_widen_i8", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DILocation(line: 24, column: 21, scope: !45)
!47 = !DILocation(line: 24, column: 3, scope: !45)
!48 = !DILocation(line: 24, column: 26, scope: !45)
!49 = !DILocation(line: 25, column: 10, scope: !45)
!50 = !DILocation(line: 25, column: 7, scope: !45)
!51 = distinct !{!51, !47, !52, !25, !26, !27}
!52 = !DILocation(line: 25, column: 13, scope: !45)
!53 = !DILocation(line: 0, scope: !45)
!54 = !DILocation(line: 26, column: 3, scope: !45)
!55 = distinct !{!55, !47, !52, !25, !27, !26}
!56 = distinct !DISubprogram(name: "n01_sad_u8", scope: !1, file: !1, line: 29, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 32, column: 21, scope: !56)
!58 = !DILocation(line: 32, column: 3, scope: !56)
!59 = !DILocation(line: 32, column: 26, scope: !56)
!60 = !DILocation(line: 33, column: 32, scope: !56)
!61 = !DILocation(line: 33, column: 44, scope: !56)
!62 = !DILocation(line: 33, column: 38, scope: !56)
!63 = !DILocation(line: 33, column: 19, scope: !56)
!64 = !DILocation(line: 33, column: 7, scope: !56)
!65 = distinct !{!65, !58, !66, !25, !26, !27}
!66 = !DILocation(line: 33, column: 50, scope: !56)
!67 = !DILocation(line: 0, scope: !56)
!68 = !DILocation(line: 34, column: 3, scope: !56)
!69 = distinct !{!69, !58, !66, !25, !27, !26}
!70 = distinct !DISubprogram(name: "n01_avg_u8", scope: !1, file: !1, line: 37, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = !DILocation(line: 39, column: 21, scope: !70)
!72 = !DILocation(line: 39, column: 3, scope: !70)
!73 = !DILocation(line: 39, column: 26, scope: !70)
!74 = !DILocation(line: 40, column: 30, scope: !70)
!75 = !DILocation(line: 40, column: 47, scope: !70)
!76 = !DILocation(line: 40, column: 36, scope: !70)
!77 = !DILocation(line: 40, column: 53, scope: !70)
!78 = !DILocation(line: 40, column: 59, scope: !70)
!79 = !DILocation(line: 40, column: 20, scope: !70)
!80 = !DILocation(line: 40, column: 5, scope: !70)
!81 = !DILocation(line: 40, column: 10, scope: !70)
!82 = distinct !{!82, !72, !83, !25, !26, !27}
!83 = !DILocation(line: 40, column: 63, scope: !70)
!84 = distinct !{!84, !72, !83, !25, !26, !27}
!85 = !DILocation(line: 41, column: 1, scope: !70)
!86 = distinct !{!86, !72, !83, !25, !27, !26}
!87 = distinct !DISubprogram(name: "n01_max_i8", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = !DILocation(line: 45, column: 21, scope: !87)
!89 = !DILocation(line: 45, column: 3, scope: !87)
!90 = !DILocation(line: 45, column: 26, scope: !87)
!91 = !DILocation(line: 46, column: 21, scope: !87)
!92 = !DILocation(line: 41, column: 20, scope: !93, inlinedAt: !95)
!93 = distinct !DISubprogram(name: "operator()<signed char, signed char>", scope: !94, file: !94, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!95 = distinct !DILocation(line: 30, column: 10, scope: !96, inlinedAt: !98)
!96 = distinct !DISubprogram(name: "max<signed char, std::__1::__less<void, void> >", scope: !97, file: !97, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/max.h", directory: "")
!98 = distinct !DILocation(line: 36, column: 10, scope: !99, inlinedAt: !100)
!99 = distinct !DISubprogram(name: "max<signed char>", scope: !97, file: !97, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = distinct !DILocation(line: 46, column: 9, scope: !87)
!101 = !DILocation(line: 46, column: 9, scope: !87)
!102 = distinct !{!102, !89, !103, !25, !26, !27}
!103 = !DILocation(line: 46, column: 25, scope: !87)
!104 = distinct !{!104, !89, !103, !25, !26, !27}
!105 = !DILocation(line: 0, scope: !87)
!106 = !DILocation(line: 47, column: 3, scope: !87)
!107 = distinct !{!107, !89, !103, !25, !27, !26}
