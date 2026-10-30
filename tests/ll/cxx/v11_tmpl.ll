; ModuleID = 'v11_tmpl.cpp'
source_filename = "v11_tmpl.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z4hsumIfLm32EET_RKNSt3__15arrayIS0_XT0_EEE = comdat any

$_Z4hsumIiLm100EET_RKNSt3__15arrayIS0_XT0_EEE = comdat any

$_Z4axpyIdEvPT_PKS0_S0_i = comdat any

$_Z4axpyIsEvPT_PKS0_S0_i = comdat any

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef float @_Z4hsumIfLm32EET_RKNSt3__15arrayIS0_XT0_EEE(ptr noundef nonnull align 4 dereferenceable(128) %0) local_unnamed_addr #0 comdat !dbg !8 {
  %2 = load float, ptr %0, align 4, !dbg !11, !tbaa !12
  %3 = fadd float %2, 0.000000e+00, !dbg !16
  %4 = getelementptr inbounds i8, ptr %0, i64 4, !dbg !11
  %5 = load float, ptr %4, align 4, !dbg !11, !tbaa !12
  %6 = fadd float %3, %5, !dbg !16
  %7 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !11
  %8 = load float, ptr %7, align 4, !dbg !11, !tbaa !12
  %9 = fadd float %6, %8, !dbg !16
  %10 = getelementptr inbounds i8, ptr %0, i64 12, !dbg !11
  %11 = load float, ptr %10, align 4, !dbg !11, !tbaa !12
  %12 = fadd float %9, %11, !dbg !16
  %13 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !11
  %14 = load float, ptr %13, align 4, !dbg !11, !tbaa !12
  %15 = fadd float %12, %14, !dbg !16
  %16 = getelementptr inbounds i8, ptr %0, i64 20, !dbg !11
  %17 = load float, ptr %16, align 4, !dbg !11, !tbaa !12
  %18 = fadd float %15, %17, !dbg !16
  %19 = getelementptr inbounds i8, ptr %0, i64 24, !dbg !11
  %20 = load float, ptr %19, align 4, !dbg !11, !tbaa !12
  %21 = fadd float %18, %20, !dbg !16
  %22 = getelementptr inbounds i8, ptr %0, i64 28, !dbg !11
  %23 = load float, ptr %22, align 4, !dbg !11, !tbaa !12
  %24 = fadd float %21, %23, !dbg !16
  %25 = getelementptr inbounds i8, ptr %0, i64 32, !dbg !11
  %26 = load float, ptr %25, align 4, !dbg !11, !tbaa !12
  %27 = fadd float %24, %26, !dbg !16
  %28 = getelementptr inbounds i8, ptr %0, i64 36, !dbg !11
  %29 = load float, ptr %28, align 4, !dbg !11, !tbaa !12
  %30 = fadd float %27, %29, !dbg !16
  %31 = getelementptr inbounds i8, ptr %0, i64 40, !dbg !11
  %32 = load float, ptr %31, align 4, !dbg !11, !tbaa !12
  %33 = fadd float %30, %32, !dbg !16
  %34 = getelementptr inbounds i8, ptr %0, i64 44, !dbg !11
  %35 = load float, ptr %34, align 4, !dbg !11, !tbaa !12
  %36 = fadd float %33, %35, !dbg !16
  %37 = getelementptr inbounds i8, ptr %0, i64 48, !dbg !11
  %38 = load float, ptr %37, align 4, !dbg !11, !tbaa !12
  %39 = fadd float %36, %38, !dbg !16
  %40 = getelementptr inbounds i8, ptr %0, i64 52, !dbg !11
  %41 = load float, ptr %40, align 4, !dbg !11, !tbaa !12
  %42 = fadd float %39, %41, !dbg !16
  %43 = getelementptr inbounds i8, ptr %0, i64 56, !dbg !11
  %44 = load float, ptr %43, align 4, !dbg !11, !tbaa !12
  %45 = fadd float %42, %44, !dbg !16
  %46 = getelementptr inbounds i8, ptr %0, i64 60, !dbg !11
  %47 = load float, ptr %46, align 4, !dbg !11, !tbaa !12
  %48 = fadd float %45, %47, !dbg !16
  %49 = getelementptr inbounds i8, ptr %0, i64 64, !dbg !11
  %50 = load float, ptr %49, align 4, !dbg !11, !tbaa !12
  %51 = fadd float %48, %50, !dbg !16
  %52 = getelementptr inbounds i8, ptr %0, i64 68, !dbg !11
  %53 = load float, ptr %52, align 4, !dbg !11, !tbaa !12
  %54 = fadd float %51, %53, !dbg !16
  %55 = getelementptr inbounds i8, ptr %0, i64 72, !dbg !11
  %56 = load float, ptr %55, align 4, !dbg !11, !tbaa !12
  %57 = fadd float %54, %56, !dbg !16
  %58 = getelementptr inbounds i8, ptr %0, i64 76, !dbg !11
  %59 = load float, ptr %58, align 4, !dbg !11, !tbaa !12
  %60 = fadd float %57, %59, !dbg !16
  %61 = getelementptr inbounds i8, ptr %0, i64 80, !dbg !11
  %62 = load float, ptr %61, align 4, !dbg !11, !tbaa !12
  %63 = fadd float %60, %62, !dbg !16
  %64 = getelementptr inbounds i8, ptr %0, i64 84, !dbg !11
  %65 = load float, ptr %64, align 4, !dbg !11, !tbaa !12
  %66 = fadd float %63, %65, !dbg !16
  %67 = getelementptr inbounds i8, ptr %0, i64 88, !dbg !11
  %68 = load float, ptr %67, align 4, !dbg !11, !tbaa !12
  %69 = fadd float %66, %68, !dbg !16
  %70 = getelementptr inbounds i8, ptr %0, i64 92, !dbg !11
  %71 = load float, ptr %70, align 4, !dbg !11, !tbaa !12
  %72 = fadd float %69, %71, !dbg !16
  %73 = getelementptr inbounds i8, ptr %0, i64 96, !dbg !11
  %74 = load float, ptr %73, align 4, !dbg !11, !tbaa !12
  %75 = fadd float %72, %74, !dbg !16
  %76 = getelementptr inbounds i8, ptr %0, i64 100, !dbg !11
  %77 = load float, ptr %76, align 4, !dbg !11, !tbaa !12
  %78 = fadd float %75, %77, !dbg !16
  %79 = getelementptr inbounds i8, ptr %0, i64 104, !dbg !11
  %80 = load float, ptr %79, align 4, !dbg !11, !tbaa !12
  %81 = fadd float %78, %80, !dbg !16
  %82 = getelementptr inbounds i8, ptr %0, i64 108, !dbg !11
  %83 = load float, ptr %82, align 4, !dbg !11, !tbaa !12
  %84 = fadd float %81, %83, !dbg !16
  %85 = getelementptr inbounds i8, ptr %0, i64 112, !dbg !11
  %86 = load float, ptr %85, align 4, !dbg !11, !tbaa !12
  %87 = fadd float %84, %86, !dbg !16
  %88 = getelementptr inbounds i8, ptr %0, i64 116, !dbg !11
  %89 = load float, ptr %88, align 4, !dbg !11, !tbaa !12
  %90 = fadd float %87, %89, !dbg !16
  %91 = getelementptr inbounds i8, ptr %0, i64 120, !dbg !11
  %92 = load float, ptr %91, align 4, !dbg !11, !tbaa !12
  %93 = fadd float %90, %92, !dbg !16
  %94 = getelementptr inbounds i8, ptr %0, i64 124, !dbg !11
  %95 = load float, ptr %94, align 4, !dbg !11, !tbaa !12
  %96 = fadd float %93, %95, !dbg !16
  ret float %96, !dbg !17
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i32 @_Z4hsumIiLm100EET_RKNSt3__15arrayIS0_XT0_EEE(ptr noundef nonnull align 4 dereferenceable(400) %0) local_unnamed_addr #0 comdat !dbg !18 {
  %2 = getelementptr inbounds i8, ptr %0, i64 352, !dbg !19
  %3 = load <8 x i32>, ptr %2, align 4, !dbg !19, !tbaa !20
  %4 = getelementptr inbounds i8, ptr %0, i64 320, !dbg !19
  %5 = load <8 x i32>, ptr %4, align 4, !dbg !19, !tbaa !20
  %6 = getelementptr inbounds i8, ptr %0, i64 288, !dbg !19
  %7 = load <8 x i32>, ptr %6, align 4, !dbg !19, !tbaa !20
  %8 = getelementptr inbounds i8, ptr %0, i64 256, !dbg !19
  %9 = load <8 x i32>, ptr %8, align 4, !dbg !19, !tbaa !20
  %10 = getelementptr inbounds i8, ptr %0, i64 224, !dbg !19
  %11 = load <8 x i32>, ptr %10, align 4, !dbg !19, !tbaa !20
  %12 = getelementptr inbounds i8, ptr %0, i64 192, !dbg !19
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !19, !tbaa !20
  %14 = getelementptr inbounds i8, ptr %0, i64 160, !dbg !19
  %15 = load <8 x i32>, ptr %14, align 4, !dbg !19, !tbaa !20
  %16 = getelementptr inbounds i8, ptr %0, i64 128, !dbg !19
  %17 = load <8 x i32>, ptr %16, align 4, !dbg !19, !tbaa !20
  %18 = getelementptr inbounds i8, ptr %0, i64 96, !dbg !19
  %19 = load <8 x i32>, ptr %18, align 4, !dbg !19, !tbaa !20
  %20 = getelementptr inbounds i8, ptr %0, i64 64, !dbg !19
  %21 = load <8 x i32>, ptr %20, align 4, !dbg !19, !tbaa !20
  %22 = getelementptr inbounds i8, ptr %0, i64 32, !dbg !19
  %23 = load <8 x i32>, ptr %22, align 4, !dbg !19, !tbaa !20
  %24 = load <8 x i32>, ptr %0, align 4, !dbg !19, !tbaa !20
  %25 = add <8 x i32> %23, %24, !dbg !22
  %26 = add <8 x i32> %21, %25, !dbg !22
  %27 = add <8 x i32> %19, %26, !dbg !22
  %28 = add <8 x i32> %17, %27, !dbg !22
  %29 = add <8 x i32> %15, %28, !dbg !22
  %30 = add <8 x i32> %13, %29, !dbg !22
  %31 = add <8 x i32> %11, %30, !dbg !22
  %32 = add <8 x i32> %9, %31, !dbg !22
  %33 = add <8 x i32> %7, %32, !dbg !22
  %34 = add <8 x i32> %5, %33, !dbg !22
  %35 = add <8 x i32> %3, %34, !dbg !22
  %36 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %35), !dbg !19
  %37 = getelementptr inbounds i8, ptr %0, i64 384, !dbg !19
  %38 = load i32, ptr %37, align 4, !dbg !19, !tbaa !20
  %39 = add nsw i32 %38, %36, !dbg !22
  %40 = getelementptr inbounds i8, ptr %0, i64 388, !dbg !19
  %41 = load i32, ptr %40, align 4, !dbg !19, !tbaa !20
  %42 = add nsw i32 %41, %39, !dbg !22
  %43 = getelementptr inbounds i8, ptr %0, i64 392, !dbg !19
  %44 = load i32, ptr %43, align 4, !dbg !19, !tbaa !20
  %45 = add nsw i32 %44, %42, !dbg !22
  %46 = getelementptr inbounds i8, ptr %0, i64 396, !dbg !19
  %47 = load i32, ptr %46, align 4, !dbg !19, !tbaa !20
  %48 = add nsw i32 %47, %45, !dbg !22
  ret i32 %48, !dbg !23
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z4axpyIdEvPT_PKS0_S0_i(ptr noalias noundef %0, ptr noundef %1, double noundef %2, i32 noundef %3) local_unnamed_addr #0 comdat !dbg !24 {
  %5 = icmp sgt i32 %3, 0, !dbg !25
  br i1 %5, label %6, label %26, !dbg !26

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !25
  %8 = icmp ult i32 %3, 4, !dbg !26
  br i1 %8, label %24, label %9, !dbg !26

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483644, !dbg !26
  %11 = insertelement <4 x double> poison, double %2, i64 0, !dbg !26
  %12 = shufflevector <4 x double> %11, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !26
  br label %13, !dbg !26

13:                                               ; preds = %13, %9
  %14 = phi i64 [ 0, %9 ], [ %20, %13 ], !dbg !27
  %15 = getelementptr inbounds double, ptr %1, i64 %14, !dbg !28
  %16 = load <4 x double>, ptr %15, align 8, !dbg !28, !tbaa !29
  %17 = getelementptr inbounds double, ptr %0, i64 %14, !dbg !31
  %18 = load <4 x double>, ptr %17, align 8, !dbg !32, !tbaa !29
  %19 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %12, <4 x double> %16, <4 x double> %18), !dbg !32
  store <4 x double> %19, ptr %17, align 8, !dbg !32, !tbaa !29
  %20 = add nuw i64 %14, 4, !dbg !27
  %21 = icmp eq i64 %20, %10, !dbg !27
  br i1 %21, label %22, label %13, !dbg !27, !llvm.loop !33

22:                                               ; preds = %13
  %23 = icmp eq i64 %10, %7, !dbg !26
  br i1 %23, label %26, label %24, !dbg !26

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !26

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !38

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %34, %27 ], [ %25, %24 ]
  %29 = getelementptr inbounds double, ptr %1, i64 %28, !dbg !28
  %30 = load double, ptr %29, align 8, !dbg !28, !tbaa !29
  %31 = getelementptr inbounds double, ptr %0, i64 %28, !dbg !31
  %32 = load double, ptr %31, align 8, !dbg !32, !tbaa !29
  %33 = tail call double @llvm.fmuladd.f64(double %2, double %30, double %32), !dbg !32
  store double %33, ptr %31, align 8, !dbg !32, !tbaa !29
  %34 = add nuw nsw i64 %28, 1, !dbg !27
  %35 = icmp eq i64 %34, %7, !dbg !25
  br i1 %35, label %26, label %27, !dbg !26, !llvm.loop !39
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #1

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_Z4axpyIsEvPT_PKS0_S0_i(ptr noalias noundef %0, ptr noundef %1, i16 noundef signext %2, i32 noundef %3) local_unnamed_addr #0 comdat !dbg !40 {
  %5 = icmp sgt i32 %3, 0, !dbg !41
  br i1 %5, label %6, label %49, !dbg !42

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !41
  %8 = icmp ult i32 %3, 8, !dbg !42
  br i1 %8, label %47, label %9, !dbg !42

9:                                                ; preds = %6
  %10 = icmp ult i32 %3, 16, !dbg !42
  br i1 %10, label %30, label %11, !dbg !42

11:                                               ; preds = %9
  %12 = and i64 %7, 2147483632, !dbg !42
  %13 = insertelement <16 x i16> poison, i16 %2, i64 0, !dbg !42
  %14 = shufflevector <16 x i16> %13, <16 x i16> poison, <16 x i32> zeroinitializer, !dbg !42
  br label %15, !dbg !42

15:                                               ; preds = %15, %11
  %16 = phi i64 [ 0, %11 ], [ %23, %15 ], !dbg !43
  %17 = getelementptr inbounds i16, ptr %1, i64 %16, !dbg !44
  %18 = load <16 x i16>, ptr %17, align 2, !dbg !44, !tbaa !45
  %19 = mul <16 x i16> %18, %14, !dbg !47
  %20 = getelementptr inbounds i16, ptr %0, i64 %16, !dbg !48
  %21 = load <16 x i16>, ptr %20, align 2, !dbg !49, !tbaa !45
  %22 = add <16 x i16> %19, %21, !dbg !49
  store <16 x i16> %22, ptr %20, align 2, !dbg !49, !tbaa !45
  %23 = add nuw i64 %16, 16, !dbg !43
  %24 = icmp eq i64 %23, %12, !dbg !43
  br i1 %24, label %25, label %15, !dbg !43, !llvm.loop !50

25:                                               ; preds = %15
  %26 = icmp eq i64 %12, %7, !dbg !42
  br i1 %26, label %49, label %27, !dbg !42

27:                                               ; preds = %25
  %28 = and i64 %7, 8, !dbg !42
  %29 = icmp eq i64 %28, 0, !dbg !42
  br i1 %29, label %47, label %30, !dbg !42

30:                                               ; preds = %9, %27
  %31 = phi i64 [ %12, %27 ], [ 0, %9 ]
  %32 = and i64 %7, 2147483640, !dbg !42
  %33 = insertelement <8 x i16> poison, i16 %2, i64 0, !dbg !42
  %34 = shufflevector <8 x i16> %33, <8 x i16> poison, <8 x i32> zeroinitializer, !dbg !42
  br label %35, !dbg !42

35:                                               ; preds = %35, %30
  %36 = phi i64 [ %31, %30 ], [ %43, %35 ], !dbg !43
  %37 = getelementptr inbounds i16, ptr %1, i64 %36, !dbg !44
  %38 = load <8 x i16>, ptr %37, align 2, !dbg !44, !tbaa !45
  %39 = mul <8 x i16> %38, %34, !dbg !47
  %40 = getelementptr inbounds i16, ptr %0, i64 %36, !dbg !48
  %41 = load <8 x i16>, ptr %40, align 2, !dbg !49, !tbaa !45
  %42 = add <8 x i16> %39, %41, !dbg !49
  store <8 x i16> %42, ptr %40, align 2, !dbg !49, !tbaa !45
  %43 = add nuw i64 %36, 8, !dbg !43
  %44 = icmp eq i64 %43, %32, !dbg !43
  br i1 %44, label %45, label %35, !dbg !43, !llvm.loop !52

45:                                               ; preds = %35
  %46 = icmp eq i64 %32, %7, !dbg !42
  br i1 %46, label %49, label %47, !dbg !42

47:                                               ; preds = %6, %27, %45
  %48 = phi i64 [ 0, %6 ], [ %12, %27 ], [ %32, %45 ]
  br label %50, !dbg !42

49:                                               ; preds = %50, %25, %45, %4
  ret void, !dbg !53

50:                                               ; preds = %47, %50
  %51 = phi i64 [ %58, %50 ], [ %48, %47 ]
  %52 = getelementptr inbounds i16, ptr %1, i64 %51, !dbg !44
  %53 = load i16, ptr %52, align 2, !dbg !44, !tbaa !45
  %54 = mul i16 %53, %2, !dbg !47
  %55 = getelementptr inbounds i16, ptr %0, i64 %51, !dbg !48
  %56 = load i16, ptr %55, align 2, !dbg !49, !tbaa !45
  %57 = add i16 %54, %56, !dbg !49
  store i16 %57, ptr %55, align 2, !dbg !49, !tbaa !45
  %58 = add nuw nsw i64 %51, 1, !dbg !43
  %59 = icmp eq i64 %58, %7, !dbg !41
  br i1 %59, label %49, label %50, !dbg !42, !llvm.loop !54
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #2

attributes #0 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v11_tmpl.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "hsum<float, 32UL>", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 90, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"float", !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !DILocation(line: 3, column: 97, scope: !8)
!17 = !DILocation(line: 3, column: 103, scope: !8)
!18 = distinct !DISubprogram(name: "hsum<int, 100UL>", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = !DILocation(line: 3, column: 90, scope: !18)
!20 = !{!21, !21, i64 0}
!21 = !{!"int", !14, i64 0}
!22 = !DILocation(line: 3, column: 97, scope: !18)
!23 = !DILocation(line: 3, column: 103, scope: !18)
!24 = distinct !DISubprogram(name: "axpy<double>", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DILocation(line: 4, column: 91, scope: !24)
!26 = !DILocation(line: 4, column: 73, scope: !24)
!27 = !DILocation(line: 4, column: 96, scope: !24)
!28 = !DILocation(line: 4, column: 113, scope: !24)
!29 = !{!30, !30, i64 0}
!30 = !{!"double", !14, i64 0}
!31 = !DILocation(line: 4, column: 101, scope: !24)
!32 = !DILocation(line: 4, column: 106, scope: !24)
!33 = distinct !{!33, !26, !34, !35, !36, !37}
!34 = !DILocation(line: 4, column: 116, scope: !24)
!35 = !{!"llvm.loop.mustprogress"}
!36 = !{!"llvm.loop.isvectorized", i32 1}
!37 = !{!"llvm.loop.unroll.runtime.disable"}
!38 = !DILocation(line: 4, column: 119, scope: !24)
!39 = distinct !{!39, !26, !34, !35, !37, !36}
!40 = distinct !DISubprogram(name: "axpy<short>", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = !DILocation(line: 4, column: 91, scope: !40)
!42 = !DILocation(line: 4, column: 73, scope: !40)
!43 = !DILocation(line: 4, column: 96, scope: !40)
!44 = !DILocation(line: 4, column: 113, scope: !40)
!45 = !{!46, !46, i64 0}
!46 = !{!"short", !14, i64 0}
!47 = !DILocation(line: 4, column: 111, scope: !40)
!48 = !DILocation(line: 4, column: 101, scope: !40)
!49 = !DILocation(line: 4, column: 106, scope: !40)
!50 = distinct !{!50, !42, !51, !35, !36, !37}
!51 = !DILocation(line: 4, column: 116, scope: !40)
!52 = distinct !{!52, !42, !51, !35, !36, !37}
!53 = !DILocation(line: 4, column: 119, scope: !40)
!54 = distinct !{!54, !42, !51, !35, !37, !36}
