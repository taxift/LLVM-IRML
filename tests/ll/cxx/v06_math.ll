; ModuleID = 'v06_math.cpp'
source_filename = "v06_math.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z5vsqrtPfPKfi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %22, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = icmp ult i32 %2, 8, !dbg !12
  br i1 %7, label %20, label %8, !dbg !12

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !12
  br label %10, !dbg !12

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !13
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !14
  %13 = load <8 x float>, ptr %12, align 4, !dbg !14, !tbaa !15
  %14 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %13), !dbg !19
  %15 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !23
  store <8 x float> %14, ptr %15, align 4, !dbg !24, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !13
  %17 = icmp eq i64 %16, %9, !dbg !13
  br i1 %17, label %18, label %10, !dbg !13, !llvm.loop !25

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !12
  br i1 %19, label %22, label %20, !dbg !12

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !12

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !30

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !14
  %26 = load float, ptr %25, align 4, !dbg !14, !tbaa !15
  %27 = tail call noundef float @llvm.sqrt.f32(float %26), !dbg !19
  %28 = getelementptr inbounds float, ptr %0, i64 %24, !dbg !23
  store float %27, ptr %28, align 4, !dbg !24, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !13
  %30 = icmp eq i64 %29, %6, !dbg !11
  br i1 %30, label %22, label %23, !dbg !12, !llvm.loop !31
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z5vfabsPdPKdi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !32 {
  %4 = icmp sgt i32 %2, 0, !dbg !33
  br i1 %4, label %5, label %22, !dbg !34

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !33
  %7 = icmp ult i32 %2, 4, !dbg !34
  br i1 %7, label %20, label %8, !dbg !34

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !34
  br label %10, !dbg !34

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !35
  %12 = getelementptr inbounds double, ptr %1, i64 %11, !dbg !36
  %13 = load <4 x double>, ptr %12, align 8, !dbg !36, !tbaa !37
  %14 = tail call <4 x double> @llvm.fabs.v4f64(<4 x double> %13), !dbg !39
  %15 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !40
  store <4 x double> %14, ptr %15, align 8, !dbg !41, !tbaa !37
  %16 = add nuw i64 %11, 4, !dbg !35
  %17 = icmp eq i64 %16, %9, !dbg !35
  br i1 %17, label %18, label %10, !dbg !35, !llvm.loop !42

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !34
  br i1 %19, label %22, label %20, !dbg !34

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !34

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !44

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds double, ptr %1, i64 %24, !dbg !36
  %26 = load double, ptr %25, align 8, !dbg !36, !tbaa !37
  %27 = tail call double @llvm.fabs.f64(double %26), !dbg !39
  %28 = getelementptr inbounds double, ptr %0, i64 %24, !dbg !40
  store double %27, ptr %28, align 8, !dbg !41, !tbaa !37
  %29 = add nuw nsw i64 %24, 1, !dbg !35
  %30 = icmp eq i64 %29, %6, !dbg !33
  br i1 %30, label %22, label %23, !dbg !34, !llvm.loop !45
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z4vfmaPfPKfS1_i(ptr noalias nocapture noundef %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !46 {
  %5 = icmp sgt i32 %3, 0, !dbg !47
  br i1 %5, label %6, label %26, !dbg !48

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !47
  %8 = icmp ult i32 %3, 8, !dbg !48
  br i1 %8, label %24, label %9, !dbg !48

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !48
  br label %11, !dbg !48

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %20, %11 ], !dbg !49
  %13 = getelementptr inbounds float, ptr %1, i64 %12, !dbg !50
  %14 = load <8 x float>, ptr %13, align 4, !dbg !50, !tbaa !15
  %15 = getelementptr inbounds float, ptr %2, i64 %12, !dbg !51
  %16 = load <8 x float>, ptr %15, align 4, !dbg !51, !tbaa !15
  %17 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !52
  %18 = load <8 x float>, ptr %17, align 4, !dbg !52, !tbaa !15
  %19 = tail call <8 x float> @llvm.fma.v8f32(<8 x float> %14, <8 x float> %16, <8 x float> %18), !dbg !53
  store <8 x float> %19, ptr %17, align 4, !dbg !57, !tbaa !15
  %20 = add nuw i64 %12, 8, !dbg !49
  %21 = icmp eq i64 %20, %10, !dbg !49
  br i1 %21, label %22, label %11, !dbg !49, !llvm.loop !58

22:                                               ; preds = %11
  %23 = icmp eq i64 %10, %7, !dbg !48
  br i1 %23, label %26, label %24, !dbg !48

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !48

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !60

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %36, %27 ], [ %25, %24 ]
  %29 = getelementptr inbounds float, ptr %1, i64 %28, !dbg !50
  %30 = load float, ptr %29, align 4, !dbg !50, !tbaa !15
  %31 = getelementptr inbounds float, ptr %2, i64 %28, !dbg !51
  %32 = load float, ptr %31, align 4, !dbg !51, !tbaa !15
  %33 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !52
  %34 = load float, ptr %33, align 4, !dbg !52, !tbaa !15
  %35 = tail call noundef float @llvm.fma.f32(float %30, float %32, float %34), !dbg !53
  store float %35, ptr %33, align 4, !dbg !57, !tbaa !15
  %36 = add nuw nsw i64 %28, 1, !dbg !49
  %37 = icmp eq i64 %36, %7, !dbg !47
  br i1 %37, label %26, label %27, !dbg !48, !llvm.loop !61
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z6vfloorPfPKfi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !62 {
  %4 = icmp sgt i32 %2, 0, !dbg !63
  br i1 %4, label %5, label %24, !dbg !64

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !63
  %7 = icmp ult i32 %2, 8, !dbg !64
  br i1 %7, label %22, label %8, !dbg !64

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !64
  br label %10, !dbg !64

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %18, %10 ], !dbg !65
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !66
  %13 = load <8 x float>, ptr %12, align 4, !dbg !66, !tbaa !15
  %14 = tail call <8 x float> @llvm.floor.v8f32(<8 x float> %13), !dbg !67
  %15 = tail call <8 x float> @llvm.ceil.v8f32(<8 x float> %13), !dbg !71
  %16 = fadd <8 x float> %14, %15, !dbg !74
  %17 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !75
  store <8 x float> %16, ptr %17, align 4, !dbg !76, !tbaa !15
  %18 = add nuw i64 %11, 8, !dbg !65
  %19 = icmp eq i64 %18, %9, !dbg !65
  br i1 %19, label %20, label %10, !dbg !65, !llvm.loop !77

20:                                               ; preds = %10
  %21 = icmp eq i64 %9, %6, !dbg !64
  br i1 %21, label %24, label %22, !dbg !64

22:                                               ; preds = %5, %20
  %23 = phi i64 [ 0, %5 ], [ %9, %20 ]
  br label %25, !dbg !64

24:                                               ; preds = %25, %20, %3
  ret void, !dbg !79

25:                                               ; preds = %22, %25
  %26 = phi i64 [ %33, %25 ], [ %23, %22 ]
  %27 = getelementptr inbounds float, ptr %1, i64 %26, !dbg !66
  %28 = load float, ptr %27, align 4, !dbg !66, !tbaa !15
  %29 = tail call noundef float @llvm.floor.f32(float %28), !dbg !67
  %30 = tail call noundef float @llvm.ceil.f32(float %28), !dbg !71
  %31 = fadd float %29, %30, !dbg !74
  %32 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !75
  store float %31, ptr %32, align 4, !dbg !76, !tbaa !15
  %33 = add nuw nsw i64 %26, 1, !dbg !65
  %34 = icmp eq i64 %33, %6, !dbg !63
  br i1 %34, label %24, label %25, !dbg !64, !llvm.loop !80
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z4vexpPfPKfi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !81 {
  %4 = icmp sgt i32 %2, 0, !dbg !82
  br i1 %4, label %5, label %22, !dbg !83

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !82
  %7 = icmp ult i32 %2, 8, !dbg !83
  br i1 %7, label %20, label %8, !dbg !83

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !83
  br label %10, !dbg !83

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %16, %10 ], !dbg !84
  %12 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !85
  %13 = load <8 x float>, ptr %12, align 4, !dbg !85, !tbaa !15
  %14 = tail call <8 x float> @llvm.exp.v8f32(<8 x float> %13), !dbg !86
  %15 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !90
  store <8 x float> %14, ptr %15, align 4, !dbg !91, !tbaa !15
  %16 = add nuw i64 %11, 8, !dbg !84
  %17 = icmp eq i64 %16, %9, !dbg !84
  br i1 %17, label %18, label %10, !dbg !84, !llvm.loop !92

18:                                               ; preds = %10
  %19 = icmp eq i64 %9, %6, !dbg !83
  br i1 %19, label %22, label %20, !dbg !83

20:                                               ; preds = %5, %18
  %21 = phi i64 [ 0, %5 ], [ %9, %18 ]
  br label %23, !dbg !83

22:                                               ; preds = %23, %18, %3
  ret void, !dbg !94

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %29, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !85
  %26 = load float, ptr %25, align 4, !dbg !85, !tbaa !15
  %27 = tail call noundef float @llvm.exp.f32(float %26), !dbg !86
  %28 = getelementptr inbounds float, ptr %0, i64 %24, !dbg !90
  store float %27, ptr %28, align 4, !dbg !91, !tbaa !15
  %29 = add nuw nsw i64 %24, 1, !dbg !84
  %30 = icmp eq i64 %29, %6, !dbg !82
  br i1 %30, label %22, label %23, !dbg !83, !llvm.loop !95
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z7vminmaxPdPKdS1_i(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !96 {
  %5 = icmp sgt i32 %3, 0, !dbg !97
  br i1 %5, label %6, label %27, !dbg !98

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !97
  %8 = icmp ult i32 %3, 4, !dbg !98
  br i1 %8, label %25, label %9, !dbg !98

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483644, !dbg !98
  br label %11, !dbg !98

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %21, %11 ], !dbg !99
  %13 = getelementptr inbounds double, ptr %1, i64 %12, !dbg !100
  %14 = load <4 x double>, ptr %13, align 8, !dbg !100, !tbaa !37
  %15 = getelementptr inbounds double, ptr %2, i64 %12, !dbg !101
  %16 = load <4 x double>, ptr %15, align 8, !dbg !101, !tbaa !37
  %17 = tail call <4 x double> @llvm.minnum.v4f64(<4 x double> %14, <4 x double> %16), !dbg !102
  %18 = tail call <4 x double> @llvm.maxnum.v4f64(<4 x double> %14, <4 x double> %16), !dbg !103
  %19 = fadd <4 x double> %17, %18, !dbg !104
  %20 = getelementptr inbounds double, ptr %0, i64 %12, !dbg !105
  store <4 x double> %19, ptr %20, align 8, !dbg !106, !tbaa !37
  %21 = add nuw i64 %12, 4, !dbg !99
  %22 = icmp eq i64 %21, %10, !dbg !99
  br i1 %22, label %23, label %11, !dbg !99, !llvm.loop !107

23:                                               ; preds = %11
  %24 = icmp eq i64 %10, %7, !dbg !98
  br i1 %24, label %27, label %25, !dbg !98

25:                                               ; preds = %6, %23
  %26 = phi i64 [ 0, %6 ], [ %10, %23 ]
  br label %28, !dbg !98

27:                                               ; preds = %28, %23, %4
  ret void, !dbg !109

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %38, %28 ], [ %26, %25 ]
  %30 = getelementptr inbounds double, ptr %1, i64 %29, !dbg !100
  %31 = load double, ptr %30, align 8, !dbg !100, !tbaa !37
  %32 = getelementptr inbounds double, ptr %2, i64 %29, !dbg !101
  %33 = load double, ptr %32, align 8, !dbg !101, !tbaa !37
  %34 = tail call double @llvm.minnum.f64(double %31, double %33), !dbg !102
  %35 = tail call double @llvm.maxnum.f64(double %31, double %33), !dbg !103
  %36 = fadd double %34, %35, !dbg !104
  %37 = getelementptr inbounds double, ptr %0, i64 %29, !dbg !105
  store double %36, ptr %37, align 8, !dbg !106, !tbaa !37
  %38 = add nuw nsw i64 %29, 1, !dbg !99
  %39 = icmp eq i64 %38, %7, !dbg !97
  br i1 %39, label %27, label %28, !dbg !98, !llvm.loop !110
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.minnum.f64(double, double) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.maxnum.f64(double, double) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.floor.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.ceil.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.sqrt.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fabs.v4f64(<4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fma.v8f32(<8 x float>, <8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.ceil.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.exp.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.minnum.v4f64(<4 x double>, <4 x double>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.maxnum.v4f64(<4 x double>, <4 x double>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v06_math.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "vsqrt", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 2, column: 76, scope: !8)
!12 = !DILocation(line: 2, column: 58, scope: !8)
!13 = !DILocation(line: 2, column: 81, scope: !8)
!14 = !DILocation(line: 2, column: 103, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"float", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 26, column: 71, scope: !20, inlinedAt: !22)
!20 = distinct !DISubprogram(name: "sqrt", scope: !21, file: !21, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/roots.h", directory: "")
!22 = distinct !DILocation(line: 2, column: 93, scope: !8)
!23 = !DILocation(line: 2, column: 86, scope: !8)
!24 = !DILocation(line: 2, column: 91, scope: !8)
!25 = distinct !{!25, !12, !26, !27, !28, !29}
!26 = !DILocation(line: 2, column: 107, scope: !8)
!27 = !{!"llvm.loop.mustprogress"}
!28 = !{!"llvm.loop.isvectorized", i32 1}
!29 = !{!"llvm.loop.unroll.runtime.disable"}
!30 = !DILocation(line: 2, column: 110, scope: !8)
!31 = distinct !{!31, !12, !26, !27, !29, !28}
!32 = distinct !DISubprogram(name: "vfabs", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DILocation(line: 3, column: 78, scope: !32)
!34 = !DILocation(line: 3, column: 60, scope: !32)
!35 = !DILocation(line: 3, column: 83, scope: !32)
!36 = !DILocation(line: 3, column: 105, scope: !32)
!37 = !{!38, !38, i64 0}
!38 = !{!"double", !17, i64 0}
!39 = !DILocation(line: 3, column: 95, scope: !32)
!40 = !DILocation(line: 3, column: 88, scope: !32)
!41 = !DILocation(line: 3, column: 93, scope: !32)
!42 = distinct !{!42, !34, !43, !27, !28, !29}
!43 = !DILocation(line: 3, column: 109, scope: !32)
!44 = !DILocation(line: 3, column: 112, scope: !32)
!45 = distinct !{!45, !34, !43, !27, !29, !28}
!46 = distinct !DISubprogram(name: "vfma", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 4, column: 91, scope: !46)
!48 = !DILocation(line: 4, column: 73, scope: !46)
!49 = !DILocation(line: 4, column: 96, scope: !46)
!50 = !DILocation(line: 4, column: 117, scope: !46)
!51 = !DILocation(line: 4, column: 123, scope: !46)
!52 = !DILocation(line: 4, column: 129, scope: !46)
!53 = !DILocation(line: 27, column: 10, scope: !54, inlinedAt: !56)
!54 = distinct !DISubprogram(name: "fma", scope: !55, file: !55, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/fma.h", directory: "")
!56 = distinct !DILocation(line: 4, column: 108, scope: !46)
!57 = !DILocation(line: 4, column: 106, scope: !46)
!58 = distinct !{!58, !48, !59, !27, !28, !29}
!59 = !DILocation(line: 4, column: 133, scope: !46)
!60 = !DILocation(line: 4, column: 136, scope: !46)
!61 = distinct !{!61, !48, !59, !27, !29, !28}
!62 = distinct !DISubprogram(name: "vfloor", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 5, column: 77, scope: !62)
!64 = !DILocation(line: 5, column: 59, scope: !62)
!65 = !DILocation(line: 5, column: 82, scope: !62)
!66 = !DILocation(line: 5, column: 105, scope: !62)
!67 = !DILocation(line: 47, column: 94, scope: !68, inlinedAt: !70)
!68 = distinct !DISubprogram(name: "floor", scope: !69, file: !69, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/rounding_functions.h", directory: "")
!70 = distinct !DILocation(line: 5, column: 94, scope: !62)
!71 = !DILocation(line: 29, column: 93, scope: !72, inlinedAt: !73)
!72 = distinct !DISubprogram(name: "ceil", scope: !69, file: !69, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = distinct !DILocation(line: 5, column: 113, scope: !62)
!74 = !DILocation(line: 5, column: 111, scope: !62)
!75 = !DILocation(line: 5, column: 87, scope: !62)
!76 = !DILocation(line: 5, column: 92, scope: !62)
!77 = distinct !{!77, !64, !78, !27, !28, !29}
!78 = !DILocation(line: 5, column: 127, scope: !62)
!79 = !DILocation(line: 5, column: 130, scope: !62)
!80 = distinct !{!80, !64, !78, !27, !29, !28}
!81 = distinct !DISubprogram(name: "vexp", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!82 = !DILocation(line: 6, column: 75, scope: !81)
!83 = !DILocation(line: 6, column: 57, scope: !81)
!84 = !DILocation(line: 6, column: 80, scope: !81)
!85 = !DILocation(line: 6, column: 101, scope: !81)
!86 = !DILocation(line: 29, column: 70, scope: !87, inlinedAt: !89)
!87 = distinct !DISubprogram(name: "exp", scope: !88, file: !88, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__math/exponential_functions.h", directory: "")
!89 = distinct !DILocation(line: 6, column: 92, scope: !81)
!90 = !DILocation(line: 6, column: 85, scope: !81)
!91 = !DILocation(line: 6, column: 90, scope: !81)
!92 = distinct !{!92, !83, !93, !27, !28, !29}
!93 = !DILocation(line: 6, column: 105, scope: !81)
!94 = !DILocation(line: 6, column: 108, scope: !81)
!95 = distinct !{!95, !83, !93, !27, !29, !28}
!96 = distinct !DISubprogram(name: "vminmax", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = !DILocation(line: 7, column: 97, scope: !96)
!98 = !DILocation(line: 7, column: 79, scope: !96)
!99 = !DILocation(line: 7, column: 102, scope: !96)
!100 = !DILocation(line: 7, column: 124, scope: !96)
!101 = !DILocation(line: 7, column: 130, scope: !96)
!102 = !DILocation(line: 7, column: 114, scope: !96)
!103 = !DILocation(line: 7, column: 138, scope: !96)
!104 = !DILocation(line: 7, column: 136, scope: !96)
!105 = !DILocation(line: 7, column: 107, scope: !96)
!106 = !DILocation(line: 7, column: 112, scope: !96)
!107 = distinct !{!107, !98, !108, !27, !28, !29}
!108 = !DILocation(line: 7, column: 158, scope: !96)
!109 = !DILocation(line: 7, column: 161, scope: !96)
!110 = distinct !{!110, !98, !108, !27, !29, !28}
