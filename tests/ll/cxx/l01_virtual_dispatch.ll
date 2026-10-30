; ModuleID = 'l01_virtual_dispatch.cpp'
source_filename = "l01_virtual_dispatch.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Rect = type { %struct.Shape, double, double }
%struct.Shape = type { ptr }
%struct.Circle = type { %struct.Shape, double }

$_ZNK4Rect4areaEv = comdat any

$_ZN4RectD0Ev = comdat any

$_ZNK4Rect9perimeterEv = comdat any

$_ZNK4Rect4nameEv = comdat any

$_ZNK5Shape4nameEv = comdat any

$_ZN6SquareD0Ev = comdat any

$_ZNK6Square4nameEv = comdat any

$_ZN5ShapeD2Ev = comdat any

$_ZN6CircleD0Ev = comdat any

$_ZNK6Circle4areaEv = comdat any

$_ZNK6Circle9perimeterEv = comdat any

$_ZTV4Rect = comdat any

$_ZTS4Rect = comdat any

$_ZTS5Shape = comdat any

$_ZTI5Shape = comdat any

$_ZTI4Rect = comdat any

$_ZTV6Square = comdat any

$_ZTS6Square = comdat any

$_ZTI6Square = comdat any

$_ZTV6Circle = comdat any

$_ZTS6Circle = comdat any

$_ZTI6Circle = comdat any

@_ZTV4Rect = linkonce_odr dso_local unnamed_addr constant { [7 x ptr] } { [7 x ptr] [ptr null, ptr @_ZTI4Rect, ptr @_ZN5ShapeD2Ev, ptr @_ZN4RectD0Ev, ptr @_ZNK4Rect4areaEv, ptr @_ZNK4Rect9perimeterEv, ptr @_ZNK4Rect4nameEv] }, comdat, align 8
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTS4Rect = linkonce_odr dso_local constant [6 x i8] c"4Rect\00", comdat, align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS5Shape = linkonce_odr dso_local constant [7 x i8] c"5Shape\00", comdat, align 1
@_ZTI5Shape = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS5Shape }, comdat, align 8
@_ZTI4Rect = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS4Rect, ptr @_ZTI5Shape }, comdat, align 8
@.str = private unnamed_addr constant [6 x i8] c"shape\00", align 1
@.str.1 = private unnamed_addr constant [5 x i8] c"rect\00", align 1
@_ZTV6Square = linkonce_odr dso_local unnamed_addr constant { [7 x ptr] } { [7 x ptr] [ptr null, ptr @_ZTI6Square, ptr @_ZN5ShapeD2Ev, ptr @_ZN6SquareD0Ev, ptr @_ZNK4Rect4areaEv, ptr @_ZNK4Rect9perimeterEv, ptr @_ZNK6Square4nameEv] }, comdat, align 8
@_ZTS6Square = linkonce_odr dso_local constant [8 x i8] c"6Square\00", comdat, align 1
@_ZTI6Square = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS6Square, ptr @_ZTI4Rect }, comdat, align 8
@.str.2 = private unnamed_addr constant [7 x i8] c"square\00", align 1
@_ZTV6Circle = linkonce_odr dso_local unnamed_addr constant { [7 x ptr] } { [7 x ptr] [ptr null, ptr @_ZTI6Circle, ptr @_ZN5ShapeD2Ev, ptr @_ZN6CircleD0Ev, ptr @_ZNK6Circle4areaEv, ptr @_ZNK6Circle9perimeterEv, ptr @_ZNK5Shape4nameEv] }, comdat, align 8
@_ZTS6Circle = linkonce_odr dso_local constant [8 x i8] c"6Circle\00", comdat, align 1
@_ZTI6Circle = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS6Circle, ptr @_ZTI5Shape }, comdat, align 8

; Function Attrs: mustprogress uwtable
define dso_local noundef double @_Z10total_areaPKP5Shapei(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = icmp sgt i32 %1, 0, !dbg !11
  br i1 %3, label %4, label %6, !dbg !12

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !11
  br label %8, !dbg !12

6:                                                ; preds = %8, %2
  %7 = phi double [ 0.000000e+00, %2 ], [ %17, %8 ], !dbg !13
  ret double %7, !dbg !14

8:                                                ; preds = %4, %8
  %9 = phi i64 [ 0, %4 ], [ %18, %8 ]
  %10 = phi double [ 0.000000e+00, %4 ], [ %17, %8 ]
  %11 = getelementptr inbounds ptr, ptr %0, i64 %9, !dbg !15
  %12 = load ptr, ptr %11, align 8, !dbg !15, !tbaa !16
  %13 = load ptr, ptr %12, align 8, !dbg !20, !tbaa !21
  %14 = getelementptr inbounds ptr, ptr %13, i64 2, !dbg !20
  %15 = load ptr, ptr %14, align 8, !dbg !20
  %16 = tail call noundef double %15(ptr noundef nonnull align 8 dereferenceable(8) %12), !dbg !20
  %17 = fadd double %10, %16, !dbg !23
  %18 = add nuw nsw i64 %9, 1, !dbg !24
  %19 = icmp eq i64 %18, %5, !dbg !11
  br i1 %19, label %6, label %8, !dbg !12, !llvm.loop !25
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef double @_Z18square_area_devirtRK6Square(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #1 !dbg !28 {
  %2 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 1, !dbg !29
  %3 = load double, ptr %2, align 8, !dbg !29, !tbaa !32
  %4 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 2, !dbg !36
  %5 = load double, ptr %4, align 8, !dbg !36, !tbaa !37
  %6 = fmul double %3, %5, !dbg !38
  ret double %6, !dbg !39
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef double @_ZNK4Rect4areaEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #2 comdat align 2 !dbg !30 {
  %2 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 1, !dbg !40
  %3 = load double, ptr %2, align 8, !dbg !40, !tbaa !32
  %4 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 2, !dbg !41
  %5 = load double, ptr %4, align 8, !dbg !41, !tbaa !37
  %6 = fmul double %3, %5, !dbg !42
  ret double %6, !dbg !43
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z10make_shapeid(i32 noundef %0, double noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !44 {
  switch i32 %0, label %12 [
    i32 0, label %3
    i32 1, label %8
  ], !dbg !45

3:                                                ; preds = %2
  %4 = tail call noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #6, !dbg !46
  %5 = fmul double %1, 2.000000e+00, !dbg !47
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTV4Rect, i64 0, inrange i32 0, i64 2), ptr %4, align 8, !dbg !48, !tbaa !21
  %6 = getelementptr inbounds %struct.Rect, ptr %4, i64 0, i32 1, !dbg !51
  store double %1, ptr %6, align 8, !dbg !51, !tbaa !32
  %7 = getelementptr inbounds %struct.Rect, ptr %4, i64 0, i32 2, !dbg !52
  store double %5, ptr %7, align 8, !dbg !52, !tbaa !37
  br label %15, !dbg !53

8:                                                ; preds = %2
  %9 = tail call noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #6, !dbg !54
  %10 = getelementptr inbounds %struct.Rect, ptr %9, i64 0, i32 1, !dbg !55
  store double %1, ptr %10, align 8, !dbg !55, !tbaa !32
  %11 = getelementptr inbounds %struct.Rect, ptr %9, i64 0, i32 2, !dbg !59
  store double %1, ptr %11, align 8, !dbg !59, !tbaa !37
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTV6Square, i64 0, inrange i32 0, i64 2), ptr %9, align 8, !dbg !60, !tbaa !21
  br label %15, !dbg !61

12:                                               ; preds = %2
  %13 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #6, !dbg !62
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTV6Circle, i64 0, inrange i32 0, i64 2), ptr %13, align 8, !dbg !63, !tbaa !21
  %14 = getelementptr inbounds %struct.Circle, ptr %13, i64 0, i32 1, !dbg !66
  store double %1, ptr %14, align 8, !dbg !66, !tbaa !67
  br label %15, !dbg !69

15:                                               ; preds = %12, %8, %3
  %16 = phi ptr [ %13, %12 ], [ %9, %8 ], [ %4, %3 ], !dbg !70
  ret ptr %16, !dbg !71
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #3

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z13destroy_shapeP5Shape(ptr noundef %0) local_unnamed_addr #2 !dbg !72 {
  %2 = icmp eq ptr %0, null, !dbg !73
  br i1 %2, label %7, label %3, !dbg !73

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !dbg !73, !tbaa !21
  %5 = getelementptr inbounds ptr, ptr %4, i64 1, !dbg !73
  %6 = load ptr, ptr %5, align 8, !dbg !73
  tail call void %6(ptr noundef nonnull align 8 dereferenceable(8) %0) #7, !dbg !73
  br label %7, !dbg !73

7:                                                ; preds = %3, %1
  ret void, !dbg !74
}

; Function Attrs: mustprogress uwtable
define dso_local noundef ptr @_Z10shape_nameRK5Shape(ptr noundef nonnull align 8 dereferenceable(8) %0) local_unnamed_addr #0 !dbg !75 {
  %2 = load ptr, ptr %0, align 8, !dbg !76, !tbaa !21
  %3 = getelementptr inbounds ptr, ptr %2, i64 4, !dbg !76
  %4 = load ptr, ptr %3, align 8, !dbg !76
  %5 = tail call noundef ptr %4(ptr noundef nonnull align 8 dereferenceable(8) %0), !dbg !76
  ret ptr %5, !dbg !77
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN4RectD0Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 !dbg !78 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #8, !dbg !79
  ret void, !dbg !79
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef double @_ZNK4Rect9perimeterEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #2 comdat align 2 !dbg !80 {
  %2 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 1, !dbg !81
  %3 = load double, ptr %2, align 8, !dbg !81, !tbaa !32
  %4 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 2, !dbg !82
  %5 = load double, ptr %4, align 8, !dbg !82, !tbaa !37
  %6 = fadd double %3, %5, !dbg !83
  %7 = fmul double %6, 2.000000e+00, !dbg !84
  ret double %7, !dbg !85
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef ptr @_ZNK4Rect4nameEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #2 comdat align 2 !dbg !86 {
  ret ptr @.str.1, !dbg !87
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef ptr @_ZNK5Shape4nameEv(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 !dbg !88 {
  ret ptr @.str, !dbg !89
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN6SquareD0Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 !dbg !90 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #8, !dbg !91
  ret void, !dbg !91
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef ptr @_ZNK6Square4nameEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #2 comdat align 2 !dbg !92 {
  ret ptr @.str.2, !dbg !93
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN5ShapeD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 !dbg !94 {
  ret void, !dbg !95
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN6CircleD0Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 !dbg !96 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #8, !dbg !97
  ret void, !dbg !97
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef double @_ZNK6Circle4areaEv(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 !dbg !98 {
  %2 = getelementptr inbounds %struct.Circle, ptr %0, i64 0, i32 1, !dbg !99
  %3 = load double, ptr %2, align 8, !dbg !99, !tbaa !67
  %4 = fmul double %3, 0x400921FB54442D11, !dbg !100
  %5 = fmul double %3, %4, !dbg !101
  ret double %5, !dbg !102
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef double @_ZNK6Circle9perimeterEv(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 !dbg !103 {
  %2 = getelementptr inbounds %struct.Circle, ptr %0, i64 0, i32 1, !dbg !104
  %3 = load double, ptr %2, align 8, !dbg !104, !tbaa !67
  %4 = fmul double %3, 0x401921FB54442D11, !dbg !105
  ret double %4, !dbg !106
}

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { builtin allocsize(0) }
attributes #7 = { nounwind }
attributes #8 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l01_virtual_dispatch.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "total_area", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 31, column: 21, scope: !8)
!12 = !DILocation(line: 31, column: 3, scope: !8)
!13 = !DILocation(line: 0, scope: !8)
!14 = !DILocation(line: 33, column: 3, scope: !8)
!15 = !DILocation(line: 32, column: 12, scope: !8)
!16 = !{!17, !17, i64 0}
!17 = !{!"any pointer", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !DILocation(line: 32, column: 23, scope: !8)
!21 = !{!22, !22, i64 0}
!22 = !{!"vtable pointer", !19, i64 0}
!23 = !DILocation(line: 32, column: 9, scope: !8)
!24 = !DILocation(line: 31, column: 26, scope: !8)
!25 = distinct !{!25, !12, !26, !27}
!26 = !DILocation(line: 32, column: 28, scope: !8)
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !DISubprogram(name: "square_area_devirt", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 12, column: 41, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "area", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = distinct !DILocation(line: 36, column: 55, scope: !28)
!32 = !{!33, !35, i64 8}
!33 = !{!"_ZTS4Rect", !34, i64 0, !35, i64 8, !35, i64 16}
!34 = !{!"_ZTS5Shape"}
!35 = !{!"double", !18, i64 0}
!36 = !DILocation(line: 12, column: 45, scope: !30, inlinedAt: !31)
!37 = !{!33, !35, i64 16}
!38 = !DILocation(line: 12, column: 43, scope: !30, inlinedAt: !31)
!39 = !DILocation(line: 36, column: 46, scope: !28)
!40 = !DILocation(line: 12, column: 41, scope: !30)
!41 = !DILocation(line: 12, column: 45, scope: !30)
!42 = !DILocation(line: 12, column: 43, scope: !30)
!43 = !DILocation(line: 12, column: 34, scope: !30)
!44 = distinct !DISubprogram(name: "make_shape", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = !DILocation(line: 39, column: 3, scope: !44)
!46 = !DILocation(line: 40, column: 18, scope: !44)
!47 = !DILocation(line: 40, column: 32, scope: !44)
!48 = !DILocation(line: 11, column: 41, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "Rect", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 40, column: 22, scope: !44)
!51 = !DILocation(line: 11, column: 30, scope: !49, inlinedAt: !50)
!52 = !DILocation(line: 11, column: 36, scope: !49, inlinedAt: !50)
!53 = !DILocation(line: 40, column: 11, scope: !44)
!54 = !DILocation(line: 41, column: 18, scope: !44)
!55 = !DILocation(line: 11, column: 30, scope: !49, inlinedAt: !56)
!56 = distinct !DILocation(line: 18, column: 31, scope: !57, inlinedAt: !58)
!57 = distinct !DISubprogram(name: "Square", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = distinct !DILocation(line: 41, column: 22, scope: !44)
!59 = !DILocation(line: 11, column: 36, scope: !49, inlinedAt: !56)
!60 = !DILocation(line: 18, column: 42, scope: !57, inlinedAt: !58)
!61 = !DILocation(line: 41, column: 11, scope: !44)
!62 = !DILocation(line: 42, column: 19, scope: !44)
!63 = !DILocation(line: 24, column: 36, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "Circle", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = distinct !DILocation(line: 42, column: 23, scope: !44)
!66 = !DILocation(line: 24, column: 31, scope: !64, inlinedAt: !65)
!67 = !{!68, !35, i64 8}
!68 = !{!"_ZTS6Circle", !34, i64 0, !35, i64 8}
!69 = !DILocation(line: 42, column: 12, scope: !44)
!70 = !DILocation(line: 0, scope: !44)
!71 = !DILocation(line: 44, column: 1, scope: !44)
!72 = distinct !DISubprogram(name: "destroy_shape", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 46, column: 32, scope: !72)
!74 = !DILocation(line: 46, column: 42, scope: !72)
!75 = distinct !DISubprogram(name: "shape_name", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DILocation(line: 48, column: 51, scope: !75)
!77 = !DILocation(line: 48, column: 42, scope: !75)
!78 = distinct !DISubprogram(name: "~Rect", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = !DILocation(line: 9, column: 8, scope: !78)
!80 = distinct !DISubprogram(name: "perimeter", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = !DILocation(line: 13, column: 51, scope: !80)
!82 = !DILocation(line: 13, column: 55, scope: !80)
!83 = !DILocation(line: 13, column: 53, scope: !80)
!84 = !DILocation(line: 13, column: 48, scope: !80)
!85 = !DILocation(line: 13, column: 39, scope: !80)
!86 = distinct !DISubprogram(name: "name", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = !DILocation(line: 14, column: 39, scope: !86)
!88 = distinct !DISubprogram(name: "name", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = !DILocation(line: 6, column: 38, scope: !88)
!90 = distinct !DISubprogram(name: "~Square", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = !DILocation(line: 17, column: 8, scope: !90)
!92 = distinct !DISubprogram(name: "name", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DILocation(line: 19, column: 39, scope: !92)
!94 = distinct !DISubprogram(name: "~Shape", scope: !1, file: !1, line: 3, type: !9, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DILocation(line: 3, column: 28, scope: !94)
!96 = distinct !DISubprogram(name: "~Circle", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = !DILocation(line: 22, column: 8, scope: !96)
!98 = distinct !DISubprogram(name: "area", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = !DILocation(line: 25, column: 60, scope: !98)
!100 = !DILocation(line: 25, column: 58, scope: !98)
!101 = !DILocation(line: 25, column: 62, scope: !98)
!102 = !DILocation(line: 25, column: 34, scope: !98)
!103 = distinct !DISubprogram(name: "perimeter", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = !DILocation(line: 26, column: 69, scope: !103)
!105 = !DILocation(line: 26, column: 67, scope: !103)
!106 = !DILocation(line: 26, column: 39, scope: !103)
