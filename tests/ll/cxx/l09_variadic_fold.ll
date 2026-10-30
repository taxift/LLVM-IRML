; ModuleID = 'l09_variadic_fold.cpp'
source_filename = "l09_variadic_fold.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z9sum_mixedilsc(i32 noundef %0, i64 noundef %1, i16 noundef signext %2, i8 noundef signext %3) local_unnamed_addr #0 !dbg !8 {
  %5 = sext i32 %0 to i64, !dbg !11
  %6 = sext i16 %2 to i64, !dbg !11
  %7 = sext i8 %3 to i64, !dbg !11
  %8 = add i64 %5, %1, !dbg !14
  %9 = add i64 %8, %6, !dbg !14
  %10 = add i64 %9, %7, !dbg !14
  ret i64 %10, !dbg !15
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @_Z11sum_doublesddd(double noundef %0, double noundef %1, double noundef %2) local_unnamed_addr #0 !dbg !16 {
  %4 = fadd double %2, 0.000000e+00, !dbg !17
  %5 = fadd double %4, %1, !dbg !17
  %6 = fadd double %5, %0, !dbg !17
  ret double %6, !dbg !20
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z9check_posiiii(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !21 {
  %5 = icmp sgt i32 %0, 0, !dbg !22
  %6 = icmp sgt i32 %1, 0
  %7 = and i1 %5, %6, !dbg !25
  br i1 %7, label %8, label %12, !dbg !25

8:                                                ; preds = %4
  %9 = icmp sgt i32 %2, 0, !dbg !22
  %10 = icmp sgt i32 %3, 0, !dbg !25
  %11 = and i1 %9, %10, !dbg !25
  br label %12

12:                                               ; preds = %4, %8
  %13 = phi i1 [ false, %4 ], [ %11, %8 ], !dbg !26
  ret i1 %13, !dbg !27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z10check_zerolll(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 !dbg !28 {
  %4 = icmp eq i64 %0, 0, !dbg !29
  br i1 %4, label %9, label %5, !dbg !32

5:                                                ; preds = %3
  %6 = icmp eq i64 %1, 0, !dbg !29
  %7 = icmp eq i64 %2, 0, !dbg !32
  %8 = or i1 %6, %7, !dbg !32
  br label %9, !dbg !32

9:                                                ; preds = %3, %5
  %10 = phi i1 [ true, %3 ], [ %8, %5 ]
  ret i1 %10, !dbg !33
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z4max5iiiii(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !34 {
  %6 = tail call noundef i32 @llvm.smax.i32(i32 %4, i32 %3), !dbg !35
  %7 = tail call noundef i32 @llvm.smax.i32(i32 %6, i32 %2), !dbg !44
  %8 = tail call noundef i32 @llvm.smax.i32(i32 %7, i32 %1), !dbg !45
  %9 = tail call noundef i32 @llvm.smax.i32(i32 %8, i32 %0), !dbg !46
  ret i32 %9, !dbg !47
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z7indicesv() local_unnamed_addr #0 !dbg !48 {
  ret i32 40, !dbg !49
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @_Z10accumulatePiiii(ptr nocapture noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !50 {
  %5 = mul nsw i32 %1, %1, !dbg !51
  %6 = load i32, ptr %0, align 4, !dbg !56, !tbaa !57
  %7 = mul nsw i32 %2, %2, !dbg !61
  %8 = mul nsw i32 %3, %3, !dbg !63
  %9 = add nuw i32 %7, %5, !dbg !56
  %10 = add i32 %9, %8, !dbg !65
  %11 = add i32 %10, %6, !dbg !66
  store i32 %11, ptr %0, align 4, !dbg !66, !tbaa !57
  ret void, !dbg !67
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l09_variadic_fold.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "sum_mixed", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 56, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "sum<int, long, short, char>", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 26, column: 57, scope: !8)
!14 = !DILocation(line: 4, column: 61, scope: !12, inlinedAt: !13)
!15 = !DILocation(line: 26, column: 50, scope: !8)
!16 = distinct !DISubprogram(name: "sum_doubles", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = !DILocation(line: 4, column: 61, scope: !18, inlinedAt: !19)
!18 = distinct !DISubprogram(name: "sum<double, double, double>", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = distinct !DILocation(line: 27, column: 59, scope: !16)
!20 = !DILocation(line: 27, column: 52, scope: !16)
!21 = distinct !DISubprogram(name: "check_pos", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!22 = !DILocation(line: 5, column: 69, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "all_positive<int, int, int, int>", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = distinct !DILocation(line: 28, column: 53, scope: !21)
!25 = !DILocation(line: 5, column: 77, scope: !23, inlinedAt: !24)
!26 = !DILocation(line: 0, scope: !23, inlinedAt: !24)
!27 = !DILocation(line: 28, column: 46, scope: !21)
!28 = distinct !DISubprogram(name: "check_zero", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 6, column: 65, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "any_zero<long, long, long>", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = distinct !DILocation(line: 29, column: 50, scope: !28)
!32 = !DILocation(line: 6, column: 74, scope: !30, inlinedAt: !31)
!33 = !DILocation(line: 29, column: 43, scope: !28)
!34 = distinct !DISubprogram(name: "max5", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 14, column: 10, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "maxv<int, int>", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = distinct !DILocation(line: 13, column: 9, scope: !38, inlinedAt: !39)
!38 = distinct !DISubprogram(name: "maxv<int, int, int>", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = distinct !DILocation(line: 13, column: 9, scope: !40, inlinedAt: !41)
!40 = distinct !DISubprogram(name: "maxv<int, int, int, int>", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = distinct !DILocation(line: 13, column: 9, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "maxv<int, int, int, int, int>", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 30, column: 54, scope: !34)
!44 = !DILocation(line: 14, column: 10, scope: !38, inlinedAt: !39)
!45 = !DILocation(line: 14, column: 10, scope: !40, inlinedAt: !41)
!46 = !DILocation(line: 14, column: 10, scope: !42, inlinedAt: !43)
!47 = !DILocation(line: 30, column: 47, scope: !34)
!48 = distinct !DISubprogram(name: "indices", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DILocation(line: 31, column: 17, scope: !48)
!50 = distinct !DISubprogram(name: "accumulate", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = !DILocation(line: 34, column: 41, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 9, column: 81, scope: !54, inlinedAt: !55)
!54 = distinct !DISubprogram(name: "for_each_arg<(lambda at l09_variadic_fold.cpp:34:16), int, int, int>", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = distinct !DILocation(line: 34, column: 3, scope: !50)
!56 = !DILocation(line: 34, column: 36, scope: !52, inlinedAt: !53)
!57 = !{!58, !58, i64 0}
!58 = !{!"int", !59, i64 0}
!59 = !{!"omnipotent char", !60, i64 0}
!60 = !{!"Simple C++ TBAA"}
!61 = !DILocation(line: 34, column: 41, scope: !52, inlinedAt: !62)
!62 = distinct !DILocation(line: 9, column: 81, scope: !54, inlinedAt: !55)
!63 = !DILocation(line: 34, column: 41, scope: !52, inlinedAt: !64)
!64 = distinct !DILocation(line: 9, column: 81, scope: !54, inlinedAt: !55)
!65 = !DILocation(line: 34, column: 36, scope: !52, inlinedAt: !62)
!66 = !DILocation(line: 34, column: 36, scope: !52, inlinedAt: !64)
!67 = !DILocation(line: 35, column: 1, scope: !50)
