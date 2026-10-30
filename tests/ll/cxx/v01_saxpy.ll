; ModuleID = 'v01_saxpy.cpp'
source_filename = "v01_saxpy.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z5saxpyPfPKffm(ptr noalias nocapture noundef %0, ptr noalias nocapture noundef readonly %1, float noundef %2, i64 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = icmp eq i64 %3, 0, !dbg !11
  br i1 %5, label %25, label %6, !dbg !12

6:                                                ; preds = %4
  %7 = icmp ult i64 %3, 8, !dbg !12
  br i1 %7, label %23, label %8, !dbg !12

8:                                                ; preds = %6
  %9 = and i64 %3, -8, !dbg !12
  %10 = insertelement <8 x float> poison, float %2, i64 0, !dbg !12
  %11 = shufflevector <8 x float> %10, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !12
  br label %12, !dbg !12

12:                                               ; preds = %12, %8
  %13 = phi i64 [ 0, %8 ], [ %19, %12 ], !dbg !13
  %14 = getelementptr inbounds float, ptr %1, i64 %13, !dbg !14
  %15 = load <8 x float>, ptr %14, align 4, !dbg !14, !tbaa !15
  %16 = getelementptr inbounds float, ptr %0, i64 %13, !dbg !19
  %17 = load <8 x float>, ptr %16, align 4, !dbg !19, !tbaa !15
  %18 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %11, <8 x float> %15, <8 x float> %17), !dbg !20
  store <8 x float> %18, ptr %16, align 4, !dbg !21, !tbaa !15
  %19 = add nuw i64 %13, 8, !dbg !13
  %20 = icmp eq i64 %19, %9, !dbg !13
  br i1 %20, label %21, label %12, !dbg !13, !llvm.loop !22

21:                                               ; preds = %12
  %22 = icmp eq i64 %9, %3, !dbg !12
  br i1 %22, label %25, label %23, !dbg !12

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %9, %21 ]
  br label %26, !dbg !12

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !27

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %33, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !14
  %29 = load float, ptr %28, align 4, !dbg !14, !tbaa !15
  %30 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !19
  %31 = load float, ptr %30, align 4, !dbg !19, !tbaa !15
  %32 = tail call float @llvm.fmuladd.f32(float %2, float %29, float %31), !dbg !20
  store float %32, ptr %30, align 4, !dbg !21, !tbaa !15
  %33 = add nuw i64 %27, 1, !dbg !13
  %34 = icmp eq i64 %33, %3, !dbg !11
  br i1 %34, label %25, label %26, !dbg !12, !llvm.loop !28
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z5daxpyPdPKddi(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, double noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !29 {
  %5 = icmp sgt i32 %3, 0, !dbg !30
  br i1 %5, label %6, label %51, !dbg !31

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !30
  %8 = icmp ult i32 %3, 8, !dbg !31
  br i1 %8, label %31, label %9, !dbg !31

9:                                                ; preds = %6
  %10 = shl nuw nsw i64 %7, 3, !dbg !31
  %11 = getelementptr i8, ptr %0, i64 %10, !dbg !31
  %12 = getelementptr i8, ptr %1, i64 %10, !dbg !31
  %13 = icmp ugt ptr %12, %0, !dbg !31
  %14 = icmp ugt ptr %11, %1, !dbg !31
  %15 = and i1 %13, %14, !dbg !31
  br i1 %15, label %31, label %16, !dbg !31

16:                                               ; preds = %9
  %17 = and i64 %7, 2147483644, !dbg !31
  %18 = insertelement <4 x double> poison, double %2, i64 0, !dbg !31
  %19 = shufflevector <4 x double> %18, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !31
  br label %20, !dbg !31

20:                                               ; preds = %20, %16
  %21 = phi i64 [ 0, %16 ], [ %27, %20 ], !dbg !32
  %22 = getelementptr inbounds double, ptr %1, i64 %21, !dbg !33
  %23 = load <4 x double>, ptr %22, align 8, !dbg !33, !tbaa !34, !alias.scope !36
  %24 = getelementptr inbounds double, ptr %0, i64 %21, !dbg !39
  %25 = load <4 x double>, ptr %24, align 8, !dbg !40, !tbaa !34, !alias.scope !41, !noalias !36
  %26 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %19, <4 x double> %23, <4 x double> %25), !dbg !40
  store <4 x double> %26, ptr %24, align 8, !dbg !40, !tbaa !34, !alias.scope !41, !noalias !36
  %27 = add nuw i64 %21, 4, !dbg !32
  %28 = icmp eq i64 %27, %17, !dbg !32
  br i1 %28, label %29, label %20, !dbg !32, !llvm.loop !43

29:                                               ; preds = %20
  %30 = icmp eq i64 %17, %7, !dbg !31
  br i1 %30, label %51, label %31, !dbg !31

31:                                               ; preds = %9, %6, %29
  %32 = phi i64 [ 0, %9 ], [ 0, %6 ], [ %17, %29 ]
  %33 = sub nsw i64 %7, %32, !dbg !31
  %34 = and i64 %33, 7, !dbg !31
  %35 = icmp eq i64 %34, 0, !dbg !31
  br i1 %35, label %47, label %36, !dbg !31

36:                                               ; preds = %31, %36
  %37 = phi i64 [ %44, %36 ], [ %32, %31 ]
  %38 = phi i64 [ %45, %36 ], [ 0, %31 ]
  %39 = getelementptr inbounds double, ptr %1, i64 %37, !dbg !33
  %40 = load double, ptr %39, align 8, !dbg !33, !tbaa !34
  %41 = getelementptr inbounds double, ptr %0, i64 %37, !dbg !39
  %42 = load double, ptr %41, align 8, !dbg !40, !tbaa !34
  %43 = tail call double @llvm.fmuladd.f64(double %2, double %40, double %42), !dbg !40
  store double %43, ptr %41, align 8, !dbg !40, !tbaa !34
  %44 = add nuw nsw i64 %37, 1, !dbg !32
  %45 = add i64 %38, 1, !dbg !31
  %46 = icmp eq i64 %45, %34, !dbg !31
  br i1 %46, label %47, label %36, !dbg !31, !llvm.loop !45

47:                                               ; preds = %36, %31
  %48 = phi i64 [ %32, %31 ], [ %44, %36 ]
  %49 = sub nsw i64 %32, %7, !dbg !31
  %50 = icmp ugt i64 %49, -8, !dbg !31
  br i1 %50, label %51, label %52, !dbg !31

51:                                               ; preds = %47, %52, %29, %4
  ret void, !dbg !47

52:                                               ; preds = %47, %52
  %53 = phi i64 [ %101, %52 ], [ %48, %47 ]
  %54 = getelementptr inbounds double, ptr %1, i64 %53, !dbg !33
  %55 = load double, ptr %54, align 8, !dbg !33, !tbaa !34
  %56 = getelementptr inbounds double, ptr %0, i64 %53, !dbg !39
  %57 = load double, ptr %56, align 8, !dbg !40, !tbaa !34
  %58 = tail call double @llvm.fmuladd.f64(double %2, double %55, double %57), !dbg !40
  store double %58, ptr %56, align 8, !dbg !40, !tbaa !34
  %59 = add nuw nsw i64 %53, 1, !dbg !32
  %60 = getelementptr inbounds double, ptr %1, i64 %59, !dbg !33
  %61 = load double, ptr %60, align 8, !dbg !33, !tbaa !34
  %62 = getelementptr inbounds double, ptr %0, i64 %59, !dbg !39
  %63 = load double, ptr %62, align 8, !dbg !40, !tbaa !34
  %64 = tail call double @llvm.fmuladd.f64(double %2, double %61, double %63), !dbg !40
  store double %64, ptr %62, align 8, !dbg !40, !tbaa !34
  %65 = add nuw nsw i64 %53, 2, !dbg !32
  %66 = getelementptr inbounds double, ptr %1, i64 %65, !dbg !33
  %67 = load double, ptr %66, align 8, !dbg !33, !tbaa !34
  %68 = getelementptr inbounds double, ptr %0, i64 %65, !dbg !39
  %69 = load double, ptr %68, align 8, !dbg !40, !tbaa !34
  %70 = tail call double @llvm.fmuladd.f64(double %2, double %67, double %69), !dbg !40
  store double %70, ptr %68, align 8, !dbg !40, !tbaa !34
  %71 = add nuw nsw i64 %53, 3, !dbg !32
  %72 = getelementptr inbounds double, ptr %1, i64 %71, !dbg !33
  %73 = load double, ptr %72, align 8, !dbg !33, !tbaa !34
  %74 = getelementptr inbounds double, ptr %0, i64 %71, !dbg !39
  %75 = load double, ptr %74, align 8, !dbg !40, !tbaa !34
  %76 = tail call double @llvm.fmuladd.f64(double %2, double %73, double %75), !dbg !40
  store double %76, ptr %74, align 8, !dbg !40, !tbaa !34
  %77 = add nuw nsw i64 %53, 4, !dbg !32
  %78 = getelementptr inbounds double, ptr %1, i64 %77, !dbg !33
  %79 = load double, ptr %78, align 8, !dbg !33, !tbaa !34
  %80 = getelementptr inbounds double, ptr %0, i64 %77, !dbg !39
  %81 = load double, ptr %80, align 8, !dbg !40, !tbaa !34
  %82 = tail call double @llvm.fmuladd.f64(double %2, double %79, double %81), !dbg !40
  store double %82, ptr %80, align 8, !dbg !40, !tbaa !34
  %83 = add nuw nsw i64 %53, 5, !dbg !32
  %84 = getelementptr inbounds double, ptr %1, i64 %83, !dbg !33
  %85 = load double, ptr %84, align 8, !dbg !33, !tbaa !34
  %86 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !39
  %87 = load double, ptr %86, align 8, !dbg !40, !tbaa !34
  %88 = tail call double @llvm.fmuladd.f64(double %2, double %85, double %87), !dbg !40
  store double %88, ptr %86, align 8, !dbg !40, !tbaa !34
  %89 = add nuw nsw i64 %53, 6, !dbg !32
  %90 = getelementptr inbounds double, ptr %1, i64 %89, !dbg !33
  %91 = load double, ptr %90, align 8, !dbg !33, !tbaa !34
  %92 = getelementptr inbounds double, ptr %0, i64 %89, !dbg !39
  %93 = load double, ptr %92, align 8, !dbg !40, !tbaa !34
  %94 = tail call double @llvm.fmuladd.f64(double %2, double %91, double %93), !dbg !40
  store double %94, ptr %92, align 8, !dbg !40, !tbaa !34
  %95 = add nuw nsw i64 %53, 7, !dbg !32
  %96 = getelementptr inbounds double, ptr %1, i64 %95, !dbg !33
  %97 = load double, ptr %96, align 8, !dbg !33, !tbaa !34
  %98 = getelementptr inbounds double, ptr %0, i64 %95, !dbg !39
  %99 = load double, ptr %98, align 8, !dbg !40, !tbaa !34
  %100 = tail call double @llvm.fmuladd.f64(double %2, double %97, double %99), !dbg !40
  store double %100, ptr %98, align 8, !dbg !40, !tbaa !34
  %101 = add nuw nsw i64 %53, 8, !dbg !32
  %102 = icmp eq i64 %101, %7, !dbg !30
  br i1 %102, label %51, label %52, !dbg !31, !llvm.loop !48
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v01_saxpy.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "saxpy", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 29, scope: !8)
!12 = !DILocation(line: 3, column: 3, scope: !8)
!13 = !DILocation(line: 3, column: 34, scope: !8)
!14 = !DILocation(line: 3, column: 50, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"float", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 3, column: 57, scope: !8)
!20 = !DILocation(line: 3, column: 55, scope: !8)
!21 = !DILocation(line: 3, column: 44, scope: !8)
!22 = distinct !{!22, !12, !23, !24, !25, !26}
!23 = !DILocation(line: 3, column: 60, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = !DILocation(line: 4, column: 1, scope: !8)
!28 = distinct !{!28, !12, !23, !24, !26, !25}
!29 = distinct !DISubprogram(name: "daxpy", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DILocation(line: 6, column: 21, scope: !29)
!31 = !DILocation(line: 6, column: 3, scope: !29)
!32 = !DILocation(line: 6, column: 26, scope: !29)
!33 = !DILocation(line: 6, column: 43, scope: !29)
!34 = !{!35, !35, i64 0}
!35 = !{!"double", !17, i64 0}
!36 = !{!37}
!37 = distinct !{!37, !38}
!38 = distinct !{!38, !"LVerDomain"}
!39 = !DILocation(line: 6, column: 31, scope: !29)
!40 = !DILocation(line: 6, column: 36, scope: !29)
!41 = !{!42}
!42 = distinct !{!42, !38}
!43 = distinct !{!43, !31, !44, !24, !25, !26}
!44 = !DILocation(line: 6, column: 46, scope: !29)
!45 = distinct !{!45, !46}
!46 = !{!"llvm.loop.unroll.disable"}
!47 = !DILocation(line: 7, column: 1, scope: !29)
!48 = distinct !{!48, !31, !44, !24, !25}
