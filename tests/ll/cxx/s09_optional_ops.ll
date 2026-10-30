; ModuleID = 's09_optional_ops.cpp'
source_filename = "s09_optional_ops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"struct.std::__1::__optional_destruct_base.21" = type <{ %union.anon.22, i8, [7 x i8] }>
%union.anon.22 = type { %"class.std::__1::basic_string" }
%"class.std::__1::basic_string" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { %"struct.std::__1::basic_string<char>::__rep" }
%"struct.std::__1::basic_string<char>::__rep" = type { %union.anon.23 }
%union.anon.23 = type { %"struct.std::__1::basic_string<char>::__long" }
%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.24, i64, ptr }
%struct.anon.24 = type { i64 }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i64 @_Z15opt_parse_digitc(i8 noundef signext %0) local_unnamed_addr #0 !dbg !8 {
  %2 = add i8 %0, -48, !dbg !11
  %3 = icmp ult i8 %2, 10, !dbg !11
  %4 = select i1 %3, i8 %2, i8 0, !dbg !11
  %5 = zext nneg i8 %4 to i64, !dbg !11
  %6 = select i1 %3, i64 4294967296, i64 0, !dbg !11
  %7 = or disjoint i64 %6, %5, !dbg !12
  ret i64 %7, !dbg !12
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z14opt_sum_digitsPKc(ptr nocapture noundef readonly %0) local_unnamed_addr #1 !dbg !13 {
  %2 = load i8, ptr %0, align 1, !dbg !14, !tbaa !15
  %3 = icmp eq i8 %2, 0, !dbg !14
  br i1 %3, label %16, label %4, !dbg !18

4:                                                ; preds = %1, %4
  %5 = phi i8 [ %14, %4 ], [ %2, %1 ]
  %6 = phi i32 [ %12, %4 ], [ 0, %1 ]
  %7 = phi ptr [ %13, %4 ], [ %0, %1 ]
  %8 = add i8 %5, -48, !dbg !19
  %9 = icmp ugt i8 %8, 9, !dbg !19
  %10 = select i1 %9, i8 0, i8 %8, !dbg !21
  %11 = zext i8 %10 to i32, !dbg !21
  %12 = add nuw nsw i32 %6, %11, !dbg !25
  %13 = getelementptr inbounds i8, ptr %7, i64 1, !dbg !26
  %14 = load i8, ptr %13, align 1, !dbg !14, !tbaa !15
  %15 = icmp eq i8 %14, 0, !dbg !14
  br i1 %15, label %16, label %4, !dbg !18, !llvm.loop !27

16:                                               ; preds = %4, %1
  %17 = phi i32 [ 0, %1 ], [ %12, %4 ], !dbg !30
  ret i32 %17, !dbg !31
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local { i64, i8 } @_Z12opt_safe_divdd(double noundef %0, double noundef %1) local_unnamed_addr #0 !dbg !32 {
  %3 = fcmp une double %1, 0.000000e+00, !dbg !33
  %4 = fdiv double %0, %1, !dbg !34
  %5 = select i1 %3, double %4, double 0.000000e+00, !dbg !34
  %6 = zext i1 %3 to i8, !dbg !34
  %7 = bitcast double %5 to i64, !dbg !35
  %8 = insertvalue { i64, i8 } poison, i64 %7, 0, !dbg !35
  %9 = insertvalue { i64, i8 } %8, i8 %6, 1, !dbg !35
  ret { i64, i8 } %9, !dbg !35
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @_Z9opt_chainddd(double noundef %0, double noundef %1, double noundef %2) local_unnamed_addr #0 !dbg !36 {
  %4 = fcmp une double %1, 0.000000e+00, !dbg !37
  br i1 %4, label %5, label %10, !dbg !39

5:                                                ; preds = %3
  %6 = fcmp une double %2, 0.000000e+00, !dbg !40
  br i1 %6, label %7, label %10, !dbg !42

7:                                                ; preds = %5
  %8 = fdiv double %0, %1, !dbg !43
  %9 = fdiv double %8, %2, !dbg !44
  br label %10, !dbg !42

10:                                               ; preds = %7, %5, %3
  %11 = phi double [ -1.000000e+00, %3 ], [ %9, %7 ], [ -2.000000e+00, %5 ], !dbg !45
  ret double %11, !dbg !46
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z14opt_string_lenRKNSt3__18optionalINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(25) %0) local_unnamed_addr #2 !dbg !47 {
  %2 = getelementptr inbounds %"struct.std::__1::__optional_destruct_base.21", ptr %0, i64 0, i32 1, !dbg !48
  %3 = load i8, ptr %2, align 8, !dbg !48, !tbaa !53, !range !56, !noundef !10
  %4 = icmp eq i8 %3, 0, !dbg !48
  br i1 %4, label %14, label %5, !dbg !57

5:                                                ; preds = %1
  %6 = load i8, ptr %0, align 8, !dbg !58
  %7 = and i8 %6, 1, !dbg !58
  %8 = icmp eq i8 %7, 0, !dbg !64
  %9 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !65
  %10 = load i64, ptr %9, align 8, !dbg !65
  %11 = lshr i8 %6, 1, !dbg !65
  %12 = zext nneg i8 %11 to i64, !dbg !65
  %13 = select i1 %8, i64 %12, i64 %10, !dbg !65
  br label %14, !dbg !57

14:                                               ; preds = %1, %5
  %15 = phi i64 [ %13, %5 ], [ 0, %1 ], !dbg !57
  ret i64 %15, !dbg !66
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z17opt_emplace_reseti(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !67 {
  %2 = and i32 %0, 15, !dbg !68
  ret i32 %2, !dbg !69
}

declare i32 @__gxx_personality_v0(...)

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s09_optional_ops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "opt_parse_digit", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 16, scope: !8)
!12 = !DILocation(line: 7, column: 1, scope: !8)
!13 = distinct !DISubprogram(name: "opt_sum_digits", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DILocation(line: 11, column: 10, scope: !13)
!15 = !{!16, !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 11, column: 3, scope: !13)
!19 = !DILocation(line: 5, column: 16, scope: !8, inlinedAt: !20)
!20 = distinct !DILocation(line: 12, column: 14, scope: !13)
!21 = !DILocation(line: 860, column: 12, scope: !22, inlinedAt: !24)
!22 = distinct !DISubprogram(name: "value_or<int>", scope: !23, file: !23, line: 857, type: !9, scopeLine: 857, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/optional", directory: "")
!24 = distinct !DILocation(line: 12, column: 34, scope: !13)
!25 = !DILocation(line: 12, column: 11, scope: !13)
!26 = !DILocation(line: 11, column: 14, scope: !13)
!27 = distinct !{!27, !18, !28, !29}
!28 = !DILocation(line: 12, column: 44, scope: !13)
!29 = !{!"llvm.loop.mustprogress"}
!30 = !DILocation(line: 0, scope: !13)
!31 = !DILocation(line: 13, column: 3, scope: !13)
!32 = distinct !DISubprogram(name: "opt_safe_div", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DILocation(line: 17, column: 9, scope: !32)
!34 = !DILocation(line: 17, column: 7, scope: !32)
!35 = !DILocation(line: 19, column: 1, scope: !32)
!36 = distinct !DISubprogram(name: "opt_chain", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DILocation(line: 17, column: 9, scope: !32, inlinedAt: !38)
!38 = distinct !DILocation(line: 22, column: 12, scope: !36)
!39 = !DILocation(line: 23, column: 7, scope: !36)
!40 = !DILocation(line: 17, column: 9, scope: !32, inlinedAt: !41)
!41 = distinct !DILocation(line: 24, column: 13, scope: !36)
!42 = !DILocation(line: 25, column: 10, scope: !36)
!43 = !DILocation(line: 17, column: 7, scope: !32, inlinedAt: !38)
!44 = !DILocation(line: 17, column: 7, scope: !32, inlinedAt: !41)
!45 = !DILocation(line: 0, scope: !36)
!46 = !DILocation(line: 26, column: 1, scope: !36)
!47 = distinct !DISubprogram(name: "opt_string_len", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DILocation(line: 359, column: 82, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "has_value", scope: !23, file: !23, line: 359, type: !9, scopeLine: 359, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 820, column: 84, scope: !51, inlinedAt: !52)
!51 = distinct !DISubprogram(name: "operator bool", scope: !23, file: !23, line: 820, type: !9, scopeLine: 820, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = distinct !DILocation(line: 29, column: 10, scope: !47)
!53 = !{!54, !55, i64 24}
!54 = !{!"_ZTSNSt3__124__optional_destruct_baseINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEELb0EEE", !16, i64 0, !55, i64 24}
!55 = !{!"bool", !16, i64 0}
!56 = !{i8 0, i8 2}
!57 = !DILocation(line: 29, column: 10, scope: !47)
!58 = !DILocation(line: 1773, column: 29, scope: !59, inlinedAt: !61)
!59 = distinct !DISubprogram(name: "__is_long", scope: !60, file: !60, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!61 = distinct !DILocation(line: 1177, column: 12, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "size", scope: !60, file: !60, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = distinct !DILocation(line: 29, column: 17, scope: !47)
!64 = !DILocation(line: 1773, column: 12, scope: !59, inlinedAt: !61)
!65 = !DILocation(line: 1177, column: 12, scope: !62, inlinedAt: !63)
!66 = !DILocation(line: 29, column: 3, scope: !47)
!67 = distinct !DISubprogram(name: "opt_emplace_reset", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 34, column: 40, scope: !67)
!69 = !DILocation(line: 38, column: 1, scope: !67)
