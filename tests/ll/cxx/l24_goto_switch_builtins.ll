; ModuleID = 'l24_goto_switch_builtins.cpp'
source_filename = "l24_goto_switch_builtins.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@_ZZ9interpretPKhiE8dispatch = internal unnamed_addr constant [4 x ptr] [ptr blockaddress(@_Z9interpretPKhi, %4), ptr blockaddress(@_Z9interpretPKhi, %12), ptr blockaddress(@_Z9interpretPKhi, %15), ptr blockaddress(@_Z9interpretPKhi, %18)], align 16
@mmio_reg = dso_local global i32 0, align 4
@switch.table._Z12dense_switchi = private unnamed_addr constant [8 x i32] [i32 11, i32 23, i32 37, i32 41, i32 59, i32 61, i32 79, i32 83], align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z9interpretPKhi(ptr nocapture noundef readonly %0, i32 noundef %1) #0 !dbg !8 {
  %3 = icmp slt i32 %1, 1, !dbg !11
  br i1 %3, label %18, label %20, !dbg !11

4:                                                ; preds = %20
  %5 = add nsw i32 %21, 1, !dbg !12
  %6 = icmp slt i32 %22, %1, !dbg !13
  br i1 %6, label %7, label %18, !dbg !13

7:                                                ; preds = %4, %15, %12
  %8 = phi i32 [ %13, %12 ], [ %16, %15 ], [ %5, %4 ]
  %9 = zext nneg i32 %22 to i64, !dbg !14
  %10 = getelementptr inbounds i8, ptr %0, i64 %9, !dbg !14
  %11 = add nuw nsw i32 %22, 1, !dbg !14
  br label %20, !dbg !14

12:                                               ; preds = %20
  %13 = add nsw i32 %21, -1, !dbg !15
  %14 = icmp slt i32 %22, %1, !dbg !16
  br i1 %14, label %7, label %18, !dbg !16

15:                                               ; preds = %20
  %16 = shl nsw i32 %21, 1, !dbg !17
  %17 = icmp slt i32 %22, %1, !dbg !18
  br i1 %17, label %7, label %18, !dbg !18

18:                                               ; preds = %20, %15, %12, %4, %2
  %19 = phi i32 [ 0, %2 ], [ %5, %4 ], [ %13, %12 ], [ %16, %15 ], [ %21, %20 ], !dbg !14
  ret i32 %19, !dbg !19

20:                                               ; preds = %2, %7
  %21 = phi i32 [ %8, %7 ], [ 0, %2 ], !dbg !14
  %22 = phi i32 [ %11, %7 ], [ 1, %2 ], !dbg !14
  %23 = phi ptr [ %10, %7 ], [ %0, %2 ]
  %24 = load i8, ptr %23, align 1, !dbg !14, !tbaa !20
  %25 = and i8 %24, 3, !dbg !14
  %26 = zext nneg i8 %25 to i64
  %27 = getelementptr inbounds [4 x ptr], ptr @_ZZ9interpretPKhiE8dispatch, i64 0, i64 %26, !dbg !14
  %28 = load ptr, ptr %27, align 8, !dbg !14, !tbaa !23
  indirectbr ptr %28, [label %4, label %12, label %15, label %18]
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z10plain_gotoi(i32 noundef %0) local_unnamed_addr #1 !dbg !25 {
  %2 = icmp sgt i32 %0, 0, !dbg !26
  br i1 %2, label %3, label %21, !dbg !27

3:                                                ; preds = %1
  %4 = add nsw i32 %0, -1, !dbg !27
  %5 = zext nneg i32 %4 to i33, !dbg !27
  %6 = add nsw i32 %0, -2, !dbg !27
  %7 = zext i32 %6 to i33, !dbg !27
  %8 = mul i33 %5, %7, !dbg !27
  %9 = add nsw i32 %0, -3, !dbg !27
  %10 = zext i32 %9 to i33, !dbg !27
  %11 = mul i33 %8, %10, !dbg !27
  %12 = lshr i33 %11, 1, !dbg !27
  %13 = trunc i33 %12 to i32, !dbg !27
  %14 = mul i32 %13, 1431655766, !dbg !27
  %15 = add i32 %14, %0, !dbg !27
  %16 = lshr i33 %8, 1, !dbg !27
  %17 = trunc i33 %16 to i32, !dbg !27
  %18 = mul i32 %17, 3, !dbg !27
  %19 = add i32 %15, %18, !dbg !27
  %20 = add i32 %19, -1, !dbg !27
  br label %21, !dbg !28

21:                                               ; preds = %3, %1
  %22 = phi i32 [ 0, %1 ], [ %20, %3 ], !dbg !29
  ret i32 %22, !dbg !28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z12dense_switchi(i32 noundef %0) local_unnamed_addr #1 !dbg !30 {
  %2 = icmp ult i32 %0, 8, !dbg !31
  br i1 %2, label %3, label %7, !dbg !31

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !31
  %5 = getelementptr inbounds [8 x i32], ptr @switch.table._Z12dense_switchi, i64 0, i64 %4, !dbg !31
  %6 = load i32, ptr %5, align 4, !dbg !31
  br label %7, !dbg !31

7:                                                ; preds = %1, %3
  %8 = phi i32 [ %6, %3 ], [ -1, %1 ], !dbg !32
  ret i32 %8, !dbg !33
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z11call_switchi(i32 noundef %0) local_unnamed_addr #2 !dbg !34 {
  switch i32 %0, label %7 [
    i32 10, label %8
    i32 11, label %2
    i32 12, label %3
    i32 13, label %4
    i32 15, label %5
    i32 1000, label %6
  ], !dbg !35

2:                                                ; preds = %1
  br label %8, !dbg !36

3:                                                ; preds = %1
  tail call void @do_work(i32 noundef 3), !dbg !37
  br label %4, !dbg !37

4:                                                ; preds = %1, %3
  br label %8, !dbg !38

5:                                                ; preds = %1
  br label %8, !dbg !39

6:                                                ; preds = %1
  br label %8, !dbg !40

7:                                                ; preds = %1
  br label %8, !dbg !41

8:                                                ; preds = %1, %7, %6, %5, %4, %2
  %9 = phi i32 [ 0, %7 ], [ 6, %6 ], [ 5, %5 ], [ 4, %4 ], [ 2, %2 ], [ 1, %1 ]
  tail call void @do_work(i32 noundef %9), !dbg !42
  ret void, !dbg !43
}

declare void @do_work(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree norecurse nounwind memory(readwrite, argmem: none) uwtable
define dso_local void @_Z11poll_devicei(i32 noundef %0) local_unnamed_addr #4 !dbg !44 {
  %2 = icmp sgt i32 %0, 0, !dbg !45
  br i1 %2, label %3, label %17, !dbg !46

3:                                                ; preds = %1
  %4 = and i32 %0, 7, !dbg !46
  %5 = icmp ult i32 %0, 8, !dbg !46
  br i1 %5, label %8, label %6, !dbg !46

6:                                                ; preds = %3
  %7 = and i32 %0, 2147483640, !dbg !46
  br label %18, !dbg !46

8:                                                ; preds = %18, %3
  %9 = phi i32 [ 0, %3 ], [ %28, %18 ]
  %10 = icmp eq i32 %4, 0, !dbg !46
  br i1 %10, label %17, label %11, !dbg !46

11:                                               ; preds = %8, %11
  %12 = phi i32 [ %14, %11 ], [ %9, %8 ]
  %13 = phi i32 [ %15, %11 ], [ 0, %8 ]
  store volatile i32 %12, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %14 = add nuw nsw i32 %12, 1, !dbg !50
  %15 = add i32 %13, 1, !dbg !46
  %16 = icmp eq i32 %15, %4, !dbg !46
  br i1 %16, label %17, label %11, !dbg !46, !llvm.loop !51

17:                                               ; preds = %8, %11, %1
  ret void, !dbg !53

18:                                               ; preds = %18, %6
  %19 = phi i32 [ 0, %6 ], [ %28, %18 ]
  %20 = phi i32 [ 0, %6 ], [ %29, %18 ]
  store volatile i32 %19, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %21 = or disjoint i32 %19, 1, !dbg !50
  store volatile i32 %21, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %22 = or disjoint i32 %19, 2, !dbg !50
  store volatile i32 %22, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %23 = or disjoint i32 %19, 3, !dbg !50
  store volatile i32 %23, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %24 = or disjoint i32 %19, 4, !dbg !50
  store volatile i32 %24, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %25 = or disjoint i32 %19, 5, !dbg !50
  store volatile i32 %25, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %26 = or disjoint i32 %19, 6, !dbg !50
  store volatile i32 %26, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %27 = or disjoint i32 %19, 7, !dbg !50
  store volatile i32 %27, ptr @mmio_reg, align 4, !dbg !47, !tbaa !48
  %28 = add nuw nsw i32 %19, 8, !dbg !50
  %29 = add i32 %20, 8, !dbg !46
  %30 = icmp eq i32 %29, %7, !dbg !46
  br i1 %30, label %8, label %18, !dbg !46, !llvm.loop !54
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none) uwtable
define dso_local noundef i32 @_Z10read_twicev() local_unnamed_addr #5 !dbg !57 {
  %1 = load volatile i32, ptr @mmio_reg, align 4, !dbg !58, !tbaa !48
  %2 = load volatile i32, ptr @mmio_reg, align 4, !dbg !59, !tbaa !48
  %3 = add nsw i32 %2, %1, !dbg !60
  ret i32 %3, !dbg !61
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z11likely_pathi(i32 noundef %0) local_unnamed_addr #1 !dbg !62 {
  %2 = icmp sgt i32 %0, 0, !dbg !63
  br i1 %2, label %3, label %5, !dbg !64, !prof !65

3:                                                ; preds = %1
  %4 = shl nuw nsw i32 %0, 1, !dbg !66
  br label %9, !dbg !67

5:                                                ; preds = %1
  %6 = icmp slt i32 %0, -100, !dbg !68
  %7 = sub nsw i32 0, %0
  %8 = select i1 %6, i32 0, i32 %7, !dbg !69, !prof !70
  br label %9, !dbg !69

9:                                                ; preds = %5, %3
  %10 = phi i32 [ %4, %3 ], [ %8, %5 ], !dbg !71
  ret i32 %10, !dbg !72
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(inaccessiblemem: write) uwtable
define dso_local noundef i32 @_Z10assume_divii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !73 {
  %3 = icmp sgt i32 %1, 0, !dbg !74
  tail call void @llvm.assume(i1 %3), !dbg !75
  %4 = sdiv i32 %0, %1, !dbg !76
  ret i32 %4, !dbg !77
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z18unreachable_switchi(i32 noundef %0) local_unnamed_addr #1 !dbg !78 {
  %2 = shl i32 %0, 2, !dbg !79
  %3 = and i32 %2, 12, !dbg !79
  %4 = add nuw nsw i32 %3, 5, !dbg !79
  ret i32 %4, !dbg !80
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nounwind memory(readwrite, argmem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(inaccessiblemem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l24_goto_switch_builtins.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "interpret", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 3, scope: !8)
!12 = !DILocation(line: 7, column: 9, scope: !8)
!13 = !DILocation(line: 7, column: 16, scope: !8)
!14 = !DILocation(line: 0, scope: !8)
!15 = !DILocation(line: 8, column: 9, scope: !8)
!16 = !DILocation(line: 8, column: 16, scope: !8)
!17 = !DILocation(line: 9, column: 13, scope: !8)
!18 = !DILocation(line: 9, column: 19, scope: !8)
!19 = !DILocation(line: 12, column: 1, scope: !8)
!20 = !{!21, !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !{!24, !24, i64 0}
!24 = !{!"any pointer", !21, i64 0}
!25 = distinct !DISubprogram(name: "plain_goto", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = !DILocation(line: 17, column: 9, scope: !25)
!27 = !DILocation(line: 17, column: 7, scope: !25)
!28 = !DILocation(line: 22, column: 3, scope: !25)
!29 = !DILocation(line: 0, scope: !25)
!30 = distinct !DISubprogram(name: "dense_switch", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 26, column: 3, scope: !30)
!32 = !DILocation(line: 0, scope: !30)
!33 = !DILocation(line: 31, column: 1, scope: !30)
!34 = distinct !DISubprogram(name: "call_switch", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 35, column: 3, scope: !34)
!36 = !DILocation(line: 36, column: 52, scope: !34)
!37 = !DILocation(line: 36, column: 68, scope: !34)
!38 = !DILocation(line: 38, column: 24, scope: !34)
!39 = !DILocation(line: 38, column: 52, scope: !34)
!40 = !DILocation(line: 38, column: 82, scope: !34)
!41 = !DILocation(line: 40, column: 3, scope: !34)
!42 = !DILocation(line: 0, scope: !34)
!43 = !DILocation(line: 41, column: 1, scope: !34)
!44 = distinct !DISubprogram(name: "poll_device", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = !DILocation(line: 44, column: 45, scope: !44)
!46 = !DILocation(line: 44, column: 27, scope: !44)
!47 = !DILocation(line: 44, column: 64, scope: !44)
!48 = !{!49, !49, i64 0}
!49 = !{!"int", !21, i64 0}
!50 = !DILocation(line: 44, column: 50, scope: !44)
!51 = distinct !{!51, !52}
!52 = !{!"llvm.loop.unroll.disable"}
!53 = !DILocation(line: 44, column: 69, scope: !44)
!54 = distinct !{!54, !46, !55, !56}
!55 = !DILocation(line: 44, column: 66, scope: !44)
!56 = !{!"llvm.loop.mustprogress"}
!57 = distinct !DISubprogram(name: "read_twice", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = !DILocation(line: 45, column: 27, scope: !57)
!59 = !DILocation(line: 45, column: 38, scope: !57)
!60 = !DILocation(line: 45, column: 36, scope: !57)
!61 = !DILocation(line: 45, column: 20, scope: !57)
!62 = distinct !DISubprogram(name: "likely_path", scope: !1, file: !1, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 48, column: 26, scope: !62)
!64 = !DILocation(line: 48, column: 7, scope: !62)
!65 = !{!"branch_weights", i32 2000, i32 1}
!66 = !DILocation(line: 48, column: 44, scope: !62)
!67 = !DILocation(line: 48, column: 35, scope: !62)
!68 = !DILocation(line: 49, column: 9, scope: !62)
!69 = !DILocation(line: 49, column: 7, scope: !62)
!70 = !{!"branch_weights", i32 1, i32 2000}
!71 = !DILocation(line: 0, scope: !62)
!72 = !DILocation(line: 51, column: 1, scope: !62)
!73 = distinct !DISubprogram(name: "assume_div", scope: !1, file: !1, line: 53, type: !9, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!74 = !DILocation(line: 53, column: 51, scope: !73)
!75 = !DILocation(line: 53, column: 32, scope: !73)
!76 = !DILocation(line: 53, column: 66, scope: !73)
!77 = !DILocation(line: 53, column: 57, scope: !73)
!78 = distinct !DISubprogram(name: "unreachable_switch", scope: !1, file: !1, line: 55, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = !DILocation(line: 56, column: 3, scope: !78)
!80 = !DILocation(line: 60, column: 1, scope: !78)
