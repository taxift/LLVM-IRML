; ModuleID = 'l06_raii_unwinding.cpp'
source_filename = "l06_raii_unwinding.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Guard = type { i32 }
%struct.Composite = type <{ %struct.Guard, [4 x i8], %struct.Resource, %struct.Guard, [4 x i8] }>
%struct.Resource = type { ptr }

$_ZN5GuardD2Ev = comdat any

$__clang_call_terminate = comdat any

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z5chaini(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = alloca %struct.Guard, align 4
  %3 = alloca %struct.Guard, align 4
  %4 = alloca %struct.Guard, align 4
  %5 = alloca %struct.Guard, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #8, !dbg !11
  store i32 1, ptr %2, align 4, !dbg !12, !tbaa !15
  tail call void @log_event(i32 noundef 1), !dbg !20
  %6 = invoke noalias noundef nonnull dereferenceable(64) ptr @_Znam(i64 noundef 64) #9
          to label %7 unwind label %23, !dbg !21

7:                                                ; preds = %1
  %8 = invoke i32 @external_work(i32 noundef %0)
          to label %9 unwind label %25, !dbg !24

9:                                                ; preds = %7
  store i32 %8, ptr %6, align 4, !dbg !25, !tbaa !26
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #8, !dbg !27
  store i32 2, ptr %3, align 4, !dbg !28, !tbaa !15
  invoke void @log_event(i32 noundef 2)
          to label %10 unwind label %27, !dbg !30

10:                                               ; preds = %9
  %11 = load i32, ptr %6, align 4, !dbg !31, !tbaa !26
  %12 = icmp sgt i32 %11, 10, !dbg !32
  br i1 %12, label %13, label %35, !dbg !31

13:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #8, !dbg !33
  store i32 3, ptr %4, align 4, !dbg !34, !tbaa !15
  invoke void @log_event(i32 noundef 3)
          to label %14 unwind label %29, !dbg !36

14:                                               ; preds = %13
  %15 = load i32, ptr %6, align 4, !dbg !37, !tbaa !26
  %16 = invoke i32 @external_work(i32 noundef %15)
          to label %17 unwind label %31, !dbg !38

17:                                               ; preds = %14
  %18 = getelementptr inbounds i32, ptr %6, i64 1, !dbg !39
  store i32 %16, ptr %18, align 4, !dbg !40, !tbaa !26
  invoke void @log_event(i32 noundef -3)
          to label %22 unwind label %19, !dbg !41

19:                                               ; preds = %17
  %20 = landingpad { ptr, i32 }
          catch ptr null, !dbg !41
  %21 = extractvalue { ptr, i32 } %20, 0, !dbg !41
  tail call void @__clang_call_terminate(ptr %21) #10, !dbg !41
  unreachable, !dbg !41

22:                                               ; preds = %17
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #8, !dbg !44
  br label %51

23:                                               ; preds = %1
  %24 = landingpad { ptr, i32 }
          cleanup, !dbg !45
  br label %67, !dbg !45

25:                                               ; preds = %7
  %26 = landingpad { ptr, i32 }
          cleanup, !dbg !45
  br label %65, !dbg !45

27:                                               ; preds = %9
  %28 = landingpad { ptr, i32 }
          cleanup, !dbg !45
  br label %63, !dbg !45

29:                                               ; preds = %13
  %30 = landingpad { ptr, i32 }
          cleanup, !dbg !45
  br label %33, !dbg !45

31:                                               ; preds = %14
  %32 = landingpad { ptr, i32 }
          cleanup, !dbg !45
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %4) #8, !dbg !44
  br label %33, !dbg !44

33:                                               ; preds = %31, %29
  %34 = phi { ptr, i32 } [ %32, %31 ], [ %30, %29 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #8, !dbg !44
  br label %61, !dbg !44

35:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #8, !dbg !46
  store i32 4, ptr %5, align 4, !dbg !47, !tbaa !15
  invoke void @log_event(i32 noundef 4)
          to label %36 unwind label %45, !dbg !49

36:                                               ; preds = %35
  %37 = load i32, ptr %6, align 4, !dbg !50, !tbaa !26
  %38 = add nsw i32 %37, 1, !dbg !51
  %39 = invoke i32 @external_work(i32 noundef %38)
          to label %40 unwind label %47, !dbg !52

40:                                               ; preds = %36
  invoke void @log_event(i32 noundef -4)
          to label %44 unwind label %41, !dbg !53

41:                                               ; preds = %40
  %42 = landingpad { ptr, i32 }
          catch ptr null, !dbg !53
  %43 = extractvalue { ptr, i32 } %42, 0, !dbg !53
  tail call void @__clang_call_terminate(ptr %43) #10, !dbg !53
  unreachable, !dbg !53

44:                                               ; preds = %40
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #8, !dbg !45
  br label %51

45:                                               ; preds = %35
  %46 = landingpad { ptr, i32 }
          cleanup, !dbg !45
  br label %49, !dbg !45

47:                                               ; preds = %36
  %48 = landingpad { ptr, i32 }
          cleanup, !dbg !45
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %5) #8, !dbg !45
  br label %49, !dbg !45

49:                                               ; preds = %47, %45
  %50 = phi { ptr, i32 } [ %48, %47 ], [ %46, %45 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #8, !dbg !45
  br label %61, !dbg !45

51:                                               ; preds = %44, %22
  %52 = phi i32 [ %16, %22 ], [ %39, %44 ], !dbg !55
  invoke void @log_event(i32 noundef -2)
          to label %56 unwind label %53, !dbg !56

53:                                               ; preds = %51
  %54 = landingpad { ptr, i32 }
          catch ptr null, !dbg !56
  %55 = extractvalue { ptr, i32 } %54, 0, !dbg !56
  tail call void @__clang_call_terminate(ptr %55) #10, !dbg !56
  unreachable, !dbg !56

56:                                               ; preds = %51
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #8, !dbg !45
  tail call void @_ZdaPv(ptr noundef nonnull %6) #11, !dbg !58
  invoke void @log_event(i32 noundef -1)
          to label %60 unwind label %57, !dbg !61

57:                                               ; preds = %56
  %58 = landingpad { ptr, i32 }
          catch ptr null, !dbg !61
  %59 = extractvalue { ptr, i32 } %58, 0, !dbg !61
  tail call void @__clang_call_terminate(ptr %59) #10, !dbg !61
  unreachable, !dbg !61

60:                                               ; preds = %56
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #8, !dbg !45
  ret i32 %52, !dbg !45

61:                                               ; preds = %49, %33
  %62 = phi { ptr, i32 } [ %34, %33 ], [ %50, %49 ]
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %3) #8, !dbg !45
  br label %63, !dbg !45

63:                                               ; preds = %61, %27
  %64 = phi { ptr, i32 } [ %62, %61 ], [ %28, %27 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #8, !dbg !45
  br label %65, !dbg !45

65:                                               ; preds = %63, %25
  %66 = phi { ptr, i32 } [ %64, %63 ], [ %26, %25 ]
  call void @_ZdaPv(ptr noundef nonnull %6) #11, !dbg !63
  br label %67, !dbg !45

67:                                               ; preds = %65, %23
  %68 = phi { ptr, i32 } [ %66, %65 ], [ %24, %23 ]
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %2) #8, !dbg !45
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #8, !dbg !45
  resume { ptr, i32 } %68, !dbg !45
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare i32 @__gxx_personality_v0(...)

declare i32 @external_work(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %0) unnamed_addr #3 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !42 {
  %2 = load i32, ptr %0, align 4, !dbg !65, !tbaa !15
  %3 = sub nsw i32 0, %2, !dbg !66
  invoke void @log_event(i32 noundef %3)
          to label %4 unwind label %5, !dbg !67

4:                                                ; preds = %1
  ret void, !dbg !68

5:                                                ; preds = %1
  %6 = landingpad { ptr, i32 }
          catch ptr null, !dbg !67
  %7 = extractvalue { ptr, i32 } %6, 0, !dbg !67
  tail call void @__clang_call_terminate(ptr %7) #10, !dbg !67
  unreachable, !dbg !67
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z16arrays_of_guardsi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !69 {
  %2 = alloca [3 x %struct.Guard], align 4
  call void @llvm.lifetime.start.p0(i64 12, ptr nonnull %2) #8, !dbg !70
  store i32 10, ptr %2, align 4, !dbg !71, !tbaa !15
  tail call void @log_event(i32 noundef 10), !dbg !73
  %3 = getelementptr inbounds %struct.Guard, ptr %2, i64 1, !dbg !74
  store i32 11, ptr %3, align 4, !dbg !75, !tbaa !15
  invoke void @log_event(i32 noundef 11)
          to label %4 unwind label %13, !dbg !77

4:                                                ; preds = %1
  %5 = getelementptr inbounds %struct.Guard, ptr %2, i64 2, !dbg !74
  store i32 12, ptr %5, align 4, !dbg !78, !tbaa !15
  invoke void @log_event(i32 noundef 12)
          to label %6 unwind label %13, !dbg !80

6:                                                ; preds = %4
  %7 = invoke i32 @external_work(i32 noundef %0)
          to label %8 unwind label %20, !dbg !81

8:                                                ; preds = %6
  %9 = load i32, ptr %3, align 4, !dbg !82, !tbaa !15
  %10 = getelementptr inbounds %struct.Guard, ptr %2, i64 2, !dbg !83
  %11 = load i32, ptr %10, align 4, !dbg !84, !tbaa !15
  %12 = sub nsw i32 0, %11, !dbg !86
  invoke void @log_event(i32 noundef %12)
          to label %27 unwind label %24, !dbg !87

13:                                               ; preds = %4, %1
  %14 = phi ptr [ %3, %1 ], [ %5, %4 ], !dbg !74
  %15 = landingpad { ptr, i32 }
          cleanup, !dbg !83
  br label %16

16:                                               ; preds = %13, %16
  %17 = phi ptr [ %14, %13 ], [ %18, %16 ], !dbg !74
  %18 = getelementptr inbounds %struct.Guard, ptr %17, i64 -1, !dbg !74
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %18) #8, !dbg !74
  %19 = icmp eq ptr %18, %2, !dbg !74
  br i1 %19, label %36, label %16, !dbg !74

20:                                               ; preds = %6
  %21 = landingpad { ptr, i32 }
          cleanup, !dbg !83
  %22 = getelementptr inbounds %struct.Guard, ptr %2, i64 2, !dbg !83
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %22) #8, !dbg !83
  %23 = getelementptr inbounds %struct.Guard, ptr %2, i64 1, !dbg !83
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %23) #8, !dbg !83
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %2) #8, !dbg !83
  br label %36, !dbg !83

24:                                               ; preds = %31, %27, %8
  %25 = landingpad { ptr, i32 }
          catch ptr null, !dbg !87
  %26 = extractvalue { ptr, i32 } %25, 0, !dbg !87
  tail call void @__clang_call_terminate(ptr %26) #10, !dbg !87
  unreachable, !dbg !87

27:                                               ; preds = %8
  %28 = getelementptr inbounds %struct.Guard, ptr %2, i64 1, !dbg !83
  %29 = load i32, ptr %28, align 4, !dbg !84, !tbaa !15
  %30 = sub nsw i32 0, %29, !dbg !86
  invoke void @log_event(i32 noundef %30)
          to label %31 unwind label %24, !dbg !87

31:                                               ; preds = %27
  %32 = load i32, ptr %2, align 4, !dbg !84, !tbaa !15
  %33 = sub nsw i32 0, %32, !dbg !86
  invoke void @log_event(i32 noundef %33)
          to label %34 unwind label %24, !dbg !87

34:                                               ; preds = %31
  %35 = add nsw i32 %9, %7, !dbg !88
  call void @llvm.lifetime.end.p0(i64 12, ptr nonnull %2) #8, !dbg !83
  ret i32 %35, !dbg !83

36:                                               ; preds = %16, %20
  %37 = phi { ptr, i32 } [ %21, %20 ], [ %15, %16 ]
  call void @llvm.lifetime.end.p0(i64 12, ptr nonnull %2) #8, !dbg !83
  resume { ptr, i32 } %37, !dbg !83
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z6caughti(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !89 {
  %2 = alloca %struct.Guard, align 4
  %3 = alloca %struct.Guard, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #8, !dbg !90
  store i32 99, ptr %2, align 4, !dbg !91, !tbaa !15
  invoke void @log_event(i32 noundef 99)
          to label %4 unwind label %11, !dbg !93

4:                                                ; preds = %1
  %5 = invoke noundef i32 @_Z5chaini(i32 noundef %0)
          to label %6 unwind label %13, !dbg !94

6:                                                ; preds = %4
  invoke void @log_event(i32 noundef -99)
          to label %10 unwind label %7, !dbg !95

7:                                                ; preds = %6
  %8 = landingpad { ptr, i32 }
          catch ptr null, !dbg !95
  %9 = extractvalue { ptr, i32 } %8, 0, !dbg !95
  tail call void @__clang_call_terminate(ptr %9) #10, !dbg !95
  unreachable, !dbg !95

10:                                               ; preds = %6
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #8, !dbg !97
  br label %22

11:                                               ; preds = %1
  %12 = landingpad { ptr, i32 }
          catch ptr null, !dbg !98
  br label %15, !dbg !98

13:                                               ; preds = %4
  %14 = landingpad { ptr, i32 }
          catch ptr null, !dbg !98
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %2) #8, !dbg !97
  br label %15, !dbg !97

15:                                               ; preds = %13, %11
  %16 = phi { ptr, i32 } [ %14, %13 ], [ %12, %11 ]
  %17 = extractvalue { ptr, i32 } %16, 0, !dbg !98
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #8, !dbg !97
  %18 = call ptr @__cxa_begin_catch(ptr %17) #8, !dbg !97
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #8, !dbg !99
  store i32 100, ptr %3, align 4, !dbg !100, !tbaa !15
  invoke void @log_event(i32 noundef 100)
          to label %19 unwind label %20, !dbg !102

19:                                               ; preds = %15
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %3) #8, !dbg !103
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #8, !dbg !103
  call void @__cxa_end_catch(), !dbg !103
  br label %22

20:                                               ; preds = %15
  %21 = landingpad { ptr, i32 }
          cleanup, !dbg !98
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #8, !dbg !103
  invoke void @__cxa_end_catch()
          to label %24 unwind label %25, !dbg !103

22:                                               ; preds = %19, %10
  %23 = phi i32 [ %5, %10 ], [ -1, %19 ], !dbg !104
  ret i32 %23, !dbg !98

24:                                               ; preds = %20
  resume { ptr, i32 } %21, !dbg !103

25:                                               ; preds = %20
  %26 = landingpad { ptr, i32 }
          catch ptr null, !dbg !103
  %27 = extractvalue { ptr, i32 } %26, 0, !dbg !103
  call void @__clang_call_terminate(ptr %27) #10, !dbg !103
  unreachable, !dbg !103
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #4 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #8
  tail call void @_ZSt9terminatev() #10
  unreachable
}

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress uwtable
define dso_local noundef nonnull ptr @_Z14make_compositev() local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !105 {
  %1 = tail call noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #9, !dbg !106
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) %1, i8 0, i64 24, i1 false), !dbg !107
  store i32 20, ptr %1, align 4, !dbg !108, !tbaa !15
  invoke void @log_event(i32 noundef 20)
          to label %2 unwind label %17, !dbg !112

2:                                                ; preds = %0
  %3 = getelementptr inbounds %struct.Composite, ptr %1, i64 0, i32 2, !dbg !113
  %4 = invoke noalias noundef nonnull dereferenceable(32) ptr @_Znam(i64 noundef 32) #9
          to label %5 unwind label %7, !dbg !114

5:                                                ; preds = %2
  store ptr %4, ptr %3, align 8, !dbg !116, !tbaa !117
  %6 = getelementptr inbounds %struct.Composite, ptr %1, i64 0, i32 3, !dbg !120
  store i32 21, ptr %6, align 4, !dbg !121, !tbaa !15
  invoke void @log_event(i32 noundef 21)
          to label %16 unwind label %9, !dbg !123

7:                                                ; preds = %2
  %8 = landingpad { ptr, i32 }
          cleanup, !dbg !124
  br label %14, !dbg !124

9:                                                ; preds = %5
  %10 = landingpad { ptr, i32 }
          cleanup, !dbg !124
  %11 = load ptr, ptr %3, align 8, !dbg !125, !tbaa !117
  %12 = icmp eq ptr %11, null, !dbg !127
  br i1 %12, label %14, label %13, !dbg !127

13:                                               ; preds = %9
  tail call void @_ZdaPv(ptr noundef nonnull %11) #11, !dbg !127
  br label %14, !dbg !127

14:                                               ; preds = %13, %9, %7
  %15 = phi { ptr, i32 } [ %8, %7 ], [ %10, %9 ], [ %10, %13 ]
  tail call void @_ZN5GuardD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %1) #8, !dbg !124
  br label %19

16:                                               ; preds = %5
  ret ptr %1, !dbg !128

17:                                               ; preds = %0
  %18 = landingpad { ptr, i32 }
          cleanup, !dbg !129
  br label %19, !dbg !106

19:                                               ; preds = %14, %17
  %20 = phi { ptr, i32 } [ %18, %17 ], [ %15, %14 ]
  tail call void @_ZdlPv(ptr noundef nonnull %1) #11, !dbg !106
  resume { ptr, i32 } %20, !dbg !106
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #6

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z14free_compositeP9Composite(ptr noundef %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !130 {
  %2 = icmp eq ptr %0, null, !dbg !131
  br i1 %2, label %22, label %3, !dbg !131

3:                                                ; preds = %1
  %4 = getelementptr inbounds %struct.Composite, ptr %0, i64 0, i32 3, !dbg !132
  %5 = load i32, ptr %4, align 4, !dbg !135, !tbaa !15
  %6 = sub nsw i32 0, %5, !dbg !137
  invoke void @log_event(i32 noundef %6)
          to label %10 unwind label %7, !dbg !138

7:                                                ; preds = %3
  %8 = landingpad { ptr, i32 }
          catch ptr null, !dbg !138
  %9 = extractvalue { ptr, i32 } %8, 0, !dbg !138
  tail call void @__clang_call_terminate(ptr %9) #10, !dbg !138
  unreachable, !dbg !138

10:                                               ; preds = %3
  %11 = getelementptr inbounds %struct.Composite, ptr %0, i64 0, i32 2, !dbg !132
  %12 = load ptr, ptr %11, align 8, !dbg !139, !tbaa !117
  %13 = icmp eq ptr %12, null, !dbg !141
  br i1 %13, label %15, label %14, !dbg !141

14:                                               ; preds = %10
  tail call void @_ZdaPv(ptr noundef nonnull %12) #11, !dbg !141
  br label %15, !dbg !141

15:                                               ; preds = %14, %10
  %16 = load i32, ptr %0, align 4, !dbg !142, !tbaa !15
  %17 = sub nsw i32 0, %16, !dbg !144
  invoke void @log_event(i32 noundef %17)
          to label %21 unwind label %18, !dbg !145

18:                                               ; preds = %15
  %19 = landingpad { ptr, i32 }
          catch ptr null, !dbg !145
  %20 = extractvalue { ptr, i32 } %19, 0, !dbg !145
  tail call void @__clang_call_terminate(ptr %20) #10, !dbg !145
  unreachable, !dbg !145

21:                                               ; preds = %15
  tail call void @_ZdlPv(ptr noundef nonnull %0) #11, !dbg !131
  br label %22, !dbg !131

22:                                               ; preds = %21, %1
  ret void, !dbg !146
}

declare void @log_event(i32 noundef) local_unnamed_addr #2

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znam(i64 noundef) local_unnamed_addr #5

; Function Attrs: nobuiltin nounwind
declare void @_ZdaPv(ptr noundef) local_unnamed_addr #7

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nounwind }
attributes #9 = { builtin allocsize(0) }
attributes #10 = { noreturn nounwind }
attributes #11 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l06_raii_unwinding.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "chain", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 20, column: 3, scope: !8)
!12 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !14)
!13 = distinct !DISubprogram(name: "Guard", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = distinct !DILocation(line: 20, column: 9, scope: !8)
!15 = !{!16, !17, i64 0}
!16 = !{!"_ZTS5Guard", !17, i64 0}
!17 = !{!"int", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !14)
!21 = !DILocation(line: 13, column: 34, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "Resource", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!23 = distinct !DILocation(line: 21, column: 12, scope: !8)
!24 = !DILocation(line: 22, column: 14, scope: !8)
!25 = !DILocation(line: 22, column: 12, scope: !8)
!26 = !{!17, !17, i64 0}
!27 = !DILocation(line: 23, column: 3, scope: !8)
!28 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !29)
!29 = distinct !DILocation(line: 23, column: 9, scope: !8)
!30 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !29)
!31 = !DILocation(line: 24, column: 7, scope: !8)
!32 = !DILocation(line: 24, column: 16, scope: !8)
!33 = !DILocation(line: 25, column: 5, scope: !8)
!34 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !35)
!35 = distinct !DILocation(line: 25, column: 11, scope: !8)
!36 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !35)
!37 = !DILocation(line: 26, column: 30, scope: !8)
!38 = !DILocation(line: 26, column: 16, scope: !8)
!39 = !DILocation(line: 26, column: 5, scope: !8)
!40 = !DILocation(line: 26, column: 14, scope: !8)
!41 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "~Guard", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 28, column: 3, scope: !8)
!44 = !DILocation(line: 28, column: 3, scope: !8)
!45 = !DILocation(line: 31, column: 1, scope: !8)
!46 = !DILocation(line: 29, column: 3, scope: !8)
!47 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !48)
!48 = distinct !DILocation(line: 29, column: 9, scope: !8)
!49 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !48)
!50 = !DILocation(line: 30, column: 24, scope: !8)
!51 = !DILocation(line: 30, column: 33, scope: !8)
!52 = !DILocation(line: 30, column: 10, scope: !8)
!53 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !54)
!54 = distinct !DILocation(line: 31, column: 1, scope: !8)
!55 = !DILocation(line: 0, scope: !8)
!56 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !57)
!57 = distinct !DILocation(line: 31, column: 1, scope: !8)
!58 = !DILocation(line: 14, column: 17, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "~Resource", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 31, column: 1, scope: !8)
!61 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !62)
!62 = distinct !DILocation(line: 31, column: 1, scope: !8)
!63 = !DILocation(line: 14, column: 17, scope: !59, inlinedAt: !64)
!64 = distinct !DILocation(line: 31, column: 1, scope: !8)
!65 = !DILocation(line: 8, column: 25, scope: !42)
!66 = !DILocation(line: 8, column: 24, scope: !42)
!67 = !DILocation(line: 8, column: 14, scope: !42)
!68 = !DILocation(line: 8, column: 30, scope: !42)
!69 = distinct !DISubprogram(name: "arrays_of_guards", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DILocation(line: 34, column: 3, scope: !69)
!71 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !72)
!72 = distinct !DILocation(line: 34, column: 18, scope: !69)
!73 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !72)
!74 = !DILocation(line: 34, column: 17, scope: !69)
!75 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !76)
!76 = distinct !DILocation(line: 34, column: 29, scope: !69)
!77 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !76)
!78 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !79)
!79 = distinct !DILocation(line: 34, column: 40, scope: !69)
!80 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !79)
!81 = !DILocation(line: 35, column: 10, scope: !69)
!82 = !DILocation(line: 35, column: 35, scope: !69)
!83 = !DILocation(line: 36, column: 1, scope: !69)
!84 = !DILocation(line: 8, column: 25, scope: !42, inlinedAt: !85)
!85 = distinct !DILocation(line: 36, column: 1, scope: !69)
!86 = !DILocation(line: 8, column: 24, scope: !42, inlinedAt: !85)
!87 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !85)
!88 = !DILocation(line: 35, column: 27, scope: !69)
!89 = distinct !DISubprogram(name: "caught", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = !DILocation(line: 40, column: 5, scope: !89)
!91 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !92)
!92 = distinct !DILocation(line: 40, column: 11, scope: !89)
!93 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !92)
!94 = !DILocation(line: 41, column: 12, scope: !89)
!95 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !96)
!96 = distinct !DILocation(line: 42, column: 3, scope: !89)
!97 = !DILocation(line: 42, column: 3, scope: !89)
!98 = !DILocation(line: 46, column: 1, scope: !89)
!99 = !DILocation(line: 43, column: 5, scope: !89)
!100 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !101)
!101 = distinct !DILocation(line: 43, column: 11, scope: !89)
!102 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !101)
!103 = !DILocation(line: 45, column: 3, scope: !89)
!104 = !DILocation(line: 0, scope: !89)
!105 = distinct !DISubprogram(name: "make_composite", scope: !1, file: !1, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = !DILocation(line: 54, column: 38, scope: !105)
!107 = !DILocation(line: 54, column: 42, scope: !105)
!108 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !109)
!109 = distinct !DILocation(line: 49, column: 11, scope: !110, inlinedAt: !111)
!110 = distinct !DISubprogram(name: "Composite", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!111 = distinct !DILocation(line: 54, column: 42, scope: !105)
!112 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !109)
!113 = !DILocation(line: 50, column: 12, scope: !110, inlinedAt: !111)
!114 = !DILocation(line: 13, column: 34, scope: !22, inlinedAt: !115)
!115 = distinct !DILocation(line: 50, column: 13, scope: !110, inlinedAt: !111)
!116 = !DILocation(line: 13, column: 30, scope: !22, inlinedAt: !115)
!117 = !{!118, !119, i64 0}
!118 = !{!"_ZTS8Resource", !119, i64 0}
!119 = !{!"any pointer", !18, i64 0}
!120 = !DILocation(line: 51, column: 9, scope: !110, inlinedAt: !111)
!121 = !DILocation(line: 7, column: 27, scope: !13, inlinedAt: !122)
!122 = distinct !DILocation(line: 51, column: 11, scope: !110, inlinedAt: !111)
!123 = !DILocation(line: 7, column: 35, scope: !13, inlinedAt: !122)
!124 = !DILocation(line: 48, column: 8, scope: !110, inlinedAt: !111)
!125 = !DILocation(line: 14, column: 26, scope: !59, inlinedAt: !126)
!126 = distinct !DILocation(line: 48, column: 8, scope: !110, inlinedAt: !111)
!127 = !DILocation(line: 14, column: 17, scope: !59, inlinedAt: !126)
!128 = !DILocation(line: 54, column: 31, scope: !105)
!129 = !DILocation(line: 54, column: 55, scope: !105)
!130 = distinct !DISubprogram(name: "free_composite", scope: !1, file: !1, line: 55, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = !DILocation(line: 55, column: 37, scope: !130)
!132 = !DILocation(line: 48, column: 8, scope: !133, inlinedAt: !134)
!133 = distinct !DISubprogram(name: "~Composite", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!134 = distinct !DILocation(line: 55, column: 37, scope: !130)
!135 = !DILocation(line: 8, column: 25, scope: !42, inlinedAt: !136)
!136 = distinct !DILocation(line: 48, column: 8, scope: !133, inlinedAt: !134)
!137 = !DILocation(line: 8, column: 24, scope: !42, inlinedAt: !136)
!138 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !136)
!139 = !DILocation(line: 14, column: 26, scope: !59, inlinedAt: !140)
!140 = distinct !DILocation(line: 48, column: 8, scope: !133, inlinedAt: !134)
!141 = !DILocation(line: 14, column: 17, scope: !59, inlinedAt: !140)
!142 = !DILocation(line: 8, column: 25, scope: !42, inlinedAt: !143)
!143 = distinct !DILocation(line: 48, column: 8, scope: !133, inlinedAt: !134)
!144 = !DILocation(line: 8, column: 24, scope: !42, inlinedAt: !143)
!145 = !DILocation(line: 8, column: 14, scope: !42, inlinedAt: !143)
!146 = !DILocation(line: 55, column: 47, scope: !130)
