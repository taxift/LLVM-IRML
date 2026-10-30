; ModuleID = 'tmpl.cpp'
source_filename = "tmpl.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Box = type { [3 x double] }
%struct.Box.0 = type { [5 x i8] }

@b3 = dso_local local_unnamed_addr global %struct.Box zeroinitializer, align 8
@b5 = dso_local local_unnamed_addr global %struct.Box.0 zeroinitializer, align 1
@_ZTI3Exc = external constant ptr
@_ZTIi = external constant ptr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z1gv() local_unnamed_addr #0 !dbg !8 {
  ret i32 3, !dbg !11
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z4filtv() local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !12 {
  invoke void @_Z7throwerv()
          to label %14 unwind label %1, !dbg !13

1:                                                ; preds = %0
  %2 = landingpad { ptr, i32 }
          catch ptr @_ZTI3Exc
          catch ptr @_ZTIi, !dbg !14
  %3 = extractvalue { ptr, i32 } %2, 0, !dbg !14
  %4 = extractvalue { ptr, i32 } %2, 1, !dbg !14
  %5 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTI3Exc) #4, !dbg !15
  %6 = icmp eq i32 %4, %5, !dbg !15
  br i1 %6, label %7, label %9, !dbg !15

7:                                                ; preds = %1
  %8 = tail call ptr @__cxa_begin_catch(ptr %3) #4, !dbg !16
  tail call void @__cxa_end_catch(), !dbg !17
  br label %14

9:                                                ; preds = %1
  %10 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTIi) #4, !dbg !15
  %11 = icmp eq i32 %4, %10, !dbg !15
  br i1 %11, label %12, label %16, !dbg !15

12:                                               ; preds = %9
  %13 = tail call ptr @__cxa_begin_catch(ptr %3) #4, !dbg !15
  tail call void @__cxa_end_catch() #4, !dbg !16
  br label %14

14:                                               ; preds = %0, %7, %12
  %15 = phi i32 [ 1, %7 ], [ 2, %12 ], [ 0, %0 ], !dbg !18
  ret i32 %15, !dbg !14

16:                                               ; preds = %9
  resume { ptr, i32 } %2, !dbg !15
}

declare void @_Z7throwerv() local_unnamed_addr #2

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.eh.typeid.for(ptr) #3

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nofree nosync nounwind memory(none) }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "tmpl.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "g", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 11, scope: !8)
!12 = distinct !DISubprogram(name: "filt", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DILocation(line: 8, column: 20, scope: !12)
!14 = !DILocation(line: 8, column: 97, scope: !12)
!15 = !DILocation(line: 8, column: 31, scope: !12)
!16 = !DILocation(line: 8, column: 85, scope: !12)
!17 = !DILocation(line: 8, column: 59, scope: !12)
!18 = !DILocation(line: 8, scope: !12)
