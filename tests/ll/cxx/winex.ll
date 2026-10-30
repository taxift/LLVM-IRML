; ModuleID = 'winex.cpp'
source_filename = "winex.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.R = type { i8 }

$_ZTS1E = comdat any

$_ZTI1E = comdat any

@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS1E = linkonce_odr dso_local constant [3 x i8] c"1E\00", comdat, align 1
@_ZTI1E = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS1E }, comdat, align 8
@_ZTIi = external constant ptr

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z1fi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = alloca %struct.R, align 1
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %2) #6, !dbg !11
  invoke void @_Z5maythi(i32 noundef %0)
          to label %28 unwind label %3, !dbg !12

3:                                                ; preds = %1
  %4 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI1E
          catch ptr @_ZTIi, !dbg !13
  %5 = extractvalue { ptr, i32 } %4, 0, !dbg !13
  %6 = extractvalue { ptr, i32 } %4, 1, !dbg !13
  %7 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTI1E) #6, !dbg !14
  %8 = icmp eq i32 %6, %7, !dbg !14
  br i1 %8, label %9, label %12, !dbg !14

9:                                                ; preds = %3
  %10 = tail call ptr @__cxa_begin_catch(ptr %5) #6, !dbg !15
  %11 = load i32, ptr %10, align 4, !dbg !16, !tbaa !17
  invoke void @__cxa_end_catch()
          to label %28 unwind label %26, !dbg !22

12:                                               ; preds = %3
  %13 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTIi) #6, !dbg !14
  %14 = icmp eq i32 %6, %13, !dbg !14
  br i1 %14, label %15, label %30, !dbg !14

15:                                               ; preds = %12
  %16 = tail call ptr @__cxa_begin_catch(ptr %5) #6, !dbg !14
  %17 = load i32, ptr %16, align 4, !dbg !14, !tbaa !23
  invoke void @_Z5maythi(i32 noundef %17)
          to label %24 unwind label %18, !dbg !24

18:                                               ; preds = %15
  %19 = landingpad { ptr, i32 }
          catch ptr null, !dbg !13
  %20 = extractvalue { ptr, i32 } %19, 0, !dbg !13
  %21 = tail call ptr @__cxa_begin_catch(ptr %20) #6, !dbg !25
  invoke void @__cxa_end_catch()
          to label %24 unwind label %22, !dbg !26

22:                                               ; preds = %18
  %23 = landingpad { ptr, i32 }
          cleanup, !dbg !13
  tail call void @__cxa_end_catch() #6, !dbg !15
  br label %30, !dbg !15

24:                                               ; preds = %15, %18
  %25 = phi i32 [ 3, %18 ], [ %17, %15 ], !dbg !27
  tail call void @__cxa_end_catch() #6, !dbg !15
  br label %28

26:                                               ; preds = %9
  %27 = landingpad { ptr, i32 }
          cleanup, !dbg !13
  br label %30, !dbg !22

28:                                               ; preds = %1, %9, %24
  %29 = phi i32 [ %25, %24 ], [ %11, %9 ], [ 0, %1 ], !dbg !27
  call void @_ZN1RD1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #6, !dbg !13
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %2) #6, !dbg !13
  ret i32 %29, !dbg !13

30:                                               ; preds = %26, %22, %12
  %31 = phi { ptr, i32 } [ %27, %26 ], [ %23, %22 ], [ %4, %12 ], !dbg !13
  call void @_ZN1RD1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #6, !dbg !13
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %2) #6, !dbg !13
  resume { ptr, i32 } %31, !dbg !13
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare void @_Z5maythi(i32 noundef) local_unnamed_addr #2

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.eh.typeid.for(ptr) #3

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nounwind
declare void @_ZN1RD1Ev(ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #4

; Function Attrs: mustprogress noreturn uwtable
define dso_local void @_Z1gv() local_unnamed_addr #5 !dbg !28 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 4) #6, !dbg !29
  store i32 5, ptr %1, align 16, !dbg !30, !tbaa !17
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTI1E, ptr null) #7, !dbg !29
  unreachable, !dbg !29
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nofree nosync nounwind memory(none) }
attributes #4 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nounwind }
attributes #7 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "winex.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "f", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 16, scope: !8)
!12 = !DILocation(line: 4, column: 27, scope: !8)
!13 = !DILocation(line: 4, column: 150, scope: !8)
!14 = !DILocation(line: 4, column: 37, scope: !8)
!15 = !DILocation(line: 4, column: 138, scope: !8)
!16 = !DILocation(line: 4, column: 63, scope: !8)
!17 = !{!18, !19, i64 0}
!18 = !{!"_ZTS1E", !19, i64 0}
!19 = !{!"int", !20, i64 0}
!20 = !{!"omnipotent char", !21, i64 0}
!21 = !{!"Simple C++ TBAA"}
!22 = !DILocation(line: 4, column: 66, scope: !8)
!23 = !{!19, !19, i64 0}
!24 = !DILocation(line: 4, column: 90, scope: !8)
!25 = !DILocation(line: 4, column: 100, scope: !8)
!26 = !DILocation(line: 4, column: 126, scope: !8)
!27 = !DILocation(line: 4, scope: !8)
!28 = distinct !DISubprogram(name: "g", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 5, column: 12, scope: !28)
!30 = !DILocation(line: 5, column: 19, scope: !28)
