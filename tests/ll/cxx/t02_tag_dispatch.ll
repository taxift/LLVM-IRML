; ModuleID = 't02_tag_dispatch.cpp'
source_filename = "t02_tag_dispatch.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"struct.std::__1::__list_node_base" = type { ptr, ptr }
%"struct.std::__1::__list_node" = type <{ %"struct.std::__1::__list_node_base", %union.anon, [4 x i8] }>
%union.anon = type { i32 }

$_Z3dotIiET_PKS0_S2_m = comdat any

$_Z3dotIfET_PKS0_S2_m = comdat any

$_Z3dotIlET_PKS0_S2_m = comdat any

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef i32 @_Z3dotIiET_PKS0_S2_m(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat !dbg !8 {
  %4 = icmp eq i64 %2, 0, !dbg !11
  br i1 %4, label %37, label %5, !dbg !14

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 8, !dbg !14
  br i1 %6, label %23, label %7, !dbg !14

7:                                                ; preds = %5
  %8 = and i64 %2, -8, !dbg !14
  br label %9, !dbg !14

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %18, %9 ], !dbg !15
  %11 = phi <8 x i32> [ zeroinitializer, %7 ], [ %17, %9 ]
  %12 = getelementptr inbounds i32, ptr %0, i64 %10, !dbg !16
  %13 = load <8 x i32>, ptr %12, align 4, !dbg !16, !tbaa !17
  %14 = getelementptr inbounds i32, ptr %1, i64 %10, !dbg !21
  %15 = load <8 x i32>, ptr %14, align 4, !dbg !21, !tbaa !17
  %16 = mul nsw <8 x i32> %15, %13, !dbg !22
  %17 = add <8 x i32> %16, %11, !dbg !23
  %18 = add nuw i64 %10, 8, !dbg !15
  %19 = icmp eq i64 %18, %8, !dbg !15
  br i1 %19, label %20, label %9, !dbg !15, !llvm.loop !24

20:                                               ; preds = %9
  %21 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %17), !dbg !14
  %22 = icmp eq i64 %8, %2, !dbg !14
  br i1 %22, label %37, label %23, !dbg !14

23:                                               ; preds = %5, %20
  %24 = phi i64 [ 0, %5 ], [ %8, %20 ]
  %25 = phi i32 [ 0, %5 ], [ %21, %20 ]
  br label %26, !dbg !14

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %35, %26 ], [ %24, %23 ]
  %28 = phi i32 [ %34, %26 ], [ %25, %23 ]
  %29 = getelementptr inbounds i32, ptr %0, i64 %27, !dbg !16
  %30 = load i32, ptr %29, align 4, !dbg !16, !tbaa !17
  %31 = getelementptr inbounds i32, ptr %1, i64 %27, !dbg !21
  %32 = load i32, ptr %31, align 4, !dbg !21, !tbaa !17
  %33 = mul nsw i32 %32, %30, !dbg !22
  %34 = add nsw i32 %33, %28, !dbg !23
  %35 = add nuw i64 %27, 1, !dbg !15
  %36 = icmp eq i64 %35, %2, !dbg !11
  br i1 %36, label %37, label %26, !dbg !14, !llvm.loop !29

37:                                               ; preds = %26, %20, %3
  %38 = phi i32 [ 0, %3 ], [ %21, %20 ], [ %34, %26 ], !dbg !30
  ret i32 %38, !dbg !31
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef float @_Z3dotIfET_PKS0_S2_m(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat !dbg !32 {
  %4 = icmp eq i64 %2, 0, !dbg !33
  br i1 %4, label %35, label %5, !dbg !36

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 8, !dbg !36
  br i1 %6, label %22, label %7, !dbg !36

7:                                                ; preds = %5
  %8 = and i64 %2, -8, !dbg !36
  br label %9, !dbg !36

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %17, %9 ], !dbg !37
  %11 = phi <8 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %7 ], [ %16, %9 ]
  %12 = getelementptr inbounds float, ptr %0, i64 %10, !dbg !38
  %13 = load <8 x float>, ptr %12, align 4, !dbg !38, !tbaa !39
  %14 = getelementptr inbounds float, ptr %1, i64 %10, !dbg !41
  %15 = load <8 x float>, ptr %14, align 4, !dbg !41, !tbaa !39
  %16 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %13, <8 x float> %15, <8 x float> %11), !dbg !42
  %17 = add nuw i64 %10, 8, !dbg !37
  %18 = icmp eq i64 %17, %8, !dbg !37
  br i1 %18, label %19, label %9, !dbg !37, !llvm.loop !43

19:                                               ; preds = %9
  %20 = tail call float @llvm.vector.reduce.fadd.v8f32(float -0.000000e+00, <8 x float> %16), !dbg !36
  %21 = icmp eq i64 %8, %2, !dbg !36
  br i1 %21, label %35, label %22, !dbg !36

22:                                               ; preds = %5, %19
  %23 = phi i64 [ 0, %5 ], [ %8, %19 ]
  %24 = phi float [ 0.000000e+00, %5 ], [ %20, %19 ]
  br label %25, !dbg !36

25:                                               ; preds = %22, %25
  %26 = phi i64 [ %33, %25 ], [ %23, %22 ]
  %27 = phi float [ %32, %25 ], [ %24, %22 ]
  %28 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !38
  %29 = load float, ptr %28, align 4, !dbg !38, !tbaa !39
  %30 = getelementptr inbounds float, ptr %1, i64 %26, !dbg !41
  %31 = load float, ptr %30, align 4, !dbg !41, !tbaa !39
  %32 = tail call float @llvm.fmuladd.f32(float %29, float %31, float %27), !dbg !42
  %33 = add nuw i64 %26, 1, !dbg !37
  %34 = icmp eq i64 %33, %2, !dbg !33
  br i1 %34, label %35, label %25, !dbg !36, !llvm.loop !45

35:                                               ; preds = %25, %19, %3
  %36 = phi float [ 0.000000e+00, %3 ], [ %20, %19 ], [ %32, %25 ], !dbg !46
  ret float %36, !dbg !47
}

; Function Attrs: mustprogress uwtable
define weak_odr dso_local noundef i64 @_Z3dotIlET_PKS0_S2_m(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat !dbg !48 {
  %4 = icmp eq i64 %2, 0, !dbg !49
  br i1 %4, label %37, label %5, !dbg !52

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 4, !dbg !52
  br i1 %6, label %23, label %7, !dbg !52

7:                                                ; preds = %5
  %8 = and i64 %2, -4, !dbg !52
  br label %9, !dbg !52

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %18, %9 ], !dbg !53
  %11 = phi <4 x i64> [ zeroinitializer, %7 ], [ %17, %9 ]
  %12 = getelementptr inbounds i64, ptr %0, i64 %10, !dbg !54
  %13 = load <4 x i64>, ptr %12, align 8, !dbg !54, !tbaa !55
  %14 = getelementptr inbounds i64, ptr %1, i64 %10, !dbg !57
  %15 = load <4 x i64>, ptr %14, align 8, !dbg !57, !tbaa !55
  %16 = mul nsw <4 x i64> %15, %13, !dbg !58
  %17 = add <4 x i64> %16, %11, !dbg !59
  %18 = add nuw i64 %10, 4, !dbg !53
  %19 = icmp eq i64 %18, %8, !dbg !53
  br i1 %19, label %20, label %9, !dbg !53, !llvm.loop !60

20:                                               ; preds = %9
  %21 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %17), !dbg !52
  %22 = icmp eq i64 %8, %2, !dbg !52
  br i1 %22, label %37, label %23, !dbg !52

23:                                               ; preds = %5, %20
  %24 = phi i64 [ 0, %5 ], [ %8, %20 ]
  %25 = phi i64 [ 0, %5 ], [ %21, %20 ]
  br label %26, !dbg !52

26:                                               ; preds = %23, %26
  %27 = phi i64 [ %35, %26 ], [ %24, %23 ]
  %28 = phi i64 [ %34, %26 ], [ %25, %23 ]
  %29 = getelementptr inbounds i64, ptr %0, i64 %27, !dbg !54
  %30 = load i64, ptr %29, align 8, !dbg !54, !tbaa !55
  %31 = getelementptr inbounds i64, ptr %1, i64 %27, !dbg !57
  %32 = load i64, ptr %31, align 8, !dbg !57, !tbaa !55
  %33 = mul nsw i64 %32, %30, !dbg !58
  %34 = add nsw i64 %33, %28, !dbg !59
  %35 = add nuw i64 %27, 1, !dbg !53
  %36 = icmp eq i64 %35, %2, !dbg !49
  br i1 %36, label %37, label %26, !dbg !52, !llvm.loop !62

37:                                               ; preds = %26, %20, %3
  %38 = phi i64 [ 0, %3 ], [ %21, %20 ], [ %34, %26 ], !dbg !63
  ret i64 %38, !dbg !64
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z15t02_vec_advanceRKNSt3__16vectorIiNS_9allocatorIiEEEEl(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i64 noundef %1) local_unnamed_addr #1 !dbg !65 {
  %3 = load ptr, ptr %0, align 8, !dbg !66, !tbaa !70
  %4 = getelementptr inbounds i32, ptr %3, i64 %1, !dbg !75
  %5 = load i32, ptr %4, align 4, !dbg !83, !tbaa !17
  ret i32 %5, !dbg !84
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z16t02_list_advanceRKNSt3__14listIiNS_9allocatorIiEEEEl(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i64 noundef %1) local_unnamed_addr #1 !dbg !85 {
  %3 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %0, i64 0, i32 1, !dbg !86
  %4 = load ptr, ptr %3, align 8, !dbg !86, !tbaa !92
  %5 = icmp sgt i64 %1, -1, !dbg !97
  br i1 %5, label %23, label %6, !dbg !102

6:                                                ; preds = %2
  %7 = sub i64 0, %1, !dbg !103
  %8 = and i64 %7, 7, !dbg !103
  %9 = icmp eq i64 %8, 0, !dbg !103
  br i1 %9, label %18, label %10, !dbg !103

10:                                               ; preds = %6, %10
  %11 = phi i64 [ %14, %10 ], [ %1, %6 ]
  %12 = phi ptr [ %15, %10 ], [ %4, %6 ]
  %13 = phi i64 [ %16, %10 ], [ 0, %6 ]
  %14 = add nsw i64 %11, 1, !dbg !104
  %15 = load ptr, ptr %12, align 8, !dbg !105, !tbaa !108
  %16 = add i64 %13, 1, !dbg !103
  %17 = icmp eq i64 %16, %8, !dbg !103
  br i1 %17, label %18, label %10, !dbg !103, !llvm.loop !109

18:                                               ; preds = %10, %6
  %19 = phi ptr [ undef, %6 ], [ %15, %10 ]
  %20 = phi i64 [ %1, %6 ], [ %14, %10 ]
  %21 = phi ptr [ %4, %6 ], [ %15, %10 ]
  %22 = icmp ugt i64 %1, -8, !dbg !103
  br i1 %22, label %76, label %63, !dbg !103

23:                                               ; preds = %2
  %24 = icmp eq i64 %1, 0, !dbg !111
  br i1 %24, label %76, label %25, !dbg !112

25:                                               ; preds = %23
  %26 = and i64 %1, 7, !dbg !112
  %27 = icmp eq i64 %26, 0, !dbg !112
  br i1 %27, label %37, label %28, !dbg !112

28:                                               ; preds = %25, %28
  %29 = phi i64 [ %32, %28 ], [ %1, %25 ]
  %30 = phi ptr [ %34, %28 ], [ %4, %25 ]
  %31 = phi i64 [ %35, %28 ], [ 0, %25 ]
  %32 = add nsw i64 %29, -1, !dbg !113
  %33 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %30, i64 0, i32 1, !dbg !114
  %34 = load ptr, ptr %33, align 8, !dbg !114, !tbaa !117
  %35 = add i64 %31, 1, !dbg !112
  %36 = icmp eq i64 %35, %26, !dbg !112
  br i1 %36, label %37, label %28, !dbg !112, !llvm.loop !118

37:                                               ; preds = %28, %25
  %38 = phi ptr [ undef, %25 ], [ %34, %28 ]
  %39 = phi i64 [ %1, %25 ], [ %32, %28 ]
  %40 = phi ptr [ %4, %25 ], [ %34, %28 ]
  %41 = icmp ult i64 %1, 8, !dbg !112
  br i1 %41, label %76, label %42, !dbg !112

42:                                               ; preds = %37, %42
  %43 = phi i64 [ %59, %42 ], [ %39, %37 ]
  %44 = phi ptr [ %61, %42 ], [ %40, %37 ]
  %45 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %44, i64 0, i32 1, !dbg !114
  %46 = load ptr, ptr %45, align 8, !dbg !114, !tbaa !117
  %47 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %46, i64 0, i32 1, !dbg !114
  %48 = load ptr, ptr %47, align 8, !dbg !114, !tbaa !117
  %49 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %48, i64 0, i32 1, !dbg !114
  %50 = load ptr, ptr %49, align 8, !dbg !114, !tbaa !117
  %51 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %50, i64 0, i32 1, !dbg !114
  %52 = load ptr, ptr %51, align 8, !dbg !114, !tbaa !117
  %53 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %52, i64 0, i32 1, !dbg !114
  %54 = load ptr, ptr %53, align 8, !dbg !114, !tbaa !117
  %55 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %54, i64 0, i32 1, !dbg !114
  %56 = load ptr, ptr %55, align 8, !dbg !114, !tbaa !117
  %57 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %56, i64 0, i32 1, !dbg !114
  %58 = load ptr, ptr %57, align 8, !dbg !114, !tbaa !117
  %59 = add nsw i64 %43, -8, !dbg !113
  %60 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %58, i64 0, i32 1, !dbg !114
  %61 = load ptr, ptr %60, align 8, !dbg !114, !tbaa !117
  %62 = icmp eq i64 %59, 0, !dbg !111
  br i1 %62, label %76, label %42, !dbg !112, !llvm.loop !119

63:                                               ; preds = %18, %63
  %64 = phi i64 [ %73, %63 ], [ %20, %18 ]
  %65 = phi ptr [ %74, %63 ], [ %21, %18 ]
  %66 = load ptr, ptr %65, align 8, !dbg !105, !tbaa !108
  %67 = load ptr, ptr %66, align 8, !dbg !105, !tbaa !108
  %68 = load ptr, ptr %67, align 8, !dbg !105, !tbaa !108
  %69 = load ptr, ptr %68, align 8, !dbg !105, !tbaa !108
  %70 = load ptr, ptr %69, align 8, !dbg !105, !tbaa !108
  %71 = load ptr, ptr %70, align 8, !dbg !105, !tbaa !108
  %72 = load ptr, ptr %71, align 8, !dbg !105, !tbaa !108
  %73 = add nsw i64 %64, 8, !dbg !104
  %74 = load ptr, ptr %72, align 8, !dbg !105, !tbaa !108
  %75 = icmp eq i64 %73, 0, !dbg !121
  br i1 %75, label %76, label %63, !dbg !103, !llvm.loop !122

76:                                               ; preds = %18, %63, %37, %42, %23
  %77 = phi ptr [ %4, %23 ], [ %38, %37 ], [ %61, %42 ], [ %19, %18 ], [ %74, %63 ], !dbg !124
  %78 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %77, i64 0, i32 1, !dbg !125
  %79 = load i32, ptr %78, align 4, !dbg !130, !tbaa !17
  ret i32 %79, !dbg !131
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.v8f32(float, <8 x float>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #3

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t02_tag_dispatch.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "dot<int>", scope: !1, file: !1, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 46, column: 29, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "dot_impl<int>", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 52, column: 10, scope: !8)
!14 = !DILocation(line: 46, column: 3, scope: !12, inlinedAt: !13)
!15 = !DILocation(line: 46, column: 34, scope: !12, inlinedAt: !13)
!16 = !DILocation(line: 46, column: 44, scope: !12, inlinedAt: !13)
!17 = !{!18, !18, i64 0}
!18 = !{!"int", !19, i64 0}
!19 = !{!"omnipotent char", !20, i64 0}
!20 = !{!"Simple C++ TBAA"}
!21 = !DILocation(line: 46, column: 51, scope: !12, inlinedAt: !13)
!22 = !DILocation(line: 46, column: 49, scope: !12, inlinedAt: !13)
!23 = !DILocation(line: 46, column: 41, scope: !12, inlinedAt: !13)
!24 = distinct !{!24, !14, !25, !26, !27, !28}
!25 = !DILocation(line: 46, column: 54, scope: !12, inlinedAt: !13)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!"llvm.loop.isvectorized", i32 1}
!28 = !{!"llvm.loop.unroll.runtime.disable"}
!29 = distinct !{!29, !14, !25, !26, !28, !27}
!30 = !DILocation(line: 0, scope: !12, inlinedAt: !13)
!31 = !DILocation(line: 52, column: 3, scope: !8)
!32 = distinct !DISubprogram(name: "dot<float>", scope: !1, file: !1, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DILocation(line: 46, column: 29, scope: !34, inlinedAt: !35)
!34 = distinct !DISubprogram(name: "dot_impl<float>", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = distinct !DILocation(line: 52, column: 10, scope: !32)
!36 = !DILocation(line: 46, column: 3, scope: !34, inlinedAt: !35)
!37 = !DILocation(line: 46, column: 34, scope: !34, inlinedAt: !35)
!38 = !DILocation(line: 46, column: 44, scope: !34, inlinedAt: !35)
!39 = !{!40, !40, i64 0}
!40 = !{!"float", !19, i64 0}
!41 = !DILocation(line: 46, column: 51, scope: !34, inlinedAt: !35)
!42 = !DILocation(line: 46, column: 41, scope: !34, inlinedAt: !35)
!43 = distinct !{!43, !36, !44, !26, !27, !28}
!44 = !DILocation(line: 46, column: 54, scope: !34, inlinedAt: !35)
!45 = distinct !{!45, !36, !44, !26, !28, !27}
!46 = !DILocation(line: 0, scope: !34, inlinedAt: !35)
!47 = !DILocation(line: 52, column: 3, scope: !32)
!48 = distinct !DISubprogram(name: "dot<long>", scope: !1, file: !1, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DILocation(line: 37, column: 29, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "dot_impl<long>", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 52, column: 10, scope: !48)
!52 = !DILocation(line: 37, column: 3, scope: !50, inlinedAt: !51)
!53 = !DILocation(line: 37, column: 34, scope: !50, inlinedAt: !51)
!54 = !DILocation(line: 37, column: 47, scope: !50, inlinedAt: !51)
!55 = !{!56, !56, i64 0}
!56 = !{!"long", !19, i64 0}
!57 = !DILocation(line: 37, column: 54, scope: !50, inlinedAt: !51)
!58 = !DILocation(line: 37, column: 52, scope: !50, inlinedAt: !51)
!59 = !DILocation(line: 37, column: 45, scope: !50, inlinedAt: !51)
!60 = distinct !{!60, !52, !61, !26, !27, !28}
!61 = !DILocation(line: 37, column: 57, scope: !50, inlinedAt: !51)
!62 = distinct !{!62, !52, !61, !26, !28, !27}
!63 = !DILocation(line: 0, scope: !50, inlinedAt: !51)
!64 = !DILocation(line: 52, column: 3, scope: !48)
!65 = distinct !DISubprogram(name: "t02_vec_advance", scope: !1, file: !1, line: 59, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = !DILocation(line: 1375, column: 28, scope: !67, inlinedAt: !69)
!67 = distinct !DISubprogram(name: "begin", scope: !68, file: !68, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!69 = distinct !DILocation(line: 60, column: 15, scope: !65)
!70 = !{!71, !72, i64 0}
!71 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !72, i64 0, !72, i64 8, !73, i64 16}
!72 = !{!"any pointer", !19, i64 0}
!73 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !74, i64 0}
!74 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !72, i64 0}
!75 = !DILocation(line: 77, column: 10, scope: !76, inlinedAt: !78)
!76 = distinct !DISubprogram(name: "operator+=", scope: !77, file: !77, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!78 = distinct !DILocation(line: 9, column: 70, scope: !79, inlinedAt: !80)
!79 = distinct !DISubprogram(name: "advance_impl<std::__1::__wrap_iter<const int *>, long>", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!80 = distinct !DILocation(line: 23, column: 3, scope: !81, inlinedAt: !82)
!81 = distinct !DISubprogram(name: "my_advance<std::__1::__wrap_iter<const int *>, long>", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!82 = distinct !DILocation(line: 61, column: 3, scope: !65)
!83 = !DILocation(line: 62, column: 10, scope: !65)
!84 = !DILocation(line: 62, column: 3, scope: !65)
!85 = distinct !DISubprogram(name: "t02_list_advance", scope: !1, file: !1, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = !DILocation(line: 530, column: 95, scope: !87, inlinedAt: !89)
!87 = distinct !DISubprogram(name: "begin", scope: !88, file: !88, line: 530, type: !9, scopeLine: 530, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/list", directory: "")
!89 = distinct !DILocation(line: 775, column: 79, scope: !90, inlinedAt: !91)
!90 = distinct !DISubprogram(name: "begin", scope: !88, file: !88, line: 775, type: !9, scopeLine: 775, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = distinct !DILocation(line: 66, column: 15, scope: !85)
!92 = !{!93, !72, i64 8}
!93 = !{!"_ZTSNSt3__110__list_impIiNS_9allocatorIiEEEE", !94, i64 0, !95, i64 16}
!94 = !{!"_ZTSNSt3__116__list_node_baseIiPvEE", !72, i64 0, !72, i64 8}
!95 = !{!"_ZTSNSt3__117__compressed_pairImNS_9allocatorINS_11__list_nodeIiPvEEEEEE", !96, i64 0}
!96 = !{!"_ZTSNSt3__122__compressed_pair_elemImLi0ELb0EEE", !56, i64 0}
!97 = !DILocation(line: 13, column: 9, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "advance_impl<std::__1::__list_const_iterator<int, void *>, long>", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = distinct !DILocation(line: 23, column: 3, scope: !100, inlinedAt: !101)
!100 = distinct !DISubprogram(name: "my_advance<std::__1::__list_const_iterator<int, void *>, long>", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = distinct !DILocation(line: 67, column: 3, scope: !85)
!102 = !DILocation(line: 13, column: 7, scope: !98, inlinedAt: !99)
!103 = !DILocation(line: 14, column: 8, scope: !98, inlinedAt: !99)
!104 = !DILocation(line: 14, column: 16, scope: !98, inlinedAt: !99)
!105 = !DILocation(line: 451, column: 22, scope: !106, inlinedAt: !107)
!106 = distinct !DISubprogram(name: "operator--", scope: !88, file: !88, line: 450, type: !9, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = distinct !DILocation(line: 14, column: 20, scope: !98, inlinedAt: !99)
!108 = !{!94, !72, i64 0}
!109 = distinct !{!109, !110}
!110 = !{!"llvm.loop.unroll.disable"}
!111 = !DILocation(line: 13, column: 22, scope: !98, inlinedAt: !99)
!112 = !DILocation(line: 13, column: 15, scope: !98, inlinedAt: !99)
!113 = !DILocation(line: 13, column: 23, scope: !98, inlinedAt: !99)
!114 = !DILocation(line: 441, column: 22, scope: !115, inlinedAt: !116)
!115 = distinct !DISubprogram(name: "operator++", scope: !88, file: !88, line: 440, type: !9, scopeLine: 440, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!116 = distinct !DILocation(line: 13, column: 27, scope: !98, inlinedAt: !99)
!117 = !{!94, !72, i64 8}
!118 = distinct !{!118, !110}
!119 = distinct !{!119, !112, !120, !26}
!120 = !DILocation(line: 13, column: 29, scope: !98, inlinedAt: !99)
!121 = !DILocation(line: 14, column: 15, scope: !98, inlinedAt: !99)
!122 = distinct !{!122, !103, !123, !26}
!123 = !DILocation(line: 14, column: 22, scope: !98, inlinedAt: !99)
!124 = !DILocation(line: 0, scope: !85)
!125 = !DILocation(line: 326, column: 53, scope: !126, inlinedAt: !127)
!126 = distinct !DISubprogram(name: "__get_value", scope: !88, file: !88, line: 326, type: !9, scopeLine: 326, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = distinct !DILocation(line: 435, column: 83, scope: !128, inlinedAt: !129)
!128 = distinct !DISubprogram(name: "operator*", scope: !88, file: !88, line: 435, type: !9, scopeLine: 435, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = distinct !DILocation(line: 68, column: 10, scope: !85)
!130 = !DILocation(line: 68, column: 10, scope: !85)
!131 = !DILocation(line: 68, column: 3, scope: !85)
