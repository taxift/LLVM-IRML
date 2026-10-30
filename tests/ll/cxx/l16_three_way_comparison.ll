; ModuleID = 'l16_three_way_comparison.cpp'
source_filename = "l16_three_way_comparison.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Version = type { i32, i32, i32 }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z12cmp_versionsRK7VersionS1_(ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %1) local_unnamed_addr #0 !dbg !8 {
  %3 = load i32, ptr %0, align 4, !dbg !11, !tbaa !14
  %4 = load i32, ptr %1, align 4, !dbg !11, !tbaa !14
  %5 = icmp slt i32 %3, %4, !dbg !11
  %6 = icmp eq i32 %3, %4, !dbg !11
  br i1 %6, label %7, label %21

7:                                                ; preds = %2
  %8 = getelementptr inbounds %struct.Version, ptr %0, i64 0, i32 1, !dbg !11
  %9 = load i32, ptr %8, align 4, !dbg !11, !tbaa !19
  %10 = getelementptr inbounds %struct.Version, ptr %1, i64 0, i32 1, !dbg !11
  %11 = load i32, ptr %10, align 4, !dbg !11, !tbaa !19
  %12 = icmp slt i32 %9, %11, !dbg !11
  %13 = icmp eq i32 %9, %11, !dbg !11
  br i1 %13, label %14, label %21

14:                                               ; preds = %7
  %15 = getelementptr inbounds %struct.Version, ptr %0, i64 0, i32 2, !dbg !11
  %16 = load i32, ptr %15, align 4, !dbg !11, !tbaa !20
  %17 = getelementptr inbounds %struct.Version, ptr %1, i64 0, i32 2, !dbg !11
  %18 = load i32, ptr %17, align 4, !dbg !11, !tbaa !20
  %19 = icmp slt i32 %16, %18, !dbg !11
  %20 = icmp eq i32 %16, %18, !dbg !11
  br i1 %20, label %24, label %21

21:                                               ; preds = %14, %2, %7
  %22 = phi i1 [ %5, %2 ], [ %12, %7 ], [ %19, %14 ], !dbg !11
  %23 = select i1 %22, i32 -1, i32 1, !dbg !21
  br label %24, !dbg !21

24:                                               ; preds = %21, %14
  %25 = phi i32 [ 0, %14 ], [ %23, %21 ], !dbg !21
  ret i32 %25, !dbg !22
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z12version_lessRK7VersionS1_(ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %1) local_unnamed_addr #0 !dbg !23 {
  %3 = load i32, ptr %0, align 4, !dbg !24, !tbaa !14
  %4 = load i32, ptr %1, align 4, !dbg !24, !tbaa !14
  %5 = icmp slt i32 %3, %4, !dbg !24
  %6 = icmp eq i32 %3, %4, !dbg !24
  br i1 %6, label %7, label %20

7:                                                ; preds = %2
  %8 = getelementptr inbounds %struct.Version, ptr %0, i64 0, i32 1, !dbg !24
  %9 = load i32, ptr %8, align 4, !dbg !24, !tbaa !19
  %10 = getelementptr inbounds %struct.Version, ptr %1, i64 0, i32 1, !dbg !24
  %11 = load i32, ptr %10, align 4, !dbg !24, !tbaa !19
  %12 = icmp slt i32 %9, %11, !dbg !24
  %13 = icmp eq i32 %9, %11, !dbg !24
  br i1 %13, label %14, label %20

14:                                               ; preds = %7
  %15 = getelementptr inbounds %struct.Version, ptr %0, i64 0, i32 2, !dbg !24
  %16 = load i32, ptr %15, align 4, !dbg !24, !tbaa !20
  %17 = getelementptr inbounds %struct.Version, ptr %1, i64 0, i32 2, !dbg !24
  %18 = load i32, ptr %17, align 4, !dbg !24, !tbaa !20
  %19 = icmp slt i32 %16, %18, !dbg !26
  br label %20

20:                                               ; preds = %2, %7, %14
  %21 = phi i1 [ %5, %2 ], [ %12, %7 ], [ %19, %14 ], !dbg !24
  ret i1 %21, !dbg !30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z10version_eqRK7VersionS1_(ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %1) local_unnamed_addr #0 !dbg !31 {
  %3 = load i32, ptr %0, align 4, !dbg !32, !tbaa !14
  %4 = load i32, ptr %1, align 4, !dbg !32, !tbaa !14
  %5 = icmp eq i32 %3, %4, !dbg !32
  br i1 %5, label %6, label %18, !dbg !32

6:                                                ; preds = %2
  %7 = getelementptr inbounds %struct.Version, ptr %0, i64 0, i32 1, !dbg !32
  %8 = load i32, ptr %7, align 4, !dbg !32, !tbaa !19
  %9 = getelementptr inbounds %struct.Version, ptr %1, i64 0, i32 1, !dbg !32
  %10 = load i32, ptr %9, align 4, !dbg !32, !tbaa !19
  %11 = icmp eq i32 %8, %10, !dbg !32
  br i1 %11, label %12, label %18, !dbg !32

12:                                               ; preds = %6
  %13 = getelementptr inbounds %struct.Version, ptr %0, i64 0, i32 2, !dbg !32
  %14 = load i32, ptr %13, align 4, !dbg !32, !tbaa !20
  %15 = getelementptr inbounds %struct.Version, ptr %1, i64 0, i32 2, !dbg !32
  %16 = load i32, ptr %15, align 4, !dbg !32, !tbaa !20
  %17 = icmp eq i32 %14, %16, !dbg !32
  br label %18

18:                                               ; preds = %2, %6, %12
  %19 = phi i1 [ false, %2 ], [ false, %6 ], [ %17, %12 ], !dbg !35
  ret i1 %19, !dbg !36
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z7ci_lesscc(i8 noundef signext %0, i8 noundef signext %1) local_unnamed_addr #1 !dbg !37 {
  %3 = add i8 %0, -65, !dbg !38
  %4 = icmp ult i8 %3, 26, !dbg !38
  %5 = add nuw i8 %0, 32, !dbg !38
  %6 = select i1 %4, i8 %5, i8 %0, !dbg !38
  %7 = add i8 %1, -65, !dbg !41
  %8 = icmp ult i8 %7, 26, !dbg !41
  %9 = add nuw i8 %1, 32, !dbg !41
  %10 = select i1 %8, i8 %9, i8 %1, !dbg !41
  %11 = icmp slt i8 %6, %10, !dbg !42
  ret i1 %11, !dbg !45
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z5ci_eqcc(i8 noundef signext %0, i8 noundef signext %1) local_unnamed_addr #1 !dbg !46 {
  %3 = add i8 %0, -65, !dbg !47
  %4 = icmp ult i8 %3, 26, !dbg !47
  %5 = add nuw i8 %0, 32, !dbg !47
  %6 = select i1 %4, i8 %5, i8 %0, !dbg !47
  %7 = add i8 %1, -65, !dbg !51
  %8 = icmp ult i8 %7, 26, !dbg !51
  %9 = add nuw i8 %1, 32, !dbg !51
  %10 = select i1 %8, i8 %9, i8 %1, !dbg !51
  %11 = icmp eq i8 %6, %10, !dbg !52
  ret i1 %11, !dbg !53
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z11partial_cmpdd(double noundef %0, double noundef %1) local_unnamed_addr #1 !dbg !54 {
  %3 = fcmp oeq double %0, %1, !dbg !55
  %4 = select i1 %3, i8 0, i8 -127, !dbg !55
  %5 = fcmp ogt double %0, %1, !dbg !55
  %6 = select i1 %5, i8 1, i8 %4, !dbg !55
  %7 = fcmp olt double %0, %1, !dbg !55
  %8 = select i1 %7, i8 -1, i8 %6, !dbg !55
  %9 = icmp eq i8 %8, -127, !dbg !58
  br i1 %9, label %15, label %10, !dbg !61

10:                                               ; preds = %2
  %11 = icmp slt i8 %8, 0, !dbg !62
  br i1 %11, label %15, label %12, !dbg !65

12:                                               ; preds = %10
  %13 = icmp ne i8 %8, 0, !dbg !66
  %14 = zext i1 %13 to i32, !dbg !69
  br label %15, !dbg !65

15:                                               ; preds = %12, %10, %2
  %16 = phi i32 [ 2, %2 ], [ %14, %12 ], [ -1, %10 ], !dbg !70
  ret i32 %16, !dbg !71
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i8 @_Z7int_cmpii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !72 {
  %3 = icmp slt i32 %0, %1, !dbg !73
  %4 = select i1 %3, i8 -1, i8 1, !dbg !73
  %5 = icmp eq i32 %0, %1, !dbg !73
  %6 = select i1 %5, i8 0, i8 %4, !dbg !73
  ret i8 %6, !dbg !74
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z12count_sortedPK7Versioni(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !75 {
  %3 = icmp sgt i32 %1, 1, !dbg !76
  br i1 %3, label %4, label %62, !dbg !77

4:                                                ; preds = %2
  %5 = add nsw i32 %1, -1, !dbg !77
  %6 = zext i32 %5 to i64, !dbg !76
  %7 = icmp ult i32 %1, 10, !dbg !77
  br i1 %7, label %58, label %8, !dbg !77

8:                                                ; preds = %4
  %9 = and i64 %6, 7, !dbg !77
  %10 = icmp eq i64 %9, 0, !dbg !77
  %11 = select i1 %10, i64 8, i64 %9, !dbg !77
  %12 = sub nsw i64 %6, %11, !dbg !77
  %13 = add nsw i64 %12, 1, !dbg !77
  br label %14, !dbg !77

14:                                               ; preds = %14, %8
  %15 = phi i64 [ 0, %8 ], [ %52, %14 ], !dbg !77
  %16 = phi <8 x i64> [ <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, %8 ], [ %53, %14 ]
  %17 = phi <8 x i64> [ <i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7, i64 8>, %8 ], [ %54, %14 ]
  %18 = phi <8 x i32> [ zeroinitializer, %8 ], [ %51, %14 ]
  %19 = or disjoint i64 %15, 1, !dbg !77
  %20 = getelementptr inbounds %struct.Version, ptr %0, i64 %15, !dbg !78
  %21 = getelementptr inbounds %struct.Version, ptr %0, i64 %19, !dbg !79
  %22 = load <24 x i32>, ptr %20, align 4, !dbg !80, !tbaa !14
  %23 = shufflevector <24 x i32> %22, <24 x i32> poison, <8 x i32> <i32 0, i32 3, i32 6, i32 9, i32 12, i32 15, i32 18, i32 21>, !dbg !80
  %24 = load <24 x i32>, ptr %21, align 4, !dbg !80, !tbaa !14
  %25 = shufflevector <24 x i32> %24, <24 x i32> poison, <8 x i32> <i32 0, i32 3, i32 6, i32 9, i32 12, i32 15, i32 18, i32 21>, !dbg !80
  %26 = icmp slt <8 x i32> %23, %25, !dbg !80
  %27 = select <8 x i1> %26, <8 x i8> <i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1>, <8 x i8> <i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1>, !dbg !80
  %28 = icmp eq <8 x i32> %23, %25, !dbg !80
  %29 = getelementptr inbounds %struct.Version, ptr %0, <8 x i64> %16, i32 1, !dbg !80
  %30 = tail call <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr> %29, i32 4, <8 x i1> %28, <8 x i32> poison), !dbg !80, !tbaa !19
  %31 = getelementptr inbounds %struct.Version, ptr %0, <8 x i64> %17, i32 1, !dbg !80
  %32 = tail call <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr> %31, i32 4, <8 x i1> %28, <8 x i32> poison), !dbg !80, !tbaa !19
  %33 = icmp slt <8 x i32> %30, %32, !dbg !80
  %34 = select <8 x i1> %33, <8 x i8> <i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1>, <8 x i8> <i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1>, !dbg !80
  %35 = icmp eq <8 x i32> %30, %32, !dbg !80
  %36 = select <8 x i1> %28, <8 x i1> %35, <8 x i1> zeroinitializer
  %37 = getelementptr inbounds %struct.Version, ptr %0, <8 x i64> %16, i32 2
  %38 = tail call <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr> %37, i32 4, <8 x i1> %36, <8 x i32> poison), !dbg !80, !tbaa !20
  %39 = getelementptr inbounds %struct.Version, ptr %0, <8 x i64> %17, i32 2, !dbg !80
  %40 = tail call <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr> %39, i32 4, <8 x i1> %36, <8 x i32> poison), !dbg !80, !tbaa !20
  %41 = icmp slt <8 x i32> %38, %40, !dbg !80
  %42 = select <8 x i1> %41, <8 x i8> <i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1, i8 -1>, <8 x i8> <i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1>, !dbg !80
  %43 = icmp eq <8 x i32> %38, %40, !dbg !80
  %44 = select <8 x i1> %43, <8 x i8> zeroinitializer, <8 x i8> %42
  %45 = xor <8 x i1> %35, <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>
  %46 = select <8 x i1> %28, <8 x i1> %45, <8 x i1> zeroinitializer
  %47 = select <8 x i1> %46, <8 x i8> %34, <8 x i8> %27, !dbg !80
  %48 = select <8 x i1> %36, <8 x i8> %44, <8 x i8> %47, !dbg !80
  %49 = icmp slt <8 x i8> %48, <i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1>, !dbg !82
  %50 = zext <8 x i1> %49 to <8 x i32>, !dbg !85
  %51 = add <8 x i32> %18, %50, !dbg !86
  %52 = add nuw i64 %15, 8, !dbg !77
  %53 = add <8 x i64> %16, <i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8>
  %54 = add <8 x i64> %17, <i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8>
  %55 = icmp eq i64 %52, %12, !dbg !77
  br i1 %55, label %56, label %14, !dbg !77, !llvm.loop !87

56:                                               ; preds = %14
  %57 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %51), !dbg !77
  br label %58, !dbg !77

58:                                               ; preds = %4, %56
  %59 = phi i64 [ 0, %4 ], [ %12, %56 ]
  %60 = phi i64 [ 1, %4 ], [ %13, %56 ]
  %61 = phi i32 [ 0, %4 ], [ %57, %56 ]
  br label %64, !dbg !77

62:                                               ; preds = %92, %2
  %63 = phi i32 [ 0, %2 ], [ %96, %92 ], !dbg !92
  ret i32 %63, !dbg !93

64:                                               ; preds = %58, %92
  %65 = phi i64 [ %98, %92 ], [ %59, %58 ]
  %66 = phi i64 [ %97, %92 ], [ %60, %58 ]
  %67 = phi i32 [ %96, %92 ], [ %61, %58 ]
  %68 = getelementptr inbounds %struct.Version, ptr %0, i64 %65, !dbg !78
  %69 = getelementptr inbounds %struct.Version, ptr %0, i64 %66, !dbg !79
  %70 = load i32, ptr %68, align 4, !dbg !80, !tbaa !14
  %71 = load i32, ptr %69, align 4, !dbg !80, !tbaa !14
  %72 = icmp slt i32 %70, %71, !dbg !80
  %73 = select i1 %72, i8 -1, i8 1, !dbg !80
  %74 = icmp eq i32 %70, %71, !dbg !80
  br i1 %74, label %75, label %92

75:                                               ; preds = %64
  %76 = getelementptr inbounds %struct.Version, ptr %0, i64 %65, i32 1, !dbg !80
  %77 = load i32, ptr %76, align 4, !dbg !80, !tbaa !19
  %78 = getelementptr inbounds %struct.Version, ptr %0, i64 %66, i32 1, !dbg !80
  %79 = load i32, ptr %78, align 4, !dbg !80, !tbaa !19
  %80 = icmp slt i32 %77, %79, !dbg !80
  %81 = select i1 %80, i8 -1, i8 1, !dbg !80
  %82 = icmp eq i32 %77, %79, !dbg !80
  br i1 %82, label %83, label %92

83:                                               ; preds = %75
  %84 = getelementptr inbounds %struct.Version, ptr %0, i64 %65, i32 2, !dbg !80
  %85 = load i32, ptr %84, align 4, !dbg !80, !tbaa !20
  %86 = getelementptr inbounds %struct.Version, ptr %0, i64 %66, i32 2, !dbg !80
  %87 = load i32, ptr %86, align 4, !dbg !80, !tbaa !20
  %88 = icmp slt i32 %85, %87, !dbg !80
  %89 = select i1 %88, i8 -1, i8 1, !dbg !80
  %90 = icmp eq i32 %85, %87, !dbg !80
  %91 = select i1 %90, i8 0, i8 %89
  br label %92

92:                                               ; preds = %64, %75, %83
  %93 = phi i8 [ %73, %64 ], [ %81, %75 ], [ %91, %83 ], !dbg !80
  %94 = icmp slt i8 %93, 1, !dbg !82
  %95 = zext i1 %94 to i32, !dbg !85
  %96 = add nuw nsw i32 %67, %95, !dbg !86
  %97 = add nuw nsw i64 %66, 1, !dbg !94
  %98 = add nuw nsw i64 %65, 1, !dbg !77
  %99 = icmp eq i64 %98, %6, !dbg !76
  br i1 %99, label %62, label %64, !dbg !77, !llvm.loop !95
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr>, i32 immarg, <8 x i1>, <8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(read) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l16_three_way_comparison.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "cmp_versions", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 51, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "operator<=>", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 26, column: 14, scope: !8)
!14 = !{!15, !16, i64 0}
!15 = !{!"_ZTS7Version", !16, i64 0, !16, i64 4, !16, i64 8}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !{!15, !16, i64 4}
!20 = !{!15, !16, i64 8}
!21 = !DILocation(line: 27, column: 10, scope: !8)
!22 = !DILocation(line: 27, column: 3, scope: !8)
!23 = distinct !DISubprogram(name: "version_less", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = !DILocation(line: 6, column: 51, scope: !12, inlinedAt: !25)
!25 = distinct !DILocation(line: 29, column: 66, scope: !23)
!26 = !DILocation(line: 218, column: 25, scope: !27, inlinedAt: !29)
!27 = distinct !DISubprogram(name: "operator<", scope: !28, file: !28, line: 217, type: !9, scopeLine: 217, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__compare/ordering.h", directory: "")
!29 = distinct !DILocation(line: 29, column: 66, scope: !23)
!30 = !DILocation(line: 29, column: 57, scope: !23)
!31 = distinct !DISubprogram(name: "version_eq", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = !DILocation(line: 6, column: 51, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "operator==", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = distinct !DILocation(line: 30, column: 64, scope: !31)
!35 = !DILocation(line: 0, scope: !33, inlinedAt: !34)
!36 = !DILocation(line: 30, column: 55, scope: !31)
!37 = distinct !DISubprogram(name: "ci_less", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!38 = !DILocation(line: 12, column: 24, scope: !39, inlinedAt: !40)
!39 = distinct !DISubprogram(name: "operator<=>", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = distinct !DILocation(line: 31, column: 62, scope: !37)
!41 = !DILocation(line: 13, column: 26, scope: !39, inlinedAt: !40)
!42 = !DILocation(line: 142, column: 25, scope: !43, inlinedAt: !44)
!43 = distinct !DISubprogram(name: "operator<", scope: !28, file: !28, line: 141, type: !9, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = distinct !DILocation(line: 31, column: 62, scope: !37)
!45 = !DILocation(line: 31, column: 32, scope: !37)
!46 = distinct !DISubprogram(name: "ci_eq", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 12, column: 24, scope: !39, inlinedAt: !48)
!48 = distinct !DILocation(line: 16, column: 71, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "operator==", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 32, column: 60, scope: !46)
!51 = !DILocation(line: 13, column: 26, scope: !39, inlinedAt: !48)
!52 = !DILocation(line: 14, column: 14, scope: !39, inlinedAt: !48)
!53 = !DILocation(line: 32, column: 30, scope: !46)
!54 = distinct !DISubprogram(name: "partial_cmp", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DILocation(line: 21, column: 76, scope: !56, inlinedAt: !57)
!56 = distinct !DISubprogram(name: "operator<=>", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = distinct !DILocation(line: 34, column: 27, scope: !54)
!58 = !DILocation(line: 62, column: 111, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "operator==", scope: !28, file: !28, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 35, column: 9, scope: !54)
!61 = !DILocation(line: 35, column: 7, scope: !54)
!62 = !DILocation(line: 69, column: 31, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "operator<", scope: !28, file: !28, line: 68, type: !9, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 36, column: 12, scope: !54)
!65 = !DILocation(line: 36, column: 10, scope: !54)
!66 = !DILocation(line: 77, column: 31, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "operator>", scope: !28, file: !28, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = distinct !DILocation(line: 36, column: 26, scope: !54)
!69 = !DILocation(line: 36, column: 24, scope: !54)
!70 = !DILocation(line: 0, scope: !54)
!71 = !DILocation(line: 37, column: 1, scope: !54)
!72 = distinct !DISubprogram(name: "int_cmp", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 38, column: 55, scope: !72)
!74 = !DILocation(line: 38, column: 46, scope: !72)
!75 = distinct !DISubprogram(name: "count_sorted", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DILocation(line: 41, column: 25, scope: !75)
!77 = !DILocation(line: 41, column: 3, scope: !75)
!78 = !DILocation(line: 41, column: 41, scope: !75)
!79 = !DILocation(line: 41, column: 49, scope: !75)
!80 = !DILocation(line: 6, column: 51, scope: !12, inlinedAt: !81)
!81 = distinct !DILocation(line: 41, column: 46, scope: !75)
!82 = !DILocation(line: 222, column: 25, scope: !83, inlinedAt: !84)
!83 = distinct !DISubprogram(name: "operator<=", scope: !28, file: !28, line: 221, type: !9, scopeLine: 221, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = distinct !DILocation(line: 41, column: 46, scope: !75)
!85 = !DILocation(line: 41, column: 40, scope: !75)
!86 = !DILocation(line: 41, column: 37, scope: !75)
!87 = distinct !{!87, !77, !88, !89, !90, !91}
!88 = !DILocation(line: 41, column: 57, scope: !75)
!89 = !{!"llvm.loop.mustprogress"}
!90 = !{!"llvm.loop.isvectorized", i32 1}
!91 = !{!"llvm.loop.unroll.runtime.disable"}
!92 = !DILocation(line: 0, scope: !75)
!93 = !DILocation(line: 42, column: 3, scope: !75)
!94 = !DILocation(line: 41, column: 21, scope: !75)
!95 = distinct !{!95, !77, !88, !89, !91, !90}
