; ModuleID = 't09_ctad_guides.cpp'
source_filename = "t09_ctad_guides.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z14t09_buffer_sumiiii(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = add i32 %0, 4, !dbg !11
  %6 = add i32 %5, %1, !dbg !11
  %7 = add i32 %6, %2, !dbg !11
  %8 = add i32 %7, %3, !dbg !14
  ret i32 %8, !dbg !15
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef double @_Z12t09_span_sumRNSt3__16vectorIdNS_9allocatorIdEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #1 !dbg !16 {
  %2 = load ptr, ptr %0, align 8, !dbg !17, !tbaa !21
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !28
  %4 = load ptr, ptr %3, align 8, !dbg !28, !tbaa !31
  %5 = icmp eq ptr %2, %4, !dbg !32
  br i1 %5, label %6, label %8, !dbg !32

6:                                                ; preds = %8, %1
  %7 = phi double [ 0.000000e+00, %1 ], [ %12, %8 ], !dbg !33
  ret double %7, !dbg !34

8:                                                ; preds = %1, %8
  %9 = phi double [ %12, %8 ], [ 0.000000e+00, %1 ]
  %10 = phi ptr [ %13, %8 ], [ %2, %1 ]
  %11 = load double, ptr %10, align 8, !dbg !32, !tbaa !35
  %12 = fadd double %9, %11, !dbg !37
  %13 = getelementptr inbounds double, ptr %10, i64 1, !dbg !32
  %14 = icmp eq ptr %13, %4, !dbg !32
  br i1 %14, label %6, label %8, !dbg !32, !llvm.loop !38
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z9t09_scalePfPKfmf(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i64 noundef %2, float noundef %3) local_unnamed_addr #2 !dbg !41 {
  %5 = icmp eq i64 %2, 0, !dbg !42
  br i1 %5, label %25, label %6, !dbg !43

6:                                                ; preds = %4
  %7 = icmp ult i64 %2, 8, !dbg !43
  br i1 %7, label %23, label %8, !dbg !43

8:                                                ; preds = %6
  %9 = and i64 %2, -8, !dbg !43
  %10 = insertelement <8 x float> poison, float %3, i64 0, !dbg !43
  %11 = shufflevector <8 x float> %10, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !43
  br label %12, !dbg !43

12:                                               ; preds = %12, %8
  %13 = phi i64 [ 0, %8 ], [ %19, %12 ], !dbg !44
  %14 = getelementptr inbounds float, ptr %1, i64 %13, !dbg !45
  %15 = load <8 x float>, ptr %14, align 4, !dbg !45, !tbaa !46
  %16 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %15, <8 x float> %15, <8 x float> <float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00>), !dbg !48
  %17 = fmul <8 x float> %16, %11, !dbg !53
  %18 = getelementptr inbounds float, ptr %0, i64 %13, !dbg !54
  store <8 x float> %17, ptr %18, align 4, !dbg !55, !tbaa !46
  %19 = add nuw i64 %13, 8, !dbg !44
  %20 = icmp eq i64 %19, %9, !dbg !44
  br i1 %20, label %21, label %12, !dbg !44, !llvm.loop !56

21:                                               ; preds = %12
  %22 = icmp eq i64 %9, %2, !dbg !43
  br i1 %22, label %25, label %23, !dbg !43

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %9, %21 ]
  br label %26, !dbg !43

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !61

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %33, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !45
  %29 = load float, ptr %28, align 4, !dbg !45, !tbaa !46
  %30 = tail call noundef float @llvm.fmuladd.f32(float %29, float %29, float 1.000000e+00), !dbg !48
  %31 = fmul float %30, %3, !dbg !53
  %32 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !54
  store float %31, ptr %32, align 4, !dbg !55, !tbaa !46
  %33 = add nuw i64 %27, 1, !dbg !44
  %34 = icmp eq i64 %33, %2, !dbg !42
  br i1 %34, label %25, label %26, !dbg !43, !llvm.loop !62
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z8t09_miscv() local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !63 {
  ret i64 51, !dbg !64
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t09_ctad_guides.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "t09_buffer_sum", scope: !1, file: !1, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 12, column: 64, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "sum", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 52, column: 14, scope: !8)
!14 = !DILocation(line: 52, column: 20, scope: !8)
!15 = !DILocation(line: 52, column: 3, scope: !8)
!16 = distinct !DISubprogram(name: "t09_span_sum", scope: !1, file: !1, line: 55, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = !DILocation(line: 1369, column: 28, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "begin", scope: !19, file: !19, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!20 = distinct !DILocation(line: 56, column: 12, scope: !16)
!21 = !{!22, !23, i64 0}
!22 = !{!"_ZTSNSt3__16vectorIdNS_9allocatorIdEEEE", !23, i64 0, !23, i64 8, !26, i64 16}
!23 = !{!"any pointer", !24, i64 0}
!24 = !{!"omnipotent char", !25, i64 0}
!25 = !{!"Simple C++ TBAA"}
!26 = !{!"_ZTSNSt3__117__compressed_pairIPdNS_9allocatorIdEEEE", !27, i64 0}
!27 = !{!"_ZTSNSt3__122__compressed_pair_elemIPdLi0ELb0EEE", !23, i64 0}
!28 = !DILocation(line: 1381, column: 28, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "end", scope: !19, file: !19, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = distinct !DILocation(line: 56, column: 23, scope: !16)
!31 = !{!22, !23, i64 8}
!32 = !DILocation(line: 58, column: 17, scope: !16)
!33 = !DILocation(line: 0, scope: !16)
!34 = !DILocation(line: 59, column: 3, scope: !16)
!35 = !{!36, !36, i64 0}
!36 = !{!"double", !24, i64 0}
!37 = !DILocation(line: 58, column: 26, scope: !16)
!38 = distinct !{!38, !39, !40}
!39 = !DILocation(line: 58, column: 3, scope: !16)
!40 = !DILocation(line: 58, column: 29, scope: !16)
!41 = distinct !DISubprogram(name: "t09_scale", scope: !1, file: !1, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 64, column: 29, scope: !41)
!43 = !DILocation(line: 64, column: 3, scope: !41)
!44 = !DILocation(line: 64, column: 34, scope: !41)
!45 = !DILocation(line: 64, column: 51, scope: !41)
!46 = !{!47, !47, i64 0}
!47 = !{!"float", !24, i64 0}
!48 = !DILocation(line: 63, column: 40, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 43, column: 48, scope: !51, inlinedAt: !52)
!51 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = distinct !DILocation(line: 64, column: 48, scope: !41)
!53 = !DILocation(line: 43, column: 46, scope: !51, inlinedAt: !52)
!54 = !DILocation(line: 64, column: 39, scope: !41)
!55 = !DILocation(line: 64, column: 46, scope: !41)
!56 = distinct !{!56, !43, !57, !58, !59, !60}
!57 = !DILocation(line: 64, column: 56, scope: !41)
!58 = !{!"llvm.loop.mustprogress"}
!59 = !{!"llvm.loop.isvectorized", i32 1}
!60 = !{!"llvm.loop.unroll.runtime.disable"}
!61 = !DILocation(line: 65, column: 1, scope: !41)
!62 = distinct !{!62, !43, !57, !58, !60, !59}
!63 = distinct !DISubprogram(name: "t09_misc", scope: !1, file: !1, line: 67, type: !9, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = !DILocation(line: 73, column: 1, scope: !63)
