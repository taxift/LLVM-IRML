; ModuleID = 'v05_interleave.cpp'
source_filename = "v05_interleave.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.P = type { float, float, float }

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z5norm2PfPK1Pi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %27, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = icmp ult i32 %2, 8, !dbg !12
  br i1 %7, label %25, label %8, !dbg !12

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !12
  br label %10, !dbg !12

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ], !dbg !13
  %12 = getelementptr inbounds %struct.P, ptr %1, i64 %11, !dbg !14
  %13 = load <24 x float>, ptr %12, align 4, !dbg !15, !tbaa !16
  %14 = shufflevector <24 x float> %13, <24 x float> poison, <8 x i32> <i32 0, i32 3, i32 6, i32 9, i32 12, i32 15, i32 18, i32 21>, !dbg !15
  %15 = shufflevector <24 x float> %13, <24 x float> poison, <8 x i32> <i32 2, i32 5, i32 8, i32 11, i32 14, i32 17, i32 20, i32 23>, !dbg !15
  %16 = fmul <24 x float> %13, %13, !dbg !20
  %17 = shufflevector <24 x float> %16, <24 x float> poison, <8 x i32> <i32 1, i32 4, i32 7, i32 10, i32 13, i32 16, i32 19, i32 22>, !dbg !20
  %18 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %14, <8 x float> %14, <8 x float> %17), !dbg !21
  %19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %15, <8 x float> %15, <8 x float> %18), !dbg !22
  %20 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !23
  store <8 x float> %19, ptr %20, align 4, !dbg !24, !tbaa !16
  %21 = add nuw i64 %11, 8, !dbg !13
  %22 = icmp eq i64 %21, %9, !dbg !13
  br i1 %22, label %23, label %10, !dbg !13, !llvm.loop !25

23:                                               ; preds = %10
  %24 = icmp eq i64 %9, %6, !dbg !12
  br i1 %24, label %27, label %25, !dbg !12

25:                                               ; preds = %5, %23
  %26 = phi i64 [ 0, %5 ], [ %9, %23 ]
  br label %28, !dbg !12

27:                                               ; preds = %28, %23, %3
  ret void, !dbg !30

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %40, %28 ], [ %26, %25 ]
  %30 = getelementptr inbounds %struct.P, ptr %1, i64 %29, !dbg !14
  %31 = load float, ptr %30, align 4, !dbg !15, !tbaa !31
  %32 = getelementptr inbounds %struct.P, ptr %1, i64 %29, i32 1, !dbg !33
  %33 = load float, ptr %32, align 4, !dbg !33, !tbaa !34
  %34 = fmul float %33, %33, !dbg !20
  %35 = tail call float @llvm.fmuladd.f32(float %31, float %31, float %34), !dbg !21
  %36 = getelementptr inbounds %struct.P, ptr %1, i64 %29, i32 2, !dbg !35
  %37 = load float, ptr %36, align 4, !dbg !35, !tbaa !36
  %38 = tail call float @llvm.fmuladd.f32(float %37, float %37, float %35), !dbg !22
  %39 = getelementptr inbounds float, ptr %0, i64 %29, !dbg !23
  store float %38, ptr %39, align 4, !dbg !24, !tbaa !16
  %40 = add nuw nsw i64 %29, 1, !dbg !13
  %41 = icmp eq i64 %40, %6, !dbg !11
  br i1 %41, label %27, label %28, !dbg !12, !llvm.loop !37
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z12deinterleavePiS_PKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef writeonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !38 {
  %5 = icmp sgt i32 %3, 0, !dbg !39
  br i1 %5, label %6, label %26, !dbg !40

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !39
  %8 = icmp ult i32 %3, 8, !dbg !40
  br i1 %8, label %24, label %9, !dbg !40

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !40
  br label %11, !dbg !40

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %20, %11 ], !dbg !41
  %13 = shl nuw nsw i64 %12, 1, !dbg !42
  %14 = getelementptr inbounds i32, ptr %2, i64 %13, !dbg !43
  %15 = load <16 x i32>, ptr %14, align 4, !dbg !43, !tbaa !44
  %16 = shufflevector <16 x i32> %15, <16 x i32> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>, !dbg !43
  %17 = shufflevector <16 x i32> %15, <16 x i32> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>, !dbg !43
  %18 = getelementptr inbounds i32, ptr %0, i64 %12, !dbg !46
  store <8 x i32> %16, ptr %18, align 4, !dbg !47, !tbaa !44
  %19 = getelementptr inbounds i32, ptr %1, i64 %12, !dbg !48
  store <8 x i32> %17, ptr %19, align 4, !dbg !49, !tbaa !44
  %20 = add nuw i64 %12, 8, !dbg !41
  %21 = icmp eq i64 %20, %10, !dbg !41
  br i1 %21, label %22, label %11, !dbg !41, !llvm.loop !50

22:                                               ; preds = %11
  %23 = icmp eq i64 %10, %7, !dbg !40
  br i1 %23, label %26, label %24, !dbg !40

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !40

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !52

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %37, %27 ], [ %25, %24 ]
  %29 = shl nuw nsw i64 %28, 1, !dbg !42
  %30 = getelementptr inbounds i32, ptr %2, i64 %29, !dbg !43
  %31 = load i32, ptr %30, align 4, !dbg !43, !tbaa !44
  %32 = getelementptr inbounds i32, ptr %0, i64 %28, !dbg !46
  store i32 %31, ptr %32, align 4, !dbg !47, !tbaa !44
  %33 = or disjoint i64 %29, 1, !dbg !53
  %34 = getelementptr inbounds i32, ptr %2, i64 %33, !dbg !54
  %35 = load i32, ptr %34, align 4, !dbg !54, !tbaa !44
  %36 = getelementptr inbounds i32, ptr %1, i64 %28, !dbg !48
  store i32 %35, ptr %36, align 4, !dbg !49, !tbaa !44
  %37 = add nuw nsw i64 %28, 1, !dbg !41
  %38 = icmp eq i64 %37, %7, !dbg !39
  br i1 %38, label %26, label %27, !dbg !40, !llvm.loop !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z7stride4PdPKdi(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !56 {
  %4 = icmp sgt i32 %2, 0, !dbg !57
  br i1 %4, label %5, label %28, !dbg !58

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !57
  %7 = icmp ult i32 %2, 4, !dbg !58
  br i1 %7, label %26, label %8, !dbg !58

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483644, !dbg !58
  br label %10, !dbg !58

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ], !dbg !59
  %12 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %8 ], [ %22, %10 ]
  %13 = shl nsw <4 x i64> %12, <i64 2, i64 2, i64 2, i64 2>, !dbg !60
  %14 = getelementptr inbounds double, ptr %1, <4 x i64> %13, !dbg !60
  %15 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %14, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>, <4 x double> poison), !dbg !61, !tbaa !62
  %16 = or disjoint <4 x i64> %13, <i64 3, i64 3, i64 3, i64 3>, !dbg !64
  %17 = getelementptr inbounds double, ptr %1, <4 x i64> %16, !dbg !64
  %18 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %17, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>, <4 x double> poison), !dbg !65, !tbaa !62
  %19 = fadd <4 x double> %15, %18, !dbg !66
  %20 = getelementptr inbounds double, ptr %0, i64 %11, !dbg !67
  store <4 x double> %19, ptr %20, align 8, !dbg !68, !tbaa !62
  %21 = add nuw i64 %11, 4, !dbg !59
  %22 = add <4 x i64> %12, <i64 4, i64 4, i64 4, i64 4>
  %23 = icmp eq i64 %21, %9, !dbg !59
  br i1 %23, label %24, label %10, !dbg !59, !llvm.loop !69

24:                                               ; preds = %10
  %25 = icmp eq i64 %9, %6, !dbg !58
  br i1 %25, label %28, label %26, !dbg !58

26:                                               ; preds = %5, %24
  %27 = phi i64 [ 0, %5 ], [ %9, %24 ]
  br label %29, !dbg !58

28:                                               ; preds = %29, %24, %3
  ret void, !dbg !71

29:                                               ; preds = %26, %29
  %30 = phi i64 [ %39, %29 ], [ %27, %26 ]
  %31 = shl nsw i64 %30, 2, !dbg !60
  %32 = getelementptr inbounds double, ptr %1, i64 %31, !dbg !61
  %33 = load double, ptr %32, align 8, !dbg !61, !tbaa !62
  %34 = or disjoint i64 %31, 3, !dbg !64
  %35 = getelementptr inbounds double, ptr %1, i64 %34, !dbg !65
  %36 = load double, ptr %35, align 8, !dbg !65, !tbaa !62
  %37 = fadd double %33, %36, !dbg !66
  %38 = getelementptr inbounds double, ptr %0, i64 %30, !dbg !67
  store double %37, ptr %38, align 8, !dbg !68, !tbaa !62
  %39 = add nuw nsw i64 %30, 1, !dbg !59
  %40 = icmp eq i64 %39, %6, !dbg !57
  br i1 %40, label %28, label %29, !dbg !58, !llvm.loop !72
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr>, i32 immarg, <4 x i1>, <4 x double>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(read) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v05_interleave.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "norm2", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 21, scope: !8)
!12 = !DILocation(line: 3, column: 3, scope: !8)
!13 = !DILocation(line: 3, column: 26, scope: !8)
!14 = !DILocation(line: 3, column: 38, scope: !8)
!15 = !DILocation(line: 3, column: 43, scope: !8)
!16 = !{!17, !17, i64 0}
!17 = !{!"float", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !DILocation(line: 3, column: 63, scope: !8)
!21 = !DILocation(line: 3, column: 54, scope: !8)
!22 = !DILocation(line: 3, column: 72, scope: !8)
!23 = !DILocation(line: 3, column: 31, scope: !8)
!24 = !DILocation(line: 3, column: 36, scope: !8)
!25 = distinct !{!25, !12, !26, !27, !28, !29}
!26 = !DILocation(line: 3, column: 88, scope: !8)
!27 = !{!"llvm.loop.mustprogress"}
!28 = !{!"llvm.loop.isvectorized", i32 1}
!29 = !{!"llvm.loop.unroll.runtime.disable"}
!30 = !DILocation(line: 4, column: 1, scope: !8)
!31 = !{!32, !17, i64 0}
!32 = !{!"_ZTS1P", !17, i64 0, !17, i64 4, !17, i64 8}
!33 = !DILocation(line: 3, column: 61, scope: !8)
!34 = !{!32, !17, i64 4}
!35 = !DILocation(line: 3, column: 79, scope: !8)
!36 = !{!32, !17, i64 8}
!37 = distinct !{!37, !12, !26, !27, !29, !28}
!38 = distinct !DISubprogram(name: "deinterleave", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = !DILocation(line: 6, column: 21, scope: !38)
!40 = !DILocation(line: 6, column: 3, scope: !38)
!41 = !DILocation(line: 6, column: 26, scope: !38)
!42 = !DILocation(line: 6, column: 45, scope: !38)
!43 = !DILocation(line: 6, column: 41, scope: !38)
!44 = !{!45, !45, i64 0}
!45 = !{!"int", !18, i64 0}
!46 = !DILocation(line: 6, column: 33, scope: !38)
!47 = !DILocation(line: 6, column: 39, scope: !38)
!48 = !DILocation(line: 6, column: 51, scope: !38)
!49 = !DILocation(line: 6, column: 57, scope: !38)
!50 = distinct !{!50, !40, !51, !27, !28, !29}
!51 = !DILocation(line: 6, column: 73, scope: !38)
!52 = !DILocation(line: 7, column: 1, scope: !38)
!53 = !DILocation(line: 6, column: 67, scope: !38)
!54 = !DILocation(line: 6, column: 59, scope: !38)
!55 = distinct !{!55, !40, !51, !27, !29, !28}
!56 = distinct !DISubprogram(name: "stride4", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 9, column: 21, scope: !56)
!58 = !DILocation(line: 9, column: 3, scope: !56)
!59 = !DILocation(line: 9, column: 26, scope: !56)
!60 = !DILocation(line: 9, column: 42, scope: !56)
!61 = !DILocation(line: 9, column: 38, scope: !56)
!62 = !{!63, !63, i64 0}
!63 = !{!"double", !18, i64 0}
!64 = !DILocation(line: 9, column: 57, scope: !56)
!65 = !DILocation(line: 9, column: 49, scope: !56)
!66 = !DILocation(line: 9, column: 47, scope: !56)
!67 = !DILocation(line: 9, column: 31, scope: !56)
!68 = !DILocation(line: 9, column: 36, scope: !56)
!69 = distinct !{!69, !58, !70, !27, !28, !29}
!70 = !DILocation(line: 9, column: 60, scope: !56)
!71 = !DILocation(line: 10, column: 1, scope: !56)
!72 = distinct !{!72, !58, !70, !27, !29, !28}
