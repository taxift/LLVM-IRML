; ModuleID = 'l02_multiple_inheritance_thunks.cpp'
source_filename = "l02_multiple_inheritance_thunks.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Stream = type { %struct.Readable.base, [4 x i8], %struct.Writable.base, [64 x i8], i32 }
%struct.Readable.base = type <{ ptr, i32 }>
%struct.Writable.base = type <{ ptr, i32 }>
%struct.Readable = type <{ ptr, i32, [4 x i8] }>

$_ZN6StreamD2Ev = comdat any

$_ZN6StreamD0Ev = comdat any

$_ZN6Stream4readEPci = comdat any

$_ZN6Stream5writeEPKci = comdat any

$_ZN6Stream5flushEv = comdat any

$_ZThn16_N6StreamD1Ev = comdat any

$_ZThn16_N6StreamD0Ev = comdat any

$_ZThn16_N6Stream5writeEPKci = comdat any

$_ZThn16_N6Stream5flushEv = comdat any

$_ZTV6Stream = comdat any

$_ZTS6Stream = comdat any

$_ZTS8Readable = comdat any

$_ZTI8Readable = comdat any

$_ZTS8Writable = comdat any

$_ZTI8Writable = comdat any

$_ZTI6Stream = comdat any

@.str = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@_ZTV6Stream = linkonce_odr dso_local unnamed_addr constant { [7 x ptr], [6 x ptr] } { [7 x ptr] [ptr null, ptr @_ZTI6Stream, ptr @_ZN6StreamD2Ev, ptr @_ZN6StreamD0Ev, ptr @_ZN6Stream4readEPci, ptr @_ZN6Stream5writeEPKci, ptr @_ZN6Stream5flushEv], [6 x ptr] [ptr inttoptr (i64 -16 to ptr), ptr @_ZTI6Stream, ptr @_ZThn16_N6StreamD1Ev, ptr @_ZThn16_N6StreamD0Ev, ptr @_ZThn16_N6Stream5writeEPKci, ptr @_ZThn16_N6Stream5flushEv] }, comdat, align 8
@_ZTVN10__cxxabiv121__vmi_class_type_infoE = external global [0 x ptr]
@_ZTS6Stream = linkonce_odr dso_local constant [8 x i8] c"6Stream\00", comdat, align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS8Readable = linkonce_odr dso_local constant [10 x i8] c"8Readable\00", comdat, align 1
@_ZTI8Readable = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS8Readable }, comdat, align 8
@_ZTS8Writable = linkonce_odr dso_local constant [10 x i8] c"8Writable\00", comdat, align 1
@_ZTI8Writable = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS8Writable }, comdat, align 8
@_ZTI6Stream = linkonce_odr dso_local constant { ptr, ptr, i32, i32, ptr, i64, ptr, i64 } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv121__vmi_class_type_infoE, i64 2), ptr @_ZTS6Stream, i32 0, i32 2, ptr @_ZTI8Readable, i64 2, ptr @_ZTI8Writable, i64 4098 }, comdat, align 8

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z13write_throughP8WritablePKci(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !8 {
  %4 = load ptr, ptr %0, align 8, !dbg !11, !tbaa !12
  %5 = getelementptr inbounds ptr, ptr %4, i64 2, !dbg !11
  %6 = load ptr, ptr %5, align 8, !dbg !11
  %7 = tail call noundef i32 %6(ptr noundef nonnull align 8 dereferenceable(12) %0, ptr noundef %1, i32 noundef %2), !dbg !11
  %8 = load ptr, ptr %0, align 8, !dbg !15, !tbaa !12
  %9 = getelementptr inbounds ptr, ptr %8, i64 3, !dbg !15
  %10 = load ptr, ptr %9, align 8, !dbg !15
  tail call void %10(ptr noundef nonnull align 8 dereferenceable(12) %0), !dbg !15
  ret i32 %7, !dbg !16
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @_Z11as_writableP6Stream(ptr noundef readnone %0) local_unnamed_addr #1 !dbg !17 {
  %2 = icmp eq ptr %0, null, !dbg !18
  %3 = getelementptr inbounds i8, ptr %0, i64 16
  %4 = select i1 %2, ptr null, ptr %3, !dbg !18
  ret ptr %4, !dbg !19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @_Z11as_readableP6Stream(ptr noundef readnone returned %0) local_unnamed_addr #1 !dbg !20 {
  ret ptr %0, !dbg !21
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @_Z13from_writableP8Writable(ptr noundef readnone %0) local_unnamed_addr #1 !dbg !22 {
  %2 = icmp eq ptr %0, null, !dbg !23
  %3 = getelementptr inbounds i8, ptr %0, i64 -16, !dbg !23
  %4 = select i1 %2, ptr null, ptr %3, !dbg !23
  ret ptr %4, !dbg !24
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z11make_streamv() local_unnamed_addr #0 !dbg !25 {
  %1 = tail call noalias noundef nonnull dereferenceable(96) ptr @_Znwm(i64 noundef 96) #9, !dbg !26
  %2 = getelementptr inbounds i8, ptr %1, i64 16, !dbg !27
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %1, i8 0, i64 96, i1 false), !dbg !30
  store ptr getelementptr inbounds ({ [7 x ptr], [6 x ptr] }, ptr @_ZTV6Stream, i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !27, !tbaa !12
  store ptr getelementptr inbounds ({ [7 x ptr], [6 x ptr] }, ptr @_ZTV6Stream, i64 0, inrange i32 1, i64 2), ptr %2, align 8, !dbg !27, !tbaa !12
  ret ptr %1, !dbg !33
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #3

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z19delete_via_writableP8Writable(ptr noundef %0) local_unnamed_addr #4 !dbg !34 {
  %2 = icmp eq ptr %0, null, !dbg !35
  br i1 %2, label %7, label %3, !dbg !35

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !dbg !35, !tbaa !12
  %5 = getelementptr inbounds ptr, ptr %4, i64 1, !dbg !35
  %6 = load ptr, ptr %5, align 8, !dbg !35
  tail call void %6(ptr noundef nonnull align 8 dereferenceable(12) %0) #10, !dbg !35
  br label %7, !dbg !35

7:                                                ; preds = %3, %1
  ret void, !dbg !36
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z9roundtripR6StreamPc(ptr noundef nonnull align 8 dereferenceable(96) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !37 {
  %3 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !38
  %4 = load ptr, ptr %3, align 8, !dbg !39, !tbaa !12
  %5 = getelementptr inbounds ptr, ptr %4, i64 2, !dbg !39
  %6 = load ptr, ptr %5, align 8, !dbg !39
  %7 = tail call noundef i32 %6(ptr noundef nonnull align 8 dereferenceable(12) %3, ptr noundef nonnull @.str, i32 noundef 5), !dbg !39
  %8 = load ptr, ptr %0, align 8, !dbg !40, !tbaa !12
  %9 = getelementptr inbounds ptr, ptr %8, i64 2, !dbg !40
  %10 = load ptr, ptr %9, align 8, !dbg !40
  %11 = tail call noundef i32 %10(ptr noundef nonnull align 8 dereferenceable(12) %0, ptr noundef %1, i32 noundef 5), !dbg !40
  ret i32 %11, !dbg !41
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN6StreamD2Ev(ptr noundef nonnull align 8 dereferenceable(96) %0) unnamed_addr #5 comdat align 2 !dbg !42 {
  ret void, !dbg !43
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN6StreamD0Ev(ptr noundef nonnull align 8 dereferenceable(96) %0) unnamed_addr #5 comdat align 2 !dbg !44 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #11, !dbg !45
  ret void, !dbg !45
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZN6Stream4readEPci(ptr noundef nonnull align 8 dereferenceable(96) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #4 comdat align 2 !dbg !46 {
  %4 = getelementptr inbounds %struct.Stream, ptr %0, i64 0, i32 4, !dbg !47
  %5 = icmp sgt i32 %2, 0, !dbg !48
  br i1 %5, label %6, label %22, !dbg !49

6:                                                ; preds = %3
  %7 = zext nneg i32 %2 to i64, !dbg !48
  br label %8, !dbg !50

8:                                                ; preds = %6, %12
  %9 = phi i64 [ 0, %6 ], [ %17, %12 ]
  %10 = load i32, ptr %4, align 4, !dbg !47, !tbaa !51
  %11 = icmp sgt i32 %10, 0, !dbg !57
  br i1 %11, label %12, label %20, !dbg !50

12:                                               ; preds = %8
  %13 = add nsw i32 %10, -1, !dbg !58
  store i32 %13, ptr %4, align 4, !dbg !58, !tbaa !51
  %14 = zext nneg i32 %13 to i64
  %15 = getelementptr inbounds %struct.Stream, ptr %0, i64 0, i32 3, i64 %14, !dbg !59
  %16 = load i8, ptr %15, align 1, !dbg !59, !tbaa !60
  %17 = add nuw nsw i64 %9, 1, !dbg !61
  %18 = getelementptr inbounds i8, ptr %1, i64 %9, !dbg !62
  store i8 %16, ptr %18, align 1, !dbg !63, !tbaa !60
  %19 = icmp eq i64 %17, %7, !dbg !48
  br i1 %19, label %22, label %8, !dbg !49, !llvm.loop !64

20:                                               ; preds = %8
  %21 = trunc i64 %9 to i32
  br label %22, !dbg !67

22:                                               ; preds = %12, %20, %3
  %23 = phi i32 [ 0, %3 ], [ %21, %20 ], [ %2, %12 ], !dbg !68
  %24 = getelementptr inbounds %struct.Readable, ptr %0, i64 0, i32 1, !dbg !67
  %25 = load i32, ptr %24, align 8, !dbg !69, !tbaa !70
  %26 = add nsw i32 %25, 1, !dbg !69
  store i32 %26, ptr %24, align 8, !dbg !69, !tbaa !70
  ret i32 %23, !dbg !71
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZN6Stream5writeEPKci(ptr noundef nonnull align 8 dereferenceable(96) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #4 comdat align 2 !dbg !72 {
  %4 = getelementptr inbounds %struct.Stream, ptr %0, i64 0, i32 4, !dbg !73
  %5 = icmp sgt i32 %2, 0, !dbg !74
  br i1 %5, label %6, label %22, !dbg !75

6:                                                ; preds = %3
  %7 = zext nneg i32 %2 to i64, !dbg !74
  br label %8, !dbg !76

8:                                                ; preds = %6, %12
  %9 = phi i64 [ 0, %6 ], [ %13, %12 ]
  %10 = load i32, ptr %4, align 4, !dbg !73, !tbaa !51
  %11 = icmp slt i32 %10, 64, !dbg !77
  br i1 %11, label %12, label %20, !dbg !76

12:                                               ; preds = %8
  %13 = add nuw nsw i64 %9, 1, !dbg !78
  %14 = getelementptr inbounds i8, ptr %1, i64 %9, !dbg !79
  %15 = load i8, ptr %14, align 1, !dbg !79, !tbaa !60
  %16 = add nsw i32 %10, 1, !dbg !80
  store i32 %16, ptr %4, align 4, !dbg !80, !tbaa !51
  %17 = sext i32 %10 to i64, !dbg !81
  %18 = getelementptr inbounds %struct.Stream, ptr %0, i64 0, i32 3, i64 %17, !dbg !81
  store i8 %15, ptr %18, align 1, !dbg !82, !tbaa !60
  %19 = icmp eq i64 %13, %7, !dbg !74
  br i1 %19, label %22, label %8, !dbg !75, !llvm.loop !83

20:                                               ; preds = %8
  %21 = trunc i64 %9 to i32
  br label %22, !dbg !85

22:                                               ; preds = %12, %20, %3
  %23 = phi i32 [ 0, %3 ], [ %21, %20 ], [ %2, %12 ], !dbg !86
  %24 = getelementptr inbounds i8, ptr %0, i64 24, !dbg !85
  %25 = load i32, ptr %24, align 8, !dbg !87, !tbaa !88
  %26 = add nsw i32 %25, 1, !dbg !87
  store i32 %26, ptr %24, align 8, !dbg !87, !tbaa !88
  ret i32 %23, !dbg !89
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN6Stream5flushEv(ptr noundef nonnull align 8 dereferenceable(96) %0) unnamed_addr #4 comdat align 2 !dbg !90 {
  %2 = getelementptr inbounds %struct.Stream, ptr %0, i64 0, i32 4, !dbg !91
  store i32 0, ptr %2, align 4, !dbg !92, !tbaa !51
  ret void, !dbg !93
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZThn16_N6StreamD1Ev(ptr noundef %0) unnamed_addr #6 comdat align 2 !dbg !94 {
  ret void, !dbg !95
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZThn16_N6StreamD0Ev(ptr noundef %0) unnamed_addr #6 comdat align 2 !dbg !96 {
  %2 = getelementptr inbounds i8, ptr %0, i64 -16, !dbg !97
  tail call void @_ZdlPv(ptr noundef nonnull %2) #11, !dbg !98
  ret void, !dbg !97
}

; Function Attrs: uwtable
define linkonce_odr dso_local noundef i32 @_ZThn16_N6Stream5writeEPKci(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #7 comdat align 2 !dbg !100 {
  %4 = getelementptr inbounds i8, ptr %0, i64 -16, !dbg !101
  %5 = getelementptr inbounds i8, ptr %0, i64 76, !dbg !102
  %6 = icmp sgt i32 %2, 0, !dbg !104
  br i1 %6, label %7, label %23, !dbg !105

7:                                                ; preds = %3
  %8 = zext nneg i32 %2 to i64, !dbg !104
  br label %9, !dbg !106

9:                                                ; preds = %13, %7
  %10 = phi i64 [ 0, %7 ], [ %14, %13 ]
  %11 = load i32, ptr %5, align 4, !dbg !102, !tbaa !51
  %12 = icmp slt i32 %11, 64, !dbg !107
  br i1 %12, label %13, label %21, !dbg !106

13:                                               ; preds = %9
  %14 = add nuw nsw i64 %10, 1, !dbg !108
  %15 = getelementptr inbounds i8, ptr %1, i64 %10, !dbg !109
  %16 = load i8, ptr %15, align 1, !dbg !109, !tbaa !60
  %17 = add nsw i32 %11, 1, !dbg !110
  store i32 %17, ptr %5, align 4, !dbg !110, !tbaa !51
  %18 = sext i32 %11 to i64, !dbg !111
  %19 = getelementptr inbounds %struct.Stream, ptr %4, i64 0, i32 3, i64 %18, !dbg !111
  store i8 %16, ptr %19, align 1, !dbg !112, !tbaa !60
  %20 = icmp eq i64 %14, %8, !dbg !104
  br i1 %20, label %23, label %9, !dbg !105, !llvm.loop !113

21:                                               ; preds = %9
  %22 = trunc i64 %10 to i32
  br label %23, !dbg !115

23:                                               ; preds = %13, %3, %21
  %24 = phi i32 [ 0, %3 ], [ %22, %21 ], [ %2, %13 ], !dbg !116
  %25 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !115
  %26 = load i32, ptr %25, align 8, !dbg !117, !tbaa !88
  %27 = add nsw i32 %26, 1, !dbg !117
  store i32 %27, ptr %25, align 8, !dbg !117, !tbaa !88
  ret i32 %24, !dbg !101
}

; Function Attrs: uwtable
define linkonce_odr dso_local void @_ZThn16_N6Stream5flushEv(ptr noundef %0) unnamed_addr #7 comdat align 2 !dbg !118 {
  %2 = getelementptr inbounds i8, ptr %0, i64 76, !dbg !119
  store i32 0, ptr %2, align 4, !dbg !121, !tbaa !51
  ret void, !dbg !122
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #8

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { builtin allocsize(0) }
attributes #10 = { nounwind }
attributes #11 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l02_multiple_inheritance_thunks.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "write_through", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 34, column: 14, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"vtable pointer", !14, i64 0}
!14 = !{!"Simple C++ TBAA"}
!15 = !DILocation(line: 35, column: 6, scope: !8)
!16 = !DILocation(line: 36, column: 3, scope: !8)
!17 = distinct !DISubprogram(name: "as_writable", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = !DILocation(line: 39, column: 43, scope: !17)
!19 = !DILocation(line: 39, column: 36, scope: !17)
!20 = distinct !DISubprogram(name: "as_readable", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = !DILocation(line: 40, column: 36, scope: !20)
!22 = distinct !DISubprogram(name: "from_writable", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = !DILocation(line: 41, column: 45, scope: !22)
!24 = !DILocation(line: 41, column: 38, scope: !22)
!25 = distinct !DISubprogram(name: "make_stream", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = !DILocation(line: 43, column: 32, scope: !25)
!27 = !DILocation(line: 15, column: 8, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "Stream", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = distinct !DILocation(line: 43, column: 36, scope: !25)
!30 = !DILocation(line: 5, column: 7, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "Readable", scope: !1, file: !1, line: 2, type: !9, scopeLine: 2, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!32 = distinct !DILocation(line: 15, column: 8, scope: !28, inlinedAt: !29)
!33 = !DILocation(line: 43, column: 25, scope: !25)
!34 = distinct !DISubprogram(name: "delete_via_writable", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 44, column: 41, scope: !34)
!36 = !DILocation(line: 44, column: 51, scope: !34)
!37 = distinct !DISubprogram(name: "roundtrip", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!38 = !DILocation(line: 47, column: 17, scope: !37)
!39 = !DILocation(line: 49, column: 5, scope: !37)
!40 = !DILocation(line: 50, column: 12, scope: !37)
!41 = !DILocation(line: 50, column: 3, scope: !37)
!42 = distinct !DISubprogram(name: "~Stream", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = !DILocation(line: 15, column: 8, scope: !42)
!44 = distinct !DISubprogram(name: "~Stream", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = !DILocation(line: 15, column: 8, scope: !44)
!46 = distinct !DISubprogram(name: "read", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = !DILocation(line: 20, column: 21, scope: !46)
!48 = !DILocation(line: 20, column: 14, scope: !46)
!49 = !DILocation(line: 20, column: 18, scope: !46)
!50 = !DILocation(line: 20, column: 5, scope: !46)
!51 = !{!52, !54, i64 92}
!52 = !{!"_ZTS6Stream", !53, i64 0, !56, i64 16, !55, i64 28, !54, i64 92}
!53 = !{!"_ZTS8Readable", !54, i64 8}
!54 = !{!"int", !55, i64 0}
!55 = !{!"omnipotent char", !14, i64 0}
!56 = !{!"_ZTS8Writable", !54, i64 8}
!57 = !DILocation(line: 20, column: 25, scope: !46)
!58 = !DILocation(line: 20, column: 46, scope: !46)
!59 = !DILocation(line: 20, column: 41, scope: !46)
!60 = !{!55, !55, i64 0}
!61 = !DILocation(line: 20, column: 35, scope: !46)
!62 = !DILocation(line: 20, column: 30, scope: !46)
!63 = !DILocation(line: 20, column: 39, scope: !46)
!64 = distinct !{!64, !50, !65, !66}
!65 = !DILocation(line: 20, column: 51, scope: !46)
!66 = !{!"llvm.loop.mustprogress"}
!67 = !DILocation(line: 21, column: 7, scope: !46)
!68 = !DILocation(line: 0, scope: !46)
!69 = !DILocation(line: 21, column: 5, scope: !46)
!70 = !{!53, !54, i64 8}
!71 = !DILocation(line: 22, column: 5, scope: !46)
!72 = distinct !DISubprogram(name: "write", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 26, column: 21, scope: !72)
!74 = !DILocation(line: 26, column: 14, scope: !72)
!75 = !DILocation(line: 26, column: 18, scope: !72)
!76 = !DILocation(line: 26, column: 5, scope: !72)
!77 = !DILocation(line: 26, column: 25, scope: !72)
!78 = !DILocation(line: 26, column: 50, scope: !72)
!79 = !DILocation(line: 26, column: 45, scope: !72)
!80 = !DILocation(line: 26, column: 39, scope: !72)
!81 = !DILocation(line: 26, column: 31, scope: !72)
!82 = !DILocation(line: 26, column: 43, scope: !72)
!83 = distinct !{!83, !76, !84, !66}
!84 = !DILocation(line: 26, column: 52, scope: !72)
!85 = !DILocation(line: 27, column: 7, scope: !72)
!86 = !DILocation(line: 0, scope: !72)
!87 = !DILocation(line: 27, column: 5, scope: !72)
!88 = !{!56, !54, i64 8}
!89 = !DILocation(line: 28, column: 5, scope: !72)
!90 = distinct !DISubprogram(name: "flush", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = !DILocation(line: 30, column: 27, scope: !90)
!92 = !DILocation(line: 30, column: 31, scope: !90)
!93 = !DILocation(line: 30, column: 36, scope: !90)
!94 = distinct !DISubprogram(linkageName: "_ZThn16_N6StreamD1Ev", scope: !1, file: !1, line: 15, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DILocation(line: 0, scope: !94)
!96 = distinct !DISubprogram(linkageName: "_ZThn16_N6StreamD0Ev", scope: !1, file: !1, line: 15, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = !DILocation(line: 0, scope: !96)
!98 = !DILocation(line: 15, column: 8, scope: !44, inlinedAt: !99)
!99 = distinct !DILocation(line: 0, scope: !96)
!100 = distinct !DISubprogram(linkageName: "_ZThn16_N6Stream5writeEPKci", scope: !1, file: !1, line: 24, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = !DILocation(line: 0, scope: !100)
!102 = !DILocation(line: 26, column: 21, scope: !72, inlinedAt: !103)
!103 = distinct !DILocation(line: 0, scope: !100)
!104 = !DILocation(line: 26, column: 14, scope: !72, inlinedAt: !103)
!105 = !DILocation(line: 26, column: 18, scope: !72, inlinedAt: !103)
!106 = !DILocation(line: 26, column: 5, scope: !72, inlinedAt: !103)
!107 = !DILocation(line: 26, column: 25, scope: !72, inlinedAt: !103)
!108 = !DILocation(line: 26, column: 50, scope: !72, inlinedAt: !103)
!109 = !DILocation(line: 26, column: 45, scope: !72, inlinedAt: !103)
!110 = !DILocation(line: 26, column: 39, scope: !72, inlinedAt: !103)
!111 = !DILocation(line: 26, column: 31, scope: !72, inlinedAt: !103)
!112 = !DILocation(line: 26, column: 43, scope: !72, inlinedAt: !103)
!113 = distinct !{!113, !106, !114, !66}
!114 = !DILocation(line: 26, column: 52, scope: !72, inlinedAt: !103)
!115 = !DILocation(line: 27, column: 7, scope: !72, inlinedAt: !103)
!116 = !DILocation(line: 0, scope: !72, inlinedAt: !103)
!117 = !DILocation(line: 27, column: 5, scope: !72, inlinedAt: !103)
!118 = distinct !DISubprogram(linkageName: "_ZThn16_N6Stream5flushEv", scope: !1, file: !1, line: 30, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!119 = !DILocation(line: 30, column: 27, scope: !90, inlinedAt: !120)
!120 = distinct !DILocation(line: 0, scope: !118)
!121 = !DILocation(line: 30, column: 31, scope: !90, inlinedAt: !120)
!122 = !DILocation(line: 0, scope: !118)
