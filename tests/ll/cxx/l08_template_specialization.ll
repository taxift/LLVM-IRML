; ModuleID = 'l08_template_specialization.cpp'
source_filename = "l08_template_specialization.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z6max_ofIiET_PKS0_i = comdat any

$_Z6max_ofIfET_PKS0_i = comdat any

$_Z6max_ofIlET_PKS0_i = comdat any

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef ptr @_Z6max_ofIPKcET_PKS2_i(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = sext i32 %1 to i64, !dbg !11
  %4 = getelementptr ptr, ptr %0, i64 %3, !dbg !11
  %5 = getelementptr ptr, ptr %4, i64 -1, !dbg !11
  %6 = load ptr, ptr %5, align 8, !dbg !11, !tbaa !12
  ret ptr %6, !dbg !16
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i32 @_Z6max_ofIiET_PKS0_i(ptr noundef %0, i32 noundef %1) local_unnamed_addr #1 comdat !dbg !17 {
  %3 = load i32, ptr %0, align 4, !dbg !18, !tbaa !19
  %4 = icmp sgt i32 %1, 1, !dbg !21
  br i1 %4, label %5, label %29, !dbg !22

5:                                                ; preds = %2
  %6 = zext nneg i32 %1 to i64, !dbg !21
  %7 = add nsw i64 %6, -1, !dbg !22
  %8 = icmp ult i32 %1, 9, !dbg !22
  br i1 %8, label %26, label %9, !dbg !22

9:                                                ; preds = %5
  %10 = and i64 %7, -8, !dbg !22
  %11 = or disjoint i64 %10, 1, !dbg !22
  %12 = insertelement <8 x i32> poison, i32 %3, i64 0, !dbg !22
  %13 = shufflevector <8 x i32> %12, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !22
  br label %14, !dbg !22

14:                                               ; preds = %14, %9
  %15 = phi i64 [ 0, %9 ], [ %21, %14 ]
  %16 = phi <8 x i32> [ %13, %9 ], [ %20, %14 ]
  %17 = or disjoint i64 %15, 1, !dbg !22
  %18 = getelementptr inbounds i32, ptr %0, i64 %17, !dbg !23
  %19 = load <8 x i32>, ptr %18, align 4, !dbg !23, !tbaa !19
  %20 = tail call <8 x i32> @llvm.smax.v8i32(<8 x i32> %19, <8 x i32> %16), !dbg !23
  %21 = add nuw i64 %15, 8
  %22 = icmp eq i64 %21, %10
  br i1 %22, label %23, label %14, !llvm.loop !24

23:                                               ; preds = %14
  %24 = tail call i32 @llvm.vector.reduce.smax.v8i32(<8 x i32> %20), !dbg !22
  %25 = icmp eq i64 %7, %10, !dbg !22
  br i1 %25, label %29, label %26, !dbg !22

26:                                               ; preds = %5, %23
  %27 = phi i64 [ 1, %5 ], [ %11, %23 ]
  %28 = phi i32 [ %3, %5 ], [ %24, %23 ]
  br label %31, !dbg !22

29:                                               ; preds = %31, %23, %2
  %30 = phi i32 [ %3, %2 ], [ %24, %23 ], [ %36, %31 ], !dbg !29
  ret i32 %30, !dbg !30

31:                                               ; preds = %26, %31
  %32 = phi i64 [ %37, %31 ], [ %27, %26 ]
  %33 = phi i32 [ %36, %31 ], [ %28, %26 ]
  %34 = getelementptr inbounds i32, ptr %0, i64 %32, !dbg !23
  %35 = load i32, ptr %34, align 4, !dbg !23, !tbaa !19
  %36 = tail call i32 @llvm.smax.i32(i32 %35, i32 %33), !dbg !23
  %37 = add nuw nsw i64 %32, 1, !dbg !31
  %38 = icmp eq i64 %37, %6, !dbg !21
  br i1 %38, label %29, label %31, !dbg !22, !llvm.loop !32
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef float @_Z6max_ofIfET_PKS0_i(ptr noundef %0, i32 noundef %1) local_unnamed_addr #1 comdat !dbg !33 {
  %3 = load float, ptr %0, align 4, !dbg !34, !tbaa !35
  %4 = icmp sgt i32 %1, 1, !dbg !37
  br i1 %4, label %5, label %36, !dbg !38

5:                                                ; preds = %2
  %6 = zext nneg i32 %1 to i64, !dbg !37
  %7 = add nsw i64 %6, -1, !dbg !38
  %8 = add nsw i64 %6, -2, !dbg !38
  %9 = and i64 %7, 7, !dbg !38
  %10 = icmp ult i64 %8, 7, !dbg !38
  br i1 %10, label %20, label %11, !dbg !38

11:                                               ; preds = %5
  %12 = and i64 %7, -8, !dbg !38
  %13 = getelementptr float, ptr %0, i64 1, !dbg !38
  %14 = getelementptr float, ptr %0, i64 2, !dbg !38
  %15 = getelementptr float, ptr %0, i64 3, !dbg !38
  %16 = getelementptr float, ptr %0, i64 4, !dbg !38
  %17 = getelementptr float, ptr %0, i64 5, !dbg !38
  %18 = getelementptr float, ptr %0, i64 6, !dbg !38
  %19 = getelementptr float, ptr %0, i64 7, !dbg !38
  br label %38, !dbg !38

20:                                               ; preds = %38, %5
  %21 = phi float [ undef, %5 ], [ %73, %38 ]
  %22 = phi i64 [ 1, %5 ], [ %74, %38 ]
  %23 = phi float [ %3, %5 ], [ %73, %38 ]
  %24 = icmp eq i64 %9, 0, !dbg !38
  br i1 %24, label %36, label %25, !dbg !38

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %33, %25 ], [ %22, %20 ]
  %27 = phi float [ %32, %25 ], [ %23, %20 ]
  %28 = phi i64 [ %34, %25 ], [ 0, %20 ]
  %29 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !39
  %30 = load float, ptr %29, align 4, !dbg !39, !tbaa !35
  %31 = fcmp ogt float %30, %27, !dbg !40
  %32 = select i1 %31, float %30, float %27, !dbg !39
  %33 = add nuw nsw i64 %26, 1, !dbg !41
  %34 = add i64 %28, 1, !dbg !38
  %35 = icmp eq i64 %34, %9, !dbg !38
  br i1 %35, label %36, label %25, !dbg !38, !llvm.loop !42

36:                                               ; preds = %20, %25, %2
  %37 = phi float [ %3, %2 ], [ %21, %20 ], [ %32, %25 ], !dbg !44
  ret float %37, !dbg !45

38:                                               ; preds = %38, %11
  %39 = phi i64 [ 1, %11 ], [ %74, %38 ]
  %40 = phi float [ %3, %11 ], [ %73, %38 ]
  %41 = phi i64 [ 0, %11 ], [ %75, %38 ]
  %42 = getelementptr inbounds float, ptr %0, i64 %39, !dbg !39
  %43 = load float, ptr %42, align 4, !dbg !39, !tbaa !35
  %44 = fcmp ogt float %43, %40, !dbg !40
  %45 = select i1 %44, float %43, float %40, !dbg !39
  %46 = getelementptr float, ptr %13, i64 %39, !dbg !39
  %47 = load float, ptr %46, align 4, !dbg !39, !tbaa !35
  %48 = fcmp ogt float %47, %45, !dbg !40
  %49 = select i1 %48, float %47, float %45, !dbg !39
  %50 = getelementptr float, ptr %14, i64 %39, !dbg !39
  %51 = load float, ptr %50, align 4, !dbg !39, !tbaa !35
  %52 = fcmp ogt float %51, %49, !dbg !40
  %53 = select i1 %52, float %51, float %49, !dbg !39
  %54 = getelementptr float, ptr %15, i64 %39, !dbg !39
  %55 = load float, ptr %54, align 4, !dbg !39, !tbaa !35
  %56 = fcmp ogt float %55, %53, !dbg !40
  %57 = select i1 %56, float %55, float %53, !dbg !39
  %58 = getelementptr float, ptr %16, i64 %39, !dbg !39
  %59 = load float, ptr %58, align 4, !dbg !39, !tbaa !35
  %60 = fcmp ogt float %59, %57, !dbg !40
  %61 = select i1 %60, float %59, float %57, !dbg !39
  %62 = getelementptr float, ptr %17, i64 %39, !dbg !39
  %63 = load float, ptr %62, align 4, !dbg !39, !tbaa !35
  %64 = fcmp ogt float %63, %61, !dbg !40
  %65 = select i1 %64, float %63, float %61, !dbg !39
  %66 = getelementptr float, ptr %18, i64 %39, !dbg !39
  %67 = load float, ptr %66, align 4, !dbg !39, !tbaa !35
  %68 = fcmp ogt float %67, %65, !dbg !40
  %69 = select i1 %68, float %67, float %65, !dbg !39
  %70 = getelementptr float, ptr %19, i64 %39, !dbg !39
  %71 = load float, ptr %70, align 4, !dbg !39, !tbaa !35
  %72 = fcmp ogt float %71, %69, !dbg !40
  %73 = select i1 %72, float %71, float %69, !dbg !39
  %74 = add nuw nsw i64 %39, 8, !dbg !41
  %75 = add i64 %41, 8, !dbg !38
  %76 = icmp eq i64 %75, %12, !dbg !38
  br i1 %76, label %20, label %38, !dbg !38, !llvm.loop !46
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef i64 @_Z6max_ofIlET_PKS0_i(ptr noundef %0, i32 noundef %1) local_unnamed_addr #1 comdat !dbg !48 {
  %3 = load i64, ptr %0, align 8, !dbg !49, !tbaa !50
  %4 = icmp sgt i32 %1, 1, !dbg !52
  br i1 %4, label %5, label %29, !dbg !53

5:                                                ; preds = %2
  %6 = zext nneg i32 %1 to i64, !dbg !52
  %7 = add nsw i64 %6, -1, !dbg !53
  %8 = icmp ult i32 %1, 5, !dbg !53
  br i1 %8, label %26, label %9, !dbg !53

9:                                                ; preds = %5
  %10 = and i64 %7, -4, !dbg !53
  %11 = or disjoint i64 %10, 1, !dbg !53
  %12 = insertelement <4 x i64> poison, i64 %3, i64 0, !dbg !53
  %13 = shufflevector <4 x i64> %12, <4 x i64> poison, <4 x i32> zeroinitializer, !dbg !53
  br label %14, !dbg !53

14:                                               ; preds = %14, %9
  %15 = phi i64 [ 0, %9 ], [ %21, %14 ]
  %16 = phi <4 x i64> [ %13, %9 ], [ %20, %14 ]
  %17 = or disjoint i64 %15, 1, !dbg !53
  %18 = getelementptr inbounds i64, ptr %0, i64 %17, !dbg !54
  %19 = load <4 x i64>, ptr %18, align 8, !dbg !54, !tbaa !50
  %20 = tail call <4 x i64> @llvm.smax.v4i64(<4 x i64> %19, <4 x i64> %16), !dbg !54
  %21 = add nuw i64 %15, 4
  %22 = icmp eq i64 %21, %10
  br i1 %22, label %23, label %14, !llvm.loop !55

23:                                               ; preds = %14
  %24 = tail call i64 @llvm.vector.reduce.smax.v4i64(<4 x i64> %20), !dbg !53
  %25 = icmp eq i64 %7, %10, !dbg !53
  br i1 %25, label %29, label %26, !dbg !53

26:                                               ; preds = %5, %23
  %27 = phi i64 [ 1, %5 ], [ %11, %23 ]
  %28 = phi i64 [ %3, %5 ], [ %24, %23 ]
  br label %31, !dbg !53

29:                                               ; preds = %31, %23, %2
  %30 = phi i64 [ %3, %2 ], [ %24, %23 ], [ %36, %31 ], !dbg !57
  ret i64 %30, !dbg !58

31:                                               ; preds = %26, %31
  %32 = phi i64 [ %37, %31 ], [ %27, %26 ]
  %33 = phi i64 [ %36, %31 ], [ %28, %26 ]
  %34 = getelementptr inbounds i64, ptr %0, i64 %32, !dbg !54
  %35 = load i64, ptr %34, align 8, !dbg !54, !tbaa !50
  %36 = tail call i64 @llvm.smax.i64(i64 %35, i64 %33), !dbg !54
  %37 = add nuw nsw i64 %32, 1, !dbg !59
  %38 = icmp eq i64 %37, %6, !dbg !52
  br i1 %38, label %29, label %31, !dbg !53, !llvm.loop !60
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z12describe_allv() local_unnamed_addr #2 !dbg !61 {
  ret i32 116, !dbg !62
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z8size_sumv() local_unnamed_addr #2 !dbg !63 {
  ret i32 21, !dbg !64
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smax.v8i32(<8 x i32>, <8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.smax.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.smax.v4i64(<4 x i64>, <4 x i64>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.smax.v4i64(<4 x i64>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l08_template_specialization.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "max_of<const char *>", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 28, column: 84, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"any pointer", !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !DILocation(line: 28, column: 77, scope: !8)
!17 = distinct !DISubprogram(name: "max_of<int>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = !DILocation(line: 24, column: 9, scope: !17)
!19 = !{!20, !20, i64 0}
!20 = !{!"int", !14, i64 0}
!21 = !DILocation(line: 25, column: 21, scope: !17)
!22 = !DILocation(line: 25, column: 3, scope: !17)
!23 = !DILocation(line: 25, column: 35, scope: !17)
!24 = distinct !{!24, !22, !25, !26, !27, !28}
!25 = !DILocation(line: 25, column: 52, scope: !17)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!"llvm.loop.isvectorized", i32 1}
!28 = !{!"llvm.loop.unroll.runtime.disable"}
!29 = !DILocation(line: 0, scope: !17)
!30 = !DILocation(line: 26, column: 3, scope: !17)
!31 = !DILocation(line: 25, column: 26, scope: !17)
!32 = distinct !{!32, !22, !25, !26, !28, !27}
!33 = distinct !DISubprogram(name: "max_of<float>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 24, column: 9, scope: !33)
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !14, i64 0}
!37 = !DILocation(line: 25, column: 21, scope: !33)
!38 = !DILocation(line: 25, column: 3, scope: !33)
!39 = !DILocation(line: 25, column: 35, scope: !33)
!40 = !DILocation(line: 25, column: 40, scope: !33)
!41 = !DILocation(line: 25, column: 26, scope: !33)
!42 = distinct !{!42, !43}
!43 = !{!"llvm.loop.unroll.disable"}
!44 = !DILocation(line: 0, scope: !33)
!45 = !DILocation(line: 26, column: 3, scope: !33)
!46 = distinct !{!46, !38, !47, !26}
!47 = !DILocation(line: 25, column: 52, scope: !33)
!48 = distinct !DISubprogram(name: "max_of<long>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DILocation(line: 24, column: 9, scope: !48)
!50 = !{!51, !51, i64 0}
!51 = !{!"long", !14, i64 0}
!52 = !DILocation(line: 25, column: 21, scope: !48)
!53 = !DILocation(line: 25, column: 3, scope: !48)
!54 = !DILocation(line: 25, column: 35, scope: !48)
!55 = distinct !{!55, !53, !56, !26, !27, !28}
!56 = !DILocation(line: 25, column: 52, scope: !48)
!57 = !DILocation(line: 0, scope: !48)
!58 = !DILocation(line: 26, column: 3, scope: !48)
!59 = !DILocation(line: 25, column: 26, scope: !48)
!60 = distinct !{!60, !53, !56, !26, !28, !27}
!61 = distinct !DISubprogram(name: "describe_all", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = !DILocation(line: 35, column: 3, scope: !61)
!63 = distinct !DISubprogram(name: "size_sum", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = !DILocation(line: 40, column: 18, scope: !63)
