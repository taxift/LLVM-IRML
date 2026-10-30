; ModuleID = 't03_tmp_typelist.cpp'
source_filename = "t03_tmp_typelist.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z9fib_tableIJLj0ELj1ELj2ELj3ELj4ELj5ELj6ELj7ELj8ELj9ELj10ELj11ELj12ELj13ELj14ELj15EEE = comdat any

@_Z9fib_tableIJLj0ELj1ELj2ELj3ELj4ELj5ELj6ELj7ELj8ELj9ELj10ELj11ELj12ELj13ELj14ELj15EEE = linkonce_odr dso_local local_unnamed_addr constant [16 x i64] [i64 0, i64 1, i64 1, i64 2, i64 3, i64 5, i64 8, i64 13, i64 21, i64 34, i64 55, i64 89, i64 144, i64 233, i64 377, i64 610], comdat, align 16

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z14t03_fib_lookupj(i32 noundef %0) local_unnamed_addr #0 !dbg !8 {
  %2 = and i32 %0, 15, !dbg !11
  %3 = zext nneg i32 %2 to i64, !dbg !12
  %4 = getelementptr inbounds [16 x i64], ptr @_Z9fib_tableIJLj0ELj1ELj2ELj3ELj4ELj5ELj6ELj7ELj8ELj9ELj10ELj11ELj12ELj13ELj14ELj15EEE, i64 0, i64 %3, !dbg !12
  %5 = load i64, ptr %4, align 8, !dbg !12, !tbaa !13
  ret i64 %5, !dbg !17
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z15t03_scalar_sizej(i32 noundef %0) local_unnamed_addr #0 !dbg !18 {
  %2 = alloca [6 x i64], align 16
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %2) #2, !dbg !19
  store <4 x i64> <i64 1, i64 2, i64 4, i64 8>, ptr %2, align 16, !dbg !20
  %3 = getelementptr inbounds [6 x i64], ptr %2, i64 0, i64 4, !dbg !20
  store i64 4, ptr %3, align 16, !dbg !20
  %4 = getelementptr inbounds [6 x i64], ptr %2, i64 0, i64 5, !dbg !20
  store i64 8, ptr %4, align 8, !dbg !20
  %5 = urem i32 %0, 6, !dbg !21
  %6 = zext nneg i32 %5 to i64, !dbg !21
  %7 = getelementptr inbounds [6 x i64], ptr %2, i64 0, i64 %6, !dbg !22
  %8 = load i64, ptr %7, align 8, !dbg !22, !tbaa !13
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %2) #2, !dbg !23
  ret i64 %8, !dbg !24
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z13t03_constantsv() local_unnamed_addr #0 !dbg !25 {
  ret i64 2647520383696, !dbg !26
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t03_tmp_typelist.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "t03_fib_lookup", scope: !1, file: !1, line: 58, type: !9, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 59, column: 76, scope: !8)
!12 = !DILocation(line: 59, column: 10, scope: !8)
!13 = !{!14, !14, i64 0}
!14 = !{!"long", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C++ TBAA"}
!17 = !DILocation(line: 59, column: 3, scope: !8)
!18 = distinct !DISubprogram(name: "t03_scalar_size", scope: !1, file: !1, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = !DILocation(line: 63, column: 3, scope: !18)
!20 = !DILocation(line: 63, column: 25, scope: !18)
!21 = !DILocation(line: 66, column: 18, scope: !18)
!22 = !DILocation(line: 66, column: 10, scope: !18)
!23 = !DILocation(line: 67, column: 1, scope: !18)
!24 = !DILocation(line: 66, column: 3, scope: !18)
!25 = distinct !DISubprogram(name: "t03_constants", scope: !1, file: !1, line: 69, type: !9, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = !DILocation(line: 69, column: 33, scope: !25)
