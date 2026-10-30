; ModuleID = 't04_expr_templates.cpp'
source_filename = "t04_expr_templates.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z9t04_saxpyPfPKfS1_fm(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, float noundef %3, i64 noundef %4) local_unnamed_addr #0 !dbg !8 {
  %6 = icmp eq i64 %4, 0, !dbg !11
  br i1 %6, label %39, label %7, !dbg !14

7:                                                ; preds = %5
  %8 = icmp ult i64 %4, 8, !dbg !14
  br i1 %8, label %26, label %9, !dbg !14

9:                                                ; preds = %7
  %10 = and i64 %4, -8, !dbg !14
  %11 = insertelement <8 x float> poison, float %3, i64 0, !dbg !14
  %12 = shufflevector <8 x float> %11, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !14
  br label %13, !dbg !14

13:                                               ; preds = %13, %9
  %14 = phi i64 [ 0, %9 ], [ %22, %13 ], !dbg !15
  %15 = getelementptr inbounds float, ptr %1, i64 %14, !dbg !16
  %16 = load <8 x float>, ptr %15, align 4, !dbg !16, !tbaa !23
  %17 = fmul <8 x float> %16, %12, !dbg !27
  %18 = getelementptr inbounds float, ptr %2, i64 %14, !dbg !28
  %19 = load <8 x float>, ptr %18, align 4, !dbg !28, !tbaa !23
  %20 = fadd <8 x float> %17, %19, !dbg !30
  %21 = getelementptr inbounds float, ptr %0, i64 %14, !dbg !33
  store <8 x float> %20, ptr %21, align 4, !dbg !34, !tbaa !23
  %22 = add nuw i64 %14, 8, !dbg !15
  %23 = icmp eq i64 %22, %10, !dbg !15
  br i1 %23, label %24, label %13, !dbg !15, !llvm.loop !35

24:                                               ; preds = %13
  %25 = icmp eq i64 %10, %4, !dbg !14
  br i1 %25, label %39, label %26, !dbg !14

26:                                               ; preds = %7, %24
  %27 = phi i64 [ 0, %7 ], [ %10, %24 ]
  br label %28, !dbg !14

28:                                               ; preds = %26, %28
  %29 = phi i64 [ %37, %28 ], [ %27, %26 ]
  %30 = getelementptr inbounds float, ptr %1, i64 %29, !dbg !16
  %31 = load float, ptr %30, align 4, !dbg !16, !tbaa !23
  %32 = fmul float %31, %3, !dbg !27
  %33 = getelementptr inbounds float, ptr %2, i64 %29, !dbg !28
  %34 = load float, ptr %33, align 4, !dbg !28, !tbaa !23
  %35 = fadd float %32, %34, !dbg !30
  %36 = getelementptr inbounds float, ptr %0, i64 %29, !dbg !33
  store float %35, ptr %36, align 4, !dbg !34, !tbaa !23
  %37 = add nuw i64 %29, 1, !dbg !15
  %38 = icmp eq i64 %37, %4, !dbg !11
  br i1 %38, label %39, label %28, !dbg !14, !llvm.loop !40

39:                                               ; preds = %28, %24, %5
  ret void, !dbg !41
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z9t04_comboPfPKfS1_S1_S1_m(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, ptr noalias nocapture noundef readonly %2, ptr noalias nocapture noundef readonly %3, ptr noalias nocapture noundef readonly %4, i64 noundef %5) local_unnamed_addr #0 !dbg !42 {
  %7 = icmp eq i64 %5, 0, !dbg !43
  br i1 %7, label %52, label %8, !dbg !46

8:                                                ; preds = %6
  %9 = icmp ult i64 %5, 8, !dbg !46
  br i1 %9, label %32, label %10, !dbg !46

10:                                               ; preds = %8
  %11 = and i64 %5, -8, !dbg !46
  br label %12, !dbg !46

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %28, %12 ], !dbg !47
  %14 = getelementptr inbounds float, ptr %1, i64 %13, !dbg !48
  %15 = load <8 x float>, ptr %14, align 4, !dbg !48, !tbaa !23
  %16 = getelementptr inbounds float, ptr %2, i64 %13, !dbg !56
  %17 = load <8 x float>, ptr %16, align 4, !dbg !56, !tbaa !23
  %18 = fadd <8 x float> %15, %17, !dbg !58
  %19 = getelementptr inbounds float, ptr %3, i64 %13, !dbg !60
  %20 = load <8 x float>, ptr %19, align 4, !dbg !60, !tbaa !23
  %21 = getelementptr inbounds float, ptr %4, i64 %13, !dbg !64
  %22 = load <8 x float>, ptr %21, align 4, !dbg !64, !tbaa !23
  %23 = fsub <8 x float> %20, %22, !dbg !66
  %24 = fmul <8 x float> %18, %23, !dbg !69
  %25 = fmul <8 x float> %15, <float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 5.000000e-01>, !dbg !72
  %26 = fadd <8 x float> %25, %24, !dbg !74
  %27 = getelementptr inbounds float, ptr %0, i64 %13, !dbg !76
  store <8 x float> %26, ptr %27, align 4, !dbg !77, !tbaa !23
  %28 = add nuw i64 %13, 8, !dbg !47
  %29 = icmp eq i64 %28, %11, !dbg !47
  br i1 %29, label %30, label %12, !dbg !47, !llvm.loop !78

30:                                               ; preds = %12
  %31 = icmp eq i64 %11, %5, !dbg !46
  br i1 %31, label %52, label %32, !dbg !46

32:                                               ; preds = %8, %30
  %33 = phi i64 [ 0, %8 ], [ %11, %30 ]
  br label %34, !dbg !46

34:                                               ; preds = %32, %34
  %35 = phi i64 [ %50, %34 ], [ %33, %32 ]
  %36 = getelementptr inbounds float, ptr %1, i64 %35, !dbg !48
  %37 = load float, ptr %36, align 4, !dbg !48, !tbaa !23
  %38 = getelementptr inbounds float, ptr %2, i64 %35, !dbg !56
  %39 = load float, ptr %38, align 4, !dbg !56, !tbaa !23
  %40 = fadd float %37, %39, !dbg !58
  %41 = getelementptr inbounds float, ptr %3, i64 %35, !dbg !60
  %42 = load float, ptr %41, align 4, !dbg !60, !tbaa !23
  %43 = getelementptr inbounds float, ptr %4, i64 %35, !dbg !64
  %44 = load float, ptr %43, align 4, !dbg !64, !tbaa !23
  %45 = fsub float %42, %44, !dbg !66
  %46 = fmul float %40, %45, !dbg !69
  %47 = fmul float %37, 5.000000e-01, !dbg !72
  %48 = fadd float %47, %46, !dbg !74
  %49 = getelementptr inbounds float, ptr %0, i64 %35, !dbg !76
  store float %48, ptr %49, align 4, !dbg !77, !tbaa !23
  %50 = add nuw i64 %35, 1, !dbg !47
  %51 = icmp eq i64 %50, %5, !dbg !43
  br i1 %51, label %52, label %34, !dbg !46, !llvm.loop !80

52:                                               ; preds = %34, %30, %6
  ret void, !dbg !81
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t04_expr_templates.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "t04_saxpy", scope: !1, file: !1, line: 58, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 21, column: 31, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "operator=<BinExpr<ScaleExpr<VecRef>, VecRef, AddOp> >", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 61, column: 5, scope: !8)
!14 = !DILocation(line: 21, column: 5, scope: !12, inlinedAt: !13)
!15 = !DILocation(line: 21, column: 36, scope: !12, inlinedAt: !13)
!16 = !DILocation(line: 15, column: 50, scope: !17, inlinedAt: !18)
!17 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = distinct !DILocation(line: 40, column: 54, scope: !19, inlinedAt: !20)
!19 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = distinct !DILocation(line: 31, column: 60, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!22 = distinct !DILocation(line: 21, column: 48, scope: !12, inlinedAt: !13)
!23 = !{!24, !24, i64 0}
!24 = !{!"float", !25, i64 0}
!25 = !{!"omnipotent char", !26, i64 0}
!26 = !{!"Simple C++ TBAA"}
!27 = !DILocation(line: 40, column: 52, scope: !19, inlinedAt: !20)
!28 = !DILocation(line: 15, column: 50, scope: !17, inlinedAt: !29)
!29 = distinct !DILocation(line: 31, column: 66, scope: !21, inlinedAt: !22)
!30 = !DILocation(line: 44, column: 64, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "apply", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = distinct !DILocation(line: 31, column: 50, scope: !21, inlinedAt: !22)
!33 = !DILocation(line: 21, column: 41, scope: !12, inlinedAt: !13)
!34 = !DILocation(line: 21, column: 46, scope: !12, inlinedAt: !13)
!35 = distinct !{!35, !14, !36, !37, !38, !39}
!36 = !DILocation(line: 21, column: 51, scope: !12, inlinedAt: !13)
!37 = !{!"llvm.loop.mustprogress"}
!38 = !{!"llvm.loop.isvectorized", i32 1}
!39 = !{!"llvm.loop.unroll.runtime.disable"}
!40 = distinct !{!40, !14, !36, !37, !39, !38}
!41 = !DILocation(line: 62, column: 1, scope: !8)
!42 = distinct !DISubprogram(name: "t04_combo", scope: !1, file: !1, line: 65, type: !9, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = !DILocation(line: 21, column: 31, scope: !44, inlinedAt: !45)
!44 = distinct !DISubprogram(name: "operator=<BinExpr<BinExpr<BinExpr<VecRef, VecRef, AddOp>, BinExpr<VecRef, VecRef, SubOp>, MulOp>, ScaleExpr<VecRef>, AddOp> >", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = distinct !DILocation(line: 69, column: 5, scope: !42)
!46 = !DILocation(line: 21, column: 5, scope: !44, inlinedAt: !45)
!47 = !DILocation(line: 21, column: 36, scope: !44, inlinedAt: !45)
!48 = !DILocation(line: 15, column: 50, scope: !17, inlinedAt: !49)
!49 = distinct !DILocation(line: 31, column: 60, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 31, column: 60, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 31, column: 60, scope: !54, inlinedAt: !55)
!54 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = distinct !DILocation(line: 21, column: 48, scope: !44, inlinedAt: !45)
!56 = !DILocation(line: 15, column: 50, scope: !17, inlinedAt: !57)
!57 = distinct !DILocation(line: 31, column: 66, scope: !50, inlinedAt: !51)
!58 = !DILocation(line: 44, column: 64, scope: !31, inlinedAt: !59)
!59 = distinct !DILocation(line: 31, column: 50, scope: !50, inlinedAt: !51)
!60 = !DILocation(line: 15, column: 50, scope: !17, inlinedAt: !61)
!61 = distinct !DILocation(line: 31, column: 60, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "operator[]", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = distinct !DILocation(line: 31, column: 66, scope: !52, inlinedAt: !53)
!64 = !DILocation(line: 15, column: 50, scope: !17, inlinedAt: !65)
!65 = distinct !DILocation(line: 31, column: 66, scope: !62, inlinedAt: !63)
!66 = !DILocation(line: 45, column: 64, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "apply", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = distinct !DILocation(line: 31, column: 50, scope: !62, inlinedAt: !63)
!69 = !DILocation(line: 46, column: 64, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "apply", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = distinct !DILocation(line: 31, column: 50, scope: !52, inlinedAt: !53)
!72 = !DILocation(line: 40, column: 52, scope: !19, inlinedAt: !73)
!73 = distinct !DILocation(line: 31, column: 66, scope: !54, inlinedAt: !55)
!74 = !DILocation(line: 44, column: 64, scope: !31, inlinedAt: !75)
!75 = distinct !DILocation(line: 31, column: 50, scope: !54, inlinedAt: !55)
!76 = !DILocation(line: 21, column: 41, scope: !44, inlinedAt: !45)
!77 = !DILocation(line: 21, column: 46, scope: !44, inlinedAt: !45)
!78 = distinct !{!78, !46, !79, !37, !38, !39}
!79 = !DILocation(line: 21, column: 51, scope: !44, inlinedAt: !45)
!80 = distinct !{!80, !46, !79, !37, !39, !38}
!81 = !DILocation(line: 70, column: 1, scope: !42)
