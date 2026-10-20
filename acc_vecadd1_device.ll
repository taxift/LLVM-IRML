; ModuleID = 'acc_vecadd1_device.cpp'
source_filename = "acc_vecadd1_device.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%class.bm2 = type { double }
%class.bm1 = type { double }

; Function Attrs: mustprogress uwtable
define dso_local void @_Z12main_kernel0P6globalIdES1_S1_(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = alloca [1 x double], align 8
  %5 = alloca [512 x %class.bm2], align 16
  %6 = alloca [64 x %class.bm1], align 16
  %7 = alloca [1 x double], align 8
  %8 = alloca [512 x %class.bm2], align 16
  %9 = alloca [64 x %class.bm1], align 16
  %10 = alloca [1 x double], align 8
  %11 = alloca [512 x %class.bm2], align 16
  %12 = alloca [64 x %class.bm1], align 16
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #3, !dbg !11
  call void @llvm.lifetime.start.p0(i64 4096, ptr nonnull %5) #3, !dbg !12
  call void @llvm.lifetime.start.p0(i64 512, ptr nonnull %6) #3, !dbg !13
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %7) #3, !dbg !14
  call void @llvm.lifetime.start.p0(i64 4096, ptr nonnull %8) #3, !dbg !15
  call void @llvm.lifetime.start.p0(i64 512, ptr nonnull %9) #3, !dbg !16
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %10) #3, !dbg !17
  call void @llvm.lifetime.start.p0(i64 4096, ptr nonnull %11) #3, !dbg !18
  call void @llvm.lifetime.start.p0(i64 512, ptr nonnull %12) #3, !dbg !19
  call void @_Z10distributeIP3bm1IdEP3bm2IdEP6globalIdEEvT_T0_T1_i(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef %0, i32 noundef 1), !dbg !20
  call void @_Z13distribute_peIPdP3bm1IdEEvT_T0_i(ptr noundef nonnull %4, ptr noundef nonnull %6, i32 noundef 1), !dbg !21
  call void @_Z10distributeIP3bm1IdEP3bm2IdEP6globalIdEEvT_T0_T1_i(ptr noundef nonnull %9, ptr noundef nonnull %8, ptr noundef %1, i32 noundef 1), !dbg !22
  call void @_Z13distribute_peIPdP3bm1IdEEvT_T0_i(ptr noundef nonnull %7, ptr noundef nonnull %9, i32 noundef 1), !dbg !23
  call void @_Z10distributeIP3bm1IdEP3bm2IdEP6globalIdEEvT_T0_T1_i(ptr noundef nonnull %12, ptr noundef nonnull %11, ptr noundef %2, i32 noundef 1), !dbg !24
  call void @_Z13distribute_peIPdP3bm1IdEEvT_T0_i(ptr noundef nonnull %10, ptr noundef nonnull %12, i32 noundef 1), !dbg !25
  %13 = load double, ptr %7, align 8, !dbg !26, !tbaa !27
  %14 = load double, ptr %10, align 8, !dbg !31, !tbaa !27
  %15 = fadd double %13, %14, !dbg !32
  store double %15, ptr %4, align 8, !dbg !33, !tbaa !27
  call void @_Z10collect_peIP3bm1IdEPdEvT_T0_i(ptr noundef nonnull %6, ptr noundef nonnull %4, i32 noundef 1), !dbg !34
  call void @_Z7collectIP6globalIdEP3bm2IdEP3bm1IdEEvT_T0_T1_i(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull %6, i32 noundef 1), !dbg !35
  call void @_Z10collect_peIP3bm1IdEPdEvT_T0_i(ptr noundef nonnull %9, ptr noundef nonnull %7, i32 noundef 1), !dbg !36
  call void @_Z7collectIP6globalIdEP3bm2IdEP3bm1IdEEvT_T0_T1_i(ptr noundef %1, ptr noundef nonnull %8, ptr noundef nonnull %9, i32 noundef 1), !dbg !37
  call void @_Z10collect_peIP3bm1IdEPdEvT_T0_i(ptr noundef nonnull %12, ptr noundef nonnull %10, i32 noundef 1), !dbg !38
  call void @_Z7collectIP6globalIdEP3bm2IdEP3bm1IdEEvT_T0_T1_i(ptr noundef %2, ptr noundef nonnull %11, ptr noundef nonnull %12, i32 noundef 1), !dbg !39
  call void @llvm.lifetime.end.p0(i64 512, ptr nonnull %12) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 4096, ptr nonnull %11) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %10) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 512, ptr nonnull %9) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 4096, ptr nonnull %8) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %7) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 512, ptr nonnull %6) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 4096, ptr nonnull %5) #3, !dbg !40
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #3, !dbg !40
  ret void, !dbg !40
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare void @_Z10distributeIP3bm1IdEP3bm2IdEP6globalIdEEvT_T0_T1_i(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

declare void @_Z13distribute_peIPdP3bm1IdEEvT_T0_i(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

declare void @_Z10collect_peIP3bm1IdEPdEvT_T0_i(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

declare void @_Z7collectIP6globalIdEP3bm2IdEP3bm1IdEEvT_T0_T1_i(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "acc_vecadd1_device.cpp", directory: "/home/MNCL-tuna/")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "main_kernel0", scope: !1, file: !1, line: 3, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 9, column: 6, scope: !8)
!12 = !DILocation(line: 10, column: 5, scope: !8)
!13 = !DILocation(line: 11, column: 5, scope: !8)
!14 = !DILocation(line: 12, column: 6, scope: !8)
!15 = !DILocation(line: 13, column: 5, scope: !8)
!16 = !DILocation(line: 14, column: 5, scope: !8)
!17 = !DILocation(line: 15, column: 6, scope: !8)
!18 = !DILocation(line: 16, column: 5, scope: !8)
!19 = !DILocation(line: 17, column: 5, scope: !8)
!20 = !DILocation(line: 21, column: 5, scope: !8)
!21 = !DILocation(line: 22, column: 5, scope: !8)
!22 = !DILocation(line: 23, column: 5, scope: !8)
!23 = !DILocation(line: 24, column: 5, scope: !8)
!24 = !DILocation(line: 25, column: 5, scope: !8)
!25 = !DILocation(line: 26, column: 5, scope: !8)
!26 = !DILocation(line: 29, column: 21, scope: !8)
!27 = !{!28, !28, i64 0}
!28 = !{!"double", !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !DILocation(line: 29, column: 33, scope: !8)
!32 = !DILocation(line: 29, column: 31, scope: !8)
!33 = !DILocation(line: 29, column: 19, scope: !8)
!34 = !DILocation(line: 32, column: 5, scope: !8)
!35 = !DILocation(line: 33, column: 5, scope: !8)
!36 = !DILocation(line: 34, column: 5, scope: !8)
!37 = !DILocation(line: 35, column: 5, scope: !8)
!38 = !DILocation(line: 36, column: 5, scope: !8)
!39 = !DILocation(line: 37, column: 5, scope: !8)
!40 = !DILocation(line: 38, column: 1, scope: !8)
