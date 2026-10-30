; ModuleID = 's18_chrono_durations.cpp'
source_filename = "s18_chrono_durations.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z12chrono_to_msxx(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = mul nsw i64 %0, 1000000, !dbg !11
  %4 = add nsw i64 %3, %1, !dbg !21
  %5 = sdiv i64 %4, 1000, !dbg !22
  ret i64 %5, !dbg !27
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @_Z21chrono_hours_fractionx(i64 noundef %0) local_unnamed_addr #0 !dbg !28 {
  %2 = sitofp i64 %0 to double, !dbg !29
  %3 = fdiv double %2, 6.000000e+01, !dbg !36
  ret double %3, !dbg !37
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z20chrono_sum_durationsPKxi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #2 !dbg !38 {
  %3 = icmp sgt i32 %1, 0, !dbg !39
  br i1 %3, label %4, label %26, !dbg !40

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !39
  %6 = icmp ult i32 %1, 4, !dbg !40
  br i1 %6, label %20, label %7, !dbg !40

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !40
  br label %9, !dbg !40

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !41
  %11 = phi <4 x i64> [ zeroinitializer, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !42
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !43, !tbaa !46
  %14 = add <4 x i64> %13, %11, !dbg !50
  %15 = add nuw i64 %10, 4, !dbg !41
  %16 = icmp eq i64 %15, %8, !dbg !41
  br i1 %16, label %17, label %9, !dbg !41, !llvm.loop !53

17:                                               ; preds = %9
  %18 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %14), !dbg !40
  %19 = icmp eq i64 %8, %5, !dbg !40
  br i1 %19, label %23, label %20, !dbg !40

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi i64 [ 0, %4 ], [ %18, %17 ]
  br label %28, !dbg !40

23:                                               ; preds = %28, %17
  %24 = phi i64 [ %18, %17 ], [ %33, %28 ], !dbg !50
  %25 = sdiv i64 %24, 1000, !dbg !58
  br label %26, !dbg !58

26:                                               ; preds = %23, %2
  %27 = phi i64 [ 0, %2 ], [ %25, %23 ], !dbg !63
  ret i64 %27, !dbg !64

28:                                               ; preds = %20, %28
  %29 = phi i64 [ %34, %28 ], [ %21, %20 ]
  %30 = phi i64 [ %33, %28 ], [ %22, %20 ]
  %31 = getelementptr inbounds i64, ptr %0, i64 %29, !dbg !42
  %32 = load i64, ptr %31, align 8, !dbg !43, !tbaa !46
  %33 = add nsw i64 %32, %30, !dbg !50
  %34 = add nuw nsw i64 %29, 1, !dbg !41
  %35 = icmp eq i64 %34, %5, !dbg !39
  br i1 %35, label %23, label %28, !dbg !40, !llvm.loop !65
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i64 @_Z19chrono_elapsed_worki(i32 noundef %0) local_unnamed_addr #3 !dbg !66 {
  %2 = alloca i64, align 8
  %3 = tail call i64 @_ZNSt3__16chrono12steady_clock3nowEv() #6, !dbg !67
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2), !dbg !68
  store volatile i64 0, ptr %2, align 8, !dbg !69, !tbaa !70
  %4 = icmp sgt i32 %0, 0, !dbg !72
  br i1 %4, label %5, label %22, !dbg !73

5:                                                ; preds = %1
  %6 = zext nneg i32 %0 to i64, !dbg !72
  %7 = and i64 %6, 7, !dbg !73
  %8 = icmp ult i32 %0, 8, !dbg !73
  br i1 %8, label %11, label %9, !dbg !73

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483640, !dbg !73
  br label %25, !dbg !73

11:                                               ; preds = %25, %5
  %12 = phi i64 [ 0, %5 ], [ %51, %25 ]
  %13 = icmp eq i64 %7, 0, !dbg !73
  br i1 %13, label %22, label %14, !dbg !73

14:                                               ; preds = %11, %14
  %15 = phi i64 [ %19, %14 ], [ %12, %11 ]
  %16 = phi i64 [ %20, %14 ], [ 0, %11 ]
  %17 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %18 = add nsw i64 %17, %15, !dbg !75
  store volatile i64 %18, ptr %2, align 8, !dbg !76, !tbaa !70
  %19 = add nuw nsw i64 %15, 1, !dbg !77
  %20 = add i64 %16, 1, !dbg !73
  %21 = icmp eq i64 %20, %7, !dbg !73
  br i1 %21, label %22, label %14, !dbg !73, !llvm.loop !78

22:                                               ; preds = %11, %14, %1
  %23 = tail call i64 @_ZNSt3__16chrono12steady_clock3nowEv() #6, !dbg !80
  %24 = sub nsw i64 %23, %3, !dbg !81
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2), !dbg !87
  ret i64 %24, !dbg !88

25:                                               ; preds = %25, %9
  %26 = phi i64 [ 0, %9 ], [ %51, %25 ]
  %27 = phi i64 [ 0, %9 ], [ %52, %25 ]
  %28 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %29 = add nsw i64 %28, %26, !dbg !75
  store volatile i64 %29, ptr %2, align 8, !dbg !76, !tbaa !70
  %30 = or disjoint i64 %26, 1, !dbg !77
  %31 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %32 = add nsw i64 %31, %30, !dbg !75
  store volatile i64 %32, ptr %2, align 8, !dbg !76, !tbaa !70
  %33 = or disjoint i64 %26, 2, !dbg !77
  %34 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %35 = add nsw i64 %34, %33, !dbg !75
  store volatile i64 %35, ptr %2, align 8, !dbg !76, !tbaa !70
  %36 = or disjoint i64 %26, 3, !dbg !77
  %37 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %38 = add nsw i64 %37, %36, !dbg !75
  store volatile i64 %38, ptr %2, align 8, !dbg !76, !tbaa !70
  %39 = or disjoint i64 %26, 4, !dbg !77
  %40 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %41 = add nsw i64 %40, %39, !dbg !75
  store volatile i64 %41, ptr %2, align 8, !dbg !76, !tbaa !70
  %42 = or disjoint i64 %26, 5, !dbg !77
  %43 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %44 = add nsw i64 %43, %42, !dbg !75
  store volatile i64 %44, ptr %2, align 8, !dbg !76, !tbaa !70
  %45 = or disjoint i64 %26, 6, !dbg !77
  %46 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %47 = add nsw i64 %46, %45, !dbg !75
  store volatile i64 %47, ptr %2, align 8, !dbg !76, !tbaa !70
  %48 = or disjoint i64 %26, 7, !dbg !77
  %49 = load volatile i64, ptr %2, align 8, !dbg !74, !tbaa !70
  %50 = add nsw i64 %49, %48, !dbg !75
  store volatile i64 %50, ptr %2, align 8, !dbg !76, !tbaa !70
  %51 = add nuw nsw i64 %26, 8, !dbg !77
  %52 = add i64 %27, 8, !dbg !73
  %53 = icmp eq i64 %52, %10, !dbg !73
  br i1 %53, label %11, label %25, !dbg !73, !llvm.loop !89
}

; Function Attrs: nounwind
declare i64 @_ZNSt3__16chrono12steady_clock3nowEv() local_unnamed_addr #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z14chrono_comparexx(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !91 {
  %3 = mul nsw i64 %1, 1000, !dbg !92
  %4 = icmp sgt i64 %3, %0, !dbg !103
  ret i1 %4, !dbg !104
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z18chrono_floor_roundx(i64 noundef %0) local_unnamed_addr #0 !dbg !105 {
  %2 = sdiv i64 %0, 1000, !dbg !106
  %3 = mul nsw i64 %2, 1000, !dbg !113
  %4 = icmp sgt i64 %3, %0, !dbg !121
  %5 = sext i1 %4 to i64, !dbg !122
  %6 = add nsw i64 %2, %5, !dbg !122
  %7 = add nsw i64 %6, 1, !dbg !123
  %8 = mul i64 %6, -1000, !dbg !128
  %9 = add i64 %8, %0, !dbg !134
  %10 = mul nsw i64 %7, 1000, !dbg !135
  %11 = sub nsw i64 %10, %0, !dbg !141
  %12 = icmp slt i64 %9, %11, !dbg !142
  br i1 %12, label %18, label %13, !dbg !147

13:                                               ; preds = %1
  %14 = icmp slt i64 %11, %9, !dbg !148
  br i1 %14, label %18, label %15, !dbg !153

15:                                               ; preds = %13
  %16 = and i64 %6, 1, !dbg !154
  %17 = add nsw i64 %16, %6, !dbg !155
  br label %18, !dbg !156

18:                                               ; preds = %1, %13, %15
  %19 = phi i64 [ %17, %15 ], [ %6, %1 ], [ %7, %13 ], !dbg !157
  %20 = mul nsw i64 %6, 10, !dbg !158
  %21 = add nsw i64 %19, %20, !dbg !159
  ret i64 %21, !dbg !160
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z23chrono_time_point_shiftx(i64 noundef %0) local_unnamed_addr #0 !dbg !161 {
  %2 = add nsw i64 %0, 3600, !dbg !162
  ret i64 %2, !dbg !167
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s18_chrono_durations.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "chrono_to_ms", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 92, column: 79, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 89, type: !9, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__chrono/duration.h", directory: "")
!14 = distinct !DILocation(line: 107, column: 10, scope: !15, inlinedAt: !16)
!15 = distinct !DISubprogram(name: "duration_cast<std::__1::chrono::duration<long long, std::__1::ratio<1L, 1000000L> >, long long, std::__1::ratio<1L, 1L>, 0>", scope: !13, file: !13, line: 106, type: !9, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!16 = distinct !DILocation(line: 220, column: 16, scope: !17, inlinedAt: !18)
!17 = distinct !DISubprogram(name: "duration<long long, std::__1::ratio<1L, 1L>, 0>", scope: !13, file: !13, line: 219, type: !9, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = distinct !DILocation(line: 397, column: 14, scope: !19, inlinedAt: !20)
!19 = distinct !DISubprogram(name: "operator+<long long, std::__1::ratio<1L, 1L>, long long, std::__1::ratio<1L, 1000000L> >", scope: !13, file: !13, line: 395, type: !9, scopeLine: 395, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = distinct !DILocation(line: 6, column: 42, scope: !8)
!21 = !DILocation(line: 397, column: 33, scope: !19, inlinedAt: !20)
!22 = !DILocation(line: 83, column: 79, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 80, type: !9, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = distinct !DILocation(line: 107, column: 10, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "duration_cast<std::__1::chrono::duration<long long, std::__1::ratio<1L, 1000L> >, long long, std::__1::ratio<1L, 1000000L>, 0>", scope: !13, file: !13, line: 106, type: !9, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = distinct !DILocation(line: 7, column: 10, scope: !8)
!27 = !DILocation(line: 7, column: 3, scope: !8)
!28 = distinct !DISubprogram(name: "chrono_hours_fraction", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 83, column: 65, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 80, type: !9, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = distinct !DILocation(line: 107, column: 10, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "duration_cast<std::__1::chrono::duration<double, std::__1::ratio<3600L, 1L> >, long, std::__1::ratio<60L, 1L>, 0>", scope: !13, file: !13, line: 106, type: !9, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = distinct !DILocation(line: 220, column: 16, scope: !34, inlinedAt: !35)
!34 = distinct !DISubprogram(name: "duration<long, std::__1::ratio<60L, 1L>, 0>", scope: !13, file: !13, line: 219, type: !9, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = distinct !DILocation(line: 11, column: 42, scope: !28)
!36 = !DILocation(line: 83, column: 79, scope: !30, inlinedAt: !31)
!37 = !DILocation(line: 12, column: 3, scope: !28)
!38 = distinct !DISubprogram(name: "chrono_sum_durations", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = !DILocation(line: 17, column: 21, scope: !38)
!40 = !DILocation(line: 17, column: 3, scope: !38)
!41 = !DILocation(line: 17, column: 26, scope: !38)
!42 = !DILocation(line: 17, column: 52, scope: !38)
!43 = !DILocation(line: 210, column: 88, scope: !44, inlinedAt: !45)
!44 = distinct !DISubprogram(name: "duration<long long, 0>", scope: !13, file: !13, line: 210, type: !9, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = distinct !DILocation(line: 17, column: 40, scope: !38)
!46 = !{!47, !47, i64 0}
!47 = !{!"long long", !48, i64 0}
!48 = !{!"omnipotent char", !49, i64 0}
!49 = !{!"Simple C++ TBAA"}
!50 = !DILocation(line: 246, column: 12, scope: !51, inlinedAt: !52)
!51 = distinct !DISubprogram(name: "operator+=", scope: !13, file: !13, line: 245, type: !9, scopeLine: 245, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = distinct !DILocation(line: 17, column: 37, scope: !38)
!53 = distinct !{!53, !40, !54, !55, !56, !57}
!54 = !DILocation(line: 17, column: 57, scope: !38)
!55 = !{!"llvm.loop.mustprogress"}
!56 = !{!"llvm.loop.isvectorized", i32 1}
!57 = !{!"llvm.loop.unroll.runtime.disable"}
!58 = !DILocation(line: 83, column: 79, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 80, type: !9, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 107, column: 10, scope: !61, inlinedAt: !62)
!61 = distinct !DISubprogram(name: "duration_cast<std::__1::chrono::duration<long long, std::__1::ratio<1L, 1000000L> >, long long, std::__1::ratio<1L, 1000000000L>, 0>", scope: !13, file: !13, line: 106, type: !9, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = distinct !DILocation(line: 18, column: 10, scope: !38)
!63 = !DILocation(line: 0, scope: !38)
!64 = !DILocation(line: 18, column: 3, scope: !38)
!65 = distinct !{!65, !40, !54, !55, !57, !56}
!66 = distinct !DISubprogram(name: "chrono_elapsed_work", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = !DILocation(line: 22, column: 13, scope: !66)
!68 = !DILocation(line: 23, column: 3, scope: !66)
!69 = !DILocation(line: 23, column: 17, scope: !66)
!70 = !{!71, !71, i64 0}
!71 = !{!"long", !48, i64 0}
!72 = !DILocation(line: 24, column: 21, scope: !66)
!73 = !DILocation(line: 24, column: 3, scope: !66)
!74 = !DILocation(line: 24, column: 38, scope: !66)
!75 = !DILocation(line: 24, column: 43, scope: !66)
!76 = !DILocation(line: 24, column: 36, scope: !66)
!77 = !DILocation(line: 24, column: 26, scope: !66)
!78 = distinct !{!78, !79}
!79 = !{!"llvm.loop.unroll.disable"}
!80 = !DILocation(line: 25, column: 13, scope: !66)
!81 = !DILocation(line: 407, column: 33, scope: !82, inlinedAt: !83)
!82 = distinct !DISubprogram(name: "operator-<long long, std::__1::ratio<1L, 1000000000L>, long long, std::__1::ratio<1L, 1000000000L> >", scope: !13, file: !13, line: 405, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = distinct !DILocation(line: 214, column: 35, scope: !84, inlinedAt: !86)
!84 = distinct !DISubprogram(name: "operator-<std::__1::chrono::steady_clock, std::__1::chrono::duration<long long, std::__1::ratio<1L, 1000000000L> >, std::__1::chrono::duration<long long, std::__1::ratio<1L, 1000000000L> > >", scope: !85, file: !85, line: 213, type: !9, scopeLine: 213, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__chrono/time_point.h", directory: "")
!86 = distinct !DILocation(line: 26, column: 40, scope: !66)
!87 = !DILocation(line: 27, column: 1, scope: !66)
!88 = !DILocation(line: 26, column: 3, scope: !66)
!89 = distinct !{!89, !73, !90, !55}
!90 = !DILocation(line: 24, column: 45, scope: !66)
!91 = distinct !DISubprogram(name: "chrono_compare", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = !DILocation(line: 92, column: 79, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 89, type: !9, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 107, column: 10, scope: !95, inlinedAt: !96)
!95 = distinct !DISubprogram(name: "duration_cast<std::__1::chrono::duration<long long, std::__1::ratio<1L, 1000L> >, long long, std::__1::ratio<1L, 1L>, 0>", scope: !13, file: !13, line: 106, type: !9, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = distinct !DILocation(line: 220, column: 16, scope: !97, inlinedAt: !98)
!97 = distinct !DISubprogram(name: "duration<long long, std::__1::ratio<1L, 1L>, 0>", scope: !13, file: !13, line: 219, type: !9, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = distinct !DILocation(line: 337, column: 33, scope: !99, inlinedAt: !100)
!99 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 335, type: !9, scopeLine: 335, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = distinct !DILocation(line: 351, column: 10, scope: !101, inlinedAt: !102)
!101 = distinct !DISubprogram(name: "operator<<long long, std::__1::ratio<1L, 1000L>, long long, std::__1::ratio<1L, 1L> >", scope: !13, file: !13, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = distinct !DILocation(line: 30, column: 29, scope: !91)
!103 = !DILocation(line: 337, column: 31, scope: !99, inlinedAt: !100)
!104 = !DILocation(line: 30, column: 3, scope: !91)
!105 = distinct !DISubprogram(name: "chrono_floor_round", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = !DILocation(line: 83, column: 79, scope: !107, inlinedAt: !108)
!107 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 80, type: !9, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = distinct !DILocation(line: 107, column: 10, scope: !109, inlinedAt: !110)
!109 = distinct !DISubprogram(name: "duration_cast<std::__1::chrono::duration<long long, std::__1::ratio<1L, 1L> >, long long, std::__1::ratio<1L, 1000L>, 0>", scope: !13, file: !13, line: 106, type: !9, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = distinct !DILocation(line: 129, column: 21, scope: !111, inlinedAt: !112)
!111 = distinct !DISubprogram(name: "floor<std::__1::chrono::duration<long long, std::__1::ratio<1L, 1L> >, long long, std::__1::ratio<1L, 1000L>, 0>", scope: !13, file: !13, line: 128, type: !9, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = distinct !DILocation(line: 35, column: 10, scope: !105)
!113 = !DILocation(line: 92, column: 79, scope: !93, inlinedAt: !114)
!114 = distinct !DILocation(line: 107, column: 10, scope: !95, inlinedAt: !115)
!115 = distinct !DILocation(line: 220, column: 16, scope: !97, inlinedAt: !116)
!116 = distinct !DILocation(line: 337, column: 33, scope: !99, inlinedAt: !117)
!117 = distinct !DILocation(line: 351, column: 10, scope: !101, inlinedAt: !118)
!118 = distinct !DILocation(line: 359, column: 16, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "operator><long long, std::__1::ratio<1L, 1L>, long long, std::__1::ratio<1L, 1000L> >", scope: !13, file: !13, line: 358, type: !9, scopeLine: 358, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = distinct !DILocation(line: 130, column: 11, scope: !111, inlinedAt: !112)
!121 = !DILocation(line: 337, column: 31, scope: !99, inlinedAt: !117)
!122 = !DILocation(line: 130, column: 7, scope: !111, inlinedAt: !112)
!123 = !DILocation(line: 397, column: 33, scope: !124, inlinedAt: !125)
!124 = distinct !DISubprogram(name: "operator+<long long, std::__1::ratio<1L, 1L>, long long, std::__1::ratio<1L, 1L> >", scope: !13, file: !13, line: 395, type: !9, scopeLine: 395, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!125 = distinct !DILocation(line: 146, column: 33, scope: !126, inlinedAt: !127)
!126 = distinct !DISubprogram(name: "round<std::__1::chrono::duration<long long, std::__1::ratio<1L, 1L> >, long long, std::__1::ratio<1L, 1000L>, 0>", scope: !13, file: !13, line: 144, type: !9, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = distinct !DILocation(line: 35, column: 56, scope: !105)
!128 = !DILocation(line: 92, column: 79, scope: !93, inlinedAt: !129)
!129 = distinct !DILocation(line: 107, column: 10, scope: !95, inlinedAt: !130)
!130 = distinct !DILocation(line: 220, column: 16, scope: !97, inlinedAt: !131)
!131 = distinct !DILocation(line: 407, column: 35, scope: !132, inlinedAt: !133)
!132 = distinct !DISubprogram(name: "operator-<long long, std::__1::ratio<1L, 1000L>, long long, std::__1::ratio<1L, 1L> >", scope: !13, file: !13, line: 405, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!133 = distinct !DILocation(line: 147, column: 29, scope: !126, inlinedAt: !127)
!134 = !DILocation(line: 407, column: 33, scope: !132, inlinedAt: !133)
!135 = !DILocation(line: 92, column: 79, scope: !93, inlinedAt: !136)
!136 = distinct !DILocation(line: 107, column: 10, scope: !95, inlinedAt: !137)
!137 = distinct !DILocation(line: 220, column: 16, scope: !97, inlinedAt: !138)
!138 = distinct !DILocation(line: 407, column: 14, scope: !139, inlinedAt: !140)
!139 = distinct !DISubprogram(name: "operator-<long long, std::__1::ratio<1L, 1L>, long long, std::__1::ratio<1L, 1000L> >", scope: !13, file: !13, line: 405, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!140 = distinct !DILocation(line: 148, column: 33, scope: !126, inlinedAt: !127)
!141 = !DILocation(line: 407, column: 33, scope: !139, inlinedAt: !140)
!142 = !DILocation(line: 344, column: 26, scope: !143, inlinedAt: !144)
!143 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 343, type: !9, scopeLine: 343, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!144 = distinct !DILocation(line: 351, column: 10, scope: !145, inlinedAt: !146)
!145 = distinct !DISubprogram(name: "operator<<long long, std::__1::ratio<1L, 1000L>, long long, std::__1::ratio<1L, 1000L> >", scope: !13, file: !13, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!146 = distinct !DILocation(line: 149, column: 20, scope: !126, inlinedAt: !127)
!147 = !DILocation(line: 149, column: 7, scope: !126, inlinedAt: !127)
!148 = !DILocation(line: 344, column: 26, scope: !143, inlinedAt: !149)
!149 = distinct !DILocation(line: 351, column: 10, scope: !145, inlinedAt: !150)
!150 = distinct !DILocation(line: 359, column: 16, scope: !151, inlinedAt: !152)
!151 = distinct !DISubprogram(name: "operator><long long, std::__1::ratio<1L, 1000L>, long long, std::__1::ratio<1L, 1000L> >", scope: !13, file: !13, line: 358, type: !9, scopeLine: 358, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!152 = distinct !DILocation(line: 151, column: 20, scope: !126, inlinedAt: !127)
!153 = !DILocation(line: 151, column: 7, scope: !126, inlinedAt: !127)
!154 = !DILocation(line: 153, column: 26, scope: !126, inlinedAt: !127)
!155 = !DILocation(line: 153, column: 10, scope: !126, inlinedAt: !127)
!156 = !DILocation(line: 153, column: 3, scope: !126, inlinedAt: !127)
!157 = !DILocation(line: 0, scope: !126, inlinedAt: !127)
!158 = !DILocation(line: 35, column: 49, scope: !105)
!159 = !DILocation(line: 35, column: 54, scope: !105)
!160 = !DILocation(line: 35, column: 3, scope: !105)
!161 = distinct !DISubprogram(name: "chrono_time_point_shift", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = !DILocation(line: 246, column: 12, scope: !163, inlinedAt: !164)
!163 = distinct !DISubprogram(name: "operator+=", scope: !13, file: !13, line: 245, type: !9, scopeLine: 245, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!164 = distinct !DILocation(line: 63, column: 10, scope: !165, inlinedAt: !166)
!165 = distinct !DISubprogram(name: "operator+=", scope: !85, file: !85, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!166 = distinct !DILocation(line: 40, column: 6, scope: !161)
!167 = !DILocation(line: 41, column: 3, scope: !161)
