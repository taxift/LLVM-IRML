; ModuleID = 'v09_complex.cpp'
source_filename = "v09_complex.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::complex" = type { float, float }
%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::complex.0" = type { double, double }

$_ZNSt3__1mlB8ne180100IfEENS_7complexIT_EERKS3_S5_ = comdat any

; Function Attrs: mustprogress uwtable
define dso_local void @_Z4cmulPNSt3__17complexIfEEPKS1_S4_i(ptr noalias nocapture noundef writeonly %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !8 {
  %5 = icmp sgt i32 %3, 0, !dbg !11
  br i1 %5, label %6, label %8, !dbg !12

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !11
  br label %9, !dbg !12

8:                                                ; preds = %9, %4
  ret void, !dbg !13

9:                                                ; preds = %6, %9
  %10 = phi i64 [ 0, %6 ], [ %15, %9 ]
  %11 = getelementptr inbounds %"class.std::__1::complex", ptr %1, i64 %10, !dbg !14
  %12 = getelementptr inbounds %"class.std::__1::complex", ptr %2, i64 %10, !dbg !15
  %13 = tail call <2 x float> @_ZNSt3__1mlB8ne180100IfEENS_7complexIT_EERKS3_S5_(ptr noundef nonnull align 4 dereferenceable(8) %11, ptr noundef nonnull align 4 dereferenceable(8) %12), !dbg !16
  %14 = getelementptr inbounds %"class.std::__1::complex", ptr %0, i64 %10, !dbg !17
  store <2 x float> %13, ptr %14, align 4, !dbg !18, !tbaa.struct !19
  %15 = add nuw nsw i64 %10, 1, !dbg !24
  %16 = icmp eq i64 %15, %7, !dbg !11
  br i1 %16, label %8, label %9, !dbg !12, !llvm.loop !25
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden <2 x float> @_ZNSt3__1mlB8ne180100IfEENS_7complexIT_EERKS3_S5_(ptr noundef nonnull align 4 dereferenceable(8) %0, ptr noundef nonnull align 4 dereferenceable(8) %1) local_unnamed_addr #0 comdat !dbg !28 {
  %3 = load <2 x float>, ptr %0, align 4, !dbg !30, !tbaa !20
  %4 = shufflevector <2 x float> %3, <2 x float> poison, <4 x i32> <i32 0, i32 1, i32 0, i32 1>, !dbg !30
  %5 = load <2 x float>, ptr %1, align 4, !dbg !33, !tbaa !20
  %6 = shufflevector <2 x float> %5, <2 x float> poison, <4 x i32> <i32 0, i32 1, i32 1, i32 0>, !dbg !33
  %7 = fmul <4 x float> %4, %6, !dbg !35
  %8 = shufflevector <4 x float> %7, <4 x float> poison, <4 x i32> <i32 1, i32 poison, i32 poison, i32 poison>, !dbg !36
  %9 = fsub <4 x float> %7, %8, !dbg !36
  %10 = extractelement <4 x float> %9, i64 0, !dbg !36
  %11 = shufflevector <4 x float> %7, <4 x float> poison, <4 x i32> <i32 poison, i32 poison, i32 3, i32 poison>, !dbg !37
  %12 = fadd <4 x float> %11, %7, !dbg !37
  %13 = extractelement <4 x float> %12, i64 2, !dbg !37
  %14 = fcmp uno float %10, 0.000000e+00, !dbg !38
  %15 = fcmp uno float %13, 0.000000e+00
  %16 = and i1 %14, %15, !dbg !42
  br i1 %16, label %17, label %92, !dbg !42

17:                                               ; preds = %2
  %18 = tail call <2 x float> @llvm.fabs.v2f32(<2 x float> %3), !dbg !43
  %19 = fcmp une <2 x float> %18, <float 0x7FF0000000000000, float 0x7FF0000000000000>, !dbg !43
  %20 = extractelement <2 x i1> %19, i64 0, !dbg !46
  %21 = extractelement <2 x i1> %19, i64 1, !dbg !46
  %22 = and i1 %20, %21, !dbg !46
  %23 = extractelement <2 x float> %5, i64 0, !dbg !46
  %24 = extractelement <2 x float> %5, i64 1, !dbg !46
  br i1 %22, label %37, label %25, !dbg !46

25:                                               ; preds = %17
  %26 = extractelement <2 x float> %18, i64 1, !dbg !47
  %27 = fcmp oeq float %26, 0x7FF0000000000000, !dbg !47
  %28 = insertelement <2 x i1> %19, i1 %27, i64 1, !dbg !49
  %29 = select <2 x i1> %28, <2 x float> <float 0.000000e+00, float 1.000000e+00>, <2 x float> <float 1.000000e+00, float 0.000000e+00>, !dbg !49
  %30 = tail call <2 x float> @llvm.copysign.v2f32(<2 x float> %29, <2 x float> %3), !dbg !50
  %31 = fcmp uno float %23, 0.000000e+00, !dbg !53
  %32 = tail call float @llvm.copysign.f32(float 0.000000e+00, float %23), !dbg !55
  %33 = select i1 %31, float %32, float %23, !dbg !55
  %34 = fcmp uno float %24, 0.000000e+00, !dbg !56
  br i1 %34, label %35, label %37, !dbg !58

35:                                               ; preds = %25
  %36 = tail call noundef float @llvm.copysign.f32(float 0.000000e+00, float %24), !dbg !59
  br label %37, !dbg !61

37:                                               ; preds = %17, %25, %35
  %38 = phi float [ %36, %35 ], [ %24, %25 ], [ %24, %17 ], !dbg !62
  %39 = phi float [ %33, %35 ], [ %33, %25 ], [ %23, %17 ], !dbg !62
  %40 = phi <2 x float> [ %30, %35 ], [ %30, %25 ], [ %3, %17 ], !dbg !62
  %41 = tail call float @llvm.fabs.f32(float %39), !dbg !63
  %42 = fcmp oeq float %41, 0x7FF0000000000000, !dbg !63
  %43 = tail call float @llvm.fabs.f32(float %38)
  %44 = fcmp oeq float %43, 0x7FF0000000000000
  %45 = or i1 %44, %42, !dbg !65
  br i1 %45, label %46, label %59, !dbg !65

46:                                               ; preds = %37
  %47 = select i1 %42, float 1.000000e+00, float 0.000000e+00, !dbg !66
  %48 = tail call noundef float @llvm.copysign.f32(float %47, float %39), !dbg !67
  %49 = select i1 %44, float 1.000000e+00, float 0.000000e+00, !dbg !69
  %50 = tail call noundef float @llvm.copysign.f32(float %49, float %38), !dbg !70
  %51 = extractelement <2 x float> %40, i64 0, !dbg !72
  %52 = fcmp uno float %51, 0.000000e+00, !dbg !73
  %53 = tail call float @llvm.copysign.f32(float 0.000000e+00, float %51), !dbg !72
  %54 = select i1 %52, float %53, float %51, !dbg !72
  %55 = extractelement <2 x float> %40, i64 1, !dbg !75
  %56 = fcmp uno float %55, 0.000000e+00, !dbg !76
  br i1 %56, label %57, label %80, !dbg !75

57:                                               ; preds = %46
  %58 = tail call noundef float @llvm.copysign.f32(float 0.000000e+00, float %55), !dbg !78
  br label %80, !dbg !80

59:                                               ; preds = %37
  %60 = extractelement <2 x float> %40, i64 0, !dbg !81
  %61 = extractelement <2 x float> %40, i64 1, !dbg !81
  br i1 %22, label %62, label %80, !dbg !81

62:                                               ; preds = %59
  %63 = tail call <4 x float> @llvm.fabs.v4f32(<4 x float> %7)
  %64 = fcmp oeq <4 x float> %63, <float 0x7FF0000000000000, float 0x7FF0000000000000, float 0x7FF0000000000000, float 0x7FF0000000000000>
  %65 = bitcast <4 x i1> %64 to i4, !dbg !82
  %66 = icmp eq i4 %65, 0, !dbg !82
  br i1 %66, label %92, label %67, !dbg !82

67:                                               ; preds = %62
  %68 = fcmp uno float %60, 0.000000e+00, !dbg !83
  %69 = tail call float @llvm.copysign.f32(float 0.000000e+00, float %60), !dbg !85
  %70 = select i1 %68, float %69, float %60, !dbg !85
  %71 = fcmp uno float %61, 0.000000e+00, !dbg !86
  %72 = tail call float @llvm.copysign.f32(float 0.000000e+00, float %61), !dbg !88
  %73 = select i1 %71, float %72, float %61, !dbg !88
  %74 = fcmp uno float %39, 0.000000e+00, !dbg !89
  %75 = tail call float @llvm.copysign.f32(float 0.000000e+00, float %39), !dbg !91
  %76 = select i1 %74, float %75, float %39, !dbg !91
  %77 = fcmp uno float %38, 0.000000e+00, !dbg !92
  br i1 %77, label %78, label %80, !dbg !94

78:                                               ; preds = %67
  %79 = tail call noundef float @llvm.copysign.f32(float 0.000000e+00, float %38), !dbg !95
  br label %80, !dbg !97

80:                                               ; preds = %46, %57, %67, %78, %59
  %81 = phi float [ %70, %67 ], [ %70, %78 ], [ %60, %59 ], [ %54, %57 ], [ %54, %46 ]
  %82 = phi float [ %73, %67 ], [ %73, %78 ], [ %61, %59 ], [ %58, %57 ], [ %55, %46 ]
  %83 = phi float [ %76, %67 ], [ %76, %78 ], [ %39, %59 ], [ %48, %57 ], [ %48, %46 ]
  %84 = phi float [ %38, %67 ], [ %79, %78 ], [ %38, %59 ], [ %50, %57 ], [ %50, %46 ]
  %85 = fneg float %82, !dbg !98
  %86 = fmul float %84, %85, !dbg !98
  %87 = tail call float @llvm.fmuladd.f32(float %81, float %83, float %86), !dbg !98
  %88 = fmul float %87, 0x7FF0000000000000, !dbg !99
  %89 = fmul float %82, %83, !dbg !100
  %90 = tail call float @llvm.fmuladd.f32(float %81, float %84, float %89), !dbg !101
  %91 = fmul float %90, 0x7FF0000000000000, !dbg !102
  br label %92, !dbg !103

92:                                               ; preds = %62, %80, %2
  %93 = phi float [ %10, %2 ], [ %88, %80 ], [ %10, %62 ], !dbg !62
  %94 = phi float [ %13, %2 ], [ %91, %80 ], [ %13, %62 ], !dbg !62
  %95 = insertelement <2 x float> poison, float %93, i64 0, !dbg !104
  %96 = insertelement <2 x float> %95, float %94, i64 1, !dbg !107
  ret <2 x float> %96, !dbg !108
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local { double, double } @_Z4csumRKNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #1 !dbg !109 {
  %2 = load ptr, ptr %0, align 8, !dbg !110, !tbaa !114
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !119
  %4 = load ptr, ptr %3, align 8, !dbg !119, !tbaa !122
  %5 = icmp eq ptr %2, %4, !dbg !123
  br i1 %5, label %6, label %12, !dbg !129

6:                                                ; preds = %12, %1
  %7 = phi <2 x double> [ zeroinitializer, %1 ], [ %16, %12 ], !dbg !130
  %8 = extractelement <2 x double> %7, i64 0, !dbg !131
  %9 = insertvalue { double, double } poison, double %8, 0, !dbg !131
  %10 = extractelement <2 x double> %7, i64 1, !dbg !131
  %11 = insertvalue { double, double } %9, double %10, 1, !dbg !131
  ret { double, double } %11, !dbg !131

12:                                               ; preds = %1, %12
  %13 = phi ptr [ %17, %12 ], [ %2, %1 ]
  %14 = phi <2 x double> [ %16, %12 ], [ zeroinitializer, %1 ]
  %15 = load <2 x double>, ptr %13, align 8, !dbg !132, !tbaa !137
  %16 = fadd <2 x double> %14, %15, !dbg !139
  %17 = getelementptr inbounds %"class.std::__1::complex.0", ptr %13, i64 1, !dbg !140
  %18 = icmp eq ptr %17, %4, !dbg !123
  br i1 %18, label %6, label %12, !dbg !129, !llvm.loop !143
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.copysign.f32(float, float) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fabs.v4f32(<4 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x float> @llvm.copysign.v2f32(<2 x float>, <2 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x float> @llvm.fabs.v2f32(<2 x float>) #3

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="64" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v09_complex.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "cmul", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 21, scope: !8)
!12 = !DILocation(line: 4, column: 3, scope: !8)
!13 = !DILocation(line: 5, column: 1, scope: !8)
!14 = !DILocation(line: 4, column: 38, scope: !8)
!15 = !DILocation(line: 4, column: 45, scope: !8)
!16 = !DILocation(line: 4, column: 43, scope: !8)
!17 = !DILocation(line: 4, column: 31, scope: !8)
!18 = !DILocation(line: 4, column: 36, scope: !8)
!19 = !{i64 0, i64 4, !20, i64 4, i64 4, !20}
!20 = !{!21, !21, i64 0}
!21 = !{!"float", !22, i64 0}
!22 = !{!"omnipotent char", !23, i64 0}
!23 = !{!"Simple C++ TBAA"}
!24 = !DILocation(line: 4, column: 26, scope: !8)
!25 = distinct !{!25, !12, !26, !27}
!26 = !DILocation(line: 4, column: 48, scope: !8)
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !DISubprogram(name: "operator*<float>", scope: !29, file: !29, line: 626, type: !9, scopeLine: 626, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/complex", directory: "")
!30 = !DILocation(line: 353, column: 71, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "real", scope: !29, file: !29, line: 353, type: !9, scopeLine: 353, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = distinct !DILocation(line: 627, column: 17, scope: !28)
!33 = !DILocation(line: 353, column: 71, scope: !31, inlinedAt: !34)
!34 = distinct !DILocation(line: 629, column: 17, scope: !28)
!35 = !DILocation(line: 661, column: 18, scope: !28)
!36 = !DILocation(line: 664, column: 19, scope: !28)
!37 = !DILocation(line: 665, column: 19, scope: !28)
!38 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !41)
!39 = distinct !DISubprogram(name: "__constexpr_isnan<float, 0>", scope: !40, file: !40, line: 573, type: !9, scopeLine: 573, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/cmath", directory: "")
!41 = distinct !DILocation(line: 666, column: 7, scope: !28)
!42 = !DILocation(line: 666, column: 35, scope: !28)
!43 = !DILocation(line: 589, column: 10, scope: !44, inlinedAt: !45)
!44 = distinct !DISubprogram(name: "__constexpr_isinf<float, 0>", scope: !40, file: !40, line: 587, type: !9, scopeLine: 587, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = distinct !DILocation(line: 668, column: 9, scope: !28)
!46 = !DILocation(line: 668, column: 37, scope: !28)
!47 = !DILocation(line: 589, column: 10, scope: !44, inlinedAt: !48)
!48 = distinct !DILocation(line: 670, column: 39, scope: !28)
!49 = !DILocation(line: 670, column: 39, scope: !28)
!50 = !DILocation(line: 615, column: 10, scope: !51, inlinedAt: !52)
!51 = distinct !DISubprogram(name: "__constexpr_copysign", scope: !40, file: !40, line: 614, type: !9, scopeLine: 614, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = distinct !DILocation(line: 670, column: 13, scope: !28)
!53 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !54)
!54 = distinct !DILocation(line: 671, column: 11, scope: !28)
!55 = !DILocation(line: 671, column: 11, scope: !28)
!56 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !57)
!57 = distinct !DILocation(line: 673, column: 11, scope: !28)
!58 = !DILocation(line: 673, column: 11, scope: !28)
!59 = !DILocation(line: 615, column: 10, scope: !51, inlinedAt: !60)
!60 = distinct !DILocation(line: 674, column: 15, scope: !28)
!61 = !DILocation(line: 674, column: 9, scope: !28)
!62 = !DILocation(line: 0, scope: !28)
!63 = !DILocation(line: 589, column: 10, scope: !44, inlinedAt: !64)
!64 = distinct !DILocation(line: 677, column: 9, scope: !28)
!65 = !DILocation(line: 677, column: 37, scope: !28)
!66 = !DILocation(line: 678, column: 39, scope: !28)
!67 = !DILocation(line: 615, column: 10, scope: !51, inlinedAt: !68)
!68 = distinct !DILocation(line: 678, column: 13, scope: !28)
!69 = !DILocation(line: 679, column: 39, scope: !28)
!70 = !DILocation(line: 615, column: 10, scope: !51, inlinedAt: !71)
!71 = distinct !DILocation(line: 679, column: 13, scope: !28)
!72 = !DILocation(line: 680, column: 11, scope: !28)
!73 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !74)
!74 = distinct !DILocation(line: 680, column: 11, scope: !28)
!75 = !DILocation(line: 682, column: 11, scope: !28)
!76 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !77)
!77 = distinct !DILocation(line: 682, column: 11, scope: !28)
!78 = !DILocation(line: 615, column: 10, scope: !51, inlinedAt: !79)
!79 = distinct !DILocation(line: 683, column: 15, scope: !28)
!80 = !DILocation(line: 683, column: 9, scope: !28)
!81 = !DILocation(line: 686, column: 19, scope: !28)
!82 = !DILocation(line: 686, column: 52, scope: !28)
!83 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !84)
!84 = distinct !DILocation(line: 688, column: 11, scope: !28)
!85 = !DILocation(line: 688, column: 11, scope: !28)
!86 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !87)
!87 = distinct !DILocation(line: 690, column: 11, scope: !28)
!88 = !DILocation(line: 690, column: 11, scope: !28)
!89 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !90)
!90 = distinct !DILocation(line: 692, column: 11, scope: !28)
!91 = !DILocation(line: 692, column: 11, scope: !28)
!92 = !DILocation(line: 575, column: 10, scope: !39, inlinedAt: !93)
!93 = distinct !DILocation(line: 694, column: 11, scope: !28)
!94 = !DILocation(line: 694, column: 11, scope: !28)
!95 = !DILocation(line: 615, column: 10, scope: !51, inlinedAt: !96)
!96 = distinct !DILocation(line: 695, column: 15, scope: !28)
!97 = !DILocation(line: 695, column: 9, scope: !28)
!98 = !DILocation(line: 699, column: 40, scope: !28)
!99 = !DILocation(line: 699, column: 27, scope: !28)
!100 = !DILocation(line: 700, column: 46, scope: !28)
!101 = !DILocation(line: 700, column: 40, scope: !28)
!102 = !DILocation(line: 700, column: 27, scope: !28)
!103 = !DILocation(line: 701, column: 5, scope: !28)
!104 = !DILocation(line: 349, column: 91, scope: !105, inlinedAt: !106)
!105 = distinct !DISubprogram(name: "complex", scope: !29, file: !29, line: 349, type: !9, scopeLine: 349, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = distinct !DILocation(line: 703, column: 10, scope: !28)
!107 = !DILocation(line: 349, column: 104, scope: !105, inlinedAt: !106)
!108 = !DILocation(line: 704, column: 1, scope: !28)
!109 = distinct !DISubprogram(name: "csum", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = !DILocation(line: 1375, column: 28, scope: !111, inlinedAt: !113)
!111 = distinct !DISubprogram(name: "begin", scope: !112, file: !112, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!113 = distinct !DILocation(line: 8, column: 16, scope: !109)
!114 = !{!115, !116, i64 0}
!115 = !{!"_ZTSNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEE", !116, i64 0, !116, i64 8, !117, i64 16}
!116 = !{!"any pointer", !22, i64 0}
!117 = !{!"_ZTSNSt3__117__compressed_pairIPNS_7complexIdEENS_9allocatorIS2_EEEE", !118, i64 0}
!118 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_7complexIdEELi0ELb0EEE", !116, i64 0}
!119 = !DILocation(line: 1387, column: 28, scope: !120, inlinedAt: !121)
!120 = distinct !DISubprogram(name: "end", scope: !112, file: !112, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!121 = distinct !DILocation(line: 8, column: 16, scope: !109)
!122 = !{!115, !116, i64 8}
!123 = !DILocation(line: 109, column: 21, scope: !124, inlinedAt: !126)
!124 = distinct !DISubprogram(name: "operator==<const std::__1::complex<double> *>", scope: !125, file: !125, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!125 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!126 = distinct !DILocation(line: 133, column: 16, scope: !127, inlinedAt: !128)
!127 = distinct !DISubprogram(name: "operator!=<const std::__1::complex<double> *>", scope: !125, file: !125, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!128 = distinct !DILocation(line: 8, column: 16, scope: !109)
!129 = !DILocation(line: 8, column: 16, scope: !109)
!130 = !DILocation(line: 0, scope: !109)
!131 = !DILocation(line: 9, column: 3, scope: !109)
!132 = !DILocation(line: 425, column: 72, scope: !133, inlinedAt: !134)
!133 = distinct !DISubprogram(name: "real", scope: !29, file: !29, line: 425, type: !9, scopeLine: 425, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!134 = distinct !DILocation(line: 463, column: 18, scope: !135, inlinedAt: !136)
!135 = distinct !DISubprogram(name: "operator+=<double>", scope: !29, file: !29, line: 462, type: !9, scopeLine: 462, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!136 = distinct !DILocation(line: 8, column: 23, scope: !109)
!137 = !{!138, !138, i64 0}
!138 = !{!"double", !22, i64 0}
!139 = !DILocation(line: 463, column: 11, scope: !135, inlinedAt: !136)
!140 = !DILocation(line: 53, column: 5, scope: !141, inlinedAt: !142)
!141 = distinct !DISubprogram(name: "operator++", scope: !125, file: !125, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!142 = distinct !DILocation(line: 8, column: 16, scope: !109)
!143 = distinct !{!143, !144, !145}
!144 = !DILocation(line: 8, column: 3, scope: !109)
!145 = !DILocation(line: 8, column: 26, scope: !109)
