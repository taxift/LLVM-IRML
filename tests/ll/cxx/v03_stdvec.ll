; ModuleID = 'v03_stdvec.cpp'
source_filename = "v03_stdvec.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::vector.3" = type { ptr, ptr, %"class.std::__1::__compressed_pair.4" }
%"class.std::__1::__compressed_pair.4" = type { %"struct.std::__1::__compressed_pair_elem.5" }
%"struct.std::__1::__compressed_pair_elem.5" = type { ptr }
%"class.std::__1::vector.10" = type { ptr, ptr, %"class.std::__1::__compressed_pair.11" }
%"class.std::__1::__compressed_pair.11" = type { %"struct.std::__1::__compressed_pair_elem.12" }
%"struct.std::__1::__compressed_pair_elem.12" = type { ptr }
%"class.std::__1::vector.19" = type { ptr, ptr, %"class.std::__1::__compressed_pair.20" }
%"class.std::__1::__compressed_pair.20" = type { %"struct.std::__1::__compressed_pair_elem.21" }
%"struct.std::__1::__compressed_pair_elem.21" = type { ptr }

$_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

@.str = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8

; Function Attrs: mustprogress uwtable
define dso_local void @_Z6scaledRKNSt3__16vectorIiNS_9allocatorIiEEEEi(ptr dead_on_unwind noalias writable sret(%"class.std::__1::vector") align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1, i32 noundef %2) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %1, i64 0, i32 1, !dbg !11
  %5 = load ptr, ptr %4, align 8, !dbg !11, !tbaa !15
  %6 = load ptr, ptr %1, align 8, !dbg !22, !tbaa !23
  %7 = ptrtoint ptr %5 to i64, !dbg !24
  %8 = ptrtoint ptr %6 to i64, !dbg !24
  %9 = sub i64 %7, %8, !dbg !24
  %10 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !25
  %11 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !28
  %12 = icmp eq ptr %5, %6, !dbg !29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false), !dbg !25
  br i1 %12, label %69, label %13, !dbg !30

13:                                               ; preds = %3
  %14 = icmp slt i64 %9, 0, !dbg !31
  br i1 %14, label %15, label %17, !dbg !34

15:                                               ; preds = %13
  invoke void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #12
          to label %16 unwind label %19, !dbg !35

16:                                               ; preds = %15
  unreachable, !dbg !35

17:                                               ; preds = %13
  %18 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %9) #13
          to label %25 unwind label %19, !dbg !36

19:                                               ; preds = %17, %15
  %20 = landingpad { ptr, i32 }
          cleanup, !dbg !48
  %21 = load ptr, ptr %0, align 8, !dbg !49, !tbaa !23
  %22 = icmp eq ptr %21, null, !dbg !55
  br i1 %22, label %24, label %23, !dbg !56

23:                                               ; preds = %19
  store ptr %21, ptr %10, align 8, !dbg !57, !tbaa !15
  tail call void @_ZdlPv(ptr noundef nonnull %21) #14, !dbg !62
  br label %24, !dbg !74

24:                                               ; preds = %23, %19
  resume { ptr, i32 } %20, !dbg !48

25:                                               ; preds = %17
  store ptr %18, ptr %0, align 8, !dbg !75, !tbaa !23
  %26 = getelementptr i8, ptr %18, i64 %9, !dbg !76
  store ptr %26, ptr %11, align 8, !dbg !77, !tbaa !78
  tail call void @llvm.memset.p0.i64(ptr nonnull align 4 %18, i8 0, i64 %9, i1 false), !dbg !79, !tbaa !86
  store ptr %26, ptr %10, align 8, !dbg !88, !tbaa !15
  %27 = add i64 %7, -4, !dbg !91
  %28 = sub i64 %27, %8, !dbg !91
  %29 = lshr i64 %28, 2, !dbg !91
  %30 = add nuw nsw i64 %29, 1, !dbg !91
  %31 = icmp ult i64 %28, 28, !dbg !91
  %32 = ptrtoint ptr %18 to i64
  %33 = sub i64 %32, %8, !dbg !91
  %34 = icmp ult i64 %33, 128, !dbg !91
  %35 = or i1 %31, %34, !dbg !91
  br i1 %35, label %57, label %36, !dbg !91

36:                                               ; preds = %25
  %37 = and i64 %30, 9223372036854775800, !dbg !91
  %38 = shl i64 %37, 2, !dbg !91
  %39 = getelementptr i8, ptr %6, i64 %38, !dbg !91
  %40 = shl i64 %37, 2, !dbg !91
  %41 = getelementptr i8, ptr %18, i64 %40, !dbg !91
  %42 = insertelement <8 x i32> poison, i32 %2, i64 0, !dbg !91
  %43 = shufflevector <8 x i32> %42, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !91
  br label %44, !dbg !91

44:                                               ; preds = %44, %36
  %45 = phi i64 [ 0, %36 ], [ %53, %44 ]
  %46 = shl i64 %45, 2, !dbg !91
  %47 = getelementptr i8, ptr %6, i64 %46, !dbg !91
  %48 = shl i64 %45, 2, !dbg !91
  %49 = getelementptr i8, ptr %18, i64 %48, !dbg !91
  %50 = load <8 x i32>, ptr %47, align 4, !dbg !95, !tbaa !86
  %51 = mul nsw <8 x i32> %50, %43, !dbg !96
  %52 = add nsw <8 x i32> %51, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>, !dbg !99
  store <8 x i32> %52, ptr %49, align 4, !dbg !100, !tbaa !86
  %53 = add nuw i64 %45, 8
  %54 = icmp eq i64 %53, %37
  br i1 %54, label %55, label %44, !llvm.loop !101

55:                                               ; preds = %44
  %56 = icmp eq i64 %30, %37, !dbg !91
  br i1 %56, label %69, label %57, !dbg !91

57:                                               ; preds = %25, %55
  %58 = phi ptr [ %6, %25 ], [ %39, %55 ]
  %59 = phi ptr [ %18, %25 ], [ %41, %55 ]
  br label %60, !dbg !91

60:                                               ; preds = %57, %60
  %61 = phi ptr [ %66, %60 ], [ %58, %57 ]
  %62 = phi ptr [ %67, %60 ], [ %59, %57 ]
  %63 = load i32, ptr %61, align 4, !dbg !95, !tbaa !86
  %64 = mul nsw i32 %63, %2, !dbg !96
  %65 = add nsw i32 %64, 1, !dbg !99
  store i32 %65, ptr %62, align 4, !dbg !100, !tbaa !86
  %66 = getelementptr inbounds i32, ptr %61, i64 1, !dbg !106
  %67 = getelementptr inbounds i32, ptr %62, i64 1, !dbg !110
  %68 = icmp eq ptr %66, %5, !dbg !113
  br i1 %68, label %69, label %60, !dbg !91, !llvm.loop !118

69:                                               ; preds = %60, %55, %3
  ret void, !dbg !119
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z5totalRKNSt3__16vectorIlNS_9allocatorIlEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #1 !dbg !120 {
  %2 = load ptr, ptr %0, align 8, !dbg !121, !tbaa !124
  %3 = getelementptr inbounds %"class.std::__1::vector.3", ptr %0, i64 0, i32 1, !dbg !128
  %4 = load ptr, ptr %3, align 8, !dbg !128, !tbaa !131
  %5 = icmp eq ptr %2, %4, !dbg !132
  br i1 %5, label %40, label %6, !dbg !140

6:                                                ; preds = %1
  %7 = ptrtoint ptr %4 to i64, !dbg !132
  %8 = ptrtoint ptr %2 to i64, !dbg !128
  %9 = add i64 %7, -8, !dbg !140
  %10 = sub i64 %9, %8, !dbg !140
  %11 = lshr i64 %10, 3, !dbg !140
  %12 = add nuw nsw i64 %11, 1, !dbg !140
  %13 = icmp ult i64 %10, 24, !dbg !140
  br i1 %13, label %30, label %14, !dbg !140

14:                                               ; preds = %6
  %15 = and i64 %12, 4611686018427387900, !dbg !140
  %16 = shl i64 %15, 3, !dbg !140
  %17 = getelementptr i8, ptr %2, i64 %16, !dbg !140
  br label %18, !dbg !140

18:                                               ; preds = %18, %14
  %19 = phi i64 [ 0, %14 ], [ %25, %18 ]
  %20 = phi <4 x i64> [ zeroinitializer, %14 ], [ %24, %18 ]
  %21 = shl i64 %19, 3, !dbg !140
  %22 = getelementptr i8, ptr %2, i64 %21, !dbg !140
  %23 = load <4 x i64>, ptr %22, align 8, !dbg !141, !tbaa !142
  %24 = add <4 x i64> %23, %20, !dbg !144
  %25 = add nuw i64 %19, 4
  %26 = icmp eq i64 %25, %15
  br i1 %26, label %27, label %18, !llvm.loop !145

27:                                               ; preds = %18
  %28 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %24), !dbg !140
  %29 = icmp eq i64 %12, %15, !dbg !140
  br i1 %29, label %40, label %30, !dbg !140

30:                                               ; preds = %6, %27
  %31 = phi i64 [ 0, %6 ], [ %28, %27 ]
  %32 = phi ptr [ %2, %6 ], [ %17, %27 ]
  br label %33, !dbg !140

33:                                               ; preds = %30, %33
  %34 = phi i64 [ %37, %33 ], [ %31, %30 ]
  %35 = phi ptr [ %38, %33 ], [ %32, %30 ]
  %36 = load i64, ptr %35, align 8, !dbg !141, !tbaa !142
  %37 = add nsw i64 %36, %34, !dbg !144
  %38 = getelementptr inbounds i64, ptr %35, i64 1, !dbg !147
  %39 = icmp eq ptr %38, %4, !dbg !132
  br i1 %39, label %40, label %33, !dbg !140, !llvm.loop !150

40:                                               ; preds = %33, %27, %1
  %41 = phi i64 [ 0, %1 ], [ %28, %27 ], [ %37, %33 ]
  ret i64 %41, !dbg !151
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z6clampvRNSt3__16vectorIfNS_9allocatorIfEEEEff(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, float noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !152 {
  %4 = load ptr, ptr %0, align 8, !dbg !153, !tbaa !156
  %5 = getelementptr inbounds %"class.std::__1::vector.10", ptr %0, i64 0, i32 1, !dbg !160
  %6 = load ptr, ptr %5, align 8, !dbg !160, !tbaa !163
  %7 = icmp eq ptr %4, %6, !dbg !164
  br i1 %7, label %42, label %8, !dbg !169

8:                                                ; preds = %3
  %9 = ptrtoint ptr %6 to i64, !dbg !164
  %10 = ptrtoint ptr %4 to i64, !dbg !160
  %11 = add i64 %9, -4, !dbg !170
  %12 = sub i64 %11, %10, !dbg !170
  %13 = lshr i64 %12, 2, !dbg !170
  %14 = add nuw nsw i64 %13, 1, !dbg !170
  %15 = icmp ult i64 %12, 28, !dbg !170
  br i1 %15, label %40, label %16, !dbg !170

16:                                               ; preds = %8
  %17 = and i64 %14, 9223372036854775800, !dbg !170
  %18 = shl i64 %17, 2, !dbg !170
  %19 = getelementptr i8, ptr %4, i64 %18, !dbg !170
  %20 = insertelement <8 x float> poison, float %1, i64 0, !dbg !170
  %21 = shufflevector <8 x float> %20, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !170
  %22 = insertelement <8 x float> poison, float %2, i64 0, !dbg !170
  %23 = shufflevector <8 x float> %22, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !170
  br label %24, !dbg !170

24:                                               ; preds = %24, %16
  %25 = phi i64 [ 0, %16 ], [ %36, %24 ]
  %26 = shl i64 %25, 2, !dbg !170
  %27 = getelementptr i8, ptr %4, i64 %26, !dbg !170
  %28 = load <8 x float>, ptr %27, align 4, !dbg !171, !tbaa !180
  %29 = fcmp uge <8 x float> %28, %21, !dbg !182
  %30 = fcmp ogt <8 x float> %28, %23, !dbg !183
  %31 = xor <8 x i1> %30, <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, !dbg !184
  %32 = select <8 x i1> %29, <8 x i1> %31, <8 x i1> zeroinitializer, !dbg !184
  %33 = select <8 x i1> %29, <8 x i1> %30, <8 x i1> zeroinitializer, !dbg !184
  %34 = select <8 x i1> %33, <8 x float> %23, <8 x float> %21
  %35 = select <8 x i1> %32, <8 x float> %28, <8 x float> %34
  store <8 x float> %35, ptr %27, align 4, !dbg !185, !tbaa !180
  %36 = add nuw i64 %25, 8
  %37 = icmp eq i64 %36, %17
  br i1 %37, label %38, label %24, !llvm.loop !186

38:                                               ; preds = %24
  %39 = icmp eq i64 %14, %17, !dbg !169
  br i1 %39, label %42, label %40, !dbg !169

40:                                               ; preds = %8, %38
  %41 = phi ptr [ %4, %8 ], [ %19, %38 ]
  br label %43, !dbg !170

42:                                               ; preds = %50, %38, %3
  ret void, !dbg !188

43:                                               ; preds = %40, %50
  %44 = phi ptr [ %52, %50 ], [ %41, %40 ]
  %45 = load float, ptr %44, align 4, !dbg !171, !tbaa !180
  %46 = fcmp olt float %45, %1, !dbg !182
  br i1 %46, label %50, label %47, !dbg !184

47:                                               ; preds = %43
  %48 = fcmp ogt float %45, %2, !dbg !183
  br i1 %48, label %50, label %49, !dbg !184

49:                                               ; preds = %47
  br label %50, !dbg !184

50:                                               ; preds = %49, %47, %43
  %51 = phi float [ %1, %43 ], [ %2, %47 ], [ %45, %49 ]
  store float %51, ptr %44, align 4, !dbg !185, !tbaa !180
  %52 = getelementptr inbounds float, ptr %44, i64 1, !dbg !189
  %53 = icmp eq ptr %52, %6, !dbg !164
  br i1 %53, label %42, label %43, !dbg !169, !llvm.loop !192
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef double @_Z3dotRKNSt3__16vectorIdNS_9allocatorIdEEEES5_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1) local_unnamed_addr #1 !dbg !193 {
  %3 = load ptr, ptr %0, align 8, !dbg !194, !tbaa !197
  %4 = getelementptr inbounds %"class.std::__1::vector.19", ptr %0, i64 0, i32 1, !dbg !201
  %5 = load ptr, ptr %4, align 8, !dbg !201, !tbaa !204
  %6 = icmp eq ptr %3, %5, !dbg !205
  br i1 %6, label %19, label %7, !dbg !213

7:                                                ; preds = %2
  %8 = load ptr, ptr %1, align 8, !dbg !214, !tbaa !197
  br label %9, !dbg !213

9:                                                ; preds = %7, %9
  %10 = phi double [ %15, %9 ], [ 0.000000e+00, %7 ]
  %11 = phi ptr [ %17, %9 ], [ %8, %7 ]
  %12 = phi ptr [ %16, %9 ], [ %3, %7 ]
  %13 = load double, ptr %12, align 8, !dbg !216, !tbaa !217
  %14 = load double, ptr %11, align 8, !dbg !219, !tbaa !217
  %15 = tail call double @llvm.fmuladd.f64(double %13, double %14, double %10), !dbg !220
  %16 = getelementptr inbounds double, ptr %12, i64 1, !dbg !221
  %17 = getelementptr inbounds double, ptr %11, i64 1, !dbg !224
  %18 = icmp eq ptr %16, %5, !dbg !205
  br i1 %18, label %19, label %9, !dbg !213, !llvm.loop !226

19:                                               ; preds = %9, %2
  %20 = phi double [ 0.000000e+00, %2 ], [ %15, %9 ]
  ret double %20, !dbg !228
}

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #3 comdat align 2 !dbg !229 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str) #12, !dbg !230
  unreachable, !dbg !230
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #4 comdat personality ptr @__gxx_personality_v0 !dbg !231 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #15, !dbg !233
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !234

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #12, !dbg !233
  unreachable, !dbg !233

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !235
  tail call void @__cxa_free_exception(ptr %2) #15, !dbg !233
  resume { ptr, i32 } %5, !dbg !233
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !236 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !237
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !238, !tbaa !239
  ret void, !dbg !241
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #5

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #6

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #7

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #9

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #11

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { noreturn }
attributes #13 = { builtin allocsize(0) }
attributes #14 = { builtin nounwind }
attributes #15 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "v03_stdvec.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "scaled", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 595, column: 41, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "size", scope: !13, file: !13, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!14 = distinct !DILocation(line: 5, column: 26, scope: !8)
!15 = !{!16, !17, i64 8}
!16 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !17, i64 0, !17, i64 8, !20, i64 16}
!17 = !{!"any pointer", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !21, i64 0}
!21 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !17, i64 0}
!22 = !DILocation(line: 595, column: 56, scope: !12, inlinedAt: !14)
!23 = !{!16, !17, i64 0}
!24 = !DILocation(line: 595, column: 48, scope: !12, inlinedAt: !14)
!25 = !DILocation(line: 727, column: 11, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "vector", scope: !13, file: !13, line: 1118, type: !9, scopeLine: 1118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = distinct !DILocation(line: 5, column: 20, scope: !8)
!28 = !DILocation(line: 728, column: 46, scope: !26, inlinedAt: !27)
!29 = !DILocation(line: 1120, column: 11, scope: !26, inlinedAt: !27)
!30 = !DILocation(line: 1120, column: 7, scope: !26, inlinedAt: !27)
!31 = !DILocation(line: 739, column: 13, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__vallocate", scope: !13, file: !13, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = distinct !DILocation(line: 1121, column: 5, scope: !26, inlinedAt: !27)
!34 = !DILocation(line: 739, column: 9, scope: !32, inlinedAt: !33)
!35 = !DILocation(line: 740, column: 7, scope: !32, inlinedAt: !33)
!36 = !DILocation(line: 271, column: 10, scope: !37, inlinedAt: !39)
!37 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !38, file: !38, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!38 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!39 = distinct !DILocation(line: 295, column: 10, scope: !40, inlinedAt: !41)
!40 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !38, file: !38, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = distinct !DILocation(line: 125, column: 32, scope: !42, inlinedAt: !44)
!42 = distinct !DISubprogram(name: "allocate", scope: !43, file: !43, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!44 = distinct !DILocation(line: 55, column: 19, scope: !45, inlinedAt: !47)
!45 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<int> >", scope: !46, file: !46, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!47 = distinct !DILocation(line: 741, column: 25, scope: !32, inlinedAt: !33)
!48 = !DILocation(line: 1125, column: 1, scope: !26, inlinedAt: !27)
!49 = !DILocation(line: 489, column: 18, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 86, column: 7, scope: !52, inlinedAt: !54)
!52 = distinct !DISubprogram(name: "~__exception_guard_exceptions", scope: !53, file: !53, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/exception_guard.h", directory: "")
!54 = distinct !DILocation(line: 1125, column: 1, scope: !26, inlinedAt: !27)
!55 = !DILocation(line: 489, column: 27, scope: !50, inlinedAt: !51)
!56 = !DILocation(line: 489, column: 11, scope: !50, inlinedAt: !51)
!57 = !DILocation(line: 927, column: 18, scope: !58, inlinedAt: !59)
!58 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !13, file: !13, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!59 = distinct !DILocation(line: 920, column: 5, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "__clear", scope: !13, file: !13, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = distinct !DILocation(line: 490, column: 16, scope: !50, inlinedAt: !51)
!62 = !DILocation(line: 280, column: 3, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !38, file: !38, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 302, column: 10, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !38, file: !38, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = distinct !DILocation(line: 317, column: 12, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !38, file: !38, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = distinct !DILocation(line: 139, column: 7, scope: !69, inlinedAt: !70)
!69 = distinct !DISubprogram(name: "deallocate", scope: !43, file: !43, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = distinct !DILocation(line: 289, column: 9, scope: !71, inlinedAt: !73)
!71 = distinct !DISubprogram(name: "deallocate", scope: !72, file: !72, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!73 = distinct !DILocation(line: 492, column: 9, scope: !50, inlinedAt: !51)
!74 = !DILocation(line: 493, column: 7, scope: !50, inlinedAt: !51)
!75 = !DILocation(line: 742, column: 23, scope: !32, inlinedAt: !33)
!76 = !DILocation(line: 744, column: 34, scope: !32, inlinedAt: !33)
!77 = !DILocation(line: 744, column: 23, scope: !32, inlinedAt: !33)
!78 = !{!17, !17, i64 0}
!79 = !DILocation(line: 173, column: 5, scope: !80, inlinedAt: !81)
!80 = distinct !DISubprogram(name: "construct<int>", scope: !43, file: !43, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = distinct !DILocation(line: 296, column: 9, scope: !82, inlinedAt: !83)
!82 = distinct !DISubprogram(name: "construct<int, void>", scope: !72, file: !72, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = distinct !DILocation(line: 1057, column: 5, scope: !84, inlinedAt: !85)
!84 = distinct !DISubprogram(name: "__construct_at_end", scope: !13, file: !13, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = distinct !DILocation(line: 1122, column: 5, scope: !26, inlinedAt: !27)
!86 = !{!87, !87, i64 0}
!87 = !{!"int", !18, i64 0}
!88 = !DILocation(line: 882, column: 19, scope: !89, inlinedAt: !90)
!89 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !13, file: !13, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = distinct !DILocation(line: 1059, column: 1, scope: !84, inlinedAt: !85)
!91 = !DILocation(line: 23, column: 3, scope: !92, inlinedAt: !94)
!92 = distinct !DISubprogram(name: "transform<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<int *>, (lambda at v03_stdvec.cpp:6:51)>", scope: !93, file: !93, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/transform.h", directory: "")
!94 = distinct !DILocation(line: 6, column: 3, scope: !8)
!95 = !DILocation(line: 24, column: 22, scope: !92, inlinedAt: !94)
!96 = !DILocation(line: 6, column: 73, scope: !97, inlinedAt: !98)
!97 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = distinct !DILocation(line: 24, column: 17, scope: !92, inlinedAt: !94)
!99 = !DILocation(line: 6, column: 77, scope: !97, inlinedAt: !98)
!100 = !DILocation(line: 24, column: 15, scope: !92, inlinedAt: !94)
!101 = distinct !{!101, !91, !102, !103, !104, !105}
!102 = !DILocation(line: 24, column: 30, scope: !92, inlinedAt: !94)
!103 = !{!"llvm.loop.mustprogress"}
!104 = !{!"llvm.loop.isvectorized", i32 1}
!105 = !{!"llvm.loop.unroll.runtime.disable"}
!106 = !DILocation(line: 53, column: 5, scope: !107, inlinedAt: !109)
!107 = distinct !DISubprogram(name: "operator++", scope: !108, file: !108, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!109 = distinct !DILocation(line: 23, column: 29, scope: !92, inlinedAt: !94)
!110 = !DILocation(line: 53, column: 5, scope: !111, inlinedAt: !112)
!111 = distinct !DISubprogram(name: "operator++", scope: !108, file: !108, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = distinct !DILocation(line: 23, column: 46, scope: !92, inlinedAt: !94)
!113 = !DILocation(line: 109, column: 21, scope: !114, inlinedAt: !115)
!114 = distinct !DISubprogram(name: "operator==<const int *>", scope: !108, file: !108, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!115 = distinct !DILocation(line: 133, column: 16, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "operator!=<const int *>", scope: !108, file: !108, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = distinct !DILocation(line: 23, column: 18, scope: !92, inlinedAt: !94)
!118 = distinct !{!118, !91, !102, !103, !104}
!119 = !DILocation(line: 8, column: 1, scope: !8)
!120 = distinct !DISubprogram(name: "total", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!121 = !DILocation(line: 1375, column: 28, scope: !122, inlinedAt: !123)
!122 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!123 = distinct !DILocation(line: 9, column: 67, scope: !120)
!124 = !{!125, !17, i64 0}
!125 = !{!"_ZTSNSt3__16vectorIlNS_9allocatorIlEEEE", !17, i64 0, !17, i64 8, !126, i64 16}
!126 = !{!"_ZTSNSt3__117__compressed_pairIPlNS_9allocatorIlEEEE", !127, i64 0}
!127 = !{!"_ZTSNSt3__122__compressed_pair_elemIPlLi0ELb0EEE", !17, i64 0}
!128 = !DILocation(line: 1387, column: 28, scope: !129, inlinedAt: !130)
!129 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!130 = distinct !DILocation(line: 9, column: 78, scope: !120)
!131 = !{!125, !17, i64 8}
!132 = !DILocation(line: 109, column: 21, scope: !133, inlinedAt: !134)
!133 = distinct !DISubprogram(name: "operator==<const long *>", scope: !108, file: !108, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!134 = distinct !DILocation(line: 133, column: 16, scope: !135, inlinedAt: !136)
!135 = distinct !DISubprogram(name: "operator!=<const long *>", scope: !108, file: !108, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!136 = distinct !DILocation(line: 28, column: 18, scope: !137, inlinedAt: !139)
!137 = distinct !DISubprogram(name: "accumulate<std::__1::__wrap_iter<const long *>, long>", scope: !138, file: !138, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/accumulate.h", directory: "")
!139 = distinct !DILocation(line: 9, column: 49, scope: !120)
!140 = !DILocation(line: 28, column: 3, scope: !137, inlinedAt: !139)
!141 = !DILocation(line: 32, column: 23, scope: !137, inlinedAt: !139)
!142 = !{!143, !143, i64 0}
!143 = !{!"long", !18, i64 0}
!144 = !DILocation(line: 32, column: 21, scope: !137, inlinedAt: !139)
!145 = distinct !{!145, !140, !146, !103, !104, !105}
!146 = !DILocation(line: 32, column: 24, scope: !137, inlinedAt: !139)
!147 = !DILocation(line: 53, column: 5, scope: !148, inlinedAt: !149)
!148 = distinct !DISubprogram(name: "operator++", scope: !108, file: !108, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = distinct !DILocation(line: 28, column: 29, scope: !137, inlinedAt: !139)
!150 = distinct !{!150, !140, !146, !103, !105, !104}
!151 = !DILocation(line: 9, column: 42, scope: !120)
!152 = distinct !DISubprogram(name: "clampv", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!153 = !DILocation(line: 1369, column: 28, scope: !154, inlinedAt: !155)
!154 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!155 = distinct !DILocation(line: 10, column: 71, scope: !152)
!156 = !{!157, !17, i64 0}
!157 = !{!"_ZTSNSt3__16vectorIfNS_9allocatorIfEEEE", !17, i64 0, !17, i64 8, !158, i64 16}
!158 = !{!"_ZTSNSt3__117__compressed_pairIPfNS_9allocatorIfEEEE", !159, i64 0}
!159 = !{!"_ZTSNSt3__122__compressed_pair_elemIPfLi0ELb0EEE", !17, i64 0}
!160 = !DILocation(line: 1381, column: 28, scope: !161, inlinedAt: !162)
!161 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = distinct !DILocation(line: 10, column: 71, scope: !152)
!163 = !{!157, !17, i64 8}
!164 = !DILocation(line: 109, column: 21, scope: !165, inlinedAt: !166)
!165 = distinct !DISubprogram(name: "operator==<float *>", scope: !108, file: !108, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!166 = distinct !DILocation(line: 133, column: 16, scope: !167, inlinedAt: !168)
!167 = distinct !DISubprogram(name: "operator!=<float *>", scope: !108, file: !108, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!168 = distinct !DILocation(line: 10, column: 71, scope: !152)
!169 = !DILocation(line: 10, column: 71, scope: !152)
!170 = !DILocation(line: 10, column: 58, scope: !152)
!171 = !DILocation(line: 41, column: 12, scope: !172, inlinedAt: !174)
!172 = distinct !DISubprogram(name: "operator()<float, float>", scope: !173, file: !173, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!173 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!174 = distinct !DILocation(line: 30, column: 10, scope: !175, inlinedAt: !177)
!175 = distinct !DISubprogram(name: "clamp<float, std::__1::__less<void, void> >", scope: !176, file: !176, line: 25, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!176 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/clamp.h", directory: "")
!177 = distinct !DILocation(line: 38, column: 10, scope: !178, inlinedAt: !179)
!178 = distinct !DISubprogram(name: "clamp<float>", scope: !176, file: !176, line: 35, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!179 = distinct !DILocation(line: 10, column: 80, scope: !152)
!180 = !{!181, !181, i64 0}
!181 = !{!"float", !18, i64 0}
!182 = !DILocation(line: 41, column: 18, scope: !172, inlinedAt: !174)
!183 = !DILocation(line: 30, column: 10, scope: !175, inlinedAt: !177)
!184 = !DILocation(line: 10, column: 80, scope: !152)
!185 = !DILocation(line: 10, column: 78, scope: !152)
!186 = distinct !{!186, !170, !187, !104, !105}
!187 = !DILocation(line: 10, column: 100, scope: !152)
!188 = !DILocation(line: 10, column: 103, scope: !152)
!189 = !DILocation(line: 53, column: 5, scope: !190, inlinedAt: !191)
!190 = distinct !DISubprogram(name: "operator++", scope: !108, file: !108, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!191 = distinct !DILocation(line: 10, column: 71, scope: !152)
!192 = distinct !{!192, !170, !187, !105, !104}
!193 = distinct !DISubprogram(name: "dot", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!194 = !DILocation(line: 1375, column: 28, scope: !195, inlinedAt: !196)
!195 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!196 = distinct !DILocation(line: 12, column: 31, scope: !193)
!197 = !{!198, !17, i64 0}
!198 = !{!"_ZTSNSt3__16vectorIdNS_9allocatorIdEEEE", !17, i64 0, !17, i64 8, !199, i64 16}
!199 = !{!"_ZTSNSt3__117__compressed_pairIPdNS_9allocatorIdEEEE", !200, i64 0}
!200 = !{!"_ZTSNSt3__122__compressed_pair_elemIPdLi0ELb0EEE", !17, i64 0}
!201 = !DILocation(line: 1387, column: 28, scope: !202, inlinedAt: !203)
!202 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!203 = distinct !DILocation(line: 12, column: 42, scope: !193)
!204 = !{!198, !17, i64 8}
!205 = !DILocation(line: 109, column: 21, scope: !206, inlinedAt: !207)
!206 = distinct !DISubprogram(name: "operator==<const double *>", scope: !108, file: !108, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!207 = distinct !DILocation(line: 133, column: 16, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "operator!=<const double *>", scope: !108, file: !108, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 28, column: 19, scope: !210, inlinedAt: !212)
!210 = distinct !DISubprogram(name: "inner_product<std::__1::__wrap_iter<const double *>, std::__1::__wrap_iter<const double *>, double>", scope: !211, file: !211, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!211 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/inner_product.h", directory: "")
!212 = distinct !DILocation(line: 12, column: 10, scope: !193)
!213 = !DILocation(line: 28, column: 3, scope: !210, inlinedAt: !212)
!214 = !DILocation(line: 1375, column: 28, scope: !195, inlinedAt: !215)
!215 = distinct !DILocation(line: 12, column: 51, scope: !193)
!216 = !DILocation(line: 32, column: 23, scope: !210, inlinedAt: !212)
!217 = !{!218, !218, i64 0}
!218 = !{!"double", !18, i64 0}
!219 = !DILocation(line: 32, column: 35, scope: !210, inlinedAt: !212)
!220 = !DILocation(line: 32, column: 21, scope: !210, inlinedAt: !212)
!221 = !DILocation(line: 53, column: 5, scope: !222, inlinedAt: !223)
!222 = distinct !DISubprogram(name: "operator++", scope: !108, file: !108, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!223 = distinct !DILocation(line: 28, column: 31, scope: !210, inlinedAt: !212)
!224 = !DILocation(line: 53, column: 5, scope: !222, inlinedAt: !225)
!225 = distinct !DILocation(line: 28, column: 49, scope: !210, inlinedAt: !212)
!226 = distinct !{!226, !213, !227, !103}
!227 = !DILocation(line: 32, column: 36, scope: !210, inlinedAt: !212)
!228 = !DILocation(line: 12, column: 3, scope: !193)
!229 = distinct !DISubprogram(name: "__throw_length_error", scope: !13, file: !13, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!230 = !DILocation(line: 940, column: 78, scope: !229)
!231 = distinct !DISubprogram(name: "__throw_length_error", scope: !232, file: !232, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!232 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!233 = !DILocation(line: 241, column: 3, scope: !231)
!234 = !DILocation(line: 241, column: 9, scope: !231)
!235 = !DILocation(line: 245, column: 1, scope: !231)
!236 = distinct !DISubprogram(name: "length_error", scope: !232, file: !232, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!237 = !DILocation(line: 152, column: 66, scope: !236)
!238 = !DILocation(line: 152, column: 83, scope: !236)
!239 = !{!240, !240, i64 0}
!240 = !{!"vtable pointer", !19, i64 0}
!241 = !DILocation(line: 152, column: 84, scope: !236)
