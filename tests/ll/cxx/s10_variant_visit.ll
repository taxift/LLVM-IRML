; ModuleID = 's10_variant_visit.cpp'
source_filename = "s10_variant_visit.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"struct.std::__1::__farray" = type { [3 x ptr] }
%"struct.std::__1::__farray.46" = type { [2 x ptr] }
%"struct.std::__1::__farray.50" = type { [3 x ptr] }
%"struct.std::__1::__variant_detail::__visitation::__variant::__value_visitor" = type { ptr }
%struct.overloaded = type { i8 }
%"class.std::__1::__variant_detail::__base" = type <{ %"union.std::__1::__variant_detail::__union", i32, [4 x i8] }>
%"union.std::__1::__variant_detail::__union" = type { %"union.std::__1::__variant_detail::__union.4" }
%"union.std::__1::__variant_detail::__union.4" = type { %"union.std::__1::__variant_detail::__union.6" }
%"union.std::__1::__variant_detail::__union.6" = type { %"struct.std::__1::__variant_detail::__alt.7" }
%"struct.std::__1::__variant_detail::__alt.7" = type { %"class.std::__1::basic_string" }
%"class.std::__1::basic_string" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { %"struct.std::__1::basic_string<char>::__rep" }
%"struct.std::__1::basic_string<char>::__rep" = type { %union.anon }
%union.anon = type { %"struct.std::__1::basic_string<char>::__long" }
%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.8, i64, ptr }
%struct.anon.8 = type { i64 }
%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair.11" }
%"class.std::__1::__compressed_pair.11" = type { %"struct.std::__1::__compressed_pair_elem.12" }
%"struct.std::__1::__compressed_pair_elem.12" = type { ptr }
%"class.std::__1::variant" = type { %"class.std::__1::__variant_detail::__impl" }
%"class.std::__1::__variant_detail::__impl" = type { %"class.std::__1::__variant_detail::__copy_assignment.base", [4 x i8] }
%"class.std::__1::__variant_detail::__copy_assignment.base" = type { %"class.std::__1::__variant_detail::__move_assignment.base" }
%"class.std::__1::__variant_detail::__move_assignment.base" = type { %"class.std::__1::__variant_detail::__assignment.base" }
%"class.std::__1::__variant_detail::__assignment.base" = type { %"class.std::__1::__variant_detail::__copy_constructor.base" }
%"class.std::__1::__variant_detail::__copy_constructor.base" = type { %"class.std::__1::__variant_detail::__move_constructor.base" }
%"class.std::__1::__variant_detail::__move_constructor.base" = type { %"class.std::__1::__variant_detail::__ctor.base" }
%"class.std::__1::__variant_detail::__ctor.base" = type { %"class.std::__1::__variant_detail::__dtor.base" }
%"class.std::__1::__variant_detail::__dtor.base" = type { %"class.std::__1::__variant_detail::__base.base" }
%"class.std::__1::__variant_detail::__base.base" = type <{ %"union.std::__1::__variant_detail::__union", i32 }>
%class.anon.48 = type { i8 }
%"struct.std::__1::__variant_detail::__visitation::__variant::__value_visitor.45" = type { ptr }
%class.anon.17 = type { i8 }
%"class.std::__1::__variant_detail::__base.28" = type <{ %"union.std::__1::__variant_detail::__union.29", i32, [4 x i8] }>
%"union.std::__1::__variant_detail::__union.29" = type { %"union.std::__1::__variant_detail::__union.31" }
%"union.std::__1::__variant_detail::__union.31" = type { %"struct.std::__1::__variant_detail::__alt.32" }
%"struct.std::__1::__variant_detail::__alt.32" = type { %struct.Rect }
%struct.Rect = type { double, double }

$_ZNSt3__126__throw_bad_variant_accessB8ne180100Ev = comdat any

$__clang_call_terminate = comdat any

$_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm0EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_ = comdat any

$_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm1EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_ = comdat any

$_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm2EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_ = comdat any

@_ZTISt18bad_variant_access = external constant ptr
@_ZTVSt18bad_variant_access = external unnamed_addr constant { [5 x ptr] }, align 8
@"__const._ZNSt3__116__variant_detail12__visitation6__base11__visit_altB8ne180100INS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSG_E3$_1Z15variant_numericSG_E3$_2EEEEJRKNS0_6__implIJidSD_EEEEEEDcOT_DpOT0_.__fmatrix" = private unnamed_addr constant %"struct.std::__1::__farray" { [3 x ptr] [ptr @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm0EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSI_E3$_1Z15variant_numericSI_E3$_2EEEEJRKNS0_6__baseILNS0_6_TraitE1EJidSF_EEEEEEDcT_DpT0_", ptr @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm1EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSI_E3$_1Z15variant_numericSI_E3$_2EEEEJRKNS0_6__baseILNS0_6_TraitE1EJidSF_EEEEEEDcT_DpT0_", ptr @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm2EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSI_E3$_1Z15variant_numericSI_E3$_2EEEEJRKNS0_6__baseILNS0_6_TraitE1EJidSF_EEEEEEDcT_DpT0_"] }, align 8
@"__const._ZNSt3__116__variant_detail12__visitation6__base11__visit_altB8ne180100INS1_9__variant15__value_visitorIZ12variant_areaRKNS_7variantIJ6Circle4RectEEEE3$_0EEJRKNS0_6__implIJS7_S8_EEEEEEDcOT_DpOT0_.__fmatrix" = private unnamed_addr constant %"struct.std::__1::__farray.46" { [2 x ptr] [ptr @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm0EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorIZ12variant_areaRKNS_7variantIJ6Circle4RectEEEE3$_0EEJRKNS0_6__baseILNS0_6_TraitE0EJS9_SA_EEEEEEDcT_DpT0_", ptr @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm1EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorIZ12variant_areaRKNS_7variantIJ6Circle4RectEEEE3$_0EEJRKNS0_6__baseILNS0_6_TraitE0EJS9_SA_EEEEEEDcT_DpT0_"] }, align 8
@__const._ZNSt3__116__variant_detail12__visitation6__base11__visit_altB8ne180100IZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRSE_EEEDcOSF_DpOT0_.__fmatrix = private unnamed_addr constant %"struct.std::__1::__farray.50" { [3 x ptr] [ptr @_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm0EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_, ptr @_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm1EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_, ptr @_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm2EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_] }, align 8

; Function Attrs: mustprogress uwtable
define dso_local noundef double @_Z15variant_numericRKNSt3__17variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEE(ptr noundef nonnull align 8 dereferenceable(32) %0) local_unnamed_addr #0 !dbg !8 {
  %2 = alloca %"struct.std::__1::__variant_detail::__visitation::__variant::__value_visitor", align 8
  %3 = alloca %struct.overloaded, align 1
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %3) #10, !dbg !11
  %4 = getelementptr inbounds %"class.std::__1::__variant_detail::__base", ptr %0, i64 0, i32 1, !dbg !12
  %5 = load i32, ptr %4, align 8, !dbg !12, !tbaa !24
  %6 = icmp eq i32 %5, -1, !dbg !29
  br i1 %6, label %7, label %8, !dbg !30

7:                                                ; preds = %1
  tail call void @_ZNSt3__126__throw_bad_variant_accessB8ne180100Ev() #11, !dbg !31
  unreachable, !dbg !31

8:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10, !dbg !32
  store ptr %3, ptr %2, align 8, !dbg !32
  %9 = zext i32 %5 to i64
  %10 = getelementptr inbounds [3 x ptr], ptr @"__const._ZNSt3__116__variant_detail12__visitation6__base11__visit_altB8ne180100INS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSG_E3$_1Z15variant_numericSG_E3$_2EEEEJRKNS0_6__implIJidSD_EEEEEEDcOT_DpOT0_.__fmatrix", i64 0, i64 %9, !dbg !35
  %11 = load ptr, ptr %10, align 8, !dbg !44, !tbaa !45
  %12 = call noundef double %11(ptr noundef nonnull align 8 dereferenceable(8) %2, ptr noundef nonnull align 8 dereferenceable(28) %0), !dbg !44
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10, !dbg !47
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %3) #10, !dbg !48
  ret double %12, !dbg !48
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress uwtable
define dso_local noundef double @_Z11variant_sumRKNSt3__16vectorINS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEENS5_IS8_EEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !49 {
  %2 = alloca %"struct.std::__1::__variant_detail::__visitation::__variant::__value_visitor", align 8
  %3 = alloca %struct.overloaded, align 1
  %4 = load ptr, ptr %0, align 8, !dbg !50, !tbaa !54
  %5 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !58
  %6 = load ptr, ptr %5, align 8, !dbg !58, !tbaa !61
  %7 = icmp eq ptr %4, %6, !dbg !62
  br i1 %7, label %8, label %10, !dbg !68

8:                                                ; preds = %17, %1
  %9 = phi double [ 0.000000e+00, %1 ], [ %22, %17 ], !dbg !69
  ret double %9, !dbg !70

10:                                               ; preds = %1, %17
  %11 = phi double [ %22, %17 ], [ 0.000000e+00, %1 ]
  %12 = phi ptr [ %23, %17 ], [ %4, %1 ]
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %3) #10, !dbg !71
  %13 = getelementptr inbounds %"class.std::__1::__variant_detail::__base", ptr %12, i64 0, i32 1, !dbg !73
  %14 = load i32, ptr %13, align 8, !dbg !73, !tbaa !24
  %15 = icmp eq i32 %14, -1, !dbg !79
  br i1 %15, label %16, label %17, !dbg !80

16:                                               ; preds = %10
  call void @_ZNSt3__126__throw_bad_variant_accessB8ne180100Ev() #11, !dbg !81
  unreachable, !dbg !81

17:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10, !dbg !82
  store ptr %3, ptr %2, align 8, !dbg !82
  %18 = zext i32 %14 to i64
  %19 = getelementptr inbounds [3 x ptr], ptr @"__const._ZNSt3__116__variant_detail12__visitation6__base11__visit_altB8ne180100INS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSG_E3$_1Z15variant_numericSG_E3$_2EEEEJRKNS0_6__implIJidSD_EEEEEEDcOT_DpOT0_.__fmatrix", i64 0, i64 %18, !dbg !84
  %20 = load ptr, ptr %19, align 8, !dbg !89, !tbaa !45
  %21 = call noundef double %20(ptr noundef nonnull align 8 dereferenceable(8) %2, ptr noundef nonnull align 8 dereferenceable(28) %12), !dbg !89
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10, !dbg !90
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %3) #10, !dbg !91
  %22 = fadd double %11, %21, !dbg !92
  %23 = getelementptr inbounds %"class.std::__1::variant", ptr %12, i64 1, !dbg !93
  %24 = icmp eq ptr %23, %6, !dbg !62
  br i1 %24, label %8, label %10, !dbg !68, !llvm.loop !96
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z19variant_index_countRKNSt3__16vectorINS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEENS5_IS8_EEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #2 !dbg !99 {
  %2 = load ptr, ptr %0, align 8, !dbg !100, !tbaa !54
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !102
  %4 = load ptr, ptr %3, align 8, !dbg !102, !tbaa !61
  %5 = icmp eq ptr %2, %4, !dbg !104
  br i1 %5, label %39, label %6, !dbg !107

6:                                                ; preds = %1
  %7 = ptrtoint ptr %4 to i64, !dbg !104
  %8 = ptrtoint ptr %2 to i64, !dbg !102
  %9 = add i64 %7, -32, !dbg !108
  %10 = sub i64 %9, %8, !dbg !108
  %11 = icmp ult i64 %10, 256, !dbg !108
  br i1 %11, label %36, label %12, !dbg !108

12:                                               ; preds = %6
  %13 = lshr i64 %10, 5, !dbg !108
  %14 = add nuw nsw i64 %13, 1, !dbg !108
  %15 = and i64 %14, 7, !dbg !108
  %16 = icmp eq i64 %15, 0, !dbg !108
  %17 = select i1 %16, i64 8, i64 %15, !dbg !108
  %18 = sub nsw i64 %14, %17, !dbg !108
  %19 = shl i64 %18, 5, !dbg !108
  %20 = getelementptr i8, ptr %2, i64 %19, !dbg !108
  %21 = getelementptr %"class.std::__1::__variant_detail::__base", ptr %2, i64 0, i32 1, !dbg !108
  br label %22, !dbg !108

22:                                               ; preds = %22, %12
  %23 = phi i64 [ 0, %12 ], [ %32, %22 ]
  %24 = phi <8 x i32> [ zeroinitializer, %12 ], [ %31, %22 ]
  %25 = shl i64 %23, 5, !dbg !108
  %26 = getelementptr i8, ptr %21, i64 %25, !dbg !109
  %27 = load <64 x i32>, ptr %26, align 8, !dbg !109, !tbaa !24
  %28 = shufflevector <64 x i32> %27, <64 x i32> poison, <8 x i32> <i32 0, i32 8, i32 16, i32 24, i32 32, i32 40, i32 48, i32 56>, !dbg !109
  %29 = icmp eq <8 x i32> %28, <i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2>, !dbg !117
  %30 = zext <8 x i1> %29 to <8 x i32>, !dbg !118
  %31 = add <8 x i32> %24, %30, !dbg !118
  %32 = add nuw i64 %23, 8
  %33 = icmp eq i64 %32, %18
  br i1 %33, label %34, label %22, !llvm.loop !119

34:                                               ; preds = %22
  %35 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %31), !dbg !107
  br label %36, !dbg !107

36:                                               ; preds = %6, %34
  %37 = phi i32 [ 0, %6 ], [ %35, %34 ]
  %38 = phi ptr [ %2, %6 ], [ %20, %34 ]
  br label %41, !dbg !108

39:                                               ; preds = %41, %1
  %40 = phi i32 [ 0, %1 ], [ %48, %41 ], !dbg !123
  ret i32 %40, !dbg !124

41:                                               ; preds = %36, %41
  %42 = phi i32 [ %48, %41 ], [ %37, %36 ]
  %43 = phi ptr [ %49, %41 ], [ %38, %36 ]
  %44 = getelementptr inbounds %"class.std::__1::__variant_detail::__base", ptr %43, i64 0, i32 1, !dbg !109
  %45 = load i32, ptr %44, align 8, !dbg !109, !tbaa !24
  %46 = icmp eq i32 %45, 2, !dbg !117
  %47 = zext i1 %46 to i32, !dbg !118
  %48 = add nuw nsw i32 %42, %47, !dbg !118
  %49 = getelementptr inbounds %"class.std::__1::variant", ptr %43, i64 1, !dbg !125
  %50 = icmp eq ptr %49, %4, !dbg !104
  br i1 %50, label %39, label %41, !dbg !107, !llvm.loop !127
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i32 @_Z14variant_get_ifRNSt3__17variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEE(ptr noundef nonnull align 8 dereferenceable(32) %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !128 {
  %2 = alloca %class.anon.48, align 1
  %3 = getelementptr inbounds %"class.std::__1::__variant_detail::__base", ptr %0, i64 0, i32 1, !dbg !129
  %4 = load i32, ptr %3, align 8, !dbg !129, !tbaa !24
  switch i32 %4, label %8 [
    i32 0, label %5
    i32 -1, label %16
  ], !dbg !140

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !141, !tbaa !142
  %7 = add nsw i32 %6, 1, !dbg !141
  store i32 %7, ptr %0, align 8, !dbg !141, !tbaa !142
  br label %17

8:                                                ; preds = %1
  %9 = zext i32 %4 to i64
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %2) #10, !dbg !143
  %10 = getelementptr inbounds [3 x ptr], ptr @__const._ZNSt3__116__variant_detail12__visitation6__base11__visit_altB8ne180100IZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRSE_EEEDcOSF_DpOT0_.__fmatrix, i64 0, i64 %9, !dbg !156
  %11 = load ptr, ptr %10, align 8, !dbg !163, !tbaa !45
  invoke void %11(ptr noundef nonnull align 1 dereferenceable(1) %2, ptr noundef nonnull align 8 dereferenceable(28) %0)
          to label %12 unwind label %13, !dbg !163

12:                                               ; preds = %8
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %2) #10, !dbg !143
  br label %16, !dbg !143

13:                                               ; preds = %8
  %14 = landingpad { ptr, i32 }
          catch ptr null, !dbg !143
  %15 = extractvalue { ptr, i32 } %14, 0, !dbg !143
  call void @__clang_call_terminate(ptr %15) #12, !dbg !143
  unreachable, !dbg !143

16:                                               ; preds = %1, %12
  store i32 0, ptr %0, align 8, !dbg !164, !tbaa !169
  store i32 0, ptr %3, align 8, !dbg !171, !tbaa !24
  br label %17, !dbg !172

17:                                               ; preds = %5, %16
  %18 = phi i32 [ %7, %5 ], [ 0, %16 ], !dbg !173
  ret i32 %18, !dbg !174
}

; Function Attrs: mustprogress uwtable
define dso_local noundef double @_Z12variant_areaRKNSt3__17variantIJ6Circle4RectEEE(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !175 {
  %2 = alloca %"struct.std::__1::__variant_detail::__visitation::__variant::__value_visitor.45", align 8
  %3 = alloca %class.anon.17, align 1
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %3) #10, !dbg !176
  %4 = getelementptr inbounds %"class.std::__1::__variant_detail::__base.28", ptr %0, i64 0, i32 1, !dbg !177
  %5 = load i32, ptr %4, align 8, !dbg !177, !tbaa !188
  %6 = icmp eq i32 %5, -1, !dbg !190
  br i1 %6, label %7, label %8, !dbg !191

7:                                                ; preds = %1
  tail call void @_ZNSt3__126__throw_bad_variant_accessB8ne180100Ev() #11, !dbg !192
  unreachable, !dbg !192

8:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10, !dbg !193
  store ptr %3, ptr %2, align 8, !dbg !193
  %9 = zext i32 %5 to i64
  %10 = getelementptr inbounds [2 x ptr], ptr @"__const._ZNSt3__116__variant_detail12__visitation6__base11__visit_altB8ne180100INS1_9__variant15__value_visitorIZ12variant_areaRKNS_7variantIJ6Circle4RectEEEE3$_0EEJRKNS0_6__implIJS7_S8_EEEEEEDcOT_DpOT0_.__fmatrix", i64 0, i64 %9, !dbg !196
  %11 = load ptr, ptr %10, align 8, !dbg !205, !tbaa !45
  %12 = call noundef double %11(ptr noundef nonnull align 8 dereferenceable(8) %2, ptr noundef nonnull align 8 dereferenceable(20) %0), !dbg !205
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10, !dbg !206
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %3) #10, !dbg !207
  ret double %12, !dbg !207
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__126__throw_bad_variant_accessB8ne180100Ev() local_unnamed_addr #4 comdat !dbg !208 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #10, !dbg !209
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt18bad_variant_access, i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !210, !tbaa !213
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt18bad_variant_access, ptr nonnull @_ZNSt9exceptionD2Ev) #11, !dbg !209
  unreachable, !dbg !209
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt9exceptionD2Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #5

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef double @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm0EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSI_E3$_1Z15variant_numericSI_E3$_2EEEEJRKNS0_6__baseILNS0_6_TraitE1EJidSF_EEEEEEDcT_DpT0_"(ptr nocapture nonnull readnone align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(28) %1) #6 align 2 !dbg !215 {
  %3 = load i32, ptr %1, align 8, !dbg !216, !tbaa !142
  %4 = sitofp i32 %3 to double, !dbg !217
  ret double %4, !dbg !227
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef double @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm1EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSI_E3$_1Z15variant_numericSI_E3$_2EEEEJRKNS0_6__baseILNS0_6_TraitE1EJidSF_EEEEEEDcT_DpT0_"(ptr nocapture nonnull readnone align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(28) %1) #6 align 2 !dbg !228 {
  %3 = load double, ptr %1, align 8, !dbg !229, !tbaa !230
  ret double %3, !dbg !232
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef double @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm2EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorI10overloadedIJZ15variant_numericRKNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEEE3$_0Z15variant_numericSI_E3$_1Z15variant_numericSI_E3$_2EEEEJRKNS0_6__baseILNS0_6_TraitE1EJidSF_EEEEEEDcT_DpT0_"(ptr nocapture nonnull readnone align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(28) %1) #6 align 2 !dbg !233 {
  %3 = load i8, ptr %1, align 8, !dbg !234
  %4 = getelementptr inbounds i8, ptr %1, i64 8, !dbg !234
  %5 = load i64, ptr %4, align 8, !dbg !234
  %6 = and i8 %3, 1, !dbg !235
  %7 = icmp eq i8 %6, 0, !dbg !249
  %8 = lshr i8 %3, 1, !dbg !250
  %9 = zext nneg i8 %8 to i64, !dbg !250
  %10 = select i1 %7, i64 %9, i64 %5, !dbg !250
  %11 = uitofp i64 %10 to double, !dbg !251
  ret double %11, !dbg !252
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #7 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #10
  tail call void @_ZSt9terminatev() #12
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef double @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm0EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorIZ12variant_areaRKNS_7variantIJ6Circle4RectEEEE3$_0EEJRKNS0_6__baseILNS0_6_TraitE0EJS9_SA_EEEEEEDcT_DpT0_"(ptr nocapture nonnull readnone align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(20) %1) #6 align 2 !dbg !253 {
  %3 = load double, ptr %1, align 8, !dbg !254, !tbaa !255
  %4 = fmul double %3, 3.141590e+00, !dbg !257
  %5 = fmul double %3, %4, !dbg !266
  ret double %5, !dbg !267
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef double @"_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm1EEE10__dispatchB8ne180100IONS1_9__variant15__value_visitorIZ12variant_areaRKNS_7variantIJ6Circle4RectEEEE3$_0EEJRKNS0_6__baseILNS0_6_TraitE0EJS9_SA_EEEEEEDcT_DpT0_"(ptr nocapture nonnull readnone align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(20) %1) #6 align 2 !dbg !268 {
  %3 = load double, ptr %1, align 8, !dbg !269, !tbaa !270
  %4 = getelementptr inbounds i8, ptr %1, i64 8, !dbg !269
  %5 = load double, ptr %4, align 8, !dbg !269, !tbaa !272
  %6 = fmul double %3, %5, !dbg !273
  ret double %6, !dbg !282
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm0EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 8 dereferenceable(28) %1) #0 comdat align 2 !dbg !283 {
  ret void, !dbg !284
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm1EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 8 dereferenceable(28) %1) #0 comdat align 2 !dbg !285 {
  ret void, !dbg !286
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__116__variant_detail12__visitation6__base12__dispatcherIJLm2EEE10__dispatchB8ne180100IOZNS0_6__dtorINS0_8__traitsIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELNS0_6_TraitE1EE9__destroyB8ne180100EvEUlRT_E_JRNS0_6__baseILSF_1EJidSD_EEEEEEDcSH_DpT0_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 8 dereferenceable(28) %1) #0 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !287 {
  %3 = load i8, ptr %1, align 8, !dbg !288
  %4 = and i8 %3, 1, !dbg !288
  %5 = icmp eq i8 %4, 0, !dbg !298
  br i1 %5, label %9, label %6, !dbg !299

6:                                                ; preds = %2
  %7 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2, !dbg !300
  %8 = load ptr, ptr %7, align 8, !dbg !300, !tbaa !303
  tail call void @_ZdlPv(ptr noundef %8) #13, !dbg !304
  br label %9, !dbg !318

9:                                                ; preds = %2, %6
  ret void, !dbg !319
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #9

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nounwind }
attributes #11 = { noreturn }
attributes #12 = { noreturn nounwind }
attributes #13 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s10_variant_visit.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "variant_numeric", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 12, column: 21, scope: !8)
!12 = !DILocation(line: 725, column: 12, scope: !13, inlinedAt: !15)
!13 = distinct !DISubprogram(name: "index", scope: !14, file: !14, line: 724, type: !9, scopeLine: 724, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/variant", directory: "")
!15 = distinct !DILocation(line: 722, column: 89, scope: !16, inlinedAt: !17)
!16 = distinct !DISubprogram(name: "valueless_by_exception", scope: !14, file: !14, line: 722, type: !9, scopeLine: 722, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = distinct !DILocation(line: 1283, column: 20, scope: !18, inlinedAt: !19)
!18 = distinct !DISubprogram(name: "valueless_by_exception", scope: !14, file: !14, line: 1282, type: !9, scopeLine: 1282, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = distinct !DILocation(line: 1550, column: 60, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__throw_if_valueless<const std::__1::variant<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 1549, type: !9, scopeLine: 1549, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = distinct !DILocation(line: 1560, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "visit<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)>, const std::__1::variant<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &, void>", scope: !14, file: !14, line: 1558, type: !9, scopeLine: 1558, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = distinct !DILocation(line: 12, column: 10, scope: !8)
!24 = !{!25, !28, i64 24}
!25 = !{!"_ZTSNSt3__116__variant_detail6__baseILNS0_6_TraitE1EJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEE", !26, i64 0, !28, i64 24}
!26 = !{!"omnipotent char", !27, i64 0}
!27 = !{!"Simple C++ TBAA"}
!28 = !{!"int", !26, i64 0}
!29 = !DILocation(line: 725, column: 20, scope: !13, inlinedAt: !15)
!30 = !DILocation(line: 1551, column: 7, scope: !20, inlinedAt: !21)
!31 = !DILocation(line: 1552, column: 5, scope: !20, inlinedAt: !21)
!32 = !DILocation(line: 598, column: 24, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "__visit_value<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)>, const std::__1::variant<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = distinct !DILocation(line: 1561, column: 10, scope: !22, inlinedAt: !23)
!35 = !DILocation(line: 288, column: 93, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "operator[]", scope: !14, file: !14, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = distinct !DILocation(line: 513, column: 17, scope: !38, inlinedAt: !39)
!38 = distinct !DISubprogram(name: "__at<double (*)(std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> > &&, const std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &), 3UL>", scope: !14, file: !14, line: 512, type: !9, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = distinct !DILocation(line: 501, column: 12, scope: !40, inlinedAt: !41)
!40 = distinct !DISubprogram(name: "__visit_alt<std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> >, const std::__1::__variant_detail::__impl<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 499, type: !9, scopeLine: 499, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = distinct !DILocation(line: 586, column: 12, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "__visit_alt<std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> >, const std::__1::variant<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 585, type: !9, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 598, column: 12, scope: !33, inlinedAt: !34)
!44 = !DILocation(line: 501, column: 12, scope: !40, inlinedAt: !41)
!45 = !{!46, !46, i64 0}
!46 = !{!"any pointer", !26, i64 0}
!47 = !DILocation(line: 598, column: 5, scope: !33, inlinedAt: !34)
!48 = !DILocation(line: 12, column: 3, scope: !8)
!49 = distinct !DISubprogram(name: "variant_sum", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = !DILocation(line: 1375, column: 28, scope: !51, inlinedAt: !53)
!51 = distinct !DISubprogram(name: "begin", scope: !52, file: !52, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!53 = distinct !DILocation(line: 20, column: 22, scope: !49)
!54 = !{!55, !46, i64 0}
!55 = !{!"_ZTSNSt3__16vectorINS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEENS5_IS8_EEEE", !46, i64 0, !46, i64 8, !56, i64 16}
!56 = !{!"_ZTSNSt3__117__compressed_pairIPNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEENS5_IS8_EEEE", !57, i64 0}
!57 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_7variantIJidNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEELi0ELb0EEE", !46, i64 0}
!58 = !DILocation(line: 1387, column: 28, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "end", scope: !52, file: !52, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 20, column: 22, scope: !49)
!61 = !{!55, !46, i64 8}
!62 = !DILocation(line: 109, column: 21, scope: !63, inlinedAt: !65)
!63 = distinct !DISubprogram(name: "operator==<const std::__1::variant<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > *>", scope: !64, file: !64, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!65 = distinct !DILocation(line: 133, column: 16, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "operator!=<const std::__1::variant<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > *>", scope: !64, file: !64, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = distinct !DILocation(line: 20, column: 22, scope: !49)
!68 = !DILocation(line: 20, column: 22, scope: !49)
!69 = !DILocation(line: 0, scope: !49)
!70 = !DILocation(line: 21, column: 3, scope: !49)
!71 = !DILocation(line: 12, column: 21, scope: !8, inlinedAt: !72)
!72 = distinct !DILocation(line: 20, column: 35, scope: !49)
!73 = !DILocation(line: 725, column: 12, scope: !13, inlinedAt: !74)
!74 = distinct !DILocation(line: 722, column: 89, scope: !16, inlinedAt: !75)
!75 = distinct !DILocation(line: 1283, column: 20, scope: !18, inlinedAt: !76)
!76 = distinct !DILocation(line: 1550, column: 60, scope: !20, inlinedAt: !77)
!77 = distinct !DILocation(line: 1560, column: 3, scope: !22, inlinedAt: !78)
!78 = distinct !DILocation(line: 12, column: 10, scope: !8, inlinedAt: !72)
!79 = !DILocation(line: 725, column: 20, scope: !13, inlinedAt: !74)
!80 = !DILocation(line: 1551, column: 7, scope: !20, inlinedAt: !77)
!81 = !DILocation(line: 1552, column: 5, scope: !20, inlinedAt: !77)
!82 = !DILocation(line: 598, column: 24, scope: !33, inlinedAt: !83)
!83 = distinct !DILocation(line: 1561, column: 10, scope: !22, inlinedAt: !78)
!84 = !DILocation(line: 288, column: 93, scope: !36, inlinedAt: !85)
!85 = distinct !DILocation(line: 513, column: 17, scope: !38, inlinedAt: !86)
!86 = distinct !DILocation(line: 501, column: 12, scope: !40, inlinedAt: !87)
!87 = distinct !DILocation(line: 586, column: 12, scope: !42, inlinedAt: !88)
!88 = distinct !DILocation(line: 598, column: 12, scope: !33, inlinedAt: !83)
!89 = !DILocation(line: 501, column: 12, scope: !40, inlinedAt: !87)
!90 = !DILocation(line: 598, column: 5, scope: !33, inlinedAt: !83)
!91 = !DILocation(line: 12, column: 3, scope: !8, inlinedAt: !72)
!92 = !DILocation(line: 20, column: 32, scope: !49)
!93 = !DILocation(line: 53, column: 5, scope: !94, inlinedAt: !95)
!94 = distinct !DISubprogram(name: "operator++", scope: !64, file: !64, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = distinct !DILocation(line: 20, column: 22, scope: !49)
!96 = distinct !{!96, !97, !98}
!97 = !DILocation(line: 20, column: 3, scope: !49)
!98 = !DILocation(line: 20, column: 52, scope: !49)
!99 = distinct !DISubprogram(name: "variant_index_count", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DILocation(line: 1375, column: 28, scope: !51, inlinedAt: !101)
!101 = distinct !DILocation(line: 26, column: 22, scope: !99)
!102 = !DILocation(line: 1387, column: 28, scope: !59, inlinedAt: !103)
!103 = distinct !DILocation(line: 26, column: 22, scope: !99)
!104 = !DILocation(line: 109, column: 21, scope: !63, inlinedAt: !105)
!105 = distinct !DILocation(line: 133, column: 16, scope: !66, inlinedAt: !106)
!106 = distinct !DILocation(line: 26, column: 22, scope: !99)
!107 = !DILocation(line: 26, column: 22, scope: !99)
!108 = !DILocation(line: 26, column: 3, scope: !99)
!109 = !DILocation(line: 725, column: 12, scope: !13, inlinedAt: !110)
!110 = distinct !DILocation(line: 1286, column: 82, scope: !111, inlinedAt: !112)
!111 = distinct !DISubprogram(name: "index", scope: !14, file: !14, line: 1286, type: !9, scopeLine: 1286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = distinct !DILocation(line: 1327, column: 14, scope: !113, inlinedAt: !114)
!113 = distinct !DISubprogram(name: "__holds_alternative<2UL, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !14, file: !14, line: 1326, type: !9, scopeLine: 1326, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!114 = distinct !DILocation(line: 1332, column: 10, scope: !115, inlinedAt: !116)
!115 = distinct !DISubprogram(name: "holds_alternative<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !14, file: !14, line: 1331, type: !9, scopeLine: 1331, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!116 = distinct !DILocation(line: 26, column: 34, scope: !99)
!117 = !DILocation(line: 1327, column: 22, scope: !113, inlinedAt: !114)
!118 = !DILocation(line: 26, column: 34, scope: !99)
!119 = distinct !{!119, !108, !120, !121, !122}
!120 = !DILocation(line: 26, column: 76, scope: !99)
!121 = !{!"llvm.loop.isvectorized", i32 1}
!122 = !{!"llvm.loop.unroll.runtime.disable"}
!123 = !DILocation(line: 0, scope: !99)
!124 = !DILocation(line: 27, column: 3, scope: !99)
!125 = !DILocation(line: 53, column: 5, scope: !94, inlinedAt: !126)
!126 = distinct !DILocation(line: 26, column: 22, scope: !99)
!127 = distinct !{!127, !108, !120, !122, !121}
!128 = distinct !DISubprogram(name: "variant_get_if", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = !DILocation(line: 725, column: 12, scope: !13, inlinedAt: !130)
!130 = distinct !DILocation(line: 1286, column: 82, scope: !111, inlinedAt: !131)
!131 = distinct !DILocation(line: 1327, column: 14, scope: !132, inlinedAt: !133)
!132 = distinct !DISubprogram(name: "__holds_alternative<0UL, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !14, file: !14, line: 1326, type: !9, scopeLine: 1326, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!133 = distinct !DILocation(line: 1409, column: 17, scope: !134, inlinedAt: !135)
!134 = distinct !DISubprogram(name: "__generic_get_if<0UL, std::__1::variant<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > >", scope: !14, file: !14, line: 1407, type: !9, scopeLine: 1407, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!135 = distinct !DILocation(line: 1417, column: 10, scope: !136, inlinedAt: !137)
!136 = distinct !DISubprogram(name: "get_if<0UL, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !14, file: !14, line: 1414, type: !9, scopeLine: 1414, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!137 = distinct !DILocation(line: 1431, column: 10, scope: !138, inlinedAt: !139)
!138 = distinct !DISubprogram(name: "get_if<int, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !14, file: !14, line: 1429, type: !9, scopeLine: 1429, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!139 = distinct !DILocation(line: 31, column: 17, scope: !128)
!140 = !DILocation(line: 31, column: 13, scope: !128)
!141 = !DILocation(line: 31, column: 44, scope: !128)
!142 = !{!28, !28, i64 0}
!143 = !DILocation(line: 773, column: 1, scope: !144, inlinedAt: !145)
!144 = distinct !DISubprogram(name: "__destroy", scope: !14, file: !14, line: 773, type: !9, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!145 = distinct !DILocation(line: 895, column: 11, scope: !146, inlinedAt: !147)
!146 = distinct !DISubprogram(name: "__emplace<0UL, int>", scope: !14, file: !14, line: 894, type: !9, scopeLine: 894, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = distinct !DILocation(line: 908, column: 74, scope: !148, inlinedAt: !149)
!148 = distinct !DISubprogram(name: "operator()", scope: !14, file: !14, line: 908, type: !9, scopeLine: 908, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = distinct !DILocation(line: 915, column: 7, scope: !150, inlinedAt: !151)
!150 = distinct !DISubprogram(name: "__assign_alt<0UL, int, int>", scope: !14, file: !14, line: 903, type: !9, scopeLine: 903, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!151 = distinct !DILocation(line: 1018, column: 11, scope: !152, inlinedAt: !153)
!152 = distinct !DISubprogram(name: "__assign<0UL, int>", scope: !14, file: !14, line: 1017, type: !9, scopeLine: 1017, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!153 = distinct !DILocation(line: 1242, column: 22, scope: !154, inlinedAt: !155)
!154 = distinct !DISubprogram(name: "operator=<int, 0, int, 0UL, 0>", scope: !14, file: !14, line: 1241, type: !9, scopeLine: 1241, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!155 = distinct !DILocation(line: 32, column: 5, scope: !128)
!156 = !DILocation(line: 288, column: 93, scope: !157, inlinedAt: !158)
!157 = distinct !DISubprogram(name: "operator[]", scope: !14, file: !14, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!158 = distinct !DILocation(line: 513, column: 17, scope: !159, inlinedAt: !160)
!159 = distinct !DISubprogram(name: "__at<void (*)((lambda at /usr/lib/llvm-18/bin/../include/c++/v1/variant:773:1) &&, std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &), 3UL>", scope: !14, file: !14, line: 512, type: !9, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!160 = distinct !DILocation(line: 501, column: 12, scope: !161, inlinedAt: !162)
!161 = distinct !DISubprogram(name: "__visit_alt<(lambda at /usr/lib/llvm-18/bin/../include/c++/v1/variant:773:1), std::__1::__variant_detail::__dtor<std::__1::__variant_detail::__traits<int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >, (std::__1::__variant_detail::_Trait)1> &>", scope: !14, file: !14, line: 499, type: !9, scopeLine: 499, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = distinct !DILocation(line: 773, column: 1, scope: !144, inlinedAt: !145)
!163 = !DILocation(line: 501, column: 12, scope: !161, inlinedAt: !162)
!164 = !DILocation(line: 662, column: 9, scope: !165, inlinedAt: !166)
!165 = distinct !DISubprogram(name: "__alt<int>", scope: !14, file: !14, line: 661, type: !9, scopeLine: 662, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!166 = distinct !DILocation(line: 803, column: 40, scope: !167, inlinedAt: !168)
!167 = distinct !DISubprogram(name: "__construct_alt<0UL, int, int>", scope: !14, file: !14, line: 802, type: !9, scopeLine: 802, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!168 = distinct !DILocation(line: 896, column: 21, scope: !146, inlinedAt: !147)
!169 = !{!170, !28, i64 0}
!170 = !{!"_ZTSNSt3__116__variant_detail5__altILm0EiEE", !28, i64 0}
!171 = !DILocation(line: 897, column: 19, scope: !146, inlinedAt: !147)
!172 = !DILocation(line: 33, column: 3, scope: !128)
!173 = !DILocation(line: 0, scope: !128)
!174 = !DILocation(line: 34, column: 1, scope: !128)
!175 = distinct !DISubprogram(name: "variant_area", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!176 = !DILocation(line: 41, column: 21, scope: !175)
!177 = !DILocation(line: 725, column: 12, scope: !178, inlinedAt: !179)
!178 = distinct !DISubprogram(name: "index", scope: !14, file: !14, line: 724, type: !9, scopeLine: 724, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!179 = distinct !DILocation(line: 722, column: 89, scope: !180, inlinedAt: !181)
!180 = distinct !DISubprogram(name: "valueless_by_exception", scope: !14, file: !14, line: 722, type: !9, scopeLine: 722, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!181 = distinct !DILocation(line: 1283, column: 20, scope: !182, inlinedAt: !183)
!182 = distinct !DISubprogram(name: "valueless_by_exception", scope: !14, file: !14, line: 1282, type: !9, scopeLine: 1282, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!183 = distinct !DILocation(line: 1550, column: 60, scope: !184, inlinedAt: !185)
!184 = distinct !DISubprogram(name: "__throw_if_valueless<const std::__1::variant<Circle, Rect> &>", scope: !14, file: !14, line: 1549, type: !9, scopeLine: 1549, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!185 = distinct !DILocation(line: 1560, column: 3, scope: !186, inlinedAt: !187)
!186 = distinct !DISubprogram(name: "visit<(lambda at s10_variant_visit.cpp:41:21), const std::__1::variant<Circle, Rect> &, void>", scope: !14, file: !14, line: 1558, type: !9, scopeLine: 1558, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!187 = distinct !DILocation(line: 41, column: 10, scope: !175)
!188 = !{!189, !28, i64 16}
!189 = !{!"_ZTSNSt3__116__variant_detail6__baseILNS0_6_TraitE0EJ6Circle4RectEEE", !26, i64 0, !28, i64 16}
!190 = !DILocation(line: 725, column: 20, scope: !178, inlinedAt: !179)
!191 = !DILocation(line: 1551, column: 7, scope: !184, inlinedAt: !185)
!192 = !DILocation(line: 1552, column: 5, scope: !184, inlinedAt: !185)
!193 = !DILocation(line: 598, column: 24, scope: !194, inlinedAt: !195)
!194 = distinct !DISubprogram(name: "__visit_value<(lambda at s10_variant_visit.cpp:41:21), const std::__1::variant<Circle, Rect> &>", scope: !14, file: !14, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!195 = distinct !DILocation(line: 1561, column: 10, scope: !186, inlinedAt: !187)
!196 = !DILocation(line: 288, column: 93, scope: !197, inlinedAt: !198)
!197 = distinct !DISubprogram(name: "operator[]", scope: !14, file: !14, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!198 = distinct !DILocation(line: 513, column: 17, scope: !199, inlinedAt: !200)
!199 = distinct !DISubprogram(name: "__at<double (*)(std::__1::__variant_detail::__visitation::__variant::__value_visitor<(lambda at s10_variant_visit.cpp:41:21)> &&, const std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)0, Circle, Rect> &), 2UL>", scope: !14, file: !14, line: 512, type: !9, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!200 = distinct !DILocation(line: 501, column: 12, scope: !201, inlinedAt: !202)
!201 = distinct !DISubprogram(name: "__visit_alt<std::__1::__variant_detail::__visitation::__variant::__value_visitor<(lambda at s10_variant_visit.cpp:41:21)>, const std::__1::__variant_detail::__impl<Circle, Rect> &>", scope: !14, file: !14, line: 499, type: !9, scopeLine: 499, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!202 = distinct !DILocation(line: 586, column: 12, scope: !203, inlinedAt: !204)
!203 = distinct !DISubprogram(name: "__visit_alt<std::__1::__variant_detail::__visitation::__variant::__value_visitor<(lambda at s10_variant_visit.cpp:41:21)>, const std::__1::variant<Circle, Rect> &>", scope: !14, file: !14, line: 585, type: !9, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!204 = distinct !DILocation(line: 598, column: 12, scope: !194, inlinedAt: !195)
!205 = !DILocation(line: 501, column: 12, scope: !201, inlinedAt: !202)
!206 = !DILocation(line: 598, column: 5, scope: !194, inlinedAt: !195)
!207 = !DILocation(line: 41, column: 3, scope: !175)
!208 = distinct !DISubprogram(name: "__throw_bad_variant_access", scope: !14, file: !14, line: 292, type: !9, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = !DILocation(line: 294, column: 3, scope: !208)
!210 = !DILocation(line: 270, column: 73, scope: !211, inlinedAt: !212)
!211 = distinct !DISubprogram(name: "bad_variant_access", scope: !14, file: !14, line: 270, type: !9, scopeLine: 270, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!212 = distinct !DILocation(line: 294, column: 9, scope: !208)
!213 = !{!214, !214, i64 0}
!214 = !{!"vtable pointer", !27, i64 0}
!215 = distinct !DISubprogram(name: "__dispatch<std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> > &&, const std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!216 = !DILocation(line: 533, column: 14, scope: !215)
!217 = !DILocation(line: 13, column: 46, scope: !218, inlinedAt: !219)
!218 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!219 = distinct !DILocation(line: 344, column: 25, scope: !220, inlinedAt: !222)
!220 = distinct !DISubprogram(name: "__invoke<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)>, const int &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!221 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__type_traits/invoke.h", directory: "")
!222 = distinct !DILocation(line: 619, column: 14, scope: !223, inlinedAt: !224)
!223 = distinct !DISubprogram(name: "operator()<const std::__1::__variant_detail::__alt<0UL, int> &>", scope: !14, file: !14, line: 617, type: !9, scopeLine: 617, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!224 = distinct !DILocation(line: 344, column: 25, scope: !225, inlinedAt: !226)
!225 = distinct !DISubprogram(name: "__invoke<std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> >, const std::__1::__variant_detail::__alt<0UL, int> &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!226 = distinct !DILocation(line: 533, column: 14, scope: !215)
!227 = !DILocation(line: 533, column: 7, scope: !215)
!228 = distinct !DISubprogram(name: "__dispatch<std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> > &&, const std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!229 = !DILocation(line: 533, column: 14, scope: !228)
!230 = !{!231, !231, i64 0}
!231 = !{!"double", !26, i64 0}
!232 = !DILocation(line: 533, column: 7, scope: !228)
!233 = distinct !DISubprogram(name: "__dispatch<std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> > &&, const std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!234 = !DILocation(line: 533, column: 14, scope: !233)
!235 = !DILocation(line: 1773, column: 29, scope: !236, inlinedAt: !238)
!236 = distinct !DISubprogram(name: "__is_long", scope: !237, file: !237, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!237 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!238 = distinct !DILocation(line: 1177, column: 12, scope: !239, inlinedAt: !240)
!239 = distinct !DISubprogram(name: "size", scope: !237, file: !237, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!240 = distinct !DILocation(line: 15, column: 63, scope: !241, inlinedAt: !242)
!241 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!242 = distinct !DILocation(line: 344, column: 25, scope: !243, inlinedAt: !244)
!243 = distinct !DISubprogram(name: "__invoke<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!244 = distinct !DILocation(line: 619, column: 14, scope: !245, inlinedAt: !246)
!245 = distinct !DISubprogram(name: "operator()<const std::__1::__variant_detail::__alt<2UL, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 617, type: !9, scopeLine: 617, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!246 = distinct !DILocation(line: 344, column: 25, scope: !247, inlinedAt: !248)
!247 = distinct !DISubprogram(name: "__invoke<std::__1::__variant_detail::__visitation::__variant::__value_visitor<overloaded<(lambda at s10_variant_visit.cpp:13:7), (lambda at s10_variant_visit.cpp:14:7), (lambda at s10_variant_visit.cpp:15:7)> >, const std::__1::__variant_detail::__alt<2UL, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!248 = distinct !DILocation(line: 533, column: 14, scope: !233)
!249 = !DILocation(line: 1773, column: 12, scope: !236, inlinedAt: !238)
!250 = !DILocation(line: 1177, column: 12, scope: !239, inlinedAt: !240)
!251 = !DILocation(line: 15, column: 61, scope: !241, inlinedAt: !242)
!252 = !DILocation(line: 533, column: 7, scope: !233)
!253 = distinct !DISubprogram(name: "__dispatch<std::__1::__variant_detail::__visitation::__variant::__value_visitor<(lambda at s10_variant_visit.cpp:41:21)> &&, const std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)0, Circle, Rect> &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!254 = !DILocation(line: 533, column: 14, scope: !253)
!255 = !{!256, !231, i64 0}
!256 = !{!"_ZTS6Circle", !231, i64 0}
!257 = !DILocation(line: 42, column: 85, scope: !258, inlinedAt: !259)
!258 = distinct !DISubprogram(name: "operator()<Circle>", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!259 = distinct !DILocation(line: 344, column: 25, scope: !260, inlinedAt: !261)
!260 = distinct !DISubprogram(name: "__invoke<(lambda at s10_variant_visit.cpp:41:21), const Circle &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!261 = distinct !DILocation(line: 619, column: 14, scope: !262, inlinedAt: !263)
!262 = distinct !DISubprogram(name: "operator()<const std::__1::__variant_detail::__alt<0UL, Circle> &>", scope: !14, file: !14, line: 617, type: !9, scopeLine: 617, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!263 = distinct !DILocation(line: 344, column: 25, scope: !264, inlinedAt: !265)
!264 = distinct !DISubprogram(name: "__invoke<std::__1::__variant_detail::__visitation::__variant::__value_visitor<(lambda at s10_variant_visit.cpp:41:21)>, const std::__1::__variant_detail::__alt<0UL, Circle> &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!265 = distinct !DILocation(line: 533, column: 14, scope: !253)
!266 = !DILocation(line: 42, column: 91, scope: !258, inlinedAt: !259)
!267 = !DILocation(line: 533, column: 7, scope: !253)
!268 = distinct !DISubprogram(name: "__dispatch<std::__1::__variant_detail::__visitation::__variant::__value_visitor<(lambda at s10_variant_visit.cpp:41:21)> &&, const std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)0, Circle, Rect> &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!269 = !DILocation(line: 533, column: 14, scope: !268)
!270 = !{!271, !231, i64 0}
!271 = !{!"_ZTS4Rect", !231, i64 0, !231, i64 8}
!272 = !{!271, !231, i64 8}
!273 = !DILocation(line: 43, column: 21, scope: !274, inlinedAt: !275)
!274 = distinct !DISubprogram(name: "operator()<Rect>", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!275 = distinct !DILocation(line: 344, column: 25, scope: !276, inlinedAt: !277)
!276 = distinct !DISubprogram(name: "__invoke<(lambda at s10_variant_visit.cpp:41:21), const Rect &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!277 = distinct !DILocation(line: 619, column: 14, scope: !278, inlinedAt: !279)
!278 = distinct !DISubprogram(name: "operator()<const std::__1::__variant_detail::__alt<1UL, Rect> &>", scope: !14, file: !14, line: 617, type: !9, scopeLine: 617, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!279 = distinct !DILocation(line: 344, column: 25, scope: !280, inlinedAt: !281)
!280 = distinct !DISubprogram(name: "__invoke<std::__1::__variant_detail::__visitation::__variant::__value_visitor<(lambda at s10_variant_visit.cpp:41:21)>, const std::__1::__variant_detail::__alt<1UL, Rect> &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!281 = distinct !DILocation(line: 533, column: 14, scope: !268)
!282 = !DILocation(line: 533, column: 7, scope: !268)
!283 = distinct !DISubprogram(name: "__dispatch<(lambda at /usr/lib/llvm-18/bin/../include/c++/v1/variant:773:1) &&, std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!284 = !DILocation(line: 533, column: 7, scope: !283)
!285 = distinct !DISubprogram(name: "__dispatch<(lambda at /usr/lib/llvm-18/bin/../include/c++/v1/variant:773:1) &&, std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!286 = !DILocation(line: 533, column: 7, scope: !285)
!287 = distinct !DISubprogram(name: "__dispatch<(lambda at /usr/lib/llvm-18/bin/../include/c++/v1/variant:773:1) &&, std::__1::__variant_detail::__base<(std::__1::__variant_detail::_Trait)1, int, double, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !14, file: !14, line: 532, type: !9, scopeLine: 532, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!288 = !DILocation(line: 1773, column: 29, scope: !236, inlinedAt: !289)
!289 = distinct !DILocation(line: 1104, column: 9, scope: !290, inlinedAt: !291)
!290 = distinct !DISubprogram(name: "~basic_string", scope: !237, file: !237, line: 1102, type: !9, scopeLine: 1102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!291 = distinct !DILocation(line: 657, column: 29, scope: !292, inlinedAt: !293)
!292 = distinct !DISubprogram(name: "~__alt", scope: !14, file: !14, line: 657, type: !9, scopeLine: 657, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!293 = distinct !DILocation(line: 773, column: 1, scope: !294, inlinedAt: !295)
!294 = distinct !DISubprogram(name: "operator()<std::__1::__variant_detail::__alt<2UL, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > >", scope: !14, file: !14, line: 773, type: !9, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!295 = distinct !DILocation(line: 344, column: 25, scope: !296, inlinedAt: !297)
!296 = distinct !DISubprogram(name: "__invoke<(lambda at /usr/lib/llvm-18/bin/../include/c++/v1/variant:773:1), std::__1::__variant_detail::__alt<2UL, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !221, file: !221, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!297 = distinct !DILocation(line: 533, column: 14, scope: !287)
!298 = !DILocation(line: 1773, column: 12, scope: !236, inlinedAt: !289)
!299 = !DILocation(line: 1104, column: 9, scope: !290, inlinedAt: !291)
!300 = !DILocation(line: 1868, column: 29, scope: !301, inlinedAt: !302)
!301 = distinct !DISubprogram(name: "__get_long_pointer", scope: !237, file: !237, line: 1867, type: !9, scopeLine: 1867, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!302 = distinct !DILocation(line: 1105, column: 45, scope: !290, inlinedAt: !291)
!303 = !{!26, !26, i64 0}
!304 = !DILocation(line: 280, column: 3, scope: !305, inlinedAt: !307)
!305 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !306, file: !306, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!306 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!307 = distinct !DILocation(line: 302, column: 10, scope: !308, inlinedAt: !309)
!308 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !306, file: !306, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!309 = distinct !DILocation(line: 317, column: 12, scope: !310, inlinedAt: !311)
!310 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !306, file: !306, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!311 = distinct !DILocation(line: 139, column: 7, scope: !312, inlinedAt: !314)
!312 = distinct !DISubprogram(name: "deallocate", scope: !313, file: !313, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!313 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!314 = distinct !DILocation(line: 289, column: 9, scope: !315, inlinedAt: !317)
!315 = distinct !DISubprogram(name: "deallocate", scope: !316, file: !316, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!316 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!317 = distinct !DILocation(line: 1105, column: 7, scope: !290, inlinedAt: !291)
!318 = !DILocation(line: 1105, column: 7, scope: !290, inlinedAt: !291)
!319 = !DILocation(line: 533, column: 7, scope: !287)
