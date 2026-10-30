; ModuleID = 'l10_crtp.cpp'
source_filename = "l10_crtp.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Shape = type { i8 }
%struct.Shape.0 = type { i8 }
%struct.Tri = type { double, double }

$_ZN7CounterI2SqE7createdE = comdat any

$_ZN7CounterI3TriE7createdE = comdat any

@_ZN7CounterI2SqE7createdE = linkonce_odr dso_local local_unnamed_addr global i32 0, comdat, align 4
@_ZN7CounterI3TriE7createdE = linkonce_odr dso_local local_unnamed_addr global i32 0, comdat, align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z13total_squaresPK2Sqi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = icmp sgt i32 %1, 0, !dbg !11
  br i1 %3, label %4, label %81, !dbg !14

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !11
  %6 = and i64 %5, 7, !dbg !14
  %7 = icmp ult i32 %1, 8, !dbg !14
  br i1 %7, label %64, label %8, !dbg !14

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !14
  br label %10, !dbg !14

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %61, %10 ]
  %12 = phi double [ 0.000000e+00, %8 ], [ %60, %10 ]
  %13 = phi i64 [ 0, %8 ], [ %62, %10 ]
  %14 = getelementptr inbounds %struct.Shape, ptr %0, i64 %11, !dbg !15
  %15 = load double, ptr %14, align 8, !dbg !16, !tbaa !23
  %16 = fmul double %15, %15, !dbg !28
  %17 = fmul double %16, 2.000000e+00, !dbg !29
  %18 = fadd double %12, %17, !dbg !30
  %19 = or disjoint i64 %11, 1, !dbg !31
  %20 = getelementptr inbounds %struct.Shape, ptr %0, i64 %19, !dbg !15
  %21 = load double, ptr %20, align 8, !dbg !16, !tbaa !23
  %22 = fmul double %21, %21, !dbg !28
  %23 = fmul double %22, 2.000000e+00, !dbg !29
  %24 = fadd double %18, %23, !dbg !30
  %25 = or disjoint i64 %11, 2, !dbg !31
  %26 = getelementptr inbounds %struct.Shape, ptr %0, i64 %25, !dbg !15
  %27 = load double, ptr %26, align 8, !dbg !16, !tbaa !23
  %28 = fmul double %27, %27, !dbg !28
  %29 = fmul double %28, 2.000000e+00, !dbg !29
  %30 = fadd double %24, %29, !dbg !30
  %31 = or disjoint i64 %11, 3, !dbg !31
  %32 = getelementptr inbounds %struct.Shape, ptr %0, i64 %31, !dbg !15
  %33 = load double, ptr %32, align 8, !dbg !16, !tbaa !23
  %34 = fmul double %33, %33, !dbg !28
  %35 = fmul double %34, 2.000000e+00, !dbg !29
  %36 = fadd double %30, %35, !dbg !30
  %37 = or disjoint i64 %11, 4, !dbg !31
  %38 = getelementptr inbounds %struct.Shape, ptr %0, i64 %37, !dbg !15
  %39 = load double, ptr %38, align 8, !dbg !16, !tbaa !23
  %40 = fmul double %39, %39, !dbg !28
  %41 = fmul double %40, 2.000000e+00, !dbg !29
  %42 = fadd double %36, %41, !dbg !30
  %43 = or disjoint i64 %11, 5, !dbg !31
  %44 = getelementptr inbounds %struct.Shape, ptr %0, i64 %43, !dbg !15
  %45 = load double, ptr %44, align 8, !dbg !16, !tbaa !23
  %46 = fmul double %45, %45, !dbg !28
  %47 = fmul double %46, 2.000000e+00, !dbg !29
  %48 = fadd double %42, %47, !dbg !30
  %49 = or disjoint i64 %11, 6, !dbg !31
  %50 = getelementptr inbounds %struct.Shape, ptr %0, i64 %49, !dbg !15
  %51 = load double, ptr %50, align 8, !dbg !16, !tbaa !23
  %52 = fmul double %51, %51, !dbg !28
  %53 = fmul double %52, 2.000000e+00, !dbg !29
  %54 = fadd double %48, %53, !dbg !30
  %55 = or disjoint i64 %11, 7, !dbg !31
  %56 = getelementptr inbounds %struct.Shape, ptr %0, i64 %55, !dbg !15
  %57 = load double, ptr %56, align 8, !dbg !16, !tbaa !23
  %58 = fmul double %57, %57, !dbg !28
  %59 = fmul double %58, 2.000000e+00, !dbg !29
  %60 = fadd double %54, %59, !dbg !30
  %61 = add nuw nsw i64 %11, 8, !dbg !31
  %62 = add i64 %13, 8, !dbg !14
  %63 = icmp eq i64 %62, %9, !dbg !14
  br i1 %63, label %64, label %10, !dbg !14, !llvm.loop !32

64:                                               ; preds = %10, %4
  %65 = phi double [ undef, %4 ], [ %60, %10 ]
  %66 = phi i64 [ 0, %4 ], [ %61, %10 ]
  %67 = phi double [ 0.000000e+00, %4 ], [ %60, %10 ]
  %68 = icmp eq i64 %6, 0, !dbg !14
  br i1 %68, label %81, label %69, !dbg !14

69:                                               ; preds = %64, %69
  %70 = phi i64 [ %78, %69 ], [ %66, %64 ]
  %71 = phi double [ %77, %69 ], [ %67, %64 ]
  %72 = phi i64 [ %79, %69 ], [ 0, %64 ]
  %73 = getelementptr inbounds %struct.Shape, ptr %0, i64 %70, !dbg !15
  %74 = load double, ptr %73, align 8, !dbg !16, !tbaa !23
  %75 = fmul double %74, %74, !dbg !28
  %76 = fmul double %75, 2.000000e+00, !dbg !29
  %77 = fadd double %71, %76, !dbg !30
  %78 = add nuw nsw i64 %70, 1, !dbg !31
  %79 = add i64 %72, 1, !dbg !14
  %80 = icmp eq i64 %79, %6, !dbg !14
  br i1 %80, label %81, label %69, !dbg !14, !llvm.loop !35

81:                                               ; preds = %64, %69, %2
  %82 = phi double [ 0.000000e+00, %2 ], [ %65, %64 ], [ %77, %69 ], !dbg !37
  ret double %82, !dbg !38
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z10total_trisPK3Trii(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !39 {
  %3 = icmp sgt i32 %1, 0, !dbg !40
  br i1 %3, label %4, label %99, !dbg !43

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !40
  %6 = and i64 %5, 7, !dbg !43
  %7 = icmp ult i32 %1, 8, !dbg !43
  br i1 %7, label %80, label %8, !dbg !43

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !43
  br label %10, !dbg !43

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %77, %10 ]
  %12 = phi double [ 0.000000e+00, %8 ], [ %76, %10 ]
  %13 = phi i64 [ 0, %8 ], [ %78, %10 ]
  %14 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %11, !dbg !44
  %15 = load double, ptr %14, align 8, !dbg !45, !tbaa !52
  %16 = fmul double %15, 5.000000e-01, !dbg !54
  %17 = getelementptr inbounds %struct.Tri, ptr %14, i64 0, i32 1, !dbg !55
  %18 = load double, ptr %17, align 8, !dbg !55, !tbaa !56
  %19 = fmul double %16, %18, !dbg !57
  %20 = fadd double %12, %19, !dbg !58
  %21 = or disjoint i64 %11, 1, !dbg !59
  %22 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %21, !dbg !44
  %23 = load double, ptr %22, align 8, !dbg !45, !tbaa !52
  %24 = fmul double %23, 5.000000e-01, !dbg !54
  %25 = getelementptr inbounds %struct.Tri, ptr %22, i64 0, i32 1, !dbg !55
  %26 = load double, ptr %25, align 8, !dbg !55, !tbaa !56
  %27 = fmul double %24, %26, !dbg !57
  %28 = fadd double %20, %27, !dbg !58
  %29 = or disjoint i64 %11, 2, !dbg !59
  %30 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %29, !dbg !44
  %31 = load double, ptr %30, align 8, !dbg !45, !tbaa !52
  %32 = fmul double %31, 5.000000e-01, !dbg !54
  %33 = getelementptr inbounds %struct.Tri, ptr %30, i64 0, i32 1, !dbg !55
  %34 = load double, ptr %33, align 8, !dbg !55, !tbaa !56
  %35 = fmul double %32, %34, !dbg !57
  %36 = fadd double %28, %35, !dbg !58
  %37 = or disjoint i64 %11, 3, !dbg !59
  %38 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %37, !dbg !44
  %39 = load double, ptr %38, align 8, !dbg !45, !tbaa !52
  %40 = fmul double %39, 5.000000e-01, !dbg !54
  %41 = getelementptr inbounds %struct.Tri, ptr %38, i64 0, i32 1, !dbg !55
  %42 = load double, ptr %41, align 8, !dbg !55, !tbaa !56
  %43 = fmul double %40, %42, !dbg !57
  %44 = fadd double %36, %43, !dbg !58
  %45 = or disjoint i64 %11, 4, !dbg !59
  %46 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %45, !dbg !44
  %47 = load double, ptr %46, align 8, !dbg !45, !tbaa !52
  %48 = fmul double %47, 5.000000e-01, !dbg !54
  %49 = getelementptr inbounds %struct.Tri, ptr %46, i64 0, i32 1, !dbg !55
  %50 = load double, ptr %49, align 8, !dbg !55, !tbaa !56
  %51 = fmul double %48, %50, !dbg !57
  %52 = fadd double %44, %51, !dbg !58
  %53 = or disjoint i64 %11, 5, !dbg !59
  %54 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %53, !dbg !44
  %55 = load double, ptr %54, align 8, !dbg !45, !tbaa !52
  %56 = fmul double %55, 5.000000e-01, !dbg !54
  %57 = getelementptr inbounds %struct.Tri, ptr %54, i64 0, i32 1, !dbg !55
  %58 = load double, ptr %57, align 8, !dbg !55, !tbaa !56
  %59 = fmul double %56, %58, !dbg !57
  %60 = fadd double %52, %59, !dbg !58
  %61 = or disjoint i64 %11, 6, !dbg !59
  %62 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %61, !dbg !44
  %63 = load double, ptr %62, align 8, !dbg !45, !tbaa !52
  %64 = fmul double %63, 5.000000e-01, !dbg !54
  %65 = getelementptr inbounds %struct.Tri, ptr %62, i64 0, i32 1, !dbg !55
  %66 = load double, ptr %65, align 8, !dbg !55, !tbaa !56
  %67 = fmul double %64, %66, !dbg !57
  %68 = fadd double %60, %67, !dbg !58
  %69 = or disjoint i64 %11, 7, !dbg !59
  %70 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %69, !dbg !44
  %71 = load double, ptr %70, align 8, !dbg !45, !tbaa !52
  %72 = fmul double %71, 5.000000e-01, !dbg !54
  %73 = getelementptr inbounds %struct.Tri, ptr %70, i64 0, i32 1, !dbg !55
  %74 = load double, ptr %73, align 8, !dbg !55, !tbaa !56
  %75 = fmul double %72, %74, !dbg !57
  %76 = fadd double %68, %75, !dbg !58
  %77 = add nuw nsw i64 %11, 8, !dbg !59
  %78 = add i64 %13, 8, !dbg !43
  %79 = icmp eq i64 %78, %9, !dbg !43
  br i1 %79, label %80, label %10, !dbg !43, !llvm.loop !60

80:                                               ; preds = %10, %4
  %81 = phi double [ undef, %4 ], [ %76, %10 ]
  %82 = phi i64 [ 0, %4 ], [ %77, %10 ]
  %83 = phi double [ 0.000000e+00, %4 ], [ %76, %10 ]
  %84 = icmp eq i64 %6, 0, !dbg !43
  br i1 %84, label %99, label %85, !dbg !43

85:                                               ; preds = %80, %85
  %86 = phi i64 [ %96, %85 ], [ %82, %80 ]
  %87 = phi double [ %95, %85 ], [ %83, %80 ]
  %88 = phi i64 [ %97, %85 ], [ 0, %80 ]
  %89 = getelementptr inbounds %struct.Shape.0, ptr %0, i64 %86, !dbg !44
  %90 = load double, ptr %89, align 8, !dbg !45, !tbaa !52
  %91 = fmul double %90, 5.000000e-01, !dbg !54
  %92 = getelementptr inbounds %struct.Tri, ptr %89, i64 0, i32 1, !dbg !55
  %93 = load double, ptr %92, align 8, !dbg !55, !tbaa !56
  %94 = fmul double %91, %93, !dbg !57
  %95 = fadd double %87, %94, !dbg !58
  %96 = add nuw nsw i64 %86, 1, !dbg !59
  %97 = add i64 %88, 1, !dbg !43
  %98 = icmp eq i64 %97, %6, !dbg !43
  br i1 %98, label %99, label %85, !dbg !43, !llvm.loop !62

99:                                               ; preds = %80, %85, %2
  %100 = phi double [ 0.000000e+00, %2 ], [ %81, %80 ], [ %95, %85 ], !dbg !63
  ret double %100, !dbg !64
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z11cmp_squaresRK2SqS1_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(8) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(8) %1) local_unnamed_addr #0 !dbg !65 {
  %3 = load double, ptr %1, align 8, !dbg !66, !tbaa !23
  %4 = load double, ptr %0, align 8, !dbg !71, !tbaa !23
  %5 = fcmp olt double %3, %4, !dbg !72
  br i1 %5, label %9, label %6, !dbg !73

6:                                                ; preds = %2
  %7 = fcmp une double %4, %3, !dbg !74
  br i1 %7, label %8, label %9, !dbg !79

8:                                                ; preds = %6
  br label %9

9:                                                ; preds = %6, %8, %2
  %10 = phi i1 [ true, %2 ], [ false, %6 ], [ true, %8 ]
  ret i1 %10, !dbg !80
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z13created_countv() local_unnamed_addr #1 !dbg !81 {
  %1 = load i32, ptr @_ZN7CounterI2SqE7createdE, align 4, !dbg !82, !tbaa !87
  %2 = add nsw i32 %1, 1, !dbg !82
  store i32 %2, ptr @_ZN7CounterI2SqE7createdE, align 4, !dbg !82, !tbaa !87
  %3 = load i32, ptr @_ZN7CounterI3TriE7createdE, align 4, !dbg !89, !tbaa !87
  %4 = add nsw i32 %3, 1, !dbg !89
  store i32 %4, ptr @_ZN7CounterI3TriE7createdE, align 4, !dbg !89, !tbaa !87
  %5 = add nsw i32 %4, %2, !dbg !94
  ret i32 %5, !dbg !95
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l10_crtp.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "total_squares", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 34, column: 21, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "total<Sq>", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 38, column: 51, scope: !8)
!14 = !DILocation(line: 34, column: 3, scope: !12, inlinedAt: !13)
!15 = !DILocation(line: 34, column: 36, scope: !12, inlinedAt: !13)
!16 = !DILocation(line: 21, column: 37, scope: !17, inlinedAt: !18)
!17 = distinct !DISubprogram(name: "area_impl", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = distinct !DILocation(line: 14, column: 68, scope: !19, inlinedAt: !20)
!19 = distinct !DISubprogram(name: "area", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = distinct !DILocation(line: 15, column: 46, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "scaled", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!22 = distinct !DILocation(line: 34, column: 43, scope: !12, inlinedAt: !13)
!23 = !{!24, !25, i64 0}
!24 = !{!"_ZTS2Sq", !25, i64 0}
!25 = !{!"double", !26, i64 0}
!26 = !{!"omnipotent char", !27, i64 0}
!27 = !{!"Simple C++ TBAA"}
!28 = !DILocation(line: 21, column: 39, scope: !17, inlinedAt: !18)
!29 = !DILocation(line: 15, column: 44, scope: !21, inlinedAt: !22)
!30 = !DILocation(line: 34, column: 33, scope: !12, inlinedAt: !13)
!31 = !DILocation(line: 34, column: 26, scope: !12, inlinedAt: !13)
!32 = distinct !{!32, !14, !33, !34}
!33 = !DILocation(line: 34, column: 51, scope: !12, inlinedAt: !13)
!34 = !{!"llvm.loop.mustprogress"}
!35 = distinct !{!35, !36}
!36 = !{!"llvm.loop.unroll.disable"}
!37 = !DILocation(line: 0, scope: !12, inlinedAt: !13)
!38 = !DILocation(line: 38, column: 44, scope: !8)
!39 = distinct !DISubprogram(name: "total_tris", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = !DILocation(line: 34, column: 21, scope: !41, inlinedAt: !42)
!41 = distinct !DISubprogram(name: "total<Tri>", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = distinct !DILocation(line: 39, column: 49, scope: !39)
!43 = !DILocation(line: 34, column: 3, scope: !41, inlinedAt: !42)
!44 = !DILocation(line: 34, column: 36, scope: !41, inlinedAt: !42)
!45 = !DILocation(line: 29, column: 43, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "area_impl", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = distinct !DILocation(line: 14, column: 68, scope: !48, inlinedAt: !49)
!48 = distinct !DISubprogram(name: "area", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = distinct !DILocation(line: 15, column: 46, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "scaled", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 34, column: 43, scope: !41, inlinedAt: !42)
!52 = !{!53, !25, i64 0}
!53 = !{!"_ZTS3Tri", !25, i64 0, !25, i64 8}
!54 = !DILocation(line: 29, column: 41, scope: !46, inlinedAt: !47)
!55 = !DILocation(line: 29, column: 47, scope: !46, inlinedAt: !47)
!56 = !{!53, !25, i64 8}
!57 = !DILocation(line: 29, column: 45, scope: !46, inlinedAt: !47)
!58 = !DILocation(line: 34, column: 33, scope: !41, inlinedAt: !42)
!59 = !DILocation(line: 34, column: 26, scope: !41, inlinedAt: !42)
!60 = distinct !{!60, !43, !61, !34}
!61 = !DILocation(line: 34, column: 51, scope: !41, inlinedAt: !42)
!62 = distinct !{!62, !36}
!63 = !DILocation(line: 0, scope: !41, inlinedAt: !42)
!64 = !DILocation(line: 39, column: 42, scope: !39)
!65 = distinct !DISubprogram(name: "cmp_squares", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = !DILocation(line: 23, column: 62, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "operator<", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = distinct !DILocation(line: 9, column: 72, scope: !69, inlinedAt: !70)
!69 = distinct !DISubprogram(name: "operator>", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = distinct !DILocation(line: 40, column: 56, scope: !65)
!71 = !DILocation(line: 23, column: 68, scope: !67, inlinedAt: !68)
!72 = !DILocation(line: 23, column: 64, scope: !67, inlinedAt: !68)
!73 = !DILocation(line: 40, column: 61, scope: !65)
!74 = !DILocation(line: 22, column: 65, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "operator==", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = distinct !DILocation(line: 8, column: 75, scope: !77, inlinedAt: !78)
!77 = distinct !DISubprogram(name: "operator!=", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!78 = distinct !DILocation(line: 40, column: 67, scope: !65)
!79 = !DILocation(line: 40, column: 72, scope: !65)
!80 = !DILocation(line: 40, column: 46, scope: !65)
!81 = distinct !DISubprogram(name: "created_count", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!82 = !DILocation(line: 4, column: 15, scope: !83, inlinedAt: !84)
!83 = distinct !DISubprogram(name: "Counter", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = distinct !DILocation(line: 20, column: 12, scope: !85, inlinedAt: !86)
!85 = distinct !DISubprogram(name: "Sq", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = distinct !DILocation(line: 41, column: 26, scope: !81)
!87 = !{!88, !88, i64 0}
!88 = !{!"int", !26, i64 0}
!89 = !DILocation(line: 4, column: 15, scope: !90, inlinedAt: !91)
!90 = distinct !DISubprogram(name: "Counter", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = distinct !DILocation(line: 28, column: 3, scope: !92, inlinedAt: !93)
!92 = distinct !DISubprogram(name: "Tri", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = distinct !DILocation(line: 41, column: 36, scope: !81)
!94 = !DILocation(line: 41, column: 73, scope: !81)
!95 = !DILocation(line: 41, column: 45, scope: !81)
