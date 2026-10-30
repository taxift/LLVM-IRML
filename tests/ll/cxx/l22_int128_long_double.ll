; ModuleID = 'l22_int128_long_double.cpp'
source_filename = "l22_int128_long_double.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z8mul64x64mm(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = zext i64 %0 to i128, !dbg !11
  %4 = zext i64 %1 to i128, !dbg !12
  %5 = mul nuw i128 %4, %3, !dbg !13
  %6 = trunc i128 %5 to i64, !dbg !14
  %7 = lshr i128 %5, 64, !dbg !14
  %8 = trunc i128 %7 to i64, !dbg !14
  %9 = insertvalue { i64, i64 } poison, i64 %6, 0, !dbg !14
  %10 = insertvalue { i64, i64 } %9, i64 %8, 1, !dbg !14
  ret { i64, i64 } %10, !dbg !14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z5mulhimm(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !15 {
  %3 = zext i64 %0 to i128, !dbg !16
  %4 = zext i64 %1 to i128, !dbg !17
  %5 = mul nuw i128 %4, %3, !dbg !18
  %6 = lshr i128 %5, 64, !dbg !19
  %7 = trunc i128 %6 to i64, !dbg !20
  ret i64 %7, !dbg !21
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z6add128nn(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #0 !dbg !22 {
  %5 = zext i64 %1 to i128
  %6 = shl nuw i128 %5, 64
  %7 = zext i64 %0 to i128
  %8 = zext i64 %2 to i128
  %9 = or disjoint i128 %6, %7
  %10 = add i128 %9, %8
  %11 = trunc i128 %10 to i64, !dbg !23
  %12 = lshr i128 %10, 64, !dbg !23
  %13 = trunc i128 %12 to i64, !dbg !23
  %14 = add i64 %13, %3, !dbg !23
  %15 = insertvalue { i64, i64 } poison, i64 %11, 0, !dbg !23
  %16 = insertvalue { i64, i64 } %15, i64 %14, 1, !dbg !23
  ret { i64, i64 } %16, !dbg !23
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z6div128nn(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #0 !dbg !24 {
  %5 = zext i64 %1 to i128
  %6 = shl nuw i128 %5, 64
  %7 = zext i64 %0 to i128
  %8 = or disjoint i128 %6, %7
  %9 = zext i64 %3 to i128
  %10 = shl nuw i128 %9, 64
  %11 = zext i64 %2 to i128
  %12 = or disjoint i128 %10, %11
  %13 = sdiv i128 %8, %12, !dbg !25
  %14 = trunc i128 %13 to i64, !dbg !26
  %15 = lshr i128 %13, 64, !dbg !26
  %16 = trunc i128 %15 to i64, !dbg !26
  %17 = insertvalue { i64, i64 } poison, i64 %14, 0, !dbg !26
  %18 = insertvalue { i64, i64 } %17, i64 %16, 1, !dbg !26
  ret { i64, i64 } %18, !dbg !26
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z6mod128oo(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #0 !dbg !27 {
  %5 = zext i64 %1 to i128
  %6 = shl nuw i128 %5, 64
  %7 = zext i64 %0 to i128
  %8 = or disjoint i128 %6, %7
  %9 = zext i64 %3 to i128
  %10 = shl nuw i128 %9, 64
  %11 = zext i64 %2 to i128
  %12 = or disjoint i128 %10, %11
  %13 = urem i128 %8, %12, !dbg !28
  %14 = trunc i128 %13 to i64, !dbg !29
  %15 = lshr i128 %13, 64, !dbg !29
  %16 = trunc i128 %15 to i64, !dbg !29
  %17 = insertvalue { i64, i64 } poison, i64 %14, 0, !dbg !29
  %18 = insertvalue { i64, i64 } %17, i64 %16, 1, !dbg !29
  ret { i64, i64 } %18, !dbg !29
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z6shl128oi(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !30 {
  %4 = zext i64 %1 to i128
  %5 = shl nuw i128 %4, 64
  %6 = zext i64 %0 to i128
  %7 = or disjoint i128 %5, %6
  %8 = zext nneg i32 %2 to i128, !dbg !31
  %9 = shl i128 %7, %8, !dbg !31
  %10 = trunc i128 %9 to i64, !dbg !32
  %11 = lshr i128 %9, 64, !dbg !32
  %12 = trunc i128 %11 to i64, !dbg !32
  %13 = insertvalue { i64, i64 } poison, i64 %10, 0, !dbg !32
  %14 = insertvalue { i64, i64 } %13, i64 %12, 1, !dbg !32
  ret { i64, i64 } %14, !dbg !32
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z6sar128ni(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !33 {
  %4 = zext i64 %1 to i128
  %5 = shl nuw i128 %4, 64
  %6 = zext i64 %0 to i128
  %7 = or disjoint i128 %5, %6
  %8 = zext nneg i32 %2 to i128, !dbg !34
  %9 = ashr i128 %7, %8, !dbg !34
  %10 = trunc i128 %9 to i64, !dbg !35
  %11 = lshr i128 %9, 64, !dbg !35
  %12 = trunc i128 %11 to i64, !dbg !35
  %13 = insertvalue { i64, i64 } poison, i64 %10, 0, !dbg !35
  %14 = insertvalue { i64, i64 } %13, i64 %12, 1, !dbg !35
  ret { i64, i64 } %14, !dbg !35
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z5lt128nn(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #0 !dbg !36 {
  %5 = zext i64 %1 to i128
  %6 = shl nuw i128 %5, 64
  %7 = zext i64 %0 to i128
  %8 = or disjoint i128 %6, %7
  %9 = zext i64 %3 to i128
  %10 = shl nuw i128 %9, 64
  %11 = zext i64 %2 to i128
  %12 = or disjoint i128 %10, %11
  %13 = icmp slt i128 %8, %12, !dbg !37
  ret i1 %13, !dbg !38
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z12factorial128j(i32 noundef %0) local_unnamed_addr #0 !dbg !39 {
  %2 = icmp ult i32 %0, 2, !dbg !40
  br i1 %2, label %33, label %3, !dbg !41

3:                                                ; preds = %1
  %4 = add i32 %0, 1, !dbg !41
  %5 = tail call i32 @llvm.umax.i32(i32 %4, i32 3), !dbg !41
  %6 = add i32 %5, -2, !dbg !41
  %7 = icmp ult i32 %6, 2, !dbg !41
  br i1 %7, label %26, label %8, !dbg !41

8:                                                ; preds = %3
  %9 = and i32 %6, -2, !dbg !41
  %10 = add i32 %9, 2, !dbg !41
  br label %11, !dbg !41

11:                                               ; preds = %11, %8
  %12 = phi i32 [ 0, %8 ], [ %17, %11 ]
  %13 = phi <2 x i32> [ <i32 2, i32 3>, %8 ], [ %18, %11 ]
  %14 = phi <2 x i128> [ <i128 1, i128 1>, %8 ], [ %16, %11 ]
  %15 = zext <2 x i32> %13 to <2 x i128>, !dbg !42
  %16 = mul <2 x i128> %14, %15, !dbg !43
  %17 = add nuw i32 %12, 2
  %18 = add <2 x i32> %13, <i32 2, i32 2>
  %19 = icmp eq i32 %17, %9
  br i1 %19, label %20, label %11, !llvm.loop !44

20:                                               ; preds = %11
  %21 = tail call i128 @llvm.vector.reduce.mul.v2i128(<2 x i128> %16), !dbg !41
  %22 = icmp eq i32 %6, %9, !dbg !41
  %23 = trunc i128 %21 to i64, !dbg !41
  %24 = lshr i128 %21, 64, !dbg !41
  %25 = trunc i128 %24 to i64, !dbg !41
  br i1 %22, label %33, label %26, !dbg !41

26:                                               ; preds = %3, %20
  %27 = phi i32 [ 2, %3 ], [ %10, %20 ]
  %28 = phi i128 [ 1, %3 ], [ %21, %20 ]
  br label %38, !dbg !41

29:                                               ; preds = %38
  %30 = trunc i128 %42 to i64, !dbg !41
  %31 = lshr i128 %42, 64, !dbg !41
  %32 = trunc i128 %31 to i64, !dbg !41
  br label %33, !dbg !41

33:                                               ; preds = %20, %29, %1
  %34 = phi i64 [ 1, %1 ], [ %23, %20 ], [ %30, %29 ]
  %35 = phi i64 [ 0, %1 ], [ %25, %20 ], [ %32, %29 ]
  %36 = insertvalue { i64, i64 } poison, i64 %34, 0, !dbg !48
  %37 = insertvalue { i64, i64 } %36, i64 %35, 1, !dbg !48
  ret { i64, i64 } %37, !dbg !48

38:                                               ; preds = %26, %38
  %39 = phi i32 [ %43, %38 ], [ %27, %26 ]
  %40 = phi i128 [ %42, %38 ], [ %28, %26 ]
  %41 = zext i32 %39 to i128, !dbg !42
  %42 = mul i128 %40, %41, !dbg !43
  %43 = add nuw i32 %39, 1, !dbg !49
  %44 = icmp eq i32 %43, %5, !dbg !40
  br i1 %44, label %29, label %38, !dbg !41, !llvm.loop !50
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef { i64, i64 } @_Z6sum128PKoi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 !dbg !51 {
  %3 = icmp sgt i32 %1, 0, !dbg !52
  br i1 %3, label %4, label %34, !dbg !53

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !52
  %6 = and i64 %5, 7, !dbg !53
  %7 = icmp ult i32 %1, 8, !dbg !53
  br i1 %7, label %14, label %8, !dbg !53

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !53
  br label %39, !dbg !53

10:                                               ; preds = %39
  %11 = trunc i128 %73 to i64, !dbg !53
  %12 = lshr i128 %73, 64, !dbg !53
  %13 = trunc i128 %12 to i64, !dbg !53
  br label %14, !dbg !53

14:                                               ; preds = %10, %4
  %15 = phi i64 [ undef, %4 ], [ %11, %10 ]
  %16 = phi i64 [ 0, %4 ], [ %13, %10 ]
  %17 = phi i64 [ 0, %4 ], [ %74, %10 ]
  %18 = phi i128 [ 0, %4 ], [ %73, %10 ]
  %19 = icmp eq i64 %6, 0, !dbg !53
  br i1 %19, label %34, label %20, !dbg !53

20:                                               ; preds = %14, %20
  %21 = phi i64 [ %27, %20 ], [ %17, %14 ]
  %22 = phi i128 [ %26, %20 ], [ %18, %14 ]
  %23 = phi i64 [ %28, %20 ], [ 0, %14 ]
  %24 = getelementptr inbounds i128, ptr %0, i64 %21, !dbg !54
  %25 = load i128, ptr %24, align 16, !dbg !54, !tbaa !55
  %26 = add i128 %25, %22, !dbg !59
  %27 = add nuw nsw i64 %21, 1, !dbg !60
  %28 = add i64 %23, 1, !dbg !53
  %29 = icmp eq i64 %28, %6, !dbg !53
  br i1 %29, label %30, label %20, !dbg !53, !llvm.loop !61

30:                                               ; preds = %20
  %31 = trunc i128 %26 to i64, !dbg !53
  %32 = lshr i128 %26, 64, !dbg !53
  %33 = trunc i128 %32 to i64, !dbg !53
  br label %34, !dbg !53

34:                                               ; preds = %30, %14, %2
  %35 = phi i64 [ 0, %2 ], [ %15, %14 ], [ %31, %30 ]
  %36 = phi i64 [ 0, %2 ], [ %16, %14 ], [ %33, %30 ]
  %37 = insertvalue { i64, i64 } poison, i64 %35, 0, !dbg !63
  %38 = insertvalue { i64, i64 } %37, i64 %36, 1, !dbg !63
  ret { i64, i64 } %38, !dbg !63

39:                                               ; preds = %39, %8
  %40 = phi i64 [ 0, %8 ], [ %74, %39 ]
  %41 = phi i128 [ 0, %8 ], [ %73, %39 ]
  %42 = phi i64 [ 0, %8 ], [ %75, %39 ]
  %43 = getelementptr inbounds i128, ptr %0, i64 %40, !dbg !54
  %44 = load i128, ptr %43, align 16, !dbg !54, !tbaa !55
  %45 = add i128 %44, %41, !dbg !59
  %46 = or disjoint i64 %40, 1, !dbg !60
  %47 = getelementptr inbounds i128, ptr %0, i64 %46, !dbg !54
  %48 = load i128, ptr %47, align 16, !dbg !54, !tbaa !55
  %49 = add i128 %48, %45, !dbg !59
  %50 = or disjoint i64 %40, 2, !dbg !60
  %51 = getelementptr inbounds i128, ptr %0, i64 %50, !dbg !54
  %52 = load i128, ptr %51, align 16, !dbg !54, !tbaa !55
  %53 = add i128 %52, %49, !dbg !59
  %54 = or disjoint i64 %40, 3, !dbg !60
  %55 = getelementptr inbounds i128, ptr %0, i64 %54, !dbg !54
  %56 = load i128, ptr %55, align 16, !dbg !54, !tbaa !55
  %57 = add i128 %56, %53, !dbg !59
  %58 = or disjoint i64 %40, 4, !dbg !60
  %59 = getelementptr inbounds i128, ptr %0, i64 %58, !dbg !54
  %60 = load i128, ptr %59, align 16, !dbg !54, !tbaa !55
  %61 = add i128 %60, %57, !dbg !59
  %62 = or disjoint i64 %40, 5, !dbg !60
  %63 = getelementptr inbounds i128, ptr %0, i64 %62, !dbg !54
  %64 = load i128, ptr %63, align 16, !dbg !54, !tbaa !55
  %65 = add i128 %64, %61, !dbg !59
  %66 = or disjoint i64 %40, 6, !dbg !60
  %67 = getelementptr inbounds i128, ptr %0, i64 %66, !dbg !54
  %68 = load i128, ptr %67, align 16, !dbg !54, !tbaa !55
  %69 = add i128 %68, %65, !dbg !59
  %70 = or disjoint i64 %40, 7, !dbg !60
  %71 = getelementptr inbounds i128, ptr %0, i64 %70, !dbg !54
  %72 = load i128, ptr %71, align 16, !dbg !54, !tbaa !55
  %73 = add i128 %72, %69, !dbg !59
  %74 = add nuw nsw i64 %40, 8, !dbg !60
  %75 = add i64 %42, 8, !dbg !53
  %76 = icmp eq i64 %75, %9, !dbg !53
  br i1 %76, label %10, label %39, !dbg !53, !llvm.loop !64
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef x86_fp80 @_Z7ld_polye(x86_fp80 noundef %0) local_unnamed_addr #0 !dbg !66 {
  %2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %0, x86_fp80 0xK4000C000000000000000, x86_fp80 0xK40008000000000000000), !dbg !67
  %3 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %2, x86_fp80 %0, x86_fp80 0xKBFFFC000000000000000), !dbg !68
  %4 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %3, x86_fp80 %0, x86_fp80 0xK3FFD8000000000000000), !dbg !69
  ret x86_fp80 %4, !dbg !70
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare x86_fp80 @llvm.fmuladd.f80(x86_fp80, x86_fp80, x86_fp80) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef x86_fp80 @_Z6ld_divee(x86_fp80 noundef %0, x86_fp80 noundef %1) local_unnamed_addr #0 !dbg !71 {
  %3 = fdiv x86_fp80 %0, %1, !dbg !72
  ret x86_fp80 %3, !dbg !73
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef x86_fp80 @_Z6ld_sumPKei(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 !dbg !74 {
  %3 = icmp sgt i32 %1, 0, !dbg !75
  br i1 %3, label %4, label %25, !dbg !76

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !75
  %6 = and i64 %5, 7, !dbg !76
  %7 = icmp ult i32 %1, 8, !dbg !76
  br i1 %7, label %10, label %8, !dbg !76

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !76
  br label %27, !dbg !76

10:                                               ; preds = %27, %4
  %11 = phi x86_fp80 [ undef, %4 ], [ %61, %27 ]
  %12 = phi i64 [ 0, %4 ], [ %62, %27 ]
  %13 = phi x86_fp80 [ 0xK00000000000000000000, %4 ], [ %61, %27 ]
  %14 = icmp eq i64 %6, 0, !dbg !76
  br i1 %14, label %25, label %15, !dbg !76

15:                                               ; preds = %10, %15
  %16 = phi i64 [ %22, %15 ], [ %12, %10 ]
  %17 = phi x86_fp80 [ %21, %15 ], [ %13, %10 ]
  %18 = phi i64 [ %23, %15 ], [ 0, %10 ]
  %19 = getelementptr inbounds x86_fp80, ptr %0, i64 %16, !dbg !77
  %20 = load x86_fp80, ptr %19, align 16, !dbg !77, !tbaa !78
  %21 = fadd x86_fp80 %17, %20, !dbg !80
  %22 = add nuw nsw i64 %16, 1, !dbg !81
  %23 = add i64 %18, 1, !dbg !76
  %24 = icmp eq i64 %23, %6, !dbg !76
  br i1 %24, label %25, label %15, !dbg !76, !llvm.loop !82

25:                                               ; preds = %10, %15, %2
  %26 = phi x86_fp80 [ 0xK00000000000000000000, %2 ], [ %11, %10 ], [ %21, %15 ], !dbg !83
  ret x86_fp80 %26, !dbg !84

27:                                               ; preds = %27, %8
  %28 = phi i64 [ 0, %8 ], [ %62, %27 ]
  %29 = phi x86_fp80 [ 0xK00000000000000000000, %8 ], [ %61, %27 ]
  %30 = phi i64 [ 0, %8 ], [ %63, %27 ]
  %31 = getelementptr inbounds x86_fp80, ptr %0, i64 %28, !dbg !77
  %32 = load x86_fp80, ptr %31, align 16, !dbg !77, !tbaa !78
  %33 = fadd x86_fp80 %29, %32, !dbg !80
  %34 = or disjoint i64 %28, 1, !dbg !81
  %35 = getelementptr inbounds x86_fp80, ptr %0, i64 %34, !dbg !77
  %36 = load x86_fp80, ptr %35, align 16, !dbg !77, !tbaa !78
  %37 = fadd x86_fp80 %33, %36, !dbg !80
  %38 = or disjoint i64 %28, 2, !dbg !81
  %39 = getelementptr inbounds x86_fp80, ptr %0, i64 %38, !dbg !77
  %40 = load x86_fp80, ptr %39, align 16, !dbg !77, !tbaa !78
  %41 = fadd x86_fp80 %37, %40, !dbg !80
  %42 = or disjoint i64 %28, 3, !dbg !81
  %43 = getelementptr inbounds x86_fp80, ptr %0, i64 %42, !dbg !77
  %44 = load x86_fp80, ptr %43, align 16, !dbg !77, !tbaa !78
  %45 = fadd x86_fp80 %41, %44, !dbg !80
  %46 = or disjoint i64 %28, 4, !dbg !81
  %47 = getelementptr inbounds x86_fp80, ptr %0, i64 %46, !dbg !77
  %48 = load x86_fp80, ptr %47, align 16, !dbg !77, !tbaa !78
  %49 = fadd x86_fp80 %45, %48, !dbg !80
  %50 = or disjoint i64 %28, 5, !dbg !81
  %51 = getelementptr inbounds x86_fp80, ptr %0, i64 %50, !dbg !77
  %52 = load x86_fp80, ptr %51, align 16, !dbg !77, !tbaa !78
  %53 = fadd x86_fp80 %49, %52, !dbg !80
  %54 = or disjoint i64 %28, 6, !dbg !81
  %55 = getelementptr inbounds x86_fp80, ptr %0, i64 %54, !dbg !77
  %56 = load x86_fp80, ptr %55, align 16, !dbg !77, !tbaa !78
  %57 = fadd x86_fp80 %53, %56, !dbg !80
  %58 = or disjoint i64 %28, 7, !dbg !81
  %59 = getelementptr inbounds x86_fp80, ptr %0, i64 %58, !dbg !77
  %60 = load x86_fp80, ptr %59, align 16, !dbg !77, !tbaa !78
  %61 = fadd x86_fp80 %57, %60, !dbg !80
  %62 = add nuw nsw i64 %28, 8, !dbg !81
  %63 = add i64 %30, 8, !dbg !76
  %64 = icmp eq i64 %63, %9, !dbg !76
  br i1 %64, label %10, label %27, !dbg !76, !llvm.loop !85
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef x86_fp80 @_Z9int_to_ldn(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !87 {
  %3 = zext i64 %1 to i128
  %4 = shl nuw i128 %3, 64
  %5 = zext i64 %0 to i128
  %6 = or disjoint i128 %4, %5
  %7 = sitofp i128 %6 to x86_fp80, !dbg !88
  ret x86_fp80 %7, !dbg !89
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z9ld_to_inte(x86_fp80 noundef %0) local_unnamed_addr #0 !dbg !90 {
  %2 = fptosi x86_fp80 %0 to i128, !dbg !91
  %3 = trunc i128 %2 to i64, !dbg !92
  %4 = lshr i128 %2, 64, !dbg !92
  %5 = trunc i128 %4 to i64, !dbg !92
  %6 = insertvalue { i64, i64 } poison, i64 %3, 0, !dbg !92
  %7 = insertvalue { i64, i64 } %6, i64 %5, 1, !dbg !92
  ret { i64, i64 } %7, !dbg !92
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @_Z12ld_to_doublee(x86_fp80 noundef %0) local_unnamed_addr #0 !dbg !93 {
  %2 = fptrunc x86_fp80 %0 to double, !dbg !94
  ret double %2, !dbg !95
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z7ld_lessee(x86_fp80 noundef %0, x86_fp80 noundef %1) local_unnamed_addr #0 !dbg !96 {
  %3 = fcmp olt x86_fp80 %0, %1, !dbg !97
  ret i1 %3, !dbg !98
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef x86_fp80 @_Z6ld_abse(x86_fp80 noundef %0) local_unnamed_addr #0 !dbg !99 {
  %2 = tail call x86_fp80 @llvm.fabs.f80(x86_fp80 %0), !dbg !100
  ret x86_fp80 %2, !dbg !101
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare x86_fp80 @llvm.fabs.f80(x86_fp80) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i128 @llvm.vector.reduce.mul.v2i128(<2 x i128>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l22_int128_long_double.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "mul64x64", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 64, scope: !8)
!12 = !DILocation(line: 5, column: 68, scope: !8)
!13 = !DILocation(line: 5, column: 66, scope: !8)
!14 = !DILocation(line: 5, column: 51, scope: !8)
!15 = distinct !DISubprogram(name: "mulhi", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!16 = !DILocation(line: 6, column: 87, scope: !15)
!17 = !DILocation(line: 6, column: 91, scope: !15)
!18 = !DILocation(line: 6, column: 89, scope: !15)
!19 = !DILocation(line: 6, column: 94, scope: !15)
!20 = !DILocation(line: 6, column: 79, scope: !15)
!21 = !DILocation(line: 6, column: 57, scope: !15)
!22 = distinct !DISubprogram(name: "add128", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = !DILocation(line: 7, column: 31, scope: !22)
!24 = distinct !DISubprogram(name: "div128", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DILocation(line: 8, column: 40, scope: !24)
!26 = !DILocation(line: 8, column: 31, scope: !24)
!27 = distinct !DISubprogram(name: "mod128", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 9, column: 40, scope: !27)
!29 = !DILocation(line: 9, column: 31, scope: !27)
!30 = distinct !DISubprogram(name: "shl128", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 10, column: 39, scope: !30)
!32 = !DILocation(line: 10, column: 30, scope: !30)
!33 = distinct !DISubprogram(name: "sar128", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 11, column: 39, scope: !33)
!35 = !DILocation(line: 11, column: 30, scope: !33)
!36 = distinct !DISubprogram(name: "lt128", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DILocation(line: 12, column: 39, scope: !36)
!38 = !DILocation(line: 12, column: 30, scope: !36)
!39 = distinct !DISubprogram(name: "factorial128", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = !DILocation(line: 16, column: 26, scope: !39)
!41 = !DILocation(line: 16, column: 3, scope: !39)
!42 = !DILocation(line: 16, column: 42, scope: !39)
!43 = !DILocation(line: 16, column: 39, scope: !39)
!44 = distinct !{!44, !41, !42, !45, !46, !47}
!45 = !{!"llvm.loop.mustprogress"}
!46 = !{!"llvm.loop.isvectorized", i32 1}
!47 = !{!"llvm.loop.unroll.runtime.disable"}
!48 = !DILocation(line: 18, column: 1, scope: !39)
!49 = !DILocation(line: 16, column: 32, scope: !39)
!50 = distinct !{!50, !41, !42, !45, !47, !46}
!51 = distinct !DISubprogram(name: "sum128", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DILocation(line: 22, column: 21, scope: !51)
!53 = !DILocation(line: 22, column: 3, scope: !51)
!54 = !DILocation(line: 22, column: 36, scope: !51)
!55 = !{!56, !56, i64 0}
!56 = !{!"__int128", !57, i64 0}
!57 = !{!"omnipotent char", !58, i64 0}
!58 = !{!"Simple C++ TBAA"}
!59 = !DILocation(line: 22, column: 33, scope: !51)
!60 = !DILocation(line: 22, column: 26, scope: !51)
!61 = distinct !{!61, !62}
!62 = !{!"llvm.loop.unroll.disable"}
!63 = !DILocation(line: 24, column: 1, scope: !51)
!64 = distinct !{!64, !53, !65, !45}
!65 = !DILocation(line: 22, column: 39, scope: !51)
!66 = distinct !DISubprogram(name: "ld_poly", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = !DILocation(line: 26, column: 56, scope: !66)
!68 = !DILocation(line: 26, column: 68, scope: !66)
!69 = !DILocation(line: 26, column: 80, scope: !66)
!70 = !DILocation(line: 26, column: 38, scope: !66)
!71 = distinct !DISubprogram(name: "ld_div", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = !DILocation(line: 27, column: 61, scope: !71)
!73 = !DILocation(line: 27, column: 52, scope: !71)
!74 = distinct !DISubprogram(name: "ld_sum", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = !DILocation(line: 30, column: 21, scope: !74)
!76 = !DILocation(line: 30, column: 3, scope: !74)
!77 = !DILocation(line: 30, column: 36, scope: !74)
!78 = !{!79, !79, i64 0}
!79 = !{!"long double", !57, i64 0}
!80 = !DILocation(line: 30, column: 33, scope: !74)
!81 = !DILocation(line: 30, column: 26, scope: !74)
!82 = distinct !{!82, !62}
!83 = !DILocation(line: 0, scope: !74)
!84 = !DILocation(line: 31, column: 3, scope: !74)
!85 = distinct !{!85, !76, !86, !45}
!86 = !DILocation(line: 30, column: 39, scope: !74)
!87 = distinct !DISubprogram(name: "int_to_ld", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = !DILocation(line: 33, column: 53, scope: !87)
!89 = !DILocation(line: 33, column: 33, scope: !87)
!90 = distinct !DISubprogram(name: "ld_to_int", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = !DILocation(line: 34, column: 46, scope: !90)
!92 = !DILocation(line: 34, column: 33, scope: !90)
!93 = distinct !DISubprogram(name: "ld_to_double", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = !DILocation(line: 35, column: 53, scope: !93)
!95 = !DILocation(line: 35, column: 38, scope: !93)
!96 = distinct !DISubprogram(name: "ld_less", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = !DILocation(line: 36, column: 55, scope: !96)
!98 = !DILocation(line: 36, column: 46, scope: !96)
!99 = distinct !DISubprogram(name: "ld_abs", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DILocation(line: 37, column: 44, scope: !99)
!101 = !DILocation(line: 37, column: 37, scope: !99)
