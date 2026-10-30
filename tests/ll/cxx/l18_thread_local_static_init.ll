; ModuleID = 'l18_thread_local_static_init.cpp'
source_filename = "l18_thread_local_static_init.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Registry = type { [8 x i32], i32 }

$__clang_call_terminate = comdat any

$_ZN8RegistryC2Ev = comdat any

$_ZTW10tl_dynamic = comdat any

$_ZTW11tl_registry = comdat any

$_ZTW10tl_counter = comdat any

@_ZZ8registryvE1r = internal global %struct.Registry zeroinitializer, align 32
@_ZGVZ8registryvE1r = internal global i64 0, align 8
@__dso_handle = external hidden global i8
@_ZZ10lazy_valueiE1v = internal unnamed_addr global i32 0, align 4
@_ZGVZ10lazy_valueiE1v = internal global i64 0, align 8
@_ZZ15constant_staticvE1k = internal unnamed_addr global i32 42, align 4
@tl_counter = dso_local thread_local global i32 0, align 4
@tl_dynamic = dso_local thread_local global i32 0, align 4
@tl_registry = dso_local thread_local global %struct.Registry zeroinitializer, align 32
@_ZL15tl_local_static = internal thread_local global i64 5, align 8
@_ZZ13func_scope_tlvE5calls = internal thread_local global i32 0, align 4
@_ZGVZ13func_scope_tlvE5calls = internal thread_local unnamed_addr global i1 false, align 1
@__tls_guard = internal thread_local global i8 0, align 1

@_ZN8RegistryD1Ev = dso_local unnamed_addr alias void (ptr), ptr @_ZN8RegistryD2Ev
@_ZTH11tl_registry = dso_local alias void (), ptr @_ZTH10tl_dynamic

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_ZN8RegistryD2Ev(ptr nocapture noundef nonnull readonly align 4 dereferenceable(36) %0) unnamed_addr #0 align 2 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = getelementptr inbounds %struct.Registry, ptr %0, i64 0, i32 1, !dbg !11
  %3 = load i32, ptr %2, align 4, !dbg !11, !tbaa !12
  %4 = sub nsw i32 0, %3, !dbg !17
  %5 = invoke i32 @compute_seed(i32 noundef %4)
          to label %6 unwind label %7, !dbg !18

6:                                                ; preds = %1
  ret void, !dbg !19

7:                                                ; preds = %1
  %8 = landingpad { ptr, i32 }
          catch ptr null, !dbg !18
  %9 = extractvalue { ptr, i32 } %8, 0, !dbg !18
  tail call void @__clang_call_terminate(ptr %9) #14, !dbg !18
  unreachable, !dbg !18
}

declare i32 @compute_seed(i32 noundef) local_unnamed_addr #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #2 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #8
  tail call void @_ZSt9terminatev() #14
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress uwtable
define dso_local noundef nonnull align 4 dereferenceable(36) ptr @_Z8registryv() local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !20 {
  %1 = load atomic i8, ptr @_ZGVZ8registryvE1r acquire, align 8, !dbg !21
  %2 = icmp eq i8 %1, 0, !dbg !21
  br i1 %2, label %3, label %9, !dbg !21, !prof !22

3:                                                ; preds = %0
  %4 = tail call i32 @__cxa_guard_acquire(ptr nonnull @_ZGVZ8registryvE1r) #8, !dbg !21
  %5 = icmp eq i32 %4, 0, !dbg !21
  br i1 %5, label %9, label %6, !dbg !21

6:                                                ; preds = %3
  invoke void @_ZN8RegistryC2Ev(ptr noundef nonnull align 4 dereferenceable(36) @_ZZ8registryvE1r)
          to label %7 unwind label %10, !dbg !23

7:                                                ; preds = %6
  %8 = tail call i32 @__cxa_atexit(ptr nonnull @_ZN8RegistryD2Ev, ptr nonnull @_ZZ8registryvE1r, ptr nonnull @__dso_handle) #8, !dbg !21
  tail call void @__cxa_guard_release(ptr nonnull @_ZGVZ8registryvE1r) #8, !dbg !21
  br label %9, !dbg !21

9:                                                ; preds = %7, %3, %0
  ret ptr @_ZZ8registryvE1r, !dbg !24

10:                                               ; preds = %6
  %11 = landingpad { ptr, i32 }
          cleanup, !dbg !25
  tail call void @__cxa_guard_abort(ptr nonnull @_ZGVZ8registryvE1r) #8, !dbg !21
  resume { ptr, i32 } %11, !dbg !21
}

; Function Attrs: nofree nounwind
declare i32 @__cxa_guard_acquire(ptr) local_unnamed_addr #4

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZN8RegistryC2Ev(ptr noundef nonnull align 4 dereferenceable(36) %0) unnamed_addr #3 comdat align 2 !dbg !26 {
  %2 = getelementptr inbounds %struct.Registry, ptr %0, i64 0, i32 1, !dbg !27
  %3 = tail call i32 @compute_seed(i32 noundef 1), !dbg !28
  store i32 %3, ptr %2, align 4, !dbg !27, !tbaa !12
  store <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>, ptr %0, align 4, !dbg !29, !tbaa !30
  ret void, !dbg !31
}

; Function Attrs: nofree nounwind
declare i32 @__cxa_atexit(ptr, ptr, ptr) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare void @__cxa_guard_abort(ptr) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare void @__cxa_guard_release(ptr) local_unnamed_addr #4

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z10lazy_valuei(i32 noundef %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !32 {
  %2 = load atomic i8, ptr @_ZGVZ10lazy_valueiE1v acquire, align 8, !dbg !33
  %3 = icmp eq i8 %2, 0, !dbg !33
  br i1 %3, label %4, label %10, !dbg !33, !prof !22

4:                                                ; preds = %1
  %5 = tail call i32 @__cxa_guard_acquire(ptr nonnull @_ZGVZ10lazy_valueiE1v) #8, !dbg !33
  %6 = icmp eq i32 %5, 0, !dbg !33
  br i1 %6, label %10, label %7, !dbg !33

7:                                                ; preds = %4
  %8 = invoke i32 @compute_seed(i32 noundef %0)
          to label %9 unwind label %12, !dbg !34

9:                                                ; preds = %7
  store i32 %8, ptr @_ZZ10lazy_valueiE1v, align 4, !dbg !33, !tbaa !30
  tail call void @__cxa_guard_release(ptr nonnull @_ZGVZ10lazy_valueiE1v) #8, !dbg !33
  br label %10, !dbg !33

10:                                               ; preds = %9, %4, %1
  %11 = load i32, ptr @_ZZ10lazy_valueiE1v, align 4, !dbg !35, !tbaa !30
  ret i32 %11, !dbg !36

12:                                               ; preds = %7
  %13 = landingpad { ptr, i32 }
          cleanup, !dbg !37
  tail call void @__cxa_guard_abort(ptr nonnull @_ZGVZ10lazy_valueiE1v) #8, !dbg !33
  resume { ptr, i32 } %13, !dbg !33
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z15constant_staticv() local_unnamed_addr #5 !dbg !38 {
  %1 = load i32, ptr @_ZZ15constant_staticvE1k, align 4, !dbg !39, !tbaa !30
  %2 = add nsw i32 %1, 1, !dbg !39
  store i32 %2, ptr @_ZZ15constant_staticvE1k, align 4, !dbg !39, !tbaa !30
  ret i32 %2, !dbg !40
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull) #6

; Function Attrs: uwtable
define internal fastcc void @__cxx_global_var_init.1() unnamed_addr #7 section ".text.startup" !dbg !41 {
  %1 = tail call i32 @compute_seed(i32 noundef 1), !dbg !42
  store i32 %1, ptr getelementptr inbounds (%struct.Registry, ptr @tl_registry, i64 0, i32 1), align 32, !dbg !44, !tbaa !12
  store <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>, ptr @tl_registry, align 32, !dbg !45, !tbaa !30
  %2 = tail call i32 @__cxa_thread_atexit(ptr nonnull @_ZN8RegistryD2Ev, ptr nonnull @tl_registry, ptr nonnull @__dso_handle) #8, !dbg !46
  ret void, !dbg !47
}

; Function Attrs: nounwind
declare i32 @__cxa_thread_atexit(ptr, ptr, ptr) local_unnamed_addr #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z7bump_tlv() local_unnamed_addr #9 !dbg !48 {
  %1 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_counter), !dbg !49
  %2 = load i32, ptr %1, align 4, !dbg !50, !tbaa !30
  %3 = add nsw i32 %2, 1, !dbg !50
  store i32 %3, ptr %1, align 4, !dbg !50, !tbaa !30
  ret i32 %3, !dbg !51
}

; Function Attrs: uwtable
define dso_local noundef i32 @_Z15read_tl_dynamicv() local_unnamed_addr #10 !dbg !52 {
  %1 = load i8, ptr @__tls_guard, align 1, !dbg !53
  %2 = icmp eq i8 %1, 0, !dbg !53
  br i1 %2, label %5, label %3, !dbg !53, !prof !56

3:                                                ; preds = %0
  %4 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_dynamic), !dbg !57
  br label %9, !dbg !53

5:                                                ; preds = %0
  store i8 1, ptr @__tls_guard, align 1, !dbg !53
  %6 = tail call ptr @llvm.invariant.start.p0(i64 1, ptr nonnull @__tls_guard), !dbg !53
  %7 = tail call i32 @compute_seed(i32 noundef 7), !dbg !58
  %8 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_dynamic), !dbg !61
  store i32 %7, ptr %8, align 4, !dbg !61, !tbaa !30
  tail call fastcc void @__cxx_global_var_init.1(), !dbg !53
  br label %9, !dbg !53

9:                                                ; preds = %3, %5
  %10 = phi ptr [ %4, %3 ], [ %8, %5 ], !dbg !57
  %11 = load i32, ptr %10, align 4, !dbg !57, !tbaa !30
  ret i32 %11, !dbg !62
}

; Function Attrs: uwtable
define weak_odr hidden noundef ptr @_ZTW10tl_dynamic() local_unnamed_addr #10 comdat {
  %1 = load i8, ptr @__tls_guard, align 1, !dbg !63
  %2 = icmp eq i8 %1, 0, !dbg !63
  br i1 %2, label %5, label %3, !dbg !63, !prof !56

3:                                                ; preds = %0
  %4 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_dynamic)
  br label %9, !dbg !63

5:                                                ; preds = %0
  store i8 1, ptr @__tls_guard, align 1, !dbg !63
  %6 = tail call ptr @llvm.invariant.start.p0(i64 1, ptr nonnull @__tls_guard), !dbg !63
  %7 = tail call i32 @compute_seed(i32 noundef 7), !dbg !64
  %8 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_dynamic), !dbg !66
  store i32 %7, ptr %8, align 4, !dbg !66, !tbaa !30
  tail call fastcc void @__cxx_global_var_init.1(), !dbg !63
  br label %9, !dbg !63

9:                                                ; preds = %3, %5
  %10 = phi ptr [ %4, %3 ], [ %8, %5 ]
  ret ptr %10
}

; Function Attrs: uwtable
define dso_local noundef i32 @_Z17tl_registry_countv() local_unnamed_addr #10 !dbg !67 {
  %1 = load i8, ptr @__tls_guard, align 1, !dbg !68
  %2 = icmp eq i8 %1, 0, !dbg !68
  br i1 %2, label %3, label %7, !dbg !68, !prof !56

3:                                                ; preds = %0
  store i8 1, ptr @__tls_guard, align 1, !dbg !68
  %4 = tail call ptr @llvm.invariant.start.p0(i64 1, ptr nonnull @__tls_guard), !dbg !68
  %5 = tail call i32 @compute_seed(i32 noundef 7), !dbg !70
  %6 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_dynamic), !dbg !72
  store i32 %5, ptr %6, align 4, !dbg !72, !tbaa !30
  tail call fastcc void @__cxx_global_var_init.1(), !dbg !68
  br label %7, !dbg !68

7:                                                ; preds = %0, %3
  %8 = tail call noundef align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_registry), !dbg !73
  %9 = getelementptr inbounds %struct.Registry, ptr %8, i64 0, i32 1, !dbg !74
  %10 = load i32, ptr %9, align 4, !dbg !74, !tbaa !12
  ret i32 %10, !dbg !75
}

; Function Attrs: uwtable
define weak_odr hidden noundef ptr @_ZTW11tl_registry() local_unnamed_addr #10 comdat {
  %1 = load i8, ptr @__tls_guard, align 1, !dbg !63
  %2 = icmp eq i8 %1, 0, !dbg !63
  br i1 %2, label %3, label %7, !dbg !63, !prof !56

3:                                                ; preds = %0
  store i8 1, ptr @__tls_guard, align 1, !dbg !63
  %4 = tail call ptr @llvm.invariant.start.p0(i64 1, ptr nonnull @__tls_guard), !dbg !63
  %5 = tail call i32 @compute_seed(i32 noundef 7), !dbg !64
  %6 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_dynamic), !dbg !66
  store i32 %5, ptr %6, align 4, !dbg !66, !tbaa !30
  tail call fastcc void @__cxx_global_var_init.1(), !dbg !63
  br label %7, !dbg !63

7:                                                ; preds = %0, %3
  %8 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_registry)
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z17bump_local_staticv() local_unnamed_addr #9 !dbg !76 {
  %1 = tail call align 8 ptr @llvm.threadlocal.address.p0(ptr align 8 @_ZL15tl_local_static), !dbg !77
  %2 = load i64, ptr %1, align 8, !dbg !78, !tbaa !79
  %3 = add nsw i64 %2, 3, !dbg !78
  store i64 %3, ptr %1, align 8, !dbg !78, !tbaa !79
  ret i64 %3, !dbg !81
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @_Z10tl_addressv() local_unnamed_addr #11 !dbg !82 {
  %1 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_counter), !dbg !83
  ret ptr %1, !dbg !84
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z13func_scope_tlv() local_unnamed_addr #3 !dbg !85 {
  %1 = load i1, ptr @_ZGVZ13func_scope_tlvE5calls, align 1, !dbg !86
  br i1 %1, label %2, label %4, !dbg !86, !prof !87

2:                                                ; preds = %0
  %3 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_ZZ13func_scope_tlvE5calls), !dbg !88
  br label %7, !dbg !86

4:                                                ; preds = %0
  %5 = tail call i32 @compute_seed(i32 noundef 3), !dbg !89
  %6 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_ZZ13func_scope_tlvE5calls), !dbg !86
  store i32 %5, ptr %6, align 4, !dbg !86, !tbaa !30
  store i1 true, ptr @_ZGVZ13func_scope_tlvE5calls, align 1, !dbg !86
  br label %7, !dbg !86

7:                                                ; preds = %2, %4
  %8 = phi ptr [ %3, %2 ], [ %6, %4 ], !dbg !88
  %9 = load i32, ptr %8, align 4, !dbg !90, !tbaa !30
  %10 = add nsw i32 %9, 1, !dbg !90
  store i32 %10, ptr %8, align 4, !dbg !90, !tbaa !30
  ret i32 %10, !dbg !91
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z12registry_sumv() local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !92 {
  %1 = load atomic i8, ptr @_ZGVZ8registryvE1r acquire, align 8, !dbg !93
  %2 = icmp eq i8 %1, 0, !dbg !93
  br i1 %2, label %3, label %11, !dbg !93, !prof !22

3:                                                ; preds = %0
  %4 = tail call i32 @__cxa_guard_acquire(ptr nonnull @_ZGVZ8registryvE1r) #8, !dbg !93
  %5 = icmp eq i32 %4, 0, !dbg !93
  br i1 %5, label %11, label %6, !dbg !93

6:                                                ; preds = %3
  invoke void @_ZN8RegistryC2Ev(ptr noundef nonnull align 4 dereferenceable(36) @_ZZ8registryvE1r)
          to label %7 unwind label %9, !dbg !95

7:                                                ; preds = %6
  %8 = tail call i32 @__cxa_atexit(ptr nonnull @_ZN8RegistryD2Ev, ptr nonnull @_ZZ8registryvE1r, ptr nonnull @__dso_handle) #8, !dbg !93
  tail call void @__cxa_guard_release(ptr nonnull @_ZGVZ8registryvE1r) #8, !dbg !93
  br label %11, !dbg !93

9:                                                ; preds = %6
  %10 = landingpad { ptr, i32 }
          cleanup, !dbg !96
  tail call void @__cxa_guard_abort(ptr nonnull @_ZGVZ8registryvE1r) #8, !dbg !93
  resume { ptr, i32 } %10, !dbg !93

11:                                               ; preds = %0, %3, %7
  %12 = load <8 x i32>, ptr @_ZZ8registryvE1r, align 32, !dbg !97, !tbaa !30
  %13 = load i32, ptr getelementptr inbounds (%struct.Registry, ptr @_ZZ8registryvE1r, i64 0, i32 1), align 32, !dbg !98, !tbaa !12
  %14 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %12), !dbg !99
  %15 = add i32 %14, %13, !dbg !99
  ret i32 %15, !dbg !100
}

; Function Attrs: uwtable
define dso_local void @_ZTH10tl_dynamic() #7 !dbg !54 {
  %1 = load i8, ptr @__tls_guard, align 1, !dbg !63
  %2 = icmp eq i8 %1, 0, !dbg !63
  br i1 %2, label %3, label %7, !dbg !63, !prof !56

3:                                                ; preds = %0
  store i8 1, ptr @__tls_guard, align 1, !dbg !63
  %4 = tail call ptr @llvm.invariant.start.p0(i64 1, ptr nonnull @__tls_guard), !dbg !63
  %5 = tail call i32 @compute_seed(i32 noundef 7), !dbg !64
  %6 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_dynamic), !dbg !66
  store i32 %5, ptr %6, align 4, !dbg !66, !tbaa !30
  tail call fastcc void @__cxx_global_var_init.1(), !dbg !63
  br label %7, !dbg !63

7:                                                ; preds = %3, %0
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare ptr @llvm.invariant.start.p0(i64 immarg, ptr nocapture) #12

; Function Attrs: uwtable
define weak_odr hidden noundef ptr @_ZTW10tl_counter() local_unnamed_addr #10 comdat {
  %1 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tl_counter)
  ret ptr %1
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #13

attributes #0 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nofree nounwind }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nounwind }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #13 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l18_thread_local_static_init.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "~Registry", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 10, column: 39, scope: !8)
!12 = !{!13, !16, i64 32}
!13 = !{!"_ZTS8Registry", !14, i64 0, !16, i64 32}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !{!"int", !14, i64 0}
!17 = !DILocation(line: 10, column: 38, scope: !8)
!18 = !DILocation(line: 10, column: 25, scope: !8)
!19 = !DILocation(line: 10, column: 47, scope: !8)
!20 = distinct !DISubprogram(name: "registry", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = !DILocation(line: 13, column: 3, scope: !20)
!22 = !{!"branch_weights", i32 1, i32 1048575}
!23 = !DILocation(line: 13, column: 19, scope: !20)
!24 = !DILocation(line: 14, column: 3, scope: !20)
!25 = !DILocation(line: 15, column: 1, scope: !20)
!26 = distinct !DISubprogram(name: "Registry", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = !DILocation(line: 7, column: 16, scope: !26)
!28 = !DILocation(line: 7, column: 22, scope: !26)
!29 = !DILocation(line: 7, column: 80, scope: !26)
!30 = !{!16, !16, i64 0}
!31 = !DILocation(line: 7, column: 85, scope: !26)
!32 = distinct !DISubprogram(name: "lazy_value", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DILocation(line: 18, column: 3, scope: !32)
!34 = !DILocation(line: 18, column: 18, scope: !32)
!35 = !DILocation(line: 19, column: 10, scope: !32)
!36 = !DILocation(line: 19, column: 3, scope: !32)
!37 = !DILocation(line: 20, column: 1, scope: !32)
!38 = distinct !DISubprogram(name: "constant_static", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = !DILocation(line: 24, column: 10, scope: !38)
!40 = !DILocation(line: 24, column: 3, scope: !38)
!41 = distinct !DISubprogram(name: "__cxx_global_var_init.1", scope: !1, file: !1, type: !9, flags: DIFlagArtificial, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = !DILocation(line: 7, column: 22, scope: !26, inlinedAt: !43)
!43 = distinct !DILocation(line: 29, column: 23, scope: !41)
!44 = !DILocation(line: 7, column: 16, scope: !26, inlinedAt: !43)
!45 = !DILocation(line: 7, column: 80, scope: !26, inlinedAt: !43)
!46 = !DILocation(line: 0, scope: !41)
!47 = !DILocation(line: 29, column: 23, scope: !41)
!48 = distinct !DISubprogram(name: "bump_tl", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DILocation(line: 32, column: 26, scope: !48)
!50 = !DILocation(line: 32, column: 24, scope: !48)
!51 = !DILocation(line: 32, column: 17, scope: !48)
!52 = distinct !DISubprogram(name: "read_tl_dynamic", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = !DILocation(line: 0, scope: !54, inlinedAt: !55)
!54 = distinct !DISubprogram(linkageName: "__tls_init", scope: !1, file: !1, type: !9, flags: DIFlagArtificial, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = distinct !DILocation(line: 33, column: 32, scope: !52)
!56 = !{!"branch_weights", i32 1, i32 1023}
!57 = !DILocation(line: 33, column: 32, scope: !52)
!58 = !DILocation(line: 28, column: 31, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "__cxx_global_var_init", scope: !1, file: !1, type: !9, flags: DIFlagArtificial, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 0, scope: !54, inlinedAt: !55)
!61 = !DILocation(line: 0, scope: !59, inlinedAt: !60)
!62 = !DILocation(line: 33, column: 25, scope: !52)
!63 = !DILocation(line: 0, scope: !54)
!64 = !DILocation(line: 28, column: 31, scope: !59, inlinedAt: !65)
!65 = distinct !DILocation(line: 0, scope: !54)
!66 = !DILocation(line: 0, scope: !59, inlinedAt: !65)
!67 = distinct !DISubprogram(name: "tl_registry_count", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 0, scope: !54, inlinedAt: !69)
!69 = distinct !DILocation(line: 34, column: 34, scope: !67)
!70 = !DILocation(line: 28, column: 31, scope: !59, inlinedAt: !71)
!71 = distinct !DILocation(line: 0, scope: !54, inlinedAt: !69)
!72 = !DILocation(line: 0, scope: !59, inlinedAt: !71)
!73 = !DILocation(line: 34, column: 34, scope: !67)
!74 = !DILocation(line: 34, column: 46, scope: !67)
!75 = !DILocation(line: 34, column: 27, scope: !67)
!76 = distinct !DISubprogram(name: "bump_local_static", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = !DILocation(line: 35, column: 35, scope: !76)
!78 = !DILocation(line: 35, column: 51, scope: !76)
!79 = !{!80, !80, i64 0}
!80 = !{!"long", !14, i64 0}
!81 = !DILocation(line: 35, column: 28, scope: !76)
!82 = distinct !DISubprogram(name: "tl_address", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = !DILocation(line: 37, column: 29, scope: !82)
!84 = !DILocation(line: 37, column: 21, scope: !82)
!85 = distinct !DISubprogram(name: "func_scope_tl", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = !DILocation(line: 40, column: 3, scope: !85)
!87 = !{!"branch_weights", i32 1023, i32 1}
!88 = !DILocation(line: 41, column: 12, scope: !85)
!89 = !DILocation(line: 40, column: 28, scope: !85)
!90 = !DILocation(line: 41, column: 10, scope: !85)
!91 = !DILocation(line: 41, column: 3, scope: !85)
!92 = distinct !DISubprogram(name: "registry_sum", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DILocation(line: 13, column: 3, scope: !20, inlinedAt: !94)
!94 = distinct !DILocation(line: 45, column: 17, scope: !92)
!95 = !DILocation(line: 13, column: 19, scope: !20, inlinedAt: !94)
!96 = !DILocation(line: 15, column: 1, scope: !20, inlinedAt: !94)
!97 = !DILocation(line: 47, column: 36, scope: !92)
!98 = !DILocation(line: 48, column: 16, scope: !92)
!99 = !DILocation(line: 48, column: 12, scope: !92)
!100 = !DILocation(line: 48, column: 3, scope: !92)
