; ModuleID = 'l13_operator_overloading_udl.cpp'
source_filename = "l13_operator_overloading_udl.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Vec3 = type { float, float, float }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local { <2 x float>, float } @_ZmlfRK4Vec3(float noundef %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %1) local_unnamed_addr #0 !dbg !8 {
  %3 = load <2 x float>, ptr %1, align 4, !dbg !11, !tbaa !12
  %4 = insertelement <2 x float> poison, float %0, i64 0, !dbg !16
  %5 = shufflevector <2 x float> %4, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !16
  %6 = fmul <2 x float> %3, %5, !dbg !16
  %7 = getelementptr inbounds %struct.Vec3, ptr %1, i64 0, i32 2, !dbg !17
  %8 = load float, ptr %7, align 4, !dbg !17, !tbaa !18
  %9 = fmul float %8, %0, !dbg !20
  %10 = insertvalue { <2 x float>, float } poison, <2 x float> %6, 0, !dbg !21
  %11 = insertvalue { <2 x float>, float } %10, float %9, 1, !dbg !21
  ret { <2 x float>, float } %11, !dbg !21
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @_Zpl6MetersS_(double %0, double %1) local_unnamed_addr #1 !dbg !22 {
  %3 = fadd double %0, %1, !dbg !23
  ret double %3, !dbg !24
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Zli4_lenPKcm(ptr nocapture noundef readnone %0, i64 noundef returned %1) local_unnamed_addr #1 !dbg !25 {
  ret i64 %1, !dbg !26
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local { <2 x float>, float } @_Z7combineRK4Vec3S1_f(ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %1, float noundef %2) local_unnamed_addr #2 !dbg !27 {
  %4 = getelementptr inbounds %struct.Vec3, ptr %1, i64 0, i32 2, !dbg !28
  %5 = load float, ptr %4, align 4, !dbg !28, !tbaa !18
  %6 = getelementptr inbounds %struct.Vec3, ptr %0, i64 0, i32 2, !dbg !31
  %7 = load float, ptr %6, align 4, !dbg !31, !tbaa !18
  %8 = fsub float %7, %5, !dbg !34
  %9 = fmul float %7, %2, !dbg !35
  %10 = load <2 x float>, ptr %1, align 4, !dbg !37, !tbaa !12
  %11 = load <2 x float>, ptr %0, align 4, !dbg !38, !tbaa !12
  %12 = fsub <2 x float> %11, %10, !dbg !39
  %13 = insertelement <2 x float> poison, float %2, i64 0, !dbg !40
  %14 = shufflevector <2 x float> %13, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !40
  %15 = fmul <2 x float> %11, %14, !dbg !40
  %16 = fadd <2 x float> %15, %12, !dbg !41
  %17 = fadd float %9, %8, !dbg !44
  %18 = insertvalue { <2 x float>, float } poison, <2 x float> %16, 0, !dbg !45
  %19 = insertvalue { <2 x float>, float } %18, float %17, 1, !dbg !45
  ret { <2 x float>, float } %19, !dbg !45
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z7dot_sumPK4Vec3i(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !46 {
  %3 = icmp sgt i32 %1, 1, !dbg !47
  br i1 %3, label %4, label %34, !dbg !48

4:                                                ; preds = %2
  %5 = add nsw i32 %1, -1, !dbg !48
  %6 = zext nneg i32 %5 to i64, !dbg !47
  %7 = and i64 %6, 1, !dbg !48
  %8 = icmp eq i32 %5, 1, !dbg !48
  br i1 %8, label %11, label %9, !dbg !48

9:                                                ; preds = %4
  %10 = and i64 %6, 2147483646, !dbg !48
  br label %36, !dbg !48

11:                                               ; preds = %36, %4
  %12 = phi float [ undef, %4 ], [ %74, %36 ]
  %13 = phi i64 [ 0, %4 ], [ %76, %36 ]
  %14 = phi i64 [ 1, %4 ], [ %75, %36 ]
  %15 = phi float [ 0.000000e+00, %4 ], [ %74, %36 ]
  %16 = icmp eq i64 %7, 0, !dbg !48
  br i1 %16, label %34, label %17, !dbg !48

17:                                               ; preds = %11
  %18 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %13, !dbg !49
  %19 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %14, !dbg !50
  %20 = load float, ptr %18, align 4, !dbg !51, !tbaa !54
  %21 = load float, ptr %19, align 4, !dbg !55, !tbaa !54
  %22 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %13, i32 1, !dbg !56
  %23 = load float, ptr %22, align 4, !dbg !56, !tbaa !57
  %24 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %14, i32 1, !dbg !58
  %25 = load float, ptr %24, align 4, !dbg !58, !tbaa !57
  %26 = fmul float %23, %25, !dbg !59
  %27 = tail call float @llvm.fmuladd.f32(float %20, float %21, float %26), !dbg !60
  %28 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %13, i32 2, !dbg !61
  %29 = load float, ptr %28, align 4, !dbg !61, !tbaa !18
  %30 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %14, i32 2, !dbg !62
  %31 = load float, ptr %30, align 4, !dbg !62, !tbaa !18
  %32 = tail call noundef float @llvm.fmuladd.f32(float %29, float %31, float %27), !dbg !63
  %33 = fadd float %15, %32, !dbg !64
  br label %34, !dbg !65

34:                                               ; preds = %17, %11, %2
  %35 = phi float [ 0.000000e+00, %2 ], [ %12, %11 ], [ %33, %17 ], !dbg !66
  ret float %35, !dbg !65

36:                                               ; preds = %36, %9
  %37 = phi i64 [ 0, %9 ], [ %76, %36 ]
  %38 = phi i64 [ 1, %9 ], [ %75, %36 ]
  %39 = phi float [ 0.000000e+00, %9 ], [ %74, %36 ]
  %40 = phi i64 [ 0, %9 ], [ %77, %36 ]
  %41 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %37, !dbg !49
  %42 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %38, !dbg !50
  %43 = load float, ptr %41, align 4, !dbg !51, !tbaa !54
  %44 = load float, ptr %42, align 4, !dbg !55, !tbaa !54
  %45 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %37, i32 1, !dbg !56
  %46 = load float, ptr %45, align 4, !dbg !56, !tbaa !57
  %47 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %38, i32 1, !dbg !58
  %48 = load float, ptr %47, align 4, !dbg !58, !tbaa !57
  %49 = fmul float %46, %48, !dbg !59
  %50 = tail call float @llvm.fmuladd.f32(float %43, float %44, float %49), !dbg !60
  %51 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %37, i32 2, !dbg !61
  %52 = load float, ptr %51, align 4, !dbg !61, !tbaa !18
  %53 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %38, i32 2, !dbg !62
  %54 = load float, ptr %53, align 4, !dbg !62, !tbaa !18
  %55 = tail call noundef float @llvm.fmuladd.f32(float %52, float %54, float %50), !dbg !63
  %56 = fadd float %39, %55, !dbg !64
  %57 = add nuw nsw i64 %38, 1, !dbg !67
  %58 = or disjoint i64 %37, 1, !dbg !48
  %59 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %58, !dbg !49
  %60 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %57, !dbg !50
  %61 = load float, ptr %59, align 4, !dbg !51, !tbaa !54
  %62 = load float, ptr %60, align 4, !dbg !55, !tbaa !54
  %63 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %58, i32 1, !dbg !56
  %64 = load float, ptr %63, align 4, !dbg !56, !tbaa !57
  %65 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %57, i32 1, !dbg !58
  %66 = load float, ptr %65, align 4, !dbg !58, !tbaa !57
  %67 = fmul float %64, %66, !dbg !59
  %68 = tail call float @llvm.fmuladd.f32(float %61, float %62, float %67), !dbg !60
  %69 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %58, i32 2, !dbg !61
  %70 = load float, ptr %69, align 4, !dbg !61, !tbaa !18
  %71 = getelementptr inbounds %struct.Vec3, ptr %0, i64 %57, i32 2, !dbg !62
  %72 = load float, ptr %71, align 4, !dbg !62, !tbaa !18
  %73 = tail call noundef float @llvm.fmuladd.f32(float %70, float %72, float %68), !dbg !63
  %74 = fadd float %56, %73, !dbg !64
  %75 = add nuw nsw i64 %38, 2, !dbg !67
  %76 = add nuw nsw i64 %37, 2, !dbg !48
  %77 = add i64 %40, 2, !dbg !48
  %78 = icmp eq i64 %77, %10, !dbg !48
  br i1 %78, label %11, label %36, !dbg !48, !llvm.loop !68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z9index_sumR4Vec3(ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %0) local_unnamed_addr #0 !dbg !71 {
  %2 = load float, ptr %0, align 4, !dbg !72, !tbaa !12
  %3 = getelementptr inbounds %struct.Vec3, ptr %0, i64 0, i32 1, !dbg !73
  %4 = load float, ptr %3, align 4, !dbg !76, !tbaa !12
  %5 = fadd float %2, %4, !dbg !77
  %6 = getelementptr inbounds %struct.Vec3, ptr %0, i64 0, i32 2, !dbg !78
  %7 = load float, ptr %6, align 4, !dbg !80, !tbaa !12
  %8 = fadd float %5, %7, !dbg !81
  ret float %8, !dbg !82
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z6truthyRK4Vec3(ptr nocapture noundef nonnull readonly align 4 dereferenceable(12) %0) local_unnamed_addr #0 !dbg !83 {
  %2 = load float, ptr %0, align 4, !dbg !84, !tbaa !54
  %3 = fcmp une float %2, 0.000000e+00, !dbg !87
  %4 = getelementptr inbounds %struct.Vec3, ptr %0, i64 0, i32 1
  %5 = load float, ptr %4, align 4
  %6 = fcmp une float %5, 0.000000e+00
  %7 = select i1 %3, i1 true, i1 %6, !dbg !88
  %8 = getelementptr inbounds %struct.Vec3, ptr %0, i64 0, i32 2
  %9 = load float, ptr %8, align 4
  %10 = fcmp une float %9, 0.000000e+00
  %11 = select i1 %7, i1 true, i1 %10, !dbg !88
  br i1 %11, label %12, label %18, !dbg !88

12:                                               ; preds = %1
  %13 = fcmp une float %2, 1.000000e+00, !dbg !89
  %14 = fcmp une float %5, 2.000000e+00
  %15 = select i1 %13, i1 true, i1 %14
  %16 = fcmp une float %9, 3.000000e+00
  %17 = select i1 %15, i1 true, i1 %16, !dbg !92
  br label %18, !dbg !92

18:                                               ; preds = %12, %1
  %19 = phi i1 [ false, %1 ], [ %17, %12 ], !dbg !93
  ret i1 %19, !dbg !94
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @_Z8distancev() local_unnamed_addr #1 !dbg !95 {
  ret double 2.001750e+03, !dbg !96
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z11buffer_sizev() local_unnamed_addr #1 !dbg !97 {
  ret i64 65536, !dbg !98
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z11literal_lenv() local_unnamed_addr #1 !dbg !99 {
  ret i64 11, !dbg !100
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @_Z8count_upR7Counter(ptr nocapture noundef nonnull align 4 dereferenceable(4) %0) local_unnamed_addr #3 !dbg !101 {
  %2 = load i32, ptr %0, align 4, !dbg !102
  %3 = add nsw i32 %2, 2, !dbg !105
  store i32 %3, ptr %0, align 4, !dbg !105, !tbaa !108
  %4 = mul nsw i32 %3, 3, !dbg !111
  ret i32 %4, !dbg !114
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="64" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l13_operator_overloading_udl.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "operator*", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 14, column: 56, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"float", !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !DILocation(line: 14, column: 52, scope: !8)
!17 = !DILocation(line: 14, column: 74, scope: !8)
!18 = !{!19, !13, i64 8}
!19 = !{!"_ZTS4Vec3", !13, i64 0, !13, i64 4, !13, i64 8}
!20 = !DILocation(line: 14, column: 70, scope: !8)
!21 = !DILocation(line: 14, column: 42, scope: !8)
!22 = distinct !DISubprogram(name: "operator+", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = !DILocation(line: 19, column: 52, scope: !22)
!24 = !DILocation(line: 19, column: 40, scope: !22)
!25 = distinct !DISubprogram(name: "operator\22\22_len", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = !DILocation(line: 22, column: 59, scope: !25)
!27 = distinct !DISubprogram(name: "combine", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 7, column: 45, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "operator-", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = distinct !DILocation(line: 31, column: 68, scope: !27)
!31 = !DILocation(line: 6, column: 67, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "operator+", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = distinct !DILocation(line: 31, column: 66, scope: !27)
!34 = !DILocation(line: 6, column: 69, scope: !32, inlinedAt: !33)
!35 = !DILocation(line: 14, column: 70, scope: !8, inlinedAt: !36)
!36 = distinct !DILocation(line: 31, column: 79, scope: !27)
!37 = !DILocation(line: 7, column: 37, scope: !29, inlinedAt: !30)
!38 = !DILocation(line: 6, column: 49, scope: !32, inlinedAt: !33)
!39 = !DILocation(line: 6, column: 51, scope: !32, inlinedAt: !33)
!40 = !DILocation(line: 14, column: 52, scope: !8, inlinedAt: !36)
!41 = !DILocation(line: 8, column: 39, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "operator+=", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 31, column: 74, scope: !27)
!44 = !DILocation(line: 8, column: 59, scope: !42, inlinedAt: !43)
!45 = !DILocation(line: 31, column: 84, scope: !27)
!46 = distinct !DISubprogram(name: "dot_sum", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 32, column: 74, scope: !46)
!48 = !DILocation(line: 32, column: 52, scope: !46)
!49 = !DILocation(line: 32, column: 89, scope: !46)
!50 = !DILocation(line: 32, column: 96, scope: !46)
!51 = !DILocation(line: 9, column: 49, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "operator*", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 32, column: 94, scope: !46)
!54 = !{!19, !13, i64 0}
!55 = !DILocation(line: 9, column: 55, scope: !52, inlinedAt: !53)
!56 = !DILocation(line: 9, column: 59, scope: !52, inlinedAt: !53)
!57 = !{!19, !13, i64 4}
!58 = !DILocation(line: 9, column: 65, scope: !52, inlinedAt: !53)
!59 = !DILocation(line: 9, column: 61, scope: !52, inlinedAt: !53)
!60 = !DILocation(line: 9, column: 57, scope: !52, inlinedAt: !53)
!61 = !DILocation(line: 9, column: 69, scope: !52, inlinedAt: !53)
!62 = !DILocation(line: 9, column: 75, scope: !52, inlinedAt: !53)
!63 = !DILocation(line: 9, column: 67, scope: !52, inlinedAt: !53)
!64 = !DILocation(line: 32, column: 86, scope: !46)
!65 = !DILocation(line: 32, column: 106, scope: !46)
!66 = !DILocation(line: 32, scope: !46)
!67 = !DILocation(line: 32, column: 70, scope: !46)
!68 = distinct !{!68, !48, !69, !70}
!69 = !DILocation(line: 32, column: 103, scope: !46)
!70 = !{!"llvm.loop.mustprogress"}
!71 = distinct !DISubprogram(name: "index_sum", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = !DILocation(line: 33, column: 35, scope: !71)
!73 = !DILocation(line: 10, column: 37, scope: !74, inlinedAt: !75)
!74 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = distinct !DILocation(line: 33, column: 42, scope: !71)
!76 = !DILocation(line: 33, column: 42, scope: !71)
!77 = !DILocation(line: 33, column: 40, scope: !71)
!78 = !DILocation(line: 10, column: 37, scope: !74, inlinedAt: !79)
!79 = distinct !DILocation(line: 33, column: 49, scope: !71)
!80 = !DILocation(line: 33, column: 49, scope: !71)
!81 = !DILocation(line: 33, column: 47, scope: !71)
!82 = !DILocation(line: 33, column: 28, scope: !71)
!83 = distinct !DISubprogram(name: "truthy", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = !DILocation(line: 12, column: 43, scope: !85, inlinedAt: !86)
!85 = distinct !DISubprogram(name: "operator bool", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = distinct !DILocation(line: 34, column: 55, scope: !83)
!87 = !DILocation(line: 12, column: 45, scope: !85, inlinedAt: !86)
!88 = !DILocation(line: 12, column: 50, scope: !85, inlinedAt: !86)
!89 = !DILocation(line: 11, column: 51, scope: !90, inlinedAt: !91)
!90 = distinct !DISubprogram(name: "operator==", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = distinct !DILocation(line: 34, column: 65, scope: !83)
!92 = !DILocation(line: 11, column: 58, scope: !90, inlinedAt: !91)
!93 = !DILocation(line: 0, scope: !83)
!94 = !DILocation(line: 34, column: 30, scope: !83)
!95 = distinct !DISubprogram(name: "distance", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = !DILocation(line: 35, column: 21, scope: !95)
!97 = distinct !DISubprogram(name: "buffer_size", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = !DILocation(line: 36, column: 36, scope: !97)
!99 = distinct !DISubprogram(name: "literal_len", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DILocation(line: 37, column: 29, scope: !99)
!101 = distinct !DISubprogram(name: "count_up", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = !DILocation(line: 27, column: 41, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "operator++", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 38, column: 28, scope: !101)
!105 = !DILocation(line: 26, column: 27, scope: !106, inlinedAt: !107)
!106 = distinct !DISubprogram(name: "operator++", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = distinct !DILocation(line: 38, column: 33, scope: !101)
!108 = !{!109, !110, i64 0}
!109 = !{!"_ZTS7Counter", !110, i64 0}
!110 = !{!"int", !14, i64 0}
!111 = !DILocation(line: 28, column: 42, scope: !112, inlinedAt: !113)
!112 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!113 = distinct !DILocation(line: 38, column: 45, scope: !101)
!114 = !DILocation(line: 38, column: 38, scope: !101)
