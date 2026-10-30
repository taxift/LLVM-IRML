; ModuleID = 'n15_fixed_trip_aligned.cpp'
source_filename = "n15_fixed_trip_aligned.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.N15Vec8 = type { [8 x float] }

@n15_a = dso_local local_unnamed_addr global [1024 x i32] zeroinitializer, align 64
@n15_b = dso_local local_unnamed_addr global [1024 x i32] zeroinitializer, align 64
@n15_c = dso_local local_unnamed_addr global [1024 x i32] zeroinitializer, align 64
@n15_f = dso_local local_unnamed_addr global [1024 x float] zeroinitializer, align 32
@n15_odd = dso_local local_unnamed_addr global [37 x i16] zeroinitializer, align 32

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @_Z14n15_add_globalv() local_unnamed_addr #0 !dbg !8 {
  br label %1, !dbg !11

1:                                                ; preds = %1, %0
  %2 = phi i64 [ 0, %0 ], [ %30, %1 ], !dbg !12
  %3 = getelementptr inbounds [1024 x i32], ptr @n15_a, i64 0, i64 %2, !dbg !13
  %4 = load <8 x i32>, ptr %3, align 64, !dbg !13, !tbaa !14
  %5 = getelementptr inbounds [1024 x i32], ptr @n15_b, i64 0, i64 %2, !dbg !18
  %6 = load <8 x i32>, ptr %5, align 64, !dbg !18, !tbaa !14
  %7 = add nsw <8 x i32> %6, %4, !dbg !19
  %8 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %2, !dbg !20
  store <8 x i32> %7, ptr %8, align 64, !dbg !21, !tbaa !14
  %9 = or disjoint i64 %2, 8, !dbg !12
  %10 = getelementptr inbounds [1024 x i32], ptr @n15_a, i64 0, i64 %9, !dbg !13
  %11 = load <8 x i32>, ptr %10, align 32, !dbg !13, !tbaa !14
  %12 = getelementptr inbounds [1024 x i32], ptr @n15_b, i64 0, i64 %9, !dbg !18
  %13 = load <8 x i32>, ptr %12, align 32, !dbg !18, !tbaa !14
  %14 = add nsw <8 x i32> %13, %11, !dbg !19
  %15 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %9, !dbg !20
  store <8 x i32> %14, ptr %15, align 32, !dbg !21, !tbaa !14
  %16 = or disjoint i64 %2, 16, !dbg !12
  %17 = getelementptr inbounds [1024 x i32], ptr @n15_a, i64 0, i64 %16, !dbg !13
  %18 = load <8 x i32>, ptr %17, align 64, !dbg !13, !tbaa !14
  %19 = getelementptr inbounds [1024 x i32], ptr @n15_b, i64 0, i64 %16, !dbg !18
  %20 = load <8 x i32>, ptr %19, align 64, !dbg !18, !tbaa !14
  %21 = add nsw <8 x i32> %20, %18, !dbg !19
  %22 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %16, !dbg !20
  store <8 x i32> %21, ptr %22, align 64, !dbg !21, !tbaa !14
  %23 = or disjoint i64 %2, 24, !dbg !12
  %24 = getelementptr inbounds [1024 x i32], ptr @n15_a, i64 0, i64 %23, !dbg !13
  %25 = load <8 x i32>, ptr %24, align 32, !dbg !13, !tbaa !14
  %26 = getelementptr inbounds [1024 x i32], ptr @n15_b, i64 0, i64 %23, !dbg !18
  %27 = load <8 x i32>, ptr %26, align 32, !dbg !18, !tbaa !14
  %28 = add nsw <8 x i32> %27, %25, !dbg !19
  %29 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %23, !dbg !20
  store <8 x i32> %28, ptr %29, align 32, !dbg !21, !tbaa !14
  %30 = add nuw nsw i64 %2, 32, !dbg !12
  %31 = icmp eq i64 %30, 1024, !dbg !12
  br i1 %31, label %32, label %1, !dbg !12, !llvm.loop !22

32:                                               ; preds = %1
  ret void, !dbg !27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z14n15_sum_globalv() local_unnamed_addr #1 !dbg !28 {
  br label %1, !dbg !29

1:                                                ; preds = %1, %0
  %2 = phi i64 [ 0, %0 ], [ %43, %1 ], !dbg !30
  %3 = phi <4 x i64> [ zeroinitializer, %0 ], [ %42, %1 ]
  %4 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %2, !dbg !31
  %5 = load <4 x i32>, ptr %4, align 64, !dbg !31, !tbaa !14
  %6 = sext <4 x i32> %5 to <4 x i64>, !dbg !31
  %7 = add <4 x i64> %3, %6, !dbg !32
  %8 = or disjoint i64 %2, 4, !dbg !30
  %9 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %8, !dbg !31
  %10 = load <4 x i32>, ptr %9, align 16, !dbg !31, !tbaa !14
  %11 = sext <4 x i32> %10 to <4 x i64>, !dbg !31
  %12 = add <4 x i64> %7, %11, !dbg !32
  %13 = or disjoint i64 %2, 8, !dbg !30
  %14 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %13, !dbg !31
  %15 = load <4 x i32>, ptr %14, align 32, !dbg !31, !tbaa !14
  %16 = sext <4 x i32> %15 to <4 x i64>, !dbg !31
  %17 = add <4 x i64> %12, %16, !dbg !32
  %18 = or disjoint i64 %2, 12, !dbg !30
  %19 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %18, !dbg !31
  %20 = load <4 x i32>, ptr %19, align 16, !dbg !31, !tbaa !14
  %21 = sext <4 x i32> %20 to <4 x i64>, !dbg !31
  %22 = add <4 x i64> %17, %21, !dbg !32
  %23 = or disjoint i64 %2, 16, !dbg !30
  %24 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %23, !dbg !31
  %25 = load <4 x i32>, ptr %24, align 64, !dbg !31, !tbaa !14
  %26 = sext <4 x i32> %25 to <4 x i64>, !dbg !31
  %27 = add <4 x i64> %22, %26, !dbg !32
  %28 = or disjoint i64 %2, 20, !dbg !30
  %29 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %28, !dbg !31
  %30 = load <4 x i32>, ptr %29, align 16, !dbg !31, !tbaa !14
  %31 = sext <4 x i32> %30 to <4 x i64>, !dbg !31
  %32 = add <4 x i64> %27, %31, !dbg !32
  %33 = or disjoint i64 %2, 24, !dbg !30
  %34 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %33, !dbg !31
  %35 = load <4 x i32>, ptr %34, align 32, !dbg !31, !tbaa !14
  %36 = sext <4 x i32> %35 to <4 x i64>, !dbg !31
  %37 = add <4 x i64> %32, %36, !dbg !32
  %38 = or disjoint i64 %2, 28, !dbg !30
  %39 = getelementptr inbounds [1024 x i32], ptr @n15_c, i64 0, i64 %38, !dbg !31
  %40 = load <4 x i32>, ptr %39, align 16, !dbg !31, !tbaa !14
  %41 = sext <4 x i32> %40 to <4 x i64>, !dbg !31
  %42 = add <4 x i64> %37, %41, !dbg !32
  %43 = add nuw nsw i64 %2, 32, !dbg !30
  %44 = icmp eq i64 %43, 1024, !dbg !30
  br i1 %44, label %45, label %1, !dbg !30, !llvm.loop !33

45:                                               ; preds = %1
  %46 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %42), !dbg !29
  ret i64 %46, !dbg !35
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @_Z11n15_scale_ff(float noundef %0) local_unnamed_addr #0 !dbg !36 {
  %2 = insertelement <8 x float> poison, float %0, i64 0, !dbg !37
  %3 = shufflevector <8 x float> %2, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !37
  br label %4, !dbg !37

4:                                                ; preds = %4, %1
  %5 = phi i64 [ 0, %1 ], [ %37, %4 ], !dbg !38
  %6 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %5, !dbg !39
  %7 = load <8 x float>, ptr %6, align 32, !dbg !40, !tbaa !41
  %8 = fmul <8 x float> %7, %3, !dbg !40
  store <8 x float> %8, ptr %6, align 32, !dbg !40, !tbaa !41
  %9 = or disjoint i64 %5, 8, !dbg !38
  %10 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %9, !dbg !39
  %11 = load <8 x float>, ptr %10, align 32, !dbg !40, !tbaa !41
  %12 = fmul <8 x float> %11, %3, !dbg !40
  store <8 x float> %12, ptr %10, align 32, !dbg !40, !tbaa !41
  %13 = or disjoint i64 %5, 16, !dbg !38
  %14 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %13, !dbg !39
  %15 = load <8 x float>, ptr %14, align 32, !dbg !40, !tbaa !41
  %16 = fmul <8 x float> %15, %3, !dbg !40
  store <8 x float> %16, ptr %14, align 32, !dbg !40, !tbaa !41
  %17 = or disjoint i64 %5, 24, !dbg !38
  %18 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %17, !dbg !39
  %19 = load <8 x float>, ptr %18, align 32, !dbg !40, !tbaa !41
  %20 = fmul <8 x float> %19, %3, !dbg !40
  store <8 x float> %20, ptr %18, align 32, !dbg !40, !tbaa !41
  %21 = or disjoint i64 %5, 32, !dbg !38
  %22 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %21, !dbg !39
  %23 = load <8 x float>, ptr %22, align 32, !dbg !40, !tbaa !41
  %24 = fmul <8 x float> %23, %3, !dbg !40
  store <8 x float> %24, ptr %22, align 32, !dbg !40, !tbaa !41
  %25 = or disjoint i64 %5, 40, !dbg !38
  %26 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %25, !dbg !39
  %27 = load <8 x float>, ptr %26, align 32, !dbg !40, !tbaa !41
  %28 = fmul <8 x float> %27, %3, !dbg !40
  store <8 x float> %28, ptr %26, align 32, !dbg !40, !tbaa !41
  %29 = or disjoint i64 %5, 48, !dbg !38
  %30 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %29, !dbg !39
  %31 = load <8 x float>, ptr %30, align 32, !dbg !40, !tbaa !41
  %32 = fmul <8 x float> %31, %3, !dbg !40
  store <8 x float> %32, ptr %30, align 32, !dbg !40, !tbaa !41
  %33 = or disjoint i64 %5, 56, !dbg !38
  %34 = getelementptr inbounds [1024 x float], ptr @n15_f, i64 0, i64 %33, !dbg !39
  %35 = load <8 x float>, ptr %34, align 32, !dbg !40, !tbaa !41
  %36 = fmul <8 x float> %35, %3, !dbg !40
  store <8 x float> %36, ptr %34, align 32, !dbg !40, !tbaa !41
  %37 = add nuw nsw i64 %5, 64, !dbg !38
  %38 = icmp eq i64 %37, 1024, !dbg !38
  br i1 %38, label %39, label %4, !dbg !38, !llvm.loop !43

39:                                               ; preds = %4
  ret void, !dbg !45
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @_Z12n15_odd_trips(i16 noundef signext %0) local_unnamed_addr #2 !dbg !46 {
  %2 = load <16 x i16>, ptr @n15_odd, align 32, !dbg !47, !tbaa !48
  %3 = insertelement <16 x i16> poison, i16 %0, i64 0, !dbg !50
  %4 = shufflevector <16 x i16> %3, <16 x i16> poison, <16 x i32> zeroinitializer, !dbg !50
  %5 = mul <16 x i16> %2, %4, !dbg !50
  %6 = add <16 x i16> %5, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>, !dbg !51
  store <16 x i16> %6, ptr @n15_odd, align 32, !dbg !52, !tbaa !48
  %7 = load <16 x i16>, ptr getelementptr inbounds ([37 x i16], ptr @n15_odd, i64 0, i64 16), align 32, !dbg !47, !tbaa !48
  %8 = mul <16 x i16> %7, %4, !dbg !50
  %9 = add <16 x i16> %8, <i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1, i16 1>, !dbg !51
  store <16 x i16> %9, ptr getelementptr inbounds ([37 x i16], ptr @n15_odd, i64 0, i64 16), align 32, !dbg !52, !tbaa !48
  %10 = load <4 x i16>, ptr getelementptr inbounds ([37 x i16], ptr @n15_odd, i64 0, i64 32), align 32, !dbg !47, !tbaa !48
  %11 = insertelement <4 x i16> poison, i16 %0, i64 0, !dbg !50
  %12 = shufflevector <4 x i16> %11, <4 x i16> poison, <4 x i32> zeroinitializer, !dbg !50
  %13 = mul <4 x i16> %10, %12, !dbg !50
  %14 = add <4 x i16> %13, <i16 1, i16 1, i16 1, i16 1>, !dbg !51
  store <4 x i16> %14, ptr getelementptr inbounds ([37 x i16], ptr @n15_odd, i64 0, i64 32), align 32, !dbg !52, !tbaa !48
  %15 = load i16, ptr getelementptr inbounds ([37 x i16], ptr @n15_odd, i64 0, i64 36), align 8, !dbg !47, !tbaa !48
  %16 = mul i16 %15, %0, !dbg !50
  %17 = add i16 %16, 1, !dbg !51
  store i16 %17, ptr getelementptr inbounds ([37 x i16], ptr @n15_odd, i64 0, i64 36), align 8, !dbg !52, !tbaa !48
  ret void, !dbg !53
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @_Z12n15_vec8_addRK7N15Vec8S1_(ptr dead_on_unwind noalias nocapture writable writeonly sret(%struct.N15Vec8) align 32 %0, ptr nocapture noundef nonnull readonly align 32 dereferenceable(32) %1, ptr nocapture noundef nonnull readonly align 32 dereferenceable(32) %2) local_unnamed_addr #3 !dbg !54 {
  %4 = load <8 x float>, ptr %1, align 32, !dbg !55, !tbaa !41
  %5 = load <8 x float>, ptr %2, align 32, !dbg !56, !tbaa !41
  %6 = fadd <8 x float> %4, %5, !dbg !57
  store <8 x float> %6, ptr %0, align 32, !dbg !58, !tbaa !41
  ret void, !dbg !59
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @_Z15n15_local_arrayPh(ptr nocapture noundef writeonly %0) local_unnamed_addr #4 !dbg !60 {
  store <32 x i8> <i8 -67, i8 -71, i8 -79, i8 -67, i8 -67, i8 -95, i8 -71, i8 -67, i8 -67, i8 -71, i8 -127, i8 -67, i8 -67, i8 -79, i8 -71, i8 -67, i8 -67, i8 -71, i8 -79, i8 -67, i8 -67, i8 65, i8 57, i8 61, i8 61, i8 57, i8 33, i8 61, i8 61, i8 49, i8 57, i8 61>, ptr %0, align 1, !dbg !61, !tbaa !62
  %2 = getelementptr inbounds i8, ptr %0, i64 32, !dbg !63
  store <32 x i8> <i8 61, i8 57, i8 49, i8 61, i8 61, i8 33, i8 57, i8 61, i8 61, i8 57, i8 65, i8 -67, i8 -67, i8 -79, i8 -71, i8 -67, i8 -67, i8 -71, i8 -79, i8 -67, i8 -67, i8 -127, i8 -71, i8 -67, i8 -67, i8 -71, i8 -95, i8 -67, i8 -67, i8 -79, i8 -71, i8 -67>, ptr %2, align 1, !dbg !61, !tbaa !62
  ret void, !dbg !64
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite, inaccessiblemem: write) uwtable
define dso_local void @_Z18n15_assume_alignedPdi(ptr noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !65 {
  call void @llvm.assume(i1 true) [ "align"(ptr %0, i64 64) ], !dbg !66
  %3 = icmp sgt i32 %1, 0, !dbg !67
  br i1 %3, label %4, label %20, !dbg !68

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !67
  %6 = icmp ult i32 %1, 4, !dbg !68
  br i1 %6, label %18, label %7, !dbg !68

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !68
  br label %9, !dbg !68

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %14, %9 ], !dbg !69
  %11 = getelementptr inbounds double, ptr %0, i64 %10, !dbg !70
  %12 = load <4 x double>, ptr %11, align 32, !dbg !70, !tbaa !71
  %13 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %12, <4 x double> <double 2.000000e+00, double 2.000000e+00, double 2.000000e+00, double 2.000000e+00>, <4 x double> <double 1.000000e+00, double 1.000000e+00, double 1.000000e+00, double 1.000000e+00>), !dbg !73
  store <4 x double> %13, ptr %11, align 32, !dbg !74, !tbaa !71
  %14 = add nuw i64 %10, 4, !dbg !69
  %15 = icmp eq i64 %14, %8, !dbg !69
  br i1 %15, label %16, label %9, !dbg !69, !llvm.loop !75

16:                                               ; preds = %9
  %17 = icmp eq i64 %8, %5, !dbg !68
  br i1 %17, label %20, label %18, !dbg !68

18:                                               ; preds = %4, %16
  %19 = phi i64 [ 0, %4 ], [ %8, %16 ]
  br label %21, !dbg !68

20:                                               ; preds = %21, %16, %2
  ret void, !dbg !77

21:                                               ; preds = %18, %21
  %22 = phi i64 [ %26, %21 ], [ %19, %18 ]
  %23 = getelementptr inbounds double, ptr %0, i64 %22, !dbg !70
  %24 = load double, ptr %23, align 8, !dbg !70, !tbaa !71
  %25 = tail call double @llvm.fmuladd.f64(double %24, double 2.000000e+00, double 1.000000e+00), !dbg !73
  store double %25, ptr %23, align 8, !dbg !74, !tbaa !71
  %26 = add nuw nsw i64 %22, 1, !dbg !69
  %27 = icmp eq i64 %26, %5, !dbg !67
  br i1 %27, label %20, label %21, !dbg !68, !llvm.loop !78
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #8

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite, inaccessiblemem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #7 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n15_fixed_trip_aligned.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n15_add_global", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 13, column: 3, scope: !8)
!12 = !DILocation(line: 13, column: 28, scope: !8)
!13 = !DILocation(line: 13, column: 44, scope: !8)
!14 = !{!15, !15, i64 0}
!15 = !{!"int", !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 13, column: 55, scope: !8)
!19 = !DILocation(line: 13, column: 53, scope: !8)
!20 = !DILocation(line: 13, column: 33, scope: !8)
!21 = !DILocation(line: 13, column: 42, scope: !8)
!22 = distinct !{!22, !11, !23, !24, !25, !26}
!23 = !DILocation(line: 13, column: 62, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = !DILocation(line: 14, column: 1, scope: !8)
!28 = distinct !DISubprogram(name: "n15_sum_global", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 18, column: 3, scope: !28)
!30 = !DILocation(line: 18, column: 28, scope: !28)
!31 = !DILocation(line: 18, column: 38, scope: !28)
!32 = !DILocation(line: 18, column: 35, scope: !28)
!33 = distinct !{!33, !29, !34, !24, !25, !26}
!34 = !DILocation(line: 18, column: 45, scope: !28)
!35 = !DILocation(line: 19, column: 3, scope: !28)
!36 = distinct !DISubprogram(name: "n15_scale_f", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DILocation(line: 23, column: 3, scope: !36)
!38 = !DILocation(line: 23, column: 28, scope: !36)
!39 = !DILocation(line: 23, column: 33, scope: !36)
!40 = !DILocation(line: 23, column: 42, scope: !36)
!41 = !{!42, !42, i64 0}
!42 = !{!"float", !16, i64 0}
!43 = distinct !{!43, !37, !44, !24, !25, !26}
!44 = !DILocation(line: 23, column: 45, scope: !36)
!45 = !DILocation(line: 24, column: 1, scope: !36)
!46 = distinct !DISubprogram(name: "n15_odd_trip", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 28, column: 53, scope: !46)
!48 = !{!49, !49, i64 0}
!49 = !{!"short", !16, i64 0}
!50 = !DILocation(line: 28, column: 64, scope: !46)
!51 = !DILocation(line: 28, column: 68, scope: !46)
!52 = !DILocation(line: 28, column: 43, scope: !46)
!53 = !DILocation(line: 29, column: 1, scope: !46)
!54 = distinct !DISubprogram(name: "n15_vec8_add", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DILocation(line: 35, column: 40, scope: !54)
!56 = !DILocation(line: 35, column: 49, scope: !54)
!57 = !DILocation(line: 35, column: 47, scope: !54)
!58 = !DILocation(line: 35, column: 38, scope: !54)
!59 = !DILocation(line: 36, column: 3, scope: !54)
!60 = distinct !DISubprogram(name: "n15_local_array", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = !DILocation(line: 42, column: 39, scope: !60)
!62 = !{!16, !16, i64 0}
!63 = !DILocation(line: 42, column: 32, scope: !60)
!64 = !DILocation(line: 43, column: 1, scope: !60)
!65 = distinct !DISubprogram(name: "n15_assume_aligned", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = !DILocation(line: 46, column: 37, scope: !65)
!67 = !DILocation(line: 47, column: 21, scope: !65)
!68 = !DILocation(line: 47, column: 3, scope: !65)
!69 = !DILocation(line: 47, column: 26, scope: !65)
!70 = !DILocation(line: 47, column: 38, scope: !65)
!71 = !{!72, !72, i64 0}
!72 = !{!"double", !16, i64 0}
!73 = !DILocation(line: 47, column: 49, scope: !65)
!74 = !DILocation(line: 47, column: 36, scope: !65)
!75 = distinct !{!75, !68, !76, !24, !25, !26}
!76 = !DILocation(line: 47, column: 51, scope: !65)
!77 = !DILocation(line: 48, column: 1, scope: !65)
!78 = distinct !{!78, !68, !76, !24, !26, !25}
