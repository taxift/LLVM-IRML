; ModuleID = 'v10_classes.cpp'
source_filename = "v10_classes.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::unique_ptr" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%struct.Rect = type { %struct.Shape, double, double }
%struct.Shape = type { ptr }
%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.9, i64, ptr }
%struct.anon.9 = type { i64 }
%"struct.std::__1::basic_string<char>::__short" = type { %struct.anon, [0 x i8], [23 x i8] }
%struct.anon = type { i8 }
%"class.std::__1::__tree" = type { ptr, %"class.std::__1::__compressed_pair.11", %"class.std::__1::__compressed_pair.17" }
%"class.std::__1::__compressed_pair.11" = type { %"struct.std::__1::__compressed_pair_elem.12" }
%"struct.std::__1::__compressed_pair_elem.12" = type { %"class.std::__1::__tree_end_node" }
%"class.std::__1::__tree_end_node" = type { ptr }
%"class.std::__1::__compressed_pair.17" = type { %"struct.std::__1::__compressed_pair_elem.18" }
%"struct.std::__1::__compressed_pair_elem.18" = type { i64 }
%"class.std::__1::__tree_node" = type { %"class.std::__1::__tree_node_base.base", [7 x i8], %"struct.std::__1::__value_type" }
%"class.std::__1::__tree_node_base.base" = type <{ %"class.std::__1::__tree_end_node", ptr, ptr, i8 }>
%"struct.std::__1::__value_type" = type { %"struct.std::__1::pair" }
%"struct.std::__1::pair" = type <{ %"class.std::__1::basic_string", i32, [4 x i8] }>
%"class.std::__1::basic_string" = type { %"class.std::__1::__compressed_pair.7" }
%"class.std::__1::__compressed_pair.7" = type { %"struct.std::__1::__compressed_pair_elem.8" }
%"struct.std::__1::__compressed_pair_elem.8" = type { %"struct.std::__1::basic_string<char>::__rep" }
%"struct.std::__1::basic_string<char>::__rep" = type { %union.anon }
%union.anon = type { %"struct.std::__1::basic_string<char>::__long" }
%"class.std::__1::__function::__value_func" = type { %"struct.std::__1::aligned_storage<24>::type", ptr, [8 x i8] }
%"struct.std::__1::aligned_storage<24>::type" = type { [32 x i8] }
%"class.std::__1::__tree_node_base" = type <{ %"class.std::__1::__tree_end_node", ptr, ptr, i8, [7 x i8] }>

$_ZNSt16invalid_argumentC2B8ne180100EPKc = comdat any

$_ZN5ShapeD2Ev = comdat any

$_ZN4RectD0Ev = comdat any

$_ZNK4Rect4areaEv = comdat any

$_ZNKSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEiEENS_19__map_value_compareIS7_S8_NS_4lessIS7_EELb1EEENS5_IS8_EEE4findIS7_EENS_21__tree_const_iteratorIS8_PNS_11__tree_nodeIS8_PvEElEERKT_ = comdat any

$_ZNSt3__125__throw_bad_function_callB8ne180100Ev = comdat any

$_ZNSt3__117bad_function_callD0Ev = comdat any

$_ZTV4Rect = comdat any

$_ZTS4Rect = comdat any

$_ZTS5Shape = comdat any

$_ZTI5Shape = comdat any

$_ZTI4Rect = comdat any

$_ZTSNSt3__117bad_function_callE = comdat any

$_ZTINSt3__117bad_function_callE = comdat any

$_ZTVNSt3__117bad_function_callE = comdat any

@.str = private unnamed_addr constant [4 x i8] c"neg\00", align 1
@_ZTISt16invalid_argument = external constant ptr
@_ZTVSt16invalid_argument = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTV4Rect = linkonce_odr dso_local unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTI4Rect, ptr @_ZN5ShapeD2Ev, ptr @_ZN4RectD0Ev, ptr @_ZNK4Rect4areaEv] }, comdat, align 8
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTS4Rect = linkonce_odr dso_local constant [6 x i8] c"4Rect\00", comdat, align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS5Shape = linkonce_odr dso_local constant [7 x i8] c"5Shape\00", comdat, align 1
@_ZTI5Shape = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS5Shape }, comdat, align 8
@_ZTI4Rect = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS4Rect, ptr @_ZTI5Shape }, comdat, align 8
@_ZTSNSt3__117bad_function_callE = linkonce_odr dso_local constant [28 x i8] c"NSt3__117bad_function_callE\00", comdat, align 1
@_ZTISt9exception = external constant ptr
@_ZTINSt3__117bad_function_callE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__117bad_function_callE, ptr @_ZTISt9exception }, comdat, align 8
@_ZTVNSt3__117bad_function_callE = linkonce_odr dso_local unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTINSt3__117bad_function_callE, ptr @_ZNSt9exceptionD2Ev, ptr @_ZNSt3__117bad_function_callD0Ev, ptr @_ZNKSt9exception4whatEv] }, comdat, align 8

; Function Attrs: mustprogress uwtable
define dso_local void @_Z4makedd(ptr dead_on_unwind noalias nocapture writable writeonly sret(%"class.std::__1::unique_ptr") align 8 %0, double noundef %1, double noundef %2) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %4 = fcmp olt double %1, 0.000000e+00, !dbg !11
  br i1 %4, label %5, label %10, !dbg !12

5:                                                ; preds = %3
  %6 = tail call ptr @__cxa_allocate_exception(i64 16) #12, !dbg !13
  invoke void @_ZNSt16invalid_argumentC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull @.str)
          to label %7 unwind label %8, !dbg !14

7:                                                ; preds = %5
  tail call void @__cxa_throw(ptr nonnull %6, ptr nonnull @_ZTISt16invalid_argument, ptr nonnull @_ZNSt16invalid_argumentD1Ev) #13, !dbg !13
  unreachable, !dbg !13

8:                                                ; preds = %5
  %9 = landingpad { ptr, i32 }
          cleanup, !dbg !15
  tail call void @__cxa_free_exception(ptr %6) #12, !dbg !13
  resume { ptr, i32 } %9, !dbg !13

10:                                               ; preds = %3
  %11 = tail call noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #14, !dbg !16, !noalias !20
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTV4Rect, i64 0, inrange i32 0, i64 2), ptr %11, align 8, !dbg !23, !tbaa !26, !noalias !20
  %12 = getelementptr inbounds %struct.Rect, ptr %11, i64 0, i32 1, !dbg !29
  store double %1, ptr %12, align 8, !dbg !29, !tbaa !30, !noalias !20
  %13 = getelementptr inbounds %struct.Rect, ptr %11, i64 0, i32 2, !dbg !35
  store double %2, ptr %13, align 8, !dbg !35, !tbaa !36, !noalias !20
  store ptr %11, ptr %0, align 8, !dbg !37, !tbaa !45
  ret void, !dbg !48
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt16invalid_argumentC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !49 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !51
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt16invalid_argument, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !52, !tbaa !26
  ret void, !dbg !53
}

declare i32 @__gxx_personality_v0(...)

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt16invalid_argumentD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #1

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z11count_wordsRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE(ptr noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !54 {
  %2 = load i8, ptr %0, align 8, !dbg !55
  %3 = and i8 %2, 1, !dbg !55
  %4 = icmp eq i8 %3, 0, !dbg !63
  %5 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2, !dbg !64
  %6 = load ptr, ptr %5, align 8, !dbg !64
  %7 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, !dbg !64
  %8 = select i1 %4, ptr %7, ptr %6, !dbg !64
  %9 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !65
  %10 = load i64, ptr %9, align 8, !dbg !65
  %11 = lshr i8 %2, 1, !dbg !65
  %12 = zext nneg i8 %11 to i64, !dbg !65
  %13 = select i1 %4, i64 %12, i64 %10, !dbg !65
  %14 = getelementptr inbounds i8, ptr %8, i64 %13, !dbg !70
  %15 = icmp eq i64 %13, 0, !dbg !71
  br i1 %15, label %43, label %16, !dbg !77

16:                                               ; preds = %1
  %17 = icmp ult i64 %13, 8, !dbg !78
  br i1 %17, label %39, label %18, !dbg !78

18:                                               ; preds = %16
  %19 = and i64 %13, -8, !dbg !78
  %20 = getelementptr i8, ptr %8, i64 %19, !dbg !78
  br label %21, !dbg !78

21:                                               ; preds = %21, %18
  %22 = phi i64 [ 0, %18 ], [ %33, %21 ]
  %23 = phi <8 x i32> [ zeroinitializer, %18 ], [ %32, %21 ]
  %24 = phi <8 x i1> [ <i1 poison, i1 poison, i1 poison, i1 poison, i1 poison, i1 poison, i1 poison, i1 false>, %18 ], [ %27, %21 ]
  %25 = getelementptr i8, ptr %8, i64 %22, !dbg !78
  %26 = load <8 x i8>, ptr %25, align 1, !dbg !77, !tbaa !79
  %27 = icmp ne <8 x i8> %26, <i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32>, !dbg !80
  %28 = shufflevector <8 x i1> %24, <8 x i1> %27, <8 x i32> <i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14>
  %29 = xor <8 x i1> %28, <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, !dbg !81
  %30 = and <8 x i1> %27, %29, !dbg !81
  %31 = zext <8 x i1> %30 to <8 x i32>, !dbg !81
  %32 = add <8 x i32> %23, %31, !dbg !81
  %33 = add nuw i64 %22, 8
  %34 = icmp eq i64 %33, %19
  br i1 %34, label %35, label %21, !llvm.loop !82

35:                                               ; preds = %21
  %36 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %32), !dbg !77
  %37 = icmp eq i64 %13, %19, !dbg !77
  %38 = extractelement <8 x i1> %27, i64 7, !dbg !77
  br i1 %37, label %43, label %39, !dbg !77

39:                                               ; preds = %16, %35
  %40 = phi i32 [ %36, %35 ], [ 0, %16 ]
  %41 = phi i1 [ %38, %35 ], [ false, %16 ]
  %42 = phi ptr [ %20, %35 ], [ %8, %16 ]
  br label %45, !dbg !78

43:                                               ; preds = %45, %35, %1
  %44 = phi i32 [ 0, %1 ], [ %36, %35 ], [ %54, %45 ], !dbg !86
  ret i32 %44, !dbg !87

45:                                               ; preds = %39, %45
  %46 = phi i32 [ %54, %45 ], [ %40, %39 ]
  %47 = phi i1 [ %50, %45 ], [ %41, %39 ]
  %48 = phi ptr [ %55, %45 ], [ %42, %39 ]
  %49 = load i8, ptr %48, align 1, !dbg !77, !tbaa !79
  %50 = icmp ne i8 %49, 32, !dbg !80
  %51 = xor i1 %47, true, !dbg !81
  %52 = and i1 %50, %51, !dbg !81
  %53 = zext i1 %52 to i32, !dbg !81
  %54 = add nuw nsw i32 %46, %53, !dbg !81
  %55 = getelementptr inbounds i8, ptr %48, i64 1, !dbg !88
  %56 = icmp eq ptr %55, %14, !dbg !71
  br i1 %56, label %43, label %45, !dbg !77, !llvm.loop !91
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z6lookupRKNSt3__13mapINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEiNS_4lessIS6_EENS4_INS_4pairIKS6_iEEEEEERSA_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #0 !dbg !92 {
  %3 = tail call ptr @_ZNKSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEiEENS_19__map_value_compareIS7_S8_NS_4lessIS7_EELb1EEENS5_IS8_EEE4findIS7_EENS_21__tree_const_iteratorIS8_PNS_11__tree_nodeIS8_PvEElEERKT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1), !dbg !93
  %4 = getelementptr inbounds %"class.std::__1::__tree", ptr %0, i64 0, i32 1, !dbg !97
  %5 = icmp eq ptr %3, %4, !dbg !105
  br i1 %5, label %9, label %6, !dbg !110

6:                                                ; preds = %2
  %7 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %3, i64 0, i32 2, i32 0, i32 1, !dbg !111
  %8 = load i32, ptr %7, align 8, !dbg !111, !tbaa !112
  br label %9, !dbg !110

9:                                                ; preds = %2, %6
  %10 = phi i32 [ %8, %6 ], [ -1, %2 ], !dbg !110
  ret i32 %10, !dbg !119
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z5applyRKNSt3__18functionIFiiEEEi(ptr nocapture noundef nonnull readonly align 16 dereferenceable(48) %0, i32 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !120 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3)
  store i32 %1, ptr %3, align 4, !tbaa !121
  %4 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %0, i64 0, i32 1, !dbg !122
  %5 = load ptr, ptr %4, align 16, !dbg !122, !tbaa !128
  %6 = icmp eq ptr %5, null, !dbg !131
  br i1 %6, label %7, label %9, !dbg !122

7:                                                ; preds = %2
  invoke void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #13
          to label %8 unwind label %15, !dbg !132

8:                                                ; preds = %7
  unreachable, !dbg !132

9:                                                ; preds = %2
  %10 = load ptr, ptr %5, align 8, !dbg !133, !tbaa !26
  %11 = getelementptr inbounds ptr, ptr %10, i64 6, !dbg !133
  %12 = load ptr, ptr %11, align 8, !dbg !133
  %13 = invoke noundef i32 %12(ptr noundef nonnull align 8 dereferenceable(8) %5, ptr noundef nonnull align 4 dereferenceable(4) %3)
          to label %14 unwind label %15, !dbg !133

14:                                               ; preds = %9
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3), !dbg !134
  br label %19, !dbg !134

15:                                               ; preds = %9, %7
  %16 = landingpad { ptr, i32 }
          catch ptr null, !dbg !135
  %17 = extractvalue { ptr, i32 } %16, 0, !dbg !135
  %18 = call ptr @__cxa_begin_catch(ptr %17) #12, !dbg !136
  call void @__cxa_end_catch(), !dbg !137
  br label %19

19:                                               ; preds = %14, %15
  %20 = phi i32 [ 0, %15 ], [ %13, %14 ], !dbg !138
  ret i32 %20, !dbg !135
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #4

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #5

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN5ShapeD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #7 comdat align 2 !dbg !139 {
  ret void, !dbg !140
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN4RectD0Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #8 comdat align 2 !dbg !141 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #15, !dbg !142
  ret void, !dbg !142
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef double @_ZNK4Rect4areaEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #7 comdat align 2 !dbg !143 {
  %2 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 1, !dbg !144
  %3 = load double, ptr %2, align 8, !dbg !144, !tbaa !30
  %4 = getelementptr inbounds %struct.Rect, ptr %0, i64 0, i32 2, !dbg !145
  %5 = load double, ptr %4, align 8, !dbg !145, !tbaa !36
  %6 = fmul double %3, %5, !dbg !146
  ret double %6, !dbg !147
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local ptr @_ZNKSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEiEENS_19__map_value_compareIS7_S8_NS_4lessIS7_EELb1EEENS5_IS8_EEE4findIS7_EENS_21__tree_const_iteratorIS8_PNS_11__tree_nodeIS8_PvEElEERKT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !148 {
  %3 = getelementptr inbounds %"class.std::__1::__tree", ptr %0, i64 0, i32 1, !dbg !149
  %4 = load ptr, ptr %3, align 8, !dbg !153, !tbaa !154
  %5 = icmp eq ptr %4, null, !dbg !156
  br i1 %5, label %68, label %6, !dbg !159

6:                                                ; preds = %2
  %7 = load i8, ptr %1, align 8
  %8 = and i8 %7, 1
  %9 = icmp eq i8 %8, 0
  %10 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2
  %11 = load ptr, ptr %10, align 8
  %12 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2
  %13 = select i1 %9, ptr %12, ptr %11
  %14 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1
  %15 = load i64, ptr %14, align 8
  %16 = lshr i8 %7, 1
  %17 = zext nneg i8 %16 to i64
  %18 = select i1 %9, i64 %17, i64 %15
  br label %19, !dbg !159

19:                                               ; preds = %19, %6
  %20 = phi ptr [ %3, %6 ], [ %43, %19 ]
  %21 = phi ptr [ %4, %6 ], [ %44, %19 ]
  %22 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %21, i64 0, i32 2, !dbg !160
  %23 = load i8, ptr %22, align 8, !dbg !161
  %24 = and i8 %23, 1, !dbg !161
  %25 = icmp eq i8 %24, 0, !dbg !175
  %26 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %21, i64 0, i32 2, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 1, !dbg !176
  %27 = load i64, ptr %26, align 8, !dbg !176
  %28 = lshr i8 %23, 1, !dbg !176
  %29 = zext nneg i8 %28 to i64, !dbg !176
  %30 = select i1 %25, i64 %29, i64 %27, !dbg !176
  %31 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %21, i64 0, i32 2, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !177
  %32 = load ptr, ptr %31, align 8, !dbg !177
  %33 = getelementptr inbounds i8, ptr %21, i64 33, !dbg !177
  %34 = select i1 %25, ptr %33, ptr %32, !dbg !177
  %35 = tail call i64 @llvm.umin.i64(i64 %18, i64 %30), !dbg !181
  %36 = tail call noundef i32 @memcmp(ptr noundef %34, ptr noundef %13, i64 noundef %35) #12, !dbg !182
  %37 = icmp eq i32 %36, 0, !dbg !186
  %38 = icmp ult i64 %30, %18, !dbg !187
  %39 = icmp slt i32 %36, 0, !dbg !188
  %40 = select i1 %37, i1 %38, i1 %39, !dbg !188
  %41 = getelementptr inbounds %"class.std::__1::__tree_node_base", ptr %21, i64 0, i32 1, !dbg !189
  %42 = select i1 %40, ptr %41, ptr %21, !dbg !189
  %43 = select i1 %40, ptr %20, ptr %21, !dbg !189
  %44 = load ptr, ptr %42, align 8, !dbg !190, !tbaa !191
  %45 = icmp eq ptr %44, null, !dbg !156
  br i1 %45, label %46, label %19, !dbg !159, !llvm.loop !192

46:                                               ; preds = %19
  %47 = icmp eq ptr %43, %3, !dbg !195
  br i1 %47, label %68, label %48, !dbg !199

48:                                               ; preds = %46
  %49 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %43, i64 0, i32 2, !dbg !200
  %50 = load i8, ptr %49, align 8, !dbg !203
  %51 = and i8 %50, 1, !dbg !203
  %52 = icmp eq i8 %51, 0, !dbg !214
  %53 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %43, i64 0, i32 2, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !215
  %54 = load ptr, ptr %53, align 8, !dbg !215
  %55 = getelementptr inbounds i8, ptr %43, i64 33, !dbg !215
  %56 = select i1 %52, ptr %55, ptr %54, !dbg !215
  %57 = getelementptr inbounds %"class.std::__1::__tree_node", ptr %43, i64 0, i32 2, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 1, !dbg !216
  %58 = load i64, ptr %57, align 8, !dbg !216
  %59 = lshr i8 %50, 1, !dbg !216
  %60 = zext nneg i8 %59 to i64, !dbg !216
  %61 = select i1 %52, i64 %60, i64 %58, !dbg !216
  %62 = tail call i64 @llvm.umin.i64(i64 %61, i64 %18), !dbg !218
  %63 = tail call noundef i32 @memcmp(ptr noundef %13, ptr noundef %56, i64 noundef %62) #12, !dbg !220
  %64 = icmp eq i32 %63, 0, !dbg !222
  %65 = icmp ult i64 %18, %61, !dbg !223
  %66 = icmp slt i32 %63, 0, !dbg !224
  %67 = select i1 %64, i1 %65, i1 %66, !dbg !224
  br i1 %67, label %68, label %69, !dbg !225

68:                                               ; preds = %2, %46, %48
  br label %69, !dbg !226

69:                                               ; preds = %48, %68
  %70 = phi ptr [ %3, %68 ], [ %43, %48 ], !dbg !227
  ret ptr %70, !dbg !228
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @memcmp(ptr nocapture noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #9

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() local_unnamed_addr #10 comdat !dbg !229 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #12, !dbg !230
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVNSt3__117bad_function_callE, i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !231, !tbaa !26
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTINSt3__117bad_function_callE, ptr nonnull @_ZNSt9exceptionD2Ev) #13, !dbg !230
  unreachable, !dbg !230
}

; Function Attrs: nounwind
declare void @_ZNSt9exceptionD2Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #1

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__117bad_function_callD0Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #7 comdat align 2 !dbg !234 {
  tail call void @_ZNSt9exceptionD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) #12, !dbg !235
  tail call void @_ZdlPv(ptr noundef nonnull %0) #15, !dbg !235
  ret void, !dbg !236
}

; Function Attrs: nounwind
declare noundef ptr @_ZNKSt9exception4whatEv(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #11

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nounwind }
attributes #13 = { noreturn }
attributes #14 = { builtin allocsize(0) }
attributes #15 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v10_classes.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "make", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 57, scope: !8)
!12 = !DILocation(line: 8, column: 55, scope: !8)
!13 = !DILocation(line: 8, column: 62, scope: !8)
!14 = !DILocation(line: 8, column: 68, scope: !8)
!15 = !DILocation(line: 8, column: 135, scope: !8)
!16 = !DILocation(line: 597, column: 26, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "make_unique<Rect, double &, double &>", scope: !18, file: !18, line: 596, type: !9, scopeLine: 596, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/unique_ptr.h", directory: "")
!19 = distinct !DILocation(line: 8, column: 105, scope: !8)
!20 = !{!21}
!21 = distinct !{!21, !22, !"_ZNSt3__111make_uniqueB8ne180100I4RectJRdS2_EEENS_11__unique_ifIT_E15__unique_singleEDpOT0_: argument 0"}
!22 = distinct !{!22, !"_ZNSt3__111make_uniqueB8ne180100I4RectJRdS2_EEENS_11__unique_ifIT_E15__unique_singleEDpOT0_"}
!23 = !DILocation(line: 7, column: 74, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "Rect", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = distinct !DILocation(line: 597, column: 30, scope: !17, inlinedAt: !19)
!26 = !{!27, !27, i64 0}
!27 = !{!"vtable pointer", !28, i64 0}
!28 = !{!"Simple C++ TBAA"}
!29 = !DILocation(line: 7, column: 63, scope: !24, inlinedAt: !25)
!30 = !{!31, !33, i64 8}
!31 = !{!"_ZTS4Rect", !32, i64 0, !33, i64 8, !33, i64 16}
!32 = !{!"_ZTS5Shape"}
!33 = !{!"double", !34, i64 0}
!34 = !{!"omnipotent char", !28, i64 0}
!35 = !DILocation(line: 7, column: 69, scope: !24, inlinedAt: !25)
!36 = !{!31, !33, i64 16}
!37 = !DILocation(line: 54, column: 9, scope: !38, inlinedAt: !40)
!38 = distinct !DISubprogram(name: "__compressed_pair_elem<Rect *, void>", scope: !39, file: !39, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!40 = distinct !DILocation(line: 119, column: 9, scope: !41, inlinedAt: !42)
!41 = distinct !DISubprogram(name: "__compressed_pair<Rect *, std::__1::default_delete<Rect> >", scope: !39, file: !39, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!42 = distinct !DILocation(line: 198, column: 9, scope: !43, inlinedAt: !44)
!43 = distinct !DISubprogram(name: "unique_ptr<Rect, std::__1::default_delete<Rect>, void, void>", scope: !18, file: !18, line: 197, type: !9, scopeLine: 198, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = distinct !DILocation(line: 8, column: 105, scope: !8)
!45 = !{!46, !47, i64 0}
!46 = !{!"_ZTSNSt3__122__compressed_pair_elemIP5ShapeLi0ELb0EEE", !47, i64 0}
!47 = !{!"any pointer", !34, i64 0}
!48 = !DILocation(line: 8, column: 98, scope: !8)
!49 = distinct !DISubprogram(name: "invalid_argument", scope: !50, file: !50, line: 140, type: !9, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!51 = !DILocation(line: 140, column: 70, scope: !49)
!52 = !DILocation(line: 140, column: 87, scope: !49)
!53 = !DILocation(line: 140, column: 88, scope: !49)
!54 = distinct !DISubprogram(name: "count_words", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = !DILocation(line: 1773, column: 29, scope: !56, inlinedAt: !58)
!56 = distinct !DISubprogram(name: "__is_long", scope: !57, file: !57, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!57 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!58 = distinct !DILocation(line: 1883, column: 12, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "__get_pointer", scope: !57, file: !57, line: 1882, type: !9, scopeLine: 1882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 1147, column: 34, scope: !61, inlinedAt: !62)
!61 = distinct !DISubprogram(name: "begin", scope: !57, file: !57, line: 1146, type: !9, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = distinct !DILocation(line: 9, column: 82, scope: !54)
!63 = !DILocation(line: 1773, column: 12, scope: !56, inlinedAt: !58)
!64 = !DILocation(line: 1883, column: 12, scope: !59, inlinedAt: !60)
!65 = !DILocation(line: 1177, column: 12, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "size", scope: !57, file: !57, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = distinct !DILocation(line: 1153, column: 52, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "end", scope: !57, file: !57, line: 1152, type: !9, scopeLine: 1152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = distinct !DILocation(line: 9, column: 82, scope: !54)
!70 = !DILocation(line: 1153, column: 50, scope: !68, inlinedAt: !69)
!71 = !DILocation(line: 109, column: 21, scope: !72, inlinedAt: !74)
!72 = distinct !DISubprogram(name: "operator==<const char *>", scope: !73, file: !73, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!74 = distinct !DILocation(line: 133, column: 16, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "operator!=<const char *>", scope: !73, file: !73, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = distinct !DILocation(line: 9, column: 82, scope: !54)
!77 = !DILocation(line: 9, column: 82, scope: !54)
!78 = !DILocation(line: 9, column: 69, scope: !54)
!79 = !{!34, !34, i64 0}
!80 = !DILocation(line: 9, column: 102, scope: !54)
!81 = !DILocation(line: 9, column: 118, scope: !54)
!82 = distinct !{!82, !78, !83, !84, !85}
!83 = !DILocation(line: 9, column: 141, scope: !54)
!84 = !{!"llvm.loop.isvectorized", i32 1}
!85 = !{!"llvm.loop.unroll.runtime.disable"}
!86 = !DILocation(line: 9, column: 45, scope: !54)
!87 = !DILocation(line: 9, column: 143, scope: !54)
!88 = !DILocation(line: 53, column: 5, scope: !89, inlinedAt: !90)
!89 = distinct !DISubprogram(name: "operator++", scope: !73, file: !73, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = distinct !DILocation(line: 9, column: 82, scope: !54)
!91 = distinct !{!91, !78, !83, !85, !84}
!92 = distinct !DISubprogram(name: "lookup", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DILocation(line: 1368, column: 89, scope: !94, inlinedAt: !96)
!94 = distinct !DISubprogram(name: "find", scope: !95, file: !95, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/map", directory: "")
!96 = distinct !DILocation(line: 10, column: 85, scope: !92)
!97 = !DILocation(line: 950, column: 78, scope: !98, inlinedAt: !100)
!98 = distinct !DISubprogram(name: "__end_node", scope: !99, file: !99, line: 948, type: !9, scopeLine: 948, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__tree", directory: "")
!100 = distinct !DILocation(line: 1003, column: 86, scope: !101, inlinedAt: !102)
!101 = distinct !DISubprogram(name: "end", scope: !99, file: !99, line: 1003, type: !9, scopeLine: 1003, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = distinct !DILocation(line: 1140, column: 79, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "end", scope: !95, file: !95, line: 1140, type: !9, scopeLine: 1140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 10, column: 109, scope: !92)
!105 = !DILocation(line: 857, column: 23, scope: !106, inlinedAt: !107)
!106 = distinct !DISubprogram(name: "operator==", scope: !99, file: !99, line: 856, type: !9, scopeLine: 856, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = distinct !DILocation(line: 952, column: 21, scope: !108, inlinedAt: !109)
!108 = distinct !DISubprogram(name: "operator==", scope: !95, file: !95, line: 951, type: !9, scopeLine: 951, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!109 = distinct !DILocation(line: 10, column: 104, scope: !92)
!110 = !DILocation(line: 10, column: 101, scope: !92)
!111 = !DILocation(line: 10, column: 126, scope: !92)
!112 = !{!113, !118, i64 24}
!113 = !{!"_ZTSNSt3__14pairIKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEiEE", !114, i64 0, !118, i64 24}
!114 = !{!"_ZTSNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE", !115, i64 0}
!115 = !{!"_ZTSNSt3__117__compressed_pairINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5__repES5_EE", !116, i64 0}
!116 = !{!"_ZTSNSt3__122__compressed_pair_elemINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5__repELi0ELb0EEE", !117, i64 0}
!117 = !{!"_ZTSNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5__repE", !34, i64 0}
!118 = !{!"int", !34, i64 0}
!119 = !DILocation(line: 10, column: 94, scope: !92)
!120 = distinct !DISubprogram(name: "apply", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!121 = !{!118, !118, i64 0}
!122 = !DILocation(line: 426, column: 9, scope: !123, inlinedAt: !125)
!123 = distinct !DISubprogram(name: "operator()", scope: !124, file: !124, line: 425, type: !9, scopeLine: 425, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!124 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/function.h", directory: "")
!125 = distinct !DILocation(line: 981, column: 10, scope: !126, inlinedAt: !127)
!126 = distinct !DISubprogram(name: "operator()", scope: !124, file: !124, line: 980, type: !9, scopeLine: 980, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = distinct !DILocation(line: 11, column: 67, scope: !120)
!128 = !{!129, !47, i64 32}
!129 = !{!"_ZTSNSt3__110__function12__value_funcIFiiEEE", !130, i64 0, !47, i64 32}
!130 = !{!"_ZTSNSt3__115aligned_storageILm24ELm16EE4typeE", !34, i64 0}
!131 = !DILocation(line: 426, column: 14, scope: !123, inlinedAt: !125)
!132 = !DILocation(line: 427, column: 7, scope: !123, inlinedAt: !125)
!133 = !DILocation(line: 428, column: 12, scope: !123, inlinedAt: !125)
!134 = !DILocation(line: 981, column: 3, scope: !126, inlinedAt: !127)
!135 = !DILocation(line: 11, column: 101, scope: !120)
!136 = !DILocation(line: 11, column: 73, scope: !120)
!137 = !DILocation(line: 11, column: 99, scope: !120)
!138 = !DILocation(line: 11, scope: !120)
!139 = distinct !DISubprogram(name: "~Shape", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!140 = !DILocation(line: 6, column: 41, scope: !139)
!141 = distinct !DISubprogram(name: "~Rect", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!142 = !DILocation(line: 7, column: 8, scope: !141)
!143 = distinct !DISubprogram(name: "area", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!144 = !DILocation(line: 7, column: 115, scope: !143)
!145 = !DILocation(line: 7, column: 119, scope: !143)
!146 = !DILocation(line: 7, column: 117, scope: !143)
!147 = !DILocation(line: 7, column: 108, scope: !143)
!148 = distinct !DISubprogram(name: "find<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !99, file: !99, line: 2097, type: !9, scopeLine: 2097, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = !DILocation(line: 950, column: 78, scope: !98, inlinedAt: !150)
!150 = distinct !DILocation(line: 972, column: 40, scope: !151, inlinedAt: !152)
!151 = distinct !DISubprogram(name: "__root", scope: !99, file: !99, line: 971, type: !9, scopeLine: 971, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!152 = distinct !DILocation(line: 2098, column: 43, scope: !148)
!153 = !DILocation(line: 972, column: 54, scope: !151, inlinedAt: !152)
!154 = !{!155, !47, i64 0}
!155 = !{!"_ZTSNSt3__115__tree_end_nodeIPNS_16__tree_node_baseIPvEEEE", !47, i64 0}
!156 = !DILocation(line: 2158, column: 17, scope: !157, inlinedAt: !158)
!157 = distinct !DISubprogram(name: "__lower_bound<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !99, file: !99, line: 2156, type: !9, scopeLine: 2157, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!158 = distinct !DILocation(line: 2098, column: 24, scope: !148)
!159 = !DILocation(line: 2158, column: 3, scope: !157, inlinedAt: !158)
!160 = !DILocation(line: 2159, column: 31, scope: !157, inlinedAt: !158)
!161 = !DILocation(line: 1773, column: 29, scope: !56, inlinedAt: !162)
!162 = distinct !DILocation(line: 1177, column: 12, scope: !66, inlinedAt: !163)
!163 = distinct !DILocation(line: 3579, column: 22, scope: !164, inlinedAt: !165)
!164 = distinct !DISubprogram(name: "compare<std::__1::basic_string_view<char, std::__1::char_traits<char> >, 0>", scope: !57, file: !57, line: 3577, type: !9, scopeLine: 3577, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!165 = distinct !DILocation(line: 3594, column: 10, scope: !166, inlinedAt: !167)
!166 = distinct !DISubprogram(name: "compare", scope: !57, file: !57, line: 3593, type: !9, scopeLine: 3593, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!167 = distinct !DILocation(line: 3785, column: 16, scope: !168, inlinedAt: !169)
!168 = distinct !DISubprogram(name: "operator<<char, std::__1::char_traits<char>, std::__1::allocator<char> >", scope: !57, file: !57, line: 3783, type: !9, scopeLine: 3784, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!169 = distinct !DILocation(line: 358, column: 16, scope: !170, inlinedAt: !172)
!170 = distinct !DISubprogram(name: "operator()", scope: !171, file: !171, line: 357, type: !9, scopeLine: 357, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!171 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/operations.h", directory: "")
!172 = distinct !DILocation(line: 640, column: 12, scope: !173, inlinedAt: !174)
!173 = distinct !DISubprogram(name: "operator()", scope: !95, file: !95, line: 639, type: !9, scopeLine: 639, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!174 = distinct !DILocation(line: 2159, column: 10, scope: !157, inlinedAt: !158)
!175 = !DILocation(line: 1773, column: 12, scope: !56, inlinedAt: !162)
!176 = !DILocation(line: 1177, column: 12, scope: !66, inlinedAt: !163)
!177 = !DILocation(line: 1883, column: 12, scope: !59, inlinedAt: !178)
!178 = distinct !DILocation(line: 1597, column: 30, scope: !179, inlinedAt: !180)
!179 = distinct !DISubprogram(name: "data", scope: !57, file: !57, line: 1596, type: !9, scopeLine: 1596, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!180 = distinct !DILocation(line: 3581, column: 43, scope: !164, inlinedAt: !165)
!181 = !DILocation(line: 3581, column: 64, scope: !164, inlinedAt: !165)
!182 = !DILocation(line: 222, column: 14, scope: !183, inlinedAt: !185)
!183 = distinct !DISubprogram(name: "compare", scope: !184, file: !184, line: 204, type: !9, scopeLine: 204, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!184 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/char_traits.h", directory: "")
!185 = distinct !DILocation(line: 3581, column: 22, scope: !164, inlinedAt: !165)
!186 = !DILocation(line: 3582, column: 16, scope: !164, inlinedAt: !165)
!187 = !DILocation(line: 3582, column: 7, scope: !164, inlinedAt: !165)
!188 = !DILocation(line: 3785, column: 31, scope: !168, inlinedAt: !169)
!189 = !DILocation(line: 2159, column: 9, scope: !157, inlinedAt: !158)
!190 = !DILocation(line: 0, scope: !157, inlinedAt: !158)
!191 = !{!47, !47, i64 0}
!192 = distinct !{!192, !159, !193, !194}
!193 = !DILocation(line: 2164, column: 3, scope: !157, inlinedAt: !158)
!194 = !{!"llvm.loop.mustprogress"}
!195 = !DILocation(line: 857, column: 23, scope: !106, inlinedAt: !196)
!196 = distinct !DILocation(line: 860, column: 18, scope: !197, inlinedAt: !198)
!197 = distinct !DISubprogram(name: "operator!=", scope: !99, file: !99, line: 859, type: !9, scopeLine: 859, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!198 = distinct !DILocation(line: 2099, column: 11, scope: !148)
!199 = !DILocation(line: 2099, column: 20, scope: !148)
!200 = !DILocation(line: 829, column: 74, scope: !201, inlinedAt: !202)
!201 = distinct !DISubprogram(name: "operator*", scope: !99, file: !99, line: 829, type: !9, scopeLine: 829, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!202 = distinct !DILocation(line: 2099, column: 42, scope: !148)
!203 = !DILocation(line: 1773, column: 29, scope: !56, inlinedAt: !204)
!204 = distinct !DILocation(line: 1883, column: 12, scope: !59, inlinedAt: !205)
!205 = distinct !DILocation(line: 1597, column: 30, scope: !179, inlinedAt: !206)
!206 = distinct !DILocation(line: 1109, column: 24, scope: !207, inlinedAt: !208)
!207 = distinct !DISubprogram(name: "operator basic_string_view", scope: !57, file: !57, line: 1108, type: !9, scopeLine: 1108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!208 = distinct !DILocation(line: 3594, column: 30, scope: !166, inlinedAt: !209)
!209 = distinct !DILocation(line: 3785, column: 16, scope: !168, inlinedAt: !210)
!210 = distinct !DILocation(line: 358, column: 16, scope: !170, inlinedAt: !211)
!211 = distinct !DILocation(line: 643, column: 12, scope: !212, inlinedAt: !213)
!212 = distinct !DISubprogram(name: "operator()", scope: !95, file: !95, line: 642, type: !9, scopeLine: 642, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!213 = distinct !DILocation(line: 2099, column: 24, scope: !148)
!214 = !DILocation(line: 1773, column: 12, scope: !56, inlinedAt: !204)
!215 = !DILocation(line: 1883, column: 12, scope: !59, inlinedAt: !205)
!216 = !DILocation(line: 1177, column: 12, scope: !66, inlinedAt: !217)
!217 = distinct !DILocation(line: 1109, column: 32, scope: !207, inlinedAt: !208)
!218 = !DILocation(line: 3581, column: 64, scope: !164, inlinedAt: !219)
!219 = distinct !DILocation(line: 3594, column: 10, scope: !166, inlinedAt: !209)
!220 = !DILocation(line: 222, column: 14, scope: !183, inlinedAt: !221)
!221 = distinct !DILocation(line: 3581, column: 22, scope: !164, inlinedAt: !219)
!222 = !DILocation(line: 3582, column: 16, scope: !164, inlinedAt: !219)
!223 = !DILocation(line: 3582, column: 7, scope: !164, inlinedAt: !219)
!224 = !DILocation(line: 3785, column: 31, scope: !168, inlinedAt: !210)
!225 = !DILocation(line: 2099, column: 7, scope: !148)
!226 = !DILocation(line: 2101, column: 3, scope: !148)
!227 = !DILocation(line: 0, scope: !148)
!228 = !DILocation(line: 2102, column: 1, scope: !148)
!229 = distinct !DISubprogram(name: "__throw_bad_function_call", scope: !124, file: !124, line: 79, type: !9, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!230 = !DILocation(line: 81, column: 3, scope: !229)
!231 = !DILocation(line: 61, column: 98, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "bad_function_call", scope: !124, file: !124, line: 61, type: !9, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!233 = distinct !DILocation(line: 81, column: 9, scope: !229)
!234 = distinct !DISubprogram(name: "~bad_function_call", scope: !124, file: !124, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!235 = !DILocation(line: 70, column: 73, scope: !234)
!236 = !DILocation(line: 70, column: 74, scope: !234)
