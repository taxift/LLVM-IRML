; ModuleID = 'l12_lambdas.cpp'
source_filename = "l12_lambdas.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::function" = type { %"class.std::__1::__function::__value_func" }
%"class.std::__1::__function::__value_func" = type { %"struct.std::__1::aligned_storage<24>::type", ptr, [8 x i8] }
%"struct.std::__1::aligned_storage<24>::type" = type { [32 x i8] }
%"class.std::__1::__function::__func" = type { %"class.std::__1::__function::__base", %"class.std::__1::__function::__alloc_func" }
%"class.std::__1::__function::__base" = type { ptr }
%"class.std::__1::__function::__alloc_func" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { %class.anon.6 }
%class.anon.6 = type { ptr }
%"class.std::__1::__function::__func.38" = type <{ %"class.std::__1::__function::__base", %"class.std::__1::__function::__alloc_func.39", [4 x i8] }>
%"class.std::__1::__function::__alloc_func.39" = type { %"class.std::__1::__compressed_pair.40" }
%"class.std::__1::__compressed_pair.40" = type { %"struct.std::__1::__compressed_pair_elem.41" }
%"struct.std::__1::__compressed_pair_elem.41" = type { %class.anon.7 }
%class.anon.7 = type { i32 }
%"class.std::type_info" = type { ptr, ptr }

$_ZNSt3__125__throw_bad_function_callB8ne180100Ev = comdat any

$_ZNSt3__117bad_function_callD0Ev = comdat any

$_ZNSt3__110__function6__baseIFiiEED2Ev = comdat any

$_ZTSNSt3__117bad_function_callE = comdat any

$_ZTINSt3__117bad_function_callE = comdat any

$_ZTVNSt3__117bad_function_callE = comdat any

$_ZTSNSt3__110__function6__baseIFiiEEE = comdat any

$_ZTINSt3__110__function6__baseIFiiEEE = comdat any

@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTSNSt3__117bad_function_callE = linkonce_odr dso_local constant [28 x i8] c"NSt3__117bad_function_callE\00", comdat, align 1
@_ZTISt9exception = external constant ptr
@_ZTINSt3__117bad_function_callE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__117bad_function_callE, ptr @_ZTISt9exception }, comdat, align 8
@_ZTVNSt3__117bad_function_callE = linkonce_odr dso_local unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTINSt3__117bad_function_callE, ptr @_ZNSt9exceptionD2Ev, ptr @_ZNSt3__117bad_function_callD0Ev, ptr @_ZNKSt9exception4whatEv] }, comdat, align 8
@"_ZTVNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE" = internal unnamed_addr constant { [11 x ptr] } { [11 x ptr] [ptr null, ptr @"_ZTINSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZNSt3__110__function6__baseIFiiEED2Ev, ptr @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEED0Ev", ptr @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv", ptr @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE", ptr @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv", ptr @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv", ptr @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEclEOi", ptr @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info", ptr @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"] }, align 8
@"_ZTSNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant [78 x i8] c"NSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE\00", align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTSNSt3__110__function6__baseIFiiEEE = linkonce_odr dso_local constant [34 x i8] c"NSt3__110__function6__baseIFiiEEE\00", comdat, align 1
@_ZTINSt3__110__function6__baseIFiiEEE = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSNSt3__110__function6__baseIFiiEEE }, comdat, align 8
@"_ZTINSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @"_ZTSNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZTINSt3__110__function6__baseIFiiEEE }, align 8
@"_ZTSZ16fib_std_functioniE3$_0" = internal constant [26 x i8] c"Z16fib_std_functioniE3$_0\00", align 1
@"_ZTIZ16fib_std_functioniE3$_0" = internal constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @"_ZTSZ16fib_std_functioniE3$_0" }, align 8
@"_ZTVNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal unnamed_addr constant { [11 x ptr] } { [11 x ptr] [ptr null, ptr @"_ZTINSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZNSt3__110__function6__baseIFiiEED2Ev, ptr @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEED0Ev", ptr @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv", ptr @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE", ptr @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv", ptr @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv", ptr @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEclEOi", ptr @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info", ptr @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"] }, align 8
@"_ZTSNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant [72 x i8] c"NSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE\00", align 1
@"_ZTINSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @"_ZTSNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZTINSt3__110__function6__baseIFiiEEE }, align 8
@"_ZTSZ10make_adderiE3$_0" = internal constant [20 x i8] c"Z10make_adderiE3$_0\00", align 1
@"_ZTIZ10make_adderiE3$_0" = internal constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @"_ZTSZ10make_adderiE3$_0" }, align 8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z11apply_twicei(i32 noundef %0) local_unnamed_addr #0 !dbg !8 {
  %2 = mul i32 %0, 9, !dbg !11
  %3 = add i32 %2, 4, !dbg !14
  ret i32 %3, !dbg !15
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @_Z13capture_modesiRi(i32 noundef %0, ptr nocapture noundef nonnull align 4 dereferenceable(4) %1) local_unnamed_addr #2 !dbg !16 {
  %3 = load i32, ptr %1, align 4, !dbg !17, !tbaa !18
  %4 = add nsw i32 %3, 10, !dbg !22
  store i32 %4, ptr %1, align 4, !dbg !22, !tbaa !18
  %5 = add i32 %4, %0
  %6 = shl i32 %5, 2, !dbg !25
  %7 = shl i32 %3, 1, !dbg !25
  %8 = add i32 %6, %7, !dbg !25
  ret i32 %8, !dbg !26
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z11generic_useid(i32 noundef %0, double noundef %1) local_unnamed_addr #0 !dbg !27 {
  %3 = icmp sgt i32 %0, 0, !dbg !28
  br i1 %3, label %4, label %36, !dbg !31

4:                                                ; preds = %2
  %5 = icmp ult i32 %0, 8, !dbg !31
  br i1 %5, label %24, label %6, !dbg !31

6:                                                ; preds = %4
  %7 = and i32 %0, 2147483640, !dbg !31
  %8 = insertelement <8 x double> poison, double %1, i64 0, !dbg !31
  %9 = shufflevector <8 x double> %8, <8 x double> poison, <8 x i32> zeroinitializer, !dbg !31
  br label %10, !dbg !31

10:                                               ; preds = %10, %6
  %11 = phi i32 [ 0, %6 ], [ %18, %10 ], !dbg !32
  %12 = phi <8 x i32> [ <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>, %6 ], [ %19, %10 ]
  %13 = phi <8 x i32> [ zeroinitializer, %6 ], [ %17, %10 ]
  %14 = sitofp <8 x i32> %12 to <8 x double>, !dbg !33
  %15 = fmul <8 x double> %9, %14, !dbg !36
  %16 = fptosi <8 x double> %15 to <8 x i32>, !dbg !33
  %17 = add <8 x i32> %13, %16, !dbg !37
  %18 = add nuw i32 %11, 8, !dbg !32
  %19 = add <8 x i32> %12, <i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8>
  %20 = icmp eq i32 %18, %7, !dbg !32
  br i1 %20, label %21, label %10, !dbg !32, !llvm.loop !38

21:                                               ; preds = %10
  %22 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %17), !dbg !31
  %23 = icmp eq i32 %7, %0, !dbg !31
  br i1 %23, label %36, label %24, !dbg !31

24:                                               ; preds = %4, %21
  %25 = phi i32 [ 0, %4 ], [ %7, %21 ]
  %26 = phi i32 [ 0, %4 ], [ %22, %21 ]
  br label %27, !dbg !31

27:                                               ; preds = %24, %27
  %28 = phi i32 [ %34, %27 ], [ %25, %24 ]
  %29 = phi i32 [ %33, %27 ], [ %26, %24 ]
  %30 = sitofp i32 %28 to double, !dbg !33
  %31 = fmul double %30, %1, !dbg !36
  %32 = fptosi double %31 to i32, !dbg !33
  %33 = add nsw i32 %29, %32, !dbg !37
  %34 = add nuw nsw i32 %28, 1, !dbg !32
  %35 = icmp eq i32 %34, %0, !dbg !28
  br i1 %35, label %36, label %27, !dbg !31, !llvm.loop !43

36:                                               ; preds = %27, %21, %2
  %37 = phi i32 [ 0, %2 ], [ %22, %21 ], [ %33, %27 ], !dbg !44
  %38 = fmul double %1, 3.500000e+00, !dbg !45
  %39 = fptosi double %38 to i32, !dbg !48
  %40 = fmul double %1, 7.000000e+00, !dbg !49
  %41 = fptosi double %40 to i32, !dbg !52
  %42 = add i32 %41, %39, !dbg !53
  %43 = add i32 %42, %37, !dbg !54
  ret i32 %43, !dbg !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z14fact_recursivei(i32 noundef %0) local_unnamed_addr #0 !dbg !56 {
  %2 = icmp slt i32 %0, 2, !dbg !57
  br i1 %2, label %32, label %3, !dbg !60

3:                                                ; preds = %1
  %4 = add nsw i32 %0, -1, !dbg !60
  %5 = icmp ult i32 %0, 9, !dbg !60
  br i1 %5, label %23, label %6, !dbg !60

6:                                                ; preds = %3
  %7 = and i32 %4, -8, !dbg !60
  %8 = sub i32 %0, %7, !dbg !60
  %9 = insertelement <8 x i32> poison, i32 %0, i64 0, !dbg !60
  %10 = shufflevector <8 x i32> %9, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !60
  %11 = add nsw <8 x i32> %10, <i32 0, i32 -1, i32 -2, i32 -3, i32 -4, i32 -5, i32 -6, i32 -7>, !dbg !60
  br label %12, !dbg !60

12:                                               ; preds = %12, %6
  %13 = phi i32 [ 0, %6 ], [ %17, %12 ]
  %14 = phi <8 x i32> [ %11, %6 ], [ %18, %12 ]
  %15 = phi <8 x i32> [ <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, %6 ], [ %16, %12 ]
  %16 = mul <8 x i32> %15, %14, !dbg !61
  %17 = add nuw i32 %13, 8
  %18 = add <8 x i32> %14, <i32 -8, i32 -8, i32 -8, i32 -8, i32 -8, i32 -8, i32 -8, i32 -8>
  %19 = icmp eq i32 %17, %7
  br i1 %19, label %20, label %12, !llvm.loop !62

20:                                               ; preds = %12
  %21 = tail call i32 @llvm.vector.reduce.mul.v8i32(<8 x i32> %16), !dbg !60
  %22 = icmp eq i32 %4, %7, !dbg !60
  br i1 %22, label %32, label %23, !dbg !60

23:                                               ; preds = %3, %20
  %24 = phi i32 [ %0, %3 ], [ %8, %20 ]
  %25 = phi i32 [ 1, %3 ], [ %21, %20 ]
  br label %26, !dbg !60

26:                                               ; preds = %23, %26
  %27 = phi i32 [ %29, %26 ], [ %24, %23 ]
  %28 = phi i32 [ %30, %26 ], [ %25, %23 ]
  %29 = add nsw i32 %27, -1, !dbg !63
  %30 = mul nsw i32 %28, %27, !dbg !61
  %31 = icmp ult i32 %27, 3, !dbg !57
  br i1 %31, label %32, label %26, !dbg !60, !llvm.loop !64

32:                                               ; preds = %26, %20, %1
  %33 = phi i32 [ 1, %1 ], [ %21, %20 ], [ %30, %26 ], !dbg !61
  ret i32 %33, !dbg !65
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z16fib_std_functioni(i32 noundef %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !66 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %"class.std::__1::function", align 16
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %7) #14, !dbg !67
  %8 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %7, i64 0, i32 1, !dbg !68
  %9 = ptrtoint ptr %7 to i64, !dbg !76
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %7, align 16, !dbg !77, !tbaa !80
  %10 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %7, i64 0, i32 1, !dbg !82
  store i64 %9, ptr %10, align 8, !dbg !83, !tbaa !91
  store ptr %7, ptr %8, align 16, !dbg !93, !tbaa !94
  %11 = icmp slt i32 %0, 2, !dbg !97
  br i1 %11, label %88, label %12, !dbg !113

12:                                               ; preds = %1
  %13 = icmp eq i32 %0, 2, !dbg !114
  %14 = add nsw i32 %0, -2, !dbg !122
  br i1 %13, label %15, label %16, !dbg !123

15:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6)
  store i32 %14, ptr %6, align 4, !tbaa !18
  br label %75, !dbg !124

16:                                               ; preds = %12
  %17 = icmp ult i32 %14, 2, !dbg !127
  %18 = add nsw i32 %0, -3, !dbg !135
  br i1 %17, label %19, label %20, !dbg !136

19:                                               ; preds = %16
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5)
  store i32 %18, ptr %5, align 4, !tbaa !18
  br label %60, !dbg !137

20:                                               ; preds = %16
  %21 = icmp ult i32 %18, 2, !dbg !140
  %22 = add nsw i32 %0, -4, !dbg !148
  br i1 %21, label %23, label %24, !dbg !149

23:                                               ; preds = %20
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4)
  store i32 %22, ptr %4, align 4, !tbaa !18
  br label %45, !dbg !150

24:                                               ; preds = %20
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3)
  store i32 %22, ptr %3, align 4, !tbaa !18
  %25 = invoke noundef i32 @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEclEOi"(ptr noundef nonnull align 8 dereferenceable(8) %7, ptr noundef nonnull align 4 dereferenceable(4) %3)
          to label %26 unwind label %97, !dbg !153

26:                                               ; preds = %24
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3), !dbg !156
  %27 = load ptr, ptr %10, align 8, !dbg !157, !tbaa !158
  %28 = add nsw i32 %0, -5, !dbg !160
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2)
  store i32 %28, ptr %2, align 4, !tbaa !18
  %29 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %27, i64 0, i32 1, !dbg !161
  %30 = load ptr, ptr %29, align 16, !dbg !161, !tbaa !94
  %31 = icmp eq ptr %30, null, !dbg !164
  br i1 %31, label %32, label %34, !dbg !161

32:                                               ; preds = %39, %67, %52, %26
  invoke void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #15
          to label %33 unwind label %97, !dbg !165

33:                                               ; preds = %32
  unreachable

34:                                               ; preds = %26
  %35 = load ptr, ptr %30, align 8, !dbg !167, !tbaa !80
  %36 = getelementptr inbounds ptr, ptr %35, i64 6, !dbg !167
  %37 = load ptr, ptr %36, align 8, !dbg !167
  %38 = invoke noundef i32 %37(ptr noundef nonnull align 8 dereferenceable(8) %30, ptr noundef nonnull align 4 dereferenceable(4) %2)
          to label %39 unwind label %97, !dbg !167

39:                                               ; preds = %34
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2), !dbg !168
  %40 = add nsw i32 %38, %25, !dbg !169
  %41 = load ptr, ptr %10, align 8, !dbg !170, !tbaa !158
  %42 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %41, i64 0, i32 1
  %43 = load ptr, ptr %42, align 16, !dbg !150, !tbaa !94
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4)
  store i32 %22, ptr %4, align 4, !tbaa !18
  %44 = icmp eq ptr %43, null, !dbg !171
  br i1 %44, label %32, label %45, !dbg !150

45:                                               ; preds = %23, %39
  %46 = phi i32 [ %18, %23 ], [ %40, %39 ]
  %47 = phi ptr [ %7, %23 ], [ %43, %39 ]
  %48 = load ptr, ptr %47, align 8, !dbg !172, !tbaa !80
  %49 = getelementptr inbounds ptr, ptr %48, i64 6, !dbg !172
  %50 = load ptr, ptr %49, align 8, !dbg !172
  %51 = invoke noundef i32 %50(ptr noundef nonnull align 8 dereferenceable(8) %47, ptr noundef nonnull align 4 dereferenceable(4) %4)
          to label %52 unwind label %97, !dbg !172

52:                                               ; preds = %45
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4), !dbg !173
  %53 = load ptr, ptr %10, align 8, !dbg !174, !tbaa !158
  %54 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %53, i64 0, i32 1
  %55 = load ptr, ptr %54, align 16, !dbg !137, !tbaa !94
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5)
  store i32 %18, ptr %5, align 4, !tbaa !18
  %56 = icmp eq ptr %55, null, !dbg !175
  br i1 %56, label %32, label %57, !dbg !137

57:                                               ; preds = %52
  %58 = add nsw i32 %51, %46, !dbg !176
  %59 = load ptr, ptr %55, align 8, !dbg !177, !tbaa !80
  br label %60, !dbg !137

60:                                               ; preds = %57, %19
  %61 = phi ptr [ getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), %19 ], [ %59, %57 ], !dbg !177
  %62 = phi i32 [ 1, %19 ], [ %58, %57 ]
  %63 = phi ptr [ %7, %19 ], [ %55, %57 ]
  %64 = getelementptr inbounds ptr, ptr %61, i64 6, !dbg !177
  %65 = load ptr, ptr %64, align 8, !dbg !177
  %66 = invoke noundef i32 %65(ptr noundef nonnull align 8 dereferenceable(8) %63, ptr noundef nonnull align 4 dereferenceable(4) %5)
          to label %67 unwind label %97, !dbg !177

67:                                               ; preds = %60
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5), !dbg !178
  %68 = load ptr, ptr %10, align 8, !dbg !179, !tbaa !158
  %69 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %68, i64 0, i32 1
  %70 = load ptr, ptr %69, align 16, !dbg !124, !tbaa !94
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6)
  store i32 %14, ptr %6, align 4, !tbaa !18
  %71 = icmp eq ptr %70, null, !dbg !180
  br i1 %71, label %32, label %72, !dbg !124

72:                                               ; preds = %67
  %73 = add nsw i32 %66, %62, !dbg !181
  %74 = load ptr, ptr %70, align 8, !dbg !182, !tbaa !80
  br label %75, !dbg !124

75:                                               ; preds = %72, %15
  %76 = phi ptr [ getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), %15 ], [ %74, %72 ], !dbg !182
  %77 = phi i32 [ 1, %15 ], [ %73, %72 ]
  %78 = phi ptr [ %7, %15 ], [ %70, %72 ]
  %79 = getelementptr inbounds ptr, ptr %76, i64 6, !dbg !182
  %80 = load ptr, ptr %79, align 8, !dbg !182
  %81 = invoke noundef i32 %80(ptr noundef nonnull align 8 dereferenceable(8) %78, ptr noundef nonnull align 4 dereferenceable(4) %6)
          to label %82 unwind label %97, !dbg !182

82:                                               ; preds = %75
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6), !dbg !183
  %83 = add nsw i32 %81, %77, !dbg !184
  %84 = load ptr, ptr %8, align 16, !dbg !185, !tbaa !94
  %85 = icmp eq ptr %84, %7, !dbg !190
  br i1 %85, label %88, label %86, !dbg !191

86:                                               ; preds = %82
  %87 = icmp eq ptr %84, null, !dbg !192
  br i1 %87, label %95, label %88, !dbg !192

88:                                               ; preds = %1, %86, %82
  %89 = phi i32 [ %83, %82 ], [ %83, %86 ], [ %0, %1 ]
  %90 = phi ptr [ %7, %82 ], [ %84, %86 ], [ %7, %1 ]
  %91 = phi i64 [ 4, %82 ], [ 5, %86 ], [ 4, %1 ]
  %92 = load ptr, ptr %90, align 8, !dbg !193, !tbaa !80
  %93 = getelementptr inbounds ptr, ptr %92, i64 %91, !dbg !193
  %94 = load ptr, ptr %93, align 8, !dbg !193
  call void %94(ptr noundef nonnull align 8 dereferenceable(8) %90) #14, !dbg !193
  br label %95, !dbg !194

95:                                               ; preds = %86, %88
  %96 = phi i32 [ %83, %86 ], [ %89, %88 ]
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %7) #14, !dbg !195
  ret i32 %96, !dbg !195

97:                                               ; preds = %32, %34, %24, %45, %60, %75
  %98 = landingpad { ptr, i32 }
          cleanup, !dbg !195
  %99 = load ptr, ptr %8, align 16, !dbg !196, !tbaa !94
  %100 = icmp eq ptr %99, %7, !dbg !199
  br i1 %100, label %103, label %101, !dbg !200

101:                                              ; preds = %97
  %102 = icmp eq ptr %99, null, !dbg !201
  br i1 %102, label %109, label %103, !dbg !201

103:                                              ; preds = %101, %97
  %104 = phi ptr [ %7, %97 ], [ %99, %101 ]
  %105 = phi i64 [ 4, %97 ], [ 5, %101 ]
  %106 = load ptr, ptr %104, align 8, !dbg !202, !tbaa !80
  %107 = getelementptr inbounds ptr, ptr %106, i64 %105, !dbg !202
  %108 = load ptr, ptr %107, align 8, !dbg !202
  call void %108(ptr noundef nonnull align 8 dereferenceable(8) %104) #14, !dbg !202
  br label %109, !dbg !203

109:                                              ; preds = %101, %103
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %7) #14, !dbg !195
  resume { ptr, i32 } %98, !dbg !195
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @_Z10make_adderi(ptr dead_on_unwind noalias writable sret(%"class.std::__1::function") align 16 %0, i32 noundef %1) local_unnamed_addr #4 personality ptr @__gxx_personality_v0 !dbg !204 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %0, i64 0, i32 1, !dbg !205
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %0, align 16, !dbg !212, !tbaa !80
  %4 = getelementptr inbounds %"class.std::__1::__function::__func.38", ptr %0, i64 0, i32 1, !dbg !215
  store i32 %1, ptr %4, align 8, !dbg !216, !tbaa !18
  store ptr %0, ptr %3, align 16, !dbg !223, !tbaa !94
  ret void, !dbg !224
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @_Z8to_fnptrv() local_unnamed_addr #0 !dbg !225 {
  ret ptr @"_ZZ8to_fnptrvEN3$_08__invokeEi", !dbg !226
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z15counter_closurei(i32 noundef %0) local_unnamed_addr #0 !dbg !227 {
  %2 = tail call i32 @llvm.smax.i32(i32 %0, i32 0), !dbg !228
  ret i32 %2, !dbg !229
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef i32 @"_ZZ8to_fnptrvEN3$_08__invokeEi"(i32 noundef %0) #5 align 2 !dbg !230 {
  %2 = xor i32 %0, 85, !dbg !231
  ret i32 %2, !dbg !234
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() local_unnamed_addr #6 comdat !dbg !235 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #14, !dbg !236
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVNSt3__117bad_function_callE, i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !237, !tbaa !80
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTINSt3__117bad_function_callE, ptr nonnull @_ZNSt9exceptionD2Ev) #15, !dbg !236
  unreachable, !dbg !236
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt9exceptionD2Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #7

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__117bad_function_callD0Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #8 comdat align 2 !dbg !240 {
  tail call void @_ZNSt9exceptionD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) #14, !dbg !241
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !241
  ret void, !dbg !242
}

; Function Attrs: nounwind
declare noundef ptr @_ZNKSt9exception4whatEv(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #7

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #9

; Function Attrs: inlinehint mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEED0Ev"(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #10 align 2 !dbg !243 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !244
  ret void, !dbg !244
}

; Function Attrs: mustprogress uwtable
define internal noalias noundef nonnull ptr @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0) unnamed_addr #3 align 2 personality ptr @__gxx_personality_v0 !dbg !245 {
  %2 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %0, i64 0, i32 1, !dbg !246
  %3 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #17, !dbg !247
  %4 = load i64, ptr %2, align 8, !dbg !256, !tbaa !91
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %3, align 8, !dbg !257, !tbaa !80
  %5 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %3, i64 0, i32 1, !dbg !260
  store i64 %4, ptr %5, align 8, !dbg !261, !tbaa !91
  ret ptr %3, !dbg !268
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal void @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0, ptr nocapture noundef writeonly %1) unnamed_addr #2 align 2 personality ptr @__gxx_personality_v0 !dbg !269 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %0, i64 0, i32 1, !dbg !270
  %4 = load i64, ptr %3, align 8, !dbg !271, !tbaa !91
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !272, !tbaa !80
  %5 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %1, i64 0, i32 1, !dbg !275
  store i64 %4, ptr %5, align 8, !dbg !276, !tbaa !91
  ret void, !dbg !282
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal void @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !283 {
  ret void, !dbg !284
}

; Function Attrs: mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv"(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #8 align 2 personality ptr @__gxx_personality_v0 !dbg !285 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !286
  ret void, !dbg !295
}

; Function Attrs: mustprogress uwtable
define internal noundef i32 @"_ZNSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEEclEOi"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(4) %1) unnamed_addr #3 align 2 !dbg !107 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %0, i64 0, i32 1, !dbg !296
  %6 = load i32, ptr %1, align 4, !dbg !296, !tbaa !18
  %7 = icmp slt i32 %6, 2, !dbg !297
  br i1 %7, label %32, label %8, !dbg !302

8:                                                ; preds = %2
  %9 = load ptr, ptr %5, align 8, !dbg !303, !tbaa !158
  %10 = add nsw i32 %6, -1, !dbg !304
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4)
  store i32 %10, ptr %4, align 4, !tbaa !18
  %11 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %9, i64 0, i32 1, !dbg !305
  %12 = load ptr, ptr %11, align 16, !dbg !305, !tbaa !94
  %13 = icmp eq ptr %12, null, !dbg !308
  br i1 %13, label %14, label %15, !dbg !305

14:                                               ; preds = %8
  tail call void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #15, !dbg !309
  unreachable, !dbg !309

15:                                               ; preds = %8
  %16 = load ptr, ptr %12, align 8, !dbg !310, !tbaa !80
  %17 = getelementptr inbounds ptr, ptr %16, i64 6, !dbg !310
  %18 = load ptr, ptr %17, align 8, !dbg !310
  %19 = call noundef i32 %18(ptr noundef nonnull align 8 dereferenceable(8) %12, ptr noundef nonnull align 4 dereferenceable(4) %4), !dbg !310
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4), !dbg !311
  %20 = load ptr, ptr %5, align 8, !dbg !312, !tbaa !158
  %21 = add nsw i32 %6, -2, !dbg !313
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3)
  store i32 %21, ptr %3, align 4, !tbaa !18
  %22 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %20, i64 0, i32 1, !dbg !314
  %23 = load ptr, ptr %22, align 16, !dbg !314, !tbaa !94
  %24 = icmp eq ptr %23, null, !dbg !317
  br i1 %24, label %25, label %26, !dbg !314

25:                                               ; preds = %15
  call void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #15, !dbg !318
  unreachable, !dbg !318

26:                                               ; preds = %15
  %27 = load ptr, ptr %23, align 8, !dbg !319, !tbaa !80
  %28 = getelementptr inbounds ptr, ptr %27, i64 6, !dbg !319
  %29 = load ptr, ptr %28, align 8, !dbg !319
  %30 = call noundef i32 %29(ptr noundef nonnull align 8 dereferenceable(8) %23, ptr noundef nonnull align 4 dereferenceable(4) %3), !dbg !319
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3), !dbg !320
  %31 = add nsw i32 %30, %19, !dbg !321
  br label %32, !dbg !302

32:                                               ; preds = %2, %26
  %33 = phi i32 [ %31, %26 ], [ %6, %2 ], !dbg !302
  ret i32 %33, !dbg !322
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef ptr @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info"(ptr noundef nonnull readnone align 8 dereferenceable(16) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %1) unnamed_addr #11 align 2 !dbg !323 {
  %3 = getelementptr inbounds %"class.std::type_info", ptr %1, i64 0, i32 1, !dbg !324
  %4 = load ptr, ptr %3, align 8, !dbg !324, !tbaa !328
  %5 = icmp eq ptr %4, @"_ZTSZ16fib_std_functioniE3$_0", !dbg !330
  %6 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %0, i64 0, i32 1
  %7 = select i1 %5, ptr %6, ptr null, !dbg !333
  ret ptr %7, !dbg !334
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef nonnull align 8 dereferenceable(16) ptr @"_ZNKSt3__110__function6__funcIZ16fib_std_functioniE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !335 {
  ret ptr @"_ZTIZ16fib_std_functioniE3$_0", !dbg !336
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110__function6__baseIFiiEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #8 comdat align 2 !dbg !337 {
  ret void, !dbg !338
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEED0Ev"(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #10 align 2 !dbg !339 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !340
  ret void, !dbg !340
}

; Function Attrs: mustprogress uwtable
define internal noalias noundef nonnull ptr @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0) unnamed_addr #3 align 2 personality ptr @__gxx_personality_v0 !dbg !341 {
  %2 = getelementptr inbounds %"class.std::__1::__function::__func.38", ptr %0, i64 0, i32 1, !dbg !342
  %3 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #17, !dbg !343
  %4 = load i32, ptr %2, align 8, !dbg !348, !tbaa !18
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %3, align 8, !dbg !349, !tbaa !80
  %5 = getelementptr inbounds %"class.std::__1::__function::__func.38", ptr %3, i64 0, i32 1, !dbg !352
  store i32 %4, ptr %5, align 4, !dbg !353, !tbaa !18
  ret ptr %3, !dbg !360
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal void @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0, ptr nocapture noundef writeonly %1) unnamed_addr #2 align 2 personality ptr @__gxx_personality_v0 !dbg !361 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func.38", ptr %0, i64 0, i32 1, !dbg !362
  %4 = load i32, ptr %3, align 8, !dbg !363, !tbaa !18
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !364, !tbaa !80
  %5 = getelementptr inbounds %"class.std::__1::__function::__func.38", ptr %1, i64 0, i32 1, !dbg !367
  store i32 %4, ptr %5, align 4, !dbg !368, !tbaa !18
  ret void, !dbg !374
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal void @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !375 {
  ret void, !dbg !376
}

; Function Attrs: mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv"(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #8 align 2 personality ptr @__gxx_personality_v0 !dbg !377 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !378
  ret void, !dbg !384
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef i32 @"_ZNSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEEclEOi"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(4) %1) unnamed_addr #11 align 2 !dbg !385 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func.38", ptr %0, i64 0, i32 1, !dbg !386
  %4 = load i32, ptr %3, align 8, !dbg !386, !tbaa !387
  %5 = load i32, ptr %1, align 4, !dbg !386, !tbaa !18
  %6 = add nsw i32 %5, %4, !dbg !389
  ret i32 %6, !dbg !398
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef ptr @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info"(ptr noundef nonnull readnone align 8 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %1) unnamed_addr #11 align 2 !dbg !399 {
  %3 = getelementptr inbounds %"class.std::type_info", ptr %1, i64 0, i32 1, !dbg !400
  %4 = load ptr, ptr %3, align 8, !dbg !400, !tbaa !328
  %5 = icmp eq ptr %4, @"_ZTSZ10make_adderiE3$_0", !dbg !402
  %6 = getelementptr inbounds %"class.std::__1::__function::__func.38", ptr %0, i64 0, i32 1
  %7 = select i1 %5, ptr %6, ptr null, !dbg !404
  ret ptr %7, !dbg !405
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef nonnull align 8 dereferenceable(16) ptr @"_ZNKSt3__110__function6__funcIZ10make_adderiE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !406 {
  ret ptr @"_ZTIZ10make_adderiE3$_0", !dbg !407
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.mul.v8i32(<8 x i32>) #13

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #13 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nounwind }
attributes #15 = { noreturn }
attributes #16 = { builtin nounwind }
attributes #17 = { builtin allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l12_lambdas.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "apply_twice", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 33, scope: !12, inlinedAt: !13)
!12 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = distinct !DILocation(line: 6, column: 10, scope: !8)
!14 = !DILocation(line: 5, column: 37, scope: !12, inlinedAt: !13)
!15 = !DILocation(line: 6, column: 3, scope: !8)
!16 = distinct !DISubprogram(name: "capture_modes", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = !DILocation(line: 12, column: 24, scope: !16)
!18 = !{!19, !19, i64 0}
!19 = !{!"int", !20, i64 0}
!20 = !{!"omnipotent char", !21, i64 0}
!21 = !{!"Simple C++ TBAA"}
!22 = !DILocation(line: 11, column: 28, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = distinct !DILocation(line: 13, column: 21, scope: !16)
!25 = !DILocation(line: 13, column: 39, scope: !16)
!26 = !DILocation(line: 13, column: 3, scope: !16)
!27 = distinct !DISubprogram(name: "generic_use", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 18, column: 21, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "invoke_n<(lambda at l12_lambdas.cpp:23:14)>", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = distinct !DILocation(line: 24, column: 10, scope: !27)
!31 = !DILocation(line: 18, column: 3, scope: !29, inlinedAt: !30)
!32 = !DILocation(line: 18, column: 26, scope: !29, inlinedAt: !30)
!33 = !DILocation(line: 23, column: 52, scope: !34, inlinedAt: !35)
!34 = distinct !DISubprogram(name: "operator()<int>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = distinct !DILocation(line: 18, column: 36, scope: !29, inlinedAt: !30)
!36 = !DILocation(line: 23, column: 54, scope: !34, inlinedAt: !35)
!37 = !DILocation(line: 18, column: 33, scope: !29, inlinedAt: !30)
!38 = distinct !{!38, !31, !39, !40, !41, !42}
!39 = !DILocation(line: 18, column: 39, scope: !29, inlinedAt: !30)
!40 = !{!"llvm.loop.mustprogress"}
!41 = !{!"llvm.loop.isvectorized", i32 1}
!42 = !{!"llvm.loop.unroll.runtime.disable"}
!43 = distinct !{!43, !31, !39, !40, !42, !41}
!44 = !DILocation(line: 0, scope: !29, inlinedAt: !30)
!45 = !DILocation(line: 23, column: 54, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "operator()<float>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = distinct !DILocation(line: 24, column: 29, scope: !27)
!48 = !DILocation(line: 23, column: 52, scope: !46, inlinedAt: !47)
!49 = !DILocation(line: 23, column: 54, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "operator()<long>", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 24, column: 41, scope: !27)
!52 = !DILocation(line: 23, column: 52, scope: !50, inlinedAt: !51)
!53 = !DILocation(line: 24, column: 27, scope: !27)
!54 = !DILocation(line: 24, column: 39, scope: !27)
!55 = !DILocation(line: 24, column: 3, scope: !27)
!56 = distinct !DISubprogram(name: "fact_recursive", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DILocation(line: 28, column: 54, scope: !58, inlinedAt: !59)
!58 = distinct !DISubprogram(name: "operator()<(lambda at l12_lambdas.cpp:28:15)>", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!59 = distinct !DILocation(line: 29, column: 10, scope: !56)
!60 = !DILocation(line: 28, column: 52, scope: !58, inlinedAt: !59)
!61 = !DILocation(line: 28, column: 67, scope: !58, inlinedAt: !59)
!62 = distinct !{!62, !41, !42}
!63 = !DILocation(line: 28, column: 82, scope: !58, inlinedAt: !59)
!64 = distinct !{!64, !42, !41}
!65 = !DILocation(line: 29, column: 3, scope: !56)
!66 = distinct !DISubprogram(name: "fib_std_function", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = !DILocation(line: 33, column: 3, scope: !66)
!68 = !DILocation(line: 350, column: 70, scope: !69, inlinedAt: !71)
!69 = distinct !DISubprogram(name: "__value_func<(lambda at l12_lambdas.cpp:33:33), std::__1::allocator<(lambda at l12_lambdas.cpp:33:33)> >", scope: !70, file: !70, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/function.h", directory: "")
!71 = distinct !DILocation(line: 370, column: 60, scope: !72, inlinedAt: !73)
!72 = distinct !DISubprogram(name: "__value_func<(lambda at l12_lambdas.cpp:33:33), 0>", scope: !70, file: !70, line: 370, type: !9, scopeLine: 370, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = distinct !DILocation(line: 938, column: 50, scope: !74, inlinedAt: !75)
!74 = distinct !DISubprogram(name: "function<(lambda at l12_lambdas.cpp:33:33), void>", scope: !70, file: !70, line: 938, type: !9, scopeLine: 938, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = distinct !DILocation(line: 33, column: 33, scope: !66)
!76 = !DILocation(line: 359, column: 39, scope: !69, inlinedAt: !71)
!77 = !DILocation(line: 266, column: 105, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "__func", scope: !70, file: !70, line: 266, type: !9, scopeLine: 266, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = distinct !DILocation(line: 359, column: 39, scope: !69, inlinedAt: !71)
!80 = !{!81, !81, i64 0}
!81 = !{!"vtable pointer", !21, i64 0}
!82 = !DILocation(line: 266, column: 68, scope: !78, inlinedAt: !79)
!83 = !DILocation(line: 60, column: 9, scope: !84, inlinedAt: !86)
!84 = distinct !DISubprogram(name: "__compressed_pair_elem<(lambda at l12_lambdas.cpp:33:33) &&, 0UL>", scope: !85, file: !85, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!86 = distinct !DILocation(line: 125, column: 9, scope: !87, inlinedAt: !88)
!87 = distinct !DISubprogram(name: "__compressed_pair<(lambda at l12_lambdas.cpp:33:33) &&, std::__1::allocator<(lambda at l12_lambdas.cpp:33:33)> &&>", scope: !85, file: !85, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = distinct !DILocation(line: 165, column: 9, scope: !89, inlinedAt: !90)
!89 = distinct !DISubprogram(name: "__alloc_func", scope: !70, file: !70, line: 164, type: !9, scopeLine: 165, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = distinct !DILocation(line: 266, column: 68, scope: !78, inlinedAt: !79)
!91 = !{!92, !92, i64 0}
!92 = !{!"any pointer", !20, i64 0}
!93 = !DILocation(line: 359, column: 14, scope: !69, inlinedAt: !71)
!94 = !{!95, !92, i64 32}
!95 = !{!"_ZTSNSt3__110__function12__value_funcIFiiEEE", !96, i64 0, !92, i64 32}
!96 = !{!"_ZTSNSt3__115aligned_storageILm24ELm16EE4typeE", !20, i64 0}
!97 = !DILocation(line: 33, column: 58, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = distinct !DILocation(line: 344, column: 25, scope: !100, inlinedAt: !102)
!100 = distinct !DISubprogram(name: "__invoke<(lambda at l12_lambdas.cpp:33:33) &, int>", scope: !101, file: !101, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__type_traits/invoke.h", directory: "")
!102 = distinct !DILocation(line: 411, column: 12, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "__call<(lambda at l12_lambdas.cpp:33:33) &, int>", scope: !101, file: !101, line: 410, type: !9, scopeLine: 410, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 169, column: 12, scope: !105, inlinedAt: !106)
!105 = distinct !DISubprogram(name: "operator()", scope: !70, file: !70, line: 167, type: !9, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = distinct !DILocation(line: 311, column: 10, scope: !107, inlinedAt: !108)
!107 = distinct !DISubprogram(name: "operator()", scope: !70, file: !70, line: 310, type: !9, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = distinct !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !110)
!109 = distinct !DISubprogram(name: "operator()", scope: !70, file: !70, line: 425, type: !9, scopeLine: 425, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !112)
!111 = distinct !DISubprogram(name: "operator()", scope: !70, file: !70, line: 980, type: !9, scopeLine: 980, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = distinct !DILocation(line: 34, column: 10, scope: !66)
!113 = !DILocation(line: 33, column: 56, scope: !98, inlinedAt: !99)
!114 = !DILocation(line: 33, column: 58, scope: !98, inlinedAt: !115)
!115 = distinct !DILocation(line: 344, column: 25, scope: !100, inlinedAt: !116)
!116 = distinct !DILocation(line: 411, column: 12, scope: !103, inlinedAt: !117)
!117 = distinct !DILocation(line: 169, column: 12, scope: !105, inlinedAt: !118)
!118 = distinct !DILocation(line: 311, column: 10, scope: !107, inlinedAt: !119)
!119 = distinct !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !120)
!120 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !121)
!121 = distinct !DILocation(line: 33, column: 68, scope: !98, inlinedAt: !99)
!122 = !DILocation(line: 33, scope: !98, inlinedAt: !99)
!123 = !DILocation(line: 33, column: 56, scope: !98, inlinedAt: !115)
!124 = !DILocation(line: 426, column: 9, scope: !109, inlinedAt: !125)
!125 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !126)
!126 = distinct !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !99)
!127 = !DILocation(line: 33, column: 58, scope: !98, inlinedAt: !128)
!128 = distinct !DILocation(line: 344, column: 25, scope: !100, inlinedAt: !129)
!129 = distinct !DILocation(line: 411, column: 12, scope: !103, inlinedAt: !130)
!130 = distinct !DILocation(line: 169, column: 12, scope: !105, inlinedAt: !131)
!131 = distinct !DILocation(line: 311, column: 10, scope: !107, inlinedAt: !132)
!132 = distinct !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !133)
!133 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !134)
!134 = distinct !DILocation(line: 33, column: 68, scope: !98, inlinedAt: !115)
!135 = !DILocation(line: 33, scope: !98, inlinedAt: !115)
!136 = !DILocation(line: 33, column: 56, scope: !98, inlinedAt: !128)
!137 = !DILocation(line: 426, column: 9, scope: !109, inlinedAt: !138)
!138 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !139)
!139 = distinct !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !115)
!140 = !DILocation(line: 33, column: 58, scope: !98, inlinedAt: !141)
!141 = distinct !DILocation(line: 344, column: 25, scope: !100, inlinedAt: !142)
!142 = distinct !DILocation(line: 411, column: 12, scope: !103, inlinedAt: !143)
!143 = distinct !DILocation(line: 169, column: 12, scope: !105, inlinedAt: !144)
!144 = distinct !DILocation(line: 311, column: 10, scope: !107, inlinedAt: !145)
!145 = distinct !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !146)
!146 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !147)
!147 = distinct !DILocation(line: 33, column: 68, scope: !98, inlinedAt: !128)
!148 = !DILocation(line: 33, scope: !98, inlinedAt: !128)
!149 = !DILocation(line: 33, column: 56, scope: !98, inlinedAt: !141)
!150 = !DILocation(line: 426, column: 9, scope: !109, inlinedAt: !151)
!151 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !152)
!152 = distinct !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !128)
!153 = !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !154)
!154 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !155)
!155 = distinct !DILocation(line: 33, column: 68, scope: !98, inlinedAt: !141)
!156 = !DILocation(line: 981, column: 3, scope: !111, inlinedAt: !155)
!157 = !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !141)
!158 = !{!159, !92, i64 0}
!159 = !{!"_ZTSZ16fib_std_functioniE3$_0", !92, i64 0}
!160 = !DILocation(line: 33, column: 87, scope: !98, inlinedAt: !141)
!161 = !DILocation(line: 426, column: 9, scope: !109, inlinedAt: !162)
!162 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !163)
!163 = distinct !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !141)
!164 = !DILocation(line: 426, column: 14, scope: !109, inlinedAt: !162)
!165 = !DILocation(line: 0, scope: !109, inlinedAt: !166)
!166 = !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !122)
!167 = !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !162)
!168 = !DILocation(line: 981, column: 3, scope: !111, inlinedAt: !163)
!169 = !DILocation(line: 33, column: 79, scope: !98, inlinedAt: !141)
!170 = !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !128)
!171 = !DILocation(line: 426, column: 14, scope: !109, inlinedAt: !151)
!172 = !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !151)
!173 = !DILocation(line: 981, column: 3, scope: !111, inlinedAt: !152)
!174 = !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !115)
!175 = !DILocation(line: 426, column: 14, scope: !109, inlinedAt: !138)
!176 = !DILocation(line: 33, column: 79, scope: !98, inlinedAt: !128)
!177 = !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !138)
!178 = !DILocation(line: 981, column: 3, scope: !111, inlinedAt: !139)
!179 = !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !99)
!180 = !DILocation(line: 426, column: 14, scope: !109, inlinedAt: !125)
!181 = !DILocation(line: 33, column: 79, scope: !98, inlinedAt: !115)
!182 = !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !125)
!183 = !DILocation(line: 981, column: 3, scope: !111, inlinedAt: !126)
!184 = !DILocation(line: 33, column: 79, scope: !98, inlinedAt: !99)
!185 = !DILocation(line: 395, column: 16, scope: !186, inlinedAt: !187)
!186 = distinct !DISubprogram(name: "~__value_func", scope: !70, file: !70, line: 394, type: !9, scopeLine: 394, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!187 = distinct !DILocation(line: 972, column: 43, scope: !188, inlinedAt: !189)
!188 = distinct !DISubprogram(name: "~function", scope: !70, file: !70, line: 972, type: !9, scopeLine: 972, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!189 = distinct !DILocation(line: 35, column: 1, scope: !66)
!190 = !DILocation(line: 395, column: 21, scope: !186, inlinedAt: !187)
!191 = !DILocation(line: 395, column: 9, scope: !186, inlinedAt: !187)
!192 = !DILocation(line: 397, column: 14, scope: !186, inlinedAt: !187)
!193 = !DILocation(line: 0, scope: !186, inlinedAt: !187)
!194 = !DILocation(line: 399, column: 3, scope: !186, inlinedAt: !187)
!195 = !DILocation(line: 35, column: 1, scope: !66)
!196 = !DILocation(line: 395, column: 16, scope: !186, inlinedAt: !197)
!197 = distinct !DILocation(line: 972, column: 43, scope: !188, inlinedAt: !198)
!198 = distinct !DILocation(line: 35, column: 1, scope: !66)
!199 = !DILocation(line: 395, column: 21, scope: !186, inlinedAt: !197)
!200 = !DILocation(line: 395, column: 9, scope: !186, inlinedAt: !197)
!201 = !DILocation(line: 397, column: 14, scope: !186, inlinedAt: !197)
!202 = !DILocation(line: 0, scope: !186, inlinedAt: !197)
!203 = !DILocation(line: 399, column: 3, scope: !186, inlinedAt: !197)
!204 = distinct !DISubprogram(name: "make_adder", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!205 = !DILocation(line: 350, column: 70, scope: !206, inlinedAt: !207)
!206 = distinct !DISubprogram(name: "__value_func<(lambda at l12_lambdas.cpp:38:10), std::__1::allocator<(lambda at l12_lambdas.cpp:38:10)> >", scope: !70, file: !70, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!207 = distinct !DILocation(line: 370, column: 60, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "__value_func<(lambda at l12_lambdas.cpp:38:10), 0>", scope: !70, file: !70, line: 370, type: !9, scopeLine: 370, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 938, column: 50, scope: !210, inlinedAt: !211)
!210 = distinct !DISubprogram(name: "function<(lambda at l12_lambdas.cpp:38:10), void>", scope: !70, file: !70, line: 938, type: !9, scopeLine: 938, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!211 = distinct !DILocation(line: 38, column: 10, scope: !204)
!212 = !DILocation(line: 266, column: 105, scope: !213, inlinedAt: !214)
!213 = distinct !DISubprogram(name: "__func", scope: !70, file: !70, line: 266, type: !9, scopeLine: 266, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!214 = distinct !DILocation(line: 359, column: 39, scope: !206, inlinedAt: !207)
!215 = !DILocation(line: 266, column: 68, scope: !213, inlinedAt: !214)
!216 = !DILocation(line: 60, column: 9, scope: !217, inlinedAt: !218)
!217 = distinct !DISubprogram(name: "__compressed_pair_elem<(lambda at l12_lambdas.cpp:38:10) &&, 0UL>", scope: !85, file: !85, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!218 = distinct !DILocation(line: 125, column: 9, scope: !219, inlinedAt: !220)
!219 = distinct !DISubprogram(name: "__compressed_pair<(lambda at l12_lambdas.cpp:38:10) &&, std::__1::allocator<(lambda at l12_lambdas.cpp:38:10)> &&>", scope: !85, file: !85, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!220 = distinct !DILocation(line: 165, column: 9, scope: !221, inlinedAt: !222)
!221 = distinct !DISubprogram(name: "__alloc_func", scope: !70, file: !70, line: 164, type: !9, scopeLine: 165, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!222 = distinct !DILocation(line: 266, column: 68, scope: !213, inlinedAt: !214)
!223 = !DILocation(line: 359, column: 14, scope: !206, inlinedAt: !207)
!224 = !DILocation(line: 38, column: 3, scope: !204)
!225 = distinct !DISubprogram(name: "to_fnptr", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!226 = !DILocation(line: 41, column: 26, scope: !225)
!227 = distinct !DISubprogram(name: "counter_closure", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!228 = !DILocation(line: 46, column: 3, scope: !227)
!229 = !DILocation(line: 47, column: 3, scope: !227)
!230 = distinct !DISubprogram(name: "__invoke", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!231 = !DILocation(line: 41, column: 54, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!233 = distinct !DILocation(line: 41, column: 33, scope: !230)
!234 = !DILocation(line: 41, column: 33, scope: !230)
!235 = distinct !DISubprogram(name: "__throw_bad_function_call", scope: !70, file: !70, line: 79, type: !9, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!236 = !DILocation(line: 81, column: 3, scope: !235)
!237 = !DILocation(line: 61, column: 98, scope: !238, inlinedAt: !239)
!238 = distinct !DISubprogram(name: "bad_function_call", scope: !70, file: !70, line: 61, type: !9, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!239 = distinct !DILocation(line: 81, column: 9, scope: !235)
!240 = distinct !DISubprogram(name: "~bad_function_call", scope: !70, file: !70, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!241 = !DILocation(line: 70, column: 73, scope: !240)
!242 = !DILocation(line: 70, column: 74, scope: !240)
!243 = distinct !DISubprogram(name: "~__func", scope: !70, file: !70, line: 253, type: !9, scopeLine: 253, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!244 = !DILocation(line: 253, column: 7, scope: !243)
!245 = distinct !DISubprogram(name: "__clone", scope: !70, file: !70, line: 280, type: !9, scopeLine: 280, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!246 = !DILocation(line: 283, column: 11, scope: !245)
!247 = !DILocation(line: 271, column: 10, scope: !248, inlinedAt: !250)
!248 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !249, file: !249, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!249 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!250 = distinct !DILocation(line: 295, column: 10, scope: !251, inlinedAt: !252)
!251 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !249, file: !249, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!252 = distinct !DILocation(line: 125, column: 32, scope: !253, inlinedAt: !255)
!253 = distinct !DISubprogram(name: "allocate", scope: !254, file: !254, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!254 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!255 = distinct !DILocation(line: 285, column: 38, scope: !245)
!256 = !DILocation(line: 286, column: 31, scope: !245)
!257 = !DILocation(line: 264, column: 99, scope: !258, inlinedAt: !259)
!258 = distinct !DISubprogram(name: "__func", scope: !70, file: !70, line: 264, type: !9, scopeLine: 264, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!259 = distinct !DILocation(line: 286, column: 31, scope: !245)
!260 = !DILocation(line: 264, column: 73, scope: !258, inlinedAt: !259)
!261 = !DILocation(line: 60, column: 9, scope: !262, inlinedAt: !263)
!262 = distinct !DISubprogram(name: "__compressed_pair_elem<const (lambda at l12_lambdas.cpp:33:33) &, 0UL>", scope: !85, file: !85, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!263 = distinct !DILocation(line: 125, column: 9, scope: !264, inlinedAt: !265)
!264 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at l12_lambdas.cpp:33:33) &, std::__1::allocator<(lambda at l12_lambdas.cpp:33:33)> &&>", scope: !85, file: !85, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!265 = distinct !DILocation(line: 162, column: 9, scope: !266, inlinedAt: !267)
!266 = distinct !DISubprogram(name: "__alloc_func", scope: !70, file: !70, line: 161, type: !9, scopeLine: 162, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!267 = distinct !DILocation(line: 264, column: 73, scope: !258, inlinedAt: !259)
!268 = !DILocation(line: 288, column: 1, scope: !245)
!269 = distinct !DISubprogram(name: "__clone", scope: !70, file: !70, line: 291, type: !9, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!270 = !DILocation(line: 292, column: 29, scope: !269)
!271 = !DILocation(line: 292, column: 22, scope: !269)
!272 = !DILocation(line: 262, column: 93, scope: !273, inlinedAt: !274)
!273 = distinct !DISubprogram(name: "__func", scope: !70, file: !70, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!274 = distinct !DILocation(line: 292, column: 22, scope: !269)
!275 = !DILocation(line: 262, column: 78, scope: !273, inlinedAt: !274)
!276 = !DILocation(line: 60, column: 9, scope: !262, inlinedAt: !277)
!277 = distinct !DILocation(line: 125, column: 9, scope: !278, inlinedAt: !279)
!278 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at l12_lambdas.cpp:33:33) &, const std::__1::allocator<(lambda at l12_lambdas.cpp:33:33)> &>", scope: !85, file: !85, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!279 = distinct !DILocation(line: 159, column: 9, scope: !280, inlinedAt: !281)
!280 = distinct !DISubprogram(name: "__alloc_func", scope: !70, file: !70, line: 158, type: !9, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!281 = distinct !DILocation(line: 262, column: 78, scope: !273, inlinedAt: !274)
!282 = !DILocation(line: 293, column: 1, scope: !269)
!283 = distinct !DISubprogram(name: "destroy", scope: !70, file: !70, line: 296, type: !9, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!284 = !DILocation(line: 298, column: 1, scope: !283)
!285 = distinct !DISubprogram(name: "destroy_deallocate", scope: !70, file: !70, line: 301, type: !9, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!286 = !DILocation(line: 280, column: 3, scope: !287, inlinedAt: !288)
!287 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !249, file: !249, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!288 = distinct !DILocation(line: 302, column: 10, scope: !289, inlinedAt: !290)
!289 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !249, file: !249, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!290 = distinct !DILocation(line: 317, column: 12, scope: !291, inlinedAt: !292)
!291 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !249, file: !249, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!292 = distinct !DILocation(line: 139, column: 7, scope: !293, inlinedAt: !294)
!293 = distinct !DISubprogram(name: "deallocate", scope: !254, file: !254, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!294 = distinct !DILocation(line: 306, column: 7, scope: !285)
!295 = !DILocation(line: 307, column: 1, scope: !285)
!296 = !DILocation(line: 311, column: 10, scope: !107)
!297 = !DILocation(line: 33, column: 58, scope: !98, inlinedAt: !298)
!298 = distinct !DILocation(line: 344, column: 25, scope: !100, inlinedAt: !299)
!299 = distinct !DILocation(line: 411, column: 12, scope: !103, inlinedAt: !300)
!300 = distinct !DILocation(line: 169, column: 12, scope: !105, inlinedAt: !301)
!301 = distinct !DILocation(line: 311, column: 10, scope: !107)
!302 = !DILocation(line: 33, column: 56, scope: !98, inlinedAt: !298)
!303 = !DILocation(line: 33, column: 68, scope: !98, inlinedAt: !298)
!304 = !DILocation(line: 33, column: 74, scope: !98, inlinedAt: !298)
!305 = !DILocation(line: 426, column: 9, scope: !109, inlinedAt: !306)
!306 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !307)
!307 = distinct !DILocation(line: 33, column: 68, scope: !98, inlinedAt: !298)
!308 = !DILocation(line: 426, column: 14, scope: !109, inlinedAt: !306)
!309 = !DILocation(line: 427, column: 7, scope: !109, inlinedAt: !306)
!310 = !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !306)
!311 = !DILocation(line: 981, column: 3, scope: !111, inlinedAt: !307)
!312 = !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !298)
!313 = !DILocation(line: 33, column: 87, scope: !98, inlinedAt: !298)
!314 = !DILocation(line: 426, column: 9, scope: !109, inlinedAt: !315)
!315 = distinct !DILocation(line: 981, column: 10, scope: !111, inlinedAt: !316)
!316 = distinct !DILocation(line: 33, column: 81, scope: !98, inlinedAt: !298)
!317 = !DILocation(line: 426, column: 14, scope: !109, inlinedAt: !315)
!318 = !DILocation(line: 427, column: 7, scope: !109, inlinedAt: !315)
!319 = !DILocation(line: 428, column: 12, scope: !109, inlinedAt: !315)
!320 = !DILocation(line: 981, column: 3, scope: !111, inlinedAt: !316)
!321 = !DILocation(line: 33, column: 79, scope: !98, inlinedAt: !298)
!322 = !DILocation(line: 311, column: 3, scope: !107)
!323 = distinct !DISubprogram(name: "target", scope: !70, file: !70, line: 317, type: !9, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!324 = !DILocation(line: 308, column: 25, scope: !325, inlinedAt: !327)
!325 = distinct !DISubprogram(name: "operator==", scope: !326, file: !326, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!326 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/typeinfo", directory: "")
!327 = distinct !DILocation(line: 318, column: 12, scope: !323)
!328 = !{!329, !92, i64 8}
!329 = !{!"_ZTSSt9type_info", !92, i64 8}
!330 = !DILocation(line: 204, column: 20, scope: !331, inlinedAt: !332)
!331 = distinct !DISubprogram(name: "__eq", scope: !326, file: !326, line: 203, type: !9, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!332 = distinct !DILocation(line: 308, column: 12, scope: !325, inlinedAt: !327)
!333 = !DILocation(line: 318, column: 7, scope: !323)
!334 = !DILocation(line: 321, column: 1, scope: !323)
!335 = distinct !DISubprogram(name: "target_type", scope: !70, file: !70, line: 324, type: !9, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!336 = !DILocation(line: 325, column: 3, scope: !335)
!337 = distinct !DISubprogram(name: "~__base", scope: !70, file: !70, line: 238, type: !9, scopeLine: 238, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!338 = !DILocation(line: 238, column: 52, scope: !337)
!339 = distinct !DISubprogram(name: "~__func", scope: !70, file: !70, line: 253, type: !9, scopeLine: 253, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!340 = !DILocation(line: 253, column: 7, scope: !339)
!341 = distinct !DISubprogram(name: "__clone", scope: !70, file: !70, line: 280, type: !9, scopeLine: 280, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!342 = !DILocation(line: 283, column: 11, scope: !341)
!343 = !DILocation(line: 271, column: 10, scope: !248, inlinedAt: !344)
!344 = distinct !DILocation(line: 295, column: 10, scope: !251, inlinedAt: !345)
!345 = distinct !DILocation(line: 125, column: 32, scope: !346, inlinedAt: !347)
!346 = distinct !DISubprogram(name: "allocate", scope: !254, file: !254, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!347 = distinct !DILocation(line: 285, column: 38, scope: !341)
!348 = !DILocation(line: 286, column: 31, scope: !341)
!349 = !DILocation(line: 264, column: 99, scope: !350, inlinedAt: !351)
!350 = distinct !DISubprogram(name: "__func", scope: !70, file: !70, line: 264, type: !9, scopeLine: 264, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!351 = distinct !DILocation(line: 286, column: 31, scope: !341)
!352 = !DILocation(line: 264, column: 73, scope: !350, inlinedAt: !351)
!353 = !DILocation(line: 60, column: 9, scope: !354, inlinedAt: !355)
!354 = distinct !DISubprogram(name: "__compressed_pair_elem<const (lambda at l12_lambdas.cpp:38:10) &, 0UL>", scope: !85, file: !85, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!355 = distinct !DILocation(line: 125, column: 9, scope: !356, inlinedAt: !357)
!356 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at l12_lambdas.cpp:38:10) &, std::__1::allocator<(lambda at l12_lambdas.cpp:38:10)> &&>", scope: !85, file: !85, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!357 = distinct !DILocation(line: 162, column: 9, scope: !358, inlinedAt: !359)
!358 = distinct !DISubprogram(name: "__alloc_func", scope: !70, file: !70, line: 161, type: !9, scopeLine: 162, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!359 = distinct !DILocation(line: 264, column: 73, scope: !350, inlinedAt: !351)
!360 = !DILocation(line: 288, column: 1, scope: !341)
!361 = distinct !DISubprogram(name: "__clone", scope: !70, file: !70, line: 291, type: !9, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!362 = !DILocation(line: 292, column: 29, scope: !361)
!363 = !DILocation(line: 292, column: 22, scope: !361)
!364 = !DILocation(line: 262, column: 93, scope: !365, inlinedAt: !366)
!365 = distinct !DISubprogram(name: "__func", scope: !70, file: !70, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!366 = distinct !DILocation(line: 292, column: 22, scope: !361)
!367 = !DILocation(line: 262, column: 78, scope: !365, inlinedAt: !366)
!368 = !DILocation(line: 60, column: 9, scope: !354, inlinedAt: !369)
!369 = distinct !DILocation(line: 125, column: 9, scope: !370, inlinedAt: !371)
!370 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at l12_lambdas.cpp:38:10) &, const std::__1::allocator<(lambda at l12_lambdas.cpp:38:10)> &>", scope: !85, file: !85, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!371 = distinct !DILocation(line: 159, column: 9, scope: !372, inlinedAt: !373)
!372 = distinct !DISubprogram(name: "__alloc_func", scope: !70, file: !70, line: 158, type: !9, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!373 = distinct !DILocation(line: 262, column: 78, scope: !365, inlinedAt: !366)
!374 = !DILocation(line: 293, column: 1, scope: !361)
!375 = distinct !DISubprogram(name: "destroy", scope: !70, file: !70, line: 296, type: !9, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!376 = !DILocation(line: 298, column: 1, scope: !375)
!377 = distinct !DISubprogram(name: "destroy_deallocate", scope: !70, file: !70, line: 301, type: !9, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!378 = !DILocation(line: 280, column: 3, scope: !287, inlinedAt: !379)
!379 = distinct !DILocation(line: 302, column: 10, scope: !289, inlinedAt: !380)
!380 = distinct !DILocation(line: 317, column: 12, scope: !291, inlinedAt: !381)
!381 = distinct !DILocation(line: 139, column: 7, scope: !382, inlinedAt: !383)
!382 = distinct !DISubprogram(name: "deallocate", scope: !254, file: !254, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!383 = distinct !DILocation(line: 306, column: 7, scope: !377)
!384 = !DILocation(line: 307, column: 1, scope: !377)
!385 = distinct !DISubprogram(name: "operator()", scope: !70, file: !70, line: 310, type: !9, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!386 = !DILocation(line: 311, column: 10, scope: !385)
!387 = !{!388, !19, i64 0}
!388 = !{!"_ZTSZ10make_adderiE3$_0", !19, i64 0}
!389 = !DILocation(line: 38, column: 35, scope: !390, inlinedAt: !391)
!390 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!391 = distinct !DILocation(line: 344, column: 25, scope: !392, inlinedAt: !393)
!392 = distinct !DISubprogram(name: "__invoke<(lambda at l12_lambdas.cpp:38:10) &, int>", scope: !101, file: !101, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!393 = distinct !DILocation(line: 411, column: 12, scope: !394, inlinedAt: !395)
!394 = distinct !DISubprogram(name: "__call<(lambda at l12_lambdas.cpp:38:10) &, int>", scope: !101, file: !101, line: 410, type: !9, scopeLine: 410, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!395 = distinct !DILocation(line: 169, column: 12, scope: !396, inlinedAt: !397)
!396 = distinct !DISubprogram(name: "operator()", scope: !70, file: !70, line: 167, type: !9, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!397 = distinct !DILocation(line: 311, column: 10, scope: !385)
!398 = !DILocation(line: 311, column: 3, scope: !385)
!399 = distinct !DISubprogram(name: "target", scope: !70, file: !70, line: 317, type: !9, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!400 = !DILocation(line: 308, column: 25, scope: !325, inlinedAt: !401)
!401 = distinct !DILocation(line: 318, column: 12, scope: !399)
!402 = !DILocation(line: 204, column: 20, scope: !331, inlinedAt: !403)
!403 = distinct !DILocation(line: 308, column: 12, scope: !325, inlinedAt: !401)
!404 = !DILocation(line: 318, column: 7, scope: !399)
!405 = !DILocation(line: 321, column: 1, scope: !399)
!406 = distinct !DISubprogram(name: "target_type", scope: !70, file: !70, line: 324, type: !9, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!407 = !DILocation(line: 325, column: 3, scope: !406)
