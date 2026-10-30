; ModuleID = 'l07_coroutines.cpp'
source_filename = "l07_coroutines.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Generator = type { %"struct.std::__1::coroutine_handle" }
%"struct.std::__1::coroutine_handle" = type { ptr }
%_Z3fibi.Frame = type { ptr, ptr, %"struct.Generator::promise_type", i32, i32, i32, i32, i2 }
%"struct.Generator::promise_type" = type { i32 }
%struct.Task = type { %"struct.std::__1::coroutine_handle.1" }
%"struct.std::__1::coroutine_handle.1" = type { ptr }
%_Z7computei.Frame = type { ptr, ptr, %"struct.Task::promise_type", i1 }
%"struct.Task::promise_type" = type { i32 }

; Function Attrs: mustprogress uwtable
define dso_local void @_Z3fibi(ptr dead_on_unwind nocapture writable writeonly sret(%struct.Generator) align 8 %0, i32 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %3 = tail call noalias noundef nonnull dereferenceable(40) ptr @_Znwm(i64 noundef 40) #7, !dbg !11
  store ptr @_Z3fibi.resume, ptr %3, align 8, !dbg !11
  %4 = getelementptr inbounds %_Z3fibi.Frame, ptr %3, i64 0, i32 1, !dbg !11
  store ptr @_Z3fibi.destroy, ptr %4, align 8, !dbg !11
  %5 = getelementptr inbounds %_Z3fibi.Frame, ptr %3, i64 0, i32 2, !dbg !11
  %6 = getelementptr inbounds %_Z3fibi.Frame, ptr %3, i64 0, i32 3, !dbg !11
  store i32 %1, ptr %6, align 4, !dbg !11
  store i32 %1, ptr %5, align 4, !dbg !11, !tbaa !12
  store ptr %3, ptr %0, align 8, !dbg !17, !tbaa.struct !22, !alias.scope !25
  %7 = getelementptr inbounds %_Z3fibi.Frame, ptr %3, i64 0, i32 7, !dbg !11
  store i2 0, ptr %7, align 1, !dbg !11
  ret void, !dbg !11
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z7sum_fibi(i32 noundef %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !28 {
  %2 = icmp slt i32 %0, 2, !dbg !29
  br i1 %2, label %48, label %3, !dbg !29, !llvm.loop !37

3:                                                ; preds = %1
  %4 = add nsw i32 %0, -1, !dbg !40
  %5 = add nsw i32 %0, -2, !dbg !40
  %6 = and i32 %4, 7, !dbg !40
  %7 = icmp ult i32 %5, 7, !dbg !40
  br i1 %7, label %33, label %8, !dbg !40

8:                                                ; preds = %3
  %9 = and i32 %4, -8, !dbg !40
  br label %10, !dbg !40

10:                                               ; preds = %10, %8
  %11 = phi i32 [ 0, %8 ], [ %30, %10 ]
  %12 = phi i32 [ 1, %8 ], [ %29, %10 ]
  %13 = phi i32 [ 0, %8 ], [ %27, %10 ]
  %14 = phi i32 [ 0, %8 ], [ %31, %10 ]
  %15 = add nsw i32 %12, %13, !dbg !41
  %16 = add nsw i32 %12, %11, !dbg !42
  %17 = add nsw i32 %15, %12, !dbg !41
  %18 = add nsw i32 %15, %16, !dbg !42
  %19 = add nsw i32 %17, %15, !dbg !41
  %20 = add nsw i32 %17, %18, !dbg !42
  %21 = add nsw i32 %19, %17, !dbg !41
  %22 = add nsw i32 %19, %20, !dbg !42
  %23 = add nsw i32 %21, %19, !dbg !41
  %24 = add nsw i32 %21, %22, !dbg !42
  %25 = add nsw i32 %23, %21, !dbg !41
  %26 = add nsw i32 %23, %24, !dbg !42
  %27 = add nsw i32 %25, %23, !dbg !41
  %28 = add nsw i32 %25, %26, !dbg !42
  %29 = add nsw i32 %27, %25, !dbg !41
  %30 = add nsw i32 %27, %28, !dbg !42
  %31 = add i32 %14, 8, !dbg !29
  %32 = icmp eq i32 %31, %9, !dbg !29
  br i1 %32, label %33, label %10, !dbg !29, !llvm.loop !43

33:                                               ; preds = %10, %3
  %34 = phi i32 [ undef, %3 ], [ %30, %10 ]
  %35 = phi i32 [ 0, %3 ], [ %30, %10 ]
  %36 = phi i32 [ 1, %3 ], [ %29, %10 ]
  %37 = phi i32 [ 0, %3 ], [ %27, %10 ]
  %38 = icmp eq i32 %6, 0, !dbg !29
  br i1 %38, label %48, label %39, !dbg !29

39:                                               ; preds = %33, %39
  %40 = phi i32 [ %45, %39 ], [ %35, %33 ]
  %41 = phi i32 [ %44, %39 ], [ %36, %33 ]
  %42 = phi i32 [ %41, %39 ], [ %37, %33 ]
  %43 = phi i32 [ %46, %39 ], [ 0, %33 ]
  %44 = add nsw i32 %41, %42, !dbg !41
  %45 = add nsw i32 %41, %40, !dbg !42
  %46 = add i32 %43, 1, !dbg !29
  %47 = icmp eq i32 %46, %6, !dbg !29
  br i1 %47, label %48, label %39, !dbg !29, !llvm.loop !46

48:                                               ; preds = %33, %39, %1
  %49 = phi i32 [ 0, %1 ], [ %34, %33 ], [ %45, %39 ]
  ret i32 %49, !dbg !48
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z7computei(ptr dead_on_unwind nocapture writable writeonly sret(%struct.Task) align 8 %0, i32 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !49 {
  %3 = tail call noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #7, !dbg !50
  %4 = getelementptr inbounds %_Z7computei.Frame, ptr %3, i64 0, i32 1, !dbg !50
  store ptr @_Z7computei.destroy, ptr %4, align 8, !dbg !50
  %5 = getelementptr inbounds %_Z7computei.Frame, ptr %3, i64 0, i32 2, !dbg !50
  store ptr %3, ptr %0, align 8, !dbg !51, !alias.scope !54
  %6 = mul nsw i32 %1, %1, !dbg !57
  %7 = add nuw nsw i32 %6, 1, !dbg !58
  store i32 %7, ptr %5, align 4, !dbg !59, !tbaa !62
  store ptr null, ptr %3, align 8, !dbg !50
  ret void, !dbg !50
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z8run_taski(i32 noundef %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !64 {
  %2 = mul nsw i32 %0, %0, !dbg !65
  %3 = add nuw nsw i32 %2, 1, !dbg !67
  ret i32 %3, !dbg !68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal fastcc void @_Z3fibi.resume(ptr nocapture noundef nonnull align 8 dereferenceable(40) %0) #4 personality ptr @__gxx_personality_v0 !dbg !30 {
  %2 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 2, !dbg !69
  %3 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 7
  %4 = load i2, ptr %3, align 4
  %5 = icmp eq i2 %4, 0
  br i1 %5, label %6, label %17

6:                                                ; preds = %1
  %7 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 3, !dbg !70
  %8 = load i32, ptr %7, align 4, !dbg !70
  %9 = icmp sgt i32 %8, 0, !dbg !70
  br i1 %9, label %10, label %29, !dbg !71

10:                                               ; preds = %17, %6
  %11 = phi i32 [ 0, %6 ], [ %21, %17 ]
  %12 = phi i32 [ 1, %6 ], [ %26, %17 ]
  %13 = phi i32 [ 0, %6 ], [ %27, %17 ]
  %14 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 6, !dbg !72
  store i32 %13, ptr %14, align 8, !dbg !72
  %15 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 5, !dbg !72
  store i32 %12, ptr %15, align 4, !dbg !72
  %16 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 4, !dbg !72
  store i32 %11, ptr %16, align 8, !dbg !72
  store i32 %11, ptr %2, align 8, !dbg !72, !tbaa !12
  store i2 1, ptr %3, align 4, !dbg !75
  br label %30, !dbg !75

17:                                               ; preds = %1
  %18 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 6, !dbg !76
  %19 = load i32, ptr %18, align 8, !dbg !76
  %20 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 5, !dbg !76
  %21 = load i32, ptr %20, align 4, !dbg !76
  %22 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 4, !dbg !76
  %23 = load i32, ptr %22, align 8, !dbg !76
  %24 = getelementptr inbounds %_Z3fibi.Frame, ptr %0, i64 0, i32 3, !dbg !76
  %25 = load i32, ptr %24, align 4, !dbg !76
  %26 = add nsw i32 %23, %21, !dbg !76
  %27 = add nuw nsw i32 %19, 1, !dbg !77
  %28 = icmp eq i32 %27, %25, !dbg !70
  br i1 %28, label %29, label %10, !dbg !71, !llvm.loop !78

29:                                               ; preds = %17, %6
  store ptr null, ptr %0, align 8, !dbg !69
  br label %30, !dbg !69

30:                                               ; preds = %10, %29
  ret void, !dbg !69
}

; Function Attrs: mustprogress nounwind uwtable
define internal fastcc void @_Z3fibi.destroy(ptr noundef nonnull align 8 dereferenceable(40) %0) #5 personality ptr @__gxx_personality_v0 !dbg !80 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #8, !dbg !81
  ret void, !dbg !81
}

; Function Attrs: mustprogress nounwind uwtable
define internal fastcc void @_Z7computei.destroy(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 personality ptr @__gxx_personality_v0 !dbg !82 {
  %2 = load ptr, ptr %0, align 8
  %3 = icmp eq ptr %2, null
  tail call void @llvm.assume(i1 %3)
  tail call void @_ZdlPv(ptr noundef nonnull %0) #8, !dbg !83
  ret void, !dbg !83
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #6

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #7 = { allocsize(0) }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l07_coroutines.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "fib", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 25, column: 11, scope: !8)
!12 = !{!13, !14, i64 0}
!13 = !{!"_ZTSN9Generator12promise_typeE", !14, i64 0}
!14 = !{!"int", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C++ TBAA"}
!17 = !DILocation(line: 18, column: 63, scope: !18, inlinedAt: !19)
!18 = distinct !DISubprogram(name: "Generator", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = distinct !DILocation(line: 9, column: 14, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "get_return_object", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = distinct !DILocation(line: 25, column: 11, scope: !8)
!22 = !{i64 0, i64 8, !23}
!23 = !{!24, !24, i64 0}
!24 = !{!"any pointer", !15, i64 0}
!25 = !{!26}
!26 = distinct !{!26, !27, !"_ZN9Generator12promise_type17get_return_objectEv: argument 0"}
!27 = distinct !{!27, !"_ZN9Generator12promise_type17get_return_objectEv"}
!28 = distinct !DISubprogram(name: "sum_fib", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 27, column: 3, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "fib", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = distinct !DILocation(line: 143, column: 5, scope: !32, inlinedAt: !34)
!32 = distinct !DISubprogram(name: "resume", scope: !33, file: !33, line: 140, type: !9, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__coroutine/coroutine_handle.h", directory: "")
!34 = distinct !DILocation(line: 21, column: 19, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "next", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!36 = distinct !DILocation(line: 36, column: 12, scope: !28)
!37 = distinct !{!37, !29, !38, !39}
!38 = !DILocation(line: 30, column: 3, scope: !30, inlinedAt: !31)
!39 = !{!"llvm.loop.mustprogress"}
!40 = !DILocation(line: 36, column: 3, scope: !28)
!41 = !DILocation(line: 29, column: 15, scope: !30, inlinedAt: !31)
!42 = !DILocation(line: 36, column: 22, scope: !28)
!43 = distinct !{!43, !40, !44, !39, !45}
!44 = !DILocation(line: 36, column: 33, scope: !28)
!45 = !{!"llvm.loop.peeled.count", i32 1}
!46 = distinct !{!46, !47}
!47 = !{!"llvm.loop.unroll.disable"}
!48 = !DILocation(line: 38, column: 1, scope: !28)
!49 = distinct !DISubprogram(name: "compute", scope: !1, file: !1, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = !DILocation(line: 54, column: 6, scope: !49)
!51 = !DILocation(line: 43, column: 44, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "get_return_object", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 54, column: 6, scope: !49)
!54 = !{!55}
!55 = distinct !{!55, !56, !"_ZN4Task12promise_type17get_return_objectEv: argument 0"}
!56 = distinct !{!56, !"_ZN4Task12promise_type17get_return_objectEv"}
!57 = !DILocation(line: 56, column: 15, scope: !49)
!58 = !DILocation(line: 56, column: 19, scope: !49)
!59 = !DILocation(line: 46, column: 48, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "return_value", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = distinct !DILocation(line: 56, column: 3, scope: !49)
!62 = !{!63, !14, i64 0}
!63 = !{!"_ZTSN4Task12promise_typeE", !14, i64 0}
!64 = distinct !DISubprogram(name: "run_task", scope: !1, file: !1, line: 59, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = !DILocation(line: 56, column: 15, scope: !49, inlinedAt: !66)
!66 = distinct !DILocation(line: 59, column: 30, scope: !64)
!67 = !DILocation(line: 56, column: 19, scope: !49, inlinedAt: !66)
!68 = !DILocation(line: 59, column: 23, scope: !64)
!69 = !DILocation(line: 25, column: 11, scope: !30)
!70 = !DILocation(line: 27, column: 21, scope: !30)
!71 = !DILocation(line: 27, column: 3, scope: !30)
!72 = !DILocation(line: 13, column: 63, scope: !73, inlinedAt: !74)
!73 = distinct !DISubprogram(name: "yield_value", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!74 = distinct !DILocation(line: 28, column: 5, scope: !30)
!75 = !DILocation(line: 28, column: 5, scope: !30)
!76 = !DILocation(line: 29, column: 15, scope: !30)
!77 = !DILocation(line: 27, column: 26, scope: !30)
!78 = distinct !{!78, !71, !79, !39}
!79 = !DILocation(line: 30, column: 3, scope: !30)
!80 = distinct !DISubprogram(name: "fib", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = !DILocation(line: 25, column: 11, scope: !80)
!82 = distinct !DISubprogram(name: "compute", scope: !1, file: !1, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = !DILocation(line: 54, column: 6, scope: !82)
