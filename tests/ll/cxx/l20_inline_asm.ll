; ModuleID = 'l20_inline_asm.cpp'
source_filename = "l20_inline_asm.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i64 @_Z9rdtsc_valv() local_unnamed_addr #0 !dbg !8 {
  %1 = tail call { i32, i32 } asm sideeffect "rdtsc", "={ax},={dx},~{dirflag},~{fpsr},~{flags}"() #4, !dbg !11, !srcloc !12
  %2 = extractvalue { i32, i32 } %1, 0, !dbg !11
  %3 = extractvalue { i32, i32 } %1, 1, !dbg !11
  %4 = zext i32 %3 to i64, !dbg !13
  %5 = shl nuw i64 %4, 32, !dbg !14
  %6 = zext i32 %2 to i64, !dbg !15
  %7 = or disjoint i64 %5, %6, !dbg !16
  ret i64 %7, !dbg !17
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z7add_asmii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !18 {
  %3 = tail call i32 asm "leal ($1,$2), $0", "=r,r,r,~{dirflag},~{fpsr},~{flags}"(i32 %0, i32 %1) #5, !dbg !19, !srcloc !20
  ret i32 %3, !dbg !21
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z9bswap_asmj(i32 noundef %0) local_unnamed_addr #1 !dbg !22 {
  %2 = tail call i32 asm "bswap $0", "=r,0,~{dirflag},~{fpsr},~{flags}"(i32 %0) #5, !dbg !23, !srcloc !24
  ret i32 %2, !dbg !25
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z9cpuid_asmjPj(i32 noundef %0, ptr nocapture noundef writeonly %1) local_unnamed_addr #0 !dbg !26 {
  %3 = getelementptr inbounds i32, ptr %1, i64 1, !dbg !27
  %4 = getelementptr inbounds i32, ptr %1, i64 2, !dbg !28
  %5 = getelementptr inbounds i32, ptr %1, i64 3, !dbg !29
  %6 = tail call { i32, i32, i32, i32 } asm sideeffect "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx},~{dirflag},~{fpsr},~{flags}"(i32 %0, i32 0) #4, !dbg !30, !srcloc !31
  %7 = extractvalue { i32, i32, i32, i32 } %6, 0, !dbg !30
  %8 = extractvalue { i32, i32, i32, i32 } %6, 1, !dbg !30
  %9 = extractvalue { i32, i32, i32, i32 } %6, 2, !dbg !30
  %10 = extractvalue { i32, i32, i32, i32 } %6, 3, !dbg !30
  store i32 %7, ptr %1, align 4, !dbg !30, !tbaa !32
  store i32 %8, ptr %3, align 4, !dbg !30, !tbaa !32
  store i32 %9, ptr %4, align 4, !dbg !30, !tbaa !32
  store i32 %10, ptr %5, align 4, !dbg !30, !tbaa !32
  ret void, !dbg !36
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z16compiler_barrierv() local_unnamed_addr #0 !dbg !37 {
  tail call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #4, !dbg !38, !srcloc !39
  ret void, !dbg !40
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z10pause_spini(i32 noundef %0) local_unnamed_addr #0 !dbg !41 {
  %2 = icmp sgt i32 %0, 0, !dbg !42
  br i1 %2, label %4, label %3, !dbg !43

3:                                                ; preds = %4, %1
  ret void, !dbg !44

4:                                                ; preds = %1, %4
  %5 = phi i32 [ %6, %4 ], [ 0, %1 ]
  tail call void asm sideeffect "pause", "~{dirflag},~{fpsr},~{flags}"() #4, !dbg !45, !srcloc !46
  %6 = add nuw nsw i32 %5, 1, !dbg !47
  %7 = icmp eq i32 %6, %0, !dbg !42
  br i1 %7, label %3, label %4, !dbg !43, !llvm.loop !48
}

; Function Attrs: mustprogress nounwind memory(read, argmem: readwrite) uwtable
define dso_local noundef i64 @_Z8mul_widemmPm(i64 noundef %0, i64 noundef %1, ptr nocapture noundef writeonly %2) local_unnamed_addr #2 !dbg !51 {
  %4 = tail call { i64, i64 } asm "mulq $3", "={ax},={dx},{ax},rm,~{cc},~{dirflag},~{fpsr},~{flags}"(i64 %0, i64 %1) #6, !dbg !52, !srcloc !53
  %5 = extractvalue { i64, i64 } %4, 0, !dbg !52
  %6 = extractvalue { i64, i64 } %4, 1, !dbg !52
  store i64 %6, ptr %2, align 8, !dbg !52, !tbaa !54
  ret i64 %5, !dbg !56
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(read) uwtable
define dso_local noundef i32 @_Z8bit_scanm(i64 noundef %0) local_unnamed_addr #3 !dbg !57 {
  %2 = tail call i64 asm "bsfq $1, $0", "=r,rm,~{cc},~{dirflag},~{fpsr},~{flags}"(i64 %0) #6, !dbg !58, !srcloc !59
  %3 = trunc i64 %2 to i32, !dbg !60
  ret i32 %3, !dbg !61
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i32 @_Z13asm_goto_testi(i32 noundef %0) local_unnamed_addr #0 !dbg !62 {
  callbr void asm sideeffect "testl $0, $0\0A\09jz ${1:l}", "r,!i,~{cc},~{dirflag},~{fpsr},~{flags}"(i32 %0) #4
          to label %3 [label %2], !dbg !63, !srcloc !64

2:                                                ; preds = %1
  br label %3, !dbg !65

3:                                                ; preds = %1, %2
  %4 = phi i32 [ 0, %2 ], [ 1, %1 ], !dbg !66
  ret i32 %4, !dbg !67
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(read) uwtable
define dso_local noundef i32 @_Z14named_operandsii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !68 {
  %3 = tail call i32 asm "imull $1, $0", "=r,rm,0,~{cc},~{dirflag},~{fpsr},~{flags}"(i32 %1, i32 %0) #6, !dbg !69, !srcloc !70
  ret i32 %3, !dbg !71
}

attributes #0 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nounwind memory(read, argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree nounwind willreturn memory(read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nounwind }
attributes #5 = { nounwind memory(none) }
attributes #6 = { nounwind memory(read) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l20_inline_asm.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "rdtsc_val", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 3, scope: !8)
!12 = !{i64 163}
!13 = !DILocation(line: 7, column: 20, scope: !8)
!14 = !DILocation(line: 7, column: 24, scope: !8)
!15 = !DILocation(line: 7, column: 33, scope: !8)
!16 = !DILocation(line: 7, column: 31, scope: !8)
!17 = !DILocation(line: 7, column: 3, scope: !8)
!18 = distinct !DISubprogram(name: "add_asm", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = !DILocation(line: 12, column: 3, scope: !18)
!20 = !{i64 276}
!21 = !DILocation(line: 13, column: 3, scope: !18)
!22 = distinct !DISubprogram(name: "bswap_asm", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = !DILocation(line: 17, column: 3, scope: !22)
!24 = !{i64 378}
!25 = !DILocation(line: 18, column: 3, scope: !22)
!26 = distinct !DISubprogram(name: "cpuid_asm", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = !DILocation(line: 23, column: 37, scope: !26)
!28 = !DILocation(line: 23, column: 51, scope: !26)
!29 = !DILocation(line: 23, column: 65, scope: !26)
!30 = !DILocation(line: 22, column: 3, scope: !26)
!31 = !{i64 480}
!32 = !{!33, !33, i64 0}
!33 = !{!"int", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !DILocation(line: 25, column: 1, scope: !26)
!37 = distinct !DISubprogram(name: "compiler_barrier", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!38 = !DILocation(line: 27, column: 27, scope: !37)
!39 = !{i64 639}
!40 = !DILocation(line: 27, column: 58, scope: !37)
!41 = distinct !DISubprogram(name: "pause_spin", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 30, column: 21, scope: !41)
!43 = !DILocation(line: 30, column: 3, scope: !41)
!44 = !DILocation(line: 31, column: 1, scope: !41)
!45 = !DILocation(line: 30, column: 31, scope: !41)
!46 = !{i64 728}
!47 = !DILocation(line: 30, column: 26, scope: !41)
!48 = distinct !{!48, !43, !49, !50}
!49 = !DILocation(line: 30, column: 51, scope: !41)
!50 = !{!"llvm.loop.mustprogress"}
!51 = distinct !DISubprogram(name: "mul_wide", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DILocation(line: 35, column: 3, scope: !51)
!53 = !{i64 820}
!54 = !{!55, !55, i64 0}
!55 = !{!"long", !34, i64 0}
!56 = !DILocation(line: 36, column: 3, scope: !51)
!57 = distinct !DISubprogram(name: "bit_scan", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = !DILocation(line: 41, column: 3, scope: !57)
!59 = !{i64 944}
!60 = !DILocation(line: 42, column: 15, scope: !57)
!61 = !DILocation(line: 42, column: 3, scope: !57)
!62 = distinct !DISubprogram(name: "asm_goto_test", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 46, column: 3, scope: !62)
!64 = !{i64 1049, i64 1064}
!65 = !DILocation(line: 49, column: 3, scope: !62)
!66 = !DILocation(line: 0, scope: !62)
!67 = !DILocation(line: 50, column: 1, scope: !62)
!68 = distinct !DISubprogram(name: "named_operands", scope: !1, file: !1, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DILocation(line: 53, column: 3, scope: !68)
!70 = !{i64 1180}
!71 = !DILocation(line: 54, column: 3, scope: !68)
