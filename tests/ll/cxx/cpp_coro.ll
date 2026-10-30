; ModuleID = 'cpp_coro.cpp'
source_filename = "cpp_coro.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%_Z3geni.Frame = type { ptr, ptr, %"struct.Task::promise_type", i32, i32, i2 }
%"struct.Task::promise_type" = type { i32 }

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z3geni(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = tail call noalias noundef nonnull dereferenceable(32) ptr @_Znwm(i64 noundef 32) #6, !dbg !11
  store ptr @_Z3geni.resume, ptr %2, align 8, !dbg !11
  %3 = getelementptr inbounds %_Z3geni.Frame, ptr %2, i64 0, i32 1, !dbg !11
  store ptr @_Z3geni.destroy, ptr %3, align 8, !dbg !11
  %4 = getelementptr inbounds %_Z3geni.Frame, ptr %2, i64 0, i32 2, !dbg !11
  %5 = getelementptr inbounds %_Z3geni.Frame, ptr %2, i64 0, i32 3, !dbg !11
  store i32 %0, ptr %5, align 4, !dbg !11
  store i32 %0, ptr %4, align 4, !dbg !11, !tbaa !12
  %6 = getelementptr inbounds %_Z3geni.Frame, ptr %2, i64 0, i32 5, !dbg !11
  store i2 0, ptr %6, align 1, !dbg !11
  ret ptr %2, !dbg !11
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z5drivev() local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !17 {
  ret i32 6, !dbg !18
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal fastcc void @_Z3geni.resume(ptr nocapture noundef nonnull align 8 dereferenceable(32) %0) #4 personality ptr @__gxx_personality_v0 !dbg !19 {
  %2 = getelementptr inbounds %_Z3geni.Frame, ptr %0, i64 0, i32 2, !dbg !20
  %3 = getelementptr inbounds %_Z3geni.Frame, ptr %0, i64 0, i32 5
  %4 = load i2, ptr %3, align 4
  %5 = icmp eq i2 %4, 0
  br i1 %5, label %6, label %13

6:                                                ; preds = %1
  %7 = getelementptr inbounds %_Z3geni.Frame, ptr %0, i64 0, i32 3, !dbg !21
  %8 = load i32, ptr %7, align 4, !dbg !21
  %9 = icmp sgt i32 %8, 0, !dbg !21
  br i1 %9, label %10, label %20, !dbg !22

10:                                               ; preds = %13, %6
  %11 = phi i32 [ 0, %6 ], [ %18, %13 ]
  %12 = getelementptr inbounds %_Z3geni.Frame, ptr %0, i64 0, i32 4, !dbg !23
  store i32 %11, ptr %12, align 8, !dbg !23
  store i32 %11, ptr %2, align 8, !dbg !23, !tbaa !12
  store i2 1, ptr %3, align 4, !dbg !26
  br label %22, !dbg !26

13:                                               ; preds = %1
  %14 = getelementptr inbounds %_Z3geni.Frame, ptr %0, i64 0, i32 4, !dbg !27
  %15 = load i32, ptr %14, align 8, !dbg !27
  %16 = getelementptr inbounds %_Z3geni.Frame, ptr %0, i64 0, i32 3, !dbg !27
  %17 = load i32, ptr %16, align 4, !dbg !27
  %18 = add nuw nsw i32 %15, 1, !dbg !27
  %19 = icmp eq i32 %18, %17, !dbg !21
  br i1 %19, label %20, label %10, !dbg !22, !llvm.loop !28

20:                                               ; preds = %13, %6
  %21 = phi i32 [ %17, %13 ], [ %8, %6 ], !dbg !31
  store i32 %21, ptr %2, align 8, !dbg !31, !tbaa !12
  store ptr null, ptr %0, align 8, !dbg !20
  br label %22, !dbg !20

22:                                               ; preds = %10, %20
  ret void, !dbg !20
}

; Function Attrs: mustprogress nounwind uwtable
define internal fastcc void @_Z3geni.destroy(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 personality ptr @__gxx_personality_v0 !dbg !34 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #7, !dbg !35
  ret void, !dbg !35
}

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { allocsize(0) }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "cpp_coro.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "gen", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 6, scope: !8)
!12 = !{!13, !14, i64 0}
!13 = !{!"_ZTSN4Task12promise_typeE", !14, i64 0}
!14 = !{!"int", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C++ TBAA"}
!17 = distinct !DISubprogram(name: "drive", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = !DILocation(line: 4, column: 118, scope: !17)
!19 = distinct !DISubprogram(name: "gen", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = !DILocation(line: 3, column: 6, scope: !19)
!21 = !DILocation(line: 3, column: 37, scope: !19)
!22 = !DILocation(line: 3, column: 19, scope: !19)
!23 = !DILocation(line: 2, column: 375, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "yield_value", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = distinct !DILocation(line: 3, column: 47, scope: !19)
!26 = !DILocation(line: 3, column: 47, scope: !19)
!27 = !DILocation(line: 3, column: 43, scope: !19)
!28 = distinct !{!28, !22, !29, !30}
!29 = !DILocation(line: 3, column: 56, scope: !19)
!30 = !{!"llvm.loop.mustprogress"}
!31 = !DILocation(line: 2, column: 295, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "return_value", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = distinct !DILocation(line: 3, column: 59, scope: !19)
!34 = distinct !DISubprogram(name: "gen", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 3, column: 6, scope: !34)
