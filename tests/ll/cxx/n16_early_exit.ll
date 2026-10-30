; ModuleID = 'n16_early_exit.cpp'
source_filename = "n16_early_exit.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z18n16_find_first_i32PKiii(ptr nocapture noundef readonly %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %17, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  br label %7, !dbg !12

7:                                                ; preds = %5, %12
  %8 = phi i64 [ 0, %5 ], [ %13, %12 ]
  %9 = getelementptr inbounds i32, ptr %0, i64 %8, !dbg !13
  %10 = load i32, ptr %9, align 4, !dbg !13, !tbaa !14
  %11 = icmp eq i32 %10, %1, !dbg !18
  br i1 %11, label %15, label %12, !dbg !13

12:                                               ; preds = %7
  %13 = add nuw nsw i64 %8, 1, !dbg !19
  %14 = icmp eq i64 %13, %6, !dbg !11
  br i1 %14, label %17, label %7, !dbg !12, !llvm.loop !20

15:                                               ; preds = %7
  %16 = trunc i64 %8 to i32
  br label %17, !dbg !23

17:                                               ; preds = %12, %15, %3
  %18 = phi i32 [ -1, %3 ], [ %16, %15 ], [ -1, %12 ]
  ret i32 %18, !dbg !23
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z15n16_strlen_likePKc(ptr nocapture noundef readonly %0) local_unnamed_addr #0 !dbg !24 {
  br label %2, !dbg !25

2:                                                ; preds = %2, %1
  %3 = phi i64 [ 0, %1 ], [ %7, %2 ], !dbg !26
  %4 = getelementptr inbounds i8, ptr %0, i64 %3, !dbg !27
  %5 = load i8, ptr %4, align 1, !dbg !27, !tbaa !28
  %6 = icmp eq i8 %5, 0, !dbg !27
  %7 = add i64 %3, 1, !dbg !29
  br i1 %6, label %8, label %2, !dbg !25, !llvm.loop !30

8:                                                ; preds = %2
  ret i64 %3, !dbg !32
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z16n16_all_positivePKdi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !33 {
  %3 = icmp slt i32 %1, 1, !dbg !34
  br i1 %3, label %19, label %4, !dbg !35

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !35
  %6 = zext nneg i32 %1 to i64, !dbg !34
  %7 = load double, ptr %0, align 8, !dbg !36, !tbaa !37
  %8 = fcmp ogt double %7, 0.000000e+00, !dbg !39
  br i1 %8, label %9, label %19, !dbg !40

9:                                                ; preds = %4, %13
  %10 = phi i64 [ %11, %13 ], [ 0, %4 ]
  %11 = add nuw nsw i64 %10, 1, !dbg !41
  %12 = icmp eq i64 %11, %6, !dbg !34
  br i1 %12, label %17, label %13, !dbg !35, !llvm.loop !42

13:                                               ; preds = %9
  %14 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !36
  %15 = load double, ptr %14, align 8, !dbg !36, !tbaa !37
  %16 = fcmp ogt double %15, 0.000000e+00, !dbg !39
  br i1 %16, label %9, label %17, !dbg !40, !llvm.loop !42

17:                                               ; preds = %9, %13
  %18 = icmp uge i64 %11, %5
  br label %19, !dbg !44

19:                                               ; preds = %17, %4, %2
  %20 = phi i1 [ true, %2 ], [ false, %4 ], [ %18, %17 ], !dbg !34
  ret i1 %20, !dbg !44
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z18n16_first_mismatchPKhS0_i(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !45 {
  %4 = icmp sgt i32 %2, 0, !dbg !46
  br i1 %4, label %5, label %19, !dbg !47

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !46
  br label %7, !dbg !47

7:                                                ; preds = %5, %14
  %8 = phi i64 [ 0, %5 ], [ %15, %14 ]
  %9 = getelementptr inbounds i8, ptr %0, i64 %8, !dbg !48
  %10 = load i8, ptr %9, align 1, !dbg !48, !tbaa !28
  %11 = getelementptr inbounds i8, ptr %1, i64 %8, !dbg !49
  %12 = load i8, ptr %11, align 1, !dbg !49, !tbaa !28
  %13 = icmp eq i8 %10, %12, !dbg !50
  br i1 %13, label %14, label %17, !dbg !48

14:                                               ; preds = %7
  %15 = add nuw nsw i64 %8, 1, !dbg !51
  %16 = icmp eq i64 %15, %6, !dbg !46
  br i1 %16, label %19, label %7, !dbg !47, !llvm.loop !52

17:                                               ; preds = %7
  %18 = trunc i64 %8 to i32
  br label %19

19:                                               ; preds = %14, %17, %3
  %20 = phi i32 [ 0, %3 ], [ %18, %17 ], [ %2, %14 ], !dbg !54
  %21 = tail call i32 @llvm.smin.i32(i32 %20, i32 %2)
  ret i32 %21, !dbg !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z17n16_sum_until_negPKli(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !56 {
  %3 = icmp sgt i32 %1, 0, !dbg !57
  br i1 %3, label %4, label %16, !dbg !58

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !57
  br label %6, !dbg !58

6:                                                ; preds = %4, %12
  %7 = phi i64 [ 0, %4 ], [ %14, %12 ]
  %8 = phi i64 [ 0, %4 ], [ %13, %12 ]
  %9 = getelementptr inbounds i64, ptr %0, i64 %7, !dbg !59
  %10 = load i64, ptr %9, align 8, !dbg !59, !tbaa !60
  %11 = icmp slt i64 %10, 0, !dbg !62
  br i1 %11, label %16, label %12, !dbg !59

12:                                               ; preds = %6
  %13 = add nuw nsw i64 %10, %8, !dbg !63
  %14 = add nuw nsw i64 %7, 1, !dbg !64
  %15 = icmp eq i64 %14, %5, !dbg !57
  br i1 %15, label %16, label %6, !dbg !58, !llvm.loop !65

16:                                               ; preds = %12, %6, %2
  %17 = phi i64 [ 0, %2 ], [ %8, %6 ], [ %13, %12 ], !dbg !67
  ret i64 %17, !dbg !68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z17n16_any_set_fixedRA64_Kj(ptr nocapture noundef nonnull readonly align 4 dereferenceable(256) %0) local_unnamed_addr #0 !dbg !69 {
  %2 = load <64 x i32>, ptr %0, align 4, !dbg !70, !tbaa !14
  %3 = tail call i32 @llvm.vector.reduce.or.v64i32(<64 x i32> %2), !dbg !71
  %4 = icmp ne i32 %3, 0, !dbg !72
  ret i1 %4, !dbg !73
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z17n16_while_unknownPsPKsS1_(ptr noalias nocapture noundef writeonly %0, ptr noalias noundef readonly %1, ptr noundef readnone %2) local_unnamed_addr #1 !dbg !74 {
  %4 = icmp eq ptr %1, %2, !dbg !75
  br i1 %4, label %66, label %5, !dbg !76

5:                                                ; preds = %3
  %6 = ptrtoint ptr %2 to i64, !dbg !75
  %7 = ptrtoint ptr %1 to i64, !dbg !75
  %8 = add i64 %6, -2, !dbg !76
  %9 = sub i64 %8, %7, !dbg !76
  %10 = lshr i64 %9, 1, !dbg !76
  %11 = add nuw i64 %10, 1, !dbg !76
  %12 = icmp ult i64 %9, 14, !dbg !76
  br i1 %12, label %55, label %13, !dbg !76

13:                                               ; preds = %5
  %14 = icmp ult i64 %9, 30, !dbg !76
  br i1 %14, label %36, label %15, !dbg !76

15:                                               ; preds = %13
  %16 = and i64 %11, -16, !dbg !76
  br label %17, !dbg !76

17:                                               ; preds = %17, %15
  %18 = phi i64 [ 0, %15 ], [ %25, %17 ]
  %19 = shl i64 %18, 1, !dbg !76
  %20 = getelementptr i8, ptr %0, i64 %19, !dbg !76
  %21 = shl i64 %18, 1, !dbg !76
  %22 = getelementptr i8, ptr %1, i64 %21, !dbg !76
  %23 = load <16 x i16>, ptr %22, align 2, !dbg !77, !tbaa !78
  %24 = mul <16 x i16> %23, <i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3>, !dbg !80
  store <16 x i16> %24, ptr %20, align 2, !dbg !81, !tbaa !78
  %25 = add nuw i64 %18, 16
  %26 = icmp eq i64 %25, %16
  br i1 %26, label %27, label %17, !llvm.loop !82

27:                                               ; preds = %17
  %28 = icmp eq i64 %11, %16, !dbg !76
  br i1 %28, label %66, label %29, !dbg !76

29:                                               ; preds = %27
  %30 = shl i64 %16, 1, !dbg !76
  %31 = getelementptr i8, ptr %1, i64 %30, !dbg !76
  %32 = shl i64 %16, 1, !dbg !76
  %33 = getelementptr i8, ptr %0, i64 %32, !dbg !76
  %34 = and i64 %11, 8, !dbg !76
  %35 = icmp eq i64 %34, 0, !dbg !76
  br i1 %35, label %55, label %36, !dbg !76

36:                                               ; preds = %13, %29
  %37 = phi i64 [ %16, %29 ], [ 0, %13 ]
  %38 = and i64 %11, -8, !dbg !76
  %39 = shl i64 %38, 1, !dbg !76
  %40 = getelementptr i8, ptr %0, i64 %39, !dbg !76
  %41 = shl i64 %38, 1, !dbg !76
  %42 = getelementptr i8, ptr %1, i64 %41, !dbg !76
  br label %43, !dbg !76

43:                                               ; preds = %43, %36
  %44 = phi i64 [ %37, %36 ], [ %51, %43 ]
  %45 = shl i64 %44, 1, !dbg !76
  %46 = getelementptr i8, ptr %0, i64 %45, !dbg !76
  %47 = shl i64 %44, 1, !dbg !76
  %48 = getelementptr i8, ptr %1, i64 %47, !dbg !76
  %49 = load <8 x i16>, ptr %48, align 2, !dbg !77, !tbaa !78
  %50 = mul <8 x i16> %49, <i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3, i16 3>, !dbg !80
  store <8 x i16> %50, ptr %46, align 2, !dbg !81, !tbaa !78
  %51 = add nuw i64 %44, 8
  %52 = icmp eq i64 %51, %38
  br i1 %52, label %53, label %43, !llvm.loop !86

53:                                               ; preds = %43
  %54 = icmp eq i64 %11, %38, !dbg !76
  br i1 %54, label %66, label %55, !dbg !76

55:                                               ; preds = %5, %29, %53
  %56 = phi ptr [ %0, %5 ], [ %33, %29 ], [ %40, %53 ]
  %57 = phi ptr [ %1, %5 ], [ %31, %29 ], [ %42, %53 ]
  br label %58, !dbg !76

58:                                               ; preds = %55, %58
  %59 = phi ptr [ %64, %58 ], [ %56, %55 ]
  %60 = phi ptr [ %61, %58 ], [ %57, %55 ]
  %61 = getelementptr inbounds i16, ptr %60, i64 1, !dbg !87
  %62 = load i16, ptr %60, align 2, !dbg !77, !tbaa !78
  %63 = mul i16 %62, 3, !dbg !80
  %64 = getelementptr inbounds i16, ptr %59, i64 1, !dbg !88
  store i16 %63, ptr %59, align 2, !dbg !81, !tbaa !78
  %65 = icmp eq ptr %61, %2, !dbg !75
  br i1 %65, label %66, label %58, !dbg !76, !llvm.loop !89

66:                                               ; preds = %58, %27, %53, %3
  ret void, !dbg !90
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.or.v64i32(<64 x i32>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "n16_early_exit.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "n16_find_first_i32", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 21, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 7, column: 9, scope: !8)
!14 = !{!15, !15, i64 0}
!15 = !{!"int", !16, i64 0}
!16 = !{!"omnipotent char", !17, i64 0}
!17 = !{!"Simple C++ TBAA"}
!18 = !DILocation(line: 7, column: 14, scope: !8)
!19 = !DILocation(line: 6, column: 26, scope: !8)
!20 = distinct !{!20, !12, !21, !22}
!21 = !DILocation(line: 7, column: 29, scope: !8)
!22 = !{!"llvm.loop.mustprogress"}
!23 = !DILocation(line: 9, column: 1, scope: !8)
!24 = distinct !DISubprogram(name: "n16_strlen_like", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DILocation(line: 13, column: 3, scope: !24)
!26 = !DILocation(line: 0, scope: !24)
!27 = !DILocation(line: 13, column: 10, scope: !24)
!28 = !{!16, !16, i64 0}
!29 = !DILocation(line: 13, column: 16, scope: !24)
!30 = distinct !{!30, !25, !31, !22}
!31 = !DILocation(line: 13, column: 18, scope: !24)
!32 = !DILocation(line: 14, column: 3, scope: !24)
!33 = distinct !DISubprogram(name: "n16_all_positive", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 18, column: 21, scope: !33)
!35 = !DILocation(line: 18, column: 3, scope: !33)
!36 = !DILocation(line: 19, column: 11, scope: !33)
!37 = !{!38, !38, i64 0}
!38 = !{!"double", !16, i64 0}
!39 = !DILocation(line: 19, column: 16, scope: !33)
!40 = !DILocation(line: 19, column: 9, scope: !33)
!41 = !DILocation(line: 18, column: 26, scope: !33)
!42 = distinct !{!42, !35, !43, !22}
!43 = !DILocation(line: 19, column: 31, scope: !33)
!44 = !DILocation(line: 21, column: 1, scope: !33)
!45 = distinct !DISubprogram(name: "n16_first_mismatch", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DILocation(line: 24, column: 21, scope: !45)
!47 = !DILocation(line: 24, column: 3, scope: !45)
!48 = !DILocation(line: 25, column: 9, scope: !45)
!49 = !DILocation(line: 25, column: 17, scope: !45)
!50 = !DILocation(line: 25, column: 14, scope: !45)
!51 = !DILocation(line: 24, column: 26, scope: !45)
!52 = distinct !{!52, !47, !53, !22}
!53 = !DILocation(line: 25, column: 30, scope: !45)
!54 = !DILocation(line: 24, scope: !45)
!55 = !DILocation(line: 27, column: 1, scope: !45)
!56 = distinct !DISubprogram(name: "n16_sum_until_neg", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 31, column: 21, scope: !56)
!58 = !DILocation(line: 31, column: 3, scope: !56)
!59 = !DILocation(line: 32, column: 9, scope: !56)
!60 = !{!61, !61, i64 0}
!61 = !{!"long", !16, i64 0}
!62 = !DILocation(line: 32, column: 14, scope: !56)
!63 = !DILocation(line: 33, column: 7, scope: !56)
!64 = !DILocation(line: 31, column: 26, scope: !56)
!65 = distinct !{!65, !58, !66, !22}
!66 = !DILocation(line: 34, column: 3, scope: !56)
!67 = !DILocation(line: 0, scope: !56)
!68 = !DILocation(line: 35, column: 3, scope: !56)
!69 = distinct !DISubprogram(name: "n16_any_set_fixed", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DILocation(line: 41, column: 37, scope: !69)
!71 = !DILocation(line: 41, column: 34, scope: !69)
!72 = !DILocation(line: 42, column: 12, scope: !69)
!73 = !DILocation(line: 42, column: 3, scope: !69)
!74 = distinct !DISubprogram(name: "n16_while_unknown", scope: !1, file: !1, line: 45, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = !DILocation(line: 48, column: 12, scope: !74)
!76 = !DILocation(line: 48, column: 3, scope: !74)
!77 = !DILocation(line: 48, column: 35, scope: !74)
!78 = !{!79, !79, i64 0}
!79 = !{!"short", !16, i64 0}
!80 = !DILocation(line: 48, column: 40, scope: !74)
!81 = !DILocation(line: 48, column: 25, scope: !74)
!82 = distinct !{!82, !76, !83, !22, !84, !85}
!83 = !DILocation(line: 48, column: 43, scope: !74)
!84 = !{!"llvm.loop.isvectorized", i32 1}
!85 = !{!"llvm.loop.unroll.runtime.disable"}
!86 = distinct !{!86, !76, !83, !22, !84, !85}
!87 = !DILocation(line: 48, column: 37, scope: !74)
!88 = !DILocation(line: 48, column: 22, scope: !74)
!89 = distinct !{!89, !76, !83, !22, !85, !84}
!90 = !DILocation(line: 49, column: 1, scope: !74)
