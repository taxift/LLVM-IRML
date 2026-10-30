; ModuleID = 'v02_reduce.cpp'
source_filename = "v02_reduce.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z7sum_i32PKim(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = icmp eq i64 %1, 0, !dbg !11
  br i1 %3, label %22, label %4, !dbg !12

4:                                                ; preds = %2
  %5 = icmp ult i64 %1, 8, !dbg !12
  br i1 %5, label %19, label %6, !dbg !12

6:                                                ; preds = %4
  %7 = and i64 %1, -8, !dbg !12
  br label %8, !dbg !12

8:                                                ; preds = %8, %6
  %9 = phi i64 [ 0, %6 ], [ %14, %8 ], !dbg !13
  %10 = phi <8 x i32> [ zeroinitializer, %6 ], [ %13, %8 ]
  %11 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !14
  %12 = load <8 x i32>, ptr %11, align 4, !dbg !14, !tbaa !15
  %13 = add <8 x i32> %12, %10, !dbg !19
  %14 = add nuw i64 %9, 8, !dbg !13
  %15 = icmp eq i64 %14, %7, !dbg !13
  br i1 %15, label %16, label %8, !dbg !13, !llvm.loop !20

16:                                               ; preds = %8
  %17 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %13), !dbg !12
  %18 = icmp eq i64 %7, %1, !dbg !12
  br i1 %18, label %22, label %19, !dbg !12

19:                                               ; preds = %4, %16
  %20 = phi i64 [ 0, %4 ], [ %7, %16 ]
  %21 = phi i32 [ 0, %4 ], [ %17, %16 ]
  br label %24, !dbg !12

22:                                               ; preds = %24, %16, %2
  %23 = phi i32 [ 0, %2 ], [ %17, %16 ], [ %29, %24 ], !dbg !25
  ret i32 %23, !dbg !26

24:                                               ; preds = %19, %24
  %25 = phi i64 [ %30, %24 ], [ %20, %19 ]
  %26 = phi i32 [ %29, %24 ], [ %21, %19 ]
  %27 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !14
  %28 = load i32, ptr %27, align 4, !dbg !14, !tbaa !15
  %29 = add nsw i32 %28, %26, !dbg !19
  %30 = add nuw i64 %25, 1, !dbg !13
  %31 = icmp eq i64 %30, %1, !dbg !11
  br i1 %31, label %22, label %24, !dbg !12, !llvm.loop !27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z8sum_widePKsi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !28 {
  %3 = icmp sgt i32 %1, 0, !dbg !29
  br i1 %3, label %4, label %24, !dbg !30

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !29
  %6 = icmp ult i32 %1, 4, !dbg !30
  br i1 %6, label %21, label %7, !dbg !30

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !30
  br label %9, !dbg !30

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %16, %9 ], !dbg !31
  %11 = phi <4 x i64> [ zeroinitializer, %7 ], [ %15, %9 ]
  %12 = getelementptr inbounds i16, ptr %0, i64 %10, !dbg !32
  %13 = load <4 x i16>, ptr %12, align 2, !dbg !32, !tbaa !33
  %14 = sext <4 x i16> %13 to <4 x i64>, !dbg !32
  %15 = add <4 x i64> %11, %14, !dbg !35
  %16 = add nuw i64 %10, 4, !dbg !31
  %17 = icmp eq i64 %16, %8, !dbg !31
  br i1 %17, label %18, label %9, !dbg !31, !llvm.loop !36

18:                                               ; preds = %9
  %19 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %15), !dbg !30
  %20 = icmp eq i64 %8, %5, !dbg !30
  br i1 %20, label %24, label %21, !dbg !30

21:                                               ; preds = %4, %18
  %22 = phi i64 [ 0, %4 ], [ %8, %18 ]
  %23 = phi i64 [ 0, %4 ], [ %19, %18 ]
  br label %26, !dbg !30

24:                                               ; preds = %26, %18, %2
  %25 = phi i64 [ 0, %2 ], [ %19, %18 ], [ %32, %26 ], !dbg !38
  ret i64 %25, !dbg !39

26:                                               ; preds = %21, %26
  %27 = phi i64 [ %33, %26 ], [ %22, %21 ]
  %28 = phi i64 [ %32, %26 ], [ %23, %21 ]
  %29 = getelementptr inbounds i16, ptr %0, i64 %27, !dbg !32
  %30 = load i16, ptr %29, align 2, !dbg !32, !tbaa !33
  %31 = sext i16 %30 to i64, !dbg !32
  %32 = add nsw i64 %28, %31, !dbg !35
  %33 = add nuw nsw i64 %27, 1, !dbg !31
  %34 = icmp eq i64 %33, %5, !dbg !29
  br i1 %34, label %24, label %26, !dbg !30, !llvm.loop !40
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z7max_u32PKji(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !41 {
  %3 = icmp sgt i32 %1, 0, !dbg !42
  br i1 %3, label %4, label %23, !dbg !43

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !42
  %6 = icmp ult i32 %1, 8, !dbg !43
  br i1 %6, label %20, label %7, !dbg !43

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640, !dbg !43
  br label %9, !dbg !43

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !44
  %11 = phi <8 x i32> [ zeroinitializer, %7 ], [ %14, %9 ]
  %12 = getelementptr inbounds i32, ptr %0, i64 %10, !dbg !45
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !45, !tbaa !15
  %14 = tail call <8 x i32> @llvm.umax.v8i32(<8 x i32> %13, <8 x i32> %11), !dbg !45
  %15 = add nuw i64 %10, 8, !dbg !44
  %16 = icmp eq i64 %15, %8, !dbg !44
  br i1 %16, label %17, label %9, !dbg !44, !llvm.loop !46

17:                                               ; preds = %9
  %18 = tail call i32 @llvm.vector.reduce.umax.v8i32(<8 x i32> %14), !dbg !43
  %19 = icmp eq i64 %8, %5, !dbg !43
  br i1 %19, label %23, label %20, !dbg !43

20:                                               ; preds = %4, %17
  %21 = phi i64 [ 0, %4 ], [ %8, %17 ]
  %22 = phi i32 [ 0, %4 ], [ %18, %17 ]
  br label %25, !dbg !43

23:                                               ; preds = %25, %17, %2
  %24 = phi i32 [ 0, %2 ], [ %18, %17 ], [ %30, %25 ], !dbg !48
  ret i32 %24, !dbg !49

25:                                               ; preds = %20, %25
  %26 = phi i64 [ %31, %25 ], [ %21, %20 ]
  %27 = phi i32 [ %30, %25 ], [ %22, %20 ]
  %28 = getelementptr inbounds i32, ptr %0, i64 %26, !dbg !45
  %29 = load i32, ptr %28, align 4, !dbg !45, !tbaa !15
  %30 = tail call i32 @llvm.umax.i32(i32 %29, i32 %27), !dbg !45
  %31 = add nuw nsw i64 %26, 1, !dbg !44
  %32 = icmp eq i64 %31, %5, !dbg !42
  br i1 %32, label %23, label %25, !dbg !43, !llvm.loop !50
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z5sum_fPKfi(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !51 {
  %3 = icmp sgt i32 %1, 0, !dbg !52
  br i1 %3, label %4, label %25, !dbg !53

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !52
  %6 = and i64 %5, 7, !dbg !53
  %7 = icmp ult i32 %1, 8, !dbg !53
  br i1 %7, label %10, label %8, !dbg !53

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483640, !dbg !53
  br label %27, !dbg !53

10:                                               ; preds = %27, %4
  %11 = phi float [ undef, %4 ], [ %61, %27 ]
  %12 = phi i64 [ 0, %4 ], [ %62, %27 ]
  %13 = phi float [ 0.000000e+00, %4 ], [ %61, %27 ]
  %14 = icmp eq i64 %6, 0, !dbg !53
  br i1 %14, label %25, label %15, !dbg !53

15:                                               ; preds = %10, %15
  %16 = phi i64 [ %22, %15 ], [ %12, %10 ]
  %17 = phi float [ %21, %15 ], [ %13, %10 ]
  %18 = phi i64 [ %23, %15 ], [ 0, %10 ]
  %19 = getelementptr inbounds float, ptr %0, i64 %16, !dbg !54
  %20 = load float, ptr %19, align 4, !dbg !54, !tbaa !55
  %21 = fadd float %17, %20, !dbg !57
  %22 = add nuw nsw i64 %16, 1, !dbg !58
  %23 = add i64 %18, 1, !dbg !53
  %24 = icmp eq i64 %23, %6, !dbg !53
  br i1 %24, label %25, label %15, !dbg !53, !llvm.loop !59

25:                                               ; preds = %10, %15, %2
  %26 = phi float [ 0.000000e+00, %2 ], [ %11, %10 ], [ %21, %15 ], !dbg !61
  ret float %26, !dbg !62

27:                                               ; preds = %27, %8
  %28 = phi i64 [ 0, %8 ], [ %62, %27 ]
  %29 = phi float [ 0.000000e+00, %8 ], [ %61, %27 ]
  %30 = phi i64 [ 0, %8 ], [ %63, %27 ]
  %31 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !54
  %32 = load float, ptr %31, align 4, !dbg !54, !tbaa !55
  %33 = fadd float %29, %32, !dbg !57
  %34 = or disjoint i64 %28, 1, !dbg !58
  %35 = getelementptr inbounds float, ptr %0, i64 %34, !dbg !54
  %36 = load float, ptr %35, align 4, !dbg !54, !tbaa !55
  %37 = fadd float %33, %36, !dbg !57
  %38 = or disjoint i64 %28, 2, !dbg !58
  %39 = getelementptr inbounds float, ptr %0, i64 %38, !dbg !54
  %40 = load float, ptr %39, align 4, !dbg !54, !tbaa !55
  %41 = fadd float %37, %40, !dbg !57
  %42 = or disjoint i64 %28, 3, !dbg !58
  %43 = getelementptr inbounds float, ptr %0, i64 %42, !dbg !54
  %44 = load float, ptr %43, align 4, !dbg !54, !tbaa !55
  %45 = fadd float %41, %44, !dbg !57
  %46 = or disjoint i64 %28, 4, !dbg !58
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !54
  %48 = load float, ptr %47, align 4, !dbg !54, !tbaa !55
  %49 = fadd float %45, %48, !dbg !57
  %50 = or disjoint i64 %28, 5, !dbg !58
  %51 = getelementptr inbounds float, ptr %0, i64 %50, !dbg !54
  %52 = load float, ptr %51, align 4, !dbg !54, !tbaa !55
  %53 = fadd float %49, %52, !dbg !57
  %54 = or disjoint i64 %28, 6, !dbg !58
  %55 = getelementptr inbounds float, ptr %0, i64 %54, !dbg !54
  %56 = load float, ptr %55, align 4, !dbg !54, !tbaa !55
  %57 = fadd float %53, %56, !dbg !57
  %58 = or disjoint i64 %28, 7, !dbg !58
  %59 = getelementptr inbounds float, ptr %0, i64 %58, !dbg !54
  %60 = load float, ptr %59, align 4, !dbg !54, !tbaa !55
  %61 = fadd float %57, %60, !dbg !57
  %62 = add nuw nsw i64 %28, 8, !dbg !58
  %63 = add i64 %30, 8, !dbg !53
  %64 = icmp eq i64 %63, %9, !dbg !53
  br i1 %64, label %10, label %27, !dbg !53, !llvm.loop !63
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z12count_if_posPKii(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !65 {
  %3 = icmp sgt i32 %1, 0, !dbg !66
  br i1 %3, label %4, label %25, !dbg !67

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !66
  %6 = icmp ult i32 %1, 8, !dbg !67
  br i1 %6, label %22, label %7, !dbg !67

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640, !dbg !67
  br label %9, !dbg !67

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %17, %9 ], !dbg !68
  %11 = phi <8 x i32> [ zeroinitializer, %7 ], [ %16, %9 ]
  %12 = getelementptr inbounds i32, ptr %0, i64 %10, !dbg !69
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !69, !tbaa !15
  %14 = icmp sgt <8 x i32> %13, zeroinitializer, !dbg !70
  %15 = zext <8 x i1> %14 to <8 x i32>, !dbg !69
  %16 = add <8 x i32> %11, %15, !dbg !71
  %17 = add nuw i64 %10, 8, !dbg !68
  %18 = icmp eq i64 %17, %8, !dbg !68
  br i1 %18, label %19, label %9, !dbg !68, !llvm.loop !72

19:                                               ; preds = %9
  %20 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %16), !dbg !67
  %21 = icmp eq i64 %8, %5, !dbg !67
  br i1 %21, label %25, label %22, !dbg !67

22:                                               ; preds = %4, %19
  %23 = phi i64 [ 0, %4 ], [ %8, %19 ]
  %24 = phi i32 [ 0, %4 ], [ %20, %19 ]
  br label %27, !dbg !67

25:                                               ; preds = %27, %19, %2
  %26 = phi i32 [ 0, %2 ], [ %20, %19 ], [ %34, %27 ], !dbg !74
  ret i32 %26, !dbg !75

27:                                               ; preds = %22, %27
  %28 = phi i64 [ %35, %27 ], [ %23, %22 ]
  %29 = phi i32 [ %34, %27 ], [ %24, %22 ]
  %30 = getelementptr inbounds i32, ptr %0, i64 %28, !dbg !69
  %31 = load i32, ptr %30, align 4, !dbg !69, !tbaa !15
  %32 = icmp sgt i32 %31, 0, !dbg !70
  %33 = zext i1 %32 to i32, !dbg !69
  %34 = add nuw nsw i32 %29, %33, !dbg !71
  %35 = add nuw nsw i64 %28, 1, !dbg !68
  %36 = icmp eq i64 %35, %5, !dbg !66
  br i1 %36, label %25, label %27, !dbg !67, !llvm.loop !76
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.umax.v8i32(<8 x i32>, <8 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.umax.v8i32(<8 x i32>) #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v02_reduce.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "sum_i32", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 81, scope: !8)
!12 = !DILocation(line: 3, column: 55, scope: !8)
!13 = !DILocation(line: 3, column: 86, scope: !8)
!14 = !DILocation(line: 3, column: 96, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 3, column: 93, scope: !8)
!20 = distinct !{!20, !12, !21, !22, !23, !24}
!21 = !DILocation(line: 3, column: 99, scope: !8)
!22 = !{!"llvm.loop.mustprogress"}
!23 = !{!"llvm.loop.isvectorized", i32 1}
!24 = !{!"llvm.loop.unroll.runtime.disable"}
!25 = !DILocation(line: 3, scope: !8)
!26 = !DILocation(line: 3, column: 102, scope: !8)
!27 = distinct !{!27, !12, !21, !22, !24, !23}
!28 = distinct !DISubprogram(name: "sum_wide", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 4, column: 93, scope: !28)
!30 = !DILocation(line: 4, column: 75, scope: !28)
!31 = !DILocation(line: 4, column: 98, scope: !28)
!32 = !DILocation(line: 4, column: 108, scope: !28)
!33 = !{!34, !34, i64 0}
!34 = !{!"short", !17, i64 0}
!35 = !DILocation(line: 4, column: 105, scope: !28)
!36 = distinct !{!36, !30, !37, !22, !23, !24}
!37 = !DILocation(line: 4, column: 111, scope: !28)
!38 = !DILocation(line: 4, scope: !28)
!39 = !DILocation(line: 4, column: 114, scope: !28)
!40 = distinct !{!40, !30, !37, !22, !24, !23}
!41 = distinct !DISubprogram(name: "max_u32", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 5, column: 80, scope: !41)
!43 = !DILocation(line: 5, column: 62, scope: !41)
!44 = !DILocation(line: 5, column: 85, scope: !41)
!45 = !DILocation(line: 5, column: 94, scope: !41)
!46 = distinct !{!46, !43, !47, !22, !23, !24}
!47 = !DILocation(line: 5, column: 112, scope: !41)
!48 = !DILocation(line: 5, scope: !41)
!49 = !DILocation(line: 5, column: 115, scope: !41)
!50 = distinct !{!50, !43, !47, !22, !24, !23}
!51 = distinct !DISubprogram(name: "sum_f", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DILocation(line: 6, column: 69, scope: !51)
!53 = !DILocation(line: 6, column: 51, scope: !51)
!54 = !DILocation(line: 6, column: 84, scope: !51)
!55 = !{!56, !56, i64 0}
!56 = !{!"float", !17, i64 0}
!57 = !DILocation(line: 6, column: 81, scope: !51)
!58 = !DILocation(line: 6, column: 74, scope: !51)
!59 = distinct !{!59, !60}
!60 = !{!"llvm.loop.unroll.disable"}
!61 = !DILocation(line: 6, scope: !51)
!62 = !DILocation(line: 6, column: 90, scope: !51)
!63 = distinct !{!63, !53, !64, !22}
!64 = !DILocation(line: 6, column: 87, scope: !51)
!65 = distinct !DISubprogram(name: "count_if_pos", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = !DILocation(line: 7, column: 70, scope: !65)
!67 = !DILocation(line: 7, column: 52, scope: !65)
!68 = !DILocation(line: 7, column: 75, scope: !65)
!69 = !DILocation(line: 7, column: 85, scope: !65)
!70 = !DILocation(line: 7, column: 90, scope: !65)
!71 = !DILocation(line: 7, column: 82, scope: !65)
!72 = distinct !{!72, !67, !73, !22, !23, !24}
!73 = !DILocation(line: 7, column: 92, scope: !65)
!74 = !DILocation(line: 7, scope: !65)
!75 = !DILocation(line: 7, column: 95, scope: !65)
!76 = distinct !{!76, !67, !73, !22, !24, !23}
