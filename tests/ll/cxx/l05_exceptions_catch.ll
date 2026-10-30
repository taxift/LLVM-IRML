; ModuleID = 'l05_exceptions_catch.cpp'
source_filename = "l05_exceptions_catch.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::exception_ptr" = type { ptr }

$_ZNSt16invalid_argumentC2B8ne180100EPKc = comdat any

$_ZNSt14overflow_errorC2B8ne180100EPKc = comdat any

$__clang_call_terminate = comdat any

$_ZTS7MyError = comdat any

$_ZTI7MyError = comdat any

@.str = private unnamed_addr constant [9 x i8] c"negative\00", align 1
@_ZTISt16invalid_argument = external constant ptr
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS7MyError = linkonce_odr dso_local constant [9 x i8] c"7MyError\00", comdat, align 1
@_ZTI7MyError = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS7MyError }, comdat, align 8
@.str.1 = private unnamed_addr constant [4 x i8] c"big\00", align 1
@_ZTISt14overflow_error = external constant ptr
@_ZTIi = external constant ptr
@_ZTISt13runtime_error = external constant ptr
@_ZTISt9exception = external constant ptr
@_ZTVSt16invalid_argument = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTVSt14overflow_error = external unnamed_addr constant { [5 x ptr] }, align 8

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z11might_throwi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = icmp slt i32 %0, 0, !dbg !11
  br i1 %2, label %3, label %8, !dbg !12

3:                                                ; preds = %1
  %4 = tail call ptr @__cxa_allocate_exception(i64 16) #11, !dbg !13
  invoke void @_ZNSt16invalid_argumentC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull @.str)
          to label %5 unwind label %6, !dbg !14

5:                                                ; preds = %3
  tail call void @__cxa_throw(ptr nonnull %4, ptr nonnull @_ZTISt16invalid_argument, ptr nonnull @_ZNSt16invalid_argumentD1Ev) #12, !dbg !13
  unreachable, !dbg !13

6:                                                ; preds = %3
  %7 = landingpad { ptr, i32 }
          cleanup, !dbg !15
  br label %25, !dbg !13

8:                                                ; preds = %1
  %9 = icmp eq i32 %0, 0, !dbg !16
  br i1 %9, label %10, label %12, !dbg !17

10:                                               ; preds = %8
  %11 = tail call ptr @__cxa_allocate_exception(i64 4) #11, !dbg !18
  store i32 42, ptr %11, align 16, !dbg !19, !tbaa !20
  tail call void @__cxa_throw(ptr nonnull %11, ptr nonnull @_ZTI7MyError, ptr null) #12, !dbg !18
  unreachable, !dbg !18

12:                                               ; preds = %8
  %13 = icmp ugt i32 %0, 1000, !dbg !25
  br i1 %13, label %14, label %19, !dbg !26

14:                                               ; preds = %12
  %15 = tail call ptr @__cxa_allocate_exception(i64 16) #11, !dbg !27
  invoke void @_ZNSt14overflow_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %15, ptr noundef nonnull @.str.1)
          to label %16 unwind label %17, !dbg !28

16:                                               ; preds = %14
  tail call void @__cxa_throw(ptr nonnull %15, ptr nonnull @_ZTISt14overflow_error, ptr nonnull @_ZNSt14overflow_errorD1Ev) #12, !dbg !27
  unreachable, !dbg !27

17:                                               ; preds = %14
  %18 = landingpad { ptr, i32 }
          cleanup, !dbg !15
  br label %25, !dbg !27

19:                                               ; preds = %12
  %20 = icmp eq i32 %0, 7, !dbg !29
  br i1 %20, label %21, label %23, !dbg !30

21:                                               ; preds = %19
  %22 = tail call ptr @__cxa_allocate_exception(i64 4) #11, !dbg !31
  store i32 7, ptr %22, align 16, !dbg !31, !tbaa !32
  tail call void @__cxa_throw(ptr nonnull %22, ptr nonnull @_ZTIi, ptr null) #12, !dbg !31
  unreachable, !dbg !31

23:                                               ; preds = %19
  %24 = shl nuw nsw i32 %0, 1, !dbg !33
  ret i32 %24, !dbg !34

25:                                               ; preds = %17, %6
  %26 = phi ptr [ %15, %17 ], [ %4, %6 ]
  %27 = phi { ptr, i32 } [ %18, %17 ], [ %7, %6 ]
  tail call void @__cxa_free_exception(ptr %26) #11, !dbg !35
  resume { ptr, i32 } %27, !dbg !13
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt16invalid_argumentC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !36 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !38
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt16invalid_argument, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !39, !tbaa !40
  ret void, !dbg !42
}

declare i32 @__gxx_personality_v0(...)

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt16invalid_argumentD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #1

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt14overflow_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !43 {
  tail call void @_ZNSt13runtime_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !44
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt14overflow_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !45, !tbaa !40
  ret void, !dbg !46
}

; Function Attrs: nounwind
declare void @_ZNSt14overflow_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #1

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z8classifyi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !47 {
  %2 = invoke noundef i32 @_Z11might_throwi(i32 noundef %0)
          to label %25 unwind label %3, !dbg !48, !range !49

3:                                                ; preds = %1
  %4 = landingpad { ptr, i32 }
          catch ptr @_ZTISt16invalid_argument
          catch ptr @_ZTISt13runtime_error
          catch ptr @_ZTI7MyError
          catch ptr null, !dbg !50
  %5 = extractvalue { ptr, i32 } %4, 0, !dbg !50
  %6 = extractvalue { ptr, i32 } %4, 1, !dbg !50
  %7 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTISt16invalid_argument) #11, !dbg !51
  %8 = icmp eq i32 %6, %7, !dbg !51
  br i1 %8, label %9, label %11, !dbg !51

9:                                                ; preds = %3
  %10 = tail call ptr @__cxa_begin_catch(ptr %5) #11, !dbg !52
  br label %23

11:                                               ; preds = %3
  %12 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTISt13runtime_error) #11, !dbg !51
  %13 = icmp eq i32 %6, %12, !dbg !51
  br i1 %13, label %14, label %16, !dbg !51

14:                                               ; preds = %11
  %15 = tail call ptr @__cxa_begin_catch(ptr %5) #11, !dbg !53
  br label %23

16:                                               ; preds = %11
  %17 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTI7MyError) #11, !dbg !51
  %18 = icmp eq i32 %6, %17, !dbg !51
  %19 = tail call ptr @__cxa_begin_catch(ptr %5) #11, !dbg !54
  br i1 %18, label %20, label %23, !dbg !51

20:                                               ; preds = %16
  %21 = load i32, ptr %19, align 4, !dbg !55, !tbaa.struct !56
  %22 = sub nsw i32 0, %21, !dbg !57
  br label %23

23:                                               ; preds = %16, %20, %14, %9
  %24 = phi i32 [ %22, %20 ], [ -2, %14 ], [ -1, %9 ], [ -1000, %16 ]
  tail call void @__cxa_end_catch(), !dbg !54
  br label %25, !dbg !50

25:                                               ; preds = %23, %1
  %26 = phi i32 [ %2, %1 ], [ %24, %23 ], !dbg !54
  ret i32 %26, !dbg !50
}

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.eh.typeid.for(ptr) #2

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z6nestedi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !58 {
  %2 = invoke noundef i32 @_Z11might_throwi(i32 noundef %0)
          to label %32 unwind label %3, !dbg !59, !range !49

3:                                                ; preds = %1
  %4 = landingpad { ptr, i32 }
          catch ptr @_ZTI7MyError
          catch ptr @_ZTISt9exception, !dbg !60
  %5 = extractvalue { ptr, i32 } %4, 0, !dbg !60
  %6 = extractvalue { ptr, i32 } %4, 1, !dbg !60
  %7 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTI7MyError) #11, !dbg !61
  %8 = icmp eq i32 %6, %7, !dbg !61
  br i1 %8, label %9, label %16, !dbg !61

9:                                                ; preds = %3
  %10 = tail call ptr @__cxa_begin_catch(ptr %5) #11, !dbg !61
  invoke void @__cxa_rethrow() #12
          to label %38 unwind label %11, !dbg !62

11:                                               ; preds = %9
  %12 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI7MyError
          catch ptr @_ZTISt9exception, !dbg !60
  invoke void @__cxa_end_catch()
          to label %13 unwind label %35, !dbg !63

13:                                               ; preds = %11
  %14 = extractvalue { ptr, i32 } %12, 1, !dbg !60
  %15 = extractvalue { ptr, i32 } %12, 0, !dbg !60
  br label %16, !dbg !63

16:                                               ; preds = %13, %3
  %17 = phi i32 [ %14, %13 ], [ %6, %3 ], !dbg !60
  %18 = phi ptr [ %15, %13 ], [ %5, %3 ], !dbg !60
  %19 = phi { ptr, i32 } [ %12, %13 ], [ %4, %3 ], !dbg !64
  %20 = icmp eq i32 %17, %7, !dbg !64
  br i1 %20, label %21, label %25, !dbg !64

21:                                               ; preds = %16
  %22 = tail call ptr @__cxa_begin_catch(ptr %18) #11, !dbg !65
  %23 = load i32, ptr %22, align 4, !dbg !66, !tbaa !20
  %24 = add nsw i32 %23, 1, !dbg !67
  br label %30

25:                                               ; preds = %16
  %26 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTISt9exception) #11, !dbg !64
  %27 = icmp eq i32 %17, %26, !dbg !64
  br i1 %27, label %28, label %34, !dbg !64

28:                                               ; preds = %25
  %29 = tail call ptr @__cxa_begin_catch(ptr %18) #11, !dbg !64
  br label %30

30:                                               ; preds = %28, %21
  %31 = phi i32 [ 0, %28 ], [ %24, %21 ]
  tail call void @__cxa_end_catch(), !dbg !68
  br label %32, !dbg !60

32:                                               ; preds = %30, %1
  %33 = phi i32 [ %2, %1 ], [ %31, %30 ], !dbg !68
  ret i32 %33, !dbg !60

34:                                               ; preds = %25
  resume { ptr, i32 } %19, !dbg !64

35:                                               ; preds = %11
  %36 = landingpad { ptr, i32 }
          catch ptr null, !dbg !63
  %37 = extractvalue { ptr, i32 } %36, 0, !dbg !63
  tail call void @__clang_call_terminate(ptr %37) #13, !dbg !63
  unreachable, !dbg !63

38:                                               ; preds = %9
  unreachable
}

declare void @__cxa_rethrow() local_unnamed_addr

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #3 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #11
  tail call void @_ZSt9terminatev() #13
  unreachable
}

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z8safe_addii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !69 {
  %3 = add nsw i32 %1, %0, !dbg !70
  ret i32 %3, !dbg !71
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z13call_noexcepti(i32 noundef %0) local_unnamed_addr #5 personality ptr @__gxx_personality_v0 !dbg !72 {
  %2 = invoke noundef i32 @_Z11might_throwi(i32 noundef %0)
          to label %3 unwind label %4, !dbg !73, !range !49

3:                                                ; preds = %1
  ret void, !dbg !74

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          catch ptr null, !dbg !73
  %6 = extractvalue { ptr, i32 } %5, 0, !dbg !73
  tail call void @__clang_call_terminate(ptr %6) #13, !dbg !73
  unreachable, !dbg !73
}

; Function Attrs: mustprogress uwtable
define dso_local noundef nonnull ptr @_Z11make_holderi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !75 {
  %2 = tail call noalias noundef nonnull dereferenceable(4) ptr @_Znwm(i64 noundef 4) #14, !dbg !76
  %3 = invoke noundef i32 @_Z11might_throwi(i32 noundef %0)
          to label %14 unwind label %4, !dbg !77, !range !49

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          catch ptr null, !dbg !80
  %6 = extractvalue { ptr, i32 } %5, 0, !dbg !80
  %7 = tail call ptr @__cxa_begin_catch(ptr %6) #11, !dbg !81
  store i32 -1, ptr %2, align 4, !dbg !82, !tbaa !83
  invoke void @__cxa_rethrow()
          to label %8 unwind label %9, !dbg !80

8:                                                ; preds = %4
  unreachable, !dbg !80

9:                                                ; preds = %4
  %10 = landingpad { ptr, i32 }
          cleanup, !dbg !80
  invoke void @__cxa_end_catch()
          to label %15 unwind label %11, !dbg !80

11:                                               ; preds = %9
  %12 = landingpad { ptr, i32 }
          catch ptr null, !dbg !80
  %13 = extractvalue { ptr, i32 } %12, 0, !dbg !80
  tail call void @__clang_call_terminate(ptr %13) #13, !dbg !80
  unreachable, !dbg !80

14:                                               ; preds = %1
  store i32 %3, ptr %2, align 4, !dbg !85, !tbaa !83
  ret ptr %2, !dbg !86

15:                                               ; preds = %9
  tail call void @_ZdlPv(ptr noundef nonnull %2) #15, !dbg !76
  resume { ptr, i32 } %10, !dbg !76
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #6

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #7

; Function Attrs: mustprogress uwtable
define dso_local void @_Z7capturei(ptr dead_on_unwind noalias writable sret(%"class.std::exception_ptr") align 8 %0, i32 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !87 {
  %3 = invoke noundef i32 @_Z11might_throwi(i32 noundef %1)
          to label %8 unwind label %4, !dbg !88, !range !49

4:                                                ; preds = %2
  %5 = landingpad { ptr, i32 }
          catch ptr null, !dbg !89
  %6 = extractvalue { ptr, i32 } %5, 0, !dbg !89
  %7 = tail call ptr @__cxa_begin_catch(ptr %6) #11, !dbg !90
  tail call void @_ZSt17current_exceptionv(ptr dead_on_unwind writable sret(%"class.std::exception_ptr") align 8 %0) #11, !dbg !91
  tail call void @__cxa_end_catch(), !dbg !92
  br label %9

8:                                                ; preds = %2
  store ptr null, ptr %0, align 8, !dbg !93, !tbaa !97
  br label %9, !dbg !100

9:                                                ; preds = %8, %4
  ret void, !dbg !89
}

; Function Attrs: nounwind
declare void @_ZSt17current_exceptionv(ptr dead_on_unwind writable sret(%"class.std::exception_ptr") align 8) local_unnamed_addr #1

; Function Attrs: mustprogress noreturn uwtable
define dso_local void @_Z11rethrow_ptrSt13exception_ptr(ptr noundef nonnull %0) local_unnamed_addr #8 personality ptr @__gxx_personality_v0 !dbg !101 {
  %2 = alloca %"class.std::exception_ptr", align 8
  call void @_ZNSt13exception_ptrC1ERKS_(ptr noundef nonnull align 8 dereferenceable(8) %2, ptr noundef nonnull align 8 dereferenceable(8) %0) #11, !dbg !102
  invoke void @_ZSt17rethrow_exceptionSt13exception_ptr(ptr noundef nonnull %2) #12
          to label %3 unwind label %4, !dbg !103

3:                                                ; preds = %1
  unreachable, !dbg !103

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !104
  call void @_ZNSt13exception_ptrD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %2) #11, !dbg !103
  resume { ptr, i32 } %5, !dbg !103
}

; Function Attrs: noreturn
declare void @_ZSt17rethrow_exceptionSt13exception_ptr(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind
declare void @_ZNSt13exception_ptrC1ERKS_(ptr noundef nonnull align 8 dereferenceable(8), ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #1

; Function Attrs: nounwind
declare void @_ZNSt13exception_ptrD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #1

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #10

declare void @_ZNSt13runtime_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #10

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nofree nosync nounwind memory(none) }
attributes #3 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { noreturn "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nounwind }
attributes #12 = { noreturn }
attributes #13 = { noreturn nounwind }
attributes #14 = { builtin allocsize(0) }
attributes #15 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l05_exceptions_catch.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "might_throw", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 9, scope: !8)
!12 = !DILocation(line: 8, column: 7, scope: !8)
!13 = !DILocation(line: 8, column: 14, scope: !8)
!14 = !DILocation(line: 8, column: 20, scope: !8)
!15 = !DILocation(line: 13, column: 1, scope: !8)
!16 = !DILocation(line: 9, column: 9, scope: !8)
!17 = !DILocation(line: 9, column: 7, scope: !8)
!18 = !DILocation(line: 9, column: 15, scope: !8)
!19 = !DILocation(line: 9, column: 28, scope: !8)
!20 = !{!21, !22, i64 0}
!21 = !{!"_ZTS7MyError", !22, i64 0}
!22 = !{!"int", !23, i64 0}
!23 = !{!"omnipotent char", !24, i64 0}
!24 = !{!"Simple C++ TBAA"}
!25 = !DILocation(line: 10, column: 9, scope: !8)
!26 = !DILocation(line: 10, column: 7, scope: !8)
!27 = !DILocation(line: 10, column: 17, scope: !8)
!28 = !DILocation(line: 10, column: 23, scope: !8)
!29 = !DILocation(line: 11, column: 9, scope: !8)
!30 = !DILocation(line: 11, column: 7, scope: !8)
!31 = !DILocation(line: 11, column: 15, scope: !8)
!32 = !{!22, !22, i64 0}
!33 = !DILocation(line: 12, column: 12, scope: !8)
!34 = !DILocation(line: 12, column: 3, scope: !8)
!35 = !DILocation(line: 0, scope: !8)
!36 = distinct !DISubprogram(name: "invalid_argument", scope: !37, file: !37, line: 140, type: !9, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!38 = !DILocation(line: 140, column: 70, scope: !36)
!39 = !DILocation(line: 140, column: 87, scope: !36)
!40 = !{!41, !41, i64 0}
!41 = !{!"vtable pointer", !24, i64 0}
!42 = !DILocation(line: 140, column: 88, scope: !36)
!43 = distinct !DISubprogram(name: "overflow_error", scope: !37, file: !37, line: 187, type: !9, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = !DILocation(line: 187, column: 68, scope: !43)
!45 = !DILocation(line: 187, column: 87, scope: !43)
!46 = !DILocation(line: 187, column: 88, scope: !43)
!47 = distinct !DISubprogram(name: "classify", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DILocation(line: 17, column: 12, scope: !47)
!49 = !{i32 2, i32 2001}
!50 = !DILocation(line: 27, column: 1, scope: !47)
!51 = !DILocation(line: 18, column: 3, scope: !47)
!52 = !DILocation(line: 22, column: 3, scope: !47)
!53 = !DILocation(line: 24, column: 3, scope: !47)
!54 = !DILocation(line: 0, scope: !47)
!55 = !DILocation(line: 26, column: 3, scope: !47)
!56 = !{i64 0, i64 4, !32}
!57 = !DILocation(line: 23, column: 12, scope: !47)
!58 = distinct !DISubprogram(name: "nested", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!59 = !DILocation(line: 32, column: 14, scope: !58)
!60 = !DILocation(line: 41, column: 1, scope: !58)
!61 = !DILocation(line: 33, column: 5, scope: !58)
!62 = !DILocation(line: 34, column: 7, scope: !58)
!63 = !DILocation(line: 35, column: 5, scope: !58)
!64 = !DILocation(line: 36, column: 3, scope: !58)
!65 = !DILocation(line: 40, column: 3, scope: !58)
!66 = !DILocation(line: 37, column: 14, scope: !58)
!67 = !DILocation(line: 37, column: 19, scope: !58)
!68 = !DILocation(line: 0, scope: !58)
!69 = distinct !DISubprogram(name: "safe_add", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DILocation(line: 43, column: 48, scope: !69)
!71 = !DILocation(line: 43, column: 39, scope: !69)
!72 = distinct !DISubprogram(name: "call_noexcept", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 45, column: 44, scope: !72)
!74 = !DILocation(line: 45, column: 60, scope: !72)
!75 = distinct !DISubprogram(name: "make_holder", scope: !1, file: !1, line: 55, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DILocation(line: 55, column: 37, scope: !75)
!77 = !DILocation(line: 49, column: 25, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "Holder", scope: !1, file: !1, line: 49, type: !9, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = distinct !DILocation(line: 55, column: 41, scope: !75)
!80 = !DILocation(line: 52, column: 3, scope: !78, inlinedAt: !79)
!81 = !DILocation(line: 50, column: 3, scope: !78, inlinedAt: !79)
!82 = !DILocation(line: 51, column: 7, scope: !78, inlinedAt: !79)
!83 = !{!84, !22, i64 0}
!84 = !{!"_ZTS6Holder", !22, i64 0}
!85 = !DILocation(line: 49, column: 23, scope: !78, inlinedAt: !79)
!86 = !DILocation(line: 55, column: 30, scope: !75)
!87 = distinct !DISubprogram(name: "capture", scope: !1, file: !1, line: 57, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = !DILocation(line: 58, column: 9, scope: !87)
!89 = !DILocation(line: 60, column: 1, scope: !87)
!90 = !DILocation(line: 58, column: 25, scope: !87)
!91 = !DILocation(line: 58, column: 48, scope: !87)
!92 = !DILocation(line: 58, column: 74, scope: !87)
!93 = !DILocation(line: 64, column: 62, scope: !94, inlinedAt: !96)
!94 = distinct !DISubprogram(name: "exception_ptr", scope: !95, file: !95, line: 64, type: !9, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__exception/exception_ptr.h", directory: "")
!96 = distinct !DILocation(line: 59, column: 10, scope: !87)
!97 = !{!98, !99, i64 0}
!98 = !{!"_ZTSSt13exception_ptr", !99, i64 0}
!99 = !{!"any pointer", !23, i64 0}
!100 = !DILocation(line: 59, column: 3, scope: !87)
!101 = distinct !DISubprogram(name: "rethrow_ptr", scope: !1, file: !1, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = !DILocation(line: 62, column: 65, scope: !101)
!103 = !DILocation(line: 62, column: 42, scope: !101)
!104 = !DILocation(line: 62, column: 69, scope: !101)
