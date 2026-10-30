; ModuleID = 'l25_linkage_ctors_placement_new.cpp'
source_filename = "l25_linkage_ctors_placement_new.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.GlobalObj = type { i32 }
%"struct.std::nothrow_t" = type { i8 }
%struct.Wide = type { [16 x float] }

$_ZN9GlobalObjD2Ev = comdat any

$inline_obj = comdat any

$__clang_call_terminate = comdat any

@_ZN12_GLOBAL__N_114hidden_counterE = internal unnamed_addr global i32 5, align 4
@global_obj = dso_local global %struct.GlobalObj zeroinitializer, align 4
@__dso_handle = external hidden global i8
@_ZL10static_obj = internal global %struct.GlobalObj zeroinitializer, align 4
@inline_obj = linkonce_odr dso_local global %struct.GlobalObj zeroinitializer, comdat, align 4
@_ZGV10inline_obj = linkonce_odr dso_local global i64 0, comdat($inline_obj), align 8
@_ZSt7nothrow = external global %"struct.std::nothrow_t", align 1
@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @__cxx_global_var_init.2, ptr @inline_obj }, { i32, ptr, ptr } { i32 65535, ptr @_Z9late_initv, ptr null }, { i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_l25_linkage_ctors_placement_new.cpp, ptr null }]
@llvm.global_dtors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_Z13shutdown_hookv, ptr null }]
@llvm.used = appending global [1 x ptr] [ptr @inline_obj], section "llvm.metadata"

; Function Attrs: mustprogress uwtable
define weak dso_local noundef i32 @_Z12weak_defaulti(i32 noundef %0) local_unnamed_addr #0 !dbg !8 {
  %2 = add nsw i32 %0, 1, !dbg !11
  ret i32 %2, !dbg !12
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define hidden noundef i32 @_Z9hidden_fni(i32 noundef %0) local_unnamed_addr #1 !dbg !13 {
  %2 = add nsw i32 %0, -1, !dbg !14
  ret i32 %2, !dbg !15
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define protected noundef i32 @_Z12protected_fni(i32 noundef %0) local_unnamed_addr #1 !dbg !16 {
  %2 = mul nsw i32 %0, 5, !dbg !17
  ret i32 %2, !dbg !18
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z9public_fni(i32 noundef %0) local_unnamed_addr #2 !dbg !19 {
  %2 = mul nsw i32 %0, 3, !dbg !20
  %3 = load i32, ptr @_ZN12_GLOBAL__N_114hidden_counterE, align 4, !dbg !23, !tbaa !24
  %4 = add i32 %0, 17, !dbg !28
  %5 = add i32 %4, %2, !dbg !29
  %6 = add i32 %5, %3, !dbg !32
  ret i32 %6, !dbg !33
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @_Z10early_initv() local_unnamed_addr #3 !dbg !34 {
  store i32 5, ptr @_ZN12_GLOBAL__N_114hidden_counterE, align 4, !dbg !35, !tbaa !24
  ret void, !dbg !36
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z9late_initv() #0 !dbg !37 {
  %1 = tail call i32 @ext_hook(i32 noundef 1), !dbg !38
  %2 = load i32, ptr @_ZN12_GLOBAL__N_114hidden_counterE, align 4, !dbg !39, !tbaa !24
  %3 = add nsw i32 %2, %1, !dbg !39
  store i32 %3, ptr @_ZN12_GLOBAL__N_114hidden_counterE, align 4, !dbg !39, !tbaa !24
  ret void, !dbg !40
}

declare i32 @ext_hook(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress uwtable
define dso_local void @_Z13shutdown_hookv() #0 !dbg !41 {
  %1 = tail call i32 @ext_hook(i32 noundef -1), !dbg !42
  ret void, !dbg !43
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN9GlobalObjD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !44 {
  %2 = load i32, ptr %0, align 4, !dbg !45, !tbaa !46
  %3 = invoke i32 @ext_hook(i32 noundef %2)
          to label %4 unwind label %5, !dbg !48

4:                                                ; preds = %1
  ret void, !dbg !49

5:                                                ; preds = %1
  %6 = landingpad { ptr, i32 }
          catch ptr null, !dbg !48
  %7 = extractvalue { ptr, i32 } %6, 0, !dbg !48
  tail call void @__clang_call_terminate(ptr %7) #15, !dbg !48
  unreachable, !dbg !48
}

; Function Attrs: nofree nounwind
declare i32 @__cxa_atexit(ptr, ptr, ptr) local_unnamed_addr #6

; Function Attrs: uwtable
define internal void @__cxx_global_var_init.2() #7 section ".text.startup" comdat($inline_obj) personality ptr @__gxx_personality_v0 !dbg !50 {
  %1 = load atomic i8, ptr @_ZGV10inline_obj acquire, align 8, !dbg !51
  %2 = icmp eq i8 %1, 0, !dbg !51
  br i1 %2, label %3, label %10, !dbg !51

3:                                                ; preds = %0
  %4 = tail call i32 @__cxa_guard_acquire(ptr nonnull @_ZGV10inline_obj) #16, !dbg !51
  %5 = icmp eq i32 %4, 0, !dbg !51
  br i1 %5, label %10, label %6, !dbg !51

6:                                                ; preds = %3
  %7 = invoke i32 @ext_hook(i32 noundef 42)
          to label %8 unwind label %11, !dbg !52

8:                                                ; preds = %6
  store i32 %7, ptr @inline_obj, align 4, !dbg !55, !tbaa !46
  %9 = tail call i32 @__cxa_atexit(ptr nonnull @_ZN9GlobalObjD2Ev, ptr nonnull @inline_obj, ptr nonnull @__dso_handle) #16, !dbg !51
  tail call void @__cxa_guard_release(ptr nonnull @_ZGV10inline_obj) #16, !dbg !51
  br label %10, !dbg !51

10:                                               ; preds = %8, %3, %0
  ret void, !dbg !56

11:                                               ; preds = %6
  %12 = landingpad { ptr, i32 }
          cleanup, !dbg !56
  tail call void @__cxa_guard_abort(ptr nonnull @_ZGV10inline_obj) #16, !dbg !51
  resume { ptr, i32 } %12, !dbg !51
}

; Function Attrs: nofree nounwind
declare i32 @__cxa_guard_acquire(ptr) local_unnamed_addr #6

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nofree nounwind
declare void @__cxa_guard_abort(ptr) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare void @__cxa_guard_release(ptr) local_unnamed_addr #6

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z10call_maybei(i32 noundef %0) local_unnamed_addr #0 !dbg !57 {
  br i1 icmp ne (ptr @maybe_missing, ptr null), label %2, label %4, !dbg !58

2:                                                ; preds = %1
  %3 = tail call i32 @maybe_missing(i32 noundef %0), !dbg !59
  br label %6, !dbg !58

4:                                                ; preds = %1
  %5 = tail call noundef i32 @_Z12weak_defaulti(i32 noundef %0), !dbg !60
  br label %6, !dbg !58

6:                                                ; preds = %4, %2
  %7 = phi i32 [ %3, %2 ], [ %5, %4 ], !dbg !58
  ret i32 %7, !dbg !61
}

declare extern_weak i32 @maybe_missing(i32 noundef) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z11globals_sumv() local_unnamed_addr #2 !dbg !62 {
  %1 = load i32, ptr @global_obj, align 4, !dbg !63, !tbaa !46
  %2 = load i32, ptr @_ZL10static_obj, align 4, !dbg !64, !tbaa !46
  %3 = add nsw i32 %2, %1, !dbg !65
  %4 = load i32, ptr @inline_obj, align 4, !dbg !66, !tbaa !46
  %5 = add nsw i32 %3, %4, !dbg !67
  ret i32 %5, !dbg !68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local noundef ptr @_Z5placePv(ptr noundef returned writeonly %0) local_unnamed_addr #8 !dbg !69 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %0, i8 0, i64 64, i1 false), !dbg !70
  ret ptr %0, !dbg !73
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z7unplaceP4Wide(ptr nocapture noundef readnone %0) local_unnamed_addr #5 personality ptr @__gxx_personality_v0 !dbg !74 {
  %2 = invoke i32 @ext_hook(i32 noundef 1)
          to label %6 unwind label %3, !dbg !75

3:                                                ; preds = %1
  %4 = landingpad { ptr, i32 }
          catch ptr null, !dbg !75
  %5 = extractvalue { ptr, i32 } %4, 0, !dbg !75
  tail call void @__clang_call_terminate(ptr %5) #15, !dbg !75
  unreachable, !dbg !75

6:                                                ; preds = %1
  ret void, !dbg !78
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z9heap_widev() local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !79 {
  %1 = tail call noalias noundef nonnull align 64 dereferenceable(64) ptr @_ZnwmSt11align_val_t(i64 noundef 64, i64 noundef 64) #17, !dbg !80
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %1, i8 0, i64 64, i1 false), !dbg !81
  ret ptr %1, !dbg !83
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_ZnwmSt11align_val_t(i64 noundef, i64 noundef) local_unnamed_addr #9

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPvSt11align_val_t(ptr noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z9free_wideP4Wide(ptr noundef %0) local_unnamed_addr #5 personality ptr @__gxx_personality_v0 !dbg !84 {
  %2 = icmp eq ptr %0, null, !dbg !85
  br i1 %2, label %9, label %3, !dbg !85

3:                                                ; preds = %1
  %4 = invoke i32 @ext_hook(i32 noundef 1)
          to label %8 unwind label %5, !dbg !86

5:                                                ; preds = %3
  %6 = landingpad { ptr, i32 }
          catch ptr null, !dbg !86
  %7 = extractvalue { ptr, i32 } %6, 0, !dbg !86
  tail call void @__clang_call_terminate(ptr %7) #15, !dbg !86
  unreachable, !dbg !86

8:                                                ; preds = %3
  tail call void @_ZdlPvSt11align_val_t(ptr noundef nonnull %0, i64 noundef 64) #18, !dbg !85
  br label %9, !dbg !85

9:                                                ; preds = %8, %1
  ret void, !dbg !88
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z15heap_wide_arraym(i64 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !89 {
  %2 = icmp ugt i64 %0, 288230376151711743, !dbg !90
  %3 = shl i64 %0, 6, !dbg !90
  %4 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %3, i64 64), !dbg !90
  %5 = extractvalue { i64, i1 } %4, 1, !dbg !90
  %6 = or i1 %2, %5, !dbg !90
  %7 = extractvalue { i64, i1 } %4, 0, !dbg !90
  %8 = select i1 %6, i64 -1, i64 %7, !dbg !90
  %9 = tail call noalias noundef nonnull align 64 ptr @_ZnamSt11align_val_t(i64 noundef %8, i64 noundef 64) #17, !dbg !90
  %10 = getelementptr inbounds i8, ptr %9, i64 56, !dbg !90
  store i64 %0, ptr %10, align 8, !dbg !90
  %11 = getelementptr i8, ptr %9, i64 64, !dbg !90
  %12 = icmp eq i64 %0, 0, !dbg !90
  br i1 %12, label %14, label %13, !dbg !90

13:                                               ; preds = %1
  tail call void @llvm.memset.p0.i64(ptr align 64 %11, i8 0, i64 %3, i1 false), !dbg !91
  br label %14, !dbg !93

14:                                               ; preds = %13, %1
  ret ptr %11, !dbg !93
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.uadd.with.overflow.i64(i64, i64) #11

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_ZnamSt11align_val_t(i64 noundef, i64 noundef) local_unnamed_addr #9

; Function Attrs: nobuiltin nounwind
declare void @_ZdaPvSt11align_val_t(ptr noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z15free_wide_arrayP4Wide(ptr noundef %0) local_unnamed_addr #5 personality ptr @__gxx_personality_v0 !dbg !94 {
  %2 = icmp eq ptr %0, null, !dbg !95
  br i1 %2, label %20, label %3, !dbg !95

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -64, !dbg !95
  %5 = getelementptr inbounds i8, ptr %0, i64 -8, !dbg !95
  %6 = load i64, ptr %5, align 8, !dbg !95
  %7 = icmp eq i64 %6, 0, !dbg !95
  br i1 %7, label %19, label %8, !dbg !95

8:                                                ; preds = %3
  %9 = getelementptr inbounds %struct.Wide, ptr %0, i64 %6, !dbg !95
  br label %10, !dbg !96

10:                                               ; preds = %8, %16
  %11 = phi ptr [ %17, %16 ], [ %9, %8 ], !dbg !95
  %12 = invoke i32 @ext_hook(i32 noundef 1)
          to label %16 unwind label %13, !dbg !96

13:                                               ; preds = %10
  %14 = landingpad { ptr, i32 }
          catch ptr null, !dbg !96
  %15 = extractvalue { ptr, i32 } %14, 0, !dbg !96
  tail call void @__clang_call_terminate(ptr %15) #15, !dbg !96
  unreachable, !dbg !96

16:                                               ; preds = %10
  %17 = getelementptr inbounds %struct.Wide, ptr %11, i64 -1, !dbg !95
  %18 = icmp eq ptr %17, %0, !dbg !95
  br i1 %18, label %19, label %10, !dbg !95

19:                                               ; preds = %16, %3
  tail call void @_ZdaPvSt11align_val_t(ptr noundef nonnull %4, i64 noundef 64) #18, !dbg !95
  br label %20, !dbg !95

20:                                               ; preds = %19, %1
  ret void, !dbg !98
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z11raw_alignedm(i64 noundef %0) local_unnamed_addr #0 !dbg !99 {
  %2 = tail call noalias noundef nonnull align 128 ptr @_ZnwmSt11align_val_t(i64 noundef %0, i64 noundef 128) #19, !dbg !100
  ret ptr %2, !dbg !101
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z16raw_aligned_freePv(ptr noundef %0) local_unnamed_addr #5 !dbg !102 {
  tail call void @_ZdlPvSt11align_val_t(ptr noundef %0, i64 noundef 128) #16, !dbg !103
  ret void, !dbg !104
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noalias noundef ptr @_Z13nothrow_allocm(i64 noundef %0) local_unnamed_addr #5 !dbg !105 {
  %2 = icmp ugt i64 %0, 4611686018427387903, !dbg !106
  %3 = shl i64 %0, 2, !dbg !106
  %4 = select i1 %2, i64 -1, i64 %3, !dbg !106
  %5 = tail call noalias noundef ptr @_ZnamRKSt9nothrow_t(i64 noundef %4, ptr noundef nonnull align 1 dereferenceable(1) @_ZSt7nothrow) #20, !dbg !106
  ret ptr %5, !dbg !107
}

; Function Attrs: nobuiltin nounwind allocsize(0)
declare noalias noundef ptr @_ZnamRKSt9nothrow_t(i64 noundef, ptr noundef nonnull align 1 dereferenceable(1)) local_unnamed_addr #12

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #13 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #16
  tail call void @_ZSt9terminatev() #15
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #14

; Function Attrs: uwtable
define internal void @_GLOBAL__sub_I_l25_linkage_ctors_placement_new.cpp() #7 section ".text.startup" !dbg !108 {
  %1 = tail call i32 @ext_hook(i32 noundef 42), !dbg !109
  store i32 %1, ptr @global_obj, align 4, !dbg !113, !tbaa !46
  %2 = tail call i32 @__cxa_atexit(ptr nonnull @_ZN9GlobalObjD2Ev, ptr nonnull @global_obj, ptr nonnull @__dso_handle) #16, !dbg !114
  %3 = tail call i32 @ext_hook(i32 noundef 42), !dbg !115
  store i32 %3, ptr @_ZL10static_obj, align 4, !dbg !119, !tbaa !46
  %4 = tail call i32 @__cxa_atexit(ptr nonnull @_ZN9GlobalObjD2Ev, ptr nonnull @_ZL10static_obj, ptr nonnull @__dso_handle) #16, !dbg !120
  ret void
}

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nofree nounwind }
attributes #7 = { uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nobuiltin nounwind allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #13 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #15 = { noreturn nounwind }
attributes #16 = { nounwind }
attributes #17 = { builtin allocsize(0) }
attributes #18 = { builtin nounwind }
attributes #19 = { allocsize(0) }
attributes #20 = { builtin nounwind allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l25_linkage_ctors_placement_new.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "weak_default", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 16, column: 58, scope: !8)
!12 = !DILocation(line: 16, column: 49, scope: !8)
!13 = distinct !DISubprogram(name: "hidden_fn", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DILocation(line: 18, column: 71, scope: !13)
!15 = !DILocation(line: 18, column: 62, scope: !13)
!16 = distinct !DISubprogram(name: "protected_fn", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = !DILocation(line: 19, column: 77, scope: !16)
!18 = !DILocation(line: 19, column: 68, scope: !16)
!19 = distinct !DISubprogram(name: "public_fn", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = !DILocation(line: 10, column: 39, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "internal_helper", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!22 = distinct !DILocation(line: 20, column: 70, scope: !19)
!23 = !DILocation(line: 10, column: 45, scope: !21, inlinedAt: !22)
!24 = !{!25, !25, i64 0}
!25 = !{!"int", !26, i64 0}
!26 = !{!"omnipotent char", !27, i64 0}
!27 = !{!"Simple C++ TBAA"}
!28 = !DILocation(line: 10, column: 43, scope: !21, inlinedAt: !22)
!29 = !DILocation(line: 14, column: 42, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "static_func", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = distinct !DILocation(line: 20, column: 91, scope: !19)
!32 = !DILocation(line: 20, column: 89, scope: !19)
!33 = !DILocation(line: 20, column: 63, scope: !19)
!34 = distinct !DISubprogram(name: "early_init", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 22, column: 70, scope: !34)
!36 = !DILocation(line: 22, column: 75, scope: !34)
!37 = distinct !DISubprogram(name: "late_init", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!38 = !DILocation(line: 23, column: 67, scope: !37)
!39 = !DILocation(line: 23, column: 64, scope: !37)
!40 = !DILocation(line: 23, column: 80, scope: !37)
!41 = distinct !DISubprogram(name: "shutdown_hook", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 24, column: 52, scope: !41)
!43 = !DILocation(line: 24, column: 66, scope: !41)
!44 = distinct !DISubprogram(name: "~GlobalObj", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = !DILocation(line: 29, column: 27, scope: !44)
!46 = !{!47, !25, i64 0}
!47 = !{!"_ZTS9GlobalObj", !25, i64 0}
!48 = !DILocation(line: 29, column: 18, scope: !44)
!49 = !DILocation(line: 29, column: 31, scope: !44)
!50 = distinct !DISubprogram(name: "__cxx_global_var_init.2", scope: !1, file: !1, type: !9, flags: DIFlagArtificial, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = !DILocation(line: 0, scope: !50)
!52 = !DILocation(line: 28, column: 19, scope: !53, inlinedAt: !54)
!53 = distinct !DISubprogram(name: "GlobalObj", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!54 = distinct !DILocation(line: 33, column: 18, scope: !50)
!55 = !DILocation(line: 28, column: 17, scope: !53, inlinedAt: !54)
!56 = !DILocation(line: 33, column: 1, scope: !50)
!57 = distinct !DISubprogram(name: "call_maybe", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = !DILocation(line: 35, column: 32, scope: !57)
!59 = !DILocation(line: 35, column: 48, scope: !57)
!60 = !DILocation(line: 35, column: 67, scope: !57)
!61 = !DILocation(line: 35, column: 25, scope: !57)
!62 = distinct !DISubprogram(name: "globals_sum", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = !DILocation(line: 36, column: 39, scope: !62)
!64 = !DILocation(line: 36, column: 54, scope: !62)
!65 = !DILocation(line: 36, column: 41, scope: !62)
!66 = !DILocation(line: 36, column: 69, scope: !62)
!67 = !DILocation(line: 36, column: 56, scope: !62)
!68 = !DILocation(line: 36, column: 21, scope: !62)
!69 = distinct !DISubprogram(name: "place", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DILocation(line: 38, column: 53, scope: !71, inlinedAt: !72)
!71 = distinct !DISubprogram(name: "Wide", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = distinct !DILocation(line: 40, column: 51, scope: !69)
!73 = !DILocation(line: 40, column: 30, scope: !69)
!74 = distinct !DISubprogram(name: "unplace", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = !DILocation(line: 38, column: 74, scope: !76, inlinedAt: !77)
!76 = distinct !DISubprogram(name: "~Wide", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = distinct !DILocation(line: 41, column: 28, scope: !74)
!78 = !DILocation(line: 41, column: 37, scope: !74)
!79 = distinct !DISubprogram(name: "heap_wide", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!80 = !DILocation(line: 42, column: 28, scope: !79)
!81 = !DILocation(line: 38, column: 53, scope: !71, inlinedAt: !82)
!82 = distinct !DILocation(line: 42, column: 32, scope: !79)
!83 = !DILocation(line: 42, column: 21, scope: !79)
!84 = distinct !DISubprogram(name: "free_wide", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = !DILocation(line: 43, column: 27, scope: !84)
!86 = !DILocation(line: 38, column: 74, scope: !76, inlinedAt: !87)
!87 = distinct !DILocation(line: 43, column: 27, scope: !84)
!88 = !DILocation(line: 43, column: 37, scope: !84)
!89 = distinct !DISubprogram(name: "heap_wide_array", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = !DILocation(line: 44, column: 47, scope: !89)
!91 = !DILocation(line: 38, column: 53, scope: !71, inlinedAt: !92)
!92 = distinct !DILocation(line: 44, column: 47, scope: !89)
!93 = !DILocation(line: 44, column: 40, scope: !89)
!94 = distinct !DISubprogram(name: "free_wide_array", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DILocation(line: 45, column: 33, scope: !94)
!96 = !DILocation(line: 38, column: 74, scope: !76, inlinedAt: !97)
!97 = distinct !DILocation(line: 45, column: 33, scope: !94)
!98 = !DILocation(line: 45, column: 45, scope: !94)
!99 = distinct !DISubprogram(name: "raw_aligned", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DILocation(line: 46, column: 43, scope: !99)
!101 = !DILocation(line: 46, column: 36, scope: !99)
!102 = distinct !DISubprogram(name: "raw_aligned_free", scope: !1, file: !1, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!103 = !DILocation(line: 47, column: 34, scope: !102)
!104 = !DILocation(line: 47, column: 79, scope: !102)
!105 = distinct !DISubprogram(name: "nothrow_alloc", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = !DILocation(line: 48, column: 44, scope: !105)
!107 = !DILocation(line: 48, column: 37, scope: !105)
!108 = distinct !DISubprogram(linkageName: "_GLOBAL__sub_I_l25_linkage_ctors_placement_new.cpp", scope: !1, file: !1, type: !9, flags: DIFlagArtificial, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!109 = !DILocation(line: 28, column: 19, scope: !53, inlinedAt: !110)
!110 = distinct !DILocation(line: 31, column: 11, scope: !111, inlinedAt: !112)
!111 = distinct !DISubprogram(name: "__cxx_global_var_init", scope: !1, file: !1, type: !9, flags: DIFlagArtificial, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = distinct !DILocation(line: 0, scope: !108)
!113 = !DILocation(line: 28, column: 17, scope: !53, inlinedAt: !110)
!114 = !DILocation(line: 0, scope: !111, inlinedAt: !112)
!115 = !DILocation(line: 28, column: 19, scope: !53, inlinedAt: !116)
!116 = distinct !DILocation(line: 32, column: 18, scope: !117, inlinedAt: !118)
!117 = distinct !DISubprogram(name: "__cxx_global_var_init.1", scope: !1, file: !1, type: !9, flags: DIFlagArtificial, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!118 = distinct !DILocation(line: 0, scope: !108)
!119 = !DILocation(line: 28, column: 17, scope: !53, inlinedAt: !116)
!120 = !DILocation(line: 0, scope: !117, inlinedAt: !118)
