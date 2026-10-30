; ModuleID = 'p05_hashing.cpp'
source_filename = "p05_hashing.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.0, i64, ptr }
%struct.anon.0 = type { i64 }
%"struct.std::__1::basic_string<char>::__short" = type { %struct.anon, [0 x i8], [23 x i8] }
%struct.anon = type { i8 }

@_ZL9crc_table = internal unnamed_addr global [256 x i32] zeroinitializer, align 16
@.str = private unnamed_addr constant [44 x i8] c"The quick brown fox jumps over the lazy dog\00", align 1
@.str.1 = private unnamed_addr constant [25 x i8] c"crc32=%08x bitwise=%08x\0A\00", align 1
@.str.2 = private unnamed_addr constant [41 x i8] c"fnv1a32=%08x fnv1a64=%016llx adler=%08x\0A\00", align 1
@.str.3 = private unnamed_addr constant [23 x i8] c"big crc=%08x fnv=%08x\0A\00", align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @_Z10crc32_initv() local_unnamed_addr #0 !dbg !8 {
  br label %1, !dbg !11

1:                                                ; preds = %1, %0
  %2 = phi i64 [ 0, %0 ], [ %45, %1 ], !dbg !12
  %3 = phi <8 x i32> [ <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>, %0 ], [ %46, %1 ], !dbg !13
  %4 = and <8 x i32> %3, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %5 = icmp eq <8 x i32> %4, zeroinitializer, !dbg !14
  %6 = lshr <8 x i32> %3, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %7 = xor <8 x i32> %6, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %8 = select <8 x i1> %5, <8 x i32> %6, <8 x i32> %7, !dbg !14
  %9 = and <8 x i32> %8, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %10 = icmp eq <8 x i32> %9, zeroinitializer, !dbg !14
  %11 = lshr <8 x i32> %8, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %12 = xor <8 x i32> %11, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %13 = select <8 x i1> %10, <8 x i32> %11, <8 x i32> %12, !dbg !14
  %14 = and <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %15 = icmp eq <8 x i32> %14, zeroinitializer, !dbg !14
  %16 = lshr <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %17 = xor <8 x i32> %16, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %18 = select <8 x i1> %15, <8 x i32> %16, <8 x i32> %17, !dbg !14
  %19 = and <8 x i32> %18, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %20 = icmp eq <8 x i32> %19, zeroinitializer, !dbg !14
  %21 = lshr <8 x i32> %18, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %22 = xor <8 x i32> %21, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %23 = select <8 x i1> %20, <8 x i32> %21, <8 x i32> %22, !dbg !14
  %24 = and <8 x i32> %23, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %25 = icmp eq <8 x i32> %24, zeroinitializer, !dbg !14
  %26 = lshr <8 x i32> %23, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %27 = xor <8 x i32> %26, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %28 = select <8 x i1> %25, <8 x i32> %26, <8 x i32> %27, !dbg !14
  %29 = and <8 x i32> %28, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %30 = icmp eq <8 x i32> %29, zeroinitializer, !dbg !14
  %31 = lshr <8 x i32> %28, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %32 = xor <8 x i32> %31, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %33 = select <8 x i1> %30, <8 x i32> %31, <8 x i32> %32, !dbg !14
  %34 = and <8 x i32> %33, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %35 = icmp eq <8 x i32> %34, zeroinitializer, !dbg !14
  %36 = lshr <8 x i32> %33, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %37 = xor <8 x i32> %36, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %38 = select <8 x i1> %35, <8 x i32> %36, <8 x i32> %37, !dbg !14
  %39 = and <8 x i32> %38, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !13
  %40 = icmp eq <8 x i32> %39, zeroinitializer, !dbg !14
  %41 = lshr <8 x i32> %38, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !14
  %42 = xor <8 x i32> %41, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !14
  %43 = select <8 x i1> %40, <8 x i32> %41, <8 x i32> %42, !dbg !14
  %44 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %2, !dbg !15
  store <8 x i32> %43, ptr %44, align 16, !dbg !16, !tbaa !17
  %45 = add nuw i64 %2, 8, !dbg !12
  %46 = add <8 x i32> %3, <i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8>, !dbg !13
  %47 = icmp eq i64 %45, 256, !dbg !12
  br i1 %47, label %48, label %1, !dbg !12, !llvm.loop !21

48:                                               ; preds = %1
  ret void, !dbg !26
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z11crc32_tablePKhm(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #1 !dbg !27 {
  %3 = icmp eq i64 %1, 0, !dbg !28
  br i1 %3, label %33, label %4, !dbg !29

4:                                                ; preds = %2
  %5 = and i64 %1, 3, !dbg !29
  %6 = icmp ult i64 %1, 4, !dbg !29
  br i1 %6, label %9, label %7, !dbg !29

7:                                                ; preds = %4
  %8 = and i64 %1, -4, !dbg !29
  br label %35, !dbg !29

9:                                                ; preds = %35, %4
  %10 = phi i32 [ undef, %4 ], [ %77, %35 ]
  %11 = phi i64 [ 0, %4 ], [ %78, %35 ]
  %12 = phi i32 [ -1, %4 ], [ %77, %35 ]
  %13 = icmp eq i64 %5, 0, !dbg !29
  br i1 %13, label %30, label %14, !dbg !29

14:                                               ; preds = %9, %14
  %15 = phi i64 [ %27, %14 ], [ %11, %9 ]
  %16 = phi i32 [ %26, %14 ], [ %12, %9 ]
  %17 = phi i64 [ %28, %14 ], [ 0, %9 ]
  %18 = getelementptr inbounds i8, ptr %0, i64 %15, !dbg !30
  %19 = load i8, ptr %18, align 1, !dbg !30, !tbaa !31
  %20 = trunc i32 %16 to i8, !dbg !32
  %21 = xor i8 %19, %20, !dbg !32
  %22 = zext i8 %21 to i64, !dbg !33
  %23 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %22, !dbg !33
  %24 = load i32, ptr %23, align 4, !dbg !33, !tbaa !17
  %25 = lshr i32 %16, 8, !dbg !34
  %26 = xor i32 %24, %25, !dbg !35
  %27 = add nuw i64 %15, 1, !dbg !36
  %28 = add i64 %17, 1, !dbg !29
  %29 = icmp eq i64 %28, %5, !dbg !29
  br i1 %29, label %30, label %14, !dbg !29, !llvm.loop !37

30:                                               ; preds = %14, %9
  %31 = phi i32 [ %10, %9 ], [ %26, %14 ], !dbg !35
  %32 = xor i32 %31, -1, !dbg !39
  br label %33, !dbg !39

33:                                               ; preds = %30, %2
  %34 = phi i32 [ 0, %2 ], [ %32, %30 ], !dbg !40
  ret i32 %34, !dbg !41

35:                                               ; preds = %35, %7
  %36 = phi i64 [ 0, %7 ], [ %78, %35 ]
  %37 = phi i32 [ -1, %7 ], [ %77, %35 ]
  %38 = phi i64 [ 0, %7 ], [ %79, %35 ]
  %39 = getelementptr inbounds i8, ptr %0, i64 %36, !dbg !30
  %40 = load i8, ptr %39, align 1, !dbg !30, !tbaa !31
  %41 = trunc i32 %37 to i8, !dbg !32
  %42 = xor i8 %40, %41, !dbg !32
  %43 = zext i8 %42 to i64, !dbg !33
  %44 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %43, !dbg !33
  %45 = load i32, ptr %44, align 4, !dbg !33, !tbaa !17
  %46 = lshr i32 %37, 8, !dbg !34
  %47 = xor i32 %45, %46, !dbg !35
  %48 = or disjoint i64 %36, 1, !dbg !36
  %49 = getelementptr inbounds i8, ptr %0, i64 %48, !dbg !30
  %50 = load i8, ptr %49, align 1, !dbg !30, !tbaa !31
  %51 = trunc i32 %47 to i8, !dbg !32
  %52 = xor i8 %50, %51, !dbg !32
  %53 = zext i8 %52 to i64, !dbg !33
  %54 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %53, !dbg !33
  %55 = load i32, ptr %54, align 4, !dbg !33, !tbaa !17
  %56 = lshr i32 %47, 8, !dbg !34
  %57 = xor i32 %55, %56, !dbg !35
  %58 = or disjoint i64 %36, 2, !dbg !36
  %59 = getelementptr inbounds i8, ptr %0, i64 %58, !dbg !30
  %60 = load i8, ptr %59, align 1, !dbg !30, !tbaa !31
  %61 = trunc i32 %57 to i8, !dbg !32
  %62 = xor i8 %60, %61, !dbg !32
  %63 = zext i8 %62 to i64, !dbg !33
  %64 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %63, !dbg !33
  %65 = load i32, ptr %64, align 4, !dbg !33, !tbaa !17
  %66 = lshr i32 %57, 8, !dbg !34
  %67 = xor i32 %65, %66, !dbg !35
  %68 = or disjoint i64 %36, 3, !dbg !36
  %69 = getelementptr inbounds i8, ptr %0, i64 %68, !dbg !30
  %70 = load i8, ptr %69, align 1, !dbg !30, !tbaa !31
  %71 = trunc i32 %67 to i8, !dbg !32
  %72 = xor i8 %70, %71, !dbg !32
  %73 = zext i8 %72 to i64, !dbg !33
  %74 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %73, !dbg !33
  %75 = load i32, ptr %74, align 4, !dbg !33, !tbaa !17
  %76 = lshr i32 %67, 8, !dbg !34
  %77 = xor i32 %75, %76, !dbg !35
  %78 = add nuw i64 %36, 4, !dbg !36
  %79 = add i64 %38, 4, !dbg !29
  %80 = icmp eq i64 %79, %8, !dbg !29
  br i1 %80, label %9, label %35, !dbg !29, !llvm.loop !42
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z13crc32_bitwisePKhm(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #2 !dbg !44 {
  %3 = icmp eq i64 %1, 0, !dbg !45
  br i1 %3, label %6, label %8, !dbg !46

4:                                                ; preds = %8
  %5 = xor i32 %40, -1, !dbg !47
  br label %6, !dbg !47

6:                                                ; preds = %4, %2
  %7 = phi i32 [ 0, %2 ], [ %5, %4 ], !dbg !48
  ret i32 %7, !dbg !49

8:                                                ; preds = %2, %8
  %9 = phi i64 [ %41, %8 ], [ 0, %2 ]
  %10 = phi i32 [ %40, %8 ], [ -1, %2 ]
  %11 = getelementptr inbounds i8, ptr %0, i64 %9, !dbg !50
  %12 = load i8, ptr %11, align 1, !dbg !50, !tbaa !31
  %13 = zext i8 %12 to i32, !dbg !50
  %14 = xor i32 %10, %13, !dbg !51
  %15 = lshr i32 %14, 1, !dbg !52
  %16 = and i32 %14, 1, !dbg !53
  %17 = icmp eq i32 %16, 0, !dbg !54
  %18 = select i1 %17, i32 0, i32 -306674912, !dbg !54
  %19 = xor i32 %18, %15, !dbg !55
  %20 = lshr i32 %19, 1, !dbg !52
  %21 = and i32 %14, 2, !dbg !54
  %22 = icmp eq i32 %21, 0, !dbg !54
  %23 = select i1 %22, i32 0, i32 -306674912, !dbg !54
  %24 = xor i32 %23, %20, !dbg !55
  %25 = lshr i32 %24, 6, !dbg !52
  %26 = insertelement <4 x i32> poison, i32 %14, i64 0, !dbg !54
  %27 = shufflevector <4 x i32> %26, <4 x i32> poison, <4 x i32> zeroinitializer, !dbg !54
  %28 = and <4 x i32> %27, <i32 4, i32 8, i32 16, i32 32>, !dbg !54
  %29 = icmp eq <4 x i32> %28, zeroinitializer, !dbg !54
  %30 = select <4 x i1> %29, <4 x i32> zeroinitializer, <4 x i32> <i32 124634137, i32 249268274, i32 498536548, i32 997073096>, !dbg !54
  %31 = and i32 %19, 32, !dbg !54
  %32 = icmp eq i32 %31, 0, !dbg !54
  %33 = select i1 %32, i32 0, i32 1994146192, !dbg !54
  %34 = and i32 %24, 32, !dbg !54
  %35 = icmp eq i32 %34, 0, !dbg !54
  %36 = select i1 %35, i32 0, i32 -306674912, !dbg !54
  %37 = tail call i32 @llvm.vector.reduce.xor.v4i32(<4 x i32> %30), !dbg !55
  %38 = xor i32 %37, %33, !dbg !55
  %39 = xor i32 %36, %25, !dbg !55
  %40 = xor i32 %38, %39, !dbg !55
  %41 = add nuw i64 %9, 1, !dbg !56
  %42 = icmp eq i64 %41, %1, !dbg !45
  br i1 %42, label %4, label %8, !dbg !46, !llvm.loop !57
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z7fnv1a32PKhm(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #2 !dbg !59 {
  %3 = icmp eq i64 %1, 0, !dbg !60
  br i1 %3, label %26, label %4, !dbg !61

4:                                                ; preds = %2
  %5 = and i64 %1, 7, !dbg !61
  %6 = icmp ult i64 %1, 8, !dbg !61
  br i1 %6, label %9, label %7, !dbg !61

7:                                                ; preds = %4
  %8 = and i64 %1, -8, !dbg !61
  br label %28, !dbg !61

9:                                                ; preds = %28, %4
  %10 = phi i32 [ undef, %4 ], [ %78, %28 ]
  %11 = phi i64 [ 0, %4 ], [ %79, %28 ]
  %12 = phi i32 [ -2128831035, %4 ], [ %78, %28 ]
  %13 = icmp eq i64 %5, 0, !dbg !61
  br i1 %13, label %26, label %14, !dbg !61

14:                                               ; preds = %9, %14
  %15 = phi i64 [ %23, %14 ], [ %11, %9 ]
  %16 = phi i32 [ %22, %14 ], [ %12, %9 ]
  %17 = phi i64 [ %24, %14 ], [ 0, %9 ]
  %18 = getelementptr inbounds i8, ptr %0, i64 %15, !dbg !62
  %19 = load i8, ptr %18, align 1, !dbg !62, !tbaa !31
  %20 = zext i8 %19 to i32, !dbg !62
  %21 = xor i32 %16, %20, !dbg !63
  %22 = mul i32 %21, 16777619, !dbg !64
  %23 = add nuw i64 %15, 1, !dbg !65
  %24 = add i64 %17, 1, !dbg !61
  %25 = icmp eq i64 %24, %5, !dbg !61
  br i1 %25, label %26, label %14, !dbg !61, !llvm.loop !66

26:                                               ; preds = %9, %14, %2
  %27 = phi i32 [ -2128831035, %2 ], [ %10, %9 ], [ %22, %14 ], !dbg !67
  ret i32 %27, !dbg !68

28:                                               ; preds = %28, %7
  %29 = phi i64 [ 0, %7 ], [ %79, %28 ]
  %30 = phi i32 [ -2128831035, %7 ], [ %78, %28 ]
  %31 = phi i64 [ 0, %7 ], [ %80, %28 ]
  %32 = getelementptr inbounds i8, ptr %0, i64 %29, !dbg !62
  %33 = load i8, ptr %32, align 1, !dbg !62, !tbaa !31
  %34 = zext i8 %33 to i32, !dbg !62
  %35 = xor i32 %30, %34, !dbg !63
  %36 = mul i32 %35, 16777619, !dbg !64
  %37 = or disjoint i64 %29, 1, !dbg !65
  %38 = getelementptr inbounds i8, ptr %0, i64 %37, !dbg !62
  %39 = load i8, ptr %38, align 1, !dbg !62, !tbaa !31
  %40 = zext i8 %39 to i32, !dbg !62
  %41 = xor i32 %36, %40, !dbg !63
  %42 = mul i32 %41, 16777619, !dbg !64
  %43 = or disjoint i64 %29, 2, !dbg !65
  %44 = getelementptr inbounds i8, ptr %0, i64 %43, !dbg !62
  %45 = load i8, ptr %44, align 1, !dbg !62, !tbaa !31
  %46 = zext i8 %45 to i32, !dbg !62
  %47 = xor i32 %42, %46, !dbg !63
  %48 = mul i32 %47, 16777619, !dbg !64
  %49 = or disjoint i64 %29, 3, !dbg !65
  %50 = getelementptr inbounds i8, ptr %0, i64 %49, !dbg !62
  %51 = load i8, ptr %50, align 1, !dbg !62, !tbaa !31
  %52 = zext i8 %51 to i32, !dbg !62
  %53 = xor i32 %48, %52, !dbg !63
  %54 = mul i32 %53, 16777619, !dbg !64
  %55 = or disjoint i64 %29, 4, !dbg !65
  %56 = getelementptr inbounds i8, ptr %0, i64 %55, !dbg !62
  %57 = load i8, ptr %56, align 1, !dbg !62, !tbaa !31
  %58 = zext i8 %57 to i32, !dbg !62
  %59 = xor i32 %54, %58, !dbg !63
  %60 = mul i32 %59, 16777619, !dbg !64
  %61 = or disjoint i64 %29, 5, !dbg !65
  %62 = getelementptr inbounds i8, ptr %0, i64 %61, !dbg !62
  %63 = load i8, ptr %62, align 1, !dbg !62, !tbaa !31
  %64 = zext i8 %63 to i32, !dbg !62
  %65 = xor i32 %60, %64, !dbg !63
  %66 = mul i32 %65, 16777619, !dbg !64
  %67 = or disjoint i64 %29, 6, !dbg !65
  %68 = getelementptr inbounds i8, ptr %0, i64 %67, !dbg !62
  %69 = load i8, ptr %68, align 1, !dbg !62, !tbaa !31
  %70 = zext i8 %69 to i32, !dbg !62
  %71 = xor i32 %66, %70, !dbg !63
  %72 = mul i32 %71, 16777619, !dbg !64
  %73 = or disjoint i64 %29, 7, !dbg !65
  %74 = getelementptr inbounds i8, ptr %0, i64 %73, !dbg !62
  %75 = load i8, ptr %74, align 1, !dbg !62, !tbaa !31
  %76 = zext i8 %75 to i32, !dbg !62
  %77 = xor i32 %72, %76, !dbg !63
  %78 = mul i32 %77, 16777619, !dbg !64
  %79 = add nuw i64 %29, 8, !dbg !65
  %80 = add i64 %31, 8, !dbg !61
  %81 = icmp eq i64 %80, %8, !dbg !61
  br i1 %81, label %9, label %28, !dbg !61, !llvm.loop !69
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z7fnv1a64RKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE(ptr noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !71 {
  %2 = load i8, ptr %0, align 8, !dbg !72
  %3 = and i8 %2, 1, !dbg !72
  %4 = icmp eq i8 %3, 0, !dbg !80
  %5 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2, !dbg !81
  %6 = load ptr, ptr %5, align 8, !dbg !81
  %7 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, !dbg !81
  %8 = select i1 %4, ptr %7, ptr %6, !dbg !81
  %9 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !82
  %10 = load i64, ptr %9, align 8, !dbg !82
  %11 = lshr i8 %2, 1, !dbg !82
  %12 = zext nneg i8 %11 to i64, !dbg !82
  %13 = select i1 %4, i64 %12, i64 %10, !dbg !82
  %14 = icmp eq i64 %13, 0, !dbg !87
  br i1 %14, label %36, label %15, !dbg !93

15:                                               ; preds = %1
  %16 = and i64 %13, 7, !dbg !94
  %17 = icmp ult i64 %13, 8, !dbg !94
  br i1 %17, label %20, label %18, !dbg !94

18:                                               ; preds = %15
  %19 = and i64 %13, -8, !dbg !94
  br label %38, !dbg !94

20:                                               ; preds = %38, %15
  %21 = phi i64 [ undef, %15 ], [ %80, %38 ]
  %22 = phi i64 [ -3750763034362895579, %15 ], [ %80, %38 ]
  %23 = phi ptr [ %8, %15 ], [ %81, %38 ]
  %24 = icmp eq i64 %16, 0, !dbg !93
  br i1 %24, label %36, label %25, !dbg !93

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %32, %25 ], [ %22, %20 ]
  %27 = phi ptr [ %33, %25 ], [ %23, %20 ]
  %28 = phi i64 [ %34, %25 ], [ 0, %20 ]
  %29 = load i8, ptr %27, align 1, !dbg !93, !tbaa !31
  %30 = zext i8 %29 to i64, !dbg !95
  %31 = xor i64 %26, %30, !dbg !96
  %32 = mul i64 %31, 1099511628211, !dbg !97
  %33 = getelementptr inbounds i8, ptr %27, i64 1, !dbg !98
  %34 = add i64 %28, 1, !dbg !93
  %35 = icmp eq i64 %34, %16, !dbg !93
  br i1 %35, label %36, label %25, !dbg !93, !llvm.loop !101

36:                                               ; preds = %20, %25, %1
  %37 = phi i64 [ -3750763034362895579, %1 ], [ %21, %20 ], [ %32, %25 ], !dbg !102
  ret i64 %37, !dbg !103

38:                                               ; preds = %38, %18
  %39 = phi i64 [ -3750763034362895579, %18 ], [ %80, %38 ]
  %40 = phi ptr [ %8, %18 ], [ %81, %38 ]
  %41 = phi i64 [ 0, %18 ], [ %82, %38 ]
  %42 = load i8, ptr %40, align 1, !dbg !93, !tbaa !31
  %43 = zext i8 %42 to i64, !dbg !95
  %44 = xor i64 %39, %43, !dbg !96
  %45 = mul i64 %44, 1099511628211, !dbg !97
  %46 = getelementptr inbounds i8, ptr %40, i64 1, !dbg !98
  %47 = load i8, ptr %46, align 1, !dbg !93, !tbaa !31
  %48 = zext i8 %47 to i64, !dbg !95
  %49 = xor i64 %45, %48, !dbg !96
  %50 = mul i64 %49, 1099511628211, !dbg !97
  %51 = getelementptr inbounds i8, ptr %40, i64 2, !dbg !98
  %52 = load i8, ptr %51, align 1, !dbg !93, !tbaa !31
  %53 = zext i8 %52 to i64, !dbg !95
  %54 = xor i64 %50, %53, !dbg !96
  %55 = mul i64 %54, 1099511628211, !dbg !97
  %56 = getelementptr inbounds i8, ptr %40, i64 3, !dbg !98
  %57 = load i8, ptr %56, align 1, !dbg !93, !tbaa !31
  %58 = zext i8 %57 to i64, !dbg !95
  %59 = xor i64 %55, %58, !dbg !96
  %60 = mul i64 %59, 1099511628211, !dbg !97
  %61 = getelementptr inbounds i8, ptr %40, i64 4, !dbg !98
  %62 = load i8, ptr %61, align 1, !dbg !93, !tbaa !31
  %63 = zext i8 %62 to i64, !dbg !95
  %64 = xor i64 %60, %63, !dbg !96
  %65 = mul i64 %64, 1099511628211, !dbg !97
  %66 = getelementptr inbounds i8, ptr %40, i64 5, !dbg !98
  %67 = load i8, ptr %66, align 1, !dbg !93, !tbaa !31
  %68 = zext i8 %67 to i64, !dbg !95
  %69 = xor i64 %65, %68, !dbg !96
  %70 = mul i64 %69, 1099511628211, !dbg !97
  %71 = getelementptr inbounds i8, ptr %40, i64 6, !dbg !98
  %72 = load i8, ptr %71, align 1, !dbg !93, !tbaa !31
  %73 = zext i8 %72 to i64, !dbg !95
  %74 = xor i64 %70, %73, !dbg !96
  %75 = mul i64 %74, 1099511628211, !dbg !97
  %76 = getelementptr inbounds i8, ptr %40, i64 7, !dbg !98
  %77 = load i8, ptr %76, align 1, !dbg !93, !tbaa !31
  %78 = zext i8 %77 to i64, !dbg !95
  %79 = xor i64 %75, %78, !dbg !96
  %80 = mul i64 %79, 1099511628211, !dbg !97
  %81 = getelementptr inbounds i8, ptr %40, i64 8, !dbg !98
  %82 = add i64 %41, 8, !dbg !93
  %83 = icmp eq i64 %82, %19, !dbg !93
  br i1 %83, label %20, label %38, !dbg !93, !llvm.loop !104
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z7adler32PKhm(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #2 !dbg !106 {
  %3 = icmp eq i64 %1, 0, !dbg !107
  br i1 %3, label %36, label %4, !dbg !108

4:                                                ; preds = %2
  %5 = and i64 %1, 3, !dbg !108
  %6 = icmp ult i64 %1, 4, !dbg !108
  br i1 %6, label %9, label %7, !dbg !108

7:                                                ; preds = %4
  %8 = and i64 %1, -4, !dbg !108
  br label %38, !dbg !108

9:                                                ; preds = %38, %4
  %10 = phi i32 [ undef, %4 ], [ %71, %38 ]
  %11 = phi i32 [ undef, %4 ], [ %73, %38 ]
  %12 = phi i64 [ 0, %4 ], [ %74, %38 ]
  %13 = phi i32 [ 0, %4 ], [ %73, %38 ]
  %14 = phi i32 [ 1, %4 ], [ %71, %38 ]
  %15 = icmp eq i64 %5, 0, !dbg !108
  br i1 %15, label %31, label %16, !dbg !108

16:                                               ; preds = %9, %16
  %17 = phi i64 [ %28, %16 ], [ %12, %9 ]
  %18 = phi i32 [ %27, %16 ], [ %13, %9 ]
  %19 = phi i32 [ %25, %16 ], [ %14, %9 ]
  %20 = phi i64 [ %29, %16 ], [ 0, %9 ]
  %21 = getelementptr inbounds i8, ptr %0, i64 %17, !dbg !109
  %22 = load i8, ptr %21, align 1, !dbg !109, !tbaa !31
  %23 = zext i8 %22 to i32, !dbg !109
  %24 = add nuw nsw i32 %19, %23, !dbg !110
  %25 = urem i32 %24, 65521, !dbg !111
  %26 = add nuw nsw i32 %25, %18, !dbg !112
  %27 = urem i32 %26, 65521, !dbg !113
  %28 = add nuw i64 %17, 1, !dbg !114
  %29 = add i64 %20, 1, !dbg !108
  %30 = icmp eq i64 %29, %5, !dbg !108
  br i1 %30, label %31, label %16, !dbg !108, !llvm.loop !115

31:                                               ; preds = %16, %9
  %32 = phi i32 [ %10, %9 ], [ %25, %16 ], !dbg !111
  %33 = phi i32 [ %11, %9 ], [ %27, %16 ], !dbg !113
  %34 = shl nuw i32 %33, 16, !dbg !116
  %35 = or disjoint i32 %34, %32, !dbg !116
  br label %36, !dbg !116

36:                                               ; preds = %31, %2
  %37 = phi i32 [ 1, %2 ], [ %35, %31 ], !dbg !117
  ret i32 %37, !dbg !118

38:                                               ; preds = %38, %7
  %39 = phi i64 [ 0, %7 ], [ %74, %38 ]
  %40 = phi i32 [ 0, %7 ], [ %73, %38 ]
  %41 = phi i32 [ 1, %7 ], [ %71, %38 ]
  %42 = phi i64 [ 0, %7 ], [ %75, %38 ]
  %43 = getelementptr inbounds i8, ptr %0, i64 %39, !dbg !109
  %44 = load i8, ptr %43, align 1, !dbg !109, !tbaa !31
  %45 = zext i8 %44 to i32, !dbg !109
  %46 = add nuw nsw i32 %41, %45, !dbg !110
  %47 = urem i32 %46, 65521, !dbg !111
  %48 = add nuw nsw i32 %47, %40, !dbg !112
  %49 = urem i32 %48, 65521, !dbg !113
  %50 = or disjoint i64 %39, 1, !dbg !114
  %51 = getelementptr inbounds i8, ptr %0, i64 %50, !dbg !109
  %52 = load i8, ptr %51, align 1, !dbg !109, !tbaa !31
  %53 = zext i8 %52 to i32, !dbg !109
  %54 = add nuw nsw i32 %47, %53, !dbg !110
  %55 = urem i32 %54, 65521, !dbg !111
  %56 = add nuw nsw i32 %55, %49, !dbg !112
  %57 = urem i32 %56, 65521, !dbg !113
  %58 = or disjoint i64 %39, 2, !dbg !114
  %59 = getelementptr inbounds i8, ptr %0, i64 %58, !dbg !109
  %60 = load i8, ptr %59, align 1, !dbg !109, !tbaa !31
  %61 = zext i8 %60 to i32, !dbg !109
  %62 = add nuw nsw i32 %55, %61, !dbg !110
  %63 = urem i32 %62, 65521, !dbg !111
  %64 = add nuw nsw i32 %63, %57, !dbg !112
  %65 = urem i32 %64, 65521, !dbg !113
  %66 = or disjoint i64 %39, 3, !dbg !114
  %67 = getelementptr inbounds i8, ptr %0, i64 %66, !dbg !109
  %68 = load i8, ptr %67, align 1, !dbg !109, !tbaa !31
  %69 = zext i8 %68 to i32, !dbg !109
  %70 = add nuw nsw i32 %63, %69, !dbg !110
  %71 = urem i32 %70, 65521, !dbg !111
  %72 = add nuw nsw i32 %71, %65, !dbg !112
  %73 = urem i32 %72, 65521, !dbg !113
  %74 = add nuw i64 %39, 4, !dbg !114
  %75 = add i64 %42, 4, !dbg !108
  %76 = icmp eq i64 %75, %8, !dbg !108
  br i1 %76, label %9, label %38, !dbg !108, !llvm.loop !119
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @_Z11fill_bufferPhm(ptr nocapture noundef writeonly %0, i64 noundef %1) local_unnamed_addr #3 !dbg !121 {
  %3 = icmp eq i64 %1, 0, !dbg !122
  br i1 %3, label %23, label %4, !dbg !123

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 4, !dbg !123
  br i1 %5, label %21, label %6, !dbg !123

6:                                                ; preds = %4
  %7 = and i64 %1, -4, !dbg !123
  br label %8, !dbg !123

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %16, %8 ], !dbg !124
  %10 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %6 ], [ %17, %8 ]
  %11 = mul <4 x i64> %10, <i64 31, i64 31, i64 31, i64 31>, !dbg !125
  %12 = lshr <4 x i64> %10, <i64 3, i64 3, i64 3, i64 3>, !dbg !126
  %13 = add <4 x i64> %11, %12, !dbg !127
  %14 = trunc <4 x i64> %13 to <4 x i8>, !dbg !128
  %15 = getelementptr inbounds i8, ptr %0, i64 %9, !dbg !129
  store <4 x i8> %14, ptr %15, align 1, !dbg !130, !tbaa !31
  %16 = add nuw i64 %9, 4, !dbg !124
  %17 = add <4 x i64> %10, <i64 4, i64 4, i64 4, i64 4>
  %18 = icmp eq i64 %16, %7, !dbg !124
  br i1 %18, label %19, label %8, !dbg !124, !llvm.loop !131

19:                                               ; preds = %8
  %20 = icmp eq i64 %7, %1, !dbg !123
  br i1 %20, label %23, label %21, !dbg !123

21:                                               ; preds = %4, %19
  %22 = phi i64 [ 0, %4 ], [ %7, %19 ]
  br label %24, !dbg !123

23:                                               ; preds = %24, %19, %2
  ret void, !dbg !133

24:                                               ; preds = %21, %24
  %25 = phi i64 [ %31, %24 ], [ %22, %21 ]
  %26 = mul i64 %25, 31, !dbg !125
  %27 = lshr i64 %25, 3, !dbg !126
  %28 = add i64 %26, %27, !dbg !127
  %29 = trunc i64 %28 to i8, !dbg !128
  %30 = getelementptr inbounds i8, ptr %0, i64 %25, !dbg !129
  store i8 %29, ptr %30, align 1, !dbg !130, !tbaa !31
  %31 = add nuw i64 %25, 1, !dbg !124
  %32 = icmp eq i64 %31, %1, !dbg !122
  br i1 %32, label %23, label %24, !dbg !123, !llvm.loop !134
}

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #4 personality ptr @__gxx_personality_v0 !dbg !135 {
  br label %1, !dbg !136

1:                                                ; preds = %1, %0
  %2 = phi i64 [ 0, %0 ], [ %45, %1 ], !dbg !138
  %3 = phi <8 x i32> [ <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>, %0 ], [ %46, %1 ], !dbg !139
  %4 = and <8 x i32> %3, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %5 = icmp eq <8 x i32> %4, zeroinitializer, !dbg !140
  %6 = lshr <8 x i32> %3, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %7 = xor <8 x i32> %6, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %8 = select <8 x i1> %5, <8 x i32> %6, <8 x i32> %7, !dbg !140
  %9 = and <8 x i32> %8, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %10 = icmp eq <8 x i32> %9, zeroinitializer, !dbg !140
  %11 = lshr <8 x i32> %8, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %12 = xor <8 x i32> %11, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %13 = select <8 x i1> %10, <8 x i32> %11, <8 x i32> %12, !dbg !140
  %14 = and <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %15 = icmp eq <8 x i32> %14, zeroinitializer, !dbg !140
  %16 = lshr <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %17 = xor <8 x i32> %16, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %18 = select <8 x i1> %15, <8 x i32> %16, <8 x i32> %17, !dbg !140
  %19 = and <8 x i32> %18, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %20 = icmp eq <8 x i32> %19, zeroinitializer, !dbg !140
  %21 = lshr <8 x i32> %18, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %22 = xor <8 x i32> %21, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %23 = select <8 x i1> %20, <8 x i32> %21, <8 x i32> %22, !dbg !140
  %24 = and <8 x i32> %23, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %25 = icmp eq <8 x i32> %24, zeroinitializer, !dbg !140
  %26 = lshr <8 x i32> %23, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %27 = xor <8 x i32> %26, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %28 = select <8 x i1> %25, <8 x i32> %26, <8 x i32> %27, !dbg !140
  %29 = and <8 x i32> %28, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %30 = icmp eq <8 x i32> %29, zeroinitializer, !dbg !140
  %31 = lshr <8 x i32> %28, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %32 = xor <8 x i32> %31, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %33 = select <8 x i1> %30, <8 x i32> %31, <8 x i32> %32, !dbg !140
  %34 = and <8 x i32> %33, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %35 = icmp eq <8 x i32> %34, zeroinitializer, !dbg !140
  %36 = lshr <8 x i32> %33, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %37 = xor <8 x i32> %36, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %38 = select <8 x i1> %35, <8 x i32> %36, <8 x i32> %37, !dbg !140
  %39 = and <8 x i32> %38, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !139
  %40 = icmp eq <8 x i32> %39, zeroinitializer, !dbg !140
  %41 = lshr <8 x i32> %38, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !140
  %42 = xor <8 x i32> %41, <i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912, i32 -306674912>, !dbg !140
  %43 = select <8 x i1> %40, <8 x i32> %41, <8 x i32> %42, !dbg !140
  %44 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %2, !dbg !141
  store <8 x i32> %43, ptr %44, align 16, !dbg !142, !tbaa !17
  %45 = add nuw i64 %2, 8, !dbg !138
  %46 = add <8 x i32> %3, <i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8>, !dbg !139
  %47 = icmp eq i64 %45, 256, !dbg !138
  br i1 %47, label %48, label %1, !dbg !138, !llvm.loop !143

48:                                               ; preds = %1, %82
  %49 = phi i64 [ %92, %82 ], [ 0, %1 ]
  %50 = phi i32 [ %91, %82 ], [ -1, %1 ]
  %51 = getelementptr inbounds i8, ptr @.str, i64 %49, !dbg !145
  %52 = load i8, ptr %51, align 1, !dbg !145, !tbaa !31
  %53 = trunc i32 %50 to i8, !dbg !147
  %54 = xor i8 %52, %53, !dbg !147
  %55 = zext i8 %54 to i64, !dbg !148
  %56 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %55, !dbg !148
  %57 = load i32, ptr %56, align 4, !dbg !148, !tbaa !17
  %58 = lshr i32 %50, 8, !dbg !149
  %59 = xor i32 %57, %58, !dbg !150
  %60 = or disjoint i64 %49, 1, !dbg !151
  %61 = getelementptr inbounds i8, ptr @.str, i64 %60, !dbg !145
  %62 = load i8, ptr %61, align 1, !dbg !145, !tbaa !31
  %63 = trunc i32 %59 to i8, !dbg !147
  %64 = xor i8 %62, %63, !dbg !147
  %65 = zext i8 %64 to i64, !dbg !148
  %66 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %65, !dbg !148
  %67 = load i32, ptr %66, align 4, !dbg !148, !tbaa !17
  %68 = lshr i32 %59, 8, !dbg !149
  %69 = xor i32 %67, %68, !dbg !150
  %70 = or disjoint i64 %49, 2, !dbg !151
  %71 = getelementptr inbounds i8, ptr @.str, i64 %70, !dbg !145
  %72 = load i8, ptr %71, align 1, !dbg !145, !tbaa !31
  %73 = trunc i32 %69 to i8, !dbg !147
  %74 = xor i8 %72, %73, !dbg !147
  %75 = zext i8 %74 to i64, !dbg !148
  %76 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %75, !dbg !148
  %77 = load i32, ptr %76, align 4, !dbg !148, !tbaa !17
  %78 = lshr i32 %69, 8, !dbg !149
  %79 = xor i32 %77, %78, !dbg !150
  %80 = or disjoint i64 %49, 3, !dbg !151
  %81 = icmp eq i64 %80, 43, !dbg !152
  br i1 %81, label %93, label %82, !dbg !153, !llvm.loop !154

82:                                               ; preds = %48
  %83 = getelementptr inbounds i8, ptr @.str, i64 %80, !dbg !145
  %84 = load i8, ptr %83, align 1, !dbg !145, !tbaa !31
  %85 = trunc i32 %79 to i8, !dbg !147
  %86 = xor i8 %84, %85, !dbg !147
  %87 = zext i8 %86 to i64, !dbg !148
  %88 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %87, !dbg !148
  %89 = load i32, ptr %88, align 4, !dbg !148, !tbaa !17
  %90 = lshr i32 %79, 8, !dbg !149
  %91 = xor i32 %89, %90, !dbg !150
  %92 = add nuw nsw i64 %49, 4, !dbg !151
  br label %48

93:                                               ; preds = %48
  %94 = xor i32 %79, -1, !dbg !156
  %95 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, i32 noundef %94, i32 noundef 1095738169), !dbg !157
  %96 = tail call noalias noundef nonnull dereferenceable(48) ptr @_Znwm(i64 noundef 48) #11, !dbg !158
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(43) %96, ptr noundef nonnull align 1 dereferenceable(43) @.str, i64 43, i1 false), !dbg !174
  %97 = getelementptr inbounds i8, ptr %96, i64 43, !dbg !198
  store i8 0, ptr %97, align 1, !dbg !199, !tbaa !31
  %98 = load i8, ptr %96, align 1, !dbg !202, !tbaa !31
  %99 = zext i8 %98 to i64, !dbg !204
  %100 = xor i64 %99, -3750763034362895579, !dbg !205
  %101 = mul i64 %100, 1099511628211, !dbg !206
  %102 = getelementptr inbounds i8, ptr %96, i64 1, !dbg !202
  %103 = load i8, ptr %102, align 1, !dbg !202, !tbaa !31
  %104 = zext i8 %103 to i64, !dbg !204
  %105 = xor i64 %101, %104, !dbg !205
  %106 = mul i64 %105, 1099511628211, !dbg !206
  %107 = getelementptr inbounds i8, ptr %96, i64 2, !dbg !202
  %108 = load i8, ptr %107, align 1, !dbg !202, !tbaa !31
  %109 = zext i8 %108 to i64, !dbg !204
  %110 = xor i64 %106, %109, !dbg !205
  %111 = mul i64 %110, 1099511628211, !dbg !206
  %112 = getelementptr inbounds i8, ptr %96, i64 3, !dbg !202
  %113 = load i8, ptr %112, align 1, !dbg !202, !tbaa !31
  %114 = zext i8 %113 to i64, !dbg !204
  %115 = xor i64 %111, %114, !dbg !205
  %116 = mul i64 %115, 1099511628211, !dbg !206
  %117 = getelementptr inbounds i8, ptr %96, i64 4, !dbg !202
  %118 = load i8, ptr %117, align 1, !dbg !202, !tbaa !31
  %119 = zext i8 %118 to i64, !dbg !204
  %120 = xor i64 %116, %119, !dbg !205
  %121 = mul i64 %120, 1099511628211, !dbg !206
  %122 = getelementptr inbounds i8, ptr %96, i64 5, !dbg !202
  %123 = load i8, ptr %122, align 1, !dbg !202, !tbaa !31
  %124 = zext i8 %123 to i64, !dbg !204
  %125 = xor i64 %121, %124, !dbg !205
  %126 = mul i64 %125, 1099511628211, !dbg !206
  %127 = getelementptr inbounds i8, ptr %96, i64 6, !dbg !202
  %128 = load i8, ptr %127, align 1, !dbg !202, !tbaa !31
  %129 = zext i8 %128 to i64, !dbg !204
  %130 = xor i64 %126, %129, !dbg !205
  %131 = mul i64 %130, 1099511628211, !dbg !206
  %132 = getelementptr inbounds i8, ptr %96, i64 7, !dbg !202
  %133 = load i8, ptr %132, align 1, !dbg !202, !tbaa !31
  %134 = zext i8 %133 to i64, !dbg !204
  %135 = xor i64 %131, %134, !dbg !205
  %136 = mul i64 %135, 1099511628211, !dbg !206
  %137 = getelementptr inbounds i8, ptr %96, i64 8, !dbg !202
  %138 = load i8, ptr %137, align 1, !dbg !202, !tbaa !31
  %139 = zext i8 %138 to i64, !dbg !204
  %140 = xor i64 %136, %139, !dbg !205
  %141 = mul i64 %140, 1099511628211, !dbg !206
  %142 = getelementptr inbounds i8, ptr %96, i64 9, !dbg !202
  %143 = load i8, ptr %142, align 1, !dbg !202, !tbaa !31
  %144 = zext i8 %143 to i64, !dbg !204
  %145 = xor i64 %141, %144, !dbg !205
  %146 = mul i64 %145, 1099511628211, !dbg !206
  %147 = getelementptr inbounds i8, ptr %96, i64 10, !dbg !202
  %148 = load i8, ptr %147, align 1, !dbg !202, !tbaa !31
  %149 = zext i8 %148 to i64, !dbg !204
  %150 = xor i64 %146, %149, !dbg !205
  %151 = mul i64 %150, 1099511628211, !dbg !206
  %152 = getelementptr inbounds i8, ptr %96, i64 11, !dbg !202
  %153 = load i8, ptr %152, align 1, !dbg !202, !tbaa !31
  %154 = zext i8 %153 to i64, !dbg !204
  %155 = xor i64 %151, %154, !dbg !205
  %156 = mul i64 %155, 1099511628211, !dbg !206
  %157 = getelementptr inbounds i8, ptr %96, i64 12, !dbg !202
  %158 = load i8, ptr %157, align 1, !dbg !202, !tbaa !31
  %159 = zext i8 %158 to i64, !dbg !204
  %160 = xor i64 %156, %159, !dbg !205
  %161 = mul i64 %160, 1099511628211, !dbg !206
  %162 = getelementptr inbounds i8, ptr %96, i64 13, !dbg !202
  %163 = load i8, ptr %162, align 1, !dbg !202, !tbaa !31
  %164 = zext i8 %163 to i64, !dbg !204
  %165 = xor i64 %161, %164, !dbg !205
  %166 = mul i64 %165, 1099511628211, !dbg !206
  %167 = getelementptr inbounds i8, ptr %96, i64 14, !dbg !202
  %168 = load i8, ptr %167, align 1, !dbg !202, !tbaa !31
  %169 = zext i8 %168 to i64, !dbg !204
  %170 = xor i64 %166, %169, !dbg !205
  %171 = mul i64 %170, 1099511628211, !dbg !206
  %172 = getelementptr inbounds i8, ptr %96, i64 15, !dbg !202
  %173 = load i8, ptr %172, align 1, !dbg !202, !tbaa !31
  %174 = zext i8 %173 to i64, !dbg !204
  %175 = xor i64 %171, %174, !dbg !205
  %176 = mul i64 %175, 1099511628211, !dbg !206
  %177 = getelementptr inbounds i8, ptr %96, i64 16, !dbg !202
  %178 = load i8, ptr %177, align 1, !dbg !202, !tbaa !31
  %179 = zext i8 %178 to i64, !dbg !204
  %180 = xor i64 %176, %179, !dbg !205
  %181 = mul i64 %180, 1099511628211, !dbg !206
  %182 = getelementptr inbounds i8, ptr %96, i64 17, !dbg !202
  %183 = load i8, ptr %182, align 1, !dbg !202, !tbaa !31
  %184 = zext i8 %183 to i64, !dbg !204
  %185 = xor i64 %181, %184, !dbg !205
  %186 = mul i64 %185, 1099511628211, !dbg !206
  %187 = getelementptr inbounds i8, ptr %96, i64 18, !dbg !202
  %188 = load i8, ptr %187, align 1, !dbg !202, !tbaa !31
  %189 = zext i8 %188 to i64, !dbg !204
  %190 = xor i64 %186, %189, !dbg !205
  %191 = mul i64 %190, 1099511628211, !dbg !206
  %192 = getelementptr inbounds i8, ptr %96, i64 19, !dbg !202
  %193 = load i8, ptr %192, align 1, !dbg !202, !tbaa !31
  %194 = zext i8 %193 to i64, !dbg !204
  %195 = xor i64 %191, %194, !dbg !205
  %196 = mul i64 %195, 1099511628211, !dbg !206
  %197 = getelementptr inbounds i8, ptr %96, i64 20, !dbg !202
  %198 = load i8, ptr %197, align 1, !dbg !202, !tbaa !31
  %199 = zext i8 %198 to i64, !dbg !204
  %200 = xor i64 %196, %199, !dbg !205
  %201 = mul i64 %200, 1099511628211, !dbg !206
  %202 = getelementptr inbounds i8, ptr %96, i64 21, !dbg !202
  %203 = load i8, ptr %202, align 1, !dbg !202, !tbaa !31
  %204 = zext i8 %203 to i64, !dbg !204
  %205 = xor i64 %201, %204, !dbg !205
  %206 = mul i64 %205, 1099511628211, !dbg !206
  %207 = getelementptr inbounds i8, ptr %96, i64 22, !dbg !202
  %208 = load i8, ptr %207, align 1, !dbg !202, !tbaa !31
  %209 = zext i8 %208 to i64, !dbg !204
  %210 = xor i64 %206, %209, !dbg !205
  %211 = mul i64 %210, 1099511628211, !dbg !206
  %212 = getelementptr inbounds i8, ptr %96, i64 23, !dbg !202
  %213 = load i8, ptr %212, align 1, !dbg !202, !tbaa !31
  %214 = zext i8 %213 to i64, !dbg !204
  %215 = xor i64 %211, %214, !dbg !205
  %216 = mul i64 %215, 1099511628211, !dbg !206
  %217 = getelementptr inbounds i8, ptr %96, i64 24, !dbg !202
  %218 = load i8, ptr %217, align 1, !dbg !202, !tbaa !31
  %219 = zext i8 %218 to i64, !dbg !204
  %220 = xor i64 %216, %219, !dbg !205
  %221 = mul i64 %220, 1099511628211, !dbg !206
  %222 = getelementptr inbounds i8, ptr %96, i64 25, !dbg !202
  %223 = load i8, ptr %222, align 1, !dbg !202, !tbaa !31
  %224 = zext i8 %223 to i64, !dbg !204
  %225 = xor i64 %221, %224, !dbg !205
  %226 = mul i64 %225, 1099511628211, !dbg !206
  %227 = getelementptr inbounds i8, ptr %96, i64 26, !dbg !202
  %228 = load i8, ptr %227, align 1, !dbg !202, !tbaa !31
  %229 = zext i8 %228 to i64, !dbg !204
  %230 = xor i64 %226, %229, !dbg !205
  %231 = mul i64 %230, 1099511628211, !dbg !206
  %232 = getelementptr inbounds i8, ptr %96, i64 27, !dbg !202
  %233 = load i8, ptr %232, align 1, !dbg !202, !tbaa !31
  %234 = zext i8 %233 to i64, !dbg !204
  %235 = xor i64 %231, %234, !dbg !205
  %236 = mul i64 %235, 1099511628211, !dbg !206
  %237 = getelementptr inbounds i8, ptr %96, i64 28, !dbg !202
  %238 = load i8, ptr %237, align 1, !dbg !202, !tbaa !31
  %239 = zext i8 %238 to i64, !dbg !204
  %240 = xor i64 %236, %239, !dbg !205
  %241 = mul i64 %240, 1099511628211, !dbg !206
  %242 = getelementptr inbounds i8, ptr %96, i64 29, !dbg !202
  %243 = load i8, ptr %242, align 1, !dbg !202, !tbaa !31
  %244 = zext i8 %243 to i64, !dbg !204
  %245 = xor i64 %241, %244, !dbg !205
  %246 = mul i64 %245, 1099511628211, !dbg !206
  %247 = getelementptr inbounds i8, ptr %96, i64 30, !dbg !202
  %248 = load i8, ptr %247, align 1, !dbg !202, !tbaa !31
  %249 = zext i8 %248 to i64, !dbg !204
  %250 = xor i64 %246, %249, !dbg !205
  %251 = mul i64 %250, 1099511628211, !dbg !206
  %252 = getelementptr inbounds i8, ptr %96, i64 31, !dbg !202
  %253 = load i8, ptr %252, align 1, !dbg !202, !tbaa !31
  %254 = zext i8 %253 to i64, !dbg !204
  %255 = xor i64 %251, %254, !dbg !205
  %256 = mul i64 %255, 1099511628211, !dbg !206
  %257 = getelementptr inbounds i8, ptr %96, i64 32, !dbg !202
  %258 = load i8, ptr %257, align 1, !dbg !202, !tbaa !31
  %259 = zext i8 %258 to i64, !dbg !204
  %260 = xor i64 %256, %259, !dbg !205
  %261 = mul i64 %260, 1099511628211, !dbg !206
  %262 = getelementptr inbounds i8, ptr %96, i64 33, !dbg !202
  %263 = load i8, ptr %262, align 1, !dbg !202, !tbaa !31
  %264 = zext i8 %263 to i64, !dbg !204
  %265 = xor i64 %261, %264, !dbg !205
  %266 = mul i64 %265, 1099511628211, !dbg !206
  %267 = getelementptr inbounds i8, ptr %96, i64 34, !dbg !202
  %268 = load i8, ptr %267, align 1, !dbg !202, !tbaa !31
  %269 = zext i8 %268 to i64, !dbg !204
  %270 = xor i64 %266, %269, !dbg !205
  %271 = mul i64 %270, 1099511628211, !dbg !206
  %272 = getelementptr inbounds i8, ptr %96, i64 35, !dbg !202
  %273 = load i8, ptr %272, align 1, !dbg !202, !tbaa !31
  %274 = zext i8 %273 to i64, !dbg !204
  %275 = xor i64 %271, %274, !dbg !205
  %276 = mul i64 %275, 1099511628211, !dbg !206
  %277 = getelementptr inbounds i8, ptr %96, i64 36, !dbg !202
  %278 = load i8, ptr %277, align 1, !dbg !202, !tbaa !31
  %279 = zext i8 %278 to i64, !dbg !204
  %280 = xor i64 %276, %279, !dbg !205
  %281 = mul i64 %280, 1099511628211, !dbg !206
  %282 = getelementptr inbounds i8, ptr %96, i64 37, !dbg !202
  %283 = load i8, ptr %282, align 1, !dbg !202, !tbaa !31
  %284 = zext i8 %283 to i64, !dbg !204
  %285 = xor i64 %281, %284, !dbg !205
  %286 = mul i64 %285, 1099511628211, !dbg !206
  %287 = getelementptr inbounds i8, ptr %96, i64 38, !dbg !202
  %288 = load i8, ptr %287, align 1, !dbg !202, !tbaa !31
  %289 = zext i8 %288 to i64, !dbg !204
  %290 = xor i64 %286, %289, !dbg !205
  %291 = mul i64 %290, 1099511628211, !dbg !206
  %292 = getelementptr inbounds i8, ptr %96, i64 39, !dbg !202
  %293 = load i8, ptr %292, align 1, !dbg !202, !tbaa !31
  %294 = zext i8 %293 to i64, !dbg !204
  %295 = xor i64 %291, %294, !dbg !205
  %296 = mul i64 %295, 1099511628211, !dbg !206
  %297 = getelementptr inbounds i8, ptr %96, i64 40, !dbg !202
  %298 = load i8, ptr %297, align 1, !dbg !202, !tbaa !31
  %299 = zext i8 %298 to i64, !dbg !204
  %300 = xor i64 %296, %299, !dbg !205
  %301 = mul i64 %300, 1099511628211, !dbg !206
  %302 = getelementptr inbounds i8, ptr %96, i64 41, !dbg !202
  %303 = load i8, ptr %302, align 1, !dbg !202, !tbaa !31
  %304 = zext i8 %303 to i64, !dbg !204
  %305 = xor i64 %301, %304, !dbg !205
  %306 = mul i64 %305, 1099511628211, !dbg !206
  %307 = getelementptr inbounds i8, ptr %96, i64 42, !dbg !202
  %308 = load i8, ptr %307, align 1, !dbg !202, !tbaa !31
  %309 = zext i8 %308 to i64, !dbg !204
  %310 = xor i64 %306, %309, !dbg !205
  %311 = mul i64 %310, 1099511628211, !dbg !206
  %312 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, i32 noundef 76545936, i64 noundef %311, i32 noundef 1541148634), !dbg !207
  tail call void @_ZdlPv(ptr noundef nonnull %96) #12, !dbg !208
  %313 = tail call noalias noundef nonnull dereferenceable(65536) ptr @_Znwm(i64 noundef 65536) #11, !dbg !222
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(65536) %313, i8 0, i64 65536, i1 false), !dbg !234, !tbaa !31
  br label %314, !dbg !241

314:                                              ; preds = %314, %93
  %315 = phi i64 [ 0, %93 ], [ %343, %314 ], !dbg !243
  %316 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %93 ], [ %344, %314 ]
  %317 = mul nuw nsw <4 x i64> %316, <i64 31, i64 31, i64 31, i64 31>, !dbg !244
  %318 = lshr <4 x i64> %316, <i64 3, i64 3, i64 3, i64 3>, !dbg !245
  %319 = add nuw <4 x i64> %317, %318, !dbg !246
  %320 = trunc <4 x i64> %319 to <4 x i8>, !dbg !247
  %321 = getelementptr inbounds i8, ptr %313, i64 %315, !dbg !248
  store <4 x i8> %320, ptr %321, align 1, !dbg !249, !tbaa !31
  %322 = or disjoint i64 %315, 4, !dbg !243
  %323 = add <4 x i64> %316, <i64 4, i64 4, i64 4, i64 4>
  %324 = mul nuw nsw <4 x i64> %323, <i64 31, i64 31, i64 31, i64 31>, !dbg !244
  %325 = lshr <4 x i64> %323, <i64 3, i64 3, i64 3, i64 3>, !dbg !245
  %326 = add nuw <4 x i64> %324, %325, !dbg !246
  %327 = trunc <4 x i64> %326 to <4 x i8>, !dbg !247
  %328 = getelementptr inbounds i8, ptr %313, i64 %322, !dbg !248
  store <4 x i8> %327, ptr %328, align 1, !dbg !249, !tbaa !31
  %329 = or disjoint i64 %315, 8, !dbg !243
  %330 = add <4 x i64> %316, <i64 8, i64 8, i64 8, i64 8>
  %331 = mul nuw nsw <4 x i64> %330, <i64 31, i64 31, i64 31, i64 31>, !dbg !244
  %332 = lshr <4 x i64> %330, <i64 3, i64 3, i64 3, i64 3>, !dbg !245
  %333 = add nuw <4 x i64> %331, %332, !dbg !246
  %334 = trunc <4 x i64> %333 to <4 x i8>, !dbg !247
  %335 = getelementptr inbounds i8, ptr %313, i64 %329, !dbg !248
  store <4 x i8> %334, ptr %335, align 1, !dbg !249, !tbaa !31
  %336 = or disjoint i64 %315, 12, !dbg !243
  %337 = add <4 x i64> %316, <i64 12, i64 12, i64 12, i64 12>
  %338 = mul nuw nsw <4 x i64> %337, <i64 31, i64 31, i64 31, i64 31>, !dbg !244
  %339 = lshr <4 x i64> %337, <i64 3, i64 3, i64 3, i64 3>, !dbg !245
  %340 = add nuw <4 x i64> %338, %339, !dbg !246
  %341 = trunc <4 x i64> %340 to <4 x i8>, !dbg !247
  %342 = getelementptr inbounds i8, ptr %313, i64 %336, !dbg !248
  store <4 x i8> %341, ptr %342, align 1, !dbg !249, !tbaa !31
  %343 = add nuw nsw i64 %315, 16, !dbg !243
  %344 = add <4 x i64> %316, <i64 16, i64 16, i64 16, i64 16>
  %345 = icmp eq i64 %343, 65536, !dbg !243
  br i1 %345, label %346, label %314, !dbg !243, !llvm.loop !250

346:                                              ; preds = %314, %346
  %347 = phi i64 [ %388, %346 ], [ 0, %314 ]
  %348 = phi i32 [ %387, %346 ], [ -1, %314 ]
  %349 = getelementptr inbounds i8, ptr %313, i64 %347, !dbg !252
  %350 = load i8, ptr %349, align 1, !dbg !252, !tbaa !31
  %351 = trunc i32 %348 to i8, !dbg !254
  %352 = xor i8 %350, %351, !dbg !254
  %353 = zext i8 %352 to i64, !dbg !255
  %354 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %353, !dbg !255
  %355 = load i32, ptr %354, align 4, !dbg !255, !tbaa !17
  %356 = lshr i32 %348, 8, !dbg !256
  %357 = xor i32 %355, %356, !dbg !257
  %358 = or disjoint i64 %347, 1, !dbg !258
  %359 = getelementptr inbounds i8, ptr %313, i64 %358, !dbg !252
  %360 = load i8, ptr %359, align 1, !dbg !252, !tbaa !31
  %361 = trunc i32 %357 to i8, !dbg !254
  %362 = xor i8 %360, %361, !dbg !254
  %363 = zext i8 %362 to i64, !dbg !255
  %364 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %363, !dbg !255
  %365 = load i32, ptr %364, align 4, !dbg !255, !tbaa !17
  %366 = lshr i32 %357, 8, !dbg !256
  %367 = xor i32 %365, %366, !dbg !257
  %368 = or disjoint i64 %347, 2, !dbg !258
  %369 = getelementptr inbounds i8, ptr %313, i64 %368, !dbg !252
  %370 = load i8, ptr %369, align 1, !dbg !252, !tbaa !31
  %371 = trunc i32 %367 to i8, !dbg !254
  %372 = xor i8 %370, %371, !dbg !254
  %373 = zext i8 %372 to i64, !dbg !255
  %374 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %373, !dbg !255
  %375 = load i32, ptr %374, align 4, !dbg !255, !tbaa !17
  %376 = lshr i32 %367, 8, !dbg !256
  %377 = xor i32 %375, %376, !dbg !257
  %378 = or disjoint i64 %347, 3, !dbg !258
  %379 = getelementptr inbounds i8, ptr %313, i64 %378, !dbg !252
  %380 = load i8, ptr %379, align 1, !dbg !252, !tbaa !31
  %381 = trunc i32 %377 to i8, !dbg !254
  %382 = xor i8 %380, %381, !dbg !254
  %383 = zext i8 %382 to i64, !dbg !255
  %384 = getelementptr inbounds [256 x i32], ptr @_ZL9crc_table, i64 0, i64 %383, !dbg !255
  %385 = load i32, ptr %384, align 4, !dbg !255, !tbaa !17
  %386 = lshr i32 %377, 8, !dbg !256
  %387 = xor i32 %385, %386, !dbg !257
  %388 = add nuw nsw i64 %347, 4, !dbg !258
  %389 = icmp eq i64 %388, 65536, !dbg !259
  br i1 %389, label %390, label %346, !dbg !260, !llvm.loop !261

390:                                              ; preds = %346, %390
  %391 = phi i64 [ %440, %390 ], [ 0, %346 ]
  %392 = phi i32 [ %439, %390 ], [ -2128831035, %346 ]
  %393 = getelementptr inbounds i8, ptr %313, i64 %391, !dbg !263
  %394 = load i8, ptr %393, align 1, !dbg !263, !tbaa !31
  %395 = zext i8 %394 to i32, !dbg !263
  %396 = xor i32 %392, %395, !dbg !265
  %397 = mul i32 %396, 16777619, !dbg !266
  %398 = or disjoint i64 %391, 1, !dbg !267
  %399 = getelementptr inbounds i8, ptr %313, i64 %398, !dbg !263
  %400 = load i8, ptr %399, align 1, !dbg !263, !tbaa !31
  %401 = zext i8 %400 to i32, !dbg !263
  %402 = xor i32 %397, %401, !dbg !265
  %403 = mul i32 %402, 16777619, !dbg !266
  %404 = or disjoint i64 %391, 2, !dbg !267
  %405 = getelementptr inbounds i8, ptr %313, i64 %404, !dbg !263
  %406 = load i8, ptr %405, align 1, !dbg !263, !tbaa !31
  %407 = zext i8 %406 to i32, !dbg !263
  %408 = xor i32 %403, %407, !dbg !265
  %409 = mul i32 %408, 16777619, !dbg !266
  %410 = or disjoint i64 %391, 3, !dbg !267
  %411 = getelementptr inbounds i8, ptr %313, i64 %410, !dbg !263
  %412 = load i8, ptr %411, align 1, !dbg !263, !tbaa !31
  %413 = zext i8 %412 to i32, !dbg !263
  %414 = xor i32 %409, %413, !dbg !265
  %415 = mul i32 %414, 16777619, !dbg !266
  %416 = or disjoint i64 %391, 4, !dbg !267
  %417 = getelementptr inbounds i8, ptr %313, i64 %416, !dbg !263
  %418 = load i8, ptr %417, align 1, !dbg !263, !tbaa !31
  %419 = zext i8 %418 to i32, !dbg !263
  %420 = xor i32 %415, %419, !dbg !265
  %421 = mul i32 %420, 16777619, !dbg !266
  %422 = or disjoint i64 %391, 5, !dbg !267
  %423 = getelementptr inbounds i8, ptr %313, i64 %422, !dbg !263
  %424 = load i8, ptr %423, align 1, !dbg !263, !tbaa !31
  %425 = zext i8 %424 to i32, !dbg !263
  %426 = xor i32 %421, %425, !dbg !265
  %427 = mul i32 %426, 16777619, !dbg !266
  %428 = or disjoint i64 %391, 6, !dbg !267
  %429 = getelementptr inbounds i8, ptr %313, i64 %428, !dbg !263
  %430 = load i8, ptr %429, align 1, !dbg !263, !tbaa !31
  %431 = zext i8 %430 to i32, !dbg !263
  %432 = xor i32 %427, %431, !dbg !265
  %433 = mul i32 %432, 16777619, !dbg !266
  %434 = or disjoint i64 %391, 7, !dbg !267
  %435 = getelementptr inbounds i8, ptr %313, i64 %434, !dbg !263
  %436 = load i8, ptr %435, align 1, !dbg !263, !tbaa !31
  %437 = zext i8 %436 to i32, !dbg !263
  %438 = xor i32 %433, %437, !dbg !265
  %439 = mul i32 %438, 16777619, !dbg !266
  %440 = add nuw nsw i64 %391, 8, !dbg !267
  %441 = icmp eq i64 %440, 65536, !dbg !268
  br i1 %441, label %442, label %390, !dbg !269, !llvm.loop !270

442:                                              ; preds = %390
  %443 = xor i32 %387, -1, !dbg !272
  %444 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %443, i32 noundef %439), !dbg !273
  tail call void @_ZdlPv(ptr noundef nonnull %313) #12, !dbg !274
  ret i32 0, !dbg !286
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #5

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #6

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #7

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #8

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.xor.v4i32(<4 x i32>) #10

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress norecurse uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { builtin allocsize(0) }
attributes #12 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "p05_hashing.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "crc32_init", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 11, column: 5, scope: !8)
!12 = !DILocation(line: 11, column: 35, scope: !8)
!13 = !DILocation(line: 13, column: 44, scope: !8)
!14 = !DILocation(line: 13, column: 41, scope: !8)
!15 = !DILocation(line: 14, column: 9, scope: !8)
!16 = !DILocation(line: 14, column: 22, scope: !8)
!17 = !{!18, !18, i64 0}
!18 = !{!"int", !19, i64 0}
!19 = !{!"omnipotent char", !20, i64 0}
!20 = !{!"Simple C++ TBAA"}
!21 = distinct !{!21, !11, !22, !23, !24, !25}
!22 = !DILocation(line: 15, column: 5, scope: !8)
!23 = !{!"llvm.loop.mustprogress"}
!24 = !{!"llvm.loop.isvectorized", i32 1}
!25 = !{!"llvm.loop.unroll.runtime.disable"}
!26 = !DILocation(line: 16, column: 1, scope: !8)
!27 = distinct !DISubprogram(name: "crc32_table", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 20, column: 26, scope: !27)
!29 = !DILocation(line: 20, column: 5, scope: !27)
!30 = !DILocation(line: 20, column: 55, scope: !27)
!31 = !{!19, !19, i64 0}
!32 = !DILocation(line: 20, column: 64, scope: !27)
!33 = !DILocation(line: 20, column: 40, scope: !27)
!34 = !DILocation(line: 20, column: 77, scope: !27)
!35 = !DILocation(line: 20, column: 72, scope: !27)
!36 = !DILocation(line: 20, column: 31, scope: !27)
!37 = distinct !{!37, !38}
!38 = !{!"llvm.loop.unroll.disable"}
!39 = !DILocation(line: 21, column: 14, scope: !27)
!40 = !DILocation(line: 0, scope: !27)
!41 = !DILocation(line: 21, column: 5, scope: !27)
!42 = distinct !{!42, !29, !43, !23}
!43 = !DILocation(line: 20, column: 81, scope: !27)
!44 = distinct !DISubprogram(name: "crc32_bitwise", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = !DILocation(line: 26, column: 26, scope: !44)
!46 = !DILocation(line: 26, column: 5, scope: !44)
!47 = !DILocation(line: 30, column: 12, scope: !44)
!48 = !DILocation(line: 0, scope: !44)
!49 = !DILocation(line: 30, column: 5, scope: !44)
!50 = !DILocation(line: 27, column: 14, scope: !44)
!51 = !DILocation(line: 27, column: 11, scope: !44)
!52 = !DILocation(line: 28, column: 44, scope: !44)
!53 = !DILocation(line: 28, column: 76, scope: !44)
!54 = !DILocation(line: 28, column: 65, scope: !44)
!55 = !DILocation(line: 28, column: 50, scope: !44)
!56 = !DILocation(line: 26, column: 31, scope: !44)
!57 = distinct !{!57, !46, !58, !23}
!58 = !DILocation(line: 29, column: 5, scope: !44)
!59 = distinct !DISubprogram(name: "fnv1a32", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = !DILocation(line: 35, column: 26, scope: !59)
!61 = !DILocation(line: 35, column: 5, scope: !59)
!62 = !DILocation(line: 35, column: 43, scope: !59)
!63 = !DILocation(line: 35, column: 40, scope: !59)
!64 = !DILocation(line: 35, column: 54, scope: !59)
!65 = !DILocation(line: 35, column: 31, scope: !59)
!66 = distinct !{!66, !38}
!67 = !DILocation(line: 0, scope: !59)
!68 = !DILocation(line: 36, column: 5, scope: !59)
!69 = distinct !{!69, !61, !70, !23}
!70 = !DILocation(line: 35, column: 68, scope: !59)
!71 = distinct !DISubprogram(name: "fnv1a64", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = !DILocation(line: 1773, column: 29, scope: !73, inlinedAt: !75)
!73 = distinct !DISubprogram(name: "__is_long", scope: !74, file: !74, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!74 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!75 = distinct !DILocation(line: 1883, column: 12, scope: !76, inlinedAt: !77)
!76 = distinct !DISubprogram(name: "__get_pointer", scope: !74, file: !74, line: 1882, type: !9, scopeLine: 1882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = distinct !DILocation(line: 1147, column: 34, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "begin", scope: !74, file: !74, line: 1146, type: !9, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = distinct !DILocation(line: 41, column: 27, scope: !71)
!80 = !DILocation(line: 1773, column: 12, scope: !73, inlinedAt: !75)
!81 = !DILocation(line: 1883, column: 12, scope: !76, inlinedAt: !77)
!82 = !DILocation(line: 1177, column: 12, scope: !83, inlinedAt: !84)
!83 = distinct !DISubprogram(name: "size", scope: !74, file: !74, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = distinct !DILocation(line: 1153, column: 52, scope: !85, inlinedAt: !86)
!85 = distinct !DISubprogram(name: "end", scope: !74, file: !74, line: 1152, type: !9, scopeLine: 1152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = distinct !DILocation(line: 41, column: 27, scope: !71)
!87 = !DILocation(line: 109, column: 21, scope: !88, inlinedAt: !90)
!88 = distinct !DISubprogram(name: "operator==<const char *>", scope: !89, file: !89, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!90 = distinct !DILocation(line: 133, column: 16, scope: !91, inlinedAt: !92)
!91 = distinct !DISubprogram(name: "operator!=<const char *>", scope: !89, file: !89, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = distinct !DILocation(line: 41, column: 27, scope: !71)
!93 = !DILocation(line: 41, column: 27, scope: !71)
!94 = !DILocation(line: 41, column: 5, scope: !71)
!95 = !DILocation(line: 41, column: 39, scope: !71)
!96 = !DILocation(line: 41, column: 36, scope: !71)
!97 = !DILocation(line: 41, column: 45, scope: !71)
!98 = !DILocation(line: 53, column: 5, scope: !99, inlinedAt: !100)
!99 = distinct !DISubprogram(name: "operator++", scope: !89, file: !89, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = distinct !DILocation(line: 41, column: 27, scope: !71)
!101 = distinct !{!101, !38}
!102 = !DILocation(line: 0, scope: !71)
!103 = !DILocation(line: 42, column: 5, scope: !71)
!104 = distinct !{!104, !94, !105}
!105 = !DILocation(line: 41, column: 66, scope: !71)
!106 = distinct !DISubprogram(name: "adler32", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = !DILocation(line: 47, column: 26, scope: !106)
!108 = !DILocation(line: 47, column: 5, scope: !106)
!109 = !DILocation(line: 48, column: 18, scope: !106)
!110 = !DILocation(line: 48, column: 16, scope: !106)
!111 = !DILocation(line: 48, column: 27, scope: !106)
!112 = !DILocation(line: 49, column: 16, scope: !106)
!113 = !DILocation(line: 49, column: 21, scope: !106)
!114 = !DILocation(line: 47, column: 31, scope: !106)
!115 = distinct !{!115, !38}
!116 = !DILocation(line: 51, column: 15, scope: !106)
!117 = !DILocation(line: 51, column: 22, scope: !106)
!118 = !DILocation(line: 51, column: 5, scope: !106)
!119 = distinct !{!119, !108, !120, !23}
!120 = !DILocation(line: 50, column: 5, scope: !106)
!121 = distinct !DISubprogram(name: "fill_buffer", scope: !1, file: !1, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!122 = !DILocation(line: 55, column: 26, scope: !121)
!123 = !DILocation(line: 55, column: 5, scope: !121)
!124 = !DILocation(line: 55, column: 31, scope: !121)
!125 = !DILocation(line: 55, column: 57, scope: !121)
!126 = !DILocation(line: 55, column: 68, scope: !121)
!127 = !DILocation(line: 55, column: 63, scope: !121)
!128 = !DILocation(line: 55, column: 54, scope: !121)
!129 = !DILocation(line: 55, column: 36, scope: !121)
!130 = !DILocation(line: 55, column: 43, scope: !121)
!131 = distinct !{!131, !123, !132, !23, !24, !25}
!132 = !DILocation(line: 55, column: 73, scope: !121)
!133 = !DILocation(line: 56, column: 1, scope: !121)
!134 = distinct !{!134, !123, !132, !23, !25, !24}
!135 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 58, type: !9, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!136 = !DILocation(line: 11, column: 5, scope: !8, inlinedAt: !137)
!137 = distinct !DILocation(line: 59, column: 5, scope: !135)
!138 = !DILocation(line: 11, column: 35, scope: !8, inlinedAt: !137)
!139 = !DILocation(line: 13, column: 44, scope: !8, inlinedAt: !137)
!140 = !DILocation(line: 13, column: 41, scope: !8, inlinedAt: !137)
!141 = !DILocation(line: 14, column: 9, scope: !8, inlinedAt: !137)
!142 = !DILocation(line: 14, column: 22, scope: !8, inlinedAt: !137)
!143 = distinct !{!143, !136, !144, !23, !24, !25}
!144 = !DILocation(line: 15, column: 5, scope: !8, inlinedAt: !137)
!145 = !DILocation(line: 20, column: 55, scope: !27, inlinedAt: !146)
!146 = distinct !DILocation(line: 63, column: 46, scope: !135)
!147 = !DILocation(line: 20, column: 64, scope: !27, inlinedAt: !146)
!148 = !DILocation(line: 20, column: 40, scope: !27, inlinedAt: !146)
!149 = !DILocation(line: 20, column: 77, scope: !27, inlinedAt: !146)
!150 = !DILocation(line: 20, column: 72, scope: !27, inlinedAt: !146)
!151 = !DILocation(line: 20, column: 31, scope: !27, inlinedAt: !146)
!152 = !DILocation(line: 20, column: 26, scope: !27, inlinedAt: !146)
!153 = !DILocation(line: 20, column: 5, scope: !27, inlinedAt: !146)
!154 = distinct !{!154, !153, !155, !23}
!155 = !DILocation(line: 20, column: 81, scope: !27, inlinedAt: !146)
!156 = !DILocation(line: 21, column: 14, scope: !27, inlinedAt: !146)
!157 = !DILocation(line: 63, column: 5, scope: !135)
!158 = !DILocation(line: 271, column: 10, scope: !159, inlinedAt: !161)
!159 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !160, file: !160, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!160 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!161 = distinct !DILocation(line: 295, column: 10, scope: !162, inlinedAt: !163)
!162 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !160, file: !160, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!163 = distinct !DILocation(line: 125, column: 32, scope: !164, inlinedAt: !166)
!164 = distinct !DISubprogram(name: "allocate", scope: !165, file: !165, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!165 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!166 = distinct !DILocation(line: 55, column: 19, scope: !167, inlinedAt: !169)
!167 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<char> >", scope: !168, file: !168, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!168 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!169 = distinct !DILocation(line: 2212, column: 25, scope: !170, inlinedAt: !171)
!170 = distinct !DISubprogram(name: "__init", scope: !74, file: !74, line: 2202, type: !9, scopeLine: 2202, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!171 = distinct !DILocation(line: 954, column: 5, scope: !172, inlinedAt: !173)
!172 = distinct !DISubprogram(name: "basic_string<0>", scope: !74, file: !74, line: 951, type: !9, scopeLine: 952, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!173 = distinct !DILocation(line: 65, column: 45, scope: !135)
!174 = !DILocation(line: 212, column: 5, scope: !175, inlinedAt: !177)
!175 = distinct !DISubprogram(name: "__constexpr_memmove<char, const char, 0>", scope: !176, file: !176, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!176 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!177 = distinct !DILocation(line: 66, column: 3, scope: !178, inlinedAt: !180)
!178 = distinct !DISubprogram(name: "__copy_trivial_impl<const char, char>", scope: !179, file: !179, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!179 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!180 = distinct !DILocation(line: 104, column: 12, scope: !181, inlinedAt: !183)
!181 = distinct !DISubprogram(name: "operator()<const char, char, 0>", scope: !182, file: !182, line: 103, type: !9, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!182 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy.h", directory: "")
!183 = distinct !DILocation(line: 109, column: 19, scope: !184, inlinedAt: !185)
!184 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial>, const char *, const char *, char *, 0>", scope: !179, file: !179, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!185 = distinct !DILocation(line: 133, column: 10, scope: !186, inlinedAt: !187)
!186 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial, const char *, const char *, char *>", scope: !179, file: !179, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!187 = distinct !DILocation(line: 111, column: 10, scope: !188, inlinedAt: !189)
!188 = distinct !DISubprogram(name: "__copy<std::__1::_ClassicAlgPolicy, const char *, const char *, char *>", scope: !182, file: !182, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!189 = distinct !DILocation(line: 118, column: 10, scope: !190, inlinedAt: !191)
!190 = distinct !DISubprogram(name: "copy<const char *, char *>", scope: !182, file: !182, line: 117, type: !9, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!191 = distinct !DILocation(line: 55, column: 10, scope: !192, inlinedAt: !194)
!192 = distinct !DISubprogram(name: "copy_n<const char *, unsigned long, char *, 0>", scope: !193, file: !193, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!193 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_n.h", directory: "")
!194 = distinct !DILocation(line: 246, column: 5, scope: !195, inlinedAt: !197)
!195 = distinct !DISubprogram(name: "copy", scope: !196, file: !196, line: 243, type: !9, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!196 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/char_traits.h", directory: "")
!197 = distinct !DILocation(line: 2219, column: 3, scope: !170, inlinedAt: !171)
!198 = !DILocation(line: 2220, column: 23, scope: !170, inlinedAt: !171)
!199 = !DILocation(line: 190, column: 10, scope: !200, inlinedAt: !201)
!200 = distinct !DISubprogram(name: "assign", scope: !196, file: !196, line: 189, type: !9, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!201 = distinct !DILocation(line: 2220, column: 3, scope: !170, inlinedAt: !171)
!202 = !DILocation(line: 41, column: 27, scope: !71, inlinedAt: !203)
!203 = distinct !DILocation(line: 65, column: 37, scope: !135)
!204 = !DILocation(line: 41, column: 39, scope: !71, inlinedAt: !203)
!205 = !DILocation(line: 41, column: 36, scope: !71, inlinedAt: !203)
!206 = !DILocation(line: 41, column: 45, scope: !71, inlinedAt: !203)
!207 = !DILocation(line: 64, column: 5, scope: !135)
!208 = !DILocation(line: 280, column: 3, scope: !209, inlinedAt: !210)
!209 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !160, file: !160, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!210 = distinct !DILocation(line: 302, column: 10, scope: !211, inlinedAt: !212)
!211 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !160, file: !160, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!212 = distinct !DILocation(line: 317, column: 12, scope: !213, inlinedAt: !214)
!213 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !160, file: !160, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!214 = distinct !DILocation(line: 139, column: 7, scope: !215, inlinedAt: !216)
!215 = distinct !DISubprogram(name: "deallocate", scope: !165, file: !165, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!216 = distinct !DILocation(line: 289, column: 9, scope: !217, inlinedAt: !219)
!217 = distinct !DISubprogram(name: "deallocate", scope: !218, file: !218, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!218 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!219 = distinct !DILocation(line: 1105, column: 7, scope: !220, inlinedAt: !221)
!220 = distinct !DISubprogram(name: "~basic_string", scope: !74, file: !74, line: 1102, type: !9, scopeLine: 1102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!221 = distinct !DILocation(line: 64, column: 5, scope: !135)
!222 = !DILocation(line: 271, column: 10, scope: !159, inlinedAt: !223)
!223 = distinct !DILocation(line: 295, column: 10, scope: !162, inlinedAt: !224)
!224 = distinct !DILocation(line: 125, column: 32, scope: !225, inlinedAt: !226)
!225 = distinct !DISubprogram(name: "allocate", scope: !165, file: !165, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!226 = distinct !DILocation(line: 55, column: 19, scope: !227, inlinedAt: !228)
!227 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<unsigned char> >", scope: !168, file: !168, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!228 = distinct !DILocation(line: 741, column: 25, scope: !229, inlinedAt: !231)
!229 = distinct !DISubprogram(name: "__vallocate", scope: !230, file: !230, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!230 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!231 = distinct !DILocation(line: 1121, column: 5, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "vector", scope: !230, file: !230, line: 1118, type: !9, scopeLine: 1118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!233 = distinct !DILocation(line: 66, column: 26, scope: !135)
!234 = !DILocation(line: 173, column: 5, scope: !235, inlinedAt: !236)
!235 = distinct !DISubprogram(name: "construct<unsigned char>", scope: !165, file: !165, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!236 = distinct !DILocation(line: 296, column: 9, scope: !237, inlinedAt: !238)
!237 = distinct !DISubprogram(name: "construct<unsigned char, void>", scope: !218, file: !218, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!238 = distinct !DILocation(line: 1057, column: 5, scope: !239, inlinedAt: !240)
!239 = distinct !DISubprogram(name: "__construct_at_end", scope: !230, file: !230, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!240 = distinct !DILocation(line: 1122, column: 5, scope: !232, inlinedAt: !233)
!241 = !DILocation(line: 55, column: 5, scope: !121, inlinedAt: !242)
!242 = distinct !DILocation(line: 67, column: 5, scope: !135)
!243 = !DILocation(line: 55, column: 31, scope: !121, inlinedAt: !242)
!244 = !DILocation(line: 55, column: 57, scope: !121, inlinedAt: !242)
!245 = !DILocation(line: 55, column: 68, scope: !121, inlinedAt: !242)
!246 = !DILocation(line: 55, column: 63, scope: !121, inlinedAt: !242)
!247 = !DILocation(line: 55, column: 54, scope: !121, inlinedAt: !242)
!248 = !DILocation(line: 55, column: 36, scope: !121, inlinedAt: !242)
!249 = !DILocation(line: 55, column: 43, scope: !121, inlinedAt: !242)
!250 = distinct !{!250, !241, !251, !23, !24, !25}
!251 = !DILocation(line: 55, column: 73, scope: !121, inlinedAt: !242)
!252 = !DILocation(line: 20, column: 55, scope: !27, inlinedAt: !253)
!253 = distinct !DILocation(line: 68, column: 44, scope: !135)
!254 = !DILocation(line: 20, column: 64, scope: !27, inlinedAt: !253)
!255 = !DILocation(line: 20, column: 40, scope: !27, inlinedAt: !253)
!256 = !DILocation(line: 20, column: 77, scope: !27, inlinedAt: !253)
!257 = !DILocation(line: 20, column: 72, scope: !27, inlinedAt: !253)
!258 = !DILocation(line: 20, column: 31, scope: !27, inlinedAt: !253)
!259 = !DILocation(line: 20, column: 26, scope: !27, inlinedAt: !253)
!260 = !DILocation(line: 20, column: 5, scope: !27, inlinedAt: !253)
!261 = distinct !{!261, !260, !262, !23}
!262 = !DILocation(line: 20, column: 81, scope: !27, inlinedAt: !253)
!263 = !DILocation(line: 35, column: 43, scope: !59, inlinedAt: !264)
!264 = distinct !DILocation(line: 69, column: 17, scope: !135)
!265 = !DILocation(line: 35, column: 40, scope: !59, inlinedAt: !264)
!266 = !DILocation(line: 35, column: 54, scope: !59, inlinedAt: !264)
!267 = !DILocation(line: 35, column: 31, scope: !59, inlinedAt: !264)
!268 = !DILocation(line: 35, column: 26, scope: !59, inlinedAt: !264)
!269 = !DILocation(line: 35, column: 5, scope: !59, inlinedAt: !264)
!270 = distinct !{!270, !269, !271, !23}
!271 = !DILocation(line: 35, column: 68, scope: !59, inlinedAt: !264)
!272 = !DILocation(line: 21, column: 14, scope: !27, inlinedAt: !253)
!273 = !DILocation(line: 68, column: 5, scope: !135)
!274 = !DILocation(line: 280, column: 3, scope: !209, inlinedAt: !275)
!275 = distinct !DILocation(line: 302, column: 10, scope: !211, inlinedAt: !276)
!276 = distinct !DILocation(line: 317, column: 12, scope: !213, inlinedAt: !277)
!277 = distinct !DILocation(line: 139, column: 7, scope: !278, inlinedAt: !279)
!278 = distinct !DISubprogram(name: "deallocate", scope: !165, file: !165, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!279 = distinct !DILocation(line: 289, column: 9, scope: !280, inlinedAt: !281)
!280 = distinct !DISubprogram(name: "deallocate", scope: !218, file: !218, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!281 = distinct !DILocation(line: 492, column: 9, scope: !282, inlinedAt: !283)
!282 = distinct !DISubprogram(name: "operator()", scope: !230, file: !230, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!283 = distinct !DILocation(line: 501, column: 67, scope: !284, inlinedAt: !285)
!284 = distinct !DISubprogram(name: "~vector", scope: !230, file: !230, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!285 = distinct !DILocation(line: 71, column: 1, scope: !135)
!286 = !DILocation(line: 71, column: 1, scope: !135)
