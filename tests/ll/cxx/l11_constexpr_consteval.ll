; ModuleID = 'l11_constexpr_consteval.cpp'
source_filename = "l11_constexpr_consteval.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Table = type { [16 x i32] }

@global_seed = dso_local local_unnamed_addr global i32 16, align 4
@_ZL5table = internal unnamed_addr constant %struct.Table { [16 x i32] [i32 0, i32 6, i32 15, i32 23, i32 31, i32 38, i32 34, i32 60, i32 45, i32 29, i32 113, i32 20, i32 196, i32 178, i32 283, i32 523] }, align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z12fact_runtimej(i32 noundef %0) local_unnamed_addr #0 !dbg !8 {
  %2 = icmp ult i32 %0, 2, !dbg !11
  br i1 %2, label %33, label %3, !dbg !14

3:                                                ; preds = %1
  %4 = zext i32 %0 to i64, !dbg !14
  %5 = add nsw i64 %4, -1, !dbg !14
  %6 = icmp ult i32 %0, 5, !dbg !14
  br i1 %6, label %24, label %7, !dbg !14

7:                                                ; preds = %3
  %8 = and i64 %5, -4, !dbg !14
  %9 = sub nsw i64 %4, %8, !dbg !14
  %10 = insertelement <4 x i64> poison, i64 %4, i64 0, !dbg !14
  %11 = shufflevector <4 x i64> %10, <4 x i64> poison, <4 x i32> zeroinitializer, !dbg !14
  %12 = add nsw <4 x i64> %11, <i64 0, i64 -1, i64 -2, i64 -3>, !dbg !14
  br label %13, !dbg !14

13:                                               ; preds = %13, %7
  %14 = phi i64 [ 0, %7 ], [ %18, %13 ]
  %15 = phi <4 x i64> [ %12, %7 ], [ %19, %13 ]
  %16 = phi <4 x i64> [ <i64 1, i64 1, i64 1, i64 1>, %7 ], [ %17, %13 ]
  %17 = mul <4 x i64> %16, %15, !dbg !15
  %18 = add nuw i64 %14, 4
  %19 = add <4 x i64> %15, <i64 -4, i64 -4, i64 -4, i64 -4>
  %20 = icmp eq i64 %18, %8
  br i1 %20, label %21, label %13, !llvm.loop !16

21:                                               ; preds = %13
  %22 = tail call i64 @llvm.vector.reduce.mul.v4i64(<4 x i64> %17), !dbg !14
  %23 = icmp eq i64 %5, %8, !dbg !14
  br i1 %23, label %33, label %24, !dbg !14

24:                                               ; preds = %3, %21
  %25 = phi i64 [ %4, %3 ], [ %9, %21 ]
  %26 = phi i64 [ 1, %3 ], [ %22, %21 ]
  br label %27, !dbg !14

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %30, %27 ], [ %25, %24 ]
  %29 = phi i64 [ %31, %27 ], [ %26, %24 ]
  %30 = add nsw i64 %28, -1, !dbg !19
  %31 = mul i64 %29, %28, !dbg !15
  %32 = icmp ult i64 %28, 3, !dbg !11
  br i1 %32, label %33, label %27, !dbg !14, !llvm.loop !20

33:                                               ; preds = %27, %21, %1
  %34 = phi i64 [ 1, %1 ], [ %22, %21 ], [ %31, %27 ], !dbg !15
  ret i64 %34, !dbg !21
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z12fact_compilev() local_unnamed_addr #0 !dbg !22 {
  ret i64 2432902008176640000, !dbg !23
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z6lookupi(i32 noundef %0) local_unnamed_addr #0 !dbg !24 {
  %2 = and i32 %0, 15, !dbg !25
  %3 = zext nneg i32 %2 to i64
  %4 = getelementptr inbounds [16 x i32], ptr @_ZL5table, i64 0, i64 %3, !dbg !26
  %5 = load i32, ptr %4, align 4, !dbg !26, !tbaa !27
  ret i32 %5, !dbg !31
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z4seedv() local_unnamed_addr #1 !dbg !32 {
  %1 = load i32, ptr @global_seed, align 4, !dbg !33, !tbaa !27
  %2 = add nsw i32 %1, 13, !dbg !34
  ret i32 %2, !dbg !35
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z8abs_longl(i64 noundef %0) local_unnamed_addr #0 !dbg !36 {
  %2 = tail call noundef i64 @llvm.abs.i64(i64 %0, i1 true), !dbg !37
  ret i64 %2, !dbg !40
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef signext i16 @_Z9abs_shorts(i16 noundef signext %0) local_unnamed_addr #0 !dbg !41 {
  %2 = tail call noundef i16 @llvm.abs.i16(i16 %0, i1 false), !dbg !42
  ret i16 %2, !dbg !45
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z11fib_runtimei(i32 noundef %0) local_unnamed_addr #0 !dbg !46 {
  %2 = icmp sgt i32 %0, 0, !dbg !47
  br i1 %2, label %3, label %34, !dbg !50

3:                                                ; preds = %1
  %4 = and i32 %0, 7, !dbg !50
  %5 = icmp ult i32 %0, 8, !dbg !50
  br i1 %5, label %22, label %6, !dbg !50

6:                                                ; preds = %3
  %7 = and i32 %0, 2147483640, !dbg !50
  br label %8, !dbg !50

8:                                                ; preds = %8, %6
  %9 = phi i32 [ 0, %6 ], [ %18, %8 ]
  %10 = phi i32 [ 1, %6 ], [ %19, %8 ]
  %11 = phi i32 [ 0, %6 ], [ %20, %8 ]
  %12 = add nsw i32 %10, %9, !dbg !51
  %13 = add nsw i32 %12, %10, !dbg !51
  %14 = add nsw i32 %13, %12, !dbg !51
  %15 = add nsw i32 %14, %13, !dbg !51
  %16 = add nsw i32 %15, %14, !dbg !51
  %17 = add nsw i32 %16, %15, !dbg !51
  %18 = add nsw i32 %17, %16, !dbg !51
  %19 = add nsw i32 %18, %17, !dbg !51
  %20 = add i32 %11, 8, !dbg !50
  %21 = icmp eq i32 %20, %7, !dbg !50
  br i1 %21, label %22, label %8, !dbg !50, !llvm.loop !52

22:                                               ; preds = %8, %3
  %23 = phi i32 [ undef, %3 ], [ %18, %8 ]
  %24 = phi i32 [ 0, %3 ], [ %18, %8 ]
  %25 = phi i32 [ 1, %3 ], [ %19, %8 ]
  %26 = icmp eq i32 %4, 0, !dbg !50
  br i1 %26, label %34, label %27, !dbg !50

27:                                               ; preds = %22, %27
  %28 = phi i32 [ %29, %27 ], [ %24, %22 ]
  %29 = phi i32 [ %31, %27 ], [ %25, %22 ]
  %30 = phi i32 [ %32, %27 ], [ 0, %22 ]
  %31 = add nsw i32 %29, %28, !dbg !51
  %32 = add i32 %30, 1, !dbg !50
  %33 = icmp eq i32 %32, %4, !dbg !50
  br i1 %33, label %34, label %27, !dbg !50, !llvm.loop !55

34:                                               ; preds = %22, %27, %1
  %35 = phi i32 [ 0, %1 ], [ %23, %22 ], [ %29, %27 ], !dbg !57
  ret i32 %35, !dbg !58
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.abs.i16(i16, i1 immarg) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.mul.v4i64(<4 x i64>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l11_constexpr_consteval.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "fact_runtime", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 2, column: 63, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "factorial", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 31, column: 54, scope: !8)
!14 = !DILocation(line: 2, column: 61, scope: !12, inlinedAt: !13)
!15 = !DILocation(line: 2, column: 76, scope: !12, inlinedAt: !13)
!16 = distinct !{!16, !17, !18}
!17 = !{!"llvm.loop.isvectorized", i32 1}
!18 = !{!"llvm.loop.unroll.runtime.disable"}
!19 = !DILocation(line: 2, column: 90, scope: !12, inlinedAt: !13)
!20 = distinct !{!20, !18, !17}
!21 = !DILocation(line: 31, column: 47, scope: !8)
!22 = distinct !DISubprogram(name: "fact_compile", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = !DILocation(line: 32, column: 37, scope: !22)
!24 = distinct !DISubprogram(name: "lookup", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DILocation(line: 33, column: 38, scope: !24)
!26 = !DILocation(line: 33, column: 28, scope: !24)
!27 = !{!28, !28, i64 0}
!28 = !{!"int", !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !DILocation(line: 33, column: 21, scope: !24)
!32 = distinct !DISubprogram(name: "seed", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DILocation(line: 34, column: 21, scope: !32)
!34 = !DILocation(line: 34, column: 33, scope: !32)
!35 = !DILocation(line: 34, column: 14, scope: !32)
!36 = distinct !DISubprogram(name: "abs_long", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DILocation(line: 24, column: 40, scope: !38, inlinedAt: !39)
!38 = distinct !DISubprogram(name: "absval<long>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = distinct !DILocation(line: 35, column: 32, scope: !36)
!40 = !DILocation(line: 35, column: 25, scope: !36)
!41 = distinct !DISubprogram(name: "abs_short", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 25, column: 15, scope: !43, inlinedAt: !44)
!43 = distinct !DISubprogram(name: "absval<short>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = distinct !DILocation(line: 36, column: 35, scope: !41)
!45 = !DILocation(line: 36, column: 28, scope: !41)
!46 = distinct !DISubprogram(name: "fib_runtime", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 12, column: 21, scope: !48, inlinedAt: !49)
!48 = distinct !DISubprogram(name: "fib", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = distinct !DILocation(line: 37, column: 33, scope: !46)
!50 = !DILocation(line: 12, column: 3, scope: !48, inlinedAt: !49)
!51 = !DILocation(line: 12, column: 43, scope: !48, inlinedAt: !49)
!52 = distinct !{!52, !50, !53, !54}
!53 = !DILocation(line: 12, column: 62, scope: !48, inlinedAt: !49)
!54 = !{!"llvm.loop.mustprogress"}
!55 = distinct !{!55, !56}
!56 = !{!"llvm.loop.unroll.disable"}
!57 = !DILocation(line: 0, scope: !48, inlinedAt: !49)
!58 = !DILocation(line: 37, column: 26, scope: !46)
