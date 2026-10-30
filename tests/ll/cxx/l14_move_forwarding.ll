; ModuleID = 'l14_move_forwarding.cpp'
source_filename = "l14_move_forwarding.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Buffer = type <{ ptr, i32, [4 x i8] }>

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z11sink_lvalueRK6Buffer(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0) local_unnamed_addr #0 !dbg !8 {
  %2 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !11
  %3 = load i32, ptr %2, align 8, !dbg !11, !tbaa !12
  %4 = add nsw i32 %3, 1, !dbg !18
  ret i32 %4, !dbg !19
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i32 @_Z11sink_rvalueO6Buffer(ptr nocapture noundef nonnull align 8 dereferenceable(12) %0) local_unnamed_addr #1 !dbg !20 {
  %2 = load ptr, ptr %0, align 8, !dbg !21, !tbaa !24
  %3 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !25
  %4 = load i32, ptr %3, align 8, !dbg !25, !tbaa !12
  store ptr null, ptr %0, align 8, !dbg !26, !tbaa !24
  store i32 0, ptr %3, align 8, !dbg !27, !tbaa !12
  %5 = icmp eq ptr %2, null, !dbg !28
  br i1 %5, label %7, label %6, !dbg !28

6:                                                ; preds = %1
  tail call void @_ZdaPv(ptr noundef nonnull %2) #8, !dbg !28
  br label %7, !dbg !28

7:                                                ; preds = %1, %6
  %8 = add nsw i32 %4, 2, !dbg !31
  ret i32 %8, !dbg !32
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z12use_dispatchj(i32 noundef %0) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !33 {
  %2 = shl i32 %0, 2, !dbg !34
  %3 = add i32 %2, 5, !dbg !34
  ret i32 %3, !dbg !35
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress uwtable
define dso_local void @_Z11make_bufferj(ptr dead_on_unwind noalias nocapture writable writeonly sret(%struct.Buffer) align 8 %0, i32 noundef %1) local_unnamed_addr #3 !dbg !36 {
  %3 = zext i32 %1 to i64, !dbg !37
  %4 = tail call noalias noundef nonnull ptr @_Znam(i64 noundef %3) #9, !dbg !40
  store ptr %4, ptr %0, align 8, !dbg !41, !tbaa !24
  %5 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !42
  store i32 %1, ptr %5, align 8, !dbg !42, !tbaa !12
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %4, i8 0, i64 %3, i1 false), !dbg !43
  store i8 120, ptr %4, align 1, !dbg !44, !tbaa !45
  ret void, !dbg !46
}

; Function Attrs: mustprogress uwtable
define dso_local noundef nonnull ptr @_Z9heap_copyRK6Buffer(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !47 {
  %2 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #9, !dbg !48
  %3 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !51
  %4 = load i32, ptr %3, align 8, !dbg !51, !tbaa !12
  %5 = zext i32 %4 to i64, !dbg !54
  %6 = invoke noalias noundef nonnull ptr @_Znam(i64 noundef %5) #9
          to label %9 unwind label %7, !dbg !55

7:                                                ; preds = %1
  %8 = landingpad { ptr, i32 }
          cleanup, !dbg !56
  tail call void @_ZdlPv(ptr noundef nonnull %2) #8, !dbg !48
  resume { ptr, i32 } %8, !dbg !48

9:                                                ; preds = %1
  store ptr %6, ptr %2, align 8, !dbg !57, !tbaa !24
  %10 = getelementptr inbounds %struct.Buffer, ptr %2, i64 0, i32 1, !dbg !58
  store i32 %4, ptr %10, align 8, !dbg !58, !tbaa !12
  %11 = load ptr, ptr %0, align 8, !dbg !59, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %6, ptr align 1 %11, i64 %5, i1 false), !dbg !60
  ret ptr %2, !dbg !61
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z9heap_moveR6Buffer(ptr nocapture noundef nonnull align 8 dereferenceable(12) %0) local_unnamed_addr #3 !dbg !62 {
  %2 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #9, !dbg !63
  %3 = load ptr, ptr %0, align 8, !dbg !66, !tbaa !24
  store ptr %3, ptr %2, align 8, !dbg !68, !tbaa !24
  %4 = getelementptr inbounds %struct.Buffer, ptr %2, i64 0, i32 1, !dbg !69
  %5 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !70
  %6 = load i32, ptr %5, align 8, !dbg !70, !tbaa !12
  store i32 %6, ptr %4, align 8, !dbg !69, !tbaa !12
  store ptr null, ptr %0, align 8, !dbg !71, !tbaa !24
  store i32 0, ptr %5, align 8, !dbg !72, !tbaa !12
  ret ptr %2, !dbg !73
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z6assignR6BufferS0_(ptr nocapture noundef nonnull align 8 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %1) local_unnamed_addr #3 !dbg !74 {
  %3 = getelementptr inbounds %struct.Buffer, ptr %1, i64 0, i32 1, !dbg !75
  %4 = load i32, ptr %3, align 8, !dbg !75, !tbaa !12
  %5 = zext i32 %4 to i64, !dbg !77
  %6 = tail call noalias noundef nonnull ptr @_Znam(i64 noundef %5) #9, !dbg !78
  %7 = load ptr, ptr %1, align 8, !dbg !79, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %6, ptr align 1 %7, i64 %5, i1 false), !dbg !80
  %8 = load ptr, ptr %0, align 8, !dbg !81, !tbaa !87
  store ptr %6, ptr %0, align 8, !dbg !88, !tbaa !87
  %9 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !89
  store i32 %4, ptr %9, align 8, !dbg !90, !tbaa !93
  %10 = icmp eq ptr %8, null, !dbg !94
  br i1 %10, label %12, label %11, !dbg !94

11:                                               ; preds = %2
  tail call void @_ZdaPv(ptr noundef nonnull %8) #8, !dbg !94
  br label %12, !dbg !94

12:                                               ; preds = %2, %11
  ret void, !dbg !96
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z11assign_moveR6BufferS0_(ptr nocapture noundef nonnull align 8 dereferenceable(12) %0, ptr nocapture noundef nonnull align 8 dereferenceable(12) %1) local_unnamed_addr #1 !dbg !97 {
  %3 = load ptr, ptr %1, align 8, !dbg !98, !tbaa !24
  %4 = getelementptr inbounds %struct.Buffer, ptr %1, i64 0, i32 1, !dbg !100
  %5 = load i32, ptr %4, align 8, !dbg !100, !tbaa !12
  store ptr null, ptr %1, align 8, !dbg !101, !tbaa !24
  store i32 0, ptr %4, align 8, !dbg !102, !tbaa !12
  %6 = load ptr, ptr %0, align 8, !dbg !103, !tbaa !87
  store ptr %3, ptr %0, align 8, !dbg !106, !tbaa !87
  %7 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !107
  store i32 %5, ptr %7, align 8, !dbg !108, !tbaa !93
  %8 = icmp eq ptr %6, null, !dbg !110
  br i1 %8, label %10, label %9, !dbg !110

9:                                                ; preds = %2
  tail call void @_ZdaPv(ptr noundef nonnull %6) #8, !dbg !110
  br label %10, !dbg !110

10:                                               ; preds = %2, %9
  ret void, !dbg !112
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z9swap_bufsR6BufferS0_(ptr nocapture noundef nonnull align 8 dereferenceable(12) %0, ptr nocapture noundef nonnull align 8 dereferenceable(12) %1) local_unnamed_addr #1 !dbg !113 {
  %3 = load ptr, ptr %0, align 8, !dbg !114, !tbaa !24
  %4 = getelementptr inbounds %struct.Buffer, ptr %0, i64 0, i32 1, !dbg !118
  %5 = load i32, ptr %4, align 8, !dbg !118, !tbaa !12
  store ptr null, ptr %0, align 8, !dbg !119, !tbaa !24
  store i32 0, ptr %4, align 8, !dbg !120, !tbaa !12
  %6 = load ptr, ptr %1, align 8, !dbg !121, !tbaa !24
  %7 = getelementptr inbounds %struct.Buffer, ptr %1, i64 0, i32 1, !dbg !123
  %8 = load i32, ptr %7, align 8, !dbg !123, !tbaa !12
  store ptr null, ptr %1, align 8, !dbg !124, !tbaa !24
  store i32 0, ptr %7, align 8, !dbg !125, !tbaa !12
  %9 = load ptr, ptr %0, align 8, !dbg !126, !tbaa !87
  store ptr %6, ptr %0, align 8, !dbg !129, !tbaa !87
  store i32 %8, ptr %4, align 8, !dbg !130, !tbaa !93
  %10 = icmp eq ptr %9, null, !dbg !132
  br i1 %10, label %12, label %11, !dbg !132

11:                                               ; preds = %2
  tail call void @_ZdaPv(ptr noundef nonnull %9) #8, !dbg !132
  br label %12, !dbg !132

12:                                               ; preds = %11, %2
  %13 = load ptr, ptr %1, align 8, !dbg !134, !tbaa !87
  store ptr %3, ptr %1, align 8, !dbg !137, !tbaa !87
  store i32 %5, ptr %7, align 8, !dbg !138, !tbaa !93
  %14 = icmp eq ptr %13, null, !dbg !140
  br i1 %14, label %16, label %15, !dbg !140

15:                                               ; preds = %12
  tail call void @_ZdaPv(ptr noundef nonnull %13) #8, !dbg !140
  br label %16, !dbg !140

16:                                               ; preds = %12, %15
  ret void, !dbg !142
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdaPv(ptr noundef) local_unnamed_addr #4

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znam(i64 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #7

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #5

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { builtin nounwind }
attributes #9 = { builtin allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l14_move_forwarding.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "sink_lvalue", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 15, column: 54, scope: !8)
!12 = !{!13, !17, i64 8}
!13 = !{!"_ZTS6Buffer", !14, i64 0, !17, i64 8}
!14 = !{!"any pointer", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C++ TBAA"}
!17 = !{!"int", !15, i64 0}
!18 = !DILocation(line: 15, column: 45, scope: !8)
!19 = !DILocation(line: 15, column: 36, scope: !8)
!20 = distinct !DISubprogram(name: "sink_rvalue", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = !DILocation(line: 10, column: 40, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "Buffer", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = distinct !DILocation(line: 16, column: 38, scope: !20)
!24 = !{!13, !14, i64 0}
!25 = !DILocation(line: 10, column: 53, scope: !22, inlinedAt: !23)
!26 = !DILocation(line: 10, column: 67, scope: !22, inlinedAt: !23)
!27 = !DILocation(line: 10, column: 84, scope: !22, inlinedAt: !23)
!28 = !DILocation(line: 12, column: 15, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "~Buffer", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = distinct !DILocation(line: 16, column: 86, scope: !20)
!31 = !DILocation(line: 16, column: 68, scope: !20)
!32 = !DILocation(line: 16, column: 86, scope: !20)
!33 = distinct !DISubprogram(name: "use_dispatch", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 31, column: 5, scope: !33)
!35 = !DILocation(line: 33, column: 1, scope: !33)
!36 = distinct !DISubprogram(name: "make_buffer", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DILocation(line: 8, column: 47, scope: !38, inlinedAt: !39)
!38 = distinct !DISubprogram(name: "Buffer", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = distinct !DILocation(line: 36, column: 10, scope: !36)
!40 = !DILocation(line: 8, column: 38, scope: !38, inlinedAt: !39)
!41 = !DILocation(line: 8, column: 33, scope: !38, inlinedAt: !39)
!42 = !DILocation(line: 8, column: 52, scope: !38, inlinedAt: !39)
!43 = !DILocation(line: 8, column: 61, scope: !38, inlinedAt: !39)
!44 = !DILocation(line: 37, column: 13, scope: !36)
!45 = !{!15, !15, i64 0}
!46 = !DILocation(line: 39, column: 1, scope: !36)
!47 = distinct !DISubprogram(name: "heap_copy", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DILocation(line: 24, column: 10, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "construct<Buffer, const Buffer &>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 41, column: 45, scope: !47)
!51 = !DILocation(line: 9, column: 45, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "Buffer", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 24, column: 14, scope: !49, inlinedAt: !50)
!54 = !DILocation(line: 9, column: 43, scope: !52, inlinedAt: !53)
!55 = !DILocation(line: 9, column: 34, scope: !52, inlinedAt: !53)
!56 = !DILocation(line: 25, column: 1, scope: !49, inlinedAt: !50)
!57 = !DILocation(line: 9, column: 29, scope: !52, inlinedAt: !53)
!58 = !DILocation(line: 9, column: 52, scope: !52, inlinedAt: !53)
!59 = !DILocation(line: 9, column: 85, scope: !52, inlinedAt: !53)
!60 = !DILocation(line: 9, column: 65, scope: !52, inlinedAt: !53)
!61 = !DILocation(line: 41, column: 38, scope: !47)
!62 = distinct !DISubprogram(name: "heap_move", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 24, column: 10, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "construct<Buffer, Buffer>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = distinct !DILocation(line: 42, column: 39, scope: !62)
!66 = !DILocation(line: 10, column: 40, scope: !22, inlinedAt: !67)
!67 = distinct !DILocation(line: 24, column: 14, scope: !64, inlinedAt: !65)
!68 = !DILocation(line: 10, column: 33, scope: !22, inlinedAt: !67)
!69 = !DILocation(line: 10, column: 47, scope: !22, inlinedAt: !67)
!70 = !DILocation(line: 10, column: 53, scope: !22, inlinedAt: !67)
!71 = !DILocation(line: 10, column: 67, scope: !22, inlinedAt: !67)
!72 = !DILocation(line: 10, column: 84, scope: !22, inlinedAt: !67)
!73 = !DILocation(line: 42, column: 32, scope: !62)
!74 = distinct !DISubprogram(name: "assign", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = !DILocation(line: 9, column: 45, scope: !52, inlinedAt: !76)
!76 = distinct !DILocation(line: 43, column: 47, scope: !74)
!77 = !DILocation(line: 9, column: 43, scope: !52, inlinedAt: !76)
!78 = !DILocation(line: 9, column: 34, scope: !52, inlinedAt: !76)
!79 = !DILocation(line: 9, column: 85, scope: !52, inlinedAt: !76)
!80 = !DILocation(line: 9, column: 65, scope: !52, inlinedAt: !76)
!81 = !DILocation(line: 42, column: 11, scope: !82, inlinedAt: !84)
!82 = distinct !DISubprogram(name: "swap<char *>", scope: !83, file: !83, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!84 = distinct !DILocation(line: 11, column: 42, scope: !85, inlinedAt: !86)
!85 = distinct !DISubprogram(name: "operator=", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = distinct !DILocation(line: 43, column: 45, scope: !74)
!87 = !{!14, !14, i64 0}
!88 = !DILocation(line: 43, column: 7, scope: !82, inlinedAt: !84)
!89 = !DILocation(line: 11, column: 77, scope: !85, inlinedAt: !86)
!90 = !DILocation(line: 43, column: 7, scope: !91, inlinedAt: !92)
!91 = distinct !DISubprogram(name: "swap<unsigned int>", scope: !83, file: !83, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = distinct !DILocation(line: 11, column: 67, scope: !85, inlinedAt: !86)
!93 = !{!17, !17, i64 0}
!94 = !DILocation(line: 12, column: 15, scope: !29, inlinedAt: !95)
!95 = distinct !DILocation(line: 43, column: 41, scope: !74)
!96 = !DILocation(line: 43, column: 52, scope: !74)
!97 = distinct !DISubprogram(name: "assign_move", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = !DILocation(line: 10, column: 40, scope: !22, inlinedAt: !99)
!99 = distinct !DILocation(line: 44, column: 52, scope: !97)
!100 = !DILocation(line: 10, column: 53, scope: !22, inlinedAt: !99)
!101 = !DILocation(line: 10, column: 67, scope: !22, inlinedAt: !99)
!102 = !DILocation(line: 10, column: 84, scope: !22, inlinedAt: !99)
!103 = !DILocation(line: 42, column: 11, scope: !82, inlinedAt: !104)
!104 = distinct !DILocation(line: 11, column: 42, scope: !85, inlinedAt: !105)
!105 = distinct !DILocation(line: 44, column: 50, scope: !97)
!106 = !DILocation(line: 43, column: 7, scope: !82, inlinedAt: !104)
!107 = !DILocation(line: 11, column: 77, scope: !85, inlinedAt: !105)
!108 = !DILocation(line: 43, column: 7, scope: !91, inlinedAt: !109)
!109 = distinct !DILocation(line: 11, column: 67, scope: !85, inlinedAt: !105)
!110 = !DILocation(line: 12, column: 15, scope: !29, inlinedAt: !111)
!111 = distinct !DILocation(line: 44, column: 46, scope: !97)
!112 = !DILocation(line: 44, column: 68, scope: !97)
!113 = distinct !DISubprogram(name: "swap_bufs", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!114 = !DILocation(line: 10, column: 40, scope: !22, inlinedAt: !115)
!115 = distinct !DILocation(line: 42, column: 7, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "swap<Buffer>", scope: !83, file: !83, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = distinct !DILocation(line: 45, column: 40, scope: !113)
!118 = !DILocation(line: 10, column: 53, scope: !22, inlinedAt: !115)
!119 = !DILocation(line: 10, column: 67, scope: !22, inlinedAt: !115)
!120 = !DILocation(line: 10, column: 84, scope: !22, inlinedAt: !115)
!121 = !DILocation(line: 10, column: 40, scope: !22, inlinedAt: !122)
!122 = distinct !DILocation(line: 43, column: 9, scope: !116, inlinedAt: !117)
!123 = !DILocation(line: 10, column: 53, scope: !22, inlinedAt: !122)
!124 = !DILocation(line: 10, column: 67, scope: !22, inlinedAt: !122)
!125 = !DILocation(line: 10, column: 84, scope: !22, inlinedAt: !122)
!126 = !DILocation(line: 42, column: 11, scope: !82, inlinedAt: !127)
!127 = distinct !DILocation(line: 11, column: 42, scope: !85, inlinedAt: !128)
!128 = distinct !DILocation(line: 43, column: 7, scope: !116, inlinedAt: !117)
!129 = !DILocation(line: 43, column: 7, scope: !82, inlinedAt: !127)
!130 = !DILocation(line: 43, column: 7, scope: !91, inlinedAt: !131)
!131 = distinct !DILocation(line: 11, column: 67, scope: !85, inlinedAt: !128)
!132 = !DILocation(line: 12, column: 15, scope: !29, inlinedAt: !133)
!133 = distinct !DILocation(line: 43, column: 3, scope: !116, inlinedAt: !117)
!134 = !DILocation(line: 42, column: 11, scope: !82, inlinedAt: !135)
!135 = distinct !DILocation(line: 11, column: 42, scope: !85, inlinedAt: !136)
!136 = distinct !DILocation(line: 44, column: 7, scope: !116, inlinedAt: !117)
!137 = !DILocation(line: 43, column: 7, scope: !82, inlinedAt: !135)
!138 = !DILocation(line: 43, column: 7, scope: !91, inlinedAt: !139)
!139 = distinct !DILocation(line: 11, column: 67, scope: !85, inlinedAt: !136)
!140 = !DILocation(line: 12, column: 15, scope: !29, inlinedAt: !141)
!141 = distinct !DILocation(line: 44, column: 3, scope: !116, inlinedAt: !117)
!142 = !DILocation(line: 45, column: 57, scope: !113)
