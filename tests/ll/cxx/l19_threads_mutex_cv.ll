; ModuleID = 'l19_threads_mutex_cv.cpp'
source_filename = "l19_threads_mutex_cv.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::mutex" = type { %union.pthread_mutex_t }
%union.pthread_mutex_t = type { %struct.__pthread_mutex_s }
%struct.__pthread_mutex_s = type { i32, i32, i32, i32, i32, i16, i16, %struct.__pthread_internal_list }
%struct.__pthread_internal_list = type { ptr, ptr }
%"struct.std::__1::once_flag" = type { i64 }
%"class.std::__1::unique_lock" = type <{ ptr, i8, [7 x i8] }>
%"class.std::__1::unique_ptr" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::unique_ptr.5" = type { %"class.std::__1::__compressed_pair.6" }
%"class.std::__1::__compressed_pair.6" = type { %"struct.std::__1::__compressed_pair_elem.7" }
%"struct.std::__1::__compressed_pair_elem.7" = type { ptr }
%struct.Queue = type { [32 x i32], i32, i32, %"class.std::__1::mutex", %"class.std::__1::condition_variable" }
%"class.std::__1::condition_variable" = type { %union.pthread_cond_t }
%union.pthread_cond_t = type { %struct.__pthread_cond_s }
%struct.__pthread_cond_s = type { %union.__atomic_wide_counter, %union.__atomic_wide_counter, [2 x i32], [2 x i32], i32, i32, [2 x i32] }
%union.__atomic_wide_counter = type { i64 }
%"class.std::__1::thread" = type { i64 }
%"class.std::__1::unique_ptr.18" = type { %"class.std::__1::__compressed_pair.19" }
%"class.std::__1::__compressed_pair.19" = type { %"struct.std::__1::__compressed_pair_elem.20" }
%"struct.std::__1::__compressed_pair_elem.20" = type { ptr }
%"class.std::__1::tuple.31" = type { %"struct.std::__1::__tuple_impl.32" }
%"struct.std::__1::__tuple_impl.32" = type { %"class.std::__1::__tuple_leaf.33" }
%"class.std::__1::__tuple_leaf.33" = type { ptr }
%"class.std::__1::__call_once_param" = type { ptr }
%class.anon.1 = type { i8 }

$_ZNSt3__16threadC2IRFvlEJRlEvEEOT_DpOT0_ = comdat any

$_ZNSt3__16threadC2IRFvlEJlEvEEOT_DpOT0_ = comdat any

$_ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED2B8ne180100Ev = comdat any

$_ZNSt3__14lockB8ne180100INS_5mutexES1_EEvRT_RT0_ = comdat any

$_ZNSt3__114__thread_proxyB8ne180100INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEPFvlElEEEEEPvSA_ = comdat any

$_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEPFvlElEEENS3_IS8_EEED2B8ne180100Ev = comdat any

@g_m1 = dso_local global %"class.std::__1::mutex" zeroinitializer, align 8
@g_m2 = dso_local global %"class.std::__1::mutex" zeroinitializer, align 8
@g_shared = dso_local local_unnamed_addr global i64 0, align 8
@g_once = dso_local global %"struct.std::__1::once_flag" zeroinitializer, align 8
@g_inited = dso_local local_unnamed_addr global i32 0, align 4
@.str = private unnamed_addr constant [26 x i8] c"thread constructor failed\00", align 1

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z15produce_consumei(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = alloca %"class.std::__1::unique_lock", align 8
  %3 = alloca %"class.std::__1::unique_ptr", align 8
  %4 = alloca %"class.std::__1::unique_ptr.5", align 8
  %5 = alloca %struct.Queue, align 8
  %6 = alloca %"class.std::__1::thread", align 8
  call void @llvm.lifetime.start.p0(i64 224, ptr nonnull %5) #11, !dbg !11
  %7 = getelementptr inbounds %struct.Queue, ptr %5, i64 0, i32 1, !dbg !12
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(96) %7, i8 0, i64 96, i1 false), !dbg !15
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %6) #11, !dbg !16
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #11, !dbg !17
  %8 = invoke noalias noundef nonnull dereferenceable(8) ptr @_Znwm(i64 noundef 8) #12
          to label %9 unwind label %38, !dbg !21

9:                                                ; preds = %1
  invoke void @_ZNSt3__115__thread_structC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %8)
          to label %10 unwind label %17, !dbg !22

10:                                               ; preds = %9
  store ptr %8, ptr %3, align 8, !dbg !23, !tbaa !32
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #11, !dbg !37
  %11 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #12
          to label %12 unwind label %19, !dbg !38

12:                                               ; preds = %10
  store ptr null, ptr %3, align 8, !dbg !39, !tbaa !51
  store ptr %8, ptr %11, align 8, !dbg !52, !tbaa !32
  %13 = getelementptr inbounds i8, ptr %11, i64 8, !dbg !57
  store ptr %5, ptr %13, align 8, !dbg !58, !tbaa.struct !61
  %14 = getelementptr inbounds i8, ptr %11, i64 16, !dbg !58
  store i32 %0, ptr %14, align 8, !dbg !58, !tbaa.struct !64
  store ptr %11, ptr %4, align 8, !dbg !65, !tbaa !72
  %15 = call noundef i32 @pthread_create(ptr noundef nonnull %6, ptr noundef null, ptr noundef nonnull @"_ZNSt3__114__thread_proxyB8ne180100INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEZ15produce_consumeiE3$_0EEEEEPvS9_", ptr noundef nonnull %11) #11, !dbg !74
  %16 = icmp eq i32 %15, 0, !dbg !78
  br i1 %16, label %29, label %23, !dbg !79

17:                                               ; preds = %9
  %18 = landingpad { ptr, i32 }
          cleanup, !dbg !80
  tail call void @_ZdlPv(ptr noundef nonnull %8) #13, !dbg !21
  br label %27, !dbg !21

19:                                               ; preds = %10
  %20 = landingpad { ptr, i32 }
          cleanup, !dbg !80
  br label %25, !dbg !80

21:                                               ; preds = %23
  %22 = landingpad { ptr, i32 }
          cleanup, !dbg !80
  call fastcc void @"_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEZ15produce_consumeiE3$_0EEENS3_IS7_EEED2B8ne180100Ev"(ptr noundef nonnull align 8 dereferenceable(8) %4) #11, !dbg !80
  br label %25, !dbg !80

23:                                               ; preds = %12
  invoke void @_ZNSt3__120__throw_system_errorEiPKc(i32 noundef %15, ptr noundef nonnull @.str) #14
          to label %24 unwind label %21, !dbg !81

24:                                               ; preds = %23
  unreachable, !dbg !81

25:                                               ; preds = %21, %19
  %26 = phi { ptr, i32 } [ %22, %21 ], [ %20, %19 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !80
  call void @_ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %3) #11, !dbg !80
  br label %27, !dbg !80

27:                                               ; preds = %25, %17
  %28 = phi { ptr, i32 } [ %26, %25 ], [ %18, %17 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #11, !dbg !80
  br label %81

29:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !80
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #11, !dbg !80
  %30 = icmp sgt i32 %0, 0, !dbg !82
  br i1 %30, label %31, label %36, !dbg !83

31:                                               ; preds = %29
  %32 = getelementptr inbounds %struct.Queue, ptr %5, i64 0, i32 3
  %33 = getelementptr inbounds %"class.std::__1::unique_lock", ptr %2, i64 0, i32 1
  %34 = getelementptr inbounds %struct.Queue, ptr %5, i64 0, i32 4
  %35 = getelementptr inbounds %struct.Queue, ptr %5, i64 0, i32 2
  br label %40, !dbg !83

36:                                               ; preds = %68, %29
  %37 = phi i32 [ 0, %29 ], [ %70, %68 ], !dbg !84
  invoke void @_ZNSt3__16thread4joinEv(ptr noundef nonnull align 8 dereferenceable(8) %6)
          to label %75 unwind label %77, !dbg !85

38:                                               ; preds = %1
  %39 = landingpad { ptr, i32 }
          cleanup, !dbg !86
  br label %81, !dbg !87

40:                                               ; preds = %31, %68
  %41 = phi i32 [ 0, %31 ], [ %71, %68 ]
  %42 = phi i32 [ 0, %31 ], [ %70, %68 ]
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2) #11, !dbg !88
  store ptr %32, ptr %2, align 8, !dbg !91, !tbaa !95
  store i8 1, ptr %33, align 8, !dbg !98, !tbaa !99
  invoke void @_ZNSt3__15mutex4lockEv(ptr noundef nonnull align 8 dereferenceable(40) %32)
          to label %43 unwind label %73, !dbg !100

43:                                               ; preds = %40
  %44 = load i32, ptr %7, align 8, !dbg !101, !tbaa !107
  %45 = load i32, ptr %35, align 4, !dbg !111, !tbaa !112
  %46 = icmp eq i32 %44, %45, !dbg !113
  br i1 %46, label %53, label %47, !dbg !114

47:                                               ; preds = %43
  %48 = add nsw i32 %44, 1, !dbg !115
  store i32 %48, ptr %7, align 8, !dbg !115, !tbaa !107
  %49 = and i32 %44, 31, !dbg !116
  %50 = zext nneg i32 %49 to i64
  %51 = getelementptr inbounds [32 x i32], ptr %5, i64 0, i64 %50, !dbg !117
  %52 = load i32, ptr %51, align 4, !dbg !117, !tbaa !62
  br label %65, !dbg !118

53:                                               ; preds = %43, %53
  call void @_ZNSt3__118condition_variable4waitERNS_11unique_lockINS_5mutexEEE(ptr noundef nonnull align 8 dereferenceable(48) %34, ptr noundef nonnull align 8 dereferenceable(9) %2) #11, !dbg !121
  %54 = load i32, ptr %7, align 8, !dbg !101, !tbaa !107
  %55 = load i32, ptr %35, align 4, !dbg !111, !tbaa !112
  %56 = icmp eq i32 %54, %55, !dbg !113
  br i1 %56, label %53, label %57, !dbg !114, !llvm.loop !122

57:                                               ; preds = %53
  %58 = load i8, ptr %33, align 8, !dbg !118, !tbaa !99, !range !125
  %59 = icmp eq i8 %58, 0, !dbg !118
  %60 = add nsw i32 %54, 1, !dbg !115
  store i32 %60, ptr %7, align 8, !dbg !115, !tbaa !107
  %61 = and i32 %54, 31, !dbg !116
  %62 = zext nneg i32 %61 to i64
  %63 = getelementptr inbounds [32 x i32], ptr %5, i64 0, i64 %62, !dbg !117
  %64 = load i32, ptr %63, align 4, !dbg !117, !tbaa !62
  br i1 %59, label %68, label %65, !dbg !118

65:                                               ; preds = %57, %47
  %66 = phi i32 [ %52, %47 ], [ %64, %57 ]
  %67 = load ptr, ptr %2, align 8, !dbg !126, !tbaa !95
  call void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40) %67) #11, !dbg !127
  br label %68, !dbg !126

68:                                               ; preds = %65, %57
  %69 = phi i32 [ %64, %57 ], [ %66, %65 ]
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #11, !dbg !128
  %70 = add nsw i32 %69, %42, !dbg !129
  %71 = add nuw nsw i32 %41, 1, !dbg !130
  %72 = icmp eq i32 %71, %0, !dbg !82
  br i1 %72, label %36, label %40, !dbg !83, !llvm.loop !131

73:                                               ; preds = %40
  %74 = landingpad { ptr, i32 }
          cleanup, !dbg !86
  br label %79, !dbg !83

75:                                               ; preds = %36
  call void @_ZNSt3__16threadD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %6) #11, !dbg !86
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %6) #11, !dbg !86
  %76 = getelementptr inbounds %struct.Queue, ptr %5, i64 0, i32 4, !dbg !133
  call void @_ZNSt3__118condition_variableD1Ev(ptr noundef nonnull align 8 dereferenceable(48) %76) #11, !dbg !133
  call void @llvm.lifetime.end.p0(i64 224, ptr nonnull %5) #11, !dbg !86
  ret i32 %37, !dbg !86

77:                                               ; preds = %36
  %78 = landingpad { ptr, i32 }
          cleanup, !dbg !86
  br label %79, !dbg !86

79:                                               ; preds = %77, %73
  %80 = phi { ptr, i32 } [ %74, %73 ], [ %78, %77 ]
  call void @_ZNSt3__16threadD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %6) #11, !dbg !86
  br label %81, !dbg !86

81:                                               ; preds = %38, %27, %79
  %82 = phi { ptr, i32 } [ %80, %79 ], [ %39, %38 ], [ %28, %27 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %6) #11, !dbg !86
  %83 = getelementptr inbounds %struct.Queue, ptr %5, i64 0, i32 4, !dbg !136
  call void @_ZNSt3__118condition_variableD1Ev(ptr noundef nonnull align 8 dereferenceable(48) %83) #11, !dbg !136
  call void @llvm.lifetime.end.p0(i64 224, ptr nonnull %5) #11, !dbg !86
  resume { ptr, i32 } %82, !dbg !86
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

declare void @_ZNSt3__16thread4joinEv(ptr noundef nonnull align 8 dereferenceable(8)) local_unnamed_addr #2

; Function Attrs: nounwind
declare void @_ZNSt3__16threadD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #3

; Function Attrs: mustprogress uwtable
define dso_local void @_Z8transferl(i64 noundef %0) #0 personality ptr @__gxx_personality_v0 !dbg !138 {
  tail call void @_ZNSt3__14lockB8ne180100INS_5mutexES1_EEvRT_RT0_(ptr noundef nonnull align 8 dereferenceable(40) @g_m1, ptr noundef nonnull align 8 dereferenceable(40) @g_m2), !dbg !139
  %2 = load i64, ptr @g_shared, align 8, !dbg !143, !tbaa !144
  %3 = add nsw i64 %2, %0, !dbg !143
  store i64 %3, ptr @g_shared, align 8, !dbg !143, !tbaa !144
  tail call void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40) @g_m1) #11, !dbg !146
  tail call void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40) @g_m2) #11, !dbg !153
  ret void, !dbg !154
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef zeroext i1 @_Z8try_bumpv() local_unnamed_addr #4 !dbg !155 {
  %1 = tail call noundef zeroext i1 @_ZNSt3__15mutex8try_lockEv(ptr noundef nonnull align 8 dereferenceable(40) @g_m1) #11, !dbg !156
  br i1 %1, label %2, label %5, !dbg !157

2:                                                ; preds = %0
  %3 = load i64, ptr @g_shared, align 8, !dbg !158, !tbaa !144
  %4 = add nsw i64 %3, 1, !dbg !158
  store i64 %4, ptr @g_shared, align 8, !dbg !158, !tbaa !144
  tail call void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40) @g_m1) #11, !dbg !159
  br label %5, !dbg !160

5:                                                ; preds = %0, %2
  ret i1 %1, !dbg !161
}

; Function Attrs: nounwind
declare noundef zeroext i1 @_ZNSt3__15mutex8try_lockEv(ptr noundef nonnull align 8 dereferenceable(40)) local_unnamed_addr #3

; Function Attrs: nounwind
declare void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40)) local_unnamed_addr #3

; Function Attrs: mustprogress uwtable
define dso_local void @_Z12run_parallell(i64 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !162 {
  %2 = alloca i64, align 8
  %3 = alloca %"class.std::__1::thread", align 8
  %4 = alloca %"class.std::__1::thread", align 8
  %5 = alloca i64, align 8
  store i64 %0, ptr %2, align 8, !tbaa !144
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #11, !dbg !163
  call void @_ZNSt3__16threadC2IRFvlEJRlEvEEOT_DpOT0_(ptr noundef nonnull align 8 dereferenceable(8) %3, ptr noundef nonnull @_Z8transferl, ptr noundef nonnull align 8 dereferenceable(8) %2), !dbg !164
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #11, !dbg !163
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %5) #11, !dbg !165
  %6 = load i64, ptr %2, align 8, !dbg !166, !tbaa !144
  %7 = sdiv i64 %6, -2, !dbg !167
  store i64 %7, ptr %5, align 8, !dbg !165, !tbaa !144
  invoke void @_ZNSt3__16threadC2IRFvlEJlEvEEOT_DpOT0_(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull @_Z8transferl, ptr noundef nonnull align 8 dereferenceable(8) %5)
          to label %8 unwind label %11, !dbg !168

8:                                                ; preds = %1
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #11, !dbg !168
  invoke void @_ZNSt3__16thread4joinEv(ptr noundef nonnull align 8 dereferenceable(8) %3)
          to label %9 unwind label %13, !dbg !169

9:                                                ; preds = %8
  invoke void @_ZNSt3__16thread4joinEv(ptr noundef nonnull align 8 dereferenceable(8) %4)
          to label %10 unwind label %13, !dbg !170

10:                                               ; preds = %9
  call void @_ZNSt3__16threadD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #11, !dbg !171
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !171
  call void @_ZNSt3__16threadD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %3) #11, !dbg !171
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #11, !dbg !171
  ret void, !dbg !171

11:                                               ; preds = %1
  %12 = landingpad { ptr, i32 }
          cleanup, !dbg !171
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #11, !dbg !168
  br label %15, !dbg !168

13:                                               ; preds = %9, %8
  %14 = landingpad { ptr, i32 }
          cleanup, !dbg !171
  call void @_ZNSt3__16threadD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #11, !dbg !171
  br label %15, !dbg !171

15:                                               ; preds = %13, %11
  %16 = phi { ptr, i32 } [ %14, %13 ], [ %12, %11 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !171
  call void @_ZNSt3__16threadD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %3) #11, !dbg !171
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #11, !dbg !171
  resume { ptr, i32 } %16, !dbg !171
}

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__16threadC2IRFvlEJRlEvEEOT_DpOT0_(ptr noundef nonnull align 8 dereferenceable(8) %0, ptr noundef nonnull %1, ptr noundef nonnull align 8 dereferenceable(8) %2) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !172 {
  %4 = alloca %"class.std::__1::unique_ptr", align 8
  %5 = alloca %"class.std::__1::unique_ptr.18", align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #11, !dbg !173
  %6 = tail call noalias noundef nonnull dereferenceable(8) ptr @_Znwm(i64 noundef 8) #12, !dbg !174
  invoke void @_ZNSt3__115__thread_structC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %6)
          to label %7 unwind label %16, !dbg !175

7:                                                ; preds = %3
  store ptr %6, ptr %4, align 8, !dbg !176, !tbaa !32
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %5) #11, !dbg !180
  %8 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #12
          to label %9 unwind label %18, !dbg !181

9:                                                ; preds = %7
  store ptr null, ptr %4, align 8, !dbg !182, !tbaa !51
  store ptr %6, ptr %8, align 8, !dbg !190, !tbaa !32
  %10 = getelementptr inbounds i8, ptr %8, i64 8, !dbg !193
  store ptr %1, ptr %10, align 8, !dbg !194, !tbaa !197
  %11 = getelementptr inbounds i8, ptr %8, i64 16, !dbg !193
  %12 = load i64, ptr %2, align 8, !dbg !199, !tbaa !144
  store i64 %12, ptr %11, align 8, !dbg !202, !tbaa !203
  store ptr %8, ptr %5, align 8, !dbg !205, !tbaa !212
  %13 = tail call noundef i32 @pthread_create(ptr noundef nonnull %0, ptr noundef null, ptr noundef nonnull @_ZNSt3__114__thread_proxyB8ne180100INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEPFvlElEEEEEPvSA_, ptr noundef nonnull %8) #11, !dbg !214
  %14 = icmp eq i32 %13, 0, !dbg !216
  br i1 %14, label %15, label %20, !dbg !217

15:                                               ; preds = %9
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #11, !dbg !218
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !218
  ret void, !dbg !218

16:                                               ; preds = %3
  %17 = landingpad { ptr, i32 }
          cleanup, !dbg !218
  tail call void @_ZdlPv(ptr noundef nonnull %6) #13, !dbg !174
  br label %26, !dbg !174

18:                                               ; preds = %7
  %19 = landingpad { ptr, i32 }
          cleanup, !dbg !218
  br label %24, !dbg !218

20:                                               ; preds = %9
  invoke void @_ZNSt3__120__throw_system_errorEiPKc(i32 noundef %13, ptr noundef nonnull @.str) #14
          to label %21 unwind label %22, !dbg !219

21:                                               ; preds = %20
  unreachable, !dbg !219

22:                                               ; preds = %20
  %23 = landingpad { ptr, i32 }
          cleanup, !dbg !218
  call void @_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEPFvlElEEENS3_IS8_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %5) #11, !dbg !218
  br label %24, !dbg !218

24:                                               ; preds = %22, %18
  %25 = phi { ptr, i32 } [ %23, %22 ], [ %19, %18 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #11, !dbg !218
  call void @_ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #11, !dbg !218
  br label %26, !dbg !218

26:                                               ; preds = %24, %16
  %27 = phi { ptr, i32 } [ %25, %24 ], [ %17, %16 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !218
  resume { ptr, i32 } %27, !dbg !218
}

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__16threadC2IRFvlEJlEvEEOT_DpOT0_(ptr noundef nonnull align 8 dereferenceable(8) %0, ptr noundef nonnull %1, ptr noundef nonnull align 8 dereferenceable(8) %2) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !220 {
  %4 = alloca %"class.std::__1::unique_ptr", align 8
  %5 = alloca %"class.std::__1::unique_ptr.18", align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #11, !dbg !221
  %6 = tail call noalias noundef nonnull dereferenceable(8) ptr @_Znwm(i64 noundef 8) #12, !dbg !222
  invoke void @_ZNSt3__115__thread_structC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %6)
          to label %7 unwind label %16, !dbg !223

7:                                                ; preds = %3
  store ptr %6, ptr %4, align 8, !dbg !224, !tbaa !32
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %5) #11, !dbg !228
  %8 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #12
          to label %9 unwind label %18, !dbg !229

9:                                                ; preds = %7
  store ptr null, ptr %4, align 8, !dbg !230, !tbaa !51
  store ptr %6, ptr %8, align 8, !dbg !238, !tbaa !32
  %10 = getelementptr inbounds i8, ptr %8, i64 8, !dbg !241
  store ptr %1, ptr %10, align 8, !dbg !242, !tbaa !197
  %11 = getelementptr inbounds i8, ptr %8, i64 16, !dbg !241
  %12 = load i64, ptr %2, align 8, !dbg !244, !tbaa !144
  store i64 %12, ptr %11, align 8, !dbg !247, !tbaa !203
  store ptr %8, ptr %5, align 8, !dbg !248, !tbaa !212
  %13 = tail call noundef i32 @pthread_create(ptr noundef nonnull %0, ptr noundef null, ptr noundef nonnull @_ZNSt3__114__thread_proxyB8ne180100INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEPFvlElEEEEEPvSA_, ptr noundef nonnull %8) #11, !dbg !252
  %14 = icmp eq i32 %13, 0, !dbg !254
  br i1 %14, label %15, label %20, !dbg !255

15:                                               ; preds = %9
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #11, !dbg !256
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !256
  ret void, !dbg !256

16:                                               ; preds = %3
  %17 = landingpad { ptr, i32 }
          cleanup, !dbg !256
  tail call void @_ZdlPv(ptr noundef nonnull %6) #13, !dbg !222
  br label %26, !dbg !222

18:                                               ; preds = %7
  %19 = landingpad { ptr, i32 }
          cleanup, !dbg !256
  br label %24, !dbg !256

20:                                               ; preds = %9
  invoke void @_ZNSt3__120__throw_system_errorEiPKc(i32 noundef %13, ptr noundef nonnull @.str) #14
          to label %21 unwind label %22, !dbg !257

21:                                               ; preds = %20
  unreachable, !dbg !257

22:                                               ; preds = %20
  %23 = landingpad { ptr, i32 }
          cleanup, !dbg !256
  call void @_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEPFvlElEEENS3_IS8_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %5) #11, !dbg !256
  br label %24, !dbg !256

24:                                               ; preds = %22, %18
  %25 = phi { ptr, i32 } [ %23, %22 ], [ %19, %18 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #11, !dbg !256
  call void @_ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #11, !dbg !256
  br label %26, !dbg !256

26:                                               ; preds = %24, %16
  %27 = phi { ptr, i32 } [ %25, %24 ], [ %17, %16 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #11, !dbg !256
  resume { ptr, i32 } %27, !dbg !256
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z9init_oncev() local_unnamed_addr #0 !dbg !258 {
  %1 = alloca %"class.std::__1::tuple.31", align 8
  %2 = alloca %"class.std::__1::__call_once_param", align 8
  %3 = alloca %class.anon.1, align 1
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %3) #11, !dbg !259
  %4 = load atomic i64, ptr @g_once acquire, align 8, !dbg !260
  %5 = icmp eq i64 %4, -1, !dbg !267
  br i1 %5, label %7, label %6, !dbg !268

6:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %1) #11, !dbg !269
  store ptr %3, ptr %1, align 8, !dbg !270, !tbaa !51
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11, !dbg !277
  store ptr %1, ptr %2, align 8, !dbg !278, !tbaa !51
  call void @_ZNSt3__111__call_onceERVmPvPFvS2_E(ptr noundef nonnull align 8 dereferenceable(8) @g_once, ptr noundef nonnull %2, ptr noundef nonnull @"_ZNSt3__117__call_once_proxyB8ne180100INS_5tupleIJOZ9init_oncevE3$_0EEEEEvPv"), !dbg !281
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11, !dbg !282
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %1) #11, !dbg !282
  br label %7, !dbg !282

7:                                                ; preds = %0, %6
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %3) #11, !dbg !283
  ret void, !dbg !284
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i32 @_Z10hw_threadsv() local_unnamed_addr #4 !dbg !285 {
  %1 = tail call noundef i32 @_ZNSt3__16thread20hardware_concurrencyEv() #11, !dbg !286
  ret i32 %1, !dbg !287
}

; Function Attrs: nounwind
declare noundef i32 @_ZNSt3__16thread20hardware_concurrencyEv() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #6

declare void @_ZNSt3__15mutex4lockEv(ptr noundef nonnull align 8 dereferenceable(40)) local_unnamed_addr #2

; Function Attrs: nounwind
declare void @_ZNSt3__118condition_variable4waitERNS_11unique_lockINS_5mutexEEE(ptr noundef nonnull align 8 dereferenceable(48), ptr noundef nonnull align 8 dereferenceable(9)) local_unnamed_addr #3

; Function Attrs: nounwind
declare void @_ZNSt3__118condition_variableD1Ev(ptr noundef nonnull align 8 dereferenceable(48)) unnamed_addr #3

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #7

declare void @_ZNSt3__115__thread_structC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #2

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #8

; Function Attrs: mustprogress uwtable
define internal noalias noundef ptr @"_ZNSt3__114__thread_proxyB8ne180100INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEZ15produce_consumeiE3$_0EEEEEPvS9_"(ptr noundef %0) #0 personality ptr @__gxx_personality_v0 !dbg !288 {
  %2 = alloca %"class.std::__1::unique_ptr.5", align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11, !dbg !289
  store ptr %0, ptr %2, align 8, !dbg !290, !tbaa !72
  %3 = invoke noundef nonnull align 4 dereferenceable(4) ptr @_ZNSt3__119__thread_local_dataEv()
          to label %4 unwind label %34, !dbg !294

4:                                                ; preds = %1
  %5 = load ptr, ptr %0, align 8, !dbg !295, !tbaa !51
  store ptr null, ptr %0, align 8, !dbg !297, !tbaa !51
  %6 = load i32, ptr %3, align 4, !dbg !298, !tbaa !301
  %7 = tail call noundef i32 @pthread_setspecific(i32 noundef %6, ptr noundef %5) #11, !dbg !303
  %8 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !306
  %9 = getelementptr inbounds i8, ptr %0, i64 16
  %10 = load i32, ptr %9, align 8, !dbg !311, !tbaa !317
  %11 = icmp sgt i32 %10, 0, !dbg !319
  br i1 %11, label %12, label %27, !dbg !320

12:                                               ; preds = %4, %16
  %13 = phi i32 [ %24, %16 ], [ 0, %4 ]
  %14 = load ptr, ptr %8, align 8, !dbg !321, !tbaa !322
  %15 = getelementptr inbounds %struct.Queue, ptr %14, i64 0, i32 3, !dbg !323
  invoke void @_ZNSt3__15mutex4lockEv(ptr noundef nonnull align 8 dereferenceable(40) %15)
          to label %16 unwind label %32, !dbg !326

16:                                               ; preds = %12
  %17 = getelementptr inbounds %struct.Queue, ptr %14, i64 0, i32 2, !dbg !330
  %18 = load i32, ptr %17, align 4, !dbg !331, !tbaa !112
  %19 = add nsw i32 %18, 1, !dbg !331
  store i32 %19, ptr %17, align 4, !dbg !331, !tbaa !112
  %20 = and i32 %18, 31, !dbg !332
  %21 = zext nneg i32 %20 to i64
  %22 = getelementptr inbounds [32 x i32], ptr %14, i64 0, i64 %21, !dbg !333
  store i32 %13, ptr %22, align 4, !dbg !334, !tbaa !62
  tail call void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40) %15) #11, !dbg !335
  %23 = getelementptr inbounds %struct.Queue, ptr %14, i64 0, i32 4, !dbg !338
  tail call void @_ZNSt3__118condition_variable10notify_oneEv(ptr noundef nonnull align 8 dereferenceable(48) %23) #11, !dbg !339
  %24 = add nuw nsw i32 %13, 1, !dbg !340
  %25 = load i32, ptr %9, align 8, !dbg !311, !tbaa !317
  %26 = icmp slt i32 %24, %25, !dbg !319
  br i1 %26, label %12, label %27, !dbg !320, !llvm.loop !341

27:                                               ; preds = %16, %4
  %28 = load ptr, ptr %0, align 8, !dbg !343, !tbaa !51
  store ptr null, ptr %0, align 8, !dbg !358, !tbaa !51
  %29 = icmp eq ptr %28, null, !dbg !359
  br i1 %29, label %31, label %30, !dbg !359

30:                                               ; preds = %27
  tail call void @_ZNSt3__115__thread_structD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %28) #11, !dbg !360
  tail call void @_ZdlPv(ptr noundef nonnull %28) #13, !dbg !360
  br label %31, !dbg !363

31:                                               ; preds = %27, %30
  tail call void @_ZdlPv(ptr noundef nonnull %0) #13, !dbg !364
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11, !dbg !365
  ret ptr null, !dbg !365

32:                                               ; preds = %12
  %33 = landingpad { ptr, i32 }
          cleanup, !dbg !365
  br label %36, !dbg !365

34:                                               ; preds = %1
  %35 = landingpad { ptr, i32 }
          cleanup, !dbg !365
  br label %36, !dbg !365

36:                                               ; preds = %34, %32
  %37 = phi { ptr, i32 } [ %33, %32 ], [ %35, %34 ]
  call fastcc void @"_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEZ15produce_consumeiE3$_0EEENS3_IS7_EEED2B8ne180100Ev"(ptr noundef nonnull align 8 dereferenceable(8) %2) #11, !dbg !365
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11, !dbg !365
  resume { ptr, i32 } %37, !dbg !365
}

; Function Attrs: noreturn
declare void @_ZNSt3__120__throw_system_errorEiPKc(i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind uwtable
define internal fastcc void @"_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEZ15produce_consumeiE3$_0EEENS3_IS7_EEED2B8ne180100Ev"(ptr nocapture noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #4 align 2 !dbg !356 {
  %2 = load ptr, ptr %0, align 8, !dbg !366, !tbaa !51
  store ptr null, ptr %0, align 8, !dbg !368, !tbaa !51
  %3 = icmp eq ptr %2, null, !dbg !369
  br i1 %3, label %9, label %4, !dbg !369

4:                                                ; preds = %1
  %5 = load ptr, ptr %2, align 8, !dbg !370, !tbaa !51
  store ptr null, ptr %2, align 8, !dbg !376, !tbaa !51
  %6 = icmp eq ptr %5, null, !dbg !377
  br i1 %6, label %8, label %7, !dbg !377

7:                                                ; preds = %4
  tail call void @_ZNSt3__115__thread_structD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %5) #11, !dbg !378
  tail call void @_ZdlPv(ptr noundef nonnull %5) #13, !dbg !378
  br label %8, !dbg !380

8:                                                ; preds = %7, %4
  tail call void @_ZdlPv(ptr noundef nonnull %2) #13, !dbg !381
  br label %9, !dbg !382

9:                                                ; preds = %1, %8
  ret void, !dbg !383
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #4 comdat align 2 !dbg !346 {
  %2 = load ptr, ptr %0, align 8, !dbg !384, !tbaa !51
  store ptr null, ptr %0, align 8, !dbg !386, !tbaa !51
  %3 = icmp eq ptr %2, null, !dbg !387
  br i1 %3, label %5, label %4, !dbg !387

4:                                                ; preds = %1
  tail call void @_ZNSt3__115__thread_structD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %2) #11, !dbg !388
  tail call void @_ZdlPv(ptr noundef nonnull %2) #13, !dbg !388
  br label %5, !dbg !390

5:                                                ; preds = %1, %4
  ret void, !dbg !391
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

declare noundef nonnull align 4 dereferenceable(4) ptr @_ZNSt3__119__thread_local_dataEv() local_unnamed_addr #2

; Function Attrs: nounwind
declare i32 @pthread_setspecific(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: nounwind
declare void @_ZNSt3__118condition_variable10notify_oneEv(ptr noundef nonnull align 8 dereferenceable(48)) local_unnamed_addr #3

; Function Attrs: nounwind
declare void @_ZNSt3__115__thread_structD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #3

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__14lockB8ne180100INS_5mutexES1_EEvRT_RT0_(ptr noundef nonnull align 8 dereferenceable(40) %0, ptr noundef nonnull align 8 dereferenceable(40) %1) local_unnamed_addr #0 comdat !dbg !392 {
  tail call void @_ZNSt3__15mutex4lockEv(ptr noundef nonnull align 8 dereferenceable(40) %0), !dbg !393
  %3 = tail call noundef zeroext i1 @_ZNSt3__15mutex8try_lockEv(ptr noundef nonnull align 8 dereferenceable(40) %1) #11, !dbg !395
  br i1 %3, label %10, label %4, !dbg !396

4:                                                ; preds = %2, %7
  tail call void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40) %0) #11, !dbg !397
  %5 = tail call i32 @sched_yield() #11, !dbg !399
  tail call void @_ZNSt3__15mutex4lockEv(ptr noundef nonnull align 8 dereferenceable(40) %1), !dbg !402
  %6 = tail call noundef zeroext i1 @_ZNSt3__15mutex8try_lockEv(ptr noundef nonnull align 8 dereferenceable(40) %0) #11, !dbg !404
  br i1 %6, label %10, label %7, !dbg !405

7:                                                ; preds = %4
  tail call void @_ZNSt3__15mutex6unlockEv(ptr noundef nonnull align 8 dereferenceable(40) %1) #11, !dbg !406
  %8 = tail call i32 @sched_yield() #11, !dbg !408
  tail call void @_ZNSt3__15mutex4lockEv(ptr noundef nonnull align 8 dereferenceable(40) %0), !dbg !393
  %9 = tail call noundef zeroext i1 @_ZNSt3__15mutex8try_lockEv(ptr noundef nonnull align 8 dereferenceable(40) %1) #11, !dbg !395
  br i1 %9, label %10, label %4, !dbg !396, !llvm.loop !410

10:                                               ; preds = %7, %4, %2
  ret void, !dbg !413
}

; Function Attrs: nounwind
declare i32 @sched_yield() local_unnamed_addr #3

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden noundef ptr @_ZNSt3__114__thread_proxyB8ne180100INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEPFvlElEEEEEPvSA_(ptr noundef %0) #0 comdat personality ptr @__gxx_personality_v0 !dbg !414 {
  %2 = alloca %"class.std::__1::unique_ptr.18", align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11, !dbg !415
  store ptr %0, ptr %2, align 8, !dbg !416, !tbaa !212
  %3 = invoke noundef nonnull align 4 dereferenceable(4) ptr @_ZNSt3__119__thread_local_dataEv()
          to label %4 unwind label %17, !dbg !420

4:                                                ; preds = %1
  %5 = load ptr, ptr %0, align 8, !dbg !421, !tbaa !51
  store ptr null, ptr %0, align 8, !dbg !423, !tbaa !51
  %6 = load i32, ptr %3, align 4, !dbg !424, !tbaa !301
  %7 = tail call noundef i32 @pthread_setspecific(i32 noundef %6, ptr noundef %5) #11, !dbg !426
  %8 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !428
  %9 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !433
  %10 = load ptr, ptr %8, align 8, !dbg !436, !tbaa !51
  %11 = load i64, ptr %9, align 8, !dbg !439, !tbaa !144
  invoke void %10(i64 noundef %11)
          to label %12 unwind label %17, !dbg !440

12:                                               ; preds = %4
  %13 = load ptr, ptr %0, align 8, !dbg !441, !tbaa !51
  store ptr null, ptr %0, align 8, !dbg !453, !tbaa !51
  %14 = icmp eq ptr %13, null, !dbg !454
  br i1 %14, label %16, label %15, !dbg !454

15:                                               ; preds = %12
  tail call void @_ZNSt3__115__thread_structD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %13) #11, !dbg !455
  tail call void @_ZdlPv(ptr noundef nonnull %13) #13, !dbg !455
  br label %16, !dbg !457

16:                                               ; preds = %12, %15
  tail call void @_ZdlPv(ptr noundef nonnull %0) #13, !dbg !458
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11, !dbg !459
  ret ptr null, !dbg !459

17:                                               ; preds = %4, %1
  %18 = landingpad { ptr, i32 }
          cleanup, !dbg !459
  call void @_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEPFvlElEEENS3_IS8_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %2) #11, !dbg !459
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11, !dbg !459
  resume { ptr, i32 } %18, !dbg !459
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEPFvlElEEENS3_IS8_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #4 comdat align 2 !dbg !451 {
  %2 = load ptr, ptr %0, align 8, !dbg !460, !tbaa !51
  store ptr null, ptr %0, align 8, !dbg !462, !tbaa !51
  %3 = icmp eq ptr %2, null, !dbg !463
  br i1 %3, label %9, label %4, !dbg !463

4:                                                ; preds = %1
  %5 = load ptr, ptr %2, align 8, !dbg !464, !tbaa !51
  store ptr null, ptr %2, align 8, !dbg !470, !tbaa !51
  %6 = icmp eq ptr %5, null, !dbg !471
  br i1 %6, label %8, label %7, !dbg !471

7:                                                ; preds = %4
  tail call void @_ZNSt3__115__thread_structD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %5) #11, !dbg !472
  tail call void @_ZdlPv(ptr noundef nonnull %5) #13, !dbg !472
  br label %8, !dbg !474

8:                                                ; preds = %7, %4
  tail call void @_ZdlPv(ptr noundef nonnull %2) #13, !dbg !475
  br label %9, !dbg !476

9:                                                ; preds = %1, %8
  ret void, !dbg !477
}

declare void @_ZNSt3__111__call_onceERVmPvPFvS2_E(ptr noundef nonnull align 8 dereferenceable(8), ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define internal void @"_ZNSt3__117__call_once_proxyB8ne180100INS_5tupleIJOZ9init_oncevE3$_0EEEEEvPv"(ptr nocapture readnone %0) #10 !dbg !478 {
  store i32 1, ptr @g_inited, align 4, !dbg !479, !tbaa !62
  ret void, !dbg !488
}

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { inlinehint mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { noreturn "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nounwind }
attributes #12 = { builtin allocsize(0) }
attributes #13 = { builtin nounwind }
attributes #14 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l19_threads_mutex_cv.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "produce_consume", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 27, column: 3, scope: !8)
!12 = !DILocation(line: 8, column: 7, scope: !13, inlinedAt: !14)
!13 = distinct !DISubprogram(name: "Queue", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = distinct !DILocation(line: 27, column: 9, scope: !8)
!15 = !DILocation(line: 8, column: 17, scope: !13, inlinedAt: !14)
!16 = !DILocation(line: 28, column: 3, scope: !8)
!17 = !DILocation(line: 209, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "thread<(lambda at l19_threads_mutex_cv.cpp:28:24), void>", scope: !19, file: !19, line: 207, type: !9, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__thread/thread.h", directory: "")
!20 = distinct !DILocation(line: 28, column: 15, scope: !8)
!21 = !DILocation(line: 209, column: 16, scope: !18, inlinedAt: !20)
!22 = !DILocation(line: 209, column: 20, scope: !18, inlinedAt: !20)
!23 = !DILocation(line: 54, column: 9, scope: !24, inlinedAt: !26)
!24 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::__thread_struct *&, void>", scope: !25, file: !25, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!26 = distinct !DILocation(line: 119, column: 9, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__compressed_pair<std::__1::__thread_struct *&, std::__1::__value_init_tag>", scope: !25, file: !25, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = distinct !DILocation(line: 175, column: 9, scope: !29, inlinedAt: !31)
!29 = distinct !DISubprogram(name: "unique_ptr<true, void>", scope: !30, file: !30, line: 174, type: !9, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/unique_ptr.h", directory: "")
!31 = distinct !DILocation(line: 209, column: 10, scope: !18, inlinedAt: !20)
!32 = !{!33, !34, i64 0}
!33 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_15__thread_structELi0ELb0EEE", !34, i64 0}
!34 = !{!"any pointer", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !DILocation(line: 211, column: 3, scope: !18, inlinedAt: !20)
!38 = !DILocation(line: 211, column: 23, scope: !18, inlinedAt: !20)
!39 = !DILocation(line: 258, column: 20, scope: !40, inlinedAt: !41)
!40 = distinct !DISubprogram(name: "release", scope: !30, file: !30, line: 256, type: !9, scopeLine: 256, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = distinct !DILocation(line: 191, column: 20, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "unique_ptr", scope: !30, file: !30, line: 190, type: !9, scopeLine: 191, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 345, column: 9, scope: !44, inlinedAt: !46)
!44 = distinct !DISubprogram(name: "__tuple_leaf<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void>", scope: !45, file: !45, line: 343, type: !9, scopeLine: 345, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!45 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/tuple", directory: "")
!46 = distinct !DILocation(line: 473, column: 9, scope: !47, inlinedAt: !48)
!47 = distinct !DISubprogram(name: "__tuple_impl<0UL, 1UL, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24), std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24)>", scope: !45, file: !45, line: 469, type: !9, scopeLine: 473, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = distinct !DILocation(line: 620, column: 9, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24), 0>", scope: !45, file: !45, line: 619, type: !9, scopeLine: 624, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 211, column: 27, scope: !18, inlinedAt: !20)
!51 = !{!34, !34, i64 0}
!52 = !DILocation(line: 54, column: 9, scope: !53, inlinedAt: !54)
!53 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::__thread_struct *, void>", scope: !25, file: !25, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!54 = distinct !DILocation(line: 119, column: 9, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "__compressed_pair<std::__1::__thread_struct *, std::__1::default_delete<std::__1::__thread_struct> >", scope: !25, file: !25, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = distinct !DILocation(line: 191, column: 9, scope: !42, inlinedAt: !43)
!57 = !DILocation(line: 473, column: 88, scope: !47, inlinedAt: !48)
!58 = !DILocation(line: 345, column: 9, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "__tuple_leaf<(lambda at l19_threads_mutex_cv.cpp:28:24), void>", scope: !45, file: !45, line: 343, type: !9, scopeLine: 345, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 473, column: 9, scope: !47, inlinedAt: !48)
!61 = !{i64 0, i64 8, !51, i64 8, i64 4, !62}
!62 = !{!63, !63, i64 0}
!63 = !{!"int", !35, i64 0}
!64 = !{i64 0, i64 4, !62}
!65 = !DILocation(line: 54, column: 9, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24)> *&, void>", scope: !25, file: !25, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = distinct !DILocation(line: 119, column: 9, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "__compressed_pair<std::__1::tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24)> *&, std::__1::__value_init_tag>", scope: !25, file: !25, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = distinct !DILocation(line: 175, column: 9, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "unique_ptr<true, void>", scope: !30, file: !30, line: 174, type: !9, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = distinct !DILocation(line: 211, column: 19, scope: !18, inlinedAt: !20)
!72 = !{!73, !34, i64 0}
!73 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEZ15produce_consumeiE3$_0EEELi0ELb0EEE", !34, i64 0}
!74 = !DILocation(line: 317, column: 10, scope: !75, inlinedAt: !77)
!75 = distinct !DISubprogram(name: "__libcpp_thread_create", scope: !76, file: !76, line: 316, type: !9, scopeLine: 316, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__threading_support", directory: "")
!77 = distinct !DILocation(line: 212, column: 14, scope: !18, inlinedAt: !20)
!78 = !DILocation(line: 213, column: 12, scope: !18, inlinedAt: !20)
!79 = !DILocation(line: 213, column: 7, scope: !18, inlinedAt: !20)
!80 = !DILocation(line: 217, column: 1, scope: !18, inlinedAt: !20)
!81 = !DILocation(line: 216, column: 5, scope: !18, inlinedAt: !20)
!82 = !DILocation(line: 32, column: 21, scope: !8)
!83 = !DILocation(line: 32, column: 3, scope: !8)
!84 = !DILocation(line: 0, scope: !8)
!85 = !DILocation(line: 33, column: 12, scope: !8)
!86 = !DILocation(line: 35, column: 1, scope: !8)
!87 = !DILocation(line: 28, column: 15, scope: !8)
!88 = !DILocation(line: 20, column: 5, scope: !89, inlinedAt: !90)
!89 = distinct !DISubprogram(name: "pop", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = distinct !DILocation(line: 32, column: 40, scope: !8)
!91 = !DILocation(line: 40, column: 65, scope: !92, inlinedAt: !94)
!92 = distinct !DISubprogram(name: "unique_lock", scope: !93, file: !93, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__mutex/unique_lock.h", directory: "")
!94 = distinct !DILocation(line: 20, column: 34, scope: !89, inlinedAt: !90)
!95 = !{!96, !34, i64 0}
!96 = !{!"_ZTSNSt3__111unique_lockINS_5mutexEEE", !34, i64 0, !97, i64 8}
!97 = !{!"bool", !35, i64 0}
!98 = !DILocation(line: 40, column: 92, scope: !92, inlinedAt: !94)
!99 = !{!96, !97, i64 8}
!100 = !DILocation(line: 41, column: 11, scope: !92, inlinedAt: !94)
!101 = !DILocation(line: 21, column: 33, scope: !102, inlinedAt: !103)
!102 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!103 = distinct !DILocation(line: 145, column: 11, scope: !104, inlinedAt: !106)
!104 = distinct !DISubprogram(name: "wait<(lambda at l19_threads_mutex_cv.cpp:21:17)>", scope: !105, file: !105, line: 144, type: !9, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!105 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__condition_variable/condition_variable.h", directory: "")
!106 = distinct !DILocation(line: 21, column: 8, scope: !89, inlinedAt: !90)
!107 = !{!108, !63, i64 128}
!108 = !{!"_ZTS5Queue", !35, i64 0, !63, i64 128, !63, i64 132, !109, i64 136, !110, i64 176}
!109 = !{!"_ZTSNSt3__15mutexE", !35, i64 0}
!110 = !{!"_ZTSNSt3__118condition_variableE", !35, i64 0}
!111 = !DILocation(line: 21, column: 41, scope: !102, inlinedAt: !103)
!112 = !{!108, !63, i64 132}
!113 = !DILocation(line: 21, column: 38, scope: !102, inlinedAt: !103)
!114 = !DILocation(line: 145, column: 3, scope: !104, inlinedAt: !106)
!115 = !DILocation(line: 22, column: 22, scope: !89, inlinedAt: !90)
!116 = !DILocation(line: 22, column: 25, scope: !89, inlinedAt: !90)
!117 = !DILocation(line: 22, column: 12, scope: !89, inlinedAt: !90)
!118 = !DILocation(line: 62, column: 9, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "~unique_lock", scope: !93, file: !93, line: 61, type: !9, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = distinct !DILocation(line: 23, column: 3, scope: !89, inlinedAt: !90)
!121 = !DILocation(line: 146, column: 5, scope: !104, inlinedAt: !106)
!122 = distinct !{!122, !114, !123, !124}
!123 = !DILocation(line: 146, column: 14, scope: !104, inlinedAt: !106)
!124 = !{!"llvm.loop.mustprogress"}
!125 = !{i8 0, i8 2}
!126 = !DILocation(line: 63, column: 7, scope: !119, inlinedAt: !120)
!127 = !DILocation(line: 63, column: 13, scope: !119, inlinedAt: !120)
!128 = !DILocation(line: 23, column: 3, scope: !89, inlinedAt: !90)
!129 = !DILocation(line: 32, column: 35, scope: !8)
!130 = !DILocation(line: 32, column: 26, scope: !8)
!131 = distinct !{!131, !83, !132, !124}
!132 = !DILocation(line: 32, column: 44, scope: !8)
!133 = !DILocation(line: 6, column: 8, scope: !134, inlinedAt: !135)
!134 = distinct !DISubprogram(name: "~Queue", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!135 = distinct !DILocation(line: 35, column: 1, scope: !8)
!136 = !DILocation(line: 6, column: 8, scope: !134, inlinedAt: !137)
!137 = distinct !DILocation(line: 35, column: 1, scope: !8)
!138 = distinct !DISubprogram(name: "transfer", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!139 = !DILocation(line: 487, column: 87, scope: !140, inlinedAt: !142)
!140 = distinct !DISubprogram(name: "scoped_lock", scope: !141, file: !141, line: 487, type: !9, scopeLine: 487, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!141 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/mutex", directory: "")
!142 = distinct !DILocation(line: 41, column: 20, scope: !138)
!143 = !DILocation(line: 42, column: 12, scope: !138)
!144 = !{!145, !145, i64 0}
!145 = !{!"long", !35, i64 0}
!146 = !DILocation(line: 429, column: 8, scope: !147, inlinedAt: !148)
!147 = distinct !DISubprogram(name: "__unlock<std::__1::mutex, std::__1::mutex>", scope: !141, file: !141, line: 428, type: !9, scopeLine: 428, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!148 = distinct !DILocation(line: 502, column: 5, scope: !149, inlinedAt: !150)
!149 = distinct !DISubprogram(name: "__unlock_unpack<0UL, 1UL>", scope: !141, file: !141, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!150 = distinct !DILocation(line: 493, column: 5, scope: !151, inlinedAt: !152)
!151 = distinct !DISubprogram(name: "~scoped_lock", scope: !141, file: !141, line: 491, type: !9, scopeLine: 491, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!152 = distinct !DILocation(line: 43, column: 1, scope: !138)
!153 = !DILocation(line: 430, column: 8, scope: !147, inlinedAt: !148)
!154 = !DILocation(line: 43, column: 1, scope: !138)
!155 = distinct !DISubprogram(name: "try_bump", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!156 = !DILocation(line: 46, column: 12, scope: !155)
!157 = !DILocation(line: 46, column: 7, scope: !155)
!158 = !DILocation(line: 47, column: 5, scope: !155)
!159 = !DILocation(line: 48, column: 10, scope: !155)
!160 = !DILocation(line: 49, column: 5, scope: !155)
!161 = !DILocation(line: 52, column: 1, scope: !155)
!162 = distinct !DISubprogram(name: "run_parallel", scope: !1, file: !1, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!163 = !DILocation(line: 55, column: 3, scope: !162)
!164 = !DILocation(line: 55, column: 15, scope: !162)
!165 = !DILocation(line: 55, column: 43, scope: !162)
!166 = !DILocation(line: 55, column: 44, scope: !162)
!167 = !DILocation(line: 55, column: 46, scope: !162)
!168 = !DILocation(line: 55, column: 31, scope: !162)
!169 = !DILocation(line: 56, column: 5, scope: !162)
!170 = !DILocation(line: 57, column: 5, scope: !162)
!171 = !DILocation(line: 58, column: 1, scope: !162)
!172 = distinct !DISubprogram(name: "thread<void (&)(long), long &, void>", scope: !19, file: !19, line: 207, type: !9, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!173 = !DILocation(line: 209, column: 3, scope: !172)
!174 = !DILocation(line: 209, column: 16, scope: !172)
!175 = !DILocation(line: 209, column: 20, scope: !172)
!176 = !DILocation(line: 54, column: 9, scope: !24, inlinedAt: !177)
!177 = distinct !DILocation(line: 119, column: 9, scope: !27, inlinedAt: !178)
!178 = distinct !DILocation(line: 175, column: 9, scope: !29, inlinedAt: !179)
!179 = distinct !DILocation(line: 209, column: 10, scope: !172)
!180 = !DILocation(line: 211, column: 3, scope: !172)
!181 = !DILocation(line: 211, column: 23, scope: !172)
!182 = !DILocation(line: 258, column: 20, scope: !40, inlinedAt: !183)
!183 = distinct !DILocation(line: 191, column: 20, scope: !42, inlinedAt: !184)
!184 = distinct !DILocation(line: 345, column: 9, scope: !44, inlinedAt: !185)
!185 = distinct !DILocation(line: 473, column: 9, scope: !186, inlinedAt: !187)
!186 = distinct !DISubprogram(name: "__tuple_impl<0UL, 1UL, 2UL, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (&)(long), long &>", scope: !45, file: !45, line: 469, type: !9, scopeLine: 473, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!187 = distinct !DILocation(line: 620, column: 9, scope: !188, inlinedAt: !189)
!188 = distinct !DISubprogram(name: "tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (&)(long), long &, 0>", scope: !45, file: !45, line: 619, type: !9, scopeLine: 624, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!189 = distinct !DILocation(line: 211, column: 27, scope: !172)
!190 = !DILocation(line: 54, column: 9, scope: !53, inlinedAt: !191)
!191 = distinct !DILocation(line: 119, column: 9, scope: !55, inlinedAt: !192)
!192 = distinct !DILocation(line: 191, column: 9, scope: !42, inlinedAt: !184)
!193 = !DILocation(line: 473, column: 88, scope: !186, inlinedAt: !187)
!194 = !DILocation(line: 345, column: 9, scope: !195, inlinedAt: !196)
!195 = distinct !DISubprogram(name: "__tuple_leaf<void (&)(long), void>", scope: !45, file: !45, line: 343, type: !9, scopeLine: 345, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!196 = distinct !DILocation(line: 473, column: 9, scope: !186, inlinedAt: !187)
!197 = !{!198, !34, i64 0}
!198 = !{!"_ZTSNSt3__112__tuple_leafILm1EPFvlELb0EEE", !34, i64 0}
!199 = !DILocation(line: 345, column: 18, scope: !200, inlinedAt: !201)
!200 = distinct !DISubprogram(name: "__tuple_leaf<long &, void>", scope: !45, file: !45, line: 343, type: !9, scopeLine: 345, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!201 = distinct !DILocation(line: 473, column: 9, scope: !186, inlinedAt: !187)
!202 = !DILocation(line: 345, column: 9, scope: !200, inlinedAt: !201)
!203 = !{!204, !145, i64 0}
!204 = !{!"_ZTSNSt3__112__tuple_leafILm2ElLb0EEE", !145, i64 0}
!205 = !DILocation(line: 54, column: 9, scope: !206, inlinedAt: !207)
!206 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long> *&, void>", scope: !25, file: !25, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!207 = distinct !DILocation(line: 119, column: 9, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "__compressed_pair<std::__1::tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long> *&, std::__1::__value_init_tag>", scope: !25, file: !25, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 175, column: 9, scope: !210, inlinedAt: !211)
!210 = distinct !DISubprogram(name: "unique_ptr<true, void>", scope: !30, file: !30, line: 174, type: !9, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!211 = distinct !DILocation(line: 211, column: 19, scope: !172)
!212 = !{!213, !34, i64 0}
!213 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEPFvlElEEELi0ELb0EEE", !34, i64 0}
!214 = !DILocation(line: 317, column: 10, scope: !75, inlinedAt: !215)
!215 = distinct !DILocation(line: 212, column: 14, scope: !172)
!216 = !DILocation(line: 213, column: 12, scope: !172)
!217 = !DILocation(line: 213, column: 7, scope: !172)
!218 = !DILocation(line: 217, column: 1, scope: !172)
!219 = !DILocation(line: 216, column: 5, scope: !172)
!220 = distinct !DISubprogram(name: "thread<void (&)(long), long, void>", scope: !19, file: !19, line: 207, type: !9, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!221 = !DILocation(line: 209, column: 3, scope: !220)
!222 = !DILocation(line: 209, column: 16, scope: !220)
!223 = !DILocation(line: 209, column: 20, scope: !220)
!224 = !DILocation(line: 54, column: 9, scope: !24, inlinedAt: !225)
!225 = distinct !DILocation(line: 119, column: 9, scope: !27, inlinedAt: !226)
!226 = distinct !DILocation(line: 175, column: 9, scope: !29, inlinedAt: !227)
!227 = distinct !DILocation(line: 209, column: 10, scope: !220)
!228 = !DILocation(line: 211, column: 3, scope: !220)
!229 = !DILocation(line: 211, column: 23, scope: !220)
!230 = !DILocation(line: 258, column: 20, scope: !40, inlinedAt: !231)
!231 = distinct !DILocation(line: 191, column: 20, scope: !42, inlinedAt: !232)
!232 = distinct !DILocation(line: 345, column: 9, scope: !44, inlinedAt: !233)
!233 = distinct !DILocation(line: 473, column: 9, scope: !234, inlinedAt: !235)
!234 = distinct !DISubprogram(name: "__tuple_impl<0UL, 1UL, 2UL, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (&)(long), long>", scope: !45, file: !45, line: 469, type: !9, scopeLine: 473, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!235 = distinct !DILocation(line: 620, column: 9, scope: !236, inlinedAt: !237)
!236 = distinct !DISubprogram(name: "tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (&)(long), long, 0>", scope: !45, file: !45, line: 619, type: !9, scopeLine: 624, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!237 = distinct !DILocation(line: 211, column: 27, scope: !220)
!238 = !DILocation(line: 54, column: 9, scope: !53, inlinedAt: !239)
!239 = distinct !DILocation(line: 119, column: 9, scope: !55, inlinedAt: !240)
!240 = distinct !DILocation(line: 191, column: 9, scope: !42, inlinedAt: !232)
!241 = !DILocation(line: 473, column: 88, scope: !234, inlinedAt: !235)
!242 = !DILocation(line: 345, column: 9, scope: !195, inlinedAt: !243)
!243 = distinct !DILocation(line: 473, column: 9, scope: !234, inlinedAt: !235)
!244 = !DILocation(line: 345, column: 18, scope: !245, inlinedAt: !246)
!245 = distinct !DISubprogram(name: "__tuple_leaf<long, void>", scope: !45, file: !45, line: 343, type: !9, scopeLine: 345, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!246 = distinct !DILocation(line: 473, column: 9, scope: !234, inlinedAt: !235)
!247 = !DILocation(line: 345, column: 9, scope: !245, inlinedAt: !246)
!248 = !DILocation(line: 54, column: 9, scope: !206, inlinedAt: !249)
!249 = distinct !DILocation(line: 119, column: 9, scope: !208, inlinedAt: !250)
!250 = distinct !DILocation(line: 175, column: 9, scope: !210, inlinedAt: !251)
!251 = distinct !DILocation(line: 211, column: 19, scope: !220)
!252 = !DILocation(line: 317, column: 10, scope: !75, inlinedAt: !253)
!253 = distinct !DILocation(line: 212, column: 14, scope: !220)
!254 = !DILocation(line: 213, column: 12, scope: !220)
!255 = !DILocation(line: 213, column: 7, scope: !220)
!256 = !DILocation(line: 217, column: 1, scope: !220)
!257 = !DILocation(line: 216, column: 5, scope: !220)
!258 = distinct !DISubprogram(name: "init_once", scope: !1, file: !1, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!259 = !DILocation(line: 62, column: 43, scope: !258)
!260 = !DILocation(line: 92, column: 10, scope: !261, inlinedAt: !263)
!261 = distinct !DISubprogram(name: "__libcpp_acquire_load<unsigned long>", scope: !262, file: !262, line: 89, type: !9, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!262 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/shared_ptr.h", directory: "")
!263 = distinct !DILocation(line: 127, column: 7, scope: !264, inlinedAt: !266)
!264 = distinct !DISubprogram(name: "call_once<(lambda at l19_threads_mutex_cv.cpp:62:43)>", scope: !265, file: !265, line: 126, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!265 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__mutex/once_flag.h", directory: "")
!266 = distinct !DILocation(line: 62, column: 20, scope: !258)
!267 = !DILocation(line: 127, column: 47, scope: !264, inlinedAt: !266)
!268 = !DILocation(line: 127, column: 7, scope: !264, inlinedAt: !266)
!269 = !DILocation(line: 129, column: 5, scope: !264, inlinedAt: !266)
!270 = !DILocation(line: 345, column: 9, scope: !271, inlinedAt: !272)
!271 = distinct !DISubprogram(name: "__tuple_leaf<(lambda at l19_threads_mutex_cv.cpp:62:43), void>", scope: !45, file: !45, line: 343, type: !9, scopeLine: 345, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!272 = distinct !DILocation(line: 473, column: 9, scope: !273, inlinedAt: !274)
!273 = distinct !DISubprogram(name: "__tuple_impl<0UL, (lambda at l19_threads_mutex_cv.cpp:62:43) &&, (lambda at l19_threads_mutex_cv.cpp:62:43)>", scope: !45, file: !45, line: 469, type: !9, scopeLine: 473, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!274 = distinct !DILocation(line: 620, column: 9, scope: !275, inlinedAt: !276)
!275 = distinct !DISubprogram(name: "tuple<(lambda at l19_threads_mutex_cv.cpp:62:43), 0>", scope: !45, file: !45, line: 619, type: !9, scopeLine: 624, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!276 = distinct !DILocation(line: 129, column: 9, scope: !264, inlinedAt: !266)
!277 = !DILocation(line: 130, column: 5, scope: !264, inlinedAt: !266)
!278 = !DILocation(line: 87, column: 64, scope: !279, inlinedAt: !280)
!279 = distinct !DISubprogram(name: "__call_once_param", scope: !265, file: !265, line: 87, type: !9, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!280 = distinct !DILocation(line: 130, column: 28, scope: !264, inlinedAt: !266)
!281 = !DILocation(line: 131, column: 5, scope: !264, inlinedAt: !266)
!282 = !DILocation(line: 132, column: 3, scope: !264, inlinedAt: !266)
!283 = !DILocation(line: 62, column: 20, scope: !258)
!284 = !DILocation(line: 62, column: 66, scope: !258)
!285 = distinct !DISubprogram(name: "hw_threads", scope: !1, file: !1, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!286 = !DILocation(line: 63, column: 32, scope: !285)
!287 = !DILocation(line: 63, column: 25, scope: !285)
!288 = distinct !DISubprogram(name: "__thread_proxy<std::__1::tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24)> >", scope: !19, file: !19, line: 197, type: !9, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!289 = !DILocation(line: 199, column: 3, scope: !288)
!290 = !DILocation(line: 54, column: 9, scope: !66, inlinedAt: !291)
!291 = distinct !DILocation(line: 119, column: 9, scope: !68, inlinedAt: !292)
!292 = distinct !DILocation(line: 175, column: 9, scope: !70, inlinedAt: !293)
!293 = distinct !DILocation(line: 199, column: 19, scope: !288)
!294 = !DILocation(line: 200, column: 3, scope: !288)
!295 = !DILocation(line: 257, column: 29, scope: !40, inlinedAt: !296)
!296 = distinct !DILocation(line: 200, column: 61, scope: !288)
!297 = !DILocation(line: 258, column: 20, scope: !40, inlinedAt: !296)
!298 = !DILocation(line: 111, column: 25, scope: !299, inlinedAt: !300)
!299 = distinct !DISubprogram(name: "set_pointer", scope: !19, file: !19, line: 109, type: !9, scopeLine: 109, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!300 = distinct !DILocation(line: 200, column: 25, scope: !288)
!301 = !{!302, !63, i64 0}
!302 = !{!"_ZTSNSt3__121__thread_specific_ptrINS_15__thread_structEEE", !63, i64 0}
!303 = !DILocation(line: 352, column: 66, scope: !304, inlinedAt: !305)
!304 = distinct !DISubprogram(name: "__libcpp_tls_set", scope: !76, file: !76, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!305 = distinct !DILocation(line: 111, column: 3, scope: !299, inlinedAt: !300)
!306 = !DILocation(line: 1072, column: 48, scope: !307, inlinedAt: !308)
!307 = distinct !DISubprogram(name: "get<1UL, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24)>", scope: !45, file: !45, line: 1070, type: !9, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!308 = distinct !DILocation(line: 193, column: 27, scope: !309, inlinedAt: !310)
!309 = distinct !DISubprogram(name: "__thread_execute<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, (lambda at l19_threads_mutex_cv.cpp:28:24)>", scope: !19, file: !19, line: 192, type: !9, scopeLine: 192, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!310 = distinct !DILocation(line: 202, column: 3, scope: !288)
!311 = !DILocation(line: 29, column: 25, scope: !312, inlinedAt: !313)
!312 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!313 = distinct !DILocation(line: 344, column: 25, scope: !314, inlinedAt: !316)
!314 = distinct !DISubprogram(name: "__invoke<(lambda at l19_threads_mutex_cv.cpp:28:24)>", scope: !315, file: !315, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!315 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__type_traits/invoke.h", directory: "")
!316 = distinct !DILocation(line: 193, column: 3, scope: !309, inlinedAt: !310)
!317 = !{!318, !63, i64 8}
!318 = !{!"_ZTSZ15produce_consumeiE3$_0", !34, i64 0, !63, i64 8}
!319 = !DILocation(line: 29, column: 23, scope: !312, inlinedAt: !313)
!320 = !DILocation(line: 29, column: 5, scope: !312, inlinedAt: !313)
!321 = !DILocation(line: 29, column: 33, scope: !312, inlinedAt: !313)
!322 = !{!318, !34, i64 0}
!323 = !DILocation(line: 14, column: 38, scope: !324, inlinedAt: !325)
!324 = distinct !DISubprogram(name: "push", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!325 = distinct !DILocation(line: 29, column: 35, scope: !312, inlinedAt: !313)
!326 = !DILocation(line: 35, column: 10, scope: !327, inlinedAt: !329)
!327 = distinct !DISubprogram(name: "lock_guard", scope: !328, file: !328, line: 32, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!328 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__mutex/lock_guard.h", directory: "")
!329 = distinct !DILocation(line: 14, column: 35, scope: !324, inlinedAt: !325)
!330 = !DILocation(line: 15, column: 13, scope: !324, inlinedAt: !325)
!331 = !DILocation(line: 15, column: 17, scope: !324, inlinedAt: !325)
!332 = !DILocation(line: 15, column: 20, scope: !324, inlinedAt: !325)
!333 = !DILocation(line: 15, column: 7, scope: !324, inlinedAt: !325)
!334 = !DILocation(line: 15, column: 26, scope: !324, inlinedAt: !325)
!335 = !DILocation(line: 41, column: 101, scope: !336, inlinedAt: !337)
!336 = distinct !DISubprogram(name: "~lock_guard", scope: !328, file: !328, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!337 = distinct !DILocation(line: 16, column: 5, scope: !324, inlinedAt: !325)
!338 = !DILocation(line: 17, column: 5, scope: !324, inlinedAt: !325)
!339 = !DILocation(line: 17, column: 8, scope: !324, inlinedAt: !325)
!340 = !DILocation(line: 29, column: 28, scope: !312, inlinedAt: !313)
!341 = distinct !{!341, !320, !342, !124}
!342 = !DILocation(line: 29, column: 41, scope: !312, inlinedAt: !313)
!343 = !DILocation(line: 263, column: 29, scope: !344, inlinedAt: !345)
!344 = distinct !DISubprogram(name: "reset", scope: !30, file: !30, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!345 = distinct !DILocation(line: 236, column: 71, scope: !346, inlinedAt: !347)
!346 = distinct !DISubprogram(name: "~unique_ptr", scope: !30, file: !30, line: 236, type: !9, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!347 = distinct !DILocation(line: 305, column: 7, scope: !348, inlinedAt: !349)
!348 = distinct !DISubprogram(name: "~__tuple_leaf", scope: !45, file: !45, line: 305, type: !9, scopeLine: 305, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!349 = distinct !DILocation(line: 533, column: 28, scope: !350, inlinedAt: !351)
!350 = distinct !DISubprogram(name: "~tuple", scope: !45, file: !45, line: 533, type: !9, scopeLine: 533, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!351 = distinct !DILocation(line: 66, column: 5, scope: !352, inlinedAt: !353)
!352 = distinct !DISubprogram(name: "operator()", scope: !30, file: !30, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!353 = distinct !DILocation(line: 266, column: 7, scope: !354, inlinedAt: !355)
!354 = distinct !DISubprogram(name: "reset", scope: !30, file: !30, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!355 = distinct !DILocation(line: 236, column: 71, scope: !356, inlinedAt: !357)
!356 = distinct !DISubprogram(name: "~unique_ptr", scope: !30, file: !30, line: 236, type: !9, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!357 = distinct !DILocation(line: 204, column: 1, scope: !288)
!358 = !DILocation(line: 264, column: 20, scope: !344, inlinedAt: !345)
!359 = !DILocation(line: 265, column: 9, scope: !344, inlinedAt: !345)
!360 = !DILocation(line: 66, column: 5, scope: !361, inlinedAt: !362)
!361 = distinct !DISubprogram(name: "operator()", scope: !30, file: !30, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!362 = distinct !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !345)
!363 = !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !345)
!364 = !DILocation(line: 66, column: 5, scope: !352, inlinedAt: !353)
!365 = !DILocation(line: 204, column: 1, scope: !288)
!366 = !DILocation(line: 263, column: 29, scope: !354, inlinedAt: !367)
!367 = distinct !DILocation(line: 236, column: 71, scope: !356)
!368 = !DILocation(line: 264, column: 20, scope: !354, inlinedAt: !367)
!369 = !DILocation(line: 265, column: 9, scope: !354, inlinedAt: !367)
!370 = !DILocation(line: 263, column: 29, scope: !344, inlinedAt: !371)
!371 = distinct !DILocation(line: 236, column: 71, scope: !346, inlinedAt: !372)
!372 = distinct !DILocation(line: 305, column: 7, scope: !348, inlinedAt: !373)
!373 = distinct !DILocation(line: 533, column: 28, scope: !350, inlinedAt: !374)
!374 = distinct !DILocation(line: 66, column: 5, scope: !352, inlinedAt: !375)
!375 = distinct !DILocation(line: 266, column: 7, scope: !354, inlinedAt: !367)
!376 = !DILocation(line: 264, column: 20, scope: !344, inlinedAt: !371)
!377 = !DILocation(line: 265, column: 9, scope: !344, inlinedAt: !371)
!378 = !DILocation(line: 66, column: 5, scope: !361, inlinedAt: !379)
!379 = distinct !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !371)
!380 = !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !371)
!381 = !DILocation(line: 66, column: 5, scope: !352, inlinedAt: !375)
!382 = !DILocation(line: 266, column: 7, scope: !354, inlinedAt: !367)
!383 = !DILocation(line: 236, column: 80, scope: !356)
!384 = !DILocation(line: 263, column: 29, scope: !344, inlinedAt: !385)
!385 = distinct !DILocation(line: 236, column: 71, scope: !346)
!386 = !DILocation(line: 264, column: 20, scope: !344, inlinedAt: !385)
!387 = !DILocation(line: 265, column: 9, scope: !344, inlinedAt: !385)
!388 = !DILocation(line: 66, column: 5, scope: !361, inlinedAt: !389)
!389 = distinct !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !385)
!390 = !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !385)
!391 = !DILocation(line: 236, column: 80, scope: !346)
!392 = distinct !DISubprogram(name: "lock<std::__1::mutex, std::__1::mutex>", scope: !141, file: !141, line: 358, type: !9, scopeLine: 358, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!393 = !DILocation(line: 41, column: 11, scope: !92, inlinedAt: !394)
!394 = distinct !DILocation(line: 361, column: 24, scope: !392)
!395 = !DILocation(line: 362, column: 16, scope: !392)
!396 = !DILocation(line: 362, column: 11, scope: !392)
!397 = !DILocation(line: 63, column: 13, scope: !119, inlinedAt: !398)
!398 = distinct !DILocation(line: 366, column: 5, scope: !392)
!399 = !DILocation(line: 337, column: 32, scope: !400, inlinedAt: !401)
!400 = distinct !DISubprogram(name: "__libcpp_thread_yield", scope: !76, file: !76, line: 337, type: !9, scopeLine: 337, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!401 = distinct !DILocation(line: 367, column: 5, scope: !392)
!402 = !DILocation(line: 41, column: 11, scope: !92, inlinedAt: !403)
!403 = distinct !DILocation(line: 369, column: 24, scope: !392)
!404 = !DILocation(line: 370, column: 16, scope: !392)
!405 = !DILocation(line: 370, column: 11, scope: !392)
!406 = !DILocation(line: 63, column: 13, scope: !119, inlinedAt: !407)
!407 = distinct !DILocation(line: 374, column: 5, scope: !392)
!408 = !DILocation(line: 337, column: 32, scope: !400, inlinedAt: !409)
!409 = distinct !DILocation(line: 375, column: 5, scope: !392)
!410 = distinct !{!410, !411, !412, !124}
!411 = !DILocation(line: 359, column: 3, scope: !392)
!412 = !DILocation(line: 376, column: 3, scope: !392)
!413 = !DILocation(line: 377, column: 1, scope: !392)
!414 = distinct !DISubprogram(name: "__thread_proxy<std::__1::tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long> >", scope: !19, file: !19, line: 197, type: !9, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!415 = !DILocation(line: 199, column: 3, scope: !414)
!416 = !DILocation(line: 54, column: 9, scope: !206, inlinedAt: !417)
!417 = distinct !DILocation(line: 119, column: 9, scope: !208, inlinedAt: !418)
!418 = distinct !DILocation(line: 175, column: 9, scope: !210, inlinedAt: !419)
!419 = distinct !DILocation(line: 199, column: 19, scope: !414)
!420 = !DILocation(line: 200, column: 3, scope: !414)
!421 = !DILocation(line: 257, column: 29, scope: !40, inlinedAt: !422)
!422 = distinct !DILocation(line: 200, column: 61, scope: !414)
!423 = !DILocation(line: 258, column: 20, scope: !40, inlinedAt: !422)
!424 = !DILocation(line: 111, column: 25, scope: !299, inlinedAt: !425)
!425 = distinct !DILocation(line: 200, column: 25, scope: !414)
!426 = !DILocation(line: 352, column: 66, scope: !304, inlinedAt: !427)
!427 = distinct !DILocation(line: 111, column: 3, scope: !299, inlinedAt: !425)
!428 = !DILocation(line: 1072, column: 48, scope: !429, inlinedAt: !430)
!429 = distinct !DISubprogram(name: "get<1UL, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long>", scope: !45, file: !45, line: 1070, type: !9, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!430 = distinct !DILocation(line: 193, column: 27, scope: !431, inlinedAt: !432)
!431 = distinct !DISubprogram(name: "__thread_execute<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long, 2UL>", scope: !19, file: !19, line: 192, type: !9, scopeLine: 192, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!432 = distinct !DILocation(line: 202, column: 3, scope: !414)
!433 = !DILocation(line: 1072, column: 48, scope: !434, inlinedAt: !435)
!434 = distinct !DISubprogram(name: "get<2UL, std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct> >, void (*)(long), long>", scope: !45, file: !45, line: 1070, type: !9, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!435 = distinct !DILocation(line: 193, column: 56, scope: !431, inlinedAt: !432)
!436 = !DILocation(line: 344, column: 44, scope: !437, inlinedAt: !438)
!437 = distinct !DISubprogram(name: "__invoke<void (*)(long), long>", scope: !315, file: !315, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!438 = distinct !DILocation(line: 193, column: 3, scope: !431, inlinedAt: !432)
!439 = !DILocation(line: 344, column: 70, scope: !437, inlinedAt: !438)
!440 = !DILocation(line: 344, column: 25, scope: !437, inlinedAt: !438)
!441 = !DILocation(line: 263, column: 29, scope: !344, inlinedAt: !442)
!442 = distinct !DILocation(line: 236, column: 71, scope: !346, inlinedAt: !443)
!443 = distinct !DILocation(line: 305, column: 7, scope: !348, inlinedAt: !444)
!444 = distinct !DILocation(line: 533, column: 28, scope: !445, inlinedAt: !446)
!445 = distinct !DISubprogram(name: "~tuple", scope: !45, file: !45, line: 533, type: !9, scopeLine: 533, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!446 = distinct !DILocation(line: 66, column: 5, scope: !447, inlinedAt: !448)
!447 = distinct !DISubprogram(name: "operator()", scope: !30, file: !30, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!448 = distinct !DILocation(line: 266, column: 7, scope: !449, inlinedAt: !450)
!449 = distinct !DISubprogram(name: "reset", scope: !30, file: !30, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!450 = distinct !DILocation(line: 236, column: 71, scope: !451, inlinedAt: !452)
!451 = distinct !DISubprogram(name: "~unique_ptr", scope: !30, file: !30, line: 236, type: !9, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!452 = distinct !DILocation(line: 204, column: 1, scope: !414)
!453 = !DILocation(line: 264, column: 20, scope: !344, inlinedAt: !442)
!454 = !DILocation(line: 265, column: 9, scope: !344, inlinedAt: !442)
!455 = !DILocation(line: 66, column: 5, scope: !361, inlinedAt: !456)
!456 = distinct !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !442)
!457 = !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !442)
!458 = !DILocation(line: 66, column: 5, scope: !447, inlinedAt: !448)
!459 = !DILocation(line: 204, column: 1, scope: !414)
!460 = !DILocation(line: 263, column: 29, scope: !449, inlinedAt: !461)
!461 = distinct !DILocation(line: 236, column: 71, scope: !451)
!462 = !DILocation(line: 264, column: 20, scope: !449, inlinedAt: !461)
!463 = !DILocation(line: 265, column: 9, scope: !449, inlinedAt: !461)
!464 = !DILocation(line: 263, column: 29, scope: !344, inlinedAt: !465)
!465 = distinct !DILocation(line: 236, column: 71, scope: !346, inlinedAt: !466)
!466 = distinct !DILocation(line: 305, column: 7, scope: !348, inlinedAt: !467)
!467 = distinct !DILocation(line: 533, column: 28, scope: !445, inlinedAt: !468)
!468 = distinct !DILocation(line: 66, column: 5, scope: !447, inlinedAt: !469)
!469 = distinct !DILocation(line: 266, column: 7, scope: !449, inlinedAt: !461)
!470 = !DILocation(line: 264, column: 20, scope: !344, inlinedAt: !465)
!471 = !DILocation(line: 265, column: 9, scope: !344, inlinedAt: !465)
!472 = !DILocation(line: 66, column: 5, scope: !361, inlinedAt: !473)
!473 = distinct !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !465)
!474 = !DILocation(line: 266, column: 7, scope: !344, inlinedAt: !465)
!475 = !DILocation(line: 66, column: 5, scope: !447, inlinedAt: !469)
!476 = !DILocation(line: 266, column: 7, scope: !449, inlinedAt: !461)
!477 = !DILocation(line: 236, column: 80, scope: !451)
!478 = distinct !DISubprogram(name: "__call_once_proxy<std::__1::tuple<(lambda at l19_threads_mutex_cv.cpp:62:43) &&> >", scope: !265, file: !265, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!479 = !DILocation(line: 62, column: 57, scope: !480, inlinedAt: !481)
!480 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!481 = distinct !DILocation(line: 344, column: 25, scope: !482, inlinedAt: !483)
!482 = distinct !DISubprogram(name: "__invoke<(lambda at l19_threads_mutex_cv.cpp:62:43)>", scope: !315, file: !315, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!483 = distinct !DILocation(line: 97, column: 5, scope: !484, inlinedAt: !485)
!484 = distinct !DISubprogram(name: "__execute<>", scope: !265, file: !265, line: 96, type: !9, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!485 = distinct !DILocation(line: 91, column: 5, scope: !486, inlinedAt: !487)
!486 = distinct !DISubprogram(name: "operator()", scope: !265, file: !265, line: 89, type: !9, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!487 = distinct !DILocation(line: 118, column: 3, scope: !478)
!488 = !DILocation(line: 119, column: 1, scope: !478)
