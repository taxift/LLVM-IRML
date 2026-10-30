; ModuleID = 'l17_atomics.cpp'
source_filename = "l17_atomics.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"struct.std::__1::atomic.14" = type { %"struct.std::__1::__atomic_base.15" }
%"struct.std::__1::__atomic_base.15" = type { %"struct.std::__1::__cxx_atomic_impl.16" }
%"struct.std::__1::__cxx_atomic_impl.16" = type { %"struct.std::__1::__cxx_atomic_base_impl.17" }
%"struct.std::__1::__cxx_atomic_base_impl.17" = type { %struct.Pair16 }
%struct.Pair16 = type { i64, i64 }

@counter = dso_local global { { i32 } } zeroinitializer, align 4
@big = dso_local global { { i64 } } zeroinitializer, align 8
@ready = dso_local local_unnamed_addr global { { i8 } } zeroinitializer, align 1
@head = dso_local global { { ptr } } zeroinitializer, align 8
@payload = dso_local local_unnamed_addr global i32 0, align 4
@wide = dso_local local_unnamed_addr global %"struct.std::__1::atomic.14" zeroinitializer, align 16

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z11inc_relaxedv() local_unnamed_addr #0 !dbg !8 {
  %1 = atomicrmw add ptr @counter, i32 1 monotonic, align 4, !dbg !11
  ret i32 %1, !dbg !18
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z10inc_seqcstv() local_unnamed_addr #0 !dbg !19 {
  %1 = atomicrmw add ptr @counter, i32 1 seq_cst, align 4, !dbg !20
  %2 = add nsw i32 %1, 1, !dbg !25
  ret i32 %2, !dbg !26
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z10sub_acqrell(i64 noundef %0) local_unnamed_addr #0 !dbg !27 {
  %2 = atomicrmw sub ptr @big, i64 %0 acq_rel, align 8, !dbg !28
  ret i64 %2, !dbg !33
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z10or_releasei(i32 noundef %0) local_unnamed_addr #0 !dbg !34 {
  %2 = atomicrmw or ptr @counter, i32 %0 release, align 4, !dbg !35
  ret i32 %2, !dbg !40
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z7and_xori(i32 noundef %0) local_unnamed_addr #0 !dbg !41 {
  %2 = atomicrmw and ptr @counter, i32 %0 seq_cst, align 4, !dbg !42
  %3 = atomicrmw xor ptr @counter, i32 %0 acquire, align 4, !dbg !47
  ret i32 %3, !dbg !52
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @_Z7publishi(i32 noundef %0) local_unnamed_addr #0 !dbg !53 {
  store i32 %0, ptr @payload, align 4, !dbg !54, !tbaa !55
  store atomic i8 1, ptr @ready release, align 1, !dbg !59
  ret void, !dbg !64
}

; Function Attrs: mustprogress nofree norecurse nounwind memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z7consumev() local_unnamed_addr #1 !dbg !65 {
  br label %1, !dbg !66

1:                                                ; preds = %1, %0
  %2 = load atomic i8, ptr @ready acquire, align 1, !dbg !67
  %3 = and i8 %2, 1, !dbg !67
  %4 = icmp eq i8 %3, 0, !dbg !67
  br i1 %4, label %1, label %5, !dbg !66, !llvm.loop !72

5:                                                ; preds = %1
  %6 = load i32, ptr @payload, align 4, !dbg !75, !tbaa !55
  ret i32 %6, !dbg !76
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn uwtable
define dso_local void @_Z6fencesi(i32 noundef %0) local_unnamed_addr #2 !dbg !77 {
  store i32 %0, ptr @payload, align 4, !dbg !78, !tbaa !55
  fence release, !dbg !79
  store atomic i32 1, ptr @counter monotonic, align 4, !dbg !85
  fence syncscope("singlethread") seq_cst, !dbg !90
  fence seq_cst, !dbg !95
  ret void, !dbg !98
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef zeroext i1 @_Z10cas_strongii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !99 {
  %3 = cmpxchg ptr @counter, i32 %0, i32 %1 acq_rel acquire, align 4, !dbg !100
  %4 = extractvalue { i32, i1 } %3, 1, !dbg !100
  ret i1 %4, !dbg !105
}

; Function Attrs: mustprogress nofree norecurse nounwind memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z10atomic_maxi(i32 noundef %0) local_unnamed_addr #1 !dbg !106 {
  %2 = load atomic i32, ptr @counter monotonic, align 4, !dbg !107
  %3 = icmp slt i32 %2, %0, !dbg !112
  br i1 %3, label %4, label %11, !dbg !113

4:                                                ; preds = %1, %8
  %5 = phi i32 [ %9, %8 ], [ %2, %1 ], !dbg !114
  %6 = cmpxchg weak ptr @counter, i32 %5, i32 %0 release monotonic, align 4, !dbg !115
  %7 = extractvalue { i32, i1 } %6, 1, !dbg !115
  br i1 %7, label %11, label %8, !dbg !115

8:                                                ; preds = %4
  %9 = extractvalue { i32, i1 } %6, 0, !dbg !115
  %10 = icmp slt i32 %9, %0
  br i1 %10, label %4, label %11, !dbg !120, !llvm.loop !121

11:                                               ; preds = %4, %8, %1
  %12 = phi i32 [ %2, %1 ], [ %5, %4 ], [ %9, %8 ], !dbg !114
  ret i32 %12, !dbg !123
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef ptr @_Z9swap_headPi(ptr noundef %0) local_unnamed_addr #0 !dbg !124 {
  %2 = ptrtoint ptr %0 to i64, !dbg !125
  %3 = atomicrmw xchg ptr @head, i64 %2 acq_rel, align 8, !dbg !125
  %4 = inttoptr i64 %3 to ptr, !dbg !125
  ret ptr %4, !dbg !130
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local { i64, i64 } @_Z9load_widev() local_unnamed_addr #0 !dbg !131 {
  %1 = load atomic i128, ptr @wide seq_cst, align 16, !dbg !132
  %2 = trunc i128 %1 to i64, !dbg !132
  %3 = lshr i128 %1, 64, !dbg !132
  %4 = trunc i128 %3 to i64, !dbg !132
  %5 = insertvalue { i64, i64 } poison, i64 %2, 0, !dbg !137
  %6 = insertvalue { i64, i64 } %5, i64 %4, 1, !dbg !137
  ret { i64, i64 } %6, !dbg !138
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z14lock_free_widev() local_unnamed_addr #3 !dbg !139 {
  ret i1 true, !dbg !140
}

declare i32 @__gxx_personality_v0(...)

attributes #0 = { mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nounwind memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nounwind willreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l17_atomics.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "inc_relaxed", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 449, column: 10, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "__cxx_atomic_fetch_add<int>", scope: !13, file: !13, line: 448, type: !9, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__atomic/cxx_atomic_impl.h", directory: "")
!14 = distinct !DILocation(line: 156, column: 12, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "fetch_add", scope: !16, file: !16, line: 155, type: !9, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!16 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__atomic/atomic_base.h", directory: "")
!17 = distinct !DILocation(line: 10, column: 36, scope: !8)
!18 = !DILocation(line: 10, column: 21, scope: !8)
!19 = distinct !DISubprogram(name: "inc_seqcst", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = !DILocation(line: 449, column: 10, scope: !12, inlinedAt: !21)
!21 = distinct !DILocation(line: 156, column: 12, scope: !15, inlinedAt: !22)
!22 = distinct !DILocation(line: 188, column: 61, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "operator++", scope: !16, file: !16, line: 188, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = distinct !DILocation(line: 11, column: 27, scope: !19)
!25 = !DILocation(line: 188, column: 79, scope: !23, inlinedAt: !24)
!26 = !DILocation(line: 11, column: 20, scope: !19)
!27 = distinct !DISubprogram(name: "sub_acqrel", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 475, column: 10, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__cxx_atomic_fetch_sub<long>", scope: !13, file: !13, line: 474, type: !9, scopeLine: 474, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = distinct !DILocation(line: 162, column: 12, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "fetch_sub", scope: !16, file: !16, line: 161, type: !9, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = distinct !DILocation(line: 12, column: 38, scope: !27)
!33 = !DILocation(line: 12, column: 27, scope: !27)
!34 = distinct !DISubprogram(name: "or_release", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 513, column: 10, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "__cxx_atomic_fetch_or<int>", scope: !13, file: !13, line: 512, type: !9, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = distinct !DILocation(line: 174, column: 12, scope: !38, inlinedAt: !39)
!38 = distinct !DISubprogram(name: "fetch_or", scope: !16, file: !16, line: 173, type: !9, scopeLine: 173, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = distinct !DILocation(line: 13, column: 40, scope: !34)
!40 = !DILocation(line: 13, column: 25, scope: !34)
!41 = distinct !DISubprogram(name: "and_xor", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 500, column: 10, scope: !43, inlinedAt: !44)
!43 = distinct !DISubprogram(name: "__cxx_atomic_fetch_and<int>", scope: !13, file: !13, line: 499, type: !9, scopeLine: 499, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = distinct !DILocation(line: 168, column: 12, scope: !45, inlinedAt: !46)
!45 = distinct !DISubprogram(name: "fetch_and", scope: !16, file: !16, line: 167, type: !9, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = distinct !DILocation(line: 14, column: 30, scope: !41)
!47 = !DILocation(line: 526, column: 10, scope: !48, inlinedAt: !49)
!48 = distinct !DISubprogram(name: "__cxx_atomic_fetch_xor<int>", scope: !13, file: !13, line: 525, type: !9, scopeLine: 525, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = distinct !DILocation(line: 180, column: 12, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "fetch_xor", scope: !16, file: !16, line: 179, type: !9, scopeLine: 179, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 14, column: 59, scope: !41)
!52 = !DILocation(line: 14, column: 44, scope: !41)
!53 = distinct !DISubprogram(name: "publish", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!54 = !DILocation(line: 17, column: 11, scope: !53)
!55 = !{!56, !56, i64 0}
!56 = !{!"int", !57, i64 0}
!57 = !{!"omnipotent char", !58, i64 0}
!58 = !{!"Simple C++ TBAA"}
!59 = !DILocation(line: 336, column: 3, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "__cxx_atomic_store<bool>", scope: !13, file: !13, line: 335, type: !9, scopeLine: 335, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = distinct !DILocation(line: 52, column: 5, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "store", scope: !16, file: !16, line: 50, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = distinct !DILocation(line: 18, column: 9, scope: !53)
!64 = !DILocation(line: 19, column: 1, scope: !53)
!65 = distinct !DISubprogram(name: "consume", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = !DILocation(line: 21, column: 3, scope: !65)
!67 = !DILocation(line: 349, column: 10, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "__cxx_atomic_load<bool>", scope: !13, file: !13, line: 347, type: !9, scopeLine: 347, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = distinct !DILocation(line: 60, column: 12, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "load", scope: !16, file: !16, line: 58, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = distinct !DILocation(line: 21, column: 17, scope: !65)
!72 = distinct !{!72, !66, !73, !74}
!73 = !DILocation(line: 21, column: 51, scope: !65)
!74 = !{!"llvm.loop.mustprogress"}
!75 = !DILocation(line: 22, column: 10, scope: !65)
!76 = !DILocation(line: 22, column: 3, scope: !65)
!77 = distinct !DISubprogram(name: "fences", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!78 = !DILocation(line: 26, column: 11, scope: !77)
!79 = !DILocation(line: 312, column: 3, scope: !80, inlinedAt: !81)
!80 = distinct !DISubprogram(name: "__cxx_atomic_thread_fence", scope: !13, file: !13, line: 311, type: !9, scopeLine: 311, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = distinct !DILocation(line: 22, column: 85, scope: !82, inlinedAt: !84)
!82 = distinct !DISubprogram(name: "atomic_thread_fence", scope: !83, file: !83, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__atomic/fence.h", directory: "")
!84 = distinct !DILocation(line: 27, column: 3, scope: !77)
!85 = !DILocation(line: 336, column: 3, scope: !86, inlinedAt: !87)
!86 = distinct !DISubprogram(name: "__cxx_atomic_store<int>", scope: !13, file: !13, line: 335, type: !9, scopeLine: 335, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = distinct !DILocation(line: 52, column: 5, scope: !88, inlinedAt: !89)
!88 = distinct !DISubprogram(name: "store", scope: !16, file: !16, line: 50, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = distinct !DILocation(line: 28, column: 11, scope: !77)
!90 = !DILocation(line: 316, column: 3, scope: !91, inlinedAt: !92)
!91 = distinct !DISubprogram(name: "__cxx_atomic_signal_fence", scope: !13, file: !13, line: 315, type: !9, scopeLine: 315, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = distinct !DILocation(line: 24, column: 85, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "atomic_signal_fence", scope: !83, file: !83, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 29, column: 3, scope: !77)
!95 = !DILocation(line: 312, column: 3, scope: !80, inlinedAt: !96)
!96 = distinct !DILocation(line: 22, column: 85, scope: !82, inlinedAt: !97)
!97 = distinct !DILocation(line: 30, column: 3, scope: !77)
!98 = !DILocation(line: 31, column: 1, scope: !77)
!99 = distinct !DISubprogram(name: "cas_strong", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DILocation(line: 406, column: 10, scope: !101, inlinedAt: !102)
!101 = distinct !DISubprogram(name: "__cxx_atomic_compare_exchange_strong<int>", scope: !13, file: !13, line: 403, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = distinct !DILocation(line: 86, column: 12, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "compare_exchange_strong", scope: !16, file: !16, line: 84, type: !9, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 34, column: 18, scope: !99)
!105 = !DILocation(line: 34, column: 3, scope: !99)
!106 = distinct !DISubprogram(name: "atomic_max", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = !DILocation(line: 349, column: 10, scope: !108, inlinedAt: !109)
!108 = distinct !DISubprogram(name: "__cxx_atomic_load<int>", scope: !13, file: !13, line: 347, type: !9, scopeLine: 347, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!109 = distinct !DILocation(line: 60, column: 12, scope: !110, inlinedAt: !111)
!110 = distinct !DISubprogram(name: "load", scope: !16, file: !16, line: 58, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!111 = distinct !DILocation(line: 39, column: 21, scope: !106)
!112 = !DILocation(line: 40, column: 14, scope: !106)
!113 = !DILocation(line: 40, column: 18, scope: !106)
!114 = !DILocation(line: 39, column: 7, scope: !106)
!115 = !DILocation(line: 432, column: 10, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "__cxx_atomic_compare_exchange_weak<int>", scope: !13, file: !13, line: 429, type: !9, scopeLine: 431, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = distinct !DILocation(line: 77, column: 12, scope: !118, inlinedAt: !119)
!118 = distinct !DISubprogram(name: "compare_exchange_weak", scope: !16, file: !16, line: 75, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!119 = distinct !DILocation(line: 40, column: 30, scope: !106)
!120 = !DILocation(line: 40, column: 3, scope: !106)
!121 = distinct !{!121, !120, !122, !74}
!122 = !DILocation(line: 41, column: 81, scope: !106)
!123 = !DILocation(line: 42, column: 3, scope: !106)
!124 = distinct !DISubprogram(name: "swap_head", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!125 = !DILocation(line: 377, column: 10, scope: !126, inlinedAt: !127)
!126 = distinct !DISubprogram(name: "__cxx_atomic_exchange<int *>", scope: !13, file: !13, line: 376, type: !9, scopeLine: 376, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = distinct !DILocation(line: 68, column: 12, scope: !128, inlinedAt: !129)
!128 = distinct !DISubprogram(name: "exchange", scope: !16, file: !16, line: 67, type: !9, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = distinct !DILocation(line: 45, column: 38, scope: !124)
!130 = !DILocation(line: 45, column: 26, scope: !124)
!131 = distinct !DISubprogram(name: "load_wide", scope: !1, file: !1, line: 49, type: !9, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!132 = !DILocation(line: 349, column: 10, scope: !133, inlinedAt: !134)
!133 = distinct !DISubprogram(name: "__cxx_atomic_load<Pair16>", scope: !13, file: !13, line: 347, type: !9, scopeLine: 347, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!134 = distinct !DILocation(line: 60, column: 12, scope: !135, inlinedAt: !136)
!135 = distinct !DISubprogram(name: "load", scope: !16, file: !16, line: 58, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!136 = distinct !DILocation(line: 49, column: 34, scope: !131)
!137 = !DILocation(line: 349, column: 3, scope: !133, inlinedAt: !134)
!138 = !DILocation(line: 49, column: 22, scope: !131)
!139 = distinct !DISubprogram(name: "lock_free_wide", scope: !1, file: !1, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!140 = !DILocation(line: 50, column: 25, scope: !139)
