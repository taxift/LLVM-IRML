; ModuleID = 'v04_cond.cpp'
source_filename = "v04_cond.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10cond_storePiPKii(ptr noalias nocapture noundef writeonly %0, ptr noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = icmp sgt i32 %2, 0, !dbg !11
  br i1 %4, label %5, label %23, !dbg !12

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64, !dbg !11
  %7 = icmp ult i32 %2, 8, !dbg !12
  br i1 %7, label %21, label %8, !dbg !12

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !12
  br label %10, !dbg !12

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %17, %10 ], !dbg !13
  %12 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !14
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !14, !tbaa !15
  %14 = icmp sgt <8 x i32> %13, zeroinitializer, !dbg !19
  %15 = shl nuw nsw <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !20
  %16 = getelementptr i32, ptr %0, i64 %11, !dbg !21
  tail call void @llvm.masked.store.v8i32.p0(<8 x i32> %15, ptr %16, i32 4, <8 x i1> %14), !dbg !22, !tbaa !15
  %17 = add nuw i64 %11, 8, !dbg !13
  %18 = icmp eq i64 %17, %9, !dbg !13
  br i1 %18, label %19, label %10, !dbg !13, !llvm.loop !23

19:                                               ; preds = %10
  %20 = icmp eq i64 %9, %6, !dbg !12
  br i1 %20, label %23, label %21, !dbg !12

21:                                               ; preds = %5, %19
  %22 = phi i64 [ 0, %5 ], [ %9, %19 ]
  br label %24, !dbg !12

23:                                               ; preds = %32, %19, %3
  ret void, !dbg !28

24:                                               ; preds = %21, %32
  %25 = phi i64 [ %33, %32 ], [ %22, %21 ]
  %26 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !14
  %27 = load i32, ptr %26, align 4, !dbg !14, !tbaa !15
  %28 = icmp sgt i32 %27, 0, !dbg !19
  br i1 %28, label %29, label %32, !dbg !14

29:                                               ; preds = %24
  %30 = shl nuw nsw i32 %27, 1, !dbg !20
  %31 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !21
  store i32 %30, ptr %31, align 4, !dbg !22, !tbaa !15
  br label %32, !dbg !21

32:                                               ; preds = %24, %29
  %33 = add nuw nsw i64 %25, 1, !dbg !13
  %34 = icmp eq i64 %33, %6, !dbg !11
  br i1 %34, label %23, label %24, !dbg !12, !llvm.loop !29
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10select_minPfPKfS1_i(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !30 {
  %5 = icmp sgt i32 %3, 0, !dbg !31
  br i1 %5, label %6, label %26, !dbg !32

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !31
  %8 = icmp ult i32 %3, 8, !dbg !32
  br i1 %8, label %24, label %9, !dbg !32

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !32
  br label %11, !dbg !32

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %20, %11 ], !dbg !33
  %13 = getelementptr inbounds float, ptr %1, i64 %12, !dbg !34
  %14 = load <8 x float>, ptr %13, align 4, !dbg !34, !tbaa !35
  %15 = getelementptr inbounds float, ptr %2, i64 %12, !dbg !37
  %16 = load <8 x float>, ptr %15, align 4, !dbg !37, !tbaa !35
  %17 = fcmp olt <8 x float> %14, %16, !dbg !38
  %18 = select <8 x i1> %17, <8 x float> %14, <8 x float> %16, !dbg !34
  %19 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !39
  store <8 x float> %18, ptr %19, align 4, !dbg !40, !tbaa !35
  %20 = add nuw i64 %12, 8, !dbg !33
  %21 = icmp eq i64 %20, %10, !dbg !33
  br i1 %21, label %22, label %11, !dbg !33, !llvm.loop !41

22:                                               ; preds = %11
  %23 = icmp eq i64 %10, %7, !dbg !32
  br i1 %23, label %26, label %24, !dbg !32

24:                                               ; preds = %6, %22
  %25 = phi i64 [ 0, %6 ], [ %10, %22 ]
  br label %27, !dbg !32

26:                                               ; preds = %27, %22, %4
  ret void, !dbg !43

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %36, %27 ], [ %25, %24 ]
  %29 = getelementptr inbounds float, ptr %1, i64 %28, !dbg !34
  %30 = load float, ptr %29, align 4, !dbg !34, !tbaa !35
  %31 = getelementptr inbounds float, ptr %2, i64 %28, !dbg !37
  %32 = load float, ptr %31, align 4, !dbg !37, !tbaa !35
  %33 = fcmp olt float %30, %32, !dbg !38
  %34 = select i1 %33, float %30, float %32, !dbg !34
  %35 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !39
  store float %34, ptr %35, align 4, !dbg !40, !tbaa !35
  %36 = add nuw nsw i64 %28, 1, !dbg !33
  %37 = icmp eq i64 %36, %7, !dbg !31
  br i1 %37, label %26, label %27, !dbg !32, !llvm.loop !44
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z6gatherPfPKfPKii(ptr noalias nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !45 {
  %5 = icmp sgt i32 %3, 0, !dbg !46
  br i1 %5, label %6, label %25, !dbg !47

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !46
  %8 = icmp ult i32 %3, 8, !dbg !47
  br i1 %8, label %23, label %9, !dbg !47

9:                                                ; preds = %6
  %10 = and i64 %7, 2147483640, !dbg !47
  br label %11, !dbg !47

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %19, %11 ], !dbg !48
  %13 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !49
  %14 = load <8 x i32>, ptr %13, align 4, !dbg !49, !tbaa !15
  %15 = sext <8 x i32> %14 to <8 x i64>, !dbg !50
  %16 = getelementptr inbounds float, ptr %1, <8 x i64> %15, !dbg !50
  %17 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %16, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !50, !tbaa !35
  %18 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !51
  store <8 x float> %17, ptr %18, align 4, !dbg !52, !tbaa !35
  %19 = add nuw i64 %12, 8, !dbg !48
  %20 = icmp eq i64 %19, %10, !dbg !48
  br i1 %20, label %21, label %11, !dbg !48, !llvm.loop !53

21:                                               ; preds = %11
  %22 = icmp eq i64 %10, %7, !dbg !47
  br i1 %22, label %25, label %23, !dbg !47

23:                                               ; preds = %6, %21
  %24 = phi i64 [ 0, %6 ], [ %10, %21 ]
  br label %26, !dbg !47

25:                                               ; preds = %26, %21, %4
  ret void, !dbg !55

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %34, %26 ], [ %24, %23 ]
  %28 = getelementptr inbounds i32, ptr %2, i64 %27, !dbg !49
  %29 = load i32, ptr %28, align 4, !dbg !49, !tbaa !15
  %30 = sext i32 %29 to i64, !dbg !50
  %31 = getelementptr inbounds float, ptr %1, i64 %30, !dbg !50
  %32 = load float, ptr %31, align 4, !dbg !50, !tbaa !35
  %33 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !51
  store float %32, ptr %33, align 4, !dbg !52, !tbaa !35
  %34 = add nuw nsw i64 %27, 1, !dbg !48
  %35 = icmp eq i64 %34, %7, !dbg !46
  br i1 %35, label %25, label %26, !dbg !47, !llvm.loop !56
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z7scatterPfPKfPKii(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 !dbg !57 {
  %5 = icmp sgt i32 %3, 0, !dbg !58
  br i1 %5, label %6, label %27, !dbg !59

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !58
  %8 = and i64 %7, 7, !dbg !59
  %9 = icmp ult i32 %3, 8, !dbg !59
  br i1 %9, label %12, label %10, !dbg !59

10:                                               ; preds = %6
  %11 = and i64 %7, 2147483640, !dbg !59
  br label %28, !dbg !59

12:                                               ; preds = %28, %6
  %13 = phi i64 [ 0, %6 ], [ %86, %28 ]
  %14 = icmp eq i64 %8, 0, !dbg !59
  br i1 %14, label %27, label %15, !dbg !59

15:                                               ; preds = %12, %15
  %16 = phi i64 [ %24, %15 ], [ %13, %12 ]
  %17 = phi i64 [ %25, %15 ], [ 0, %12 ]
  %18 = getelementptr inbounds float, ptr %1, i64 %16, !dbg !60
  %19 = load float, ptr %18, align 4, !dbg !60, !tbaa !35
  %20 = getelementptr inbounds i32, ptr %2, i64 %16, !dbg !61
  %21 = load i32, ptr %20, align 4, !dbg !61, !tbaa !15
  %22 = sext i32 %21 to i64, !dbg !62
  %23 = getelementptr inbounds float, ptr %0, i64 %22, !dbg !62
  store float %19, ptr %23, align 4, !dbg !63, !tbaa !35
  %24 = add nuw nsw i64 %16, 1, !dbg !64
  %25 = add i64 %17, 1, !dbg !59
  %26 = icmp eq i64 %25, %8, !dbg !59
  br i1 %26, label %27, label %15, !dbg !59, !llvm.loop !65

27:                                               ; preds = %12, %15, %4
  ret void, !dbg !67

28:                                               ; preds = %28, %10
  %29 = phi i64 [ 0, %10 ], [ %86, %28 ]
  %30 = phi i64 [ 0, %10 ], [ %87, %28 ]
  %31 = getelementptr inbounds float, ptr %1, i64 %29, !dbg !60
  %32 = load float, ptr %31, align 4, !dbg !60, !tbaa !35
  %33 = getelementptr inbounds i32, ptr %2, i64 %29, !dbg !61
  %34 = load i32, ptr %33, align 4, !dbg !61, !tbaa !15
  %35 = sext i32 %34 to i64, !dbg !62
  %36 = getelementptr inbounds float, ptr %0, i64 %35, !dbg !62
  store float %32, ptr %36, align 4, !dbg !63, !tbaa !35
  %37 = or disjoint i64 %29, 1, !dbg !64
  %38 = getelementptr inbounds float, ptr %1, i64 %37, !dbg !60
  %39 = load float, ptr %38, align 4, !dbg !60, !tbaa !35
  %40 = getelementptr inbounds i32, ptr %2, i64 %37, !dbg !61
  %41 = load i32, ptr %40, align 4, !dbg !61, !tbaa !15
  %42 = sext i32 %41 to i64, !dbg !62
  %43 = getelementptr inbounds float, ptr %0, i64 %42, !dbg !62
  store float %39, ptr %43, align 4, !dbg !63, !tbaa !35
  %44 = or disjoint i64 %29, 2, !dbg !64
  %45 = getelementptr inbounds float, ptr %1, i64 %44, !dbg !60
  %46 = load float, ptr %45, align 4, !dbg !60, !tbaa !35
  %47 = getelementptr inbounds i32, ptr %2, i64 %44, !dbg !61
  %48 = load i32, ptr %47, align 4, !dbg !61, !tbaa !15
  %49 = sext i32 %48 to i64, !dbg !62
  %50 = getelementptr inbounds float, ptr %0, i64 %49, !dbg !62
  store float %46, ptr %50, align 4, !dbg !63, !tbaa !35
  %51 = or disjoint i64 %29, 3, !dbg !64
  %52 = getelementptr inbounds float, ptr %1, i64 %51, !dbg !60
  %53 = load float, ptr %52, align 4, !dbg !60, !tbaa !35
  %54 = getelementptr inbounds i32, ptr %2, i64 %51, !dbg !61
  %55 = load i32, ptr %54, align 4, !dbg !61, !tbaa !15
  %56 = sext i32 %55 to i64, !dbg !62
  %57 = getelementptr inbounds float, ptr %0, i64 %56, !dbg !62
  store float %53, ptr %57, align 4, !dbg !63, !tbaa !35
  %58 = or disjoint i64 %29, 4, !dbg !64
  %59 = getelementptr inbounds float, ptr %1, i64 %58, !dbg !60
  %60 = load float, ptr %59, align 4, !dbg !60, !tbaa !35
  %61 = getelementptr inbounds i32, ptr %2, i64 %58, !dbg !61
  %62 = load i32, ptr %61, align 4, !dbg !61, !tbaa !15
  %63 = sext i32 %62 to i64, !dbg !62
  %64 = getelementptr inbounds float, ptr %0, i64 %63, !dbg !62
  store float %60, ptr %64, align 4, !dbg !63, !tbaa !35
  %65 = or disjoint i64 %29, 5, !dbg !64
  %66 = getelementptr inbounds float, ptr %1, i64 %65, !dbg !60
  %67 = load float, ptr %66, align 4, !dbg !60, !tbaa !35
  %68 = getelementptr inbounds i32, ptr %2, i64 %65, !dbg !61
  %69 = load i32, ptr %68, align 4, !dbg !61, !tbaa !15
  %70 = sext i32 %69 to i64, !dbg !62
  %71 = getelementptr inbounds float, ptr %0, i64 %70, !dbg !62
  store float %67, ptr %71, align 4, !dbg !63, !tbaa !35
  %72 = or disjoint i64 %29, 6, !dbg !64
  %73 = getelementptr inbounds float, ptr %1, i64 %72, !dbg !60
  %74 = load float, ptr %73, align 4, !dbg !60, !tbaa !35
  %75 = getelementptr inbounds i32, ptr %2, i64 %72, !dbg !61
  %76 = load i32, ptr %75, align 4, !dbg !61, !tbaa !15
  %77 = sext i32 %76 to i64, !dbg !62
  %78 = getelementptr inbounds float, ptr %0, i64 %77, !dbg !62
  store float %74, ptr %78, align 4, !dbg !63, !tbaa !35
  %79 = or disjoint i64 %29, 7, !dbg !64
  %80 = getelementptr inbounds float, ptr %1, i64 %79, !dbg !60
  %81 = load float, ptr %80, align 4, !dbg !60, !tbaa !35
  %82 = getelementptr inbounds i32, ptr %2, i64 %79, !dbg !61
  %83 = load i32, ptr %82, align 4, !dbg !61, !tbaa !15
  %84 = sext i32 %83 to i64, !dbg !62
  %85 = getelementptr inbounds float, ptr %0, i64 %84, !dbg !62
  store float %81, ptr %85, align 4, !dbg !63, !tbaa !35
  %86 = add nuw nsw i64 %29, 8, !dbg !64
  %87 = add i64 %30, 8, !dbg !59
  %88 = icmp eq i64 %87, %11, !dbg !59
  br i1 %88, label %12, label %28, !dbg !59, !llvm.loop !68
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.masked.store.v8i32.p0(<8 x i32>, ptr nocapture, i32 immarg, <8 x i1>) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr>, i32 immarg, <8 x i1>, <8 x float>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(read) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v04_cond.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "cond_store", scope: !1, file: !1, line: 1, type: !9, scopeLine: 1, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 2, column: 21, scope: !8)
!12 = !DILocation(line: 2, column: 3, scope: !8)
!13 = !DILocation(line: 2, column: 26, scope: !8)
!14 = !DILocation(line: 2, column: 35, scope: !8)
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 2, column: 40, scope: !8)
!20 = !DILocation(line: 2, column: 57, scope: !8)
!21 = !DILocation(line: 2, column: 45, scope: !8)
!22 = !DILocation(line: 2, column: 50, scope: !8)
!23 = distinct !{!23, !12, !24, !25, !26, !27}
!24 = !DILocation(line: 2, column: 59, scope: !8)
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{!"llvm.loop.isvectorized", i32 1}
!27 = !{!"llvm.loop.unroll.runtime.disable"}
!28 = !DILocation(line: 3, column: 1, scope: !8)
!29 = distinct !{!29, !12, !24, !25, !27, !26}
!30 = distinct !DISubprogram(name: "select_min", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 5, column: 21, scope: !30)
!32 = !DILocation(line: 5, column: 3, scope: !30)
!33 = !DILocation(line: 5, column: 26, scope: !30)
!34 = !DILocation(line: 5, column: 38, scope: !30)
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !17, i64 0}
!37 = !DILocation(line: 5, column: 45, scope: !30)
!38 = !DILocation(line: 5, column: 43, scope: !30)
!39 = !DILocation(line: 5, column: 31, scope: !30)
!40 = !DILocation(line: 5, column: 36, scope: !30)
!41 = distinct !{!41, !32, !42, !25, !26, !27}
!42 = !DILocation(line: 5, column: 62, scope: !30)
!43 = !DILocation(line: 6, column: 1, scope: !30)
!44 = distinct !{!44, !32, !42, !25, !27, !26}
!45 = distinct !DISubprogram(name: "gather", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DILocation(line: 8, column: 21, scope: !45)
!47 = !DILocation(line: 8, column: 3, scope: !45)
!48 = !DILocation(line: 8, column: 26, scope: !45)
!49 = !DILocation(line: 8, column: 40, scope: !45)
!50 = !DILocation(line: 8, column: 38, scope: !45)
!51 = !DILocation(line: 8, column: 31, scope: !45)
!52 = !DILocation(line: 8, column: 36, scope: !45)
!53 = distinct !{!53, !47, !54, !25, !26, !27}
!54 = !DILocation(line: 8, column: 46, scope: !45)
!55 = !DILocation(line: 9, column: 1, scope: !45)
!56 = distinct !{!56, !47, !54, !25, !27, !26}
!57 = distinct !DISubprogram(name: "scatter", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = !DILocation(line: 11, column: 21, scope: !57)
!59 = !DILocation(line: 11, column: 3, scope: !57)
!60 = !DILocation(line: 11, column: 43, scope: !57)
!61 = !DILocation(line: 11, column: 33, scope: !57)
!62 = !DILocation(line: 11, column: 31, scope: !57)
!63 = !DILocation(line: 11, column: 41, scope: !57)
!64 = !DILocation(line: 11, column: 26, scope: !57)
!65 = distinct !{!65, !66}
!66 = !{!"llvm.loop.unroll.disable"}
!67 = !DILocation(line: 12, column: 1, scope: !57)
!68 = distinct !{!68, !59, !69, !25}
!69 = !DILocation(line: 11, column: 46, scope: !57)
