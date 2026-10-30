; ModuleID = 's11_tuple_apply.cpp'
source_filename = "s11_tuple_apply.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::__tree" = type { ptr, %"class.std::__1::__compressed_pair.19", %"class.std::__1::__compressed_pair.25" }
%"class.std::__1::__compressed_pair.19" = type { %"struct.std::__1::__compressed_pair_elem.20" }
%"struct.std::__1::__compressed_pair_elem.20" = type { %"class.std::__1::__tree_end_node" }
%"class.std::__1::__tree_end_node" = type { ptr }
%"class.std::__1::__compressed_pair.25" = type { %"struct.std::__1::__compressed_pair_elem.26" }
%"struct.std::__1::__compressed_pair_elem.26" = type { i64 }
%"class.std::__1::__tree_node" = type { %"class.std::__1::__tree_node_base.base", %"struct.std::__1::__value_type", [4 x i8] }
%"class.std::__1::__tree_node_base.base" = type <{ %"class.std::__1::__tree_end_node", ptr, ptr, i8 }>
%"struct.std::__1::__value_type" = type { %"struct.std::__1::pair" }
%"struct.std::__1::pair" = type { i32, i32 }
%"class.std::__1::__tree_node_base" = type <{ %"class.std::__1::__tree_end_node", ptr, ptr, i8, [7 x i8] }>

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local { i64, i32 } @_Z15tuple_minmaxsumPKii(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = load i32, ptr %0, align 4, !dbg !11, !tbaa !12
  %4 = icmp sgt i32 %1, 0, !dbg !16
  br i1 %4, label %5, label %36, !dbg !17

5:                                                ; preds = %2
  %6 = zext nneg i32 %1 to i64, !dbg !16
  %7 = icmp ult i32 %1, 8, !dbg !17
  br i1 %7, label %31, label %8, !dbg !17

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !17
  %10 = insertelement <8 x i32> poison, i32 %3, i64 0, !dbg !17
  %11 = shufflevector <8 x i32> %10, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !17
  %12 = insertelement <8 x i32> poison, i32 %3, i64 0, !dbg !17
  %13 = shufflevector <8 x i32> %12, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !17
  br label %14, !dbg !17

14:                                               ; preds = %14, %8
  %15 = phi i64 [ 0, %8 ], [ %24, %14 ], !dbg !18
  %16 = phi <8 x i32> [ zeroinitializer, %8 ], [ %23, %14 ]
  %17 = phi <8 x i32> [ %11, %8 ], [ %22, %14 ]
  %18 = phi <8 x i32> [ %13, %8 ], [ %21, %14 ]
  %19 = getelementptr inbounds i32, ptr %0, i64 %15, !dbg !19
  %20 = load <8 x i32>, ptr %19, align 4, !dbg !19, !tbaa !12
  %21 = tail call <8 x i32> @llvm.smin.v8i32(<8 x i32> %20, <8 x i32> %18), !dbg !19
  %22 = tail call <8 x i32> @llvm.smax.v8i32(<8 x i32> %20, <8 x i32> %17), !dbg !20
  %23 = add <8 x i32> %20, %16, !dbg !21
  %24 = add nuw i64 %15, 8, !dbg !18
  %25 = icmp eq i64 %24, %9, !dbg !18
  br i1 %25, label %26, label %14, !dbg !18, !llvm.loop !22

26:                                               ; preds = %14
  %27 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %23), !dbg !17
  %28 = tail call i32 @llvm.vector.reduce.smax.v8i32(<8 x i32> %22), !dbg !17
  %29 = tail call i32 @llvm.vector.reduce.smin.v8i32(<8 x i32> %21), !dbg !17
  %30 = icmp eq i64 %9, %6, !dbg !17
  br i1 %30, label %36, label %31, !dbg !17

31:                                               ; preds = %5, %26
  %32 = phi i64 [ 0, %5 ], [ %9, %26 ]
  %33 = phi i32 [ 0, %5 ], [ %27, %26 ]
  %34 = phi i32 [ %3, %5 ], [ %28, %26 ]
  %35 = phi i32 [ %3, %5 ], [ %29, %26 ]
  br label %46, !dbg !17

36:                                               ; preds = %46, %26, %2
  %37 = phi i32 [ %3, %2 ], [ %29, %26 ], [ %53, %46 ], !dbg !27
  %38 = phi i32 [ %3, %2 ], [ %28, %26 ], [ %54, %46 ], !dbg !27
  %39 = phi i32 [ 0, %2 ], [ %27, %26 ], [ %55, %46 ], !dbg !27
  %40 = zext i32 %38 to i64, !dbg !28
  %41 = shl nuw i64 %40, 32, !dbg !28
  %42 = zext i32 %37 to i64, !dbg !28
  %43 = or disjoint i64 %41, %42, !dbg !28
  %44 = insertvalue { i64, i32 } poison, i64 %43, 0, !dbg !28
  %45 = insertvalue { i64, i32 } %44, i32 %39, 1, !dbg !28
  ret { i64, i32 } %45, !dbg !28

46:                                               ; preds = %31, %46
  %47 = phi i64 [ %56, %46 ], [ %32, %31 ]
  %48 = phi i32 [ %55, %46 ], [ %33, %31 ]
  %49 = phi i32 [ %54, %46 ], [ %34, %31 ]
  %50 = phi i32 [ %53, %46 ], [ %35, %31 ]
  %51 = getelementptr inbounds i32, ptr %0, i64 %47, !dbg !19
  %52 = load i32, ptr %51, align 4, !dbg !19, !tbaa !12
  %53 = tail call i32 @llvm.smin.i32(i32 %52, i32 %50), !dbg !19
  %54 = tail call i32 @llvm.smax.i32(i32 %52, i32 %49), !dbg !20
  %55 = add nsw i32 %52, %48, !dbg !21
  %56 = add nuw nsw i64 %47, 1, !dbg !18
  %57 = icmp eq i64 %56, %6, !dbg !16
  br i1 %57, label %36, label %46, !dbg !17, !llvm.loop !29
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z14tuple_bindingsPKii(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !30 {
  %3 = load i32, ptr %0, align 4, !dbg !31, !tbaa !12
  %4 = icmp sgt i32 %1, 0, !dbg !33
  br i1 %4, label %5, label %48, !dbg !34

5:                                                ; preds = %2
  %6 = zext nneg i32 %1 to i64, !dbg !33
  %7 = icmp ult i32 %1, 8, !dbg !34
  br i1 %7, label %31, label %8, !dbg !34

8:                                                ; preds = %5
  %9 = and i64 %6, 2147483640, !dbg !34
  %10 = insertelement <8 x i32> poison, i32 %3, i64 0, !dbg !34
  %11 = shufflevector <8 x i32> %10, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !34
  %12 = insertelement <8 x i32> poison, i32 %3, i64 0, !dbg !34
  %13 = shufflevector <8 x i32> %12, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !34
  br label %14, !dbg !34

14:                                               ; preds = %14, %8
  %15 = phi i64 [ 0, %8 ], [ %24, %14 ], !dbg !35
  %16 = phi <8 x i32> [ zeroinitializer, %8 ], [ %23, %14 ]
  %17 = phi <8 x i32> [ %11, %8 ], [ %22, %14 ]
  %18 = phi <8 x i32> [ %13, %8 ], [ %21, %14 ]
  %19 = getelementptr inbounds i32, ptr %0, i64 %15, !dbg !36
  %20 = load <8 x i32>, ptr %19, align 4, !dbg !36, !tbaa !12
  %21 = tail call <8 x i32> @llvm.smin.v8i32(<8 x i32> %20, <8 x i32> %18), !dbg !36
  %22 = tail call <8 x i32> @llvm.smax.v8i32(<8 x i32> %20, <8 x i32> %17), !dbg !37
  %23 = add <8 x i32> %20, %16, !dbg !38
  %24 = add nuw i64 %15, 8, !dbg !35
  %25 = icmp eq i64 %24, %9, !dbg !35
  br i1 %25, label %26, label %14, !dbg !35, !llvm.loop !39

26:                                               ; preds = %14
  %27 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %23), !dbg !34
  %28 = tail call i32 @llvm.vector.reduce.smax.v8i32(<8 x i32> %22), !dbg !34
  %29 = tail call i32 @llvm.vector.reduce.smin.v8i32(<8 x i32> %21), !dbg !34
  %30 = icmp eq i64 %9, %6, !dbg !34
  br i1 %30, label %48, label %31, !dbg !34

31:                                               ; preds = %5, %26
  %32 = phi i64 [ 0, %5 ], [ %9, %26 ]
  %33 = phi i32 [ 0, %5 ], [ %27, %26 ]
  %34 = phi i32 [ %3, %5 ], [ %28, %26 ]
  %35 = phi i32 [ %3, %5 ], [ %29, %26 ]
  br label %36, !dbg !34

36:                                               ; preds = %31, %36
  %37 = phi i64 [ %46, %36 ], [ %32, %31 ]
  %38 = phi i32 [ %45, %36 ], [ %33, %31 ]
  %39 = phi i32 [ %44, %36 ], [ %34, %31 ]
  %40 = phi i32 [ %43, %36 ], [ %35, %31 ]
  %41 = getelementptr inbounds i32, ptr %0, i64 %37, !dbg !36
  %42 = load i32, ptr %41, align 4, !dbg !36, !tbaa !12
  %43 = tail call i32 @llvm.smin.i32(i32 %42, i32 %40), !dbg !36
  %44 = tail call i32 @llvm.smax.i32(i32 %42, i32 %39), !dbg !37
  %45 = add nsw i32 %42, %38, !dbg !38
  %46 = add nuw nsw i64 %37, 1, !dbg !35
  %47 = icmp eq i64 %46, %6, !dbg !33
  br i1 %47, label %48, label %36, !dbg !34, !llvm.loop !41

48:                                               ; preds = %36, %26, %2
  %49 = phi i32 [ %3, %2 ], [ %29, %26 ], [ %43, %36 ], !dbg !42
  %50 = phi i32 [ %3, %2 ], [ %28, %26 ], [ %44, %36 ], !dbg !42
  %51 = phi i32 [ 0, %2 ], [ %27, %26 ], [ %45, %36 ], !dbg !42
  %52 = sub i32 %50, %49, !dbg !43
  %53 = add nsw i32 %52, %51, !dbg !44
  ret i32 %53, !dbg !45
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z15tuple_apply_addNSt3__15tupleIJiiiEEE(i64 %0, i32 %1) local_unnamed_addr #1 !dbg !46 {
  %3 = trunc i64 %0 to i32
  %4 = lshr i64 %0, 32
  %5 = trunc i64 %4 to i32
  %6 = mul nsw i32 %5, %3, !dbg !47
  %7 = add nsw i32 %6, %1, !dbg !58
  ret i32 %7, !dbg !59
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z13tuple_compareiiii(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !60 {
  %5 = icmp slt i32 %0, %2, !dbg !61
  br i1 %5, label %10, label %6, !dbg !66

6:                                                ; preds = %4
  %7 = icmp sge i32 %2, %0, !dbg !67
  %8 = icmp slt i32 %1, %3
  %9 = and i1 %7, %8, !dbg !68
  br label %10, !dbg !68

10:                                               ; preds = %6, %4
  %11 = phi i1 [ true, %4 ], [ %9, %6 ], !dbg !69
  ret i1 %11, !dbg !70
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z14tuple_cat_sizev() local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !71 {
  ret i64 5, !dbg !72
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z18tuple_map_bindingsRKNSt3__13mapIiiNS_4lessIiEENS_9allocatorINS_4pairIKiiEEEEEE(ptr noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !73 {
  %2 = load ptr, ptr %0, align 8, !dbg !74, !tbaa !81
  %3 = getelementptr inbounds %"class.std::__1::__tree", ptr %0, i64 0, i32 1, !dbg !83
  %4 = icmp eq ptr %2, %3, !dbg !90
  br i1 %4, label %5, label %7, !dbg !97

5:                                                ; preds = %29, %1
  %6 = phi i32 [ 0, %1 ], [ %15, %29 ], !dbg !98
  ret i32 %6, !dbg !99

7:                                                ; preds = %1, %29
  %8 = phi i32 [ %15, %29 ], [ 0, %1 ]
  %9 = phi ptr [ %30, %29 ], [ %2, %1 ]
  %10 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %9, i64 0, i32 1, !dbg !100
  %11 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %9, i64 0, i32 1, i32 0, i32 1, !dbg !105
  %12 = load i32, ptr %10, align 4, !dbg !111, !tbaa !12
  %13 = load i32, ptr %11, align 4, !dbg !112, !tbaa !12
  %14 = mul nsw i32 %13, %12, !dbg !113
  %15 = add nsw i32 %14, %8, !dbg !114
  %16 = getelementptr inbounds %"class.std::__1::__tree_node_base", ptr %9, i64 0, i32 1, !dbg !115
  %17 = load ptr, ptr %16, align 8, !dbg !115, !tbaa !122
  %18 = icmp eq ptr %17, null, !dbg !126
  br i1 %18, label %23, label %19, !dbg !127

19:                                               ; preds = %7, %19
  %20 = phi ptr [ %21, %19 ], [ %17, %7 ]
  %21 = load ptr, ptr %20, align 8, !dbg !128, !tbaa !131
  %22 = icmp eq ptr %21, null, !dbg !132
  br i1 %22, label %29, label %19, !dbg !133, !llvm.loop !134

23:                                               ; preds = %7, %23
  %24 = phi ptr [ %26, %23 ], [ %9, %7 ]
  %25 = getelementptr inbounds %"class.std::__1::__tree_node_base", ptr %24, i64 0, i32 2, !dbg !136
  %26 = load ptr, ptr %25, align 8, !dbg !136, !tbaa !139
  %27 = load ptr, ptr %26, align 8, !dbg !140, !tbaa !131
  %28 = icmp eq ptr %27, %24, !dbg !141
  br i1 %28, label %29, label %23, !dbg !142, !llvm.loop !143

29:                                               ; preds = %19, %23
  %30 = phi ptr [ %26, %23 ], [ %20, %19 ], !dbg !145
  %31 = icmp eq ptr %30, %3, !dbg !90
  br i1 %31, label %5, label %7, !dbg !97, !llvm.loop !146
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z17tuple_get_by_typeRKNSt3__15tupleIJidcEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !148 {
  %2 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !149
  %3 = load double, ptr %2, align 8, !dbg !154, !tbaa !155
  %4 = load i32, ptr %0, align 8, !dbg !157, !tbaa !12
  %5 = sitofp i32 %4 to double, !dbg !157
  %6 = fadd double %3, %5, !dbg !158
  %7 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !159
  %8 = load i8, ptr %7, align 8, !dbg !164, !tbaa !165
  %9 = sitofp i8 %8 to double, !dbg !164
  %10 = fadd double %6, %9, !dbg !166
  ret double %10, !dbg !167
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smin.v8i32(<8 x i32>, <8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.smax.v8i32(<8 x i32>, <8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.smax.v8i32(<8 x i32>) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.smin.v8i32(<8 x i32>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s11_tuple_apply.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "tuple_minmaxsum", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 7, column: 12, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"int", !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !DILocation(line: 8, column: 21, scope: !8)
!17 = !DILocation(line: 8, column: 3, scope: !8)
!18 = !DILocation(line: 8, column: 26, scope: !8)
!19 = !DILocation(line: 9, column: 10, scope: !8)
!20 = !DILocation(line: 10, column: 10, scope: !8)
!21 = !DILocation(line: 11, column: 7, scope: !8)
!22 = distinct !{!22, !17, !23, !24, !25, !26}
!23 = !DILocation(line: 12, column: 3, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{!"llvm.loop.isvectorized", i32 1}
!26 = !{!"llvm.loop.unroll.runtime.disable"}
!27 = !DILocation(line: 0, scope: !8)
!28 = !DILocation(line: 14, column: 1, scope: !8)
!29 = distinct !{!29, !17, !23, !24, !26, !25}
!30 = distinct !DISubprogram(name: "tuple_bindings", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 7, column: 12, scope: !8, inlinedAt: !32)
!32 = distinct !DILocation(line: 17, column: 22, scope: !30)
!33 = !DILocation(line: 8, column: 21, scope: !8, inlinedAt: !32)
!34 = !DILocation(line: 8, column: 3, scope: !8, inlinedAt: !32)
!35 = !DILocation(line: 8, column: 26, scope: !8, inlinedAt: !32)
!36 = !DILocation(line: 9, column: 10, scope: !8, inlinedAt: !32)
!37 = !DILocation(line: 10, column: 10, scope: !8, inlinedAt: !32)
!38 = !DILocation(line: 11, column: 7, scope: !8, inlinedAt: !32)
!39 = distinct !{!39, !34, !40, !24, !25, !26}
!40 = !DILocation(line: 12, column: 3, scope: !8, inlinedAt: !32)
!41 = distinct !{!41, !34, !40, !24, !26, !25}
!42 = !DILocation(line: 0, scope: !8, inlinedAt: !32)
!43 = !DILocation(line: 18, column: 13, scope: !30)
!44 = !DILocation(line: 18, column: 18, scope: !30)
!45 = !DILocation(line: 18, column: 3, scope: !30)
!46 = distinct !DISubprogram(name: "tuple_apply_add", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 22, column: 56, scope: !48, inlinedAt: !49)
!48 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = distinct !DILocation(line: 344, column: 25, scope: !50, inlinedAt: !52)
!50 = distinct !DISubprogram(name: "__invoke<(lambda at s11_tuple_apply.cpp:22:21), int &, int &, int &>", scope: !51, file: !51, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__type_traits/invoke.h", directory: "")
!52 = distinct !DILocation(line: 1424, column: 5, scope: !53, inlinedAt: !55)
!53 = distinct !DISubprogram(name: "__apply_tuple_impl<(lambda at s11_tuple_apply.cpp:22:21), std::__1::tuple<int, int, int> &, 0UL, 1UL, 2UL>", scope: !54, file: !54, line: 1423, type: !9, scopeLine: 1424, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!54 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/tuple", directory: "")
!55 = distinct !DILocation(line: 1428, column: 5, scope: !56, inlinedAt: !57)
!56 = distinct !DISubprogram(name: "apply<(lambda at s11_tuple_apply.cpp:22:21), std::__1::tuple<int, int, int> &>", scope: !54, file: !54, line: 1427, type: !9, scopeLine: 1428, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = distinct !DILocation(line: 22, column: 10, scope: !46)
!58 = !DILocation(line: 22, column: 60, scope: !48, inlinedAt: !49)
!59 = !DILocation(line: 22, column: 3, scope: !46)
!60 = distinct !DISubprogram(name: "tuple_compare", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = !DILocation(line: 1244, column: 30, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "operator()<std::__1::tuple<int &, int &>, std::__1::tuple<int &, int &> >", scope: !54, file: !54, line: 1242, type: !9, scopeLine: 1242, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = distinct !DILocation(line: 1264, column: 10, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "operator<<int &, int &, int &, int &>", scope: !54, file: !54, line: 1262, type: !9, scopeLine: 1262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = distinct !DILocation(line: 26, column: 25, scope: !60)
!66 = !DILocation(line: 1244, column: 9, scope: !62, inlinedAt: !63)
!67 = !DILocation(line: 1246, column: 30, scope: !62, inlinedAt: !63)
!68 = !DILocation(line: 1246, column: 9, scope: !62, inlinedAt: !63)
!69 = !DILocation(line: 0, scope: !62, inlinedAt: !63)
!70 = !DILocation(line: 26, column: 3, scope: !60)
!71 = distinct !DISubprogram(name: "tuple_cat_size", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = !DILocation(line: 32, column: 1, scope: !71)
!73 = distinct !DISubprogram(name: "tuple_map_bindings", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!74 = !DILocation(line: 1001, column: 88, scope: !75, inlinedAt: !77)
!75 = distinct !DISubprogram(name: "begin", scope: !76, file: !76, line: 1001, type: !9, scopeLine: 1001, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__tree", directory: "")
!77 = distinct !DILocation(line: 1138, column: 81, scope: !78, inlinedAt: !80)
!78 = distinct !DISubprogram(name: "begin", scope: !79, file: !79, line: 1138, type: !9, scopeLine: 1138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/map", directory: "")
!80 = distinct !DILocation(line: 36, column: 27, scope: !73)
!81 = !{!82, !82, i64 0}
!82 = !{!"any pointer", !14, i64 0}
!83 = !DILocation(line: 950, column: 78, scope: !84, inlinedAt: !85)
!84 = distinct !DISubprogram(name: "__end_node", scope: !76, file: !76, line: 948, type: !9, scopeLine: 948, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = distinct !DILocation(line: 1003, column: 86, scope: !86, inlinedAt: !87)
!86 = distinct !DISubprogram(name: "end", scope: !76, file: !76, line: 1003, type: !9, scopeLine: 1003, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = distinct !DILocation(line: 1140, column: 79, scope: !88, inlinedAt: !89)
!88 = distinct !DISubprogram(name: "end", scope: !79, file: !79, line: 1140, type: !9, scopeLine: 1140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = distinct !DILocation(line: 36, column: 27, scope: !73)
!90 = !DILocation(line: 857, column: 23, scope: !91, inlinedAt: !92)
!91 = distinct !DISubprogram(name: "operator==", scope: !76, file: !76, line: 856, type: !9, scopeLine: 856, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = distinct !DILocation(line: 860, column: 18, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "operator!=", scope: !76, file: !76, line: 859, type: !9, scopeLine: 859, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 955, column: 21, scope: !95, inlinedAt: !96)
!95 = distinct !DISubprogram(name: "operator!=", scope: !79, file: !79, line: 954, type: !9, scopeLine: 954, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = distinct !DILocation(line: 36, column: 27, scope: !73)
!97 = !DILocation(line: 36, column: 27, scope: !73)
!98 = !DILocation(line: 0, scope: !73)
!99 = !DILocation(line: 37, column: 3, scope: !73)
!100 = !DILocation(line: 830, column: 109, scope: !101, inlinedAt: !102)
!101 = distinct !DISubprogram(name: "operator->", scope: !76, file: !76, line: 830, type: !9, scopeLine: 830, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = distinct !DILocation(line: 928, column: 62, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "operator*", scope: !79, file: !79, line: 928, type: !9, scopeLine: 928, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 36, column: 27, scope: !73)
!105 = !DILocation(line: 657, column: 16, scope: !106, inlinedAt: !108)
!106 = distinct !DISubprogram(name: "get<const int, int>", scope: !107, file: !107, line: 656, type: !9, scopeLine: 656, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/pair.h", directory: "")
!108 = distinct !DILocation(line: 680, column: 10, scope: !109, inlinedAt: !110)
!109 = distinct !DISubprogram(name: "get<1UL, const int, int>", scope: !107, file: !107, line: 679, type: !9, scopeLine: 679, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = distinct !DILocation(line: 36, column: 24, scope: !73)
!111 = !DILocation(line: 36, column: 37, scope: !73)
!112 = !DILocation(line: 36, column: 41, scope: !73)
!113 = !DILocation(line: 36, column: 39, scope: !73)
!114 = !DILocation(line: 36, column: 34, scope: !73)
!115 = !DILocation(line: 198, column: 12, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "__tree_next_iter<std::__1::__tree_end_node<std::__1::__tree_node_base<void *> *> *, std::__1::__tree_node_base<void *> *>", scope: !76, file: !76, line: 196, type: !9, scopeLine: 196, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = distinct !DILocation(line: 834, column: 9, scope: !118, inlinedAt: !119)
!118 = distinct !DISubprogram(name: "operator++", scope: !76, file: !76, line: 832, type: !9, scopeLine: 832, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!119 = distinct !DILocation(line: 932, column: 5, scope: !120, inlinedAt: !121)
!120 = distinct !DISubprogram(name: "operator++", scope: !79, file: !79, line: 931, type: !9, scopeLine: 931, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!121 = distinct !DILocation(line: 36, column: 27, scope: !73)
!122 = !{!123, !82, i64 8}
!123 = !{!"_ZTSNSt3__116__tree_node_baseIPvEE", !124, i64 0, !82, i64 8, !82, i64 16, !125, i64 24}
!124 = !{!"_ZTSNSt3__115__tree_end_nodeIPNS_16__tree_node_baseIPvEEEE", !82, i64 0}
!125 = !{!"bool", !14, i64 0}
!126 = !DILocation(line: 198, column: 21, scope: !116, inlinedAt: !117)
!127 = !DILocation(line: 198, column: 7, scope: !116, inlinedAt: !117)
!128 = !DILocation(line: 170, column: 15, scope: !129, inlinedAt: !130)
!129 = distinct !DISubprogram(name: "__tree_min<std::__1::__tree_node_base<void *> *>", scope: !76, file: !76, line: 168, type: !9, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!130 = distinct !DILocation(line: 199, column: 37, scope: !116, inlinedAt: !117)
!131 = !{!124, !82, i64 0}
!132 = !DILocation(line: 170, column: 23, scope: !129, inlinedAt: !130)
!133 = !DILocation(line: 170, column: 3, scope: !129, inlinedAt: !130)
!134 = distinct !{!134, !133, !135, !24}
!135 = !DILocation(line: 171, column: 16, scope: !129, inlinedAt: !130)
!136 = !DILocation(line: 112, column: 22, scope: !137, inlinedAt: !138)
!137 = distinct !DISubprogram(name: "__tree_is_left_child<std::__1::__tree_node_base<void *> *>", scope: !76, file: !76, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = distinct !DILocation(line: 200, column: 11, scope: !116, inlinedAt: !117)
!139 = !{!123, !82, i64 16}
!140 = !DILocation(line: 112, column: 33, scope: !137, inlinedAt: !138)
!141 = !DILocation(line: 112, column: 14, scope: !137, inlinedAt: !138)
!142 = !DILocation(line: 200, column: 3, scope: !116, inlinedAt: !117)
!143 = distinct !{!143, !142, !144, !24}
!144 = !DILocation(line: 201, column: 32, scope: !116, inlinedAt: !117)
!145 = !DILocation(line: 0, scope: !116, inlinedAt: !117)
!146 = distinct !{!146, !147, !112}
!147 = !DILocation(line: 36, column: 3, scope: !73)
!148 = distinct !DISubprogram(name: "tuple_get_by_type", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = !DILocation(line: 1079, column: 54, scope: !150, inlinedAt: !151)
!150 = distinct !DISubprogram(name: "get<1UL, int, double, char>", scope: !54, file: !54, line: 1077, type: !9, scopeLine: 1077, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!151 = distinct !DILocation(line: 1139, column: 10, scope: !152, inlinedAt: !153)
!152 = distinct !DISubprogram(name: "get<double, int, double, char>", scope: !54, file: !54, line: 1138, type: !9, scopeLine: 1138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!153 = distinct !DILocation(line: 41, column: 10, scope: !148)
!154 = !DILocation(line: 41, column: 10, scope: !148)
!155 = !{!156, !156, i64 0}
!156 = !{!"double", !14, i64 0}
!157 = !DILocation(line: 41, column: 32, scope: !148)
!158 = !DILocation(line: 41, column: 30, scope: !148)
!159 = !DILocation(line: 1079, column: 54, scope: !160, inlinedAt: !161)
!160 = distinct !DISubprogram(name: "get<2UL, int, double, char>", scope: !54, file: !54, line: 1077, type: !9, scopeLine: 1077, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!161 = distinct !DILocation(line: 1139, column: 10, scope: !162, inlinedAt: !163)
!162 = distinct !DISubprogram(name: "get<char, int, double, char>", scope: !54, file: !54, line: 1138, type: !9, scopeLine: 1138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!163 = distinct !DILocation(line: 41, column: 51, scope: !148)
!164 = !DILocation(line: 41, column: 51, scope: !148)
!165 = !{!14, !14, i64 0}
!166 = !DILocation(line: 41, column: 49, scope: !148)
!167 = !DILocation(line: 41, column: 3, scope: !148)
