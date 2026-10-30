; ModuleID = 'cpp_feat.cpp'
source_filename = "cpp_feat.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Pt = type { i32, i32 }
%struct.Init = type { i8 }
%"class.std::type_info" = type { ptr, ptr }
%struct.Base = type <{ ptr, i32, [4 x i8] }>

$_ZNK3ArrIdLi4EE3sumEv = comdat any

$__clang_call_terminate = comdat any

$_ZN4BaseD2Ev = comdat any

$_ZN2D1D0Ev = comdat any

$_ZN2D11fEv = comdat any

$_ZTW3tlp = comdat any

$_ZTS4Base = comdat any

$_ZTI4Base = comdat any

$_ZTS2D1 = comdat any

$_ZTI2D1 = comdat any

$_ZTV2D1 = comdat any

@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS4Base = linkonce_odr dso_local constant [6 x i8] c"4Base\00", comdat, align 1
@_ZTI4Base = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS4Base }, comdat, align 8
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTS2D1 = linkonce_odr dso_local constant [4 x i8] c"2D1\00", comdat, align 1
@_ZTI2D1 = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS2D1, ptr @_ZTI4Base }, comdat, align 8
@.str = private unnamed_addr constant [2 x i8] c"x\00", align 1
@_ZTISt13runtime_error = external constant ptr
@_ZTISt9exception = external constant ptr
@gat = dso_local global { { i64 } } zeroinitializer, align 8
@_ZN2ns2v11gE = dso_local local_unnamed_addr global i32 8, align 4
@tlp = dso_local thread_local global %struct.Pt { i32 1, i32 2 }, align 4
@init_obj = dso_local local_unnamed_addr global %struct.Init zeroinitializer, align 1
@pmf = dso_local local_unnamed_addr global { i64, i64 } { i64 17, i64 0 }, align 8
@pmd = dso_local local_unnamed_addr global i64 8, align 8
@_ZTV2D1 = linkonce_odr dso_local unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTI2D1, ptr @_ZN4BaseD2Ev, ptr @_ZN2D1D0Ev, ptr @_ZN2D11fEv] }, comdat, align 8
@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef double @_ZNK3ArrIdLi4EE3sumEv(ptr noundef nonnull align 8 dereferenceable(32) %0) local_unnamed_addr #0 comdat align 2 !dbg !8 {
  %2 = load double, ptr %0, align 8, !dbg !11, !tbaa !12
  %3 = fadd double %2, 0.000000e+00, !dbg !16
  %4 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !17
  %5 = load double, ptr %4, align 8, !dbg !11, !tbaa !12
  %6 = fadd double %3, %5, !dbg !16
  %7 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !17
  %8 = load double, ptr %7, align 8, !dbg !11, !tbaa !12
  %9 = fadd double %6, %8, !dbg !16
  %10 = getelementptr inbounds i8, ptr %0, i64 24, !dbg !17
  %11 = load double, ptr %10, align 8, !dbg !11, !tbaa !12
  %12 = fadd double %9, %11, !dbg !16
  ret double %12, !dbg !18
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z4polyR4Base(ptr noundef nonnull align 8 dereferenceable(12) %0) local_unnamed_addr #1 !dbg !19 {
  %2 = load ptr, ptr %0, align 8, !dbg !20, !tbaa !21
  %3 = getelementptr inbounds ptr, ptr %2, i64 2, !dbg !20
  %4 = load ptr, ptr %3, align 8, !dbg !20
  %5 = tail call noundef i32 %4(ptr noundef nonnull align 8 dereferenceable(12) %0), !dbg !20
  %6 = tail call ptr @__dynamic_cast(ptr nonnull %0, ptr nonnull @_ZTI4Base, ptr nonnull @_ZTI2D1, i64 0) #17, !dbg !23
  %7 = icmp eq ptr %6, null, !dbg !23
  %8 = select i1 %7, i32 0, i32 10, !dbg !23
  %9 = add nsw i32 %8, %5, !dbg !24
  ret i32 %9, !dbg !25
}

; Function Attrs: nofree nounwind memory(read)
declare ptr @__dynamic_cast(ptr, ptr, ptr, i64) local_unnamed_addr #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @_Z2tnR4Base(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0) local_unnamed_addr #3 !dbg !26 {
  %2 = load ptr, ptr %0, align 8, !dbg !27, !tbaa !21
  %3 = getelementptr inbounds ptr, ptr %2, i64 -1, !dbg !27
  %4 = load ptr, ptr %3, align 8, !dbg !27
  %5 = getelementptr inbounds %"class.std::type_info", ptr %4, i64 0, i32 1, !dbg !28
  %6 = load ptr, ptr %5, align 8, !dbg !28, !tbaa !32
  ret ptr %6, !dbg !35
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z7throweri(i32 noundef %0) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !36 {
  %2 = icmp eq i32 %0, 0, !dbg !37
  br i1 %2, label %8, label %3, !dbg !37

3:                                                ; preds = %1
  %4 = tail call ptr @__cxa_allocate_exception(i64 16) #17, !dbg !38
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull @.str)
          to label %5 unwind label %6, !dbg !39

5:                                                ; preds = %3
  tail call void @__cxa_throw(ptr nonnull %4, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #18, !dbg !38
  unreachable, !dbg !38

6:                                                ; preds = %3
  %7 = landingpad { ptr, i32 }
          cleanup, !dbg !40
  tail call void @__cxa_free_exception(ptr %4) #17, !dbg !38
  resume { ptr, i32 } %7, !dbg !38

8:                                                ; preds = %1
  ret i32 0, !dbg !41
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

declare void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #4

declare i32 @__gxx_personality_v0(...)

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt13runtime_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #5

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z7catcheri(i32 noundef %0) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !42 {
  %2 = icmp eq i32 %0, 0, !dbg !43
  br i1 %2, label %19, label %3, !dbg !43

3:                                                ; preds = %1
  %4 = tail call ptr @__cxa_allocate_exception(i64 16) #17, !dbg !45
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull @.str)
          to label %5 unwind label %7, !dbg !46

5:                                                ; preds = %3
  invoke void @__cxa_throw(ptr nonnull %4, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #18
          to label %6 unwind label %9, !dbg !45

6:                                                ; preds = %5
  unreachable, !dbg !45

7:                                                ; preds = %3
  %8 = landingpad { ptr, i32 }
          catch ptr @_ZTISt9exception
          catch ptr null, !dbg !47
  tail call void @__cxa_free_exception(ptr %4) #17, !dbg !45
  br label %11

9:                                                ; preds = %5
  %10 = landingpad { ptr, i32 }
          catch ptr @_ZTISt9exception
          catch ptr null, !dbg !48
  br label %11, !dbg !48

11:                                               ; preds = %7, %9
  %12 = phi { ptr, i32 } [ %10, %9 ], [ %8, %7 ]
  %13 = extractvalue { ptr, i32 } %12, 0, !dbg !48
  %14 = extractvalue { ptr, i32 } %12, 1, !dbg !48
  %15 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTISt9exception) #17, !dbg !49
  %16 = icmp eq i32 %14, %15, !dbg !49
  %17 = tail call ptr @__cxa_begin_catch(ptr %13) #17, !dbg !50
  tail call void @__cxa_end_catch(), !dbg !50
  %18 = select i1 %16, i32 1, i32 2
  br label %19

19:                                               ; preds = %11, %1
  %20 = phi i32 [ 0, %1 ], [ %18, %11 ], !dbg !50
  ret i32 %20, !dbg !48
}

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.eh.typeid.for(ptr) #6

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z4raiiPii(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !51 {
  %3 = load i32, ptr %0, align 4, !dbg !52, !tbaa !55
  %4 = add nsw i32 %3, 2, !dbg !57
  store i32 %4, ptr %0, align 4, !dbg !57, !tbaa !55
  %5 = icmp eq i32 %1, 0, !dbg !59
  br i1 %5, label %12, label %6, !dbg !59

6:                                                ; preds = %2
  %7 = tail call ptr @__cxa_allocate_exception(i64 16) #17, !dbg !61
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %7, ptr noundef nonnull @.str)
          to label %8 unwind label %10, !dbg !62

8:                                                ; preds = %6
  invoke void @__cxa_throw(ptr nonnull %7, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #18
          to label %9 unwind label %13, !dbg !61

9:                                                ; preds = %8
  unreachable, !dbg !61

10:                                               ; preds = %6
  %11 = landingpad { ptr, i32 }
          cleanup, !dbg !63
  tail call void @__cxa_free_exception(ptr %7) #17, !dbg !61
  br label %15

12:                                               ; preds = %2
  store i32 %3, ptr %0, align 4, !dbg !64, !tbaa !55
  ret i32 0, !dbg !67

13:                                               ; preds = %8
  %14 = landingpad { ptr, i32 }
          cleanup, !dbg !67
  br label %15, !dbg !67

15:                                               ; preds = %10, %13
  %16 = phi { ptr, i32 } [ %14, %13 ], [ %11, %10 ]
  %17 = load i32, ptr %0, align 4, !dbg !68, !tbaa !55
  %18 = add nsw i32 %17, -2, !dbg !70
  store i32 %18, ptr %0, align 4, !dbg !70, !tbaa !55
  resume { ptr, i32 } %16, !dbg !67
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i32 @_Z2nxi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !72 {
  %2 = icmp eq i32 %0, 0, !dbg !73
  br i1 %2, label %9, label %3, !dbg !73

3:                                                ; preds = %1
  %4 = tail call ptr @__cxa_allocate_exception(i64 16) #17, !dbg !75
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull @.str)
          to label %5 unwind label %7, !dbg !76

5:                                                ; preds = %3
  invoke void @__cxa_throw(ptr nonnull %4, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #18
          to label %6 unwind label %10, !dbg !75

6:                                                ; preds = %5
  unreachable, !dbg !75

7:                                                ; preds = %3
  %8 = landingpad { ptr, i32 }
          catch ptr null, !dbg !77
  tail call void @__cxa_free_exception(ptr %4) #17, !dbg !75
  br label %12

9:                                                ; preds = %1
  ret i32 0, !dbg !78

10:                                               ; preds = %5
  %11 = landingpad { ptr, i32 }
          catch ptr null, !dbg !79
  br label %12, !dbg !79

12:                                               ; preds = %7, %10
  %13 = phi { ptr, i32 } [ %11, %10 ], [ %8, %7 ]
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !79
  tail call void @__clang_call_terminate(ptr %14) #19, !dbg !79
  unreachable, !dbg !79
}

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #7 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #17
  tail call void @_ZSt9terminatev() #19
  unreachable
}

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z3lami(i32 noundef returned %0) local_unnamed_addr #8 !dbg !80 {
  ret i32 %0, !dbg !81
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z6uselamv() local_unnamed_addr #8 !dbg !82 {
  ret i32 19, !dbg !83
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @_Z4cmp32PtS_(i64 %0, i64 %1) local_unnamed_addr #8 !dbg !84 {
  %3 = trunc i64 %0 to i32
  %4 = lshr i64 %0, 32
  %5 = trunc i64 %4 to i32
  %6 = trunc i64 %1 to i32
  %7 = lshr i64 %1, 32
  %8 = trunc i64 %7 to i32
  %9 = icmp slt i32 %3, %6, !dbg !85
  %10 = icmp eq i32 %3, %6, !dbg !85
  %11 = icmp slt i32 %5, %8
  %12 = icmp ne i64 %4, %7
  %13 = and i1 %12, %11, !dbg !88
  %14 = select i1 %10, i1 %13, i1 %9, !dbg !88
  ret i1 %14, !dbg !92
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z7atomicsv() local_unnamed_addr #9 personality ptr @__gxx_personality_v0 !dbg !93 {
  %1 = atomicrmw add ptr @gat, i64 2 monotonic, align 8, !dbg !94
  %2 = cmpxchg ptr @gat, i64 0, i64 9 seq_cst seq_cst, align 8, !dbg !101
  %3 = atomicrmw xchg ptr @gat, i64 1 seq_cst, align 8, !dbg !106
  ret i64 %3, !dbg !111
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local noundef ptr @_Z9placementPv(ptr noundef returned writeonly %0) local_unnamed_addr #10 !dbg !112 {
  %2 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !113
  store i64 0, ptr %2, align 8, !dbg !113
  %3 = getelementptr inbounds %struct.Base, ptr %0, i64 0, i32 1, !dbg !114
  store i32 1, ptr %3, align 8, !dbg !114, !tbaa !119
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTV2D1, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !121, !tbaa !21
  ret ptr %0, !dbg !122
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z6newarrm(i64 noundef %0) local_unnamed_addr #1 !dbg !123 {
  %2 = tail call noalias noundef nonnull dereferenceable(4) ptr @_Znwm(i64 noundef 4) #20, !dbg !124
  store i32 3, ptr %2, align 4, !dbg !124, !tbaa !55
  ret ptr %2, !dbg !125
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z8usecountv() local_unnamed_addr #8 !dbg !126 {
  ret i32 10, !dbg !127
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z7callpmfP4Base(ptr noundef %0) local_unnamed_addr #1 !dbg !128 {
  %2 = load i64, ptr @pmf, align 8, !dbg !129, !tbaa !130
  %3 = load i64, ptr getelementptr inbounds ({ i64, i64 }, ptr @pmf, i64 0, i32 1), align 8, !dbg !129, !tbaa !130
  %4 = getelementptr inbounds i8, ptr %0, i64 %3, !dbg !131
  %5 = and i64 %2, 1, !dbg !131
  %6 = icmp eq i64 %5, 0, !dbg !131
  br i1 %6, label %12, label %7, !dbg !131

7:                                                ; preds = %1
  %8 = load ptr, ptr %4, align 8, !dbg !131, !tbaa !21
  %9 = getelementptr i8, ptr %8, i64 %2, !dbg !131
  %10 = getelementptr i8, ptr %9, i64 -1, !dbg !131
  %11 = load ptr, ptr %10, align 8, !dbg !131, !nosanitize !10
  br label %14, !dbg !131

12:                                               ; preds = %1
  %13 = inttoptr i64 %2 to ptr, !dbg !131
  br label %14, !dbg !131

14:                                               ; preds = %12, %7
  %15 = phi ptr [ %11, %7 ], [ %13, %12 ], !dbg !131
  %16 = tail call noundef i32 %15(ptr noundef nonnull align 8 dereferenceable(12) %4), !dbg !131
  ret i32 %16, !dbg !132
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z5ilistSt16initializer_listIiE(ptr readonly %0, i64 %1) local_unnamed_addr #3 !dbg !133 {
  %3 = getelementptr inbounds i32, ptr %0, i64 %1, !dbg !134
  %4 = icmp eq i64 %1, 0, !dbg !138
  br i1 %4, label %29, label %5, !dbg !138

5:                                                ; preds = %2
  %6 = add i64 %1, 4611686018427387903, !dbg !139
  %7 = and i64 %6, 4611686018427387903, !dbg !139
  %8 = add nuw nsw i64 %7, 1, !dbg !139
  %9 = icmp ult i64 %7, 7, !dbg !139
  br i1 %9, label %26, label %10, !dbg !139

10:                                               ; preds = %5
  %11 = and i64 %8, 9223372036854775800, !dbg !139
  %12 = shl i64 %11, 2, !dbg !139
  %13 = getelementptr i8, ptr %0, i64 %12, !dbg !139
  br label %14, !dbg !139

14:                                               ; preds = %14, %10
  %15 = phi i64 [ 0, %10 ], [ %21, %14 ]
  %16 = phi <8 x i32> [ zeroinitializer, %10 ], [ %20, %14 ]
  %17 = shl i64 %15, 2, !dbg !139
  %18 = getelementptr i8, ptr %0, i64 %17, !dbg !139
  %19 = load <8 x i32>, ptr %18, align 4, !dbg !138, !tbaa !55
  %20 = add <8 x i32> %19, %16, !dbg !140
  %21 = add nuw i64 %15, 8
  %22 = icmp eq i64 %21, %11
  br i1 %22, label %23, label %14, !llvm.loop !141

23:                                               ; preds = %14
  %24 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %20), !dbg !138
  %25 = icmp eq i64 %8, %11, !dbg !138
  br i1 %25, label %29, label %26, !dbg !138

26:                                               ; preds = %5, %23
  %27 = phi i32 [ 0, %5 ], [ %24, %23 ]
  %28 = phi ptr [ %0, %5 ], [ %13, %23 ]
  br label %31, !dbg !139

29:                                               ; preds = %31, %23, %2
  %30 = phi i32 [ 0, %2 ], [ %24, %23 ], [ %35, %31 ], !dbg !145
  ret i32 %30, !dbg !146

31:                                               ; preds = %26, %31
  %32 = phi i32 [ %35, %31 ], [ %27, %26 ]
  %33 = phi ptr [ %36, %31 ], [ %28, %26 ]
  %34 = load i32, ptr %33, align 4, !dbg !138, !tbaa !55
  %35 = add nsw i32 %34, %32, !dbg !140
  %36 = getelementptr inbounds i32, ptr %33, i64 1, !dbg !138
  %37 = icmp eq ptr %36, %3, !dbg !138
  br i1 %37, label %29, label %31, !dbg !138, !llvm.loop !147
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z8useilistv() local_unnamed_addr #8 !dbg !148 {
  ret i32 6, !dbg !149
}

; Function Attrs: mustprogress uwtable
define weak dso_local void @_Z6weakfnv() local_unnamed_addr #1 !dbg !150 {
  ret void, !dbg !151
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z6coerce2Pt(i64 %0) local_unnamed_addr #8 !dbg !152 {
  %2 = trunc i64 %0 to i32
  ret i32 %2, !dbg !153
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef { i64, i64 } @_Z3bign(i64 noundef %0, i64 noundef %1) local_unnamed_addr #8 !dbg !154 {
  %3 = zext i64 %1 to i128
  %4 = shl nuw i128 %3, 64
  %5 = zext i64 %0 to i128
  %6 = or disjoint i128 %4, %5
  %7 = mul nsw i128 %6, %6, !dbg !155
  %8 = trunc i128 %7 to i64, !dbg !156
  %9 = lshr i128 %7, 64, !dbg !156
  %10 = trunc i128 %9 to i64, !dbg !156
  %11 = insertvalue { i64, i64 } poison, i64 %8, 0, !dbg !156
  %12 = insertvalue { i64, i64 } %11, i64 %10, 1, !dbg !156
  ret { i64, i64 } %12, !dbg !156
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN4BaseD2Ev(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #0 comdat align 2 !dbg !157 {
  ret void, !dbg !158
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN2D1D0Ev(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #12 comdat align 2 !dbg !159 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #21, !dbg !160
  ret void, !dbg !160
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZN2D11fEv(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #0 comdat align 2 !dbg !161 {
  ret i32 1, !dbg !162
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #13

; Function Attrs: uwtable
define weak_odr hidden noundef ptr @_ZTW3tlp() local_unnamed_addr #14 comdat {
  %1 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @tlp)
  ret ptr %1
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull) #15

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #16

attributes #0 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nofree nounwind memory(read) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nofree nosync nounwind memory(none) }
attributes #7 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #13 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #14 = { uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #15 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #17 = { nounwind }
attributes #18 = { noreturn }
attributes #19 = { noreturn nounwind }
attributes #20 = { builtin allocsize(0) }
attributes #21 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "cpp_feat.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "sum", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 13, column: 97, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"double", !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !DILocation(line: 13, column: 94, scope: !8)
!17 = !DILocation(line: 13, column: 87, scope: !8)
!18 = !DILocation(line: 13, column: 100, scope: !8)
!19 = distinct !DISubprogram(name: "poly", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = !DILocation(line: 15, column: 30, scope: !19)
!21 = !{!22, !22, i64 0}
!22 = !{!"vtable pointer", !15, i64 0}
!23 = !DILocation(line: 15, column: 37, scope: !19)
!24 = !DILocation(line: 15, column: 34, scope: !19)
!25 = !DILocation(line: 15, column: 21, scope: !19)
!26 = distinct !DISubprogram(name: "tn", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = !DILocation(line: 16, column: 34, scope: !26)
!28 = !DILocation(line: 294, column: 99, scope: !29, inlinedAt: !31)
!29 = distinct !DISubprogram(name: "name", scope: !30, file: !30, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/typeinfo", directory: "")
!31 = distinct !DILocation(line: 16, column: 44, scope: !26)
!32 = !{!33, !34, i64 8}
!33 = !{!"_ZTSSt9type_info", !34, i64 8}
!34 = !{!"any pointer", !14, i64 0}
!35 = !DILocation(line: 16, column: 27, scope: !26)
!36 = distinct !DISubprogram(name: "thrower", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DILocation(line: 17, column: 26, scope: !36)
!38 = !DILocation(line: 17, column: 29, scope: !36)
!39 = !DILocation(line: 17, column: 35, scope: !36)
!40 = !DILocation(line: 17, column: 70, scope: !36)
!41 = !DILocation(line: 17, column: 60, scope: !36)
!42 = distinct !DISubprogram(name: "catcher", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = !DILocation(line: 17, column: 26, scope: !36, inlinedAt: !44)
!44 = distinct !DILocation(line: 18, column: 35, scope: !42)
!45 = !DILocation(line: 17, column: 29, scope: !36, inlinedAt: !44)
!46 = !DILocation(line: 17, column: 35, scope: !36, inlinedAt: !44)
!47 = !DILocation(line: 17, column: 70, scope: !36, inlinedAt: !44)
!48 = !DILocation(line: 18, column: 121, scope: !42)
!49 = !DILocation(line: 18, column: 47, scope: !42)
!50 = !DILocation(line: 18, scope: !42)
!51 = distinct !DISubprogram(name: "raii", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DILocation(line: 19, column: 45, scope: !53, inlinedAt: !54)
!53 = distinct !DISubprogram(name: "RAII", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!54 = distinct !DILocation(line: 20, column: 32, scope: !51)
!55 = !{!56, !56, i64 0}
!56 = !{!"int", !14, i64 0}
!57 = !DILocation(line: 19, column: 45, scope: !53, inlinedAt: !58)
!58 = distinct !DILocation(line: 20, column: 43, scope: !51)
!59 = !DILocation(line: 17, column: 26, scope: !36, inlinedAt: !60)
!60 = distinct !DILocation(line: 20, column: 57, scope: !51)
!61 = !DILocation(line: 17, column: 29, scope: !36, inlinedAt: !60)
!62 = !DILocation(line: 17, column: 35, scope: !36, inlinedAt: !60)
!63 = !DILocation(line: 17, column: 70, scope: !36, inlinedAt: !60)
!64 = !DILocation(line: 19, column: 63, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "~RAII", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = distinct !DILocation(line: 20, column: 69, scope: !51)
!67 = !DILocation(line: 20, column: 69, scope: !51)
!68 = !DILocation(line: 19, column: 63, scope: !65, inlinedAt: !69)
!69 = distinct !DILocation(line: 20, column: 69, scope: !51)
!70 = !DILocation(line: 19, column: 63, scope: !65, inlinedAt: !71)
!71 = distinct !DILocation(line: 20, column: 69, scope: !51)
!72 = distinct !DISubprogram(name: "nx", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 17, column: 26, scope: !36, inlinedAt: !74)
!74 = distinct !DILocation(line: 21, column: 33, scope: !72)
!75 = !DILocation(line: 17, column: 29, scope: !36, inlinedAt: !74)
!76 = !DILocation(line: 17, column: 35, scope: !36, inlinedAt: !74)
!77 = !DILocation(line: 17, column: 70, scope: !36, inlinedAt: !74)
!78 = !DILocation(line: 21, column: 26, scope: !72)
!79 = !DILocation(line: 21, column: 33, scope: !72)
!80 = distinct !DISubprogram(name: "lam", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = !DILocation(line: 22, column: 19, scope: !80)
!82 = distinct !DISubprogram(name: "uselam", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = !DILocation(line: 23, column: 33, scope: !82)
!84 = distinct !DISubprogram(name: "cmp3", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = !DILocation(line: 24, column: 127, scope: !86, inlinedAt: !87)
!86 = distinct !DISubprogram(name: "operator<=>", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = distinct !DILocation(line: 25, column: 34, scope: !84)
!88 = !DILocation(line: 218, column: 25, scope: !89, inlinedAt: !91)
!89 = distinct !DISubprogram(name: "operator<", scope: !90, file: !90, line: 217, type: !9, scopeLine: 217, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__compare/ordering.h", directory: "")
!91 = distinct !DILocation(line: 25, column: 34, scope: !84)
!92 = !DILocation(line: 25, column: 25, scope: !84)
!93 = distinct !DISubprogram(name: "atomics", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = !DILocation(line: 449, column: 10, scope: !95, inlinedAt: !97)
!95 = distinct !DISubprogram(name: "__cxx_atomic_fetch_add<long>", scope: !96, file: !96, line: 448, type: !9, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__atomic/cxx_atomic_impl.h", directory: "")
!97 = distinct !DILocation(line: 156, column: 12, scope: !98, inlinedAt: !100)
!98 = distinct !DISubprogram(name: "fetch_add", scope: !99, file: !99, line: 155, type: !9, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__atomic/atomic_base.h", directory: "")
!100 = distinct !DILocation(line: 27, column: 22, scope: !93)
!101 = !DILocation(line: 406, column: 10, scope: !102, inlinedAt: !103)
!102 = distinct !DISubprogram(name: "__cxx_atomic_compare_exchange_strong<long>", scope: !96, file: !96, line: 403, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!103 = distinct !DILocation(line: 102, column: 12, scope: !104, inlinedAt: !105)
!104 = distinct !DISubprogram(name: "compare_exchange_strong", scope: !99, file: !99, line: 101, type: !9, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!105 = distinct !DILocation(line: 27, column: 79, scope: !93)
!106 = !DILocation(line: 377, column: 10, scope: !107, inlinedAt: !108)
!107 = distinct !DISubprogram(name: "__cxx_atomic_exchange<long>", scope: !96, file: !96, line: 376, type: !9, scopeLine: 376, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = distinct !DILocation(line: 68, column: 12, scope: !109, inlinedAt: !110)
!109 = distinct !DISubprogram(name: "exchange", scope: !99, file: !99, line: 67, type: !9, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = distinct !DILocation(line: 27, column: 121, scope: !93)
!111 = !DILocation(line: 27, column: 110, scope: !93)
!112 = distinct !DISubprogram(name: "placement", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!113 = !DILocation(line: 28, column: 47, scope: !112)
!114 = !DILocation(line: 9, column: 59, scope: !115, inlinedAt: !116)
!115 = distinct !DISubprogram(name: "Base", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!116 = distinct !DILocation(line: 10, column: 8, scope: !117, inlinedAt: !118)
!117 = distinct !DISubprogram(name: "D1", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!118 = distinct !DILocation(line: 28, column: 47, scope: !112)
!119 = !{!120, !56, i64 8}
!120 = !{!"_ZTS4Base", !56, i64 8}
!121 = !DILocation(line: 10, column: 8, scope: !117, inlinedAt: !118)
!122 = !DILocation(line: 28, column: 30, scope: !112)
!123 = distinct !DISubprogram(name: "newarr", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!124 = !DILocation(line: 29, column: 72, scope: !123)
!125 = !DILocation(line: 29, column: 65, scope: !123)
!126 = distinct !DISubprogram(name: "usecount", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = !DILocation(line: 31, column: 18, scope: !126)
!128 = distinct !DISubprogram(name: "callpmf", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = !DILocation(line: 37, column: 36, scope: !128)
!130 = !{!14, !14, i64 0}
!131 = !DILocation(line: 37, column: 31, scope: !128)
!132 = !DILocation(line: 37, column: 24, scope: !128)
!133 = distinct !DISubprogram(name: "ilist", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!134 = !DILocation(line: 82, column: 106, scope: !135, inlinedAt: !137)
!135 = distinct !DISubprogram(name: "end", scope: !136, file: !136, line: 82, type: !9, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!136 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/initializer_list", directory: "")
!137 = distinct !DILocation(line: 40, column: 65, scope: !133)
!138 = !DILocation(line: 40, column: 65, scope: !133)
!139 = !DILocation(line: 40, column: 54, scope: !133)
!140 = !DILocation(line: 40, column: 72, scope: !133)
!141 = distinct !{!141, !139, !142, !143, !144}
!142 = !DILocation(line: 40, column: 75, scope: !133)
!143 = !{!"llvm.loop.isvectorized", i32 1}
!144 = !{!"llvm.loop.unroll.runtime.disable"}
!145 = !DILocation(line: 40, scope: !133)
!146 = !DILocation(line: 40, column: 78, scope: !133)
!147 = distinct !{!147, !139, !142, !144, !143}
!148 = distinct !DISubprogram(name: "useilist", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = !DILocation(line: 41, column: 18, scope: !148)
!150 = distinct !DISubprogram(name: "weakfn", scope: !1, file: !1, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!151 = !DILocation(line: 42, column: 30, scope: !150)
!152 = distinct !DISubprogram(name: "coerce", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!153 = !DILocation(line: 43, column: 20, scope: !152)
!154 = distinct !DISubprogram(name: "big", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!155 = !DILocation(line: 44, column: 37, scope: !154)
!156 = !DILocation(line: 44, column: 28, scope: !154)
!157 = distinct !DISubprogram(name: "~Base", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!158 = !DILocation(line: 9, column: 32, scope: !157)
!159 = distinct !DISubprogram(name: "~D1", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!160 = !DILocation(line: 10, column: 8, scope: !159)
!161 = distinct !DISubprogram(name: "f", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = !DILocation(line: 10, column: 39, scope: !161)
