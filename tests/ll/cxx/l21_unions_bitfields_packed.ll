; ModuleID = 'l21_unions_bitfields_packed.cpp'
source_filename = "l21_unions_bitfields_packed.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Flags = type { i16, i48 }
%struct.Header = type <{ i8, i32, i16, i64 }>
%struct.CacheLine = type { i32, [4 x i8], [56 x i8] }
%struct.Variant = type { i32, %union.anon }
%union.anon = type { double }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z14float_exponentf(float noundef %0) local_unnamed_addr #0 !dbg !8 {
  %2 = bitcast float %0 to i32, !dbg !11
  %3 = lshr i32 %2, 23, !dbg !11
  %4 = and i32 %3, 255, !dbg !11
  %5 = add nsw i32 %4, -127, !dbg !12
  ret i32 %5, !dbg !13
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @_Z9flip_signf(float noundef %0) local_unnamed_addr #0 !dbg !14 {
  %2 = fneg float %0, !dbg !15
  ret float %2, !dbg !16
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @_Z9set_flagsR5Flagsji(ptr nocapture noundef nonnull align 8 dereferenceable(16) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !17 {
  %4 = load i16, ptr %0, align 8, !dbg !18
  %5 = trunc i32 %1 to i16, !dbg !19
  %6 = shl i16 %5, 1, !dbg !19
  %7 = and i16 %6, 14, !dbg !19
  %8 = and i16 %4, -512, !dbg !19
  %9 = trunc i32 %2 to i16, !dbg !20
  %10 = shl i16 %9, 4, !dbg !20
  %11 = and i16 %10, 496, !dbg !20
  %12 = or disjoint i16 %7, %11, !dbg !20
  %13 = or disjoint i16 %12, %8, !dbg !20
  %14 = or disjoint i16 %13, 1, !dbg !20
  store i16 %14, ptr %0, align 8, !dbg !20
  %15 = getelementptr inbounds %struct.Flags, ptr %0, i64 0, i32 1, !dbg !21
  %16 = load i64, ptr %15, align 8, !dbg !22
  %17 = or i64 %16, 1099511627776, !dbg !22
  store i64 %17, ptr %15, align 8, !dbg !22
  ret void, !dbg !23
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z10read_levelRK5Flags(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0) local_unnamed_addr #2 !dbg !24 {
  %2 = load i16, ptr %0, align 8, !dbg !25
  %3 = shl i16 %2, 7, !dbg !25
  %4 = ashr i16 %3, 11, !dbg !25
  %5 = sext i16 %4 to i32, !dbg !25
  %6 = lshr i16 %2, 1, !dbg !26
  %7 = and i16 %6, 7, !dbg !26
  %8 = zext nneg i16 %7 to i32, !dbg !26
  %9 = add nsw i32 %5, %8, !dbg !27
  ret i32 %9, !dbg !28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i64 @_Z7bump_idR5Flags(ptr nocapture noundef nonnull align 8 dereferenceable(16) %0) local_unnamed_addr #1 !dbg !29 {
  %2 = getelementptr inbounds %struct.Flags, ptr %0, i64 0, i32 1, !dbg !30
  %3 = load i64, ptr %2, align 8, !dbg !31
  %4 = add i64 %3, 1, !dbg !31
  %5 = and i64 %4, 1099511627775, !dbg !31
  %6 = and i64 %3, -1099511627776, !dbg !31
  %7 = or disjoint i64 %5, %6, !dbg !31
  store i64 %7, ptr %2, align 8, !dbg !31
  ret i64 %5, !dbg !32
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z13header_lengthPK6Header(ptr nocapture noundef readonly %0) local_unnamed_addr #2 !dbg !33 {
  %2 = getelementptr inbounds %struct.Header, ptr %0, i64 0, i32 1, !dbg !34
  %3 = load i32, ptr %2, align 1, !dbg !34, !tbaa !35
  ret i32 %3, !dbg !42
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @_Z12write_headerP6Headerm(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #1 !dbg !43 {
  %3 = getelementptr inbounds %struct.Header, ptr %0, i64 0, i32 3, !dbg !44
  store i64 %1, ptr %3, align 1, !dbg !45, !tbaa !46
  %4 = getelementptr inbounds %struct.Header, ptr %0, i64 0, i32 2, !dbg !47
  %5 = load i16, ptr %4, align 1, !dbg !48, !tbaa !49
  %6 = or i16 %5, 1, !dbg !48
  store i16 %6, ptr %4, align 1, !dbg !48, !tbaa !49
  ret void, !dbg !50
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @_Z11sum_offsetsPK6Headeri(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #2 !dbg !51 {
  %3 = icmp sgt i32 %1, 0, !dbg !52
  br i1 %3, label %4, label %25, !dbg !53

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !52
  %6 = icmp ult i32 %1, 4, !dbg !53
  br i1 %6, label %22, label %7, !dbg !53

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483644, !dbg !53
  br label %9, !dbg !53

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %16, %9 ], !dbg !54
  %11 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %7 ], [ %17, %9 ]
  %12 = phi <4 x i64> [ zeroinitializer, %7 ], [ %15, %9 ]
  %13 = getelementptr inbounds %struct.Header, ptr %0, <4 x i64> %11, i32 3, !dbg !53
  %14 = tail call <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr> %13, i32 1, <4 x i1> <i1 true, i1 true, i1 true, i1 true>, <4 x i64> poison), !dbg !55, !tbaa !46
  %15 = add <4 x i64> %14, %12, !dbg !56
  %16 = add nuw i64 %10, 4, !dbg !54
  %17 = add <4 x i64> %11, <i64 4, i64 4, i64 4, i64 4>
  %18 = icmp eq i64 %16, %8, !dbg !54
  br i1 %18, label %19, label %9, !dbg !54, !llvm.loop !57

19:                                               ; preds = %9
  %20 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %15), !dbg !53
  %21 = icmp eq i64 %8, %5, !dbg !53
  br i1 %21, label %25, label %22, !dbg !53

22:                                               ; preds = %4, %19
  %23 = phi i64 [ 0, %4 ], [ %8, %19 ]
  %24 = phi i64 [ 0, %4 ], [ %20, %19 ]
  br label %27, !dbg !53

25:                                               ; preds = %27, %19, %2
  %26 = phi i64 [ 0, %2 ], [ %20, %19 ], [ %32, %27 ], !dbg !61
  ret i64 %26, !dbg !62

27:                                               ; preds = %22, %27
  %28 = phi i64 [ %33, %27 ], [ %23, %22 ]
  %29 = phi i64 [ %32, %27 ], [ %24, %22 ]
  %30 = getelementptr inbounds %struct.Header, ptr %0, i64 %28, i32 3, !dbg !55
  %31 = load i64, ptr %30, align 1, !dbg !55, !tbaa !46
  %32 = add i64 %31, %29, !dbg !56
  %33 = add nuw nsw i64 %28, 1, !dbg !54
  %34 = icmp eq i64 %33, %5, !dbg !52
  br i1 %34, label %25, label %27, !dbg !53, !llvm.loop !63
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z5sizesv() local_unnamed_addr #0 !dbg !64 {
  ret i32 641647, !dbg !65
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z10bump_linesP9CacheLinei(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !66 {
  %3 = icmp sgt i32 %1, 0, !dbg !67
  br i1 %3, label %4, label %22, !dbg !68

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !67
  %6 = icmp ult i32 %1, 8, !dbg !68
  br i1 %6, label %20, label %7, !dbg !68

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640, !dbg !68
  br label %9, !dbg !68

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ], !dbg !69
  %11 = phi <8 x i64> [ <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, %7 ], [ %16, %9 ]
  %12 = getelementptr inbounds %struct.CacheLine, ptr %0, <8 x i64> %11, !dbg !68
  %13 = tail call <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr> %12, i32 64, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x i32> poison), !dbg !70, !tbaa !71
  %14 = add nsw <8 x i32> %13, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !70
  tail call void @llvm.masked.scatter.v8i32.v8p0(<8 x i32> %14, <8 x ptr> %12, i32 64, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>), !dbg !70, !tbaa !71
  %15 = add nuw i64 %10, 8, !dbg !69
  %16 = add <8 x i64> %11, <i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8>
  %17 = icmp eq i64 %15, %8, !dbg !69
  br i1 %17, label %18, label %9, !dbg !69, !llvm.loop !73

18:                                               ; preds = %9
  %19 = icmp eq i64 %8, %5, !dbg !68
  br i1 %19, label %22, label %20, !dbg !68

20:                                               ; preds = %4, %18
  %21 = phi i64 [ 0, %4 ], [ %8, %18 ]
  br label %23, !dbg !68

22:                                               ; preds = %23, %18, %2
  ret void, !dbg !74

23:                                               ; preds = %20, %23
  %24 = phi i64 [ %28, %23 ], [ %21, %20 ]
  %25 = getelementptr inbounds %struct.CacheLine, ptr %0, i64 %24, !dbg !75
  %26 = load i32, ptr %25, align 64, !dbg !70, !tbaa !71
  %27 = add nsw i32 %26, 1, !dbg !70
  store i32 %27, ptr %25, align 64, !dbg !70, !tbaa !71
  %28 = add nuw nsw i64 %24, 1, !dbg !69
  %29 = icmp eq i64 %28, %5, !dbg !67
  br i1 %29, label %22, label %23, !dbg !68, !llvm.loop !76
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef double @_Z13variant_valueRK7Variant(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0) local_unnamed_addr #4 !dbg !77 {
  %2 = load i32, ptr %0, align 8, !dbg !78, !tbaa !79
  %3 = getelementptr inbounds %struct.Variant, ptr %0, i64 0, i32 1, !dbg !81
  switch i32 %2, label %9 [
    i32 0, label %4
    i32 1, label %7
  ], !dbg !82

4:                                                ; preds = %1
  %5 = load i32, ptr %3, align 8, !dbg !83, !tbaa !84
  %6 = sitofp i32 %5 to double, !dbg !85
  br label %13, !dbg !82

7:                                                ; preds = %1
  %8 = load double, ptr %3, align 8, !dbg !86, !tbaa !84
  br label %13, !dbg !87

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8, !dbg !88, !tbaa !84
  %11 = load i8, ptr %10, align 1, !dbg !89, !tbaa !84
  %12 = sitofp i8 %11 to double, !dbg !89
  br label %13, !dbg !87

13:                                               ; preds = %7, %9, %4
  %14 = phi double [ %6, %4 ], [ %8, %7 ], [ %12, %9 ], !dbg !82
  ret double %14, !dbg !90
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr>, i32 immarg, <4 x i1>, <4 x i64>) #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <8 x i32> @llvm.masked.gather.v8i32.v8p0(<8 x ptr>, i32 immarg, <8 x i1>, <8 x i32>) #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(write)
declare void @llvm.masked.scatter.v8i32.v8p0(<8 x i32>, <8 x ptr>, i32 immarg, <8 x i1>) #7

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(read) }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(write) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l21_unions_bitfields_packed.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "float_exponent", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 34, column: 73, scope: !8)
!12 = !DILocation(line: 34, column: 82, scope: !8)
!13 = !DILocation(line: 34, column: 53, scope: !8)
!14 = distinct !DISubprogram(name: "flip_sign", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!15 = !DILocation(line: 35, column: 54, scope: !14)
!16 = !DILocation(line: 35, column: 70, scope: !14)
!17 = distinct !DISubprogram(name: "set_flags", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = !DILocation(line: 36, column: 62, scope: !17)
!19 = !DILocation(line: 36, column: 74, scope: !17)
!20 = !DILocation(line: 36, column: 90, scope: !17)
!21 = !DILocation(line: 36, column: 101, scope: !17)
!22 = !DILocation(line: 36, column: 109, scope: !17)
!23 = !DILocation(line: 36, column: 117, scope: !17)
!24 = distinct !DISubprogram(name: "read_level", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DILocation(line: 37, column: 43, scope: !24)
!26 = !DILocation(line: 37, column: 58, scope: !24)
!27 = !DILocation(line: 37, column: 49, scope: !24)
!28 = !DILocation(line: 37, column: 34, scope: !24)
!29 = distinct !DISubprogram(name: "bump_id", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DILocation(line: 38, column: 51, scope: !29)
!31 = !DILocation(line: 38, column: 47, scope: !29)
!32 = !DILocation(line: 38, column: 40, scope: !29)
!33 = distinct !DISubprogram(name: "header_length", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 39, column: 53, scope: !33)
!35 = !{!36, !39, i64 1}
!36 = !{!"_ZTS6Header", !37, i64 0, !39, i64 1, !40, i64 5, !41, i64 7}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{!"int", !37, i64 0}
!40 = !{!"short", !37, i64 0}
!41 = !{!"long", !37, i64 0}
!42 = !DILocation(line: 39, column: 43, scope: !33)
!43 = distinct !DISubprogram(name: "write_header", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = !DILocation(line: 40, column: 49, scope: !43)
!45 = !DILocation(line: 40, column: 56, scope: !43)
!46 = !{!36, !41, i64 7}
!47 = !DILocation(line: 40, column: 66, scope: !43)
!48 = !DILocation(line: 40, column: 72, scope: !43)
!49 = !{!36, !40, i64 5}
!50 = !DILocation(line: 40, column: 78, scope: !43)
!51 = distinct !DISubprogram(name: "sum_offsets", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DILocation(line: 41, column: 82, scope: !51)
!53 = !DILocation(line: 41, column: 64, scope: !51)
!54 = !DILocation(line: 41, column: 87, scope: !51)
!55 = !DILocation(line: 41, column: 102, scope: !51)
!56 = !DILocation(line: 41, column: 94, scope: !51)
!57 = distinct !{!57, !53, !55, !58, !59, !60}
!58 = !{!"llvm.loop.mustprogress"}
!59 = !{!"llvm.loop.isvectorized", i32 1}
!60 = !{!"llvm.loop.unroll.runtime.disable"}
!61 = !DILocation(line: 41, scope: !51)
!62 = !DILocation(line: 41, column: 110, scope: !51)
!63 = distinct !{!63, !53, !55, !58, !60, !59}
!64 = distinct !DISubprogram(name: "sizes", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = !DILocation(line: 42, column: 15, scope: !64)
!66 = distinct !DISubprogram(name: "bump_lines", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = !DILocation(line: 43, column: 58, scope: !66)
!68 = !DILocation(line: 43, column: 40, scope: !66)
!69 = !DILocation(line: 43, column: 63, scope: !66)
!70 = !DILocation(line: 43, column: 80, scope: !66)
!71 = !{!72, !39, i64 0}
!72 = !{!"_ZTS9CacheLine", !39, i64 0, !37, i64 4}
!73 = distinct !{!73, !68, !70, !58, !59, !60}
!74 = !DILocation(line: 43, column: 84, scope: !66)
!75 = !DILocation(line: 43, column: 68, scope: !66)
!76 = distinct !{!76, !68, !70, !58, !60, !59}
!77 = distinct !DISubprogram(name: "variant_value", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!78 = !DILocation(line: 44, column: 51, scope: !77)
!79 = !{!80, !39, i64 0}
!80 = !{!"_ZTS7Variant", !39, i64 0, !37, i64 8}
!81 = !DILocation(line: 44, scope: !77)
!82 = !DILocation(line: 44, column: 49, scope: !77)
!83 = !DILocation(line: 44, column: 65, scope: !77)
!84 = !{!37, !37, i64 0}
!85 = !DILocation(line: 44, column: 63, scope: !77)
!86 = !DILocation(line: 44, column: 85, scope: !77)
!87 = !DILocation(line: 44, column: 69, scope: !77)
!88 = !DILocation(line: 44, column: 99, scope: !77)
!89 = !DILocation(line: 44, column: 97, scope: !77)
!90 = !DILocation(line: 44, column: 42, scope: !77)
