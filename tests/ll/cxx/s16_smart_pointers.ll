; ModuleID = 's16_smart_pointers.cpp'
source_filename = "s16_smart_pointers.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::shared_ptr" = type { ptr, ptr }
%"class.std::__1::__shared_count" = type { ptr, i64 }
%"struct.std::__1::__shared_ptr_emplace" = type { %"class.std::__1::__shared_weak_count", %"struct.std::__1::__shared_ptr_emplace<Node, std::__1::allocator<Node>>::_Storage" }
%"class.std::__1::__shared_weak_count" = type { %"class.std::__1::__shared_count", i64 }
%"struct.std::__1::__shared_ptr_emplace<Node, std::__1::allocator<Node>>::_Storage" = type { [40 x i8] }
%struct.Node = type { i32, %"class.std::__1::shared_ptr", %"class.std::__1::weak_ptr" }
%"class.std::__1::weak_ptr" = type { ptr, ptr }
%"struct.std::__1::__shared_ptr_emplace.26" = type <{ %"class.std::__1::__shared_weak_count", %"struct.std::__1::__shared_ptr_emplace<int, std::__1::allocator<int>>::_Storage", [4 x i8] }>
%"struct.std::__1::__shared_ptr_emplace<int, std::__1::allocator<int>>::_Storage" = type { [4 x i8] }
%"class.std::__1::shared_ptr.0" = type { ptr, ptr }
%"struct.std::__1::__exception_guard_exceptions" = type <{ %"class.std::__1::vector<std::__1::shared_ptr<int>>::__destroy_vector", i8, [7 x i8] }>
%"class.std::__1::vector<std::__1::shared_ptr<int>>::__destroy_vector" = type { ptr }
%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair.7" }
%"class.std::__1::__compressed_pair.7" = type { %"struct.std::__1::__compressed_pair_elem.8" }
%"struct.std::__1::__compressed_pair_elem.8" = type { ptr }
%"class.std::__1::__shared_ptr_pointer" = type { %"class.std::__1::__shared_weak_count", %"class.std::__1::__compressed_pair.30" }
%"class.std::__1::__compressed_pair.30" = type { %"struct.std::__1::__compressed_pair_elem.31" }
%"struct.std::__1::__compressed_pair_elem.31" = type { %"class.std::__1::__compressed_pair.32" }
%"class.std::__1::__compressed_pair.32" = type { %"struct.std::__1::__compressed_pair_elem.5", %"struct.std::__1::__compressed_pair_elem.33" }
%"struct.std::__1::__compressed_pair_elem.5" = type { ptr }
%"struct.std::__1::__compressed_pair_elem.33" = type { %class.anon }
%class.anon = type { ptr }
%"class.std::type_info" = type { ptr, ptr }

$_ZNSt3__110shared_ptrI4NodeED2B8ne180100Ev = comdat any

$_ZNSt3__110shared_ptrIiED2B8ne180100Ev = comdat any

$_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEED2Ev = comdat any

$_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEED0Ev = comdat any

$_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEE16__on_zero_sharedEv = comdat any

$_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEE21__on_zero_shared_weakEv = comdat any

$__clang_call_terminate = comdat any

$_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEED2Ev = comdat any

$_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEED0Ev = comdat any

$_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEE16__on_zero_sharedEv = comdat any

$_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEE21__on_zero_shared_weakEv = comdat any

$_ZNSt3__128__exception_guard_exceptionsINS_6vectorINS_10shared_ptrIiEENS_9allocatorIS3_EEE16__destroy_vectorEED2B8ne180100Ev = comdat any

$_ZTVNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE = comdat any

$_ZTSNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE = comdat any

$_ZTINSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE = comdat any

$_ZTVNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE = comdat any

$_ZTSNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE = comdat any

$_ZTINSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE = comdat any

@.str = private unnamed_addr constant [2 x i8] c"r\00", align 1
@_ZTVNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE = linkonce_odr dso_local unnamed_addr constant { [7 x ptr] } { [7 x ptr] [ptr null, ptr @_ZTINSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE, ptr @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEED2Ev, ptr @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEED0Ev, ptr @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEE16__on_zero_sharedEv, ptr @_ZNKSt3__119__shared_weak_count13__get_deleterERKSt9type_info, ptr @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEE21__on_zero_shared_weakEv] }, comdat, align 8
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTSNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE = linkonce_odr dso_local constant [57 x i8] c"NSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE\00", comdat, align 1
@_ZTINSt3__119__shared_weak_countE = external constant ptr
@_ZTINSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE, ptr @_ZTINSt3__119__shared_weak_countE }, comdat, align 8
@_ZTVNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE = linkonce_odr dso_local unnamed_addr constant { [7 x ptr] } { [7 x ptr] [ptr null, ptr @_ZTINSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE, ptr @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEED2Ev, ptr @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEED0Ev, ptr @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEE16__on_zero_sharedEv, ptr @_ZNKSt3__119__shared_weak_count13__get_deleterERKSt9type_info, ptr @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEE21__on_zero_shared_weakEv] }, comdat, align 8
@_ZTSNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE = linkonce_odr dso_local constant [51 x i8] c"NSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE\00", comdat, align 1
@_ZTINSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE, ptr @_ZTINSt3__119__shared_weak_countE }, comdat, align 8
@"_ZTVNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEEE" = internal unnamed_addr constant { [7 x ptr] } { [7 x ptr] [ptr null, ptr @"_ZTINSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEEE", ptr @_ZNSt3__119__shared_weak_countD2Ev, ptr @"_ZNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEED0Ev", ptr @"_ZNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEE16__on_zero_sharedEv", ptr @"_ZNKSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEE13__get_deleterERKSt9type_info", ptr @"_ZNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEE21__on_zero_shared_weakEv"] }, align 8
@"_ZTSNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEEE" = internal constant [90 x i8] c"NSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEEE\00", align 1
@"_ZTINSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEEE" = internal constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @"_ZTSNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEEE", ptr @_ZTINSt3__119__shared_weak_countE }, align 8
@"_ZTSZ27smart_shared_lambda_deleterPiE3$_0" = internal constant [38 x i8] c"Z27smart_shared_lambda_deleterPiE3$_0\00", align 1

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z16smart_linked_sumi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = alloca %"class.std::__1::shared_ptr", align 8
  %3 = alloca %"class.std::__1::shared_ptr", align 8
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2) #14, !dbg !11
  tail call void @llvm.experimental.noalias.scope.decl(metadata !12), !dbg !15
  tail call void @llvm.experimental.noalias.scope.decl(metadata !16), !dbg !19
  %4 = tail call noalias noundef nonnull dereferenceable(64) ptr @_Znwm(i64 noundef 64) #15, !dbg !23, !noalias !40
  %5 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %4, i64 0, i32 1, !dbg !41
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, i8 0, i64 16, i1 false), !dbg !48, !noalias !40
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTVNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE, i64 0, inrange i32 0, i64 2), ptr %4, align 8, !dbg !49, !tbaa !50, !noalias !40
  %6 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %4, i64 0, i32 1, !dbg !53
  store i32 0, ptr %6, align 8, !dbg !56, !tbaa !63, !noalias !40
  %7 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %4, i64 0, i32 1, i32 0, i64 8, !dbg !70
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %7, i8 0, i64 32, i1 false), !dbg !71, !noalias !40
  store ptr %6, ptr %2, align 8, !dbg !74, !tbaa !77, !alias.scope !78
  %8 = getelementptr inbounds %"class.std::__1::shared_ptr", ptr %2, i64 0, i32 1, !dbg !81
  store ptr %4, ptr %8, align 8, !dbg !82, !tbaa !83, !alias.scope !78
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3) #14, !dbg !11
  store ptr %6, ptr %3, align 8, !dbg !84, !tbaa !77
  %9 = getelementptr inbounds %"class.std::__1::shared_ptr", ptr %3, i64 0, i32 1, !dbg !87
  store ptr %4, ptr %9, align 8, !dbg !87, !tbaa !83
  %10 = atomicrmw add ptr %5, i64 1 monotonic, align 8, !dbg !88
  %11 = icmp sgt i32 %0, 1, !dbg !95
  br i1 %11, label %25, label %16, !dbg !96

12:                                               ; preds = %79
  %13 = load ptr, ptr %3, align 8, !dbg !97, !tbaa !77
  %14 = load ptr, ptr %9, align 8, !dbg !99, !tbaa !83
  %15 = icmp eq ptr %14, null, !dbg !100
  br i1 %15, label %21, label %16, !dbg !100

16:                                               ; preds = %1, %12
  %17 = phi ptr [ %13, %12 ], [ %6, %1 ]
  %18 = phi ptr [ %14, %12 ], [ %4, %1 ]
  %19 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %18, i64 0, i32 1, !dbg !101
  %20 = atomicrmw add ptr %19, i64 1 monotonic, align 8, !dbg !104
  br label %21, !dbg !106

21:                                               ; preds = %12, %16
  %22 = phi ptr [ %13, %12 ], [ %17, %16 ]
  %23 = phi ptr [ null, %12 ], [ %18, %16 ]
  %24 = icmp eq ptr %22, null, !dbg !107
  br i1 %24, label %84, label %119, !dbg !110

25:                                               ; preds = %1, %79
  %26 = phi i32 [ %80, %79 ], [ 1, %1 ]
  %27 = invoke noalias noundef nonnull dereferenceable(64) ptr @_Znwm(i64 noundef 64) #15
          to label %28 unwind label %82, !dbg !111

28:                                               ; preds = %25
  %29 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %27, i64 0, i32 1, !dbg !121
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %29, i8 0, i64 16, i1 false), !dbg !126, !noalias !127
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTVNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE, i64 0, inrange i32 0, i64 2), ptr %27, align 8, !dbg !132, !tbaa !50, !noalias !127
  %30 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %27, i64 0, i32 1, !dbg !133
  store i32 %26, ptr %30, align 8, !dbg !135, !tbaa !63, !noalias !127
  %31 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %27, i64 0, i32 1, i32 0, i64 8, !dbg !141
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %31, i8 0, i64 32, i1 false), !dbg !142, !noalias !127
  %32 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %27, i64 0, i32 1, i32 0, i64 24, !dbg !144
  %33 = load ptr, ptr %3, align 8, !dbg !145, !tbaa !77
  %34 = load ptr, ptr %9, align 8, !dbg !150, !tbaa !83
  %35 = icmp eq ptr %34, null, !dbg !151
  br i1 %35, label %36, label %38, !dbg !151

36:                                               ; preds = %28
  store ptr %33, ptr %32, align 8, !dbg !152, !tbaa !158
  %37 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %27, i64 0, i32 1, i32 0, i64 32, !dbg !159
  store ptr %34, ptr %37, align 8, !dbg !160, !tbaa !158
  br label %46, !dbg !163

38:                                               ; preds = %28
  %39 = getelementptr inbounds %"class.std::__1::__shared_weak_count", ptr %34, i64 0, i32 1, !dbg !166
  %40 = atomicrmw add ptr %39, i64 1 monotonic, align 8, !dbg !169
  %41 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %27, i64 0, i32 1, i32 0, i64 32
  %42 = load ptr, ptr %41, align 8, !dbg !171, !tbaa !158
  store ptr %33, ptr %32, align 8, !dbg !152, !tbaa !158
  %43 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %27, i64 0, i32 1, i32 0, i64 32, !dbg !159
  store ptr %34, ptr %43, align 8, !dbg !160, !tbaa !158
  %44 = icmp eq ptr %42, null, !dbg !163
  br i1 %44, label %46, label %45, !dbg !163

45:                                               ; preds = %38
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %42) #14, !dbg !172
  br label %46, !dbg !173

46:                                               ; preds = %36, %38, %45
  %47 = getelementptr inbounds %struct.Node, ptr %33, i64 0, i32 1, !dbg !174
  %48 = atomicrmw add ptr %29, i64 1 monotonic, align 8, !dbg !175
  store ptr %30, ptr %47, align 8, !dbg !182, !tbaa !158
  %49 = getelementptr inbounds %struct.Node, ptr %33, i64 0, i32 1, i32 1, !dbg !186
  %50 = load ptr, ptr %49, align 8, !dbg !187, !tbaa !158
  store ptr %27, ptr %49, align 8, !dbg !189, !tbaa !158
  %51 = icmp eq ptr %50, null, !dbg !190
  br i1 %51, label %60, label %52, !dbg !190

52:                                               ; preds = %46
  %53 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %50, i64 0, i32 1, !dbg !193
  %54 = atomicrmw add ptr %53, i64 -1 acq_rel, align 8, !dbg !198
  %55 = icmp eq i64 %54, 0, !dbg !201
  br i1 %55, label %56, label %60, !dbg !202

56:                                               ; preds = %52
  %57 = load ptr, ptr %50, align 8, !dbg !203, !tbaa !50
  %58 = getelementptr inbounds ptr, ptr %57, i64 2, !dbg !203
  %59 = load ptr, ptr %58, align 8, !dbg !203
  tail call void %59(ptr noundef nonnull align 8 dereferenceable(16) %50) #14, !dbg !203
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %50) #14, !dbg !204
  br label %60, !dbg !204

60:                                               ; preds = %46, %52, %56
  %61 = atomicrmw add ptr %29, i64 1 monotonic, align 8, !dbg !205
  store ptr %30, ptr %3, align 8, !dbg !211, !tbaa !158
  %62 = load ptr, ptr %9, align 8, !dbg !214, !tbaa !158
  store ptr %27, ptr %9, align 8, !dbg !216, !tbaa !158
  %63 = icmp eq ptr %62, null, !dbg !217
  br i1 %63, label %72, label %64, !dbg !217

64:                                               ; preds = %60
  %65 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %62, i64 0, i32 1, !dbg !219
  %66 = atomicrmw add ptr %65, i64 -1 acq_rel, align 8, !dbg !222
  %67 = icmp eq i64 %66, 0, !dbg !224
  br i1 %67, label %68, label %72, !dbg !225

68:                                               ; preds = %64
  %69 = load ptr, ptr %62, align 8, !dbg !226, !tbaa !50
  %70 = getelementptr inbounds ptr, ptr %69, i64 2, !dbg !226
  %71 = load ptr, ptr %70, align 8, !dbg !226
  tail call void %71(ptr noundef nonnull align 8 dereferenceable(16) %62) #14, !dbg !226
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %62) #14, !dbg !227
  br label %72, !dbg !227

72:                                               ; preds = %68, %64, %60
  %73 = atomicrmw add ptr %29, i64 -1 acq_rel, align 8, !dbg !228
  %74 = icmp eq i64 %73, 0, !dbg !233
  br i1 %74, label %75, label %79, !dbg !234

75:                                               ; preds = %72
  %76 = load ptr, ptr %27, align 8, !dbg !235, !tbaa !50
  %77 = getelementptr inbounds ptr, ptr %76, i64 2, !dbg !235
  %78 = load ptr, ptr %77, align 8, !dbg !235
  tail call void %78(ptr noundef nonnull align 8 dereferenceable(16) %27) #14, !dbg !235
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %27) #14, !dbg !236
  br label %79, !dbg !236

79:                                               ; preds = %72, %75
  %80 = add nuw nsw i32 %26, 1, !dbg !237
  %81 = icmp eq i32 %80, %0, !dbg !95
  br i1 %81, label %12, label %25, !dbg !96, !llvm.loop !238

82:                                               ; preds = %25
  %83 = landingpad { ptr, i32 }
          cleanup, !dbg !241
  call void @_ZNSt3__110shared_ptrI4NodeED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #14, !dbg !241
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #14, !dbg !241
  call void @_ZNSt3__110shared_ptrI4NodeED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(16) %2) #14, !dbg !241
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #14, !dbg !241
  resume { ptr, i32 } %83, !dbg !241

84:                                               ; preds = %146, %21
  %85 = phi ptr [ %23, %21 ], [ %136, %146 ], !dbg !242
  %86 = phi i32 [ 0, %21 ], [ %124, %146 ], !dbg !243
  %87 = icmp eq ptr %85, null, !dbg !244
  br i1 %87, label %96, label %88, !dbg !244

88:                                               ; preds = %84
  %89 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %85, i64 0, i32 1, !dbg !246
  %90 = atomicrmw add ptr %89, i64 -1 acq_rel, align 8, !dbg !249
  %91 = icmp eq i64 %90, 0, !dbg !251
  br i1 %91, label %92, label %96, !dbg !252

92:                                               ; preds = %88
  %93 = load ptr, ptr %85, align 8, !dbg !253, !tbaa !50
  %94 = getelementptr inbounds ptr, ptr %93, i64 2, !dbg !253
  %95 = load ptr, ptr %94, align 8, !dbg !253
  tail call void %95(ptr noundef nonnull align 8 dereferenceable(16) %85) #14, !dbg !253
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %85) #14, !dbg !254
  br label %96, !dbg !254

96:                                               ; preds = %84, %88, %92
  %97 = load ptr, ptr %9, align 8, !dbg !255, !tbaa !83
  %98 = icmp eq ptr %97, null, !dbg !255
  br i1 %98, label %107, label %99, !dbg !255

99:                                               ; preds = %96
  %100 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %97, i64 0, i32 1, !dbg !257
  %101 = atomicrmw add ptr %100, i64 -1 acq_rel, align 8, !dbg !260
  %102 = icmp eq i64 %101, 0, !dbg !262
  br i1 %102, label %103, label %107, !dbg !263

103:                                              ; preds = %99
  %104 = load ptr, ptr %97, align 8, !dbg !264, !tbaa !50
  %105 = getelementptr inbounds ptr, ptr %104, i64 2, !dbg !264
  %106 = load ptr, ptr %105, align 8, !dbg !264
  tail call void %106(ptr noundef nonnull align 8 dereferenceable(16) %97) #14, !dbg !264
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %97) #14, !dbg !265
  br label %107, !dbg !265

107:                                              ; preds = %96, %99, %103
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #14, !dbg !241
  %108 = load ptr, ptr %8, align 8, !dbg !266, !tbaa !83
  %109 = icmp eq ptr %108, null, !dbg !266
  br i1 %109, label %118, label %110, !dbg !266

110:                                              ; preds = %107
  %111 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %108, i64 0, i32 1, !dbg !268
  %112 = atomicrmw add ptr %111, i64 -1 acq_rel, align 8, !dbg !271
  %113 = icmp eq i64 %112, 0, !dbg !273
  br i1 %113, label %114, label %118, !dbg !274

114:                                              ; preds = %110
  %115 = load ptr, ptr %108, align 8, !dbg !275, !tbaa !50
  %116 = getelementptr inbounds ptr, ptr %115, i64 2, !dbg !275
  %117 = load ptr, ptr %116, align 8, !dbg !275
  tail call void %117(ptr noundef nonnull align 8 dereferenceable(16) %108) #14, !dbg !275
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %108) #14, !dbg !276
  br label %118, !dbg !276

118:                                              ; preds = %107, %110, %114
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #14, !dbg !241
  ret i32 %86, !dbg !241

119:                                              ; preds = %21, %146
  %120 = phi i32 [ %124, %146 ], [ 0, %21 ]
  %121 = phi ptr [ %135, %146 ], [ %22, %21 ]
  %122 = phi ptr [ %136, %146 ], [ %23, %21 ]
  %123 = load i32, ptr %121, align 8, !dbg !277, !tbaa !63
  %124 = add nsw i32 %123, %120, !dbg !278
  %125 = getelementptr inbounds %struct.Node, ptr %121, i64 0, i32 2, !dbg !279
  %126 = getelementptr inbounds %struct.Node, ptr %121, i64 0, i32 2, i32 1, !dbg !280
  %127 = load ptr, ptr %126, align 8, !dbg !280, !tbaa !283, !noalias !284
  %128 = icmp eq ptr %127, null, !dbg !280
  br i1 %128, label %134, label %129, !dbg !280

129:                                              ; preds = %119
  %130 = tail call noundef ptr @_ZNSt3__119__shared_weak_count4lockEv(ptr noundef nonnull align 8 dereferenceable(24) %127) #14, !dbg !287, !noalias !284
  %131 = icmp eq ptr %130, null, !dbg !288
  br i1 %131, label %134, label %132, !dbg !288

132:                                              ; preds = %129
  %133 = load ptr, ptr %125, align 8, !dbg !289, !tbaa !290, !noalias !284
  br label %134, !dbg !291

134:                                              ; preds = %119, %129, %132
  %135 = phi ptr [ null, %119 ], [ null, %129 ], [ %133, %132 ], !dbg !292
  %136 = phi ptr [ null, %119 ], [ null, %129 ], [ %130, %132 ], !dbg !292
  %137 = icmp eq ptr %122, null, !dbg !293
  br i1 %137, label %146, label %138, !dbg !293

138:                                              ; preds = %134
  %139 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %122, i64 0, i32 1, !dbg !297
  %140 = atomicrmw add ptr %139, i64 -1 acq_rel, align 8, !dbg !300
  %141 = icmp eq i64 %140, 0, !dbg !302
  br i1 %141, label %142, label %146, !dbg !303

142:                                              ; preds = %138
  %143 = load ptr, ptr %122, align 8, !dbg !304, !tbaa !50
  %144 = getelementptr inbounds ptr, ptr %143, i64 2, !dbg !304
  %145 = load ptr, ptr %144, align 8, !dbg !304
  tail call void %145(ptr noundef nonnull align 8 dereferenceable(16) %122) #14, !dbg !304
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %122) #14, !dbg !305
  br label %146, !dbg !305

146:                                              ; preds = %142, %138, %134
  %147 = icmp eq ptr %135, null, !dbg !107
  br i1 %147, label %84, label %119, !dbg !110, !llvm.loop !306
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110shared_ptrI4NodeED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 !dbg !191 {
  %2 = getelementptr inbounds %"class.std::__1::shared_ptr", ptr %0, i64 0, i32 1, !dbg !307
  %3 = load ptr, ptr %2, align 8, !dbg !307, !tbaa !83
  %4 = icmp eq ptr %3, null, !dbg !307
  br i1 %4, label %13, label %5, !dbg !307

5:                                                ; preds = %1
  %6 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %3, i64 0, i32 1, !dbg !308
  %7 = atomicrmw add ptr %6, i64 -1 acq_rel, align 8, !dbg !311
  %8 = icmp eq i64 %7, 0, !dbg !313
  br i1 %8, label %9, label %13, !dbg !314

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8, !dbg !315, !tbaa !50
  %11 = getelementptr inbounds ptr, ptr %10, i64 2, !dbg !315
  %12 = load ptr, ptr %11, align 8, !dbg !315
  tail call void %12(ptr noundef nonnull align 8 dereferenceable(16) %3) #14, !dbg !315
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #14, !dbg !316
  br label %13, !dbg !316

13:                                               ; preds = %9, %5, %1
  ret void, !dbg !317
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i64 @_Z15smart_use_countv() local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !318 {
  %1 = tail call noalias noundef nonnull dereferenceable(32) ptr @_Znwm(i64 noundef 32) #15, !dbg !319, !noalias !332
  %2 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %1, i64 0, i32 1, !dbg !337
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !342, !noalias !332
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTVNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE, i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !343, !tbaa !50, !noalias !332
  %3 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace.26", ptr %1, i64 0, i32 1, !dbg !344
  store i32 5, ptr %3, align 4, !dbg !347, !tbaa !352, !noalias !332
  %4 = getelementptr inbounds %"class.std::__1::__shared_weak_count", ptr %1, i64 0, i32 1, !dbg !353
  %5 = atomicrmw add ptr %4, i64 1 monotonic, align 8, !dbg !357
  %6 = load atomic i64, ptr %2 monotonic, align 8, !dbg !359
  %7 = atomicrmw add ptr %2, i64 1 monotonic, align 8, !dbg !368
  %8 = load atomic i64, ptr %2 monotonic, align 8, !dbg !374
  %9 = atomicrmw add ptr %2, i64 -1 acq_rel, align 8, !dbg !379
  %10 = icmp eq i64 %9, 0, !dbg !385
  br i1 %10, label %11, label %15, !dbg !386

11:                                               ; preds = %0
  %12 = load ptr, ptr %1, align 8, !dbg !387, !tbaa !50
  %13 = getelementptr inbounds ptr, ptr %12, i64 2, !dbg !387
  %14 = load ptr, ptr %13, align 8, !dbg !387
  tail call void %14(ptr noundef nonnull align 8 dereferenceable(16) %1) #14, !dbg !387
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %1) #14, !dbg !388
  br label %15, !dbg !388

15:                                               ; preds = %11, %0
  %16 = atomicrmw add ptr %2, i64 -1 acq_rel, align 8, !dbg !389
  %17 = icmp eq i64 %16, 0, !dbg !396
  br i1 %17, label %18, label %22, !dbg !397

18:                                               ; preds = %15
  %19 = load ptr, ptr %1, align 8, !dbg !398, !tbaa !50
  %20 = getelementptr inbounds ptr, ptr %19, i64 2, !dbg !398
  %21 = load ptr, ptr %20, align 8, !dbg !398
  tail call void %21(ptr noundef nonnull align 8 dereferenceable(16) %1) #14, !dbg !398
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %1) #14, !dbg !399
  br label %22, !dbg !399

22:                                               ; preds = %18, %15
  %23 = load atomic i64, ptr %2 monotonic, align 8, !dbg !400
  %24 = icmp eq i64 %23, -1, !dbg !406
  %25 = select i1 %24, i64 100, i64 0, !dbg !407
  %26 = add i64 %6, 2, !dbg !408
  %27 = add i64 %26, %8, !dbg !408
  %28 = add nsw i64 %27, %25, !dbg !409
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %1) #14, !dbg !410
  ret i64 %28, !dbg !413
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110shared_ptrIiED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 !dbg !383 {
  %2 = getelementptr inbounds %"class.std::__1::shared_ptr.0", ptr %0, i64 0, i32 1, !dbg !414
  %3 = load ptr, ptr %2, align 8, !dbg !414, !tbaa !415
  %4 = icmp eq ptr %3, null, !dbg !414
  br i1 %4, label %13, label %5, !dbg !414

5:                                                ; preds = %1
  %6 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %3, i64 0, i32 1, !dbg !417
  %7 = atomicrmw add ptr %6, i64 -1 acq_rel, align 8, !dbg !420
  %8 = icmp eq i64 %7, 0, !dbg !422
  br i1 %8, label %9, label %13, !dbg !423

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8, !dbg !424, !tbaa !50
  %11 = getelementptr inbounds ptr, ptr %10, i64 2, !dbg !424
  %12 = load ptr, ptr %11, align 8, !dbg !424
  tail call void %12(ptr noundef nonnull align 8 dereferenceable(16) %3) #14, !dbg !424
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #14, !dbg !425
  br label %13, !dbg !425

13:                                               ; preds = %9, %5, %1
  ret void, !dbg !426
}

; Function Attrs: mustprogress nofree nounwind uwtable
define dso_local noundef zeroext i1 @_Z18smart_file_deleterPKc(ptr nocapture noundef readonly %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !427 {
  %2 = tail call noalias ptr @fopen(ptr noundef %0, ptr noundef nonnull @.str), !dbg !428
  %3 = icmp eq ptr %2, null, !dbg !429
  br i1 %3, label %6, label %4, !dbg !429

4:                                                ; preds = %1
  %5 = tail call i32 @fclose(ptr noundef nonnull %2), !dbg !435
  br label %6, !dbg !438

6:                                                ; preds = %1, %4
  %7 = icmp ne ptr %2, null, !dbg !439
  ret i1 %7, !dbg !442
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr nocapture noundef readonly, ptr nocapture noundef readonly) local_unnamed_addr #4

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z18smart_unique_arrayi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !443 {
  %2 = zext nneg i32 %0 to i64, !dbg !444
  %3 = icmp slt i32 %0, 0, !dbg !445
  %4 = shl nuw nsw i64 %2, 2, !dbg !445
  %5 = select i1 %3, i64 -1, i64 %4, !dbg !445
  %6 = tail call noalias noundef nonnull ptr @_Znam(i64 noundef %5) #15, !dbg !445, !noalias !448
  tail call void @llvm.memset.p0.i64(ptr nonnull align 4 %6, i8 0, i64 %5, i1 false), !dbg !445, !noalias !448
  %7 = icmp sgt i32 %0, 0, !dbg !451
  br i1 %7, label %8, label %53, !dbg !452

8:                                                ; preds = %1
  %9 = zext nneg i32 %0 to i64, !dbg !451
  %10 = icmp ult i32 %0, 8, !dbg !452
  br i1 %10, label %24, label %11, !dbg !452

11:                                               ; preds = %8
  %12 = and i64 %9, 2147483640, !dbg !452
  br label %13, !dbg !452

13:                                               ; preds = %13, %11
  %14 = phi i64 [ 0, %11 ], [ %19, %13 ], !dbg !453
  %15 = phi <8 x i64> [ <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, %11 ], [ %20, %13 ]
  %16 = mul nsw <8 x i64> %15, %15, !dbg !454
  %17 = getelementptr inbounds i32, ptr %6, i64 %14, !dbg !455
  %18 = trunc <8 x i64> %16 to <8 x i32>, !dbg !458
  store <8 x i32> %18, ptr %17, align 4, !dbg !458, !tbaa !352
  %19 = add nuw i64 %14, 8, !dbg !453
  %20 = add <8 x i64> %15, <i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8, i64 8>
  %21 = icmp eq i64 %19, %12, !dbg !453
  br i1 %21, label %22, label %13, !dbg !453, !llvm.loop !459

22:                                               ; preds = %13
  %23 = icmp eq i64 %12, %9, !dbg !452
  br i1 %23, label %26, label %24, !dbg !452

24:                                               ; preds = %8, %22
  %25 = phi i64 [ 0, %8 ], [ %12, %22 ]
  br label %46, !dbg !452

26:                                               ; preds = %46, %22
  br i1 %7, label %27, label %53, !dbg !463

27:                                               ; preds = %26
  %28 = zext nneg i32 %0 to i64, !dbg !464
  %29 = icmp ult i32 %0, 8, !dbg !463
  br i1 %29, label %43, label %30, !dbg !463

30:                                               ; preds = %27
  %31 = and i64 %9, 2147483640, !dbg !463
  br label %32, !dbg !463

32:                                               ; preds = %32, %30
  %33 = phi i64 [ 0, %30 ], [ %38, %32 ], !dbg !465
  %34 = phi <8 x i32> [ zeroinitializer, %30 ], [ %37, %32 ]
  %35 = getelementptr inbounds i32, ptr %6, i64 %33, !dbg !466
  %36 = load <8 x i32>, ptr %35, align 4, !dbg !468, !tbaa !352
  %37 = add <8 x i32> %36, %34, !dbg !469
  %38 = add nuw i64 %33, 8, !dbg !465
  %39 = icmp eq i64 %38, %31, !dbg !465
  br i1 %39, label %40, label %32, !dbg !465, !llvm.loop !470

40:                                               ; preds = %32
  %41 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %37), !dbg !463
  %42 = icmp eq i64 %31, %9, !dbg !463
  br i1 %42, label %53, label %43, !dbg !463

43:                                               ; preds = %27, %40
  %44 = phi i64 [ 0, %27 ], [ %31, %40 ]
  %45 = phi i32 [ 0, %27 ], [ %41, %40 ]
  br label %55, !dbg !463

46:                                               ; preds = %24, %46
  %47 = phi i64 [ %51, %46 ], [ %25, %24 ]
  %48 = mul nsw i64 %47, %47, !dbg !454
  %49 = getelementptr inbounds i32, ptr %6, i64 %47, !dbg !455
  %50 = trunc i64 %48 to i32, !dbg !458
  store i32 %50, ptr %49, align 4, !dbg !458, !tbaa !352
  %51 = add nuw nsw i64 %47, 1, !dbg !453
  %52 = icmp eq i64 %51, %9, !dbg !451
  br i1 %52, label %26, label %46, !dbg !452, !llvm.loop !472

53:                                               ; preds = %55, %40, %1, %26
  %54 = phi i32 [ 0, %26 ], [ 0, %1 ], [ %41, %40 ], [ %60, %55 ], !dbg !473
  tail call void @_ZdaPv(ptr noundef nonnull %6) #16, !dbg !474
  ret i32 %54, !dbg !481

55:                                               ; preds = %43, %55
  %56 = phi i64 [ %61, %55 ], [ %44, %43 ]
  %57 = phi i32 [ %60, %55 ], [ %45, %43 ]
  %58 = getelementptr inbounds i32, ptr %6, i64 %56, !dbg !466
  %59 = load i32, ptr %58, align 4, !dbg !468, !tbaa !352
  %60 = add nsw i32 %59, %57, !dbg !469
  %61 = add nuw nsw i64 %56, 1, !dbg !465
  %62 = icmp eq i64 %61, %28, !dbg !464
  br i1 %62, label %53, label %55, !dbg !463, !llvm.loop !482
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z27smart_shared_lambda_deleterPi(ptr noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !483 {
  %2 = alloca %"struct.std::__1::__exception_guard_exceptions", align 8
  %3 = alloca %"class.std::__1::shared_ptr.0", align 8
  %4 = alloca %"class.std::__1::vector", align 8
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3) #14, !dbg !484
  %5 = tail call noalias noundef nonnull dereferenceable(4) ptr @_Znwm(i64 noundef 4) #15, !dbg !485
  store i32 7, ptr %5, align 4, !dbg !485, !tbaa !352
  store ptr %5, ptr %3, align 8, !dbg !486, !tbaa !489
  %6 = invoke noalias noundef nonnull dereferenceable(40) ptr @_Znwm(i64 noundef 40) #15
          to label %21 unwind label %7, !dbg !490

7:                                                ; preds = %1
  %8 = landingpad { ptr, i32 }
          catch ptr null, !dbg !491
  %9 = extractvalue { ptr, i32 } %8, 0, !dbg !491
  %10 = tail call ptr @__cxa_begin_catch(ptr %9) #14, !dbg !492
  %11 = load i32, ptr %0, align 4, !dbg !493, !tbaa !352
  %12 = add nsw i32 %11, 1, !dbg !493
  store i32 %12, ptr %0, align 4, !dbg !493, !tbaa !352
  tail call void @_ZdlPv(ptr noundef nonnull %5) #16, !dbg !496
  invoke void @__cxa_rethrow() #17
          to label %20 unwind label %13, !dbg !497

13:                                               ; preds = %7
  %14 = landingpad { ptr, i32 }
          cleanup, !dbg !491
  invoke void @__cxa_end_catch()
          to label %15 unwind label %17, !dbg !498

15:                                               ; preds = %13, %30
  %16 = phi { ptr, i32 } [ %31, %30 ], [ %14, %13 ]
  resume { ptr, i32 } %16, !dbg !499

17:                                               ; preds = %13
  %18 = landingpad { ptr, i32 }
          catch ptr null, !dbg !498
  %19 = extractvalue { ptr, i32 } %18, 0, !dbg !498
  tail call void @__clang_call_terminate(ptr %19) #18, !dbg !498
  unreachable, !dbg !498

20:                                               ; preds = %7
  unreachable

21:                                               ; preds = %1
  %22 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %6, i64 0, i32 1, !dbg !500
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %22, i8 0, i64 16, i1 false), !dbg !505
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @"_ZTVNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEEE", i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !506, !tbaa !50
  %23 = ptrtoint ptr %0 to i64, !dbg !507
  %24 = getelementptr inbounds %"class.std::__1::__shared_ptr_pointer", ptr %6, i64 0, i32 1, !dbg !511
  store ptr %5, ptr %24, align 8, !dbg !512
  %25 = getelementptr inbounds %"class.std::__1::__shared_ptr_pointer", ptr %6, i64 0, i32 1, i32 0, i32 0, i32 1, !dbg !512
  store i64 %23, ptr %25, align 8, !dbg !512
  %26 = getelementptr inbounds %"class.std::__1::shared_ptr.0", ptr %3, i64 0, i32 1, !dbg !517
  store ptr %6, ptr %26, align 8, !dbg !518, !tbaa !415
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4) #14, !dbg !519
  %27 = getelementptr inbounds %"class.std::__1::vector", ptr %4, i64 0, i32 1, !dbg !520
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false), !dbg !520
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2) #14, !dbg !524
  store ptr %4, ptr %2, align 8, !dbg !525, !tbaa.struct !531, !alias.scope !532
  %28 = getelementptr inbounds %"struct.std::__1::__exception_guard_exceptions", ptr %2, i64 0, i32 1, !dbg !535
  store i8 0, ptr %28, align 8, !dbg !535, !tbaa !536, !alias.scope !532
  %29 = invoke noalias noundef nonnull dereferenceable(48) ptr @_Znwm(i64 noundef 48) #15
          to label %32 unwind label %30, !dbg !540

30:                                               ; preds = %21
  %31 = landingpad { ptr, i32 }
          cleanup, !dbg !550
  call void @_ZNSt3__128__exception_guard_exceptionsINS_6vectorINS_10shared_ptrIiEENS_9allocatorIS3_EEE16__destroy_vectorEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(9) %2) #14, !dbg !550
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #14, !dbg !550
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #14, !dbg !551
  call void @_ZNSt3__110shared_ptrIiED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #14, !dbg !551
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #14, !dbg !551
  br label %15

32:                                               ; preds = %21
  %33 = getelementptr inbounds %"class.std::__1::vector", ptr %4, i64 0, i32 2, !dbg !552
  store ptr %29, ptr %4, align 8, !dbg !553, !tbaa !554
  %34 = getelementptr inbounds %"class.std::__1::shared_ptr.0", ptr %29, i64 3, !dbg !558
  store ptr %34, ptr %33, align 8, !dbg !559, !tbaa !158
  store ptr %5, ptr %29, align 8, !dbg !560, !tbaa !489
  %35 = getelementptr inbounds %"class.std::__1::shared_ptr.0", ptr %29, i64 0, i32 1, !dbg !568
  store ptr %6, ptr %35, align 8, !dbg !568, !tbaa !415
  %36 = atomicrmw add ptr %22, i64 1 monotonic, align 8, !dbg !569
  %37 = getelementptr inbounds i8, ptr %29, i64 16, !dbg !560
  store ptr %5, ptr %37, align 8, !dbg !560, !tbaa !489
  %38 = getelementptr inbounds i8, ptr %29, i64 24, !dbg !568
  store ptr %6, ptr %38, align 8, !dbg !568, !tbaa !415
  %39 = atomicrmw add ptr %22, i64 1 monotonic, align 8, !dbg !569
  %40 = getelementptr inbounds i8, ptr %29, i64 32, !dbg !560
  store ptr %5, ptr %40, align 8, !dbg !560, !tbaa !489
  %41 = getelementptr inbounds i8, ptr %29, i64 40, !dbg !568
  store ptr %6, ptr %41, align 8, !dbg !568, !tbaa !415
  %42 = atomicrmw add ptr %22, i64 1 monotonic, align 8, !dbg !569
  store ptr %34, ptr %27, align 8, !dbg !573, !tbaa !576
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #14, !dbg !550
  %43 = atomicrmw add ptr %22, i64 -1 acq_rel, align 8, !dbg !577
  %44 = icmp eq i64 %43, 0, !dbg !594
  br i1 %44, label %45, label %49, !dbg !595

45:                                               ; preds = %32
  %46 = load ptr, ptr %6, align 8, !dbg !596, !tbaa !50
  %47 = getelementptr inbounds ptr, ptr %46, i64 2, !dbg !596
  %48 = load ptr, ptr %47, align 8, !dbg !596
  call void %48(ptr noundef nonnull align 8 dereferenceable(16) %6) #14, !dbg !596
  call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %6) #14, !dbg !597
  br label %49, !dbg !597

49:                                               ; preds = %45, %32
  %50 = getelementptr inbounds %"class.std::__1::shared_ptr.0", ptr %29, i64 1, i32 1, !dbg !598
  %51 = load ptr, ptr %50, align 8, !dbg !598, !tbaa !415
  %52 = icmp eq ptr %51, null, !dbg !598
  br i1 %52, label %61, label %53, !dbg !598

53:                                               ; preds = %49
  %54 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %51, i64 0, i32 1, !dbg !599
  %55 = atomicrmw add ptr %54, i64 -1 acq_rel, align 8, !dbg !577
  %56 = icmp eq i64 %55, 0, !dbg !594
  br i1 %56, label %57, label %61, !dbg !595

57:                                               ; preds = %53
  %58 = load ptr, ptr %51, align 8, !dbg !596, !tbaa !50
  %59 = getelementptr inbounds ptr, ptr %58, i64 2, !dbg !596
  %60 = load ptr, ptr %59, align 8, !dbg !596
  call void %60(ptr noundef nonnull align 8 dereferenceable(16) %51) #14, !dbg !596
  call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %51) #14, !dbg !597
  br label %61, !dbg !597

61:                                               ; preds = %57, %53, %49
  %62 = getelementptr inbounds %"class.std::__1::shared_ptr.0", ptr %29, i64 0, i32 1, !dbg !598
  %63 = load ptr, ptr %62, align 8, !dbg !598, !tbaa !415
  %64 = icmp eq ptr %63, null, !dbg !598
  br i1 %64, label %73, label %65, !dbg !598

65:                                               ; preds = %61
  %66 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %63, i64 0, i32 1, !dbg !599
  %67 = atomicrmw add ptr %66, i64 -1 acq_rel, align 8, !dbg !577
  %68 = icmp eq i64 %67, 0, !dbg !594
  br i1 %68, label %69, label %73, !dbg !595

69:                                               ; preds = %65
  %70 = load ptr, ptr %63, align 8, !dbg !596, !tbaa !50
  %71 = getelementptr inbounds ptr, ptr %70, i64 2, !dbg !596
  %72 = load ptr, ptr %71, align 8, !dbg !596
  call void %72(ptr noundef nonnull align 8 dereferenceable(16) %63) #14, !dbg !596
  call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %63) #14, !dbg !597
  br label %73, !dbg !597

73:                                               ; preds = %69, %65, %61
  %74 = load ptr, ptr %4, align 8, !dbg !600, !tbaa !554
  store ptr %29, ptr %27, align 8, !dbg !601, !tbaa !576
  call void @_ZdlPv(ptr noundef %74) #16, !dbg !602
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #14, !dbg !551
  %75 = load ptr, ptr %26, align 8, !dbg !613, !tbaa !415
  %76 = icmp eq ptr %75, null, !dbg !613
  br i1 %76, label %85, label %77, !dbg !613

77:                                               ; preds = %73
  %78 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %75, i64 0, i32 1, !dbg !615
  %79 = atomicrmw add ptr %78, i64 -1 acq_rel, align 8, !dbg !618
  %80 = icmp eq i64 %79, 0, !dbg !620
  br i1 %80, label %81, label %85, !dbg !621

81:                                               ; preds = %77
  %82 = load ptr, ptr %75, align 8, !dbg !622, !tbaa !50
  %83 = getelementptr inbounds ptr, ptr %82, i64 2, !dbg !622
  %84 = load ptr, ptr %83, align 8, !dbg !622
  call void %84(ptr noundef nonnull align 8 dereferenceable(16) %75) #14, !dbg !622
  call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %75) #14, !dbg !623
  br label %85, !dbg !623

85:                                               ; preds = %73, %77, %81
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #14, !dbg !551
  %86 = load i32, ptr %0, align 4, !dbg !624, !tbaa !352
  ret i32 %86, !dbg !625
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #5

; Function Attrs: nounwind
declare void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24)) local_unnamed_addr #6

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %0) unnamed_addr #7 comdat align 2 !dbg !626 {
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTVNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !627, !tbaa !50
  tail call void @_ZNSt3__119__shared_weak_countD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #14, !dbg !627
  ret void, !dbg !627
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEED0Ev(ptr noundef nonnull align 8 dereferenceable(64) %0) unnamed_addr #7 comdat align 2 !dbg !628 {
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTVNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEEE, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !629, !tbaa !50
  tail call void @_ZNSt3__119__shared_weak_countD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #14, !dbg !629
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !631
  ret void, !dbg !631
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEE16__on_zero_sharedEv(ptr noundef nonnull align 8 dereferenceable(64) %0) unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !632 {
  %2 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %0, i64 0, i32 1, i32 0, i64 32, !dbg !633
  %3 = load ptr, ptr %2, align 8, !dbg !633, !tbaa !283
  %4 = icmp eq ptr %3, null, !dbg !633
  br i1 %4, label %6, label %5, !dbg !633

5:                                                ; preds = %1
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #14, !dbg !643
  br label %6, !dbg !644

6:                                                ; preds = %5, %1
  %7 = getelementptr inbounds %"struct.std::__1::__shared_ptr_emplace", ptr %0, i64 0, i32 1, i32 0, i64 16, !dbg !645
  %8 = load ptr, ptr %7, align 8, !dbg !645, !tbaa !83
  %9 = icmp eq ptr %8, null, !dbg !645
  br i1 %9, label %18, label %10, !dbg !645

10:                                               ; preds = %6
  %11 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %8, i64 0, i32 1, !dbg !647
  %12 = atomicrmw add ptr %11, i64 -1 acq_rel, align 8, !dbg !650
  %13 = icmp eq i64 %12, 0, !dbg !652
  br i1 %13, label %14, label %18, !dbg !653

14:                                               ; preds = %10
  %15 = load ptr, ptr %8, align 8, !dbg !654, !tbaa !50
  %16 = getelementptr inbounds ptr, ptr %15, i64 2, !dbg !654
  %17 = load ptr, ptr %16, align 8, !dbg !654
  tail call void %17(ptr noundef nonnull align 8 dereferenceable(16) %8) #14, !dbg !654
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %8) #14, !dbg !655
  br label %18, !dbg !655

18:                                               ; preds = %6, %10, %14
  ret void, !dbg !656
}

; Function Attrs: nounwind
declare noundef ptr @_ZNKSt3__119__shared_weak_count13__get_deleterERKSt9type_info(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #6

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__120__shared_ptr_emplaceI4NodeNS_9allocatorIS1_EEE21__on_zero_shared_weakEv(ptr noundef nonnull align 8 dereferenceable(64) %0) unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !657 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !658
  ret void, !dbg !666
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #8

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #9 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #14
  tail call void @_ZSt9terminatev() #18
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: nounwind
declare noundef ptr @_ZNSt3__119__shared_weak_count4lockEv(ptr noundef nonnull align 8 dereferenceable(24)) local_unnamed_addr #6

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEED2Ev(ptr noundef nonnull align 8 dereferenceable(28) %0) unnamed_addr #7 comdat align 2 !dbg !667 {
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTVNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !668, !tbaa !50
  tail call void @_ZNSt3__119__shared_weak_countD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #14, !dbg !668
  ret void, !dbg !668
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEED0Ev(ptr noundef nonnull align 8 dereferenceable(28) %0) unnamed_addr #7 comdat align 2 !dbg !669 {
  store ptr getelementptr inbounds ({ [7 x ptr] }, ptr @_ZTVNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEEE, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !670, !tbaa !50
  tail call void @_ZNSt3__119__shared_weak_countD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #14, !dbg !670
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !672
  ret void, !dbg !672
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEE16__on_zero_sharedEv(ptr noundef nonnull align 8 dereferenceable(28) %0) unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !673 {
  ret void, !dbg !674
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__120__shared_ptr_emplaceIiNS_9allocatorIiEEE21__on_zero_shared_weakEv(ptr noundef nonnull align 8 dereferenceable(28) %0) unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !675 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !676
  ret void, !dbg !684
}

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr nocapture noundef) local_unnamed_addr #4

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znam(i64 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #10

; Function Attrs: nobuiltin nounwind
declare void @_ZdaPv(ptr noundef) local_unnamed_addr #8

declare void @__cxa_rethrow() local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt3__119__shared_weak_countD2Ev(ptr noundef nonnull align 8 dereferenceable(24)) unnamed_addr #6

; Function Attrs: inlinehint mustprogress nounwind uwtable
define internal void @"_ZNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEED0Ev"(ptr noundef nonnull align 8 dereferenceable(40) %0) unnamed_addr #7 align 2 !dbg !685 {
  tail call void @_ZNSt3__119__shared_weak_countD2Ev(ptr noundef nonnull align 8 dereferenceable(40) %0) #14, !dbg !686
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !686
  ret void, !dbg !686
}

; Function Attrs: mustprogress nounwind uwtable
define internal void @"_ZNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEE16__on_zero_sharedEv"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(40) %0) unnamed_addr #2 align 2 personality ptr @__gxx_personality_v0 !dbg !687 {
  %2 = getelementptr inbounds %"class.std::__1::__shared_ptr_pointer", ptr %0, i64 0, i32 1, !dbg !688
  %3 = getelementptr inbounds %"class.std::__1::__shared_ptr_pointer", ptr %0, i64 0, i32 1, i32 0, i32 0, i32 1, !dbg !689
  %4 = load ptr, ptr %2, align 8, !dbg !692, !tbaa !158
  %5 = load ptr, ptr %3, align 8, !dbg !688, !tbaa !693
  %6 = load i32, ptr %5, align 4, !dbg !695, !tbaa !352
  %7 = add nsw i32 %6, 1, !dbg !695
  store i32 %7, ptr %5, align 4, !dbg !695, !tbaa !352
  %8 = icmp eq ptr %4, null, !dbg !697
  br i1 %8, label %10, label %9, !dbg !697

9:                                                ; preds = %1
  tail call void @_ZdlPv(ptr noundef nonnull %4) #16, !dbg !697
  br label %10, !dbg !697

10:                                               ; preds = %1, %9
  ret void, !dbg !698
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef ptr @"_ZNKSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEE13__get_deleterERKSt9type_info"(ptr noundef nonnull readnone align 8 dereferenceable(40) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %1) unnamed_addr #11 align 2 !dbg !699 {
  %3 = getelementptr inbounds %"class.std::type_info", ptr %1, i64 0, i32 1, !dbg !700
  %4 = load ptr, ptr %3, align 8, !dbg !700, !tbaa !704
  %5 = icmp eq ptr %4, @"_ZTSZ27smart_shared_lambda_deleterPiE3$_0", !dbg !706
  %6 = getelementptr inbounds %"class.std::__1::__shared_ptr_pointer", ptr %0, i64 0, i32 1, i32 0, i32 0, i32 1, !dbg !709
  %7 = select i1 %5, ptr %6, ptr null, !dbg !709
  ret ptr %7, !dbg !710
}

; Function Attrs: mustprogress nounwind uwtable
define internal void @"_ZNSt3__120__shared_ptr_pointerIPiZ27smart_shared_lambda_deleterS1_E3$_0NS_9allocatorIiEEE21__on_zero_shared_weakEv"(ptr noundef nonnull align 8 dereferenceable(40) %0) unnamed_addr #2 align 2 personality ptr @__gxx_personality_v0 !dbg !711 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #16, !dbg !712
  ret void, !dbg !718
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__128__exception_guard_exceptionsINS_6vectorINS_10shared_ptrIiEENS_9allocatorIS3_EEE16__destroy_vectorEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(9) %0) unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !719 {
  %2 = getelementptr inbounds %"struct.std::__1::__exception_guard_exceptions", ptr %0, i64 0, i32 1, !dbg !720
  %3 = load i8, ptr %2, align 8, !dbg !720, !tbaa !536, !range !721, !noundef !10
  %4 = icmp eq i8 %3, 0, !dbg !720
  br i1 %4, label %5, label %34, !dbg !722

5:                                                ; preds = %1
  %6 = load ptr, ptr %0, align 8, !dbg !723, !tbaa !725
  %7 = load ptr, ptr %6, align 8, !dbg !726, !tbaa !554
  %8 = icmp eq ptr %7, null, !dbg !727
  br i1 %8, label %34, label %9, !dbg !723

9:                                                ; preds = %5
  %10 = getelementptr inbounds %"class.std::__1::vector", ptr %6, i64 0, i32 1, !dbg !728
  %11 = load ptr, ptr %10, align 8, !dbg !728, !tbaa !576
  %12 = icmp eq ptr %11, %7, !dbg !731
  br i1 %12, label %32, label %13, !dbg !732

13:                                               ; preds = %9, %27
  %14 = phi ptr [ %15, %27 ], [ %11, %9 ]
  %15 = getelementptr inbounds %"class.std::__1::shared_ptr.0", ptr %14, i64 -1, !dbg !733
  %16 = getelementptr %"class.std::__1::shared_ptr.0", ptr %14, i64 -1, i32 1, !dbg !734
  %17 = load ptr, ptr %16, align 8, !dbg !734, !tbaa !415
  %18 = icmp eq ptr %17, null, !dbg !734
  br i1 %18, label %27, label %19, !dbg !734

19:                                               ; preds = %13
  %20 = getelementptr inbounds %"class.std::__1::__shared_count", ptr %17, i64 0, i32 1, !dbg !738
  %21 = atomicrmw add ptr %20, i64 -1 acq_rel, align 8, !dbg !741
  %22 = icmp eq i64 %21, 0, !dbg !743
  br i1 %22, label %23, label %27, !dbg !744

23:                                               ; preds = %19
  %24 = load ptr, ptr %17, align 8, !dbg !745, !tbaa !50
  %25 = getelementptr inbounds ptr, ptr %24, i64 2, !dbg !745
  %26 = load ptr, ptr %25, align 8, !dbg !745
  tail call void %26(ptr noundef nonnull align 8 dereferenceable(16) %17) #14, !dbg !745
  tail call void @_ZNSt3__119__shared_weak_count14__release_weakEv(ptr noundef nonnull align 8 dereferenceable(24) %17) #14, !dbg !746
  br label %27, !dbg !746

27:                                               ; preds = %23, %19, %13
  %28 = icmp eq ptr %15, %7, !dbg !731
  br i1 %28, label %29, label %13, !dbg !732

29:                                               ; preds = %27
  %30 = load ptr, ptr %0, align 8, !dbg !747, !tbaa !725
  %31 = load ptr, ptr %30, align 8, !dbg !748, !tbaa !554
  br label %32, !dbg !749

32:                                               ; preds = %29, %9
  %33 = phi ptr [ %31, %29 ], [ %7, %9 ], !dbg !748
  store ptr %7, ptr %10, align 8, !dbg !749, !tbaa !576
  tail call void @_ZdlPv(ptr noundef %33) #16, !dbg !750
  br label %34, !dbg !756

34:                                               ; preds = %32, %5, %1
  ret void, !dbg !757
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #13

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #13 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nounwind }
attributes #15 = { builtin allocsize(0) }
attributes #16 = { builtin nounwind }
attributes #17 = { noreturn }
attributes #18 = { noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s16_smart_pointers.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "smart_linked_sum", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 13, column: 3, scope: !8)
!12 = !{!13}
!13 = distinct !{!13, !14, !"_ZNSt3__111make_sharedB8ne180100I4NodeJiEvEENS_10shared_ptrIT_EEDpOT0_: argument 0"}
!14 = distinct !{!14, !"_ZNSt3__111make_sharedB8ne180100I4NodeJiEvEENS_10shared_ptrIT_EEDpOT0_"}
!15 = !DILocation(line: 13, column: 32, scope: !8)
!16 = !{!17}
!17 = distinct !{!17, !18, !"_ZNSt3__115allocate_sharedB8ne180100I4NodeNS_9allocatorIS1_EEJiEvEENS_10shared_ptrIT_EERKT0_DpOT1_: argument 0"}
!18 = distinct !{!18, !"_ZNSt3__115allocate_sharedB8ne180100I4NodeNS_9allocatorIS1_EEJiEvEENS_10shared_ptrIT_EERKT0_DpOT1_"}
!19 = !DILocation(line: 831, column: 10, scope: !20, inlinedAt: !22)
!20 = distinct !DISubprogram(name: "make_shared<Node, int, void>", scope: !21, file: !21, line: 830, type: !9, scopeLine: 830, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/shared_ptr.h", directory: "")
!22 = distinct !DILocation(line: 13, column: 32, scope: !8)
!23 = !DILocation(line: 271, column: 10, scope: !24, inlinedAt: !26)
!24 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !25, file: !25, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!26 = distinct !DILocation(line: 295, column: 10, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !25, file: !25, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = distinct !DILocation(line: 125, column: 32, scope: !29, inlinedAt: !31)
!29 = distinct !DISubprogram(name: "allocate", scope: !30, file: !30, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!31 = distinct !DILocation(line: 269, column: 16, scope: !32, inlinedAt: !34)
!32 = distinct !DISubprogram(name: "allocate", scope: !33, file: !33, line: 268, type: !9, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!34 = distinct !DILocation(line: 56, column: 16, scope: !35, inlinedAt: !37)
!35 = distinct !DISubprogram(name: "__allocation_guard<std::__1::allocator<Node> >", scope: !36, file: !36, line: 53, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!36 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocation_guard.h", directory: "")
!37 = distinct !DILocation(line: 822, column: 46, scope: !38, inlinedAt: !39)
!38 = distinct !DISubprogram(name: "allocate_shared<Node, std::__1::allocator<Node>, int, void>", scope: !21, file: !21, line: 819, type: !9, scopeLine: 819, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!39 = distinct !DILocation(line: 831, column: 10, scope: !20, inlinedAt: !22)
!40 = !{!17, !13}
!41 = !DILocation(line: 148, column: 78, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "__shared_count", scope: !21, file: !21, line: 148, type: !9, scopeLine: 148, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 171, column: 9, scope: !44, inlinedAt: !45)
!44 = distinct !DISubprogram(name: "__shared_weak_count", scope: !21, file: !21, line: 170, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = distinct !DILocation(line: 262, column: 34, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "__shared_ptr_emplace<int, std::__1::allocator<Node>, 0>", scope: !21, file: !21, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = distinct !DILocation(line: 823, column: 51, scope: !38, inlinedAt: !39)
!48 = !DILocation(line: 172, column: 9, scope: !44, inlinedAt: !45)
!49 = !DILocation(line: 262, column: 115, scope: !46, inlinedAt: !47)
!50 = !{!51, !51, i64 0}
!51 = !{!"vtable pointer", !52, i64 0}
!52 = !{!"Simple C++ TBAA"}
!53 = !DILocation(line: 270, column: 62, scope: !54, inlinedAt: !55)
!54 = distinct !DISubprogram(name: "__get_elem", scope: !21, file: !21, line: 270, type: !9, scopeLine: 270, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = distinct !DILocation(line: 265, column: 50, scope: !46, inlinedAt: !47)
!56 = !DILocation(line: 9, column: 26, scope: !57, inlinedAt: !58)
!57 = distinct !DISubprogram(name: "Node", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = distinct !DILocation(line: 173, column: 24, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "construct<Node, int>", scope: !30, file: !30, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 296, column: 9, scope: !61, inlinedAt: !62)
!61 = distinct !DISubprogram(name: "construct<Node, int, void>", scope: !33, file: !33, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = distinct !DILocation(line: 265, column: 5, scope: !46, inlinedAt: !47)
!63 = !{!64, !65, i64 0}
!64 = !{!"_ZTS4Node", !65, i64 0, !67, i64 8, !69, i64 24}
!65 = !{!"int", !66, i64 0}
!66 = !{!"omnipotent char", !52, i64 0}
!67 = !{!"_ZTSNSt3__110shared_ptrI4NodeEE", !68, i64 0, !68, i64 8}
!68 = !{!"any pointer", !66, i64 0}
!69 = !{!"_ZTSNSt3__18weak_ptrI4NodeEE", !68, i64 0, !68, i64 8}
!70 = !DILocation(line: 9, column: 12, scope: !57, inlinedAt: !58)
!71 = !DILocation(line: 1362, column: 81, scope: !72, inlinedAt: !73)
!72 = distinct !DISubprogram(name: "weak_ptr", scope: !21, file: !21, line: 1362, type: !9, scopeLine: 1362, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = distinct !DILocation(line: 9, column: 12, scope: !57, inlinedAt: !58)
!74 = !DILocation(line: 764, column: 18, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "__create_with_control_block<Node, std::__1::__shared_ptr_emplace<Node, std::__1::allocator<Node> > >", scope: !21, file: !21, line: 762, type: !9, scopeLine: 762, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = distinct !DILocation(line: 825, column: 10, scope: !38, inlinedAt: !39)
!77 = !{!67, !68, i64 0}
!78 = !{!79, !17, !13}
!79 = distinct !{!79, !80, !"_ZNSt3__110shared_ptrI4NodeE27__create_with_control_blockB8ne180100IS1_NS_20__shared_ptr_emplaceIS1_NS_9allocatorIS1_EEEEEES2_PT_PT0_: argument 0"}
!80 = distinct !{!80, !"_ZNSt3__110shared_ptrI4NodeE27__create_with_control_blockB8ne180100IS1_NS_20__shared_ptr_emplaceIS1_NS_9allocatorIS1_EEEEEES2_PT_PT0_"}
!81 = !DILocation(line: 765, column: 9, scope: !75, inlinedAt: !76)
!82 = !DILocation(line: 765, column: 18, scope: !75, inlinedAt: !76)
!83 = !{!67, !68, i64 8}
!84 = !DILocation(line: 565, column: 71, scope: !85, inlinedAt: !86)
!85 = distinct !DISubprogram(name: "shared_ptr", scope: !21, file: !21, line: 565, type: !9, scopeLine: 565, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = distinct !DILocation(line: 13, column: 65, scope: !8)
!87 = !DILocation(line: 565, column: 91, scope: !85, inlinedAt: !86)
!88 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !90)
!89 = distinct !DISubprogram(name: "__libcpp_atomic_refcount_increment<long>", scope: !21, file: !21, line: 99, type: !9, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = distinct !DILocation(line: 154, column: 57, scope: !91, inlinedAt: !92)
!91 = distinct !DISubprogram(name: "__add_shared", scope: !21, file: !21, line: 154, type: !9, scopeLine: 154, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = distinct !DILocation(line: 183, column: 73, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "__add_shared", scope: !21, file: !21, line: 183, type: !9, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 567, column: 17, scope: !85, inlinedAt: !86)
!95 = !DILocation(line: 14, column: 21, scope: !8)
!96 = !DILocation(line: 14, column: 3, scope: !8)
!97 = !DILocation(line: 565, column: 82, scope: !85, inlinedAt: !98)
!98 = distinct !DILocation(line: 21, column: 17, scope: !8)
!99 = !DILocation(line: 565, column: 104, scope: !85, inlinedAt: !98)
!100 = !DILocation(line: 566, column: 9, scope: !85, inlinedAt: !98)
!101 = !DILocation(line: 154, column: 92, scope: !91, inlinedAt: !102)
!102 = distinct !DILocation(line: 183, column: 73, scope: !93, inlinedAt: !103)
!103 = distinct !DILocation(line: 567, column: 17, scope: !85, inlinedAt: !98)
!104 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !105)
!105 = distinct !DILocation(line: 154, column: 57, scope: !91, inlinedAt: !102)
!106 = !DILocation(line: 567, column: 7, scope: !85, inlinedAt: !98)
!107 = !DILocation(line: 733, column: 81, scope: !108, inlinedAt: !109)
!108 = distinct !DISubprogram(name: "operator bool", scope: !21, file: !21, line: 733, type: !9, scopeLine: 733, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!109 = distinct !DILocation(line: 21, column: 22, scope: !8)
!110 = !DILocation(line: 21, column: 3, scope: !8)
!111 = !DILocation(line: 271, column: 10, scope: !24, inlinedAt: !112)
!112 = distinct !DILocation(line: 295, column: 10, scope: !27, inlinedAt: !113)
!113 = distinct !DILocation(line: 125, column: 32, scope: !29, inlinedAt: !114)
!114 = distinct !DILocation(line: 269, column: 16, scope: !32, inlinedAt: !115)
!115 = distinct !DILocation(line: 56, column: 16, scope: !35, inlinedAt: !116)
!116 = distinct !DILocation(line: 822, column: 46, scope: !117, inlinedAt: !118)
!117 = distinct !DISubprogram(name: "allocate_shared<Node, std::__1::allocator<Node>, int &, void>", scope: !21, file: !21, line: 819, type: !9, scopeLine: 819, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!118 = distinct !DILocation(line: 831, column: 10, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "make_shared<Node, int &, void>", scope: !21, file: !21, line: 830, type: !9, scopeLine: 830, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = distinct !DILocation(line: 15, column: 15, scope: !8)
!121 = !DILocation(line: 148, column: 78, scope: !42, inlinedAt: !122)
!122 = distinct !DILocation(line: 171, column: 9, scope: !44, inlinedAt: !123)
!123 = distinct !DILocation(line: 262, column: 34, scope: !124, inlinedAt: !125)
!124 = distinct !DISubprogram(name: "__shared_ptr_emplace<int &, std::__1::allocator<Node>, 0>", scope: !21, file: !21, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!125 = distinct !DILocation(line: 823, column: 51, scope: !117, inlinedAt: !118)
!126 = !DILocation(line: 172, column: 9, scope: !44, inlinedAt: !123)
!127 = !{!128, !130}
!128 = distinct !{!128, !129, !"_ZNSt3__115allocate_sharedB8ne180100I4NodeNS_9allocatorIS1_EEJRiEvEENS_10shared_ptrIT_EERKT0_DpOT1_: argument 0"}
!129 = distinct !{!129, !"_ZNSt3__115allocate_sharedB8ne180100I4NodeNS_9allocatorIS1_EEJRiEvEENS_10shared_ptrIT_EERKT0_DpOT1_"}
!130 = distinct !{!130, !131, !"_ZNSt3__111make_sharedB8ne180100I4NodeJRiEvEENS_10shared_ptrIT_EEDpOT0_: argument 0"}
!131 = distinct !{!131, !"_ZNSt3__111make_sharedB8ne180100I4NodeJRiEvEENS_10shared_ptrIT_EEDpOT0_"}
!132 = !DILocation(line: 262, column: 115, scope: !124, inlinedAt: !125)
!133 = !DILocation(line: 270, column: 62, scope: !54, inlinedAt: !134)
!134 = distinct !DILocation(line: 265, column: 50, scope: !124, inlinedAt: !125)
!135 = !DILocation(line: 9, column: 26, scope: !57, inlinedAt: !136)
!136 = distinct !DILocation(line: 173, column: 24, scope: !137, inlinedAt: !138)
!137 = distinct !DISubprogram(name: "construct<Node, int &>", scope: !30, file: !30, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = distinct !DILocation(line: 296, column: 9, scope: !139, inlinedAt: !140)
!139 = distinct !DISubprogram(name: "construct<Node, int &, void>", scope: !33, file: !33, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!140 = distinct !DILocation(line: 265, column: 5, scope: !124, inlinedAt: !125)
!141 = !DILocation(line: 9, column: 12, scope: !57, inlinedAt: !136)
!142 = !DILocation(line: 1362, column: 81, scope: !72, inlinedAt: !143)
!143 = distinct !DILocation(line: 9, column: 12, scope: !57, inlinedAt: !136)
!144 = !DILocation(line: 16, column: 9, scope: !8)
!145 = !DILocation(line: 1372, column: 83, scope: !146, inlinedAt: !147)
!146 = distinct !DISubprogram(name: "weak_ptr<Node, 0>", scope: !21, file: !21, line: 1372, type: !9, scopeLine: 1372, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = distinct !DILocation(line: 1433, column: 3, scope: !148, inlinedAt: !149)
!148 = distinct !DISubprogram(name: "operator=<Node, 0>", scope: !21, file: !21, line: 1432, type: !9, scopeLine: 1432, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = distinct !DILocation(line: 16, column: 14, scope: !8)
!150 = !DILocation(line: 1372, column: 105, scope: !146, inlinedAt: !147)
!151 = !DILocation(line: 1373, column: 7, scope: !146, inlinedAt: !147)
!152 = !DILocation(line: 44, column: 7, scope: !153, inlinedAt: !155)
!153 = distinct !DISubprogram(name: "swap<Node *>", scope: !154, file: !154, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!154 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!155 = distinct !DILocation(line: 1439, column: 3, scope: !156, inlinedAt: !157)
!156 = distinct !DISubprogram(name: "swap", scope: !21, file: !21, line: 1438, type: !9, scopeLine: 1438, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!157 = distinct !DILocation(line: 1433, column: 17, scope: !148, inlinedAt: !149)
!158 = !{!68, !68, i64 0}
!159 = !DILocation(line: 1440, column: 27, scope: !156, inlinedAt: !157)
!160 = !DILocation(line: 44, column: 7, scope: !161, inlinedAt: !162)
!161 = distinct !DISubprogram(name: "swap<std::__1::__shared_weak_count *>", scope: !154, file: !154, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = distinct !DILocation(line: 1440, column: 3, scope: !156, inlinedAt: !157)
!163 = !DILocation(line: 1400, column: 7, scope: !164, inlinedAt: !165)
!164 = distinct !DISubprogram(name: "~weak_ptr", scope: !21, file: !21, line: 1399, type: !9, scopeLine: 1399, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!165 = distinct !DILocation(line: 1433, column: 3, scope: !148, inlinedAt: !149)
!166 = !DILocation(line: 184, column: 90, scope: !167, inlinedAt: !168)
!167 = distinct !DISubprogram(name: "__add_weak", scope: !21, file: !21, line: 184, type: !9, scopeLine: 184, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!168 = distinct !DILocation(line: 1374, column: 15, scope: !146, inlinedAt: !147)
!169 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !170)
!170 = distinct !DILocation(line: 184, column: 55, scope: !167, inlinedAt: !168)
!171 = !DILocation(line: 43, column: 9, scope: !161, inlinedAt: !162)
!172 = !DILocation(line: 1401, column: 15, scope: !164, inlinedAt: !165)
!173 = !DILocation(line: 1401, column: 5, scope: !164, inlinedAt: !165)
!174 = !DILocation(line: 17, column: 10, scope: !8)
!175 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !176)
!176 = distinct !DILocation(line: 154, column: 57, scope: !91, inlinedAt: !177)
!177 = distinct !DILocation(line: 183, column: 73, scope: !93, inlinedAt: !178)
!178 = distinct !DILocation(line: 567, column: 17, scope: !85, inlinedAt: !179)
!179 = distinct !DILocation(line: 652, column: 5, scope: !180, inlinedAt: !181)
!180 = distinct !DISubprogram(name: "operator=", scope: !21, file: !21, line: 651, type: !9, scopeLine: 651, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!181 = distinct !DILocation(line: 17, column: 15, scope: !8)
!182 = !DILocation(line: 44, column: 7, scope: !153, inlinedAt: !183)
!183 = distinct !DILocation(line: 694, column: 5, scope: !184, inlinedAt: !185)
!184 = distinct !DISubprogram(name: "swap", scope: !21, file: !21, line: 693, type: !9, scopeLine: 693, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!185 = distinct !DILocation(line: 652, column: 21, scope: !180, inlinedAt: !181)
!186 = !DILocation(line: 695, column: 29, scope: !184, inlinedAt: !185)
!187 = !DILocation(line: 43, column: 9, scope: !161, inlinedAt: !188)
!188 = distinct !DILocation(line: 695, column: 5, scope: !184, inlinedAt: !185)
!189 = !DILocation(line: 44, column: 7, scope: !161, inlinedAt: !188)
!190 = !DILocation(line: 647, column: 9, scope: !191, inlinedAt: !192)
!191 = distinct !DISubprogram(name: "~shared_ptr", scope: !21, file: !21, line: 646, type: !9, scopeLine: 646, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!192 = distinct !DILocation(line: 652, column: 5, scope: !180, inlinedAt: !181)
!193 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !195)
!194 = distinct !DISubprogram(name: "__release_shared", scope: !21, file: !21, line: 155, type: !9, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!195 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !197)
!196 = distinct !DISubprogram(name: "__release_shared", scope: !21, file: !21, line: 185, type: !9, scopeLine: 185, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!197 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !192)
!198 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !200)
!199 = distinct !DISubprogram(name: "__libcpp_atomic_refcount_decrement<long>", scope: !21, file: !21, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!200 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !195)
!201 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !195)
!202 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !195)
!203 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !195)
!204 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !197)
!205 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !206)
!206 = distinct !DILocation(line: 154, column: 57, scope: !91, inlinedAt: !207)
!207 = distinct !DILocation(line: 183, column: 73, scope: !93, inlinedAt: !208)
!208 = distinct !DILocation(line: 567, column: 17, scope: !85, inlinedAt: !209)
!209 = distinct !DILocation(line: 652, column: 5, scope: !180, inlinedAt: !210)
!210 = distinct !DILocation(line: 18, column: 9, scope: !8)
!211 = !DILocation(line: 44, column: 7, scope: !153, inlinedAt: !212)
!212 = distinct !DILocation(line: 694, column: 5, scope: !184, inlinedAt: !213)
!213 = distinct !DILocation(line: 652, column: 21, scope: !180, inlinedAt: !210)
!214 = !DILocation(line: 43, column: 9, scope: !161, inlinedAt: !215)
!215 = distinct !DILocation(line: 695, column: 5, scope: !184, inlinedAt: !213)
!216 = !DILocation(line: 44, column: 7, scope: !161, inlinedAt: !215)
!217 = !DILocation(line: 647, column: 9, scope: !191, inlinedAt: !218)
!218 = distinct !DILocation(line: 652, column: 5, scope: !180, inlinedAt: !210)
!219 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !220)
!220 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !221)
!221 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !218)
!222 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !223)
!223 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !220)
!224 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !220)
!225 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !220)
!226 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !220)
!227 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !221)
!228 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !229)
!229 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !230)
!230 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !231)
!231 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !232)
!232 = distinct !DILocation(line: 19, column: 3, scope: !8)
!233 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !230)
!234 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !230)
!235 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !230)
!236 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !231)
!237 = !DILocation(line: 14, column: 26, scope: !8)
!238 = distinct !{!238, !96, !239, !240}
!239 = !DILocation(line: 19, column: 3, scope: !8)
!240 = !{!"llvm.loop.mustprogress"}
!241 = !DILocation(line: 23, column: 1, scope: !8)
!242 = !DILocation(line: 21, scope: !8)
!243 = !DILocation(line: 0, scope: !8)
!244 = !DILocation(line: 647, column: 9, scope: !191, inlinedAt: !245)
!245 = distinct !DILocation(line: 21, column: 3, scope: !8)
!246 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !247)
!247 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !248)
!248 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !245)
!249 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !250)
!250 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !247)
!251 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !247)
!252 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !247)
!253 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !247)
!254 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !248)
!255 = !DILocation(line: 647, column: 9, scope: !191, inlinedAt: !256)
!256 = distinct !DILocation(line: 23, column: 1, scope: !8)
!257 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !258)
!258 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !259)
!259 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !256)
!260 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !261)
!261 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !258)
!262 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !258)
!263 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !258)
!264 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !258)
!265 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !259)
!266 = !DILocation(line: 647, column: 9, scope: !191, inlinedAt: !267)
!267 = distinct !DILocation(line: 23, column: 1, scope: !8)
!268 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !269)
!269 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !270)
!270 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !267)
!271 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !272)
!272 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !269)
!273 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !269)
!274 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !269)
!275 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !269)
!276 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !270)
!277 = !DILocation(line: 21, column: 53, scope: !8)
!278 = !DILocation(line: 21, column: 47, scope: !8)
!279 = !DILocation(line: 21, column: 32, scope: !8)
!280 = !DILocation(line: 1456, column: 18, scope: !281, inlinedAt: !282)
!281 = distinct !DISubprogram(name: "lock", scope: !21, file: !21, line: 1454, type: !9, scopeLine: 1454, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!282 = distinct !DILocation(line: 21, column: 37, scope: !8)
!283 = !{!69, !68, i64 8}
!284 = !{!285}
!285 = distinct !{!285, !286, !"_ZNKSt3__18weak_ptrI4NodeE4lockEv: argument 0"}
!286 = distinct !{!286, !"_ZNKSt3__18weak_ptrI4NodeE4lockEv"}
!287 = !DILocation(line: 1456, column: 39, scope: !281, inlinedAt: !282)
!288 = !DILocation(line: 1457, column: 7, scope: !281, inlinedAt: !282)
!289 = !DILocation(line: 1458, column: 18, scope: !281, inlinedAt: !282)
!290 = !{!69, !68, i64 0}
!291 = !DILocation(line: 1458, column: 5, scope: !281, inlinedAt: !282)
!292 = !DILocation(line: 0, scope: !281, inlinedAt: !282)
!293 = !DILocation(line: 647, column: 9, scope: !191, inlinedAt: !294)
!294 = distinct !DILocation(line: 663, column: 5, scope: !295, inlinedAt: !296)
!295 = distinct !DISubprogram(name: "operator=", scope: !21, file: !21, line: 662, type: !9, scopeLine: 662, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!296 = distinct !DILocation(line: 21, column: 27, scope: !8)
!297 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !298)
!298 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !299)
!299 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !294)
!300 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !301)
!301 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !298)
!302 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !298)
!303 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !298)
!304 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !298)
!305 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !299)
!306 = distinct !{!306, !110, !277, !240}
!307 = !DILocation(line: 647, column: 9, scope: !191)
!308 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !309)
!309 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !310)
!310 = distinct !DILocation(line: 648, column: 17, scope: !191)
!311 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !312)
!312 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !309)
!313 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !309)
!314 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !309)
!315 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !309)
!316 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !310)
!317 = !DILocation(line: 649, column: 3, scope: !191)
!318 = distinct !DISubprogram(name: "smart_use_count", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!319 = !DILocation(line: 271, column: 10, scope: !24, inlinedAt: !320)
!320 = distinct !DILocation(line: 295, column: 10, scope: !27, inlinedAt: !321)
!321 = distinct !DILocation(line: 125, column: 32, scope: !322, inlinedAt: !323)
!322 = distinct !DISubprogram(name: "allocate", scope: !30, file: !30, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!323 = distinct !DILocation(line: 269, column: 16, scope: !324, inlinedAt: !325)
!324 = distinct !DISubprogram(name: "allocate", scope: !33, file: !33, line: 268, type: !9, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!325 = distinct !DILocation(line: 56, column: 16, scope: !326, inlinedAt: !327)
!326 = distinct !DISubprogram(name: "__allocation_guard<std::__1::allocator<int> >", scope: !36, file: !36, line: 53, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!327 = distinct !DILocation(line: 822, column: 46, scope: !328, inlinedAt: !329)
!328 = distinct !DISubprogram(name: "allocate_shared<int, std::__1::allocator<int>, int, void>", scope: !21, file: !21, line: 819, type: !9, scopeLine: 819, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!329 = distinct !DILocation(line: 831, column: 10, scope: !330, inlinedAt: !331)
!330 = distinct !DISubprogram(name: "make_shared<int, int, void>", scope: !21, file: !21, line: 830, type: !9, scopeLine: 830, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!331 = distinct !DILocation(line: 26, column: 12, scope: !318)
!332 = !{!333, !335}
!333 = distinct !{!333, !334, !"_ZNSt3__115allocate_sharedB8ne180100IiNS_9allocatorIiEEJiEvEENS_10shared_ptrIT_EERKT0_DpOT1_: argument 0"}
!334 = distinct !{!334, !"_ZNSt3__115allocate_sharedB8ne180100IiNS_9allocatorIiEEJiEvEENS_10shared_ptrIT_EERKT0_DpOT1_"}
!335 = distinct !{!335, !336, !"_ZNSt3__111make_sharedB8ne180100IiJiEvEENS_10shared_ptrIT_EEDpOT0_: argument 0"}
!336 = distinct !{!336, !"_ZNSt3__111make_sharedB8ne180100IiJiEvEENS_10shared_ptrIT_EEDpOT0_"}
!337 = !DILocation(line: 148, column: 78, scope: !42, inlinedAt: !338)
!338 = distinct !DILocation(line: 171, column: 9, scope: !44, inlinedAt: !339)
!339 = distinct !DILocation(line: 262, column: 34, scope: !340, inlinedAt: !341)
!340 = distinct !DISubprogram(name: "__shared_ptr_emplace<int, std::__1::allocator<int>, 0>", scope: !21, file: !21, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!341 = distinct !DILocation(line: 823, column: 51, scope: !328, inlinedAt: !329)
!342 = !DILocation(line: 172, column: 9, scope: !44, inlinedAt: !339)
!343 = !DILocation(line: 262, column: 115, scope: !340, inlinedAt: !341)
!344 = !DILocation(line: 270, column: 62, scope: !345, inlinedAt: !346)
!345 = distinct !DISubprogram(name: "__get_elem", scope: !21, file: !21, line: 270, type: !9, scopeLine: 270, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!346 = distinct !DILocation(line: 265, column: 50, scope: !340, inlinedAt: !341)
!347 = !DILocation(line: 173, column: 5, scope: !348, inlinedAt: !349)
!348 = distinct !DISubprogram(name: "construct<int, int>", scope: !30, file: !30, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!349 = distinct !DILocation(line: 296, column: 9, scope: !350, inlinedAt: !351)
!350 = distinct !DISubprogram(name: "construct<int, int, void>", scope: !33, file: !33, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!351 = distinct !DILocation(line: 265, column: 5, scope: !340, inlinedAt: !341)
!352 = !{!65, !65, i64 0}
!353 = !DILocation(line: 184, column: 90, scope: !167, inlinedAt: !354)
!354 = distinct !DILocation(line: 1374, column: 15, scope: !355, inlinedAt: !356)
!355 = distinct !DISubprogram(name: "weak_ptr<int, 0>", scope: !21, file: !21, line: 1372, type: !9, scopeLine: 1372, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!356 = distinct !DILocation(line: 27, column: 26, scope: !318)
!357 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !358)
!358 = distinct !DILocation(line: 184, column: 55, scope: !167, inlinedAt: !354)
!359 = !DILocation(line: 82, column: 10, scope: !360, inlinedAt: !361)
!360 = distinct !DISubprogram(name: "__libcpp_relaxed_load<long>", scope: !21, file: !21, line: 79, type: !9, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!361 = distinct !DILocation(line: 163, column: 67, scope: !362, inlinedAt: !363)
!362 = distinct !DISubprogram(name: "use_count", scope: !21, file: !21, line: 163, type: !9, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!363 = distinct !DILocation(line: 191, column: 83, scope: !364, inlinedAt: !365)
!364 = distinct !DISubprogram(name: "use_count", scope: !21, file: !21, line: 191, type: !9, scopeLine: 191, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!365 = distinct !DILocation(line: 727, column: 88, scope: !366, inlinedAt: !367)
!366 = distinct !DISubprogram(name: "use_count", scope: !21, file: !21, line: 727, type: !9, scopeLine: 727, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!367 = distinct !DILocation(line: 28, column: 15, scope: !318)
!368 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !369)
!369 = distinct !DILocation(line: 154, column: 57, scope: !91, inlinedAt: !370)
!370 = distinct !DILocation(line: 183, column: 73, scope: !93, inlinedAt: !371)
!371 = distinct !DILocation(line: 567, column: 17, scope: !372, inlinedAt: !373)
!372 = distinct !DISubprogram(name: "shared_ptr", scope: !21, file: !21, line: 565, type: !9, scopeLine: 565, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!373 = distinct !DILocation(line: 29, column: 14, scope: !318)
!374 = !DILocation(line: 82, column: 10, scope: !360, inlinedAt: !375)
!375 = distinct !DILocation(line: 163, column: 67, scope: !362, inlinedAt: !376)
!376 = distinct !DILocation(line: 191, column: 83, scope: !364, inlinedAt: !377)
!377 = distinct !DILocation(line: 727, column: 88, scope: !366, inlinedAt: !378)
!378 = distinct !DILocation(line: 29, column: 25, scope: !318)
!379 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !380)
!380 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !381)
!381 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !382)
!382 = distinct !DILocation(line: 648, column: 17, scope: !383, inlinedAt: !384)
!383 = distinct !DISubprogram(name: "~shared_ptr", scope: !21, file: !21, line: 646, type: !9, scopeLine: 646, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!384 = distinct !DILocation(line: 29, column: 38, scope: !318)
!385 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !381)
!386 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !381)
!387 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !381)
!388 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !382)
!389 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !390)
!390 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !391)
!391 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !392)
!392 = distinct !DILocation(line: 648, column: 17, scope: !383, inlinedAt: !393)
!393 = distinct !DILocation(line: 698, column: 50, scope: !394, inlinedAt: !395)
!394 = distinct !DISubprogram(name: "reset", scope: !21, file: !21, line: 698, type: !9, scopeLine: 698, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!395 = distinct !DILocation(line: 30, column: 5, scope: !318)
!396 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !391)
!397 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !391)
!398 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !391)
!399 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !392)
!400 = !DILocation(line: 82, column: 10, scope: !360, inlinedAt: !401)
!401 = distinct !DILocation(line: 163, column: 67, scope: !362, inlinedAt: !402)
!402 = distinct !DILocation(line: 191, column: 83, scope: !364, inlinedAt: !403)
!403 = distinct !DILocation(line: 1339, column: 98, scope: !404, inlinedAt: !405)
!404 = distinct !DISubprogram(name: "expired", scope: !21, file: !21, line: 1339, type: !9, scopeLine: 1339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!405 = distinct !DILocation(line: 31, column: 18, scope: !318)
!406 = !DILocation(line: 1339, column: 110, scope: !404, inlinedAt: !405)
!407 = !DILocation(line: 31, column: 16, scope: !318)
!408 = !DILocation(line: 29, column: 20, scope: !318)
!409 = !DILocation(line: 31, column: 13, scope: !318)
!410 = !DILocation(line: 1401, column: 15, scope: !411, inlinedAt: !412)
!411 = distinct !DISubprogram(name: "~weak_ptr", scope: !21, file: !21, line: 1399, type: !9, scopeLine: 1399, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!412 = distinct !DILocation(line: 32, column: 1, scope: !318)
!413 = !DILocation(line: 32, column: 1, scope: !318)
!414 = !DILocation(line: 647, column: 9, scope: !383)
!415 = !{!416, !68, i64 8}
!416 = !{!"_ZTSNSt3__110shared_ptrIiEE", !68, i64 0, !68, i64 8}
!417 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !418)
!418 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !419)
!419 = distinct !DILocation(line: 648, column: 17, scope: !383)
!420 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !421)
!421 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !418)
!422 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !418)
!423 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !418)
!424 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !418)
!425 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !419)
!426 = !DILocation(line: 649, column: 3, scope: !383)
!427 = distinct !DISubprogram(name: "smart_file_deleter", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!428 = !DILocation(line: 37, column: 44, scope: !427)
!429 = !DILocation(line: 265, column: 9, scope: !430, inlinedAt: !432)
!430 = distinct !DISubprogram(name: "reset", scope: !431, file: !431, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!431 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/unique_ptr.h", directory: "")
!432 = distinct !DILocation(line: 236, column: 71, scope: !433, inlinedAt: !434)
!433 = distinct !DISubprogram(name: "~unique_ptr", scope: !431, file: !431, line: 236, type: !9, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!434 = distinct !DILocation(line: 39, column: 1, scope: !427)
!435 = !DILocation(line: 34, column: 75, scope: !436, inlinedAt: !437)
!436 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!437 = distinct !DILocation(line: 266, column: 7, scope: !430, inlinedAt: !432)
!438 = !DILocation(line: 266, column: 7, scope: !430, inlinedAt: !432)
!439 = !DILocation(line: 253, column: 27, scope: !440, inlinedAt: !441)
!440 = distinct !DISubprogram(name: "operator bool", scope: !431, file: !431, line: 252, type: !9, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!441 = distinct !DILocation(line: 38, column: 28, scope: !427)
!442 = !DILocation(line: 39, column: 1, scope: !427)
!443 = distinct !DISubprogram(name: "smart_unique_array", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!444 = !DILocation(line: 42, column: 63, scope: !443)
!445 = !DILocation(line: 604, column: 26, scope: !446, inlinedAt: !447)
!446 = distinct !DISubprogram(name: "make_unique<int[]>", scope: !431, file: !431, line: 602, type: !9, scopeLine: 602, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!447 = distinct !DILocation(line: 42, column: 14, scope: !443)
!448 = !{!449}
!449 = distinct !{!449, !450, !"_ZNSt3__111make_uniqueB8ne180100IA_iEENS_11__unique_ifIT_E28__unique_array_unknown_boundEm: argument 0"}
!450 = distinct !{!450, !"_ZNSt3__111make_uniqueB8ne180100IA_iEENS_11__unique_ifIT_E28__unique_array_unknown_boundEm"}
!451 = !DILocation(line: 43, column: 21, scope: !443)
!452 = !DILocation(line: 43, column: 3, scope: !443)
!453 = !DILocation(line: 43, column: 26, scope: !443)
!454 = !DILocation(line: 43, column: 42, scope: !443)
!455 = !DILocation(line: 414, column: 12, scope: !456, inlinedAt: !457)
!456 = distinct !DISubprogram(name: "operator[]", scope: !431, file: !431, line: 413, type: !9, scopeLine: 413, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!457 = distinct !DILocation(line: 43, column: 31, scope: !443)
!458 = !DILocation(line: 43, column: 38, scope: !443)
!459 = distinct !{!459, !452, !460, !240, !461, !462}
!460 = !DILocation(line: 43, column: 44, scope: !443)
!461 = !{!"llvm.loop.isvectorized", i32 1}
!462 = !{!"llvm.loop.unroll.runtime.disable"}
!463 = !DILocation(line: 45, column: 3, scope: !443)
!464 = !DILocation(line: 45, column: 21, scope: !443)
!465 = !DILocation(line: 45, column: 26, scope: !443)
!466 = !DILocation(line: 414, column: 12, scope: !456, inlinedAt: !467)
!467 = distinct !DILocation(line: 45, column: 36, scope: !443)
!468 = !DILocation(line: 45, column: 36, scope: !443)
!469 = !DILocation(line: 45, column: 33, scope: !443)
!470 = distinct !{!470, !463, !471, !240, !461, !462}
!471 = !DILocation(line: 45, column: 41, scope: !443)
!472 = distinct !{!472, !452, !460, !240, !462, !461}
!473 = !DILocation(line: 0, scope: !443)
!474 = !DILocation(line: 91, column: 5, scope: !475, inlinedAt: !476)
!475 = distinct !DISubprogram(name: "operator()<int>", scope: !431, file: !431, line: 89, type: !9, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!476 = distinct !DILocation(line: 445, column: 7, scope: !477, inlinedAt: !478)
!477 = distinct !DISubprogram(name: "reset", scope: !431, file: !431, line: 441, type: !9, scopeLine: 441, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!478 = distinct !DILocation(line: 406, column: 71, scope: !479, inlinedAt: !480)
!479 = distinct !DISubprogram(name: "~unique_ptr", scope: !431, file: !431, line: 406, type: !9, scopeLine: 406, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!480 = distinct !DILocation(line: 47, column: 1, scope: !443)
!481 = !DILocation(line: 47, column: 1, scope: !443)
!482 = distinct !{!482, !463, !471, !240, !462, !461}
!483 = distinct !DISubprogram(name: "smart_shared_lambda_deleter", scope: !1, file: !1, line: 49, type: !9, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!484 = !DILocation(line: 51, column: 5, scope: !483)
!485 = !DILocation(line: 51, column: 28, scope: !483)
!486 = !DILocation(line: 452, column: 57, scope: !487, inlinedAt: !488)
!487 = distinct !DISubprogram(name: "shared_ptr<int, (lambda at s16_smart_pointers.cpp:51:40), void>", scope: !21, file: !21, line: 452, type: !9, scopeLine: 452, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!488 = distinct !DILocation(line: 51, column: 26, scope: !483)
!489 = !{!416, !68, i64 0}
!490 = !DILocation(line: 459, column: 18, scope: !487, inlinedAt: !488)
!491 = !DILocation(line: 470, column: 3, scope: !487, inlinedAt: !488)
!492 = !DILocation(line: 465, column: 5, scope: !487, inlinedAt: !488)
!493 = !DILocation(line: 51, column: 60, scope: !494, inlinedAt: !495)
!494 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!495 = distinct !DILocation(line: 466, column: 7, scope: !487, inlinedAt: !488)
!496 = !DILocation(line: 51, column: 72, scope: !494, inlinedAt: !495)
!497 = !DILocation(line: 467, column: 7, scope: !487, inlinedAt: !488)
!498 = !DILocation(line: 468, column: 5, scope: !487, inlinedAt: !488)
!499 = !DILocation(line: 0, scope: !483)
!500 = !DILocation(line: 148, column: 78, scope: !42, inlinedAt: !501)
!501 = distinct !DILocation(line: 171, column: 9, scope: !44, inlinedAt: !502)
!502 = distinct !DILocation(line: 205, column: 25, scope: !503, inlinedAt: !504)
!503 = distinct !DISubprogram(name: "__shared_ptr_pointer", scope: !21, file: !21, line: 205, type: !9, scopeLine: 206, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!504 = distinct !DILocation(line: 459, column: 22, scope: !487, inlinedAt: !488)
!505 = !DILocation(line: 172, column: 9, scope: !44, inlinedAt: !502)
!506 = !DILocation(line: 206, column: 83, scope: !503, inlinedAt: !504)
!507 = !DILocation(line: 119, column: 42, scope: !508, inlinedAt: !510)
!508 = distinct !DISubprogram(name: "__compressed_pair<int *&, (lambda at s16_smart_pointers.cpp:51:40)>", scope: !509, file: !509, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!509 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!510 = distinct !DILocation(line: 206, column: 17, scope: !503, inlinedAt: !504)
!511 = !DILocation(line: 206, column: 9, scope: !503, inlinedAt: !504)
!512 = !DILocation(line: 54, column: 9, scope: !513, inlinedAt: !514)
!513 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::__compressed_pair<int *, (lambda at s16_smart_pointers.cpp:51:40)>, void>", scope: !509, file: !509, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!514 = distinct !DILocation(line: 119, column: 9, scope: !515, inlinedAt: !516)
!515 = distinct !DISubprogram(name: "__compressed_pair<std::__1::__compressed_pair<int *, (lambda at s16_smart_pointers.cpp:51:40)>, std::__1::allocator<int> >", scope: !509, file: !509, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!516 = distinct !DILocation(line: 206, column: 9, scope: !503, inlinedAt: !504)
!517 = !DILocation(line: 459, column: 7, scope: !487, inlinedAt: !488)
!518 = !DILocation(line: 459, column: 16, scope: !487, inlinedAt: !488)
!519 = !DILocation(line: 52, column: 5, scope: !483)
!520 = !DILocation(line: 727, column: 11, scope: !521, inlinedAt: !523)
!521 = distinct !DISubprogram(name: "vector", scope: !522, file: !522, line: 1141, type: !9, scopeLine: 1141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!522 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!523 = distinct !DILocation(line: 52, column: 39, scope: !483)
!524 = !DILocation(line: 1142, column: 3, scope: !521, inlinedAt: !523)
!525 = !DILocation(line: 69, column: 9, scope: !526, inlinedAt: !528)
!526 = distinct !DISubprogram(name: "__exception_guard_exceptions", scope: !527, file: !527, line: 68, type: !9, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!527 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/exception_guard.h", directory: "")
!528 = distinct !DILocation(line: 137, column: 10, scope: !529, inlinedAt: !530)
!529 = distinct !DISubprogram(name: "__make_exception_guard<std::__1::vector<std::__1::shared_ptr<int>, std::__1::allocator<std::__1::shared_ptr<int> > >::__destroy_vector>", scope: !527, file: !527, line: 136, type: !9, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!530 = distinct !DILocation(line: 1142, column: 18, scope: !521, inlinedAt: !523)
!531 = !{i64 0, i64 8, !158}
!532 = !{!533}
!533 = distinct !{!533, !534, !"_ZNSt3__122__make_exception_guardB8ne180100INS_6vectorINS_10shared_ptrIiEENS_9allocatorIS3_EEE16__destroy_vectorEEENS_28__exception_guard_exceptionsIT_EES9_: argument 0"}
!534 = distinct !{!534, !"_ZNSt3__122__make_exception_guardB8ne180100INS_6vectorINS_10shared_ptrIiEENS_9allocatorIS3_EEE16__destroy_vectorEEENS_28__exception_guard_exceptionsIT_EES9_"}
!535 = !DILocation(line: 69, column: 45, scope: !526, inlinedAt: !528)
!536 = !{!537, !539, i64 8}
!537 = !{!"_ZTSNSt3__128__exception_guard_exceptionsINS_6vectorINS_10shared_ptrIiEENS_9allocatorIS3_EEE16__destroy_vectorEEE", !538, i64 0, !539, i64 8}
!538 = !{!"_ZTSNSt3__16vectorINS_10shared_ptrIiEENS_9allocatorIS2_EEE16__destroy_vectorE", !68, i64 0}
!539 = !{!"bool", !66, i64 0}
!540 = !DILocation(line: 271, column: 10, scope: !24, inlinedAt: !541)
!541 = distinct !DILocation(line: 295, column: 10, scope: !27, inlinedAt: !542)
!542 = distinct !DILocation(line: 125, column: 32, scope: !543, inlinedAt: !544)
!543 = distinct !DISubprogram(name: "allocate", scope: !30, file: !30, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!544 = distinct !DILocation(line: 55, column: 19, scope: !545, inlinedAt: !547)
!545 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<std::__1::shared_ptr<int> > >", scope: !546, file: !546, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!546 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!547 = distinct !DILocation(line: 741, column: 25, scope: !548, inlinedAt: !549)
!548 = distinct !DISubprogram(name: "__vallocate", scope: !522, file: !522, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!549 = distinct !DILocation(line: 1144, column: 5, scope: !521, inlinedAt: !523)
!550 = !DILocation(line: 1148, column: 1, scope: !521, inlinedAt: !523)
!551 = !DILocation(line: 53, column: 3, scope: !483)
!552 = !DILocation(line: 728, column: 46, scope: !521, inlinedAt: !523)
!553 = !DILocation(line: 742, column: 23, scope: !548, inlinedAt: !549)
!554 = !{!555, !68, i64 0}
!555 = !{!"_ZTSNSt3__16vectorINS_10shared_ptrIiEENS_9allocatorIS2_EEEE", !68, i64 0, !68, i64 8, !556, i64 16}
!556 = !{!"_ZTSNSt3__117__compressed_pairIPNS_10shared_ptrIiEENS_9allocatorIS2_EEEE", !557, i64 0}
!557 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_10shared_ptrIiEELi0ELb0EEE", !68, i64 0}
!558 = !DILocation(line: 744, column: 34, scope: !548, inlinedAt: !549)
!559 = !DILocation(line: 744, column: 23, scope: !548, inlinedAt: !549)
!560 = !DILocation(line: 565, column: 71, scope: !372, inlinedAt: !561)
!561 = distinct !DILocation(line: 173, column: 24, scope: !562, inlinedAt: !563)
!562 = distinct !DISubprogram(name: "construct<std::__1::shared_ptr<int>, const std::__1::shared_ptr<int> &>", scope: !30, file: !30, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!563 = distinct !DILocation(line: 296, column: 9, scope: !564, inlinedAt: !565)
!564 = distinct !DISubprogram(name: "construct<std::__1::shared_ptr<int>, const std::__1::shared_ptr<int> &, void>", scope: !33, file: !33, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!565 = distinct !DILocation(line: 1073, column: 5, scope: !566, inlinedAt: !567)
!566 = distinct !DISubprogram(name: "__construct_at_end", scope: !522, file: !522, line: 1069, type: !9, scopeLine: 1069, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!567 = distinct !DILocation(line: 1145, column: 5, scope: !521, inlinedAt: !523)
!568 = !DILocation(line: 565, column: 91, scope: !372, inlinedAt: !561)
!569 = !DILocation(line: 101, column: 10, scope: !89, inlinedAt: !570)
!570 = distinct !DILocation(line: 154, column: 57, scope: !91, inlinedAt: !571)
!571 = distinct !DILocation(line: 183, column: 73, scope: !93, inlinedAt: !572)
!572 = distinct !DILocation(line: 567, column: 17, scope: !372, inlinedAt: !561)
!573 = !DILocation(line: 882, column: 19, scope: !574, inlinedAt: !575)
!574 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !522, file: !522, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!575 = distinct !DILocation(line: 1075, column: 1, scope: !566, inlinedAt: !567)
!576 = !{!555, !68, i64 8}
!577 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !578)
!578 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !579)
!579 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !580)
!580 = distinct !DILocation(line: 648, column: 17, scope: !383, inlinedAt: !581)
!581 = distinct !DILocation(line: 176, column: 87, scope: !582, inlinedAt: !583)
!582 = distinct !DISubprogram(name: "destroy", scope: !30, file: !30, line: 176, type: !9, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!583 = distinct !DILocation(line: 311, column: 9, scope: !584, inlinedAt: !585)
!584 = distinct !DISubprogram(name: "destroy<std::__1::shared_ptr<int>, void>", scope: !33, file: !33, line: 309, type: !9, scopeLine: 309, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!585 = distinct !DILocation(line: 926, column: 7, scope: !586, inlinedAt: !587)
!586 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !522, file: !522, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!587 = distinct !DILocation(line: 920, column: 5, scope: !588, inlinedAt: !589)
!588 = distinct !DISubprogram(name: "__clear", scope: !522, file: !522, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!589 = distinct !DILocation(line: 490, column: 16, scope: !590, inlinedAt: !591)
!590 = distinct !DISubprogram(name: "operator()", scope: !522, file: !522, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!591 = distinct !DILocation(line: 501, column: 67, scope: !592, inlinedAt: !593)
!592 = distinct !DISubprogram(name: "~vector", scope: !522, file: !522, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!593 = distinct !DILocation(line: 53, column: 3, scope: !483)
!594 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !579)
!595 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !579)
!596 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !579)
!597 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !580)
!598 = !DILocation(line: 647, column: 9, scope: !383, inlinedAt: !581)
!599 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !579)
!600 = !DILocation(line: 492, column: 61, scope: !590, inlinedAt: !591)
!601 = !DILocation(line: 927, column: 18, scope: !586, inlinedAt: !587)
!602 = !DILocation(line: 280, column: 3, scope: !603, inlinedAt: !604)
!603 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !25, file: !25, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!604 = distinct !DILocation(line: 302, column: 10, scope: !605, inlinedAt: !606)
!605 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !25, file: !25, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!606 = distinct !DILocation(line: 317, column: 12, scope: !607, inlinedAt: !608)
!607 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !25, file: !25, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!608 = distinct !DILocation(line: 139, column: 7, scope: !609, inlinedAt: !610)
!609 = distinct !DISubprogram(name: "deallocate", scope: !30, file: !30, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!610 = distinct !DILocation(line: 289, column: 9, scope: !611, inlinedAt: !612)
!611 = distinct !DISubprogram(name: "deallocate", scope: !33, file: !33, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!612 = distinct !DILocation(line: 492, column: 9, scope: !590, inlinedAt: !591)
!613 = !DILocation(line: 647, column: 9, scope: !383, inlinedAt: !614)
!614 = distinct !DILocation(line: 53, column: 3, scope: !483)
!615 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !616)
!616 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !617)
!617 = distinct !DILocation(line: 648, column: 17, scope: !383, inlinedAt: !614)
!618 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !619)
!619 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !616)
!620 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !616)
!621 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !616)
!622 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !616)
!623 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !617)
!624 = !DILocation(line: 54, column: 10, scope: !483)
!625 = !DILocation(line: 54, column: 3, scope: !483)
!626 = distinct !DISubprogram(name: "~__shared_ptr_emplace", scope: !21, file: !21, line: 249, type: !9, scopeLine: 249, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!627 = !DILocation(line: 249, column: 8, scope: !626)
!628 = distinct !DISubprogram(name: "~__shared_ptr_emplace", scope: !21, file: !21, line: 249, type: !9, scopeLine: 249, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!629 = !DILocation(line: 249, column: 8, scope: !626, inlinedAt: !630)
!630 = distinct !DILocation(line: 249, column: 8, scope: !628)
!631 = !DILocation(line: 249, column: 8, scope: !628)
!632 = distinct !DISubprogram(name: "__on_zero_shared", scope: !21, file: !21, line: 287, type: !9, scopeLine: 287, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!633 = !DILocation(line: 1400, column: 7, scope: !164, inlinedAt: !634)
!634 = distinct !DILocation(line: 5, column: 8, scope: !635, inlinedAt: !636)
!635 = distinct !DISubprogram(name: "~Node", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!636 = distinct !DILocation(line: 176, column: 87, scope: !637, inlinedAt: !638)
!637 = distinct !DISubprogram(name: "destroy", scope: !30, file: !30, line: 176, type: !9, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!638 = distinct !DILocation(line: 311, column: 9, scope: !639, inlinedAt: !640)
!639 = distinct !DISubprogram(name: "destroy<Node, void>", scope: !33, file: !33, line: 309, type: !9, scopeLine: 309, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!640 = distinct !DILocation(line: 284, column: 5, scope: !641, inlinedAt: !642)
!641 = distinct !DISubprogram(name: "__on_zero_shared_impl<std::__1::allocator<Node>, 0>", scope: !21, file: !21, line: 281, type: !9, scopeLine: 281, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!642 = distinct !DILocation(line: 287, column: 78, scope: !632)
!643 = !DILocation(line: 1401, column: 15, scope: !164, inlinedAt: !634)
!644 = !DILocation(line: 1401, column: 5, scope: !164, inlinedAt: !634)
!645 = !DILocation(line: 647, column: 9, scope: !191, inlinedAt: !646)
!646 = distinct !DILocation(line: 5, column: 8, scope: !635, inlinedAt: !636)
!647 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !648)
!648 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !649)
!649 = distinct !DILocation(line: 648, column: 17, scope: !191, inlinedAt: !646)
!650 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !651)
!651 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !648)
!652 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !648)
!653 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !648)
!654 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !648)
!655 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !649)
!656 = !DILocation(line: 287, column: 103, scope: !632)
!657 = distinct !DISubprogram(name: "__on_zero_shared_weak", scope: !21, file: !21, line: 289, type: !9, scopeLine: 289, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!658 = !DILocation(line: 280, column: 3, scope: !603, inlinedAt: !659)
!659 = distinct !DILocation(line: 302, column: 10, scope: !605, inlinedAt: !660)
!660 = distinct !DILocation(line: 317, column: 12, scope: !607, inlinedAt: !661)
!661 = distinct !DILocation(line: 139, column: 7, scope: !662, inlinedAt: !663)
!662 = distinct !DISubprogram(name: "deallocate", scope: !30, file: !30, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!663 = distinct !DILocation(line: 289, column: 9, scope: !664, inlinedAt: !665)
!664 = distinct !DISubprogram(name: "deallocate", scope: !33, file: !33, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!665 = distinct !DILocation(line: 294, column: 5, scope: !657)
!666 = !DILocation(line: 295, column: 3, scope: !657)
!667 = distinct !DISubprogram(name: "~__shared_ptr_emplace", scope: !21, file: !21, line: 249, type: !9, scopeLine: 249, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!668 = !DILocation(line: 249, column: 8, scope: !667)
!669 = distinct !DISubprogram(name: "~__shared_ptr_emplace", scope: !21, file: !21, line: 249, type: !9, scopeLine: 249, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!670 = !DILocation(line: 249, column: 8, scope: !667, inlinedAt: !671)
!671 = distinct !DILocation(line: 249, column: 8, scope: !669)
!672 = !DILocation(line: 249, column: 8, scope: !669)
!673 = distinct !DISubprogram(name: "__on_zero_shared", scope: !21, file: !21, line: 287, type: !9, scopeLine: 287, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!674 = !DILocation(line: 287, column: 103, scope: !673)
!675 = distinct !DISubprogram(name: "__on_zero_shared_weak", scope: !21, file: !21, line: 289, type: !9, scopeLine: 289, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!676 = !DILocation(line: 280, column: 3, scope: !603, inlinedAt: !677)
!677 = distinct !DILocation(line: 302, column: 10, scope: !605, inlinedAt: !678)
!678 = distinct !DILocation(line: 317, column: 12, scope: !607, inlinedAt: !679)
!679 = distinct !DILocation(line: 139, column: 7, scope: !680, inlinedAt: !681)
!680 = distinct !DISubprogram(name: "deallocate", scope: !30, file: !30, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!681 = distinct !DILocation(line: 289, column: 9, scope: !682, inlinedAt: !683)
!682 = distinct !DISubprogram(name: "deallocate", scope: !33, file: !33, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!683 = distinct !DILocation(line: 294, column: 5, scope: !675)
!684 = !DILocation(line: 295, column: 3, scope: !675)
!685 = distinct !DISubprogram(name: "~__shared_ptr_pointer", scope: !21, file: !21, line: 201, type: !9, scopeLine: 201, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!686 = !DILocation(line: 201, column: 7, scope: !685)
!687 = distinct !DISubprogram(name: "__on_zero_shared", scope: !21, file: !21, line: 227, type: !9, scopeLine: 227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!688 = !DILocation(line: 228, column: 3, scope: !687)
!689 = !DILocation(line: 138, column: 33, scope: !690, inlinedAt: !691)
!690 = distinct !DISubprogram(name: "second", scope: !509, file: !509, line: 137, type: !9, scopeLine: 137, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!691 = distinct !DILocation(line: 228, column: 19, scope: !687)
!692 = !DILocation(line: 228, column: 44, scope: !687)
!693 = !{!694, !68, i64 0}
!694 = !{!"_ZTSZ27smart_shared_lambda_deleterPiE3$_0", !68, i64 0}
!695 = !DILocation(line: 51, column: 60, scope: !494, inlinedAt: !696)
!696 = distinct !DILocation(line: 228, column: 3, scope: !687)
!697 = !DILocation(line: 51, column: 72, scope: !494, inlinedAt: !696)
!698 = !DILocation(line: 230, column: 1, scope: !687)
!699 = distinct !DISubprogram(name: "__get_deleter", scope: !21, file: !21, line: 220, type: !9, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!700 = !DILocation(line: 308, column: 25, scope: !701, inlinedAt: !703)
!701 = distinct !DISubprogram(name: "operator==", scope: !702, file: !702, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!702 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/typeinfo", directory: "")
!703 = distinct !DILocation(line: 221, column: 14, scope: !699)
!704 = !{!705, !68, i64 8}
!705 = !{!"_ZTSSt9type_info", !68, i64 8}
!706 = !DILocation(line: 204, column: 20, scope: !707, inlinedAt: !708)
!707 = distinct !DISubprogram(name: "__eq", scope: !702, file: !702, line: 203, type: !9, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!708 = distinct !DILocation(line: 308, column: 12, scope: !701, inlinedAt: !703)
!709 = !DILocation(line: 221, column: 10, scope: !699)
!710 = !DILocation(line: 221, column: 3, scope: !699)
!711 = distinct !DISubprogram(name: "__on_zero_shared_weak", scope: !21, file: !21, line: 233, type: !9, scopeLine: 233, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!712 = !DILocation(line: 280, column: 3, scope: !603, inlinedAt: !713)
!713 = distinct !DILocation(line: 302, column: 10, scope: !605, inlinedAt: !714)
!714 = distinct !DILocation(line: 317, column: 12, scope: !607, inlinedAt: !715)
!715 = distinct !DILocation(line: 139, column: 7, scope: !716, inlinedAt: !717)
!716 = distinct !DISubprogram(name: "deallocate", scope: !30, file: !30, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!717 = distinct !DILocation(line: 240, column: 7, scope: !711)
!718 = !DILocation(line: 241, column: 1, scope: !711)
!719 = distinct !DISubprogram(name: "~__exception_guard_exceptions", scope: !527, file: !527, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!720 = !DILocation(line: 85, column: 10, scope: !719)
!721 = !{i8 0, i8 2}
!722 = !DILocation(line: 85, column: 9, scope: !719)
!723 = !DILocation(line: 489, column: 11, scope: !590, inlinedAt: !724)
!724 = distinct !DILocation(line: 86, column: 7, scope: !719)
!725 = !{!538, !68, i64 0}
!726 = !DILocation(line: 489, column: 18, scope: !590, inlinedAt: !724)
!727 = !DILocation(line: 489, column: 27, scope: !590, inlinedAt: !724)
!728 = !DILocation(line: 924, column: 38, scope: !586, inlinedAt: !729)
!729 = distinct !DILocation(line: 920, column: 5, scope: !588, inlinedAt: !730)
!730 = distinct !DILocation(line: 490, column: 16, scope: !590, inlinedAt: !724)
!731 = !DILocation(line: 925, column: 23, scope: !586, inlinedAt: !729)
!732 = !DILocation(line: 925, column: 5, scope: !586, inlinedAt: !729)
!733 = !DILocation(line: 926, column: 60, scope: !586, inlinedAt: !729)
!734 = !DILocation(line: 647, column: 9, scope: !383, inlinedAt: !735)
!735 = distinct !DILocation(line: 176, column: 87, scope: !582, inlinedAt: !736)
!736 = distinct !DILocation(line: 311, column: 9, scope: !584, inlinedAt: !737)
!737 = distinct !DILocation(line: 926, column: 7, scope: !586, inlinedAt: !729)
!738 = !DILocation(line: 156, column: 44, scope: !194, inlinedAt: !739)
!739 = distinct !DILocation(line: 186, column: 25, scope: !196, inlinedAt: !740)
!740 = distinct !DILocation(line: 648, column: 17, scope: !383, inlinedAt: !735)
!741 = !DILocation(line: 110, column: 10, scope: !199, inlinedAt: !742)
!742 = distinct !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !739)
!743 = !DILocation(line: 156, column: 62, scope: !194, inlinedAt: !739)
!744 = !DILocation(line: 156, column: 9, scope: !194, inlinedAt: !739)
!745 = !DILocation(line: 157, column: 7, scope: !194, inlinedAt: !739)
!746 = !DILocation(line: 187, column: 7, scope: !196, inlinedAt: !740)
!747 = !DILocation(line: 492, column: 36, scope: !590, inlinedAt: !724)
!748 = !DILocation(line: 492, column: 61, scope: !590, inlinedAt: !724)
!749 = !DILocation(line: 927, column: 18, scope: !586, inlinedAt: !729)
!750 = !DILocation(line: 280, column: 3, scope: !603, inlinedAt: !751)
!751 = distinct !DILocation(line: 302, column: 10, scope: !605, inlinedAt: !752)
!752 = distinct !DILocation(line: 317, column: 12, scope: !607, inlinedAt: !753)
!753 = distinct !DILocation(line: 139, column: 7, scope: !609, inlinedAt: !754)
!754 = distinct !DILocation(line: 289, column: 9, scope: !611, inlinedAt: !755)
!755 = distinct !DILocation(line: 492, column: 9, scope: !590, inlinedAt: !724)
!756 = !DILocation(line: 493, column: 7, scope: !590, inlinedAt: !724)
!757 = !DILocation(line: 87, column: 3, scope: !719)
