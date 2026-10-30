; ModuleID = 's01_vector_ops.cpp'
source_filename = "s01_vector_ops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::vector.1" = type { ptr, ptr, %"class.std::__1::__compressed_pair.2" }
%"class.std::__1::__compressed_pair.2" = type { %"struct.std::__1::__compressed_pair_elem.3" }
%"struct.std::__1::__compressed_pair_elem.3" = type { ptr }
%struct.Point = type { i32, i32 }
%"class.std::__1::vector.10" = type { ptr, ptr, %"class.std::__1::__compressed_pair.11" }
%"class.std::__1::__compressed_pair.11" = type { %"struct.std::__1::__compressed_pair_elem.12" }
%"struct.std::__1::__compressed_pair_elem.12" = type { ptr }

$_ZNSt3__16vectorIiNS_9allocatorIiEEE13shrink_to_fitEv = comdat any

$_ZNSt3__16vectorIiNS_9allocatorIiEEE6insertENS_11__wrap_iterIPKiEERS5_ = comdat any

$__clang_call_terminate = comdat any

$_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

$_ZSt28__throw_bad_array_new_lengthB8ne180100v = comdat any

$_ZNKSt3__16vectorI5PointNS_9allocatorIS1_EEE20__throw_length_errorB8ne180100Ev = comdat any

@.str = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTISt20bad_array_new_length = external constant ptr

; Function Attrs: mustprogress uwtable
define dso_local noundef i64 @_Z13vector_growthi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = alloca %"class.std::__1::vector", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #15, !dbg !11
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false), !dbg !12
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %2, i64 0, i32 2, !dbg !16
  %4 = icmp sgt i32 %0, 0, !dbg !21
  br i1 %4, label %5, label %10, !dbg !22

5:                                                ; preds = %1
  %6 = getelementptr inbounds %"class.std::__1::vector", ptr %2, i64 0, i32 1
  br label %12, !dbg !22

7:                                                ; preds = %111
  %8 = icmp eq ptr %112, null, !dbg !23
  br i1 %8, label %10, label %9, !dbg !28

9:                                                ; preds = %7
  tail call void @_ZdlPv(ptr noundef nonnull %112) #16, !dbg !29
  br label %10, !dbg !43

10:                                               ; preds = %1, %7, %9
  %11 = phi i64 [ %121, %7 ], [ %121, %9 ], [ 0, %1 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #15, !dbg !44
  ret i64 %11, !dbg !44

12:                                               ; preds = %5, %111
  %13 = phi ptr [ null, %5 ], [ %114, %111 ]
  %14 = phi i64 [ 0, %5 ], [ %121, %111 ]
  %15 = phi i64 [ 0, %5 ], [ %118, %111 ]
  %16 = phi i32 [ 0, %5 ], [ %122, %111 ]
  %17 = phi ptr [ null, %5 ], [ %113, %111 ]
  %18 = phi ptr [ null, %5 ], [ %112, %111 ]
  %19 = icmp ult ptr %13, %17, !dbg !45
  br i1 %19, label %20, label %22, !dbg !48

20:                                               ; preds = %12
  store i32 %16, ptr %13, align 4, !dbg !49, !tbaa !56
  %21 = getelementptr inbounds i32, ptr %13, i64 1, !dbg !60
  br label %111, !dbg !61

22:                                               ; preds = %12
  %23 = ptrtoint ptr %13 to i64, !dbg !62
  %24 = ptrtoint ptr %18 to i64, !dbg !62
  %25 = sub i64 %23, %24, !dbg !62
  %26 = ashr exact i64 %25, 2, !dbg !62
  %27 = add nsw i64 %26, 1, !dbg !67
  %28 = icmp ugt i64 %27, 4611686018427387903, !dbg !68
  br i1 %28, label %29, label %31, !dbg !71

29:                                               ; preds = %22
  store ptr %13, ptr %6, align 8, !dbg !72, !tbaa !73
  store ptr %17, ptr %3, align 8, !dbg !75, !tbaa !73
  store ptr %18, ptr %2, align 8, !dbg !75, !tbaa !73
  invoke void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %2) #17
          to label %30 unwind label %126, !dbg !76

30:                                               ; preds = %29
  unreachable, !dbg !76

31:                                               ; preds = %22
  %32 = ptrtoint ptr %17 to i64, !dbg !77
  %33 = sub i64 %32, %24, !dbg !77
  %34 = icmp ult i64 %33, 9223372036854775804, !dbg !79
  %35 = ashr exact i64 %33, 1, !dbg !80
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 %27), !dbg !80
  %37 = select i1 %34, i64 %36, i64 4611686018427387903, !dbg !80
  %38 = icmp eq i64 %37, 0, !dbg !81
  br i1 %38, label %46, label %39, !dbg !85

39:                                               ; preds = %31
  %40 = icmp ugt i64 %37, 4611686018427387903, !dbg !86
  br i1 %40, label %41, label %43, !dbg !92

41:                                               ; preds = %39
  store ptr %17, ptr %3, align 8, !dbg !75, !tbaa !73
  store ptr %18, ptr %2, align 8, !dbg !75, !tbaa !73
  invoke void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #17
          to label %42 unwind label %126, !dbg !93

42:                                               ; preds = %41
  unreachable, !dbg !93

43:                                               ; preds = %39
  %44 = shl nuw i64 %37, 2, !dbg !94
  %45 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %44) #18
          to label %46 unwind label %124, !dbg !95

46:                                               ; preds = %43, %31
  %47 = phi ptr [ null, %31 ], [ %45, %43 ], !dbg !100
  %48 = ptrtoint ptr %47 to i64, !dbg !101
  %49 = getelementptr inbounds i32, ptr %47, i64 %26, !dbg !101
  %50 = getelementptr inbounds i32, ptr %47, i64 %37, !dbg !102
  store i32 %16, ptr %49, align 4, !dbg !103, !tbaa !56
  %51 = getelementptr inbounds i32, ptr %49, i64 1, !dbg !106
  %52 = icmp eq ptr %13, %18, !dbg !107
  br i1 %52, label %107, label %53, !dbg !128

53:                                               ; preds = %46
  %54 = add i64 %23, -4, !dbg !128
  %55 = sub i64 %54, %24, !dbg !128
  %56 = lshr i64 %55, 2, !dbg !128
  %57 = add nuw nsw i64 %56, 1, !dbg !128
  %58 = icmp ult i64 %55, 252, !dbg !128
  br i1 %58, label %97, label %59, !dbg !128

59:                                               ; preds = %53
  %60 = add i64 %23, -4, !dbg !128
  %61 = sub i64 %60, %24, !dbg !128
  %62 = and i64 %61, -4, !dbg !128
  %63 = getelementptr i8, ptr %47, i64 -4, !dbg !128
  %64 = getelementptr i8, ptr %63, i64 %25, !dbg !128
  %65 = and i64 %61, -4, !dbg !128
  %66 = sub i64 0, %65, !dbg !128
  %67 = getelementptr i8, ptr %64, i64 %66, !dbg !128
  %68 = icmp ugt ptr %67, %64, !dbg !128
  %69 = getelementptr i8, ptr %13, i64 -4, !dbg !128
  %70 = sub i64 0, %62, !dbg !128
  %71 = getelementptr i8, ptr %69, i64 %70, !dbg !128
  %72 = icmp ugt ptr %71, %69, !dbg !128
  %73 = or i1 %68, %72, !dbg !128
  br i1 %73, label %97, label %74

74:                                               ; preds = %59
  %75 = add i64 %25, %48, !dbg !128
  %76 = sub i64 %23, %75, !dbg !128
  %77 = icmp ult i64 %76, 128, !dbg !128
  br i1 %77, label %97, label %78

78:                                               ; preds = %74
  %79 = and i64 %57, 9223372036854775800, !dbg !128
  %80 = mul i64 %79, -4, !dbg !128
  %81 = getelementptr i8, ptr %49, i64 %80, !dbg !128
  %82 = mul i64 %79, -4, !dbg !128
  %83 = getelementptr i8, ptr %13, i64 %82, !dbg !128
  %84 = getelementptr i32, ptr %13, i64 -8, !dbg !128
  %85 = getelementptr i32, ptr %49, i64 -8, !dbg !128
  br label %86, !dbg !128

86:                                               ; preds = %86, %78
  %87 = phi i64 [ 0, %78 ], [ %93, %86 ]
  %88 = mul i64 %87, -4, !dbg !128
  %89 = mul i64 %87, -4, !dbg !128
  %90 = getelementptr i8, ptr %84, i64 %89, !dbg !129
  %91 = load <8 x i32>, ptr %90, align 4, !dbg !129, !tbaa !56, !noalias !130
  %92 = getelementptr i8, ptr %85, i64 %88, !dbg !139
  store <8 x i32> %91, ptr %92, align 4, !dbg !139, !tbaa !56, !noalias !130
  %93 = add nuw i64 %87, 8
  %94 = icmp eq i64 %93, %79
  br i1 %94, label %95, label %86, !llvm.loop !140

95:                                               ; preds = %86
  %96 = icmp eq i64 %57, %79, !dbg !128
  br i1 %96, label %107, label %97, !dbg !128

97:                                               ; preds = %74, %59, %53, %95
  %98 = phi ptr [ %49, %74 ], [ %49, %59 ], [ %49, %53 ], [ %81, %95 ]
  %99 = phi ptr [ %13, %74 ], [ %13, %59 ], [ %13, %53 ], [ %83, %95 ]
  br label %100, !dbg !128

100:                                              ; preds = %97, %100
  %101 = phi ptr [ %105, %100 ], [ %98, %97 ], !dbg !145
  %102 = phi ptr [ %103, %100 ], [ %99, %97 ]
  %103 = getelementptr inbounds i32, ptr %102, i64 -1, !dbg !145
  %104 = load i32, ptr %103, align 4, !dbg !129, !tbaa !56, !noalias !130
  %105 = getelementptr inbounds i32, ptr %101, i64 -1, !dbg !151
  store i32 %104, ptr %105, align 4, !dbg !139, !tbaa !56, !noalias !130
  %106 = icmp eq ptr %103, %18, !dbg !107
  br i1 %106, label %107, label %100, !dbg !128, !llvm.loop !153

107:                                              ; preds = %100, %95, %46
  %108 = phi ptr [ %49, %46 ], [ %81, %95 ], [ %105, %100 ], !dbg !154
  %109 = icmp eq ptr %18, null, !dbg !158
  br i1 %109, label %111, label %110, !dbg !158

110:                                              ; preds = %107
  tail call void @_ZdlPv(ptr noundef nonnull %18) #16, !dbg !161
  br label %111, !dbg !167

111:                                              ; preds = %110, %107, %20
  %112 = phi ptr [ %18, %20 ], [ %108, %107 ], [ %108, %110 ]
  %113 = phi ptr [ %17, %20 ], [ %50, %107 ], [ %50, %110 ]
  %114 = phi ptr [ %21, %20 ], [ %51, %107 ], [ %51, %110 ], !dbg !72
  %115 = ptrtoint ptr %113 to i64, !dbg !168
  %116 = ptrtoint ptr %112 to i64, !dbg !168
  %117 = sub i64 %115, %116, !dbg !168
  %118 = ashr exact i64 %117, 2, !dbg !168
  %119 = icmp ne i64 %118, %15, !dbg !170
  %120 = zext i1 %119 to i64, !dbg !171
  %121 = add i64 %14, %120, !dbg !171
  %122 = add nuw nsw i32 %16, 1, !dbg !172
  %123 = icmp eq i32 %122, %0, !dbg !21
  br i1 %123, label %7, label %12, !dbg !22, !llvm.loop !173

124:                                              ; preds = %43
  %125 = landingpad { ptr, i32 }
          cleanup, !dbg !44
  store ptr %17, ptr %3, align 8, !dbg !75, !tbaa !73
  store ptr %18, ptr %2, align 8, !dbg !75, !tbaa !73
  br label %129, !dbg !44

126:                                              ; preds = %29, %41
  %127 = landingpad { ptr, i32 }
          cleanup, !dbg !44
  %128 = load ptr, ptr %2, align 8, !dbg !175, !tbaa !178
  br label %129, !dbg !44

129:                                              ; preds = %126, %124
  %130 = phi ptr [ %18, %124 ], [ %128, %126 ], !dbg !175
  %131 = phi { ptr, i32 } [ %125, %124 ], [ %127, %126 ]
  %132 = icmp eq ptr %130, null, !dbg !182
  br i1 %132, label %134, label %133, !dbg !183

133:                                              ; preds = %129
  store ptr %130, ptr %6, align 8, !dbg !184, !tbaa !189
  call void @_ZdlPv(ptr noundef nonnull %130) #16, !dbg !190
  br label %134, !dbg !196

134:                                              ; preds = %129, %133
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #15, !dbg !44
  resume { ptr, i32 } %131, !dbg !44
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress uwtable
define dso_local noundef i64 @_Z18vector_emplace_sumi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !197 {
  %2 = alloca %"class.std::__1::vector.1", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #15, !dbg !198
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false), !dbg !199
  %3 = sext i32 %0 to i64, !dbg !202
  %4 = getelementptr inbounds %"class.std::__1::vector.1", ptr %2, i64 0, i32 2, !dbg !203
  %5 = icmp eq i32 %0, 0, !dbg !210
  br i1 %5, label %163, label %6, !dbg !211

6:                                                ; preds = %1
  %7 = icmp slt i32 %0, 0, !dbg !212
  br i1 %7, label %8, label %10, !dbg !213

8:                                                ; preds = %6
  invoke void @_ZNKSt3__16vectorI5PointNS_9allocatorIS1_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %2) #17
          to label %9 unwind label %50, !dbg !214

9:                                                ; preds = %8
  unreachable, !dbg !214

10:                                               ; preds = %6
  %11 = shl nuw nsw i64 %3, 3, !dbg !215
  %12 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %11) #18
          to label %13 unwind label %50, !dbg !222

13:                                               ; preds = %10
  %14 = getelementptr inbounds %"class.std::__1::vector.1", ptr %2, i64 0, i32 1, !dbg !225
  %15 = getelementptr inbounds %struct.Point, ptr %12, i64 %3, !dbg !228
  store ptr %12, ptr %2, align 8, !dbg !229, !tbaa !73
  store ptr %12, ptr %14, align 8, !dbg !234, !tbaa !73
  store ptr %15, ptr %4, align 8, !dbg !236, !tbaa !73
  %16 = getelementptr inbounds %"class.std::__1::vector.1", ptr %2, i64 0, i32 1
  br label %52, !dbg !238

17:                                               ; preds = %149
  %18 = icmp eq ptr %150, %152, !dbg !239
  br i1 %18, label %159, label %19, !dbg !245

19:                                               ; preds = %17
  %20 = ptrtoint ptr %150 to i64, !dbg !239
  %21 = ptrtoint ptr %152 to i64, !dbg !239
  %22 = add i64 %21, -8, !dbg !246
  %23 = sub i64 %22, %20, !dbg !246
  %24 = lshr i64 %23, 3, !dbg !246
  %25 = add nuw nsw i64 %24, 1, !dbg !246
  %26 = icmp ult i64 %23, 24, !dbg !246
  br i1 %26, label %47, label %27, !dbg !246

27:                                               ; preds = %19
  %28 = and i64 %25, 4611686018427387900, !dbg !246
  %29 = shl i64 %28, 3, !dbg !246
  %30 = getelementptr i8, ptr %150, i64 %29, !dbg !246
  br label %31, !dbg !246

31:                                               ; preds = %31, %27
  %32 = phi i64 [ 0, %27 ], [ %42, %31 ]
  %33 = phi <4 x i64> [ zeroinitializer, %27 ], [ %41, %31 ]
  %34 = shl i64 %32, 3, !dbg !246
  %35 = getelementptr i8, ptr %150, i64 %34, !dbg !246
  %36 = load <8 x i32>, ptr %35, align 4, !dbg !247, !tbaa !56
  %37 = shufflevector <8 x i32> %36, <8 x i32> poison, <4 x i32> <i32 0, i32 2, i32 4, i32 6>, !dbg !247
  %38 = shufflevector <8 x i32> %36, <8 x i32> poison, <4 x i32> <i32 1, i32 3, i32 5, i32 7>, !dbg !247
  %39 = mul nsw <4 x i32> %38, %37, !dbg !248
  %40 = sext <4 x i32> %39 to <4 x i64>, !dbg !249
  %41 = add <4 x i64> %33, %40, !dbg !250
  %42 = add nuw i64 %32, 4
  %43 = icmp eq i64 %42, %28
  br i1 %43, label %44, label %31, !llvm.loop !251

44:                                               ; preds = %31
  %45 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %41), !dbg !245
  %46 = icmp eq i64 %25, %28, !dbg !245
  br i1 %46, label %159, label %47, !dbg !245

47:                                               ; preds = %19, %44
  %48 = phi i64 [ 0, %19 ], [ %45, %44 ]
  %49 = phi ptr [ %150, %19 ], [ %30, %44 ]
  br label %165, !dbg !246

50:                                               ; preds = %10, %8
  %51 = landingpad { ptr, i32 }
          cleanup, !dbg !253
  br label %176, !dbg !253

52:                                               ; preds = %13, %149
  %53 = phi ptr [ %12, %13 ], [ %152, %149 ]
  %54 = phi i32 [ 0, %13 ], [ %153, %149 ]
  %55 = phi ptr [ %15, %13 ], [ %151, %149 ]
  %56 = phi ptr [ %12, %13 ], [ %150, %149 ]
  %57 = shl nuw nsw i32 %54, 1, !dbg !254
  %58 = icmp ult ptr %53, %55, !dbg !255
  br i1 %58, label %59, label %62, !dbg !258

59:                                               ; preds = %52
  store i32 %54, ptr %53, align 4, !dbg !259, !tbaa !268
  %60 = getelementptr inbounds %struct.Point, ptr %53, i64 0, i32 1, !dbg !270
  store i32 %57, ptr %60, align 4, !dbg !270, !tbaa !271
  %61 = getelementptr inbounds %struct.Point, ptr %53, i64 1, !dbg !272
  br label %149, !dbg !273

62:                                               ; preds = %52
  %63 = ptrtoint ptr %53 to i64, !dbg !274
  %64 = ptrtoint ptr %56 to i64, !dbg !274
  %65 = sub i64 %63, %64, !dbg !274
  %66 = ashr exact i64 %65, 3, !dbg !274
  %67 = add nsw i64 %66, 1, !dbg !278
  %68 = icmp ugt i64 %67, 2305843009213693951, !dbg !279
  br i1 %68, label %69, label %71, !dbg !282

69:                                               ; preds = %62
  invoke void @_ZNKSt3__16vectorI5PointNS_9allocatorIS1_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %2) #17
          to label %70 unwind label %157, !dbg !283

70:                                               ; preds = %69
  unreachable, !dbg !283

71:                                               ; preds = %62
  %72 = ptrtoint ptr %55 to i64, !dbg !284
  %73 = sub i64 %72, %64, !dbg !284
  %74 = icmp ult i64 %73, 9223372036854775800, !dbg !286
  %75 = ashr exact i64 %73, 2, !dbg !287
  %76 = tail call i64 @llvm.umax.i64(i64 %75, i64 %67), !dbg !287
  %77 = select i1 %74, i64 %76, i64 2305843009213693951, !dbg !287
  %78 = icmp ne i64 %77, 0, !dbg !288
  tail call void @llvm.assume(i1 %78), !dbg !290
  %79 = icmp ugt i64 %77, 2305843009213693951, !dbg !291
  br i1 %79, label %80, label %82, !dbg !294

80:                                               ; preds = %71
  invoke void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #17
          to label %81 unwind label %157, !dbg !295

81:                                               ; preds = %80
  unreachable, !dbg !295

82:                                               ; preds = %71
  %83 = shl nuw i64 %77, 3, !dbg !296
  %84 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %83) #18
          to label %85 unwind label %155, !dbg !297

85:                                               ; preds = %82
  %86 = ptrtoint ptr %84 to i64, !dbg !300
  %87 = getelementptr inbounds i8, ptr %84, i64 %65, !dbg !300
  %88 = getelementptr inbounds %struct.Point, ptr %84, i64 %77, !dbg !301
  store i32 %54, ptr %87, align 4, !dbg !302, !tbaa !268
  %89 = getelementptr inbounds %struct.Point, ptr %84, i64 %66, i32 1, !dbg !306
  store i32 %57, ptr %89, align 4, !dbg !306, !tbaa !271
  %90 = getelementptr inbounds %struct.Point, ptr %87, i64 1, !dbg !307
  %91 = icmp eq ptr %53, %56, !dbg !308
  br i1 %91, label %145, label %92, !dbg !324

92:                                               ; preds = %85
  %93 = add i64 %63, -8, !dbg !324
  %94 = sub i64 %93, %64, !dbg !324
  %95 = lshr i64 %94, 3, !dbg !324
  %96 = add nuw nsw i64 %95, 1, !dbg !324
  %97 = icmp ult i64 %94, 408, !dbg !324
  br i1 %97, label %135, label %98, !dbg !324

98:                                               ; preds = %92
  %99 = add i64 %63, -8, !dbg !324
  %100 = sub i64 %99, %64, !dbg !324
  %101 = and i64 %100, -8, !dbg !324
  %102 = getelementptr i8, ptr %84, i64 -8, !dbg !324
  %103 = getelementptr i8, ptr %102, i64 %65, !dbg !324
  %104 = and i64 %100, -8, !dbg !324
  %105 = sub i64 0, %104, !dbg !324
  %106 = getelementptr i8, ptr %103, i64 %105, !dbg !324
  %107 = icmp ugt ptr %106, %103, !dbg !324
  %108 = getelementptr i8, ptr %53, i64 -8, !dbg !324
  %109 = sub i64 0, %101, !dbg !324
  %110 = getelementptr i8, ptr %108, i64 %109, !dbg !324
  %111 = icmp ugt ptr %110, %108, !dbg !324
  %112 = or i1 %107, %111, !dbg !324
  %113 = sub i64 %64, %86
  %114 = icmp ult i64 %113, 128
  %115 = or i1 %112, %114
  br i1 %115, label %135, label %116

116:                                              ; preds = %98
  %117 = and i64 %96, 4611686018427387900, !dbg !324
  %118 = mul i64 %117, -8, !dbg !324
  %119 = getelementptr i8, ptr %87, i64 %118, !dbg !324
  %120 = mul i64 %117, -8, !dbg !324
  %121 = getelementptr i8, ptr %53, i64 %120, !dbg !324
  %122 = getelementptr %struct.Point, ptr %53, i64 -4, !dbg !324
  %123 = getelementptr %struct.Point, ptr %87, i64 -4, !dbg !324
  br label %124, !dbg !324

124:                                              ; preds = %124, %116
  %125 = phi i64 [ 0, %116 ], [ %131, %124 ]
  %126 = mul i64 %125, -8, !dbg !324
  %127 = mul i64 %125, -8, !dbg !324
  %128 = getelementptr i8, ptr %122, i64 %127, !dbg !325
  %129 = load <4 x i64>, ptr %128, align 4, !dbg !325, !noalias !326
  %130 = getelementptr i8, ptr %123, i64 %126, !dbg !325
  store <4 x i64> %129, ptr %130, align 4, !dbg !325, !noalias !326
  %131 = add nuw i64 %125, 4
  %132 = icmp eq i64 %131, %117
  br i1 %132, label %133, label %124, !llvm.loop !335

133:                                              ; preds = %124
  %134 = icmp eq i64 %96, %117, !dbg !324
  br i1 %134, label %145, label %135, !dbg !324

135:                                              ; preds = %98, %92, %133
  %136 = phi ptr [ %87, %98 ], [ %87, %92 ], [ %119, %133 ]
  %137 = phi ptr [ %53, %98 ], [ %53, %92 ], [ %121, %133 ]
  br label %138, !dbg !324

138:                                              ; preds = %135, %138
  %139 = phi ptr [ %142, %138 ], [ %136, %135 ], !dbg !337
  %140 = phi ptr [ %141, %138 ], [ %137, %135 ]
  %141 = getelementptr inbounds %struct.Point, ptr %140, i64 -1, !dbg !337
  %142 = getelementptr inbounds %struct.Point, ptr %139, i64 -1, !dbg !342
  %143 = load i64, ptr %141, align 4, !dbg !325, !noalias !326
  store i64 %143, ptr %142, align 4, !dbg !325, !noalias !326
  %144 = icmp eq ptr %141, %56, !dbg !308
  br i1 %144, label %145, label %138, !dbg !324, !llvm.loop !344

145:                                              ; preds = %138, %133, %85
  %146 = phi ptr [ %87, %85 ], [ %119, %133 ], [ %142, %138 ], !dbg !345
  store ptr %146, ptr %2, align 8, !dbg !346, !tbaa !73
  store ptr %88, ptr %4, align 8, !dbg !348, !tbaa !73
  %147 = icmp eq ptr %56, null, !dbg !350
  br i1 %147, label %149, label %148, !dbg !350

148:                                              ; preds = %145
  tail call void @_ZdlPv(ptr noundef nonnull %56) #16, !dbg !353
  br label %149, !dbg !361

149:                                              ; preds = %148, %145, %59
  %150 = phi ptr [ %56, %59 ], [ %146, %145 ], [ %146, %148 ]
  %151 = phi ptr [ %55, %59 ], [ %88, %145 ], [ %88, %148 ]
  %152 = phi ptr [ %61, %59 ], [ %90, %145 ], [ %90, %148 ], !dbg !362
  store ptr %152, ptr %16, align 8, !dbg !363, !tbaa !364
  %153 = add nuw nsw i32 %54, 1, !dbg !368
  %154 = icmp eq i32 %153, %0, !dbg !369
  br i1 %154, label %17, label %52, !dbg !238, !llvm.loop !370

155:                                              ; preds = %82
  %156 = landingpad { ptr, i32 }
          cleanup, !dbg !253
  br label %176, !dbg !253

157:                                              ; preds = %69, %80
  %158 = landingpad { ptr, i32 }
          cleanup, !dbg !253
  br label %176, !dbg !253

159:                                              ; preds = %165, %44, %17
  %160 = phi i64 [ 0, %17 ], [ %45, %44 ], [ %173, %165 ], !dbg !372
  %161 = icmp eq ptr %150, null, !dbg !373
  br i1 %161, label %163, label %162, !dbg !378

162:                                              ; preds = %159
  tail call void @_ZdlPv(ptr noundef nonnull %150) #16, !dbg !379
  br label %163, !dbg !385

163:                                              ; preds = %1, %159, %162
  %164 = phi i64 [ %160, %159 ], [ %160, %162 ], [ 0, %1 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #15, !dbg !253
  ret i64 %164, !dbg !253

165:                                              ; preds = %47, %165
  %166 = phi i64 [ %173, %165 ], [ %48, %47 ]
  %167 = phi ptr [ %174, %165 ], [ %49, %47 ]
  %168 = load i32, ptr %167, align 4, !dbg !247, !tbaa !268
  %169 = getelementptr inbounds %struct.Point, ptr %167, i64 0, i32 1, !dbg !252
  %170 = load i32, ptr %169, align 4, !dbg !252, !tbaa !271
  %171 = mul nsw i32 %170, %168, !dbg !248
  %172 = sext i32 %171 to i64, !dbg !249
  %173 = add nsw i64 %166, %172, !dbg !250
  %174 = getelementptr inbounds %struct.Point, ptr %167, i64 1, !dbg !386
  %175 = icmp eq ptr %174, %152, !dbg !239
  br i1 %175, label %159, label %165, !dbg !245, !llvm.loop !389

176:                                              ; preds = %155, %157, %50
  %177 = phi { ptr, i32 } [ %51, %50 ], [ %156, %155 ], [ %158, %157 ]
  %178 = load ptr, ptr %2, align 8, !dbg !390, !tbaa !393
  %179 = icmp eq ptr %178, null, !dbg !394
  br i1 %179, label %182, label %180, !dbg !395

180:                                              ; preds = %176
  %181 = getelementptr inbounds %"class.std::__1::vector.1", ptr %2, i64 0, i32 1, !dbg !396
  store ptr %178, ptr %181, align 8, !dbg !401, !tbaa !364
  call void @_ZdlPv(ptr noundef nonnull %178) #16, !dbg !402
  br label %182, !dbg !408

182:                                              ; preds = %176, %180
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #15, !dbg !253
  resume { ptr, i32 } %177, !dbg !253
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i64 @_Z19vector_erase_removeRNSt3__16vectorIiNS_9allocatorIiEEEEi(ptr nocapture noundef nonnull align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !409 {
  %3 = load ptr, ptr %0, align 8, !dbg !410, !tbaa !178
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !413
  %5 = load ptr, ptr %4, align 8, !dbg !413, !tbaa !189
  %6 = ptrtoint ptr %5 to i64, !dbg !416
  %7 = ptrtoint ptr %3 to i64, !dbg !416
  %8 = sub i64 %6, %7, !dbg !416
  %9 = ashr exact i64 %8, 2, !dbg !416
  %10 = tail call noundef ptr @wmemchr(ptr noundef %3, i32 noundef signext %1, i64 noundef %9) #15, !dbg !425
  %11 = icmp eq ptr %10, null, !dbg !429
  %12 = select i1 %11, ptr %5, ptr %10
  %13 = ptrtoint ptr %12 to i64, !dbg !430
  %14 = sub i64 %13, %7, !dbg !430
  %15 = getelementptr inbounds i8, ptr %3, i64 %14, !dbg !436
  %16 = icmp eq ptr %12, %5, !dbg !441
  %17 = getelementptr inbounds i32, ptr %15, i64 1
  %18 = icmp eq ptr %17, %5
  %19 = select i1 %16, i1 true, i1 %18, !dbg !446
  br i1 %19, label %31, label %20, !dbg !446

20:                                               ; preds = %2, %27
  %21 = phi ptr [ %29, %27 ], [ %17, %2 ]
  %22 = phi ptr [ %28, %27 ], [ %15, %2 ]
  %23 = load i32, ptr %21, align 4, !dbg !447, !tbaa !56
  %24 = icmp eq i32 %23, %1, !dbg !448
  br i1 %24, label %27, label %25, !dbg !449

25:                                               ; preds = %20
  store i32 %23, ptr %22, align 4, !dbg !450, !tbaa !56
  %26 = getelementptr inbounds i32, ptr %22, i64 1, !dbg !451
  br label %27, !dbg !454

27:                                               ; preds = %25, %20
  %28 = phi ptr [ %22, %20 ], [ %26, %25 ], !dbg !455
  %29 = getelementptr inbounds i32, ptr %21, i64 1, !dbg !456
  %30 = icmp eq ptr %29, %5, !dbg !458
  br i1 %30, label %31, label %20, !dbg !461, !llvm.loop !462

31:                                               ; preds = %27, %2
  %32 = phi ptr [ %15, %2 ], [ %28, %27 ], !dbg !464
  %33 = load ptr, ptr %4, align 8, !dbg !465, !tbaa !189
  %34 = load ptr, ptr %0, align 8, !dbg !467, !tbaa !178
  %35 = ptrtoint ptr %32 to i64, !dbg !470
  %36 = ptrtoint ptr %34 to i64, !dbg !470
  %37 = sub i64 %35, %36, !dbg !470
  %38 = getelementptr inbounds i8, ptr %34, i64 %37, !dbg !473
  %39 = icmp eq ptr %32, %33, !dbg !474
  br i1 %39, label %55, label %40, !dbg !479

40:                                               ; preds = %31
  %41 = ptrtoint ptr %33 to i64, !dbg !480
  %42 = sub i64 %41, %35, !dbg !480
  %43 = getelementptr inbounds i8, ptr %38, i64 %42, !dbg !483
  %44 = ptrtoint ptr %43 to i64, !dbg !484
  %45 = sub i64 %41, %44, !dbg !484
  %46 = icmp eq ptr %33, %43, !dbg !497
  br i1 %46, label %50, label %47, !dbg !501

47:                                               ; preds = %40
  tail call void @llvm.memmove.p0.p0.i64(ptr align 4 %38, ptr align 4 %43, i64 %45, i1 false), !dbg !502
  %48 = load ptr, ptr %0, align 8, !dbg !503, !tbaa !178
  %49 = ptrtoint ptr %48 to i64, !dbg !505
  br label %50, !dbg !506

50:                                               ; preds = %47, %40
  %51 = phi i64 [ %49, %47 ], [ %36, %40 ], !dbg !505
  %52 = getelementptr inbounds i8, ptr %38, i64 %45, !dbg !507
  store ptr %52, ptr %4, align 8, !dbg !508, !tbaa !189
  %53 = ptrtoint ptr %52 to i64, !dbg !505
  %54 = sub i64 %53, %51, !dbg !505
  br label %55, !dbg !512

55:                                               ; preds = %31, %50
  %56 = phi i64 [ %37, %31 ], [ %54, %50 ], !dbg !505
  %57 = ashr exact i64 %56, 2, !dbg !505
  ret i64 %57, !dbg !513
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i64 @_Z16vector_erase_oddRNSt3__16vectorIiNS_9allocatorIiEEEE(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !514 {
  %2 = load ptr, ptr %0, align 8, !dbg !515, !tbaa !178
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !517
  %4 = load ptr, ptr %3, align 8, !dbg !517, !tbaa !189
  %5 = icmp eq ptr %2, %4, !dbg !519
  br i1 %5, label %14, label %6, !dbg !528

6:                                                ; preds = %1, %11
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = load i32, ptr %7, align 4, !dbg !529, !tbaa !56
  %9 = and i32 %8, 1, !dbg !530
  %10 = icmp eq i32 %9, 0, !dbg !533
  br i1 %10, label %11, label %14, !dbg !533

11:                                               ; preds = %6
  %12 = getelementptr inbounds i32, ptr %7, i64 1, !dbg !534
  %13 = icmp eq ptr %12, %4, !dbg !519
  br i1 %13, label %49, label %6, !dbg !528, !llvm.loop !536

14:                                               ; preds = %6, %1
  %15 = phi ptr [ %2, %1 ], [ %7, %6 ]
  %16 = icmp eq ptr %15, %4, !dbg !538
  %17 = getelementptr inbounds i32, ptr %15, i64 1
  %18 = icmp eq ptr %17, %4
  %19 = select i1 %16, i1 true, i1 %18, !dbg !541
  br i1 %19, label %32, label %20, !dbg !541

20:                                               ; preds = %14, %28
  %21 = phi ptr [ %30, %28 ], [ %17, %14 ]
  %22 = phi ptr [ %29, %28 ], [ %15, %14 ]
  %23 = load i32, ptr %21, align 4, !dbg !542, !tbaa !56
  %24 = and i32 %23, 1, !dbg !543
  %25 = icmp eq i32 %24, 0, !dbg !545
  br i1 %25, label %26, label %28, !dbg !546

26:                                               ; preds = %20
  store i32 %23, ptr %22, align 4, !dbg !547, !tbaa !56
  %27 = getelementptr inbounds i32, ptr %22, i64 1, !dbg !548
  br label %28, !dbg !550

28:                                               ; preds = %26, %20
  %29 = phi ptr [ %27, %26 ], [ %22, %20 ], !dbg !551
  %30 = getelementptr inbounds i32, ptr %21, i64 1, !dbg !552
  %31 = icmp eq ptr %30, %4, !dbg !554
  br i1 %31, label %32, label %20, !dbg !557, !llvm.loop !558

32:                                               ; preds = %28, %14
  %33 = phi ptr [ %15, %14 ], [ %29, %28 ], !dbg !560
  %34 = ptrtoint ptr %33 to i64, !dbg !561
  %35 = ptrtoint ptr %2 to i64, !dbg !561
  %36 = sub i64 %34, %35, !dbg !561
  %37 = getelementptr inbounds i8, ptr %2, i64 %36, !dbg !564
  %38 = icmp eq ptr %33, %4, !dbg !565
  br i1 %38, label %49, label %39, !dbg !568

39:                                               ; preds = %32
  %40 = ptrtoint ptr %4 to i64, !dbg !569
  %41 = sub i64 %40, %34, !dbg !569
  %42 = getelementptr inbounds i8, ptr %37, i64 %41, !dbg !571
  %43 = ptrtoint ptr %42 to i64, !dbg !572
  %44 = sub i64 %40, %43, !dbg !572
  %45 = icmp eq ptr %4, %42, !dbg !579
  br i1 %45, label %47, label %46, !dbg !581

46:                                               ; preds = %39
  tail call void @llvm.memmove.p0.p0.i64(ptr align 4 %37, ptr align 4 %42, i64 %44, i1 false), !dbg !582
  br label %47, !dbg !583

47:                                               ; preds = %46, %39
  %48 = getelementptr inbounds i8, ptr %37, i64 %44, !dbg !584
  store ptr %48, ptr %3, align 8, !dbg !585, !tbaa !189
  br label %49, !dbg !588

49:                                               ; preds = %11, %32, %47
  tail call void @_ZNSt3__16vectorIiNS_9allocatorIiEEE13shrink_to_fitEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #15, !dbg !589
  %50 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !590
  %51 = load ptr, ptr %50, align 8, !dbg !593, !tbaa !73
  %52 = load ptr, ptr %0, align 8, !dbg !594, !tbaa !178
  %53 = ptrtoint ptr %51 to i64, !dbg !595
  %54 = ptrtoint ptr %52 to i64, !dbg !595
  %55 = sub i64 %53, %54, !dbg !595
  %56 = ashr exact i64 %55, 2, !dbg !595
  ret i64 %56, !dbg !596
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__16vectorIiNS_9allocatorIiEEE13shrink_to_fitEv(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !597 {
  %2 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !598
  %3 = load ptr, ptr %2, align 8, !dbg !601, !tbaa !73
  %4 = load ptr, ptr %0, align 8, !dbg !602, !tbaa !73
  %5 = ptrtoint ptr %3 to i64, !dbg !603
  %6 = ptrtoint ptr %4 to i64, !dbg !603
  %7 = sub i64 %5, %6, !dbg !603
  %8 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !604
  %9 = load ptr, ptr %8, align 8, !dbg !604, !tbaa !73
  %10 = ptrtoint ptr %9 to i64, !dbg !606
  %11 = sub i64 %10, %6, !dbg !606
  %12 = icmp ugt i64 %7, %11, !dbg !607
  br i1 %12, label %13, label %72, !dbg !608

13:                                               ; preds = %1
  %14 = icmp eq ptr %9, %4, !dbg !609
  br i1 %14, label %54, label %15, !dbg !611

15:                                               ; preds = %13
  %16 = icmp slt i64 %11, 0, !dbg !612
  br i1 %16, label %17, label %19, !dbg !615

17:                                               ; preds = %15
  invoke void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #17
          to label %18 unwind label %68, !dbg !616

18:                                               ; preds = %17
  unreachable, !dbg !616

19:                                               ; preds = %15
  %20 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %11) #18
          to label %21 unwind label %68, !dbg !617

21:                                               ; preds = %19
  %22 = getelementptr inbounds i8, ptr %20, i64 %11, !dbg !620
  %23 = add i64 %10, -4, !dbg !621
  %24 = sub i64 %23, %6, !dbg !621
  %25 = lshr i64 %24, 2, !dbg !621
  %26 = add nuw nsw i64 %25, 1, !dbg !621
  %27 = icmp ult i64 %24, 28, !dbg !621
  %28 = ptrtoint ptr %20 to i64
  %29 = sub i64 %6, %28, !dbg !621
  %30 = icmp ult i64 %29, 128, !dbg !621
  %31 = or i1 %27, %30, !dbg !621
  br i1 %31, label %51, label %32, !dbg !621

32:                                               ; preds = %21
  %33 = and i64 %26, 9223372036854775800, !dbg !621
  %34 = mul i64 %33, -4, !dbg !621
  %35 = getelementptr i8, ptr %22, i64 %34, !dbg !621
  %36 = mul i64 %33, -4, !dbg !621
  %37 = getelementptr i8, ptr %9, i64 %36, !dbg !621
  %38 = getelementptr i32, ptr %9, i64 -8, !dbg !621
  %39 = getelementptr i32, ptr %22, i64 -8, !dbg !621
  br label %40, !dbg !621

40:                                               ; preds = %40, %32
  %41 = phi i64 [ 0, %32 ], [ %47, %40 ]
  %42 = mul i64 %41, -4, !dbg !621
  %43 = mul i64 %41, -4, !dbg !621
  %44 = getelementptr i8, ptr %38, i64 %43, !dbg !629
  %45 = load <8 x i32>, ptr %44, align 4, !dbg !629, !tbaa !56, !noalias !630
  %46 = getelementptr i8, ptr %39, i64 %42, !dbg !639
  store <8 x i32> %45, ptr %46, align 4, !dbg !639, !tbaa !56, !noalias !630
  %47 = add nuw i64 %41, 8
  %48 = icmp eq i64 %47, %33
  br i1 %48, label %49, label %40, !llvm.loop !640

49:                                               ; preds = %40
  %50 = icmp eq i64 %26, %33, !dbg !621
  br i1 %50, label %63, label %51, !dbg !621

51:                                               ; preds = %21, %49
  %52 = phi ptr [ %22, %21 ], [ %35, %49 ]
  %53 = phi ptr [ %9, %21 ], [ %37, %49 ]
  br label %56, !dbg !621

54:                                               ; preds = %13
  %55 = getelementptr inbounds i8, ptr null, i64 %11, !dbg !620
  br label %63, !dbg !642

56:                                               ; preds = %51, %56
  %57 = phi ptr [ %61, %56 ], [ %52, %51 ], !dbg !650
  %58 = phi ptr [ %59, %56 ], [ %53, %51 ]
  %59 = getelementptr inbounds i32, ptr %58, i64 -1, !dbg !650
  %60 = load i32, ptr %59, align 4, !dbg !629, !tbaa !56, !noalias !630
  %61 = getelementptr inbounds i32, ptr %57, i64 -1, !dbg !653
  store i32 %60, ptr %61, align 4, !dbg !639, !tbaa !56, !noalias !630
  %62 = icmp eq ptr %59, %4, !dbg !655
  br i1 %62, label %63, label %56, !dbg !621, !llvm.loop !657

63:                                               ; preds = %56, %49, %54
  %64 = phi ptr [ %55, %54 ], [ %22, %49 ], [ %22, %56 ]
  %65 = phi ptr [ %55, %54 ], [ %35, %49 ], [ %61, %56 ], !dbg !658
  store ptr %65, ptr %0, align 8, !dbg !658, !tbaa !73
  store ptr %64, ptr %8, align 8, !dbg !660, !tbaa !73
  store ptr %64, ptr %2, align 8, !dbg !662, !tbaa !73
  %66 = icmp eq ptr %4, null, !dbg !664
  br i1 %66, label %72, label %67, !dbg !664

67:                                               ; preds = %63
  tail call void @_ZdlPv(ptr noundef nonnull %4) #16, !dbg !665
  br label %72, !dbg !671

68:                                               ; preds = %19, %17
  %69 = landingpad { ptr, i32 }
          catch ptr null, !dbg !672
  %70 = extractvalue { ptr, i32 } %69, 0, !dbg !672
  %71 = tail call ptr @__cxa_begin_catch(ptr %70) #15, !dbg !673
  invoke void @__cxa_end_catch()
          to label %72 unwind label %73, !dbg !674

72:                                               ; preds = %67, %63, %68, %1
  ret void, !dbg !672

73:                                               ; preds = %68
  %74 = landingpad { ptr, i32 }
          catch ptr null, !dbg !674
  %75 = extractvalue { ptr, i32 } %74, 0, !dbg !674
  tail call void @__clang_call_terminate(ptr %75) #19, !dbg !674
  unreachable, !dbg !674
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z12vector_scaleRNSt3__16vectorIfNS_9allocatorIfEEEEf(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, float noundef %1) local_unnamed_addr #3 !dbg !675 {
  %3 = load ptr, ptr %0, align 8, !dbg !676, !tbaa !679
  %4 = getelementptr inbounds %"class.std::__1::vector.10", ptr %0, i64 0, i32 1, !dbg !683
  %5 = load ptr, ptr %4, align 8, !dbg !683, !tbaa !686
  %6 = icmp eq ptr %3, %5, !dbg !687
  br i1 %6, label %33, label %7, !dbg !692

7:                                                ; preds = %2
  %8 = ptrtoint ptr %5 to i64, !dbg !687
  %9 = ptrtoint ptr %3 to i64, !dbg !683
  %10 = add i64 %8, -4, !dbg !693
  %11 = sub i64 %10, %9, !dbg !693
  %12 = lshr i64 %11, 2, !dbg !693
  %13 = add nuw nsw i64 %12, 1, !dbg !693
  %14 = icmp ult i64 %11, 28, !dbg !693
  br i1 %14, label %31, label %15, !dbg !693

15:                                               ; preds = %7
  %16 = and i64 %13, 9223372036854775800, !dbg !693
  %17 = shl i64 %16, 2, !dbg !693
  %18 = getelementptr i8, ptr %3, i64 %17, !dbg !693
  %19 = insertelement <8 x float> poison, float %1, i64 0, !dbg !693
  %20 = shufflevector <8 x float> %19, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !693
  br label %21, !dbg !693

21:                                               ; preds = %21, %15
  %22 = phi i64 [ 0, %15 ], [ %27, %21 ]
  %23 = shl i64 %22, 2, !dbg !693
  %24 = getelementptr i8, ptr %3, i64 %23, !dbg !693
  %25 = load <8 x float>, ptr %24, align 4, !dbg !694, !tbaa !695
  %26 = fmul <8 x float> %25, %20, !dbg !694
  store <8 x float> %26, ptr %24, align 4, !dbg !694, !tbaa !695
  %27 = add nuw i64 %22, 8
  %28 = icmp eq i64 %27, %16
  br i1 %28, label %29, label %21, !llvm.loop !697

29:                                               ; preds = %21
  %30 = icmp eq i64 %13, %16, !dbg !692
  br i1 %30, label %33, label %31, !dbg !692

31:                                               ; preds = %7, %29
  %32 = phi ptr [ %3, %7 ], [ %18, %29 ]
  br label %34, !dbg !693

33:                                               ; preds = %34, %29, %2
  ret void, !dbg !699

34:                                               ; preds = %31, %34
  %35 = phi ptr [ %38, %34 ], [ %32, %31 ]
  %36 = load float, ptr %35, align 4, !dbg !694, !tbaa !695
  %37 = fmul float %36, %1, !dbg !694
  store float %37, ptr %35, align 4, !dbg !694, !tbaa !695
  %38 = getelementptr inbounds float, ptr %35, i64 1, !dbg !700
  %39 = icmp eq ptr %38, %5, !dbg !687
  br i1 %39, label %33, label %34, !dbg !692, !llvm.loop !703
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z19vector_insert_fronti(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !704 {
  %2 = alloca %"class.std::__1::vector", align 8
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #15, !dbg !705
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %2, i64 0, i32 1, !dbg !706
  %5 = tail call noalias noundef nonnull dereferenceable(12) ptr @_Znwm(i64 noundef 12) #18, !dbg !709
  %6 = getelementptr inbounds %"class.std::__1::vector", ptr %2, i64 0, i32 2, !dbg !716
  store ptr %5, ptr %2, align 8, !dbg !717, !tbaa !178
  %7 = getelementptr inbounds i32, ptr %5, i64 3, !dbg !718
  store ptr %7, ptr %6, align 8, !dbg !719, !tbaa !73
  store i32 1, ptr %5, align 4, !dbg !720
  %8 = getelementptr inbounds i8, ptr %5, i64 4, !dbg !720
  store i32 2, ptr %8, align 4, !dbg !720
  %9 = getelementptr inbounds i8, ptr %5, i64 8, !dbg !720
  store i32 3, ptr %9, align 4, !dbg !720
  store ptr %7, ptr %4, align 8, !dbg !742, !tbaa !189
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #15, !dbg !745
  store i32 0, ptr %3, align 4, !dbg !746, !tbaa !56
  %10 = icmp sgt i32 %0, 0, !dbg !747
  br i1 %10, label %21, label %14, !dbg !748

11:                                               ; preds = %24
  %12 = load ptr, ptr %2, align 8, !dbg !749, !tbaa !178
  %13 = load ptr, ptr %4, align 8, !dbg !752, !tbaa !189
  br label %14, !dbg !748

14:                                               ; preds = %11, %1
  %15 = phi ptr [ %13, %11 ], [ %7, %1 ], !dbg !752
  %16 = phi ptr [ %12, %11 ], [ %5, %1 ], !dbg !749
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #15, !dbg !748
  %17 = load i32, ptr %16, align 4, !dbg !755, !tbaa !56
  %18 = getelementptr inbounds i32, ptr %15, i64 -1, !dbg !756
  %19 = load i32, ptr %18, align 4, !dbg !757, !tbaa !56
  %20 = add nsw i32 %19, %17, !dbg !758
  store ptr %16, ptr %4, align 8, !dbg !759, !tbaa !189
  call void @_ZdlPv(ptr noundef nonnull %16) #16, !dbg !764
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #15, !dbg !770
  ret i32 %20, !dbg !770

21:                                               ; preds = %1, %24
  %22 = load ptr, ptr %2, align 8, !dbg !771, !tbaa !178
  %23 = invoke ptr @_ZNSt3__16vectorIiNS_9allocatorIiEEE6insertENS_11__wrap_iterIPKiEERS5_(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr %22, ptr noundef nonnull align 4 dereferenceable(4) %3)
          to label %24 unwind label %28, !dbg !773

24:                                               ; preds = %21
  %25 = load i32, ptr %3, align 4, !dbg !774, !tbaa !56
  %26 = add nsw i32 %25, 1, !dbg !774
  store i32 %26, ptr %3, align 4, !dbg !746, !tbaa !56
  %27 = icmp slt i32 %26, %0, !dbg !747
  br i1 %27, label %21, label %11, !dbg !748, !llvm.loop !775

28:                                               ; preds = %21
  %29 = landingpad { ptr, i32 }
          cleanup, !dbg !770
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #15, !dbg !748
  %30 = load ptr, ptr %2, align 8, !dbg !777, !tbaa !178
  %31 = icmp eq ptr %30, null, !dbg !780
  br i1 %31, label %33, label %32, !dbg !781

32:                                               ; preds = %28
  store ptr %30, ptr %4, align 8, !dbg !782, !tbaa !189
  call void @_ZdlPv(ptr noundef nonnull %30) #16, !dbg !785
  br label %33, !dbg !791

33:                                               ; preds = %28, %32
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #15, !dbg !770
  resume { ptr, i32 } %29, !dbg !792
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden ptr @_ZNSt3__16vectorIiNS_9allocatorIiEEE6insertENS_11__wrap_iterIPKiEERS5_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr %1, ptr noundef nonnull align 4 dereferenceable(4) %2) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !793 {
  %4 = load ptr, ptr %0, align 8, !dbg !794, !tbaa !73
  %5 = ptrtoint ptr %1 to i64, !dbg !795
  %6 = ptrtoint ptr %4 to i64, !dbg !795
  %7 = sub i64 %5, %6, !dbg !795
  %8 = getelementptr inbounds i8, ptr %4, i64 %7, !dbg !797
  %9 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !798
  %10 = load ptr, ptr %9, align 8, !dbg !798, !tbaa !189
  %11 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !799
  %12 = load ptr, ptr %11, align 8, !dbg !802, !tbaa !73
  %13 = icmp ult ptr %10, %12, !dbg !803
  br i1 %13, label %14, label %45, !dbg !804

14:                                               ; preds = %3
  %15 = icmp eq ptr %10, %1, !dbg !805
  br i1 %15, label %16, label %19, !dbg !806

16:                                               ; preds = %14
  %17 = load i32, ptr %2, align 4, !dbg !807, !tbaa !56
  store i32 %17, ptr %1, align 4, !dbg !811, !tbaa !56
  %18 = getelementptr inbounds i32, ptr %1, i64 1, !dbg !812
  store ptr %18, ptr %9, align 8, !dbg !813, !tbaa !189
  br label %162, !dbg !815

19:                                               ; preds = %14
  %20 = getelementptr inbounds i32, ptr %8, i64 1, !dbg !816
  %21 = ptrtoint ptr %10 to i64, !dbg !817
  %22 = ptrtoint ptr %20 to i64, !dbg !817
  %23 = sub i64 %21, %22, !dbg !817
  %24 = getelementptr inbounds i8, ptr %8, i64 %23, !dbg !820
  %25 = icmp ult ptr %24, %10, !dbg !821
  br i1 %25, label %26, label %29, !dbg !822

26:                                               ; preds = %19
  %27 = getelementptr inbounds i32, ptr %10, i64 1, !dbg !823
  %28 = load i32, ptr %24, align 4, !dbg !824, !tbaa !56
  store i32 %28, ptr %10, align 4, !dbg !829, !tbaa !56
  br label %29, !dbg !830

29:                                               ; preds = %26, %19
  %30 = phi ptr [ %10, %19 ], [ %27, %26 ], !dbg !832
  store ptr %30, ptr %9, align 8, !dbg !830, !tbaa !189
  %31 = icmp eq ptr %10, %20, !dbg !833
  br i1 %31, label %37, label %32, !dbg !848

32:                                               ; preds = %29
  %33 = ashr exact i64 %23, 2, !dbg !849
  %34 = sub nsw i64 0, %33, !dbg !850
  %35 = getelementptr inbounds i32, ptr %10, i64 %34, !dbg !850
  tail call void @llvm.memmove.p0.p0.i64(ptr align 4 %35, ptr align 4 %8, i64 %23, i1 false), !dbg !851
  %36 = load ptr, ptr %9, align 8
  br label %37, !dbg !852

37:                                               ; preds = %29, %32
  %38 = phi ptr [ %30, %29 ], [ %36, %32 ]
  %39 = icmp ule ptr %1, %2, !dbg !853
  %40 = icmp ugt ptr %38, %2
  %41 = select i1 %39, i1 %40, i1 false, !dbg !854
  %42 = zext i1 %41 to i64, !dbg !854
  %43 = getelementptr inbounds i32, ptr %2, i64 %42, !dbg !854
  %44 = load i32, ptr %43, align 4, !dbg !855, !tbaa !56
  store i32 %44, ptr %8, align 4, !dbg !856, !tbaa !56
  br label %162

45:                                               ; preds = %3
  %46 = ptrtoint ptr %10 to i64, !dbg !857
  %47 = sub i64 %46, %6, !dbg !857
  %48 = ashr exact i64 %47, 2, !dbg !857
  %49 = add nsw i64 %48, 1, !dbg !859
  %50 = icmp ugt i64 %49, 4611686018427387903, !dbg !860
  br i1 %50, label %51, label %52, !dbg !862

51:                                               ; preds = %45
  tail call void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #17, !dbg !863
  unreachable, !dbg !863

52:                                               ; preds = %45
  %53 = ptrtoint ptr %12 to i64, !dbg !864
  %54 = sub i64 %53, %6, !dbg !864
  %55 = icmp ult i64 %54, 9223372036854775804, !dbg !866
  %56 = ashr exact i64 %54, 1, !dbg !867
  %57 = tail call i64 @llvm.umax.i64(i64 %56, i64 %49), !dbg !867
  %58 = select i1 %55, i64 %57, i64 4611686018427387903, !dbg !867
  %59 = ashr exact i64 %7, 2, !dbg !868
  %60 = icmp eq i64 %58, 0, !dbg !869
  br i1 %60, label %67, label %61, !dbg !871

61:                                               ; preds = %52
  %62 = icmp ugt i64 %58, 4611686018427387903, !dbg !872
  br i1 %62, label %63, label %64, !dbg !875

63:                                               ; preds = %61
  tail call void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #17, !dbg !876
  unreachable, !dbg !876

64:                                               ; preds = %61
  %65 = shl nuw i64 %58, 2, !dbg !877
  %66 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %65) #18, !dbg !878
  br label %67

67:                                               ; preds = %52, %64
  %68 = phi ptr [ %66, %64 ], [ null, %52 ], !dbg !881
  %69 = getelementptr inbounds i32, ptr %68, i64 %59, !dbg !882
  %70 = getelementptr inbounds i32, ptr %68, i64 %58, !dbg !883
  %71 = icmp eq i64 %59, %58, !dbg !884
  br i1 %71, label %72, label %97, !dbg !887

72:                                               ; preds = %67
  %73 = icmp sgt i64 %7, 0, !dbg !888
  br i1 %73, label %74, label %80, !dbg !889

74:                                               ; preds = %72
  %75 = lshr exact i64 %7, 2, !dbg !890
  %76 = add nuw nsw i64 %75, 1, !dbg !891
  %77 = lshr i64 %76, 1, !dbg !892
  %78 = sub nsw i64 0, %77, !dbg !892
  %79 = getelementptr inbounds i32, ptr %69, i64 %78, !dbg !893
  br label %97, !dbg !894

80:                                               ; preds = %72
  %81 = ashr exact i64 %7, 1, !dbg !895
  %82 = icmp eq ptr %4, %1, !dbg !896
  %83 = select i1 %82, i64 1, i64 %81, !dbg !905
  %84 = icmp ugt i64 %83, 4611686018427387903, !dbg !906
  br i1 %84, label %85, label %87, !dbg !910

85:                                               ; preds = %80
  invoke void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #17
          to label %86 unwind label %157, !dbg !911

86:                                               ; preds = %85
  unreachable, !dbg !911

87:                                               ; preds = %80
  %88 = shl nuw nsw i64 %83, 2, !dbg !912
  %89 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %88) #18
          to label %90 unwind label %157, !dbg !913

90:                                               ; preds = %87
  %91 = lshr i64 %83, 2, !dbg !916
  %92 = getelementptr i32, ptr %89, i64 %91, !dbg !917
  %93 = getelementptr inbounds i32, ptr %89, i64 %83, !dbg !918
  %94 = icmp eq ptr %68, null, !dbg !919
  br i1 %94, label %97, label %95, !dbg !919

95:                                               ; preds = %90
  tail call void @_ZdlPv(ptr noundef nonnull %68) #16, !dbg !921
  %96 = load ptr, ptr %0, align 8, !dbg !927, !tbaa !73
  br label %97, !dbg !930

97:                                               ; preds = %95, %90, %74, %67
  %98 = phi ptr [ %4, %74 ], [ %4, %90 ], [ %96, %95 ], [ %4, %67 ], !dbg !927
  %99 = phi ptr [ %70, %74 ], [ %93, %90 ], [ %93, %95 ], [ %70, %67 ], !dbg !931
  %100 = phi ptr [ %79, %74 ], [ %92, %90 ], [ %92, %95 ], [ %69, %67 ], !dbg !931
  %101 = load i32, ptr %2, align 4, !dbg !932, !tbaa !56
  store i32 %101, ptr %100, align 4, !dbg !935, !tbaa !56
  %102 = getelementptr inbounds i32, ptr %100, i64 1, !dbg !936
  %103 = icmp eq ptr %98, %1, !dbg !937
  br i1 %103, label %144, label %104, !dbg !945

104:                                              ; preds = %97
  %105 = ptrtoint ptr %100 to i64, !dbg !932
  %106 = ptrtoint ptr %98 to i64, !dbg !932
  %107 = add i64 %5, -4, !dbg !945
  %108 = sub i64 %107, %106, !dbg !945
  %109 = lshr i64 %108, 2, !dbg !945
  %110 = add nuw nsw i64 %109, 1, !dbg !945
  %111 = icmp ult i64 %108, 28, !dbg !945
  %112 = sub i64 %5, %105, !dbg !945
  %113 = icmp ult i64 %112, 128, !dbg !945
  %114 = select i1 %111, i1 true, i1 %113, !dbg !945
  br i1 %114, label %134, label %115, !dbg !945

115:                                              ; preds = %104
  %116 = and i64 %110, 9223372036854775800, !dbg !945
  %117 = mul i64 %116, -4, !dbg !945
  %118 = getelementptr i8, ptr %100, i64 %117, !dbg !945
  %119 = mul i64 %116, -4, !dbg !945
  %120 = getelementptr i8, ptr %8, i64 %119, !dbg !945
  %121 = getelementptr i32, ptr %8, i64 -8, !dbg !945
  %122 = getelementptr i32, ptr %100, i64 -8, !dbg !945
  br label %123, !dbg !945

123:                                              ; preds = %123, %115
  %124 = phi i64 [ 0, %115 ], [ %130, %123 ]
  %125 = mul i64 %124, -4, !dbg !945
  %126 = mul i64 %124, -4, !dbg !945
  %127 = getelementptr i8, ptr %121, i64 %126, !dbg !946
  %128 = load <8 x i32>, ptr %127, align 4, !dbg !946, !tbaa !56, !noalias !947
  %129 = getelementptr i8, ptr %122, i64 %125, !dbg !956
  store <8 x i32> %128, ptr %129, align 4, !dbg !956, !tbaa !56, !noalias !947
  %130 = add nuw i64 %124, 8
  %131 = icmp eq i64 %130, %116
  br i1 %131, label %132, label %123, !llvm.loop !957

132:                                              ; preds = %123
  %133 = icmp eq i64 %110, %116, !dbg !945
  br i1 %133, label %144, label %134, !dbg !945

134:                                              ; preds = %104, %132
  %135 = phi ptr [ %100, %104 ], [ %118, %132 ]
  %136 = phi ptr [ %8, %104 ], [ %120, %132 ]
  br label %137, !dbg !945

137:                                              ; preds = %134, %137
  %138 = phi ptr [ %142, %137 ], [ %135, %134 ], !dbg !959
  %139 = phi ptr [ %140, %137 ], [ %136, %134 ]
  %140 = getelementptr inbounds i32, ptr %139, i64 -1, !dbg !959
  %141 = load i32, ptr %140, align 4, !dbg !946, !tbaa !56, !noalias !947
  %142 = getelementptr inbounds i32, ptr %138, i64 -1, !dbg !962
  store i32 %141, ptr %142, align 4, !dbg !956, !tbaa !56, !noalias !947
  %143 = icmp eq ptr %140, %98, !dbg !937
  br i1 %143, label %144, label %137, !dbg !945, !llvm.loop !964

144:                                              ; preds = %137, %132, %97
  %145 = phi ptr [ %100, %97 ], [ %118, %132 ], [ %142, %137 ], !dbg !965
  %146 = load ptr, ptr %9, align 8, !dbg !966, !tbaa !189
  %147 = ptrtoint ptr %146 to i64, !dbg !967
  %148 = sub i64 %147, %5, !dbg !967
  %149 = icmp eq ptr %146, %1, !dbg !976
  br i1 %149, label %152, label %150, !dbg !978

150:                                              ; preds = %144
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 4 %102, ptr align 4 %8, i64 %148, i1 false), !dbg !979
  %151 = load ptr, ptr %0, align 8, !dbg !980, !tbaa !73
  br label %152, !dbg !982

152:                                              ; preds = %150, %144
  %153 = phi ptr [ %151, %150 ], [ %98, %144 ], !dbg !980
  %154 = getelementptr inbounds i8, ptr %102, i64 %148, !dbg !983
  store ptr %145, ptr %0, align 8, !dbg !984, !tbaa !73
  store ptr %154, ptr %9, align 8, !dbg !985, !tbaa !73
  store ptr %99, ptr %11, align 8, !dbg !987, !tbaa !73
  %155 = icmp eq ptr %153, null, !dbg !989
  br i1 %155, label %162, label %156, !dbg !989

156:                                              ; preds = %152
  tail call void @_ZdlPv(ptr noundef nonnull %153) #16, !dbg !991
  br label %162, !dbg !997

157:                                              ; preds = %85, %87
  %158 = landingpad { ptr, i32 }
          cleanup, !dbg !998
  %159 = icmp eq ptr %68, null, !dbg !999
  br i1 %159, label %161, label %160, !dbg !999

160:                                              ; preds = %157
  tail call void @_ZdlPv(ptr noundef nonnull %68) #16, !dbg !1001
  br label %161, !dbg !1007

161:                                              ; preds = %157, %160
  resume { ptr, i32 } %158, !dbg !998

162:                                              ; preds = %156, %152, %16, %37
  %163 = phi ptr [ %8, %16 ], [ %8, %37 ], [ %100, %152 ], [ %100, %156 ], !dbg !931
  ret ptr %163, !dbg !998
}

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #4 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #15
  tail call void @_ZSt9terminatev() #19
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #6 comdat align 2 !dbg !1008 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str) #17, !dbg !1009
  unreachable, !dbg !1009
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #7 comdat personality ptr @__gxx_personality_v0 !dbg !1010 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #15, !dbg !1012
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !1013

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #17, !dbg !1012
  unreachable, !dbg !1012

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !1014
  tail call void @__cxa_free_exception(ptr %2) #15, !dbg !1012
  resume { ptr, i32 } %5, !dbg !1012
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !1015 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !1016
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !1017, !tbaa !1018
  ret void, !dbg !1020
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #8

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #9

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() local_unnamed_addr #7 comdat !dbg !1021 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #15, !dbg !1022
  tail call void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %1) #15, !dbg !1023
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt20bad_array_new_length, ptr nonnull @_ZNSt20bad_array_new_lengthD1Ev) #17, !dbg !1022
  unreachable, !dbg !1022
}

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorI5PointNS_9allocatorIS1_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #6 comdat align 2 !dbg !1024 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str) #17, !dbg !1025
  unreachable, !dbg !1025
}

; Function Attrs: nounwind
declare ptr @wmemchr(ptr noundef, i32 noundef signext, i64 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #12

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #14

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #13 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #14 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nounwind }
attributes #16 = { builtin nounwind }
attributes #17 = { noreturn }
attributes #18 = { builtin allocsize(0) }
attributes #19 = { noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s01_vector_ops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "vector_growth", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 3, scope: !8)
!12 = !DILocation(line: 727, column: 11, scope: !13, inlinedAt: !15)
!13 = distinct !DISubprogram(name: "vector", scope: !14, file: !14, line: 415, type: !9, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!15 = distinct !DILocation(line: 8, column: 20, scope: !8)
!16 = !DILocation(line: 916, column: 18, scope: !17, inlinedAt: !18)
!17 = distinct !DISubprogram(name: "__end_cap", scope: !14, file: !14, line: 915, type: !9, scopeLine: 915, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = distinct !DILocation(line: 598, column: 35, scope: !19, inlinedAt: !20)
!19 = distinct !DISubprogram(name: "capacity", scope: !14, file: !14, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!20 = distinct !DILocation(line: 9, column: 37, scope: !8)
!21 = !DILocation(line: 10, column: 21, scope: !8)
!22 = !DILocation(line: 10, column: 3, scope: !8)
!23 = !DILocation(line: 489, column: 27, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "operator()", scope: !14, file: !14, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = distinct !DILocation(line: 501, column: 67, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "~vector", scope: !14, file: !14, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = distinct !DILocation(line: 15, column: 1, scope: !8)
!28 = !DILocation(line: 489, column: 11, scope: !24, inlinedAt: !25)
!29 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !32)
!30 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !31, file: !31, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!32 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !31, file: !31, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !31, file: !31, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!36 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !39)
!37 = distinct !DISubprogram(name: "deallocate", scope: !38, file: !38, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!38 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!39 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !42)
!40 = distinct !DISubprogram(name: "deallocate", scope: !41, file: !41, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!42 = distinct !DILocation(line: 492, column: 9, scope: !24, inlinedAt: !25)
!43 = !DILocation(line: 493, column: 7, scope: !24, inlinedAt: !25)
!44 = !DILocation(line: 15, column: 1, scope: !8)
!45 = !DILocation(line: 1463, column: 13, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "push_back", scope: !14, file: !14, line: 1461, type: !9, scopeLine: 1461, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = distinct !DILocation(line: 11, column: 7, scope: !8)
!48 = !DILocation(line: 1463, column: 7, scope: !46, inlinedAt: !47)
!49 = !DILocation(line: 173, column: 5, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "construct<int, const int &>", scope: !38, file: !38, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 296, column: 9, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "construct<int, const int &, void>", scope: !41, file: !41, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 902, column: 5, scope: !54, inlinedAt: !55)
!54 = distinct !DISubprogram(name: "__construct_one_at_end<const int &>", scope: !14, file: !14, line: 900, type: !9, scopeLine: 900, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!55 = distinct !DILocation(line: 1464, column: 5, scope: !46, inlinedAt: !47)
!56 = !{!57, !57, i64 0}
!57 = !{!"int", !58, i64 0}
!58 = !{!"omnipotent char", !59, i64 0}
!59 = !{!"Simple C++ TBAA"}
!60 = !DILocation(line: 903, column: 5, scope: !54, inlinedAt: !55)
!61 = !DILocation(line: 1466, column: 3, scope: !46, inlinedAt: !47)
!62 = !DILocation(line: 595, column: 48, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "size", scope: !14, file: !14, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 1451, column: 63, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "__push_back_slow_path<const int &>", scope: !14, file: !14, line: 1449, type: !9, scopeLine: 1449, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = distinct !DILocation(line: 1467, column: 13, scope: !46, inlinedAt: !47)
!67 = !DILocation(line: 1451, column: 70, scope: !65, inlinedAt: !66)
!68 = !DILocation(line: 1039, column: 18, scope: !69, inlinedAt: !70)
!69 = distinct !DISubprogram(name: "__recommend", scope: !14, file: !14, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = distinct !DILocation(line: 1451, column: 51, scope: !65, inlinedAt: !66)
!71 = !DILocation(line: 1039, column: 7, scope: !69, inlinedAt: !70)
!72 = !DILocation(line: 0, scope: !46, inlinedAt: !47)
!73 = !{!74, !74, i64 0}
!74 = !{!"any pointer", !58, i64 0}
!75 = !DILocation(line: 0, scope: !8)
!76 = !DILocation(line: 1040, column: 11, scope: !69, inlinedAt: !70)
!77 = !DILocation(line: 598, column: 47, scope: !19, inlinedAt: !78)
!78 = distinct !DILocation(line: 1041, column: 27, scope: !69, inlinedAt: !70)
!79 = !DILocation(line: 1042, column: 13, scope: !69, inlinedAt: !70)
!80 = !DILocation(line: 1042, column: 7, scope: !69, inlinedAt: !70)
!81 = !DILocation(line: 340, column: 13, scope: !82, inlinedAt: !84)
!82 = distinct !DISubprogram(name: "__split_buffer", scope: !83, file: !83, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!84 = distinct !DILocation(line: 1451, column: 47, scope: !65, inlinedAt: !66)
!85 = !DILocation(line: 340, column: 7, scope: !82, inlinedAt: !84)
!86 = !DILocation(line: 120, column: 13, scope: !87, inlinedAt: !88)
!87 = distinct !DISubprogram(name: "allocate", scope: !38, file: !38, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = distinct !DILocation(line: 55, column: 19, scope: !89, inlinedAt: !91)
!89 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<int> >", scope: !90, file: !90, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!91 = distinct !DILocation(line: 343, column: 25, scope: !82, inlinedAt: !84)
!92 = !DILocation(line: 120, column: 9, scope: !87, inlinedAt: !88)
!93 = !DILocation(line: 121, column: 7, scope: !87, inlinedAt: !88)
!94 = !DILocation(line: 125, column: 59, scope: !87, inlinedAt: !88)
!95 = !DILocation(line: 271, column: 10, scope: !96, inlinedAt: !97)
!96 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !31, file: !31, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = distinct !DILocation(line: 295, column: 10, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !31, file: !31, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = distinct !DILocation(line: 125, column: 32, scope: !87, inlinedAt: !88)
!100 = !DILocation(line: 0, scope: !82, inlinedAt: !84)
!101 = !DILocation(line: 347, column: 32, scope: !82, inlinedAt: !84)
!102 = !DILocation(line: 348, column: 32, scope: !82, inlinedAt: !84)
!103 = !DILocation(line: 173, column: 5, scope: !50, inlinedAt: !104)
!104 = distinct !DILocation(line: 296, column: 9, scope: !52, inlinedAt: !105)
!105 = distinct !DILocation(line: 1453, column: 3, scope: !65, inlinedAt: !66)
!106 = !DILocation(line: 1454, column: 13, scope: !65, inlinedAt: !66)
!107 = !DILocation(line: 238, column: 21, scope: !108, inlinedAt: !110)
!108 = distinct !DISubprogram(name: "operator!=<int *, int *>", scope: !109, file: !109, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!109 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!110 = distinct !DILocation(line: 41, column: 20, scope: !111, inlinedAt: !113)
!111 = distinct !DISubprogram(name: "operator()<std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !112, file: !112, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move.h", directory: "")
!113 = distinct !DILocation(line: 109, column: 19, scope: !114, inlinedAt: !116)
!114 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, 0>", scope: !115, file: !115, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!115 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!116 = distinct !DILocation(line: 133, column: 10, scope: !117, inlinedAt: !118)
!117 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !115, file: !115, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!118 = distinct !DILocation(line: 112, column: 10, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !112, file: !112, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = distinct !DILocation(line: 122, column: 10, scope: !121, inlinedAt: !122)
!121 = distinct !DISubprogram(name: "move<std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !112, file: !112, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!122 = distinct !DILocation(line: 647, column: 12, scope: !123, inlinedAt: !125)
!123 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<int>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, int, void>", scope: !124, file: !124, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!124 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!125 = distinct !DILocation(line: 990, column: 20, scope: !126, inlinedAt: !127)
!126 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !14, file: !14, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = distinct !DILocation(line: 1455, column: 3, scope: !65, inlinedAt: !66)
!128 = !DILocation(line: 41, column: 5, scope: !111, inlinedAt: !113)
!129 = !DILocation(line: 42, column: 19, scope: !111, inlinedAt: !113)
!130 = !{!131, !133, !135, !137}
!131 = distinct !{!131, !132, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_: argument 0"}
!132 = distinct !{!132, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_"}
!133 = distinct !{!133, !134, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_: argument 0"}
!134 = distinct !{!134, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_"}
!135 = distinct !{!135, !136, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_: argument 0"}
!136 = distinct !{!136, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_"}
!137 = distinct !{!137, !138, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_: argument 0"}
!138 = distinct !{!138, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_"}
!139 = !DILocation(line: 42, column: 17, scope: !111, inlinedAt: !113)
!140 = distinct !{!140, !128, !141, !142, !143, !144}
!141 = !DILocation(line: 45, column: 5, scope: !111, inlinedAt: !113)
!142 = !{!"llvm.loop.mustprogress"}
!143 = !{!"llvm.loop.isvectorized", i32 1}
!144 = !{!"llvm.loop.unroll.runtime.disable"}
!145 = !DILocation(line: 132, column: 13, scope: !146, inlinedAt: !147)
!146 = distinct !DISubprogram(name: "operator*", scope: !109, file: !109, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = distinct !DILocation(line: 119, column: 22, scope: !148, inlinedAt: !150)
!148 = distinct !DISubprogram(name: "__iter_move<std::__1::reverse_iterator<int *> &, 0>", scope: !149, file: !149, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iterator_operations.h", directory: "")
!150 = distinct !DILocation(line: 42, column: 19, scope: !111, inlinedAt: !113)
!151 = !DILocation(line: 132, column: 13, scope: !146, inlinedAt: !152)
!152 = distinct !DILocation(line: 42, column: 7, scope: !111, inlinedAt: !113)
!153 = distinct !{!153, !128, !141, !142, !143}
!154 = !DILocation(line: 43, column: 7, scope: !155, inlinedAt: !157)
!155 = distinct !DISubprogram(name: "swap<int *>", scope: !156, file: !156, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!156 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!157 = distinct !DILocation(line: 993, column: 3, scope: !126, inlinedAt: !127)
!158 = !DILocation(line: 354, column: 7, scope: !159, inlinedAt: !160)
!159 = distinct !DISubprogram(name: "~__split_buffer", scope: !83, file: !83, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!160 = distinct !DILocation(line: 1457, column: 1, scope: !65, inlinedAt: !66)
!161 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !162)
!162 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !163)
!163 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !164)
!164 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !165)
!165 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !166)
!166 = distinct !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !160)
!167 = !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !160)
!168 = !DILocation(line: 598, column: 47, scope: !19, inlinedAt: !169)
!169 = distinct !DILocation(line: 12, column: 11, scope: !8)
!170 = !DILocation(line: 12, column: 22, scope: !8)
!171 = !DILocation(line: 12, column: 9, scope: !8)
!172 = !DILocation(line: 10, column: 26, scope: !8)
!173 = distinct !{!173, !22, !174, !142}
!174 = !DILocation(line: 13, column: 3, scope: !8)
!175 = !DILocation(line: 489, column: 18, scope: !24, inlinedAt: !176)
!176 = distinct !DILocation(line: 501, column: 67, scope: !26, inlinedAt: !177)
!177 = distinct !DILocation(line: 15, column: 1, scope: !8)
!178 = !{!179, !74, i64 0}
!179 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !74, i64 0, !74, i64 8, !180, i64 16}
!180 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !181, i64 0}
!181 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !74, i64 0}
!182 = !DILocation(line: 489, column: 27, scope: !24, inlinedAt: !176)
!183 = !DILocation(line: 489, column: 11, scope: !24, inlinedAt: !176)
!184 = !DILocation(line: 927, column: 18, scope: !185, inlinedAt: !186)
!185 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !14, file: !14, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!186 = distinct !DILocation(line: 920, column: 5, scope: !187, inlinedAt: !188)
!187 = distinct !DISubprogram(name: "__clear", scope: !14, file: !14, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!188 = distinct !DILocation(line: 490, column: 16, scope: !24, inlinedAt: !176)
!189 = !{!179, !74, i64 8}
!190 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !191)
!191 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !192)
!192 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !193)
!193 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !194)
!194 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !195)
!195 = distinct !DILocation(line: 492, column: 9, scope: !24, inlinedAt: !176)
!196 = !DILocation(line: 493, column: 7, scope: !24, inlinedAt: !176)
!197 = distinct !DISubprogram(name: "vector_emplace_sum", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!198 = !DILocation(line: 18, column: 3, scope: !197)
!199 = !DILocation(line: 727, column: 11, scope: !200, inlinedAt: !201)
!200 = distinct !DISubprogram(name: "vector", scope: !14, file: !14, line: 415, type: !9, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!201 = distinct !DILocation(line: 18, column: 22, scope: !197)
!202 = !DILocation(line: 19, column: 40, scope: !197)
!203 = !DILocation(line: 916, column: 18, scope: !204, inlinedAt: !205)
!204 = distinct !DISubprogram(name: "__end_cap", scope: !14, file: !14, line: 915, type: !9, scopeLine: 915, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!205 = distinct !DILocation(line: 598, column: 35, scope: !206, inlinedAt: !207)
!206 = distinct !DISubprogram(name: "capacity", scope: !14, file: !14, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!207 = distinct !DILocation(line: 1421, column: 13, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "reserve", scope: !14, file: !14, line: 1420, type: !9, scopeLine: 1420, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 19, column: 7, scope: !197)
!210 = !DILocation(line: 1421, column: 11, scope: !208, inlinedAt: !209)
!211 = !DILocation(line: 1421, column: 7, scope: !208, inlinedAt: !209)
!212 = !DILocation(line: 1422, column: 13, scope: !208, inlinedAt: !209)
!213 = !DILocation(line: 1422, column: 9, scope: !208, inlinedAt: !209)
!214 = !DILocation(line: 1423, column: 13, scope: !208, inlinedAt: !209)
!215 = !DILocation(line: 125, column: 59, scope: !216, inlinedAt: !217)
!216 = distinct !DISubprogram(name: "allocate", scope: !38, file: !38, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!217 = distinct !DILocation(line: 55, column: 19, scope: !218, inlinedAt: !219)
!218 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<Point> >", scope: !90, file: !90, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!219 = distinct !DILocation(line: 343, column: 25, scope: !220, inlinedAt: !221)
!220 = distinct !DISubprogram(name: "__split_buffer", scope: !83, file: !83, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!221 = distinct !DILocation(line: 1425, column: 49, scope: !208, inlinedAt: !209)
!222 = !DILocation(line: 271, column: 10, scope: !96, inlinedAt: !223)
!223 = distinct !DILocation(line: 295, column: 10, scope: !98, inlinedAt: !224)
!224 = distinct !DILocation(line: 125, column: 32, scope: !216, inlinedAt: !217)
!225 = !DILocation(line: 595, column: 41, scope: !226, inlinedAt: !227)
!226 = distinct !DISubprogram(name: "size", scope: !14, file: !14, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!227 = distinct !DILocation(line: 1425, column: 58, scope: !208, inlinedAt: !209)
!228 = !DILocation(line: 348, column: 32, scope: !220, inlinedAt: !221)
!229 = !DILocation(line: 43, column: 7, scope: !230, inlinedAt: !231)
!230 = distinct !DISubprogram(name: "swap<Point *>", scope: !156, file: !156, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!231 = distinct !DILocation(line: 993, column: 3, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !14, file: !14, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!233 = distinct !DILocation(line: 1426, column: 5, scope: !208, inlinedAt: !209)
!234 = !DILocation(line: 43, column: 7, scope: !230, inlinedAt: !235)
!235 = distinct !DILocation(line: 994, column: 3, scope: !232, inlinedAt: !233)
!236 = !DILocation(line: 43, column: 7, scope: !230, inlinedAt: !237)
!237 = distinct !DILocation(line: 995, column: 3, scope: !232, inlinedAt: !233)
!238 = !DILocation(line: 20, column: 3, scope: !197)
!239 = !DILocation(line: 109, column: 21, scope: !240, inlinedAt: !242)
!240 = distinct !DISubprogram(name: "operator==<Point *>", scope: !241, file: !241, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!241 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!242 = distinct !DILocation(line: 133, column: 16, scope: !243, inlinedAt: !244)
!243 = distinct !DISubprogram(name: "operator!=<Point *>", scope: !241, file: !241, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!244 = distinct !DILocation(line: 22, column: 23, scope: !197)
!245 = !DILocation(line: 22, column: 23, scope: !197)
!246 = !DILocation(line: 22, column: 3, scope: !197)
!247 = !DILocation(line: 22, column: 37, scope: !197)
!248 = !DILocation(line: 22, column: 39, scope: !197)
!249 = !DILocation(line: 22, column: 35, scope: !197)
!250 = !DILocation(line: 22, column: 32, scope: !197)
!251 = distinct !{!251, !246, !252, !143, !144}
!252 = !DILocation(line: 22, column: 43, scope: !197)
!253 = !DILocation(line: 24, column: 1, scope: !197)
!254 = !DILocation(line: 20, column: 53, scope: !197)
!255 = !DILocation(line: 1507, column: 13, scope: !256, inlinedAt: !257)
!256 = distinct !DISubprogram(name: "emplace_back<int &, int>", scope: !14, file: !14, line: 1505, type: !9, scopeLine: 1505, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!257 = distinct !DILocation(line: 20, column: 35, scope: !197)
!258 = !DILocation(line: 1507, column: 7, scope: !256, inlinedAt: !257)
!259 = !DILocation(line: 5, column: 48, scope: !260, inlinedAt: !261)
!260 = distinct !DISubprogram(name: "Point", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!261 = distinct !DILocation(line: 173, column: 24, scope: !262, inlinedAt: !263)
!262 = distinct !DISubprogram(name: "construct<Point, int &, int>", scope: !38, file: !38, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!263 = distinct !DILocation(line: 296, column: 9, scope: !264, inlinedAt: !265)
!264 = distinct !DISubprogram(name: "construct<Point, int &, int, void>", scope: !41, file: !41, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!265 = distinct !DILocation(line: 902, column: 5, scope: !266, inlinedAt: !267)
!266 = distinct !DISubprogram(name: "__construct_one_at_end<int &, int>", scope: !14, file: !14, line: 900, type: !9, scopeLine: 900, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!267 = distinct !DILocation(line: 1508, column: 5, scope: !256, inlinedAt: !257)
!268 = !{!269, !57, i64 0}
!269 = !{!"_ZTS5Point", !57, i64 0, !57, i64 4}
!270 = !DILocation(line: 5, column: 54, scope: !260, inlinedAt: !261)
!271 = !{!269, !57, i64 4}
!272 = !DILocation(line: 903, column: 5, scope: !266, inlinedAt: !267)
!273 = !DILocation(line: 1510, column: 3, scope: !256, inlinedAt: !257)
!274 = !DILocation(line: 595, column: 48, scope: !226, inlinedAt: !275)
!275 = distinct !DILocation(line: 1489, column: 63, scope: !276, inlinedAt: !277)
!276 = distinct !DISubprogram(name: "__emplace_back_slow_path<int &, int>", scope: !14, file: !14, line: 1487, type: !9, scopeLine: 1487, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!277 = distinct !DILocation(line: 1511, column: 13, scope: !256, inlinedAt: !257)
!278 = !DILocation(line: 1489, column: 70, scope: !276, inlinedAt: !277)
!279 = !DILocation(line: 1039, column: 18, scope: !280, inlinedAt: !281)
!280 = distinct !DISubprogram(name: "__recommend", scope: !14, file: !14, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!281 = distinct !DILocation(line: 1489, column: 51, scope: !276, inlinedAt: !277)
!282 = !DILocation(line: 1039, column: 7, scope: !280, inlinedAt: !281)
!283 = !DILocation(line: 1040, column: 11, scope: !280, inlinedAt: !281)
!284 = !DILocation(line: 598, column: 47, scope: !206, inlinedAt: !285)
!285 = distinct !DILocation(line: 1041, column: 27, scope: !280, inlinedAt: !281)
!286 = !DILocation(line: 1042, column: 13, scope: !280, inlinedAt: !281)
!287 = !DILocation(line: 1042, column: 7, scope: !280, inlinedAt: !281)
!288 = !DILocation(line: 340, column: 13, scope: !220, inlinedAt: !289)
!289 = distinct !DILocation(line: 1489, column: 47, scope: !276, inlinedAt: !277)
!290 = !DILocation(line: 340, column: 7, scope: !220, inlinedAt: !289)
!291 = !DILocation(line: 120, column: 13, scope: !216, inlinedAt: !292)
!292 = distinct !DILocation(line: 55, column: 19, scope: !218, inlinedAt: !293)
!293 = distinct !DILocation(line: 343, column: 25, scope: !220, inlinedAt: !289)
!294 = !DILocation(line: 120, column: 9, scope: !216, inlinedAt: !292)
!295 = !DILocation(line: 121, column: 7, scope: !216, inlinedAt: !292)
!296 = !DILocation(line: 125, column: 59, scope: !216, inlinedAt: !292)
!297 = !DILocation(line: 271, column: 10, scope: !96, inlinedAt: !298)
!298 = distinct !DILocation(line: 295, column: 10, scope: !98, inlinedAt: !299)
!299 = distinct !DILocation(line: 125, column: 32, scope: !216, inlinedAt: !292)
!300 = !DILocation(line: 347, column: 32, scope: !220, inlinedAt: !289)
!301 = !DILocation(line: 348, column: 32, scope: !220, inlinedAt: !289)
!302 = !DILocation(line: 5, column: 48, scope: !260, inlinedAt: !303)
!303 = distinct !DILocation(line: 173, column: 24, scope: !262, inlinedAt: !304)
!304 = distinct !DILocation(line: 296, column: 9, scope: !264, inlinedAt: !305)
!305 = distinct !DILocation(line: 1491, column: 3, scope: !276, inlinedAt: !277)
!306 = !DILocation(line: 5, column: 54, scope: !260, inlinedAt: !303)
!307 = !DILocation(line: 1492, column: 13, scope: !276, inlinedAt: !277)
!308 = !DILocation(line: 238, column: 21, scope: !309, inlinedAt: !310)
!309 = distinct !DISubprogram(name: "operator!=<Point *, Point *>", scope: !109, file: !109, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!310 = distinct !DILocation(line: 41, column: 20, scope: !311, inlinedAt: !312)
!311 = distinct !DISubprogram(name: "operator()<std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *> >", scope: !112, file: !112, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!312 = distinct !DILocation(line: 109, column: 19, scope: !313, inlinedAt: !314)
!313 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *>, 0>", scope: !115, file: !115, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!314 = distinct !DILocation(line: 133, column: 10, scope: !315, inlinedAt: !316)
!315 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *> >", scope: !115, file: !115, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!316 = distinct !DILocation(line: 112, column: 10, scope: !317, inlinedAt: !318)
!317 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *> >", scope: !112, file: !112, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!318 = distinct !DILocation(line: 122, column: 10, scope: !319, inlinedAt: !320)
!319 = distinct !DISubprogram(name: "move<std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *> >", scope: !112, file: !112, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!320 = distinct !DILocation(line: 647, column: 12, scope: !321, inlinedAt: !322)
!321 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<Point>, std::__1::reverse_iterator<Point *>, std::__1::reverse_iterator<Point *>, Point, void>", scope: !124, file: !124, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!322 = distinct !DILocation(line: 990, column: 20, scope: !232, inlinedAt: !323)
!323 = distinct !DILocation(line: 1493, column: 3, scope: !276, inlinedAt: !277)
!324 = !DILocation(line: 41, column: 5, scope: !311, inlinedAt: !312)
!325 = !DILocation(line: 42, column: 17, scope: !311, inlinedAt: !312)
!326 = !{!327, !329, !331, !333}
!327 = distinct !{!327, !328, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIP5PointEES7_S7_EENS_4pairIT_T1_EES9_T0_SA_: argument 0"}
!328 = distinct !{!328, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIP5PointEES7_S7_EENS_4pairIT_T1_EES9_T0_SA_"}
!329 = distinct !{!329, !330, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIP5PointEESA_SA_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISC_SE_EESC_SD_SE_: argument 0"}
!330 = distinct !{!330, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIP5PointEESA_SA_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISC_SE_EESC_SD_SE_"}
!331 = distinct !{!331, !332, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIP5PointEES8_S8_EENS_4pairIT2_T4_EESA_T3_SB_: argument 0"}
!332 = distinct !{!332, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIP5PointEES8_S8_EENS_4pairIT2_T4_EESA_T3_SB_"}
!333 = distinct !{!333, !334, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIP5PointEES5_S5_EENS_4pairIT0_T2_EES7_T1_S8_: argument 0"}
!334 = distinct !{!334, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIP5PointEES5_S5_EENS_4pairIT0_T2_EES7_T1_S8_"}
!335 = distinct !{!335, !324, !336, !142, !143, !144}
!336 = !DILocation(line: 45, column: 5, scope: !311, inlinedAt: !312)
!337 = !DILocation(line: 132, column: 13, scope: !338, inlinedAt: !339)
!338 = distinct !DISubprogram(name: "operator*", scope: !109, file: !109, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!339 = distinct !DILocation(line: 119, column: 22, scope: !340, inlinedAt: !341)
!340 = distinct !DISubprogram(name: "__iter_move<std::__1::reverse_iterator<Point *> &, 0>", scope: !149, file: !149, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!341 = distinct !DILocation(line: 42, column: 19, scope: !311, inlinedAt: !312)
!342 = !DILocation(line: 132, column: 13, scope: !338, inlinedAt: !343)
!343 = distinct !DILocation(line: 42, column: 7, scope: !311, inlinedAt: !312)
!344 = distinct !{!344, !324, !336, !142, !143}
!345 = !DILocation(line: 0, scope: !311, inlinedAt: !312)
!346 = !DILocation(line: 43, column: 7, scope: !230, inlinedAt: !347)
!347 = distinct !DILocation(line: 993, column: 3, scope: !232, inlinedAt: !323)
!348 = !DILocation(line: 43, column: 7, scope: !230, inlinedAt: !349)
!349 = distinct !DILocation(line: 995, column: 3, scope: !232, inlinedAt: !323)
!350 = !DILocation(line: 354, column: 7, scope: !351, inlinedAt: !352)
!351 = distinct !DISubprogram(name: "~__split_buffer", scope: !83, file: !83, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!352 = distinct !DILocation(line: 1495, column: 1, scope: !276, inlinedAt: !277)
!353 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !354)
!354 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !355)
!355 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !356)
!356 = distinct !DILocation(line: 139, column: 7, scope: !357, inlinedAt: !358)
!357 = distinct !DISubprogram(name: "deallocate", scope: !38, file: !38, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!358 = distinct !DILocation(line: 289, column: 9, scope: !359, inlinedAt: !360)
!359 = distinct !DISubprogram(name: "deallocate", scope: !41, file: !41, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!360 = distinct !DILocation(line: 355, column: 5, scope: !351, inlinedAt: !352)
!361 = !DILocation(line: 355, column: 5, scope: !351, inlinedAt: !352)
!362 = !DILocation(line: 0, scope: !256, inlinedAt: !257)
!363 = !DILocation(line: 1513, column: 16, scope: !256, inlinedAt: !257)
!364 = !{!365, !74, i64 8}
!365 = !{!"_ZTSNSt3__16vectorI5PointNS_9allocatorIS1_EEEE", !74, i64 0, !74, i64 8, !366, i64 16}
!366 = !{!"_ZTSNSt3__117__compressed_pairIP5PointNS_9allocatorIS1_EEEE", !367, i64 0}
!367 = !{!"_ZTSNSt3__122__compressed_pair_elemIP5PointLi0ELb0EEE", !74, i64 0}
!368 = !DILocation(line: 20, column: 26, scope: !197)
!369 = !DILocation(line: 20, column: 21, scope: !197)
!370 = distinct !{!370, !238, !371, !142}
!371 = !DILocation(line: 20, column: 56, scope: !197)
!372 = !DILocation(line: 0, scope: !197)
!373 = !DILocation(line: 489, column: 27, scope: !374, inlinedAt: !375)
!374 = distinct !DISubprogram(name: "operator()", scope: !14, file: !14, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!375 = distinct !DILocation(line: 501, column: 67, scope: !376, inlinedAt: !377)
!376 = distinct !DISubprogram(name: "~vector", scope: !14, file: !14, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!377 = distinct !DILocation(line: 24, column: 1, scope: !197)
!378 = !DILocation(line: 489, column: 11, scope: !374, inlinedAt: !375)
!379 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !380)
!380 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !381)
!381 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !382)
!382 = distinct !DILocation(line: 139, column: 7, scope: !357, inlinedAt: !383)
!383 = distinct !DILocation(line: 289, column: 9, scope: !359, inlinedAt: !384)
!384 = distinct !DILocation(line: 492, column: 9, scope: !374, inlinedAt: !375)
!385 = !DILocation(line: 493, column: 7, scope: !374, inlinedAt: !375)
!386 = !DILocation(line: 53, column: 5, scope: !387, inlinedAt: !388)
!387 = distinct !DISubprogram(name: "operator++", scope: !241, file: !241, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!388 = distinct !DILocation(line: 22, column: 23, scope: !197)
!389 = distinct !{!389, !246, !252, !144, !143}
!390 = !DILocation(line: 489, column: 18, scope: !374, inlinedAt: !391)
!391 = distinct !DILocation(line: 501, column: 67, scope: !376, inlinedAt: !392)
!392 = distinct !DILocation(line: 24, column: 1, scope: !197)
!393 = !{!365, !74, i64 0}
!394 = !DILocation(line: 489, column: 27, scope: !374, inlinedAt: !391)
!395 = !DILocation(line: 489, column: 11, scope: !374, inlinedAt: !391)
!396 = !DILocation(line: 924, column: 38, scope: !397, inlinedAt: !398)
!397 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !14, file: !14, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!398 = distinct !DILocation(line: 920, column: 5, scope: !399, inlinedAt: !400)
!399 = distinct !DISubprogram(name: "__clear", scope: !14, file: !14, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!400 = distinct !DILocation(line: 490, column: 16, scope: !374, inlinedAt: !391)
!401 = !DILocation(line: 927, column: 18, scope: !397, inlinedAt: !398)
!402 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !403)
!403 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !404)
!404 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !405)
!405 = distinct !DILocation(line: 139, column: 7, scope: !357, inlinedAt: !406)
!406 = distinct !DILocation(line: 289, column: 9, scope: !359, inlinedAt: !407)
!407 = distinct !DILocation(line: 492, column: 9, scope: !374, inlinedAt: !391)
!408 = !DILocation(line: 493, column: 7, scope: !374, inlinedAt: !391)
!409 = distinct !DISubprogram(name: "vector_erase_remove", scope: !1, file: !1, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!410 = !DILocation(line: 1369, column: 28, scope: !411, inlinedAt: !412)
!411 = distinct !DISubprogram(name: "begin", scope: !14, file: !14, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!412 = distinct !DILocation(line: 27, column: 25, scope: !409)
!413 = !DILocation(line: 1381, column: 28, scope: !414, inlinedAt: !415)
!414 = distinct !DISubprogram(name: "end", scope: !14, file: !14, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!415 = distinct !DILocation(line: 27, column: 36, scope: !409)
!416 = !DILocation(line: 76, column: 70, scope: !417, inlinedAt: !419)
!417 = distinct !DISubprogram(name: "__find_impl<int, int, std::__1::__identity, 0>", scope: !418, file: !418, line: 75, type: !9, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!418 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/find.h", directory: "")
!419 = distinct !DILocation(line: 176, column: 16, scope: !420, inlinedAt: !421)
!420 = distinct !DISubprogram(name: "find<std::__1::__wrap_iter<int *>, int>", scope: !418, file: !418, line: 173, type: !9, scopeLine: 173, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!421 = distinct !DILocation(line: 29, column: 13, scope: !422, inlinedAt: !424)
!422 = distinct !DISubprogram(name: "remove<std::__1::__wrap_iter<int *>, int>", scope: !423, file: !423, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!423 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/remove.h", directory: "")
!424 = distinct !DILocation(line: 27, column: 11, scope: !409)
!425 = !DILocation(line: 240, column: 9, scope: !426, inlinedAt: !428)
!426 = distinct !DISubprogram(name: "__constexpr_wmemchr<int, int>", scope: !427, file: !427, line: 230, type: !9, scopeLine: 230, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!427 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/cwchar", directory: "")
!428 = distinct !DILocation(line: 76, column: 20, scope: !417, inlinedAt: !419)
!429 = !DILocation(line: 76, column: 12, scope: !417, inlinedAt: !419)
!430 = !DILocation(line: 52, column: 44, scope: !431, inlinedAt: !433)
!431 = distinct !DISubprogram(name: "__rewrap", scope: !432, file: !432, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!432 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/unwrap_iter.h", directory: "")
!433 = distinct !DILocation(line: 78, column: 10, scope: !434, inlinedAt: !435)
!434 = distinct !DISubprogram(name: "__rewrap_iter<std::__1::__wrap_iter<int *>, int *, std::__1::__unwrap_iter_impl<std::__1::__wrap_iter<int *>, true> >", scope: !432, file: !432, line: 77, type: !9, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!435 = distinct !DILocation(line: 175, column: 10, scope: !420, inlinedAt: !421)
!436 = !DILocation(line: 77, column: 10, scope: !437, inlinedAt: !438)
!437 = distinct !DISubprogram(name: "operator+=", scope: !241, file: !241, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!438 = distinct !DILocation(line: 73, column: 9, scope: !439, inlinedAt: !440)
!439 = distinct !DISubprogram(name: "operator+", scope: !241, file: !241, line: 71, type: !9, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!440 = distinct !DILocation(line: 52, column: 24, scope: !431, inlinedAt: !433)
!441 = !DILocation(line: 109, column: 21, scope: !442, inlinedAt: !443)
!442 = distinct !DISubprogram(name: "operator==<int *>", scope: !241, file: !241, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!443 = distinct !DILocation(line: 133, column: 16, scope: !444, inlinedAt: !445)
!444 = distinct !DISubprogram(name: "operator!=<int *>", scope: !241, file: !241, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!445 = distinct !DILocation(line: 30, column: 15, scope: !422, inlinedAt: !424)
!446 = !DILocation(line: 30, column: 7, scope: !422, inlinedAt: !424)
!447 = !DILocation(line: 33, column: 13, scope: !422, inlinedAt: !424)
!448 = !DILocation(line: 33, column: 18, scope: !422, inlinedAt: !424)
!449 = !DILocation(line: 33, column: 11, scope: !422, inlinedAt: !424)
!450 = !DILocation(line: 34, column: 18, scope: !422, inlinedAt: !424)
!451 = !DILocation(line: 53, column: 5, scope: !452, inlinedAt: !453)
!452 = distinct !DISubprogram(name: "operator++", scope: !241, file: !241, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!453 = distinct !DILocation(line: 35, column: 9, scope: !422, inlinedAt: !424)
!454 = !DILocation(line: 36, column: 7, scope: !422, inlinedAt: !424)
!455 = !DILocation(line: 0, scope: !422, inlinedAt: !424)
!456 = !DILocation(line: 53, column: 5, scope: !452, inlinedAt: !457)
!457 = distinct !DILocation(line: 32, column: 12, scope: !422, inlinedAt: !424)
!458 = !DILocation(line: 109, column: 21, scope: !442, inlinedAt: !459)
!459 = distinct !DILocation(line: 133, column: 16, scope: !444, inlinedAt: !460)
!460 = distinct !DILocation(line: 32, column: 18, scope: !422, inlinedAt: !424)
!461 = !DILocation(line: 32, column: 5, scope: !422, inlinedAt: !424)
!462 = distinct !{!462, !461, !463, !142}
!463 = !DILocation(line: 37, column: 5, scope: !422, inlinedAt: !424)
!464 = !DILocation(line: 29, column: 11, scope: !422, inlinedAt: !424)
!465 = !DILocation(line: 1381, column: 28, scope: !414, inlinedAt: !466)
!466 = distinct !DILocation(line: 27, column: 53, scope: !409)
!467 = !DILocation(line: 1540, column: 23, scope: !468, inlinedAt: !469)
!468 = distinct !DISubprogram(name: "erase", scope: !14, file: !14, line: 1538, type: !9, scopeLine: 1538, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!469 = distinct !DILocation(line: 27, column: 5, scope: !409)
!470 = !DILocation(line: 189, column: 21, scope: !471, inlinedAt: !472)
!471 = distinct !DISubprogram(name: "operator-<const int *, int *>", scope: !241, file: !241, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!472 = distinct !DILocation(line: 1540, column: 43, scope: !468, inlinedAt: !469)
!473 = !DILocation(line: 1540, column: 32, scope: !468, inlinedAt: !469)
!474 = !DILocation(line: 109, column: 21, scope: !475, inlinedAt: !476)
!475 = distinct !DISubprogram(name: "operator==<const int *>", scope: !241, file: !241, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!476 = distinct !DILocation(line: 133, column: 16, scope: !477, inlinedAt: !478)
!477 = distinct !DISubprogram(name: "operator!=<const int *>", scope: !241, file: !241, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!478 = distinct !DILocation(line: 1541, column: 15, scope: !468, inlinedAt: !469)
!479 = !DILocation(line: 1541, column: 7, scope: !468, inlinedAt: !469)
!480 = !DILocation(line: 189, column: 21, scope: !481, inlinedAt: !482)
!481 = distinct !DISubprogram(name: "operator-<const int *, const int *>", scope: !241, file: !241, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!482 = distinct !DILocation(line: 1542, column: 53, scope: !468, inlinedAt: !469)
!483 = !DILocation(line: 1542, column: 43, scope: !468, inlinedAt: !469)
!484 = !DILocation(line: 64, column: 49, scope: !485, inlinedAt: !486)
!485 = distinct !DISubprogram(name: "__copy_trivial_impl<int, int>", scope: !115, file: !115, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!486 = distinct !DILocation(line: 105, column: 12, scope: !487, inlinedAt: !488)
!487 = distinct !DISubprogram(name: "operator()<int, int, 0>", scope: !112, file: !112, line: 104, type: !9, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!488 = distinct !DILocation(line: 109, column: 19, scope: !489, inlinedAt: !490)
!489 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, int *, int *, int *, 0>", scope: !115, file: !115, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!490 = distinct !DILocation(line: 133, column: 10, scope: !491, inlinedAt: !492)
!491 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, int *, int *, int *>", scope: !115, file: !115, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!492 = distinct !DILocation(line: 112, column: 10, scope: !493, inlinedAt: !494)
!493 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, int *, int *, int *>", scope: !112, file: !112, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!494 = distinct !DILocation(line: 122, column: 10, scope: !495, inlinedAt: !496)
!495 = distinct !DISubprogram(name: "move<int *, int *>", scope: !112, file: !112, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!496 = distinct !DILocation(line: 1542, column: 29, scope: !468, inlinedAt: !469)
!497 = !DILocation(line: 211, column: 22, scope: !498, inlinedAt: !500)
!498 = distinct !DISubprogram(name: "__constexpr_memmove<int, int, 0>", scope: !499, file: !499, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!499 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!500 = distinct !DILocation(line: 66, column: 3, scope: !485, inlinedAt: !486)
!501 = !DILocation(line: 211, column: 14, scope: !498, inlinedAt: !500)
!502 = !DILocation(line: 212, column: 5, scope: !498, inlinedAt: !500)
!503 = !DILocation(line: 595, column: 56, scope: !63, inlinedAt: !504)
!504 = distinct !DILocation(line: 28, column: 12, scope: !409)
!505 = !DILocation(line: 595, column: 48, scope: !63, inlinedAt: !504)
!506 = !DILocation(line: 213, column: 3, scope: !498, inlinedAt: !500)
!507 = !DILocation(line: 68, column: 42, scope: !485, inlinedAt: !486)
!508 = !DILocation(line: 927, column: 18, scope: !185, inlinedAt: !509)
!509 = distinct !DILocation(line: 816, column: 5, scope: !510, inlinedAt: !511)
!510 = distinct !DISubprogram(name: "__destruct_at_end", scope: !14, file: !14, line: 814, type: !9, scopeLine: 814, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!511 = distinct !DILocation(line: 1542, column: 11, scope: !468, inlinedAt: !469)
!512 = !DILocation(line: 1543, column: 3, scope: !468, inlinedAt: !469)
!513 = !DILocation(line: 28, column: 3, scope: !409)
!514 = distinct !DISubprogram(name: "vector_erase_odd", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!515 = !DILocation(line: 1369, column: 28, scope: !411, inlinedAt: !516)
!516 = distinct !DILocation(line: 32, column: 28, scope: !514)
!517 = !DILocation(line: 1381, column: 28, scope: !414, inlinedAt: !518)
!518 = distinct !DILocation(line: 32, column: 39, scope: !514)
!519 = !DILocation(line: 109, column: 21, scope: !442, inlinedAt: !520)
!520 = distinct !DILocation(line: 133, column: 16, scope: !444, inlinedAt: !521)
!521 = distinct !DILocation(line: 24, column: 18, scope: !522, inlinedAt: !524)
!522 = distinct !DISubprogram(name: "find_if<std::__1::__wrap_iter<int *>, (lambda at s01_vector_ops.cpp:32:46) &>", scope: !523, file: !523, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!523 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/find_if.h", directory: "")
!524 = distinct !DILocation(line: 28, column: 13, scope: !525, inlinedAt: !527)
!525 = distinct !DISubprogram(name: "remove_if<std::__1::__wrap_iter<int *>, (lambda at s01_vector_ops.cpp:32:46)>", scope: !526, file: !526, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!526 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/remove_if.h", directory: "")
!527 = distinct !DILocation(line: 32, column: 11, scope: !514)
!528 = !DILocation(line: 24, column: 3, scope: !522, inlinedAt: !524)
!529 = !DILocation(line: 25, column: 16, scope: !522, inlinedAt: !524)
!530 = !DILocation(line: 32, column: 67, scope: !531, inlinedAt: !532)
!531 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!532 = distinct !DILocation(line: 25, column: 9, scope: !522, inlinedAt: !524)
!533 = !DILocation(line: 25, column: 9, scope: !522, inlinedAt: !524)
!534 = !DILocation(line: 53, column: 5, scope: !452, inlinedAt: !535)
!535 = distinct !DILocation(line: 24, column: 29, scope: !522, inlinedAt: !524)
!536 = distinct !{!536, !528, !537, !142}
!537 = !DILocation(line: 26, column: 7, scope: !522, inlinedAt: !524)
!538 = !DILocation(line: 109, column: 21, scope: !442, inlinedAt: !539)
!539 = distinct !DILocation(line: 133, column: 16, scope: !444, inlinedAt: !540)
!540 = distinct !DILocation(line: 29, column: 15, scope: !525, inlinedAt: !527)
!541 = !DILocation(line: 29, column: 7, scope: !525, inlinedAt: !527)
!542 = !DILocation(line: 32, column: 19, scope: !525, inlinedAt: !527)
!543 = !DILocation(line: 32, column: 67, scope: !531, inlinedAt: !544)
!544 = distinct !DILocation(line: 32, column: 12, scope: !525, inlinedAt: !527)
!545 = !DILocation(line: 32, column: 12, scope: !525, inlinedAt: !527)
!546 = !DILocation(line: 32, column: 11, scope: !525, inlinedAt: !527)
!547 = !DILocation(line: 33, column: 18, scope: !525, inlinedAt: !527)
!548 = !DILocation(line: 53, column: 5, scope: !452, inlinedAt: !549)
!549 = distinct !DILocation(line: 34, column: 9, scope: !525, inlinedAt: !527)
!550 = !DILocation(line: 35, column: 7, scope: !525, inlinedAt: !527)
!551 = !DILocation(line: 0, scope: !525, inlinedAt: !527)
!552 = !DILocation(line: 53, column: 5, scope: !452, inlinedAt: !553)
!553 = distinct !DILocation(line: 31, column: 12, scope: !525, inlinedAt: !527)
!554 = !DILocation(line: 109, column: 21, scope: !442, inlinedAt: !555)
!555 = distinct !DILocation(line: 133, column: 16, scope: !444, inlinedAt: !556)
!556 = distinct !DILocation(line: 31, column: 18, scope: !525, inlinedAt: !527)
!557 = !DILocation(line: 31, column: 5, scope: !525, inlinedAt: !527)
!558 = distinct !{!558, !557, !559, !142}
!559 = !DILocation(line: 36, column: 5, scope: !525, inlinedAt: !527)
!560 = !DILocation(line: 28, column: 11, scope: !525, inlinedAt: !527)
!561 = !DILocation(line: 189, column: 21, scope: !471, inlinedAt: !562)
!562 = distinct !DILocation(line: 1540, column: 43, scope: !468, inlinedAt: !563)
!563 = distinct !DILocation(line: 32, column: 5, scope: !514)
!564 = !DILocation(line: 1540, column: 32, scope: !468, inlinedAt: !563)
!565 = !DILocation(line: 109, column: 21, scope: !475, inlinedAt: !566)
!566 = distinct !DILocation(line: 133, column: 16, scope: !477, inlinedAt: !567)
!567 = distinct !DILocation(line: 1541, column: 15, scope: !468, inlinedAt: !563)
!568 = !DILocation(line: 1541, column: 7, scope: !468, inlinedAt: !563)
!569 = !DILocation(line: 189, column: 21, scope: !481, inlinedAt: !570)
!570 = distinct !DILocation(line: 1542, column: 53, scope: !468, inlinedAt: !563)
!571 = !DILocation(line: 1542, column: 43, scope: !468, inlinedAt: !563)
!572 = !DILocation(line: 64, column: 49, scope: !485, inlinedAt: !573)
!573 = distinct !DILocation(line: 105, column: 12, scope: !487, inlinedAt: !574)
!574 = distinct !DILocation(line: 109, column: 19, scope: !489, inlinedAt: !575)
!575 = distinct !DILocation(line: 133, column: 10, scope: !491, inlinedAt: !576)
!576 = distinct !DILocation(line: 112, column: 10, scope: !493, inlinedAt: !577)
!577 = distinct !DILocation(line: 122, column: 10, scope: !495, inlinedAt: !578)
!578 = distinct !DILocation(line: 1542, column: 29, scope: !468, inlinedAt: !563)
!579 = !DILocation(line: 211, column: 22, scope: !498, inlinedAt: !580)
!580 = distinct !DILocation(line: 66, column: 3, scope: !485, inlinedAt: !573)
!581 = !DILocation(line: 211, column: 14, scope: !498, inlinedAt: !580)
!582 = !DILocation(line: 212, column: 5, scope: !498, inlinedAt: !580)
!583 = !DILocation(line: 213, column: 3, scope: !498, inlinedAt: !580)
!584 = !DILocation(line: 68, column: 42, scope: !485, inlinedAt: !573)
!585 = !DILocation(line: 927, column: 18, scope: !185, inlinedAt: !586)
!586 = distinct !DILocation(line: 816, column: 5, scope: !510, inlinedAt: !587)
!587 = distinct !DILocation(line: 1542, column: 11, scope: !468, inlinedAt: !563)
!588 = !DILocation(line: 1543, column: 3, scope: !468, inlinedAt: !563)
!589 = !DILocation(line: 33, column: 5, scope: !514)
!590 = !DILocation(line: 916, column: 18, scope: !17, inlinedAt: !591)
!591 = distinct !DILocation(line: 598, column: 35, scope: !19, inlinedAt: !592)
!592 = distinct !DILocation(line: 34, column: 12, scope: !514)
!593 = !DILocation(line: 598, column: 35, scope: !19, inlinedAt: !592)
!594 = !DILocation(line: 598, column: 55, scope: !19, inlinedAt: !592)
!595 = !DILocation(line: 598, column: 47, scope: !19, inlinedAt: !592)
!596 = !DILocation(line: 34, column: 3, scope: !514)
!597 = distinct !DISubprogram(name: "shrink_to_fit", scope: !14, file: !14, line: 1431, type: !9, scopeLine: 1431, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!598 = !DILocation(line: 916, column: 18, scope: !17, inlinedAt: !599)
!599 = distinct !DILocation(line: 598, column: 35, scope: !19, inlinedAt: !600)
!600 = distinct !DILocation(line: 1432, column: 7, scope: !597)
!601 = !DILocation(line: 598, column: 35, scope: !19, inlinedAt: !600)
!602 = !DILocation(line: 598, column: 55, scope: !19, inlinedAt: !600)
!603 = !DILocation(line: 598, column: 47, scope: !19, inlinedAt: !600)
!604 = !DILocation(line: 595, column: 41, scope: !63, inlinedAt: !605)
!605 = distinct !DILocation(line: 1432, column: 20, scope: !597)
!606 = !DILocation(line: 595, column: 48, scope: !63, inlinedAt: !605)
!607 = !DILocation(line: 1432, column: 18, scope: !597)
!608 = !DILocation(line: 1432, column: 7, scope: !597)
!609 = !DILocation(line: 340, column: 13, scope: !82, inlinedAt: !610)
!610 = distinct !DILocation(line: 1437, column: 51, scope: !597)
!611 = !DILocation(line: 340, column: 7, scope: !82, inlinedAt: !610)
!612 = !DILocation(line: 120, column: 13, scope: !87, inlinedAt: !613)
!613 = distinct !DILocation(line: 55, column: 19, scope: !89, inlinedAt: !614)
!614 = distinct !DILocation(line: 343, column: 25, scope: !82, inlinedAt: !610)
!615 = !DILocation(line: 120, column: 9, scope: !87, inlinedAt: !613)
!616 = !DILocation(line: 121, column: 7, scope: !87, inlinedAt: !613)
!617 = !DILocation(line: 271, column: 10, scope: !96, inlinedAt: !618)
!618 = distinct !DILocation(line: 295, column: 10, scope: !98, inlinedAt: !619)
!619 = distinct !DILocation(line: 125, column: 32, scope: !87, inlinedAt: !613)
!620 = !DILocation(line: 347, column: 32, scope: !82, inlinedAt: !610)
!621 = !DILocation(line: 41, column: 5, scope: !111, inlinedAt: !622)
!622 = distinct !DILocation(line: 109, column: 19, scope: !114, inlinedAt: !623)
!623 = distinct !DILocation(line: 133, column: 10, scope: !117, inlinedAt: !624)
!624 = distinct !DILocation(line: 112, column: 10, scope: !119, inlinedAt: !625)
!625 = distinct !DILocation(line: 122, column: 10, scope: !121, inlinedAt: !626)
!626 = distinct !DILocation(line: 647, column: 12, scope: !123, inlinedAt: !627)
!627 = distinct !DILocation(line: 990, column: 20, scope: !126, inlinedAt: !628)
!628 = distinct !DILocation(line: 1438, column: 7, scope: !597)
!629 = !DILocation(line: 42, column: 19, scope: !111, inlinedAt: !622)
!630 = !{!631, !633, !635, !637}
!631 = distinct !{!631, !632, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_: argument 0"}
!632 = distinct !{!632, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_"}
!633 = distinct !{!633, !634, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_: argument 0"}
!634 = distinct !{!634, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_"}
!635 = distinct !{!635, !636, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_: argument 0"}
!636 = distinct !{!636, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_"}
!637 = distinct !{!637, !638, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_: argument 0"}
!638 = distinct !{!638, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_"}
!639 = !DILocation(line: 42, column: 17, scope: !111, inlinedAt: !622)
!640 = distinct !{!640, !621, !641, !142, !143, !144}
!641 = !DILocation(line: 45, column: 5, scope: !111, inlinedAt: !622)
!642 = !DILocation(line: 326, column: 3, scope: !643, inlinedAt: !644)
!643 = distinct !DISubprogram(name: "__destruct_at_end", scope: !83, file: !83, line: 325, type: !9, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!644 = distinct !DILocation(line: 184, column: 5, scope: !645, inlinedAt: !646)
!645 = distinct !DISubprogram(name: "__destruct_at_end", scope: !83, file: !83, line: 183, type: !9, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!646 = distinct !DILocation(line: 120, column: 80, scope: !647, inlinedAt: !648)
!647 = distinct !DISubprogram(name: "clear", scope: !83, file: !83, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!648 = distinct !DILocation(line: 353, column: 3, scope: !159, inlinedAt: !649)
!649 = distinct !DILocation(line: 1440, column: 5, scope: !597)
!650 = !DILocation(line: 132, column: 13, scope: !146, inlinedAt: !651)
!651 = distinct !DILocation(line: 119, column: 22, scope: !148, inlinedAt: !652)
!652 = distinct !DILocation(line: 42, column: 19, scope: !111, inlinedAt: !622)
!653 = !DILocation(line: 132, column: 13, scope: !146, inlinedAt: !654)
!654 = distinct !DILocation(line: 42, column: 7, scope: !111, inlinedAt: !622)
!655 = !DILocation(line: 238, column: 21, scope: !108, inlinedAt: !656)
!656 = distinct !DILocation(line: 41, column: 20, scope: !111, inlinedAt: !622)
!657 = distinct !{!657, !621, !641, !142, !143}
!658 = !DILocation(line: 43, column: 7, scope: !155, inlinedAt: !659)
!659 = distinct !DILocation(line: 993, column: 3, scope: !126, inlinedAt: !628)
!660 = !DILocation(line: 43, column: 7, scope: !155, inlinedAt: !661)
!661 = distinct !DILocation(line: 994, column: 3, scope: !126, inlinedAt: !628)
!662 = !DILocation(line: 43, column: 7, scope: !155, inlinedAt: !663)
!663 = distinct !DILocation(line: 995, column: 3, scope: !126, inlinedAt: !628)
!664 = !DILocation(line: 354, column: 7, scope: !159, inlinedAt: !649)
!665 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !666)
!666 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !667)
!667 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !668)
!668 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !669)
!669 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !670)
!670 = distinct !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !649)
!671 = !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !649)
!672 = !DILocation(line: 1444, column: 1, scope: !597)
!673 = !DILocation(line: 1440, column: 5, scope: !597)
!674 = !DILocation(line: 1441, column: 5, scope: !597)
!675 = distinct !DISubprogram(name: "vector_scale", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!676 = !DILocation(line: 1369, column: 28, scope: !677, inlinedAt: !678)
!677 = distinct !DISubprogram(name: "begin", scope: !14, file: !14, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!678 = distinct !DILocation(line: 38, column: 17, scope: !675)
!679 = !{!680, !74, i64 0}
!680 = !{!"_ZTSNSt3__16vectorIfNS_9allocatorIfEEEE", !74, i64 0, !74, i64 8, !681, i64 16}
!681 = !{!"_ZTSNSt3__117__compressed_pairIPfNS_9allocatorIfEEEE", !682, i64 0}
!682 = !{!"_ZTSNSt3__122__compressed_pair_elemIPfLi0ELb0EEE", !74, i64 0}
!683 = !DILocation(line: 1381, column: 28, scope: !684, inlinedAt: !685)
!684 = distinct !DISubprogram(name: "end", scope: !14, file: !14, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!685 = distinct !DILocation(line: 38, column: 17, scope: !675)
!686 = !{!680, !74, i64 8}
!687 = !DILocation(line: 109, column: 21, scope: !688, inlinedAt: !689)
!688 = distinct !DISubprogram(name: "operator==<float *>", scope: !241, file: !241, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!689 = distinct !DILocation(line: 133, column: 16, scope: !690, inlinedAt: !691)
!690 = distinct !DISubprogram(name: "operator!=<float *>", scope: !241, file: !241, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!691 = distinct !DILocation(line: 38, column: 17, scope: !675)
!692 = !DILocation(line: 38, column: 17, scope: !675)
!693 = !DILocation(line: 38, column: 3, scope: !675)
!694 = !DILocation(line: 38, column: 24, scope: !675)
!695 = !{!696, !696, i64 0}
!696 = !{!"float", !58, i64 0}
!697 = distinct !{!697, !693, !698, !143, !144}
!698 = !DILocation(line: 38, column: 27, scope: !675)
!699 = !DILocation(line: 39, column: 1, scope: !675)
!700 = !DILocation(line: 53, column: 5, scope: !701, inlinedAt: !702)
!701 = distinct !DISubprogram(name: "operator++", scope: !241, file: !241, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!702 = distinct !DILocation(line: 38, column: 17, scope: !675)
!703 = distinct !{!703, !693, !698, !144, !143}
!704 = distinct !DISubprogram(name: "vector_insert_front", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!705 = !DILocation(line: 42, column: 3, scope: !704)
!706 = !DILocation(line: 727, column: 11, scope: !707, inlinedAt: !708)
!707 = distinct !DISubprogram(name: "vector", scope: !14, file: !14, line: 1240, type: !9, scopeLine: 1240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!708 = distinct !DILocation(line: 42, column: 20, scope: !704)
!709 = !DILocation(line: 271, column: 10, scope: !96, inlinedAt: !710)
!710 = distinct !DILocation(line: 295, column: 10, scope: !98, inlinedAt: !711)
!711 = distinct !DILocation(line: 125, column: 32, scope: !87, inlinedAt: !712)
!712 = distinct !DILocation(line: 55, column: 19, scope: !89, inlinedAt: !713)
!713 = distinct !DILocation(line: 741, column: 25, scope: !714, inlinedAt: !715)
!714 = distinct !DISubprogram(name: "__vallocate", scope: !14, file: !14, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!715 = distinct !DILocation(line: 1243, column: 5, scope: !707, inlinedAt: !708)
!716 = !DILocation(line: 728, column: 46, scope: !707, inlinedAt: !708)
!717 = !DILocation(line: 742, column: 23, scope: !714, inlinedAt: !715)
!718 = !DILocation(line: 744, column: 34, scope: !714, inlinedAt: !715)
!719 = !DILocation(line: 744, column: 23, scope: !714, inlinedAt: !715)
!720 = !DILocation(line: 212, column: 5, scope: !721, inlinedAt: !722)
!721 = distinct !DISubprogram(name: "__constexpr_memmove<int, const int, 0>", scope: !499, file: !499, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!722 = distinct !DILocation(line: 66, column: 3, scope: !723, inlinedAt: !724)
!723 = distinct !DISubprogram(name: "__copy_trivial_impl<const int, int>", scope: !115, file: !115, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!724 = distinct !DILocation(line: 104, column: 12, scope: !725, inlinedAt: !727)
!725 = distinct !DISubprogram(name: "operator()<const int, int, 0>", scope: !726, file: !726, line: 103, type: !9, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!726 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy.h", directory: "")
!727 = distinct !DILocation(line: 109, column: 19, scope: !728, inlinedAt: !729)
!728 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial>, const int *, const int *, int *, 0>", scope: !115, file: !115, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!729 = distinct !DILocation(line: 133, column: 10, scope: !730, inlinedAt: !731)
!730 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial, const int *, const int *, int *>", scope: !115, file: !115, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!731 = distinct !DILocation(line: 111, column: 10, scope: !732, inlinedAt: !733)
!732 = distinct !DISubprogram(name: "__copy<std::__1::_ClassicAlgPolicy, const int *, const int *, int *>", scope: !726, file: !726, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!733 = distinct !DILocation(line: 118, column: 10, scope: !734, inlinedAt: !735)
!734 = distinct !DISubprogram(name: "copy<const int *, int *>", scope: !726, file: !726, line: 117, type: !9, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!735 = distinct !DILocation(line: 584, column: 12, scope: !736, inlinedAt: !737)
!736 = distinct !DISubprogram(name: "__uninitialized_allocator_copy_impl<std::__1::allocator<int>, const int, int, int, nullptr>", scope: !124, file: !124, line: 574, type: !9, scopeLine: 574, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!737 = distinct !DILocation(line: 592, column: 28, scope: !738, inlinedAt: !739)
!738 = distinct !DISubprogram(name: "__uninitialized_allocator_copy<std::__1::allocator<int>, const int *, const int *, int *>", scope: !124, file: !124, line: 590, type: !9, scopeLine: 590, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!739 = distinct !DILocation(line: 1082, column: 17, scope: !740, inlinedAt: !741)
!740 = distinct !DISubprogram(name: "__construct_at_end<const int *, const int *>", scope: !14, file: !14, line: 1080, type: !9, scopeLine: 1080, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!741 = distinct !DILocation(line: 1244, column: 5, scope: !707, inlinedAt: !708)
!742 = !DILocation(line: 882, column: 19, scope: !743, inlinedAt: !744)
!743 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !14, file: !14, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!744 = distinct !DILocation(line: 1083, column: 1, scope: !740, inlinedAt: !741)
!745 = !DILocation(line: 43, column: 8, scope: !704)
!746 = !DILocation(line: 43, scope: !704)
!747 = !DILocation(line: 43, column: 21, scope: !704)
!748 = !DILocation(line: 43, column: 3, scope: !704)
!749 = !DILocation(line: 614, column: 19, scope: !750, inlinedAt: !751)
!750 = distinct !DISubprogram(name: "front", scope: !14, file: !14, line: 612, type: !9, scopeLine: 612, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!751 = distinct !DILocation(line: 44, column: 12, scope: !704)
!752 = !DILocation(line: 622, column: 20, scope: !753, inlinedAt: !754)
!753 = distinct !DISubprogram(name: "back", scope: !14, file: !14, line: 620, type: !9, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!754 = distinct !DILocation(line: 44, column: 24, scope: !704)
!755 = !DILocation(line: 44, column: 12, scope: !704)
!756 = !DILocation(line: 622, column: 27, scope: !753, inlinedAt: !754)
!757 = !DILocation(line: 44, column: 24, scope: !704)
!758 = !DILocation(line: 44, column: 20, scope: !704)
!759 = !DILocation(line: 927, column: 18, scope: !185, inlinedAt: !760)
!760 = distinct !DILocation(line: 920, column: 5, scope: !187, inlinedAt: !761)
!761 = distinct !DILocation(line: 490, column: 16, scope: !24, inlinedAt: !762)
!762 = distinct !DILocation(line: 501, column: 67, scope: !26, inlinedAt: !763)
!763 = distinct !DILocation(line: 45, column: 1, scope: !704)
!764 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !765)
!765 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !766)
!766 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !767)
!767 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !768)
!768 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !769)
!769 = distinct !DILocation(line: 492, column: 9, scope: !24, inlinedAt: !762)
!770 = !DILocation(line: 45, column: 1, scope: !704)
!771 = !DILocation(line: 1369, column: 28, scope: !411, inlinedAt: !772)
!772 = distinct !DILocation(line: 43, column: 42, scope: !704)
!773 = !DILocation(line: 43, column: 33, scope: !704)
!774 = !DILocation(line: 43, column: 26, scope: !704)
!775 = distinct !{!775, !748, !776, !142}
!776 = !DILocation(line: 43, column: 52, scope: !704)
!777 = !DILocation(line: 489, column: 18, scope: !24, inlinedAt: !778)
!778 = distinct !DILocation(line: 501, column: 67, scope: !26, inlinedAt: !779)
!779 = distinct !DILocation(line: 45, column: 1, scope: !704)
!780 = !DILocation(line: 489, column: 27, scope: !24, inlinedAt: !778)
!781 = !DILocation(line: 489, column: 11, scope: !24, inlinedAt: !778)
!782 = !DILocation(line: 927, column: 18, scope: !185, inlinedAt: !783)
!783 = distinct !DILocation(line: 920, column: 5, scope: !187, inlinedAt: !784)
!784 = distinct !DILocation(line: 490, column: 16, scope: !24, inlinedAt: !778)
!785 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !786)
!786 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !787)
!787 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !788)
!788 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !789)
!789 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !790)
!790 = distinct !DILocation(line: 492, column: 9, scope: !24, inlinedAt: !778)
!791 = !DILocation(line: 493, column: 7, scope: !24, inlinedAt: !778)
!792 = !DILocation(line: 0, scope: !704)
!793 = distinct !DISubprogram(name: "insert", scope: !14, file: !14, line: 1564, type: !9, scopeLine: 1564, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!794 = !DILocation(line: 1565, column: 23, scope: !793)
!795 = !DILocation(line: 189, column: 21, scope: !471, inlinedAt: !796)
!796 = distinct !DILocation(line: 1565, column: 46, scope: !793)
!797 = !DILocation(line: 1565, column: 32, scope: !793)
!798 = !DILocation(line: 1567, column: 50, scope: !793)
!799 = !DILocation(line: 913, column: 18, scope: !800, inlinedAt: !801)
!800 = distinct !DISubprogram(name: "__end_cap", scope: !14, file: !14, line: 912, type: !9, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!801 = distinct !DILocation(line: 1567, column: 65, scope: !793)
!802 = !DILocation(line: 1567, column: 65, scope: !793)
!803 = !DILocation(line: 1567, column: 57, scope: !793)
!804 = !DILocation(line: 1567, column: 7, scope: !793)
!805 = !DILocation(line: 1568, column: 13, scope: !793)
!806 = !DILocation(line: 1568, column: 9, scope: !793)
!807 = !DILocation(line: 173, column: 28, scope: !50, inlinedAt: !808)
!808 = distinct !DILocation(line: 296, column: 9, scope: !52, inlinedAt: !809)
!809 = distinct !DILocation(line: 902, column: 5, scope: !54, inlinedAt: !810)
!810 = distinct !DILocation(line: 1569, column: 7, scope: !793)
!811 = !DILocation(line: 173, column: 5, scope: !50, inlinedAt: !808)
!812 = !DILocation(line: 903, column: 5, scope: !54, inlinedAt: !810)
!813 = !DILocation(line: 882, column: 19, scope: !743, inlinedAt: !814)
!814 = distinct !DILocation(line: 904, column: 3, scope: !54, inlinedAt: !810)
!815 = !DILocation(line: 1570, column: 5, scope: !793)
!816 = !DILocation(line: 1571, column: 43, scope: !793)
!817 = !DILocation(line: 1551, column: 36, scope: !818, inlinedAt: !819)
!818 = distinct !DISubprogram(name: "__move_range", scope: !14, file: !14, line: 1549, type: !9, scopeLine: 1549, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!819 = distinct !DILocation(line: 1571, column: 7, scope: !793)
!820 = !DILocation(line: 1553, column: 28, scope: !818, inlinedAt: !819)
!821 = !DILocation(line: 1555, column: 43, scope: !818, inlinedAt: !819)
!822 = !DILocation(line: 1555, column: 5, scope: !818, inlinedAt: !819)
!823 = !DILocation(line: 1555, column: 68, scope: !818, inlinedAt: !819)
!824 = !DILocation(line: 173, column: 28, scope: !825, inlinedAt: !826)
!825 = distinct !DISubprogram(name: "construct<int, int>", scope: !38, file: !38, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!826 = distinct !DILocation(line: 296, column: 9, scope: !827, inlinedAt: !828)
!827 = distinct !DISubprogram(name: "construct<int, int, void>", scope: !41, file: !41, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!828 = distinct !DILocation(line: 1556, column: 7, scope: !818, inlinedAt: !819)
!829 = !DILocation(line: 173, column: 5, scope: !825, inlinedAt: !826)
!830 = !DILocation(line: 882, column: 19, scope: !743, inlinedAt: !831)
!831 = distinct !DILocation(line: 1558, column: 3, scope: !818, inlinedAt: !819)
!832 = !DILocation(line: 0, scope: !818, inlinedAt: !819)
!833 = !DILocation(line: 211, column: 22, scope: !498, inlinedAt: !834)
!834 = distinct !DILocation(line: 77, column: 3, scope: !835, inlinedAt: !836)
!835 = distinct !DISubprogram(name: "__copy_backward_trivial_impl<int, int>", scope: !115, file: !115, line: 73, type: !9, scopeLine: 73, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!836 = distinct !DILocation(line: 114, column: 12, scope: !837, inlinedAt: !839)
!837 = distinct !DISubprogram(name: "operator()<int, int, 0>", scope: !838, file: !838, line: 113, type: !9, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!838 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move_backward.h", directory: "")
!839 = distinct !DILocation(line: 109, column: 19, scope: !840, inlinedAt: !841)
!840 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_backward_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_backward_trivial>, int *, int *, int *, 0>", scope: !115, file: !115, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!841 = distinct !DILocation(line: 133, column: 10, scope: !842, inlinedAt: !843)
!842 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_backward_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_backward_trivial, int *, int *, int *>", scope: !115, file: !115, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!843 = distinct !DILocation(line: 125, column: 10, scope: !844, inlinedAt: !845)
!844 = distinct !DISubprogram(name: "__move_backward<std::__1::_ClassicAlgPolicy, int *, int *, int *>", scope: !838, file: !838, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!845 = distinct !DILocation(line: 132, column: 10, scope: !846, inlinedAt: !847)
!846 = distinct !DISubprogram(name: "move_backward<int *, int *>", scope: !838, file: !838, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!847 = distinct !DILocation(line: 1559, column: 3, scope: !818, inlinedAt: !819)
!848 = !DILocation(line: 211, column: 14, scope: !498, inlinedAt: !834)
!849 = !DILocation(line: 74, column: 49, scope: !835, inlinedAt: !836)
!850 = !DILocation(line: 75, column: 12, scope: !835, inlinedAt: !836)
!851 = !DILocation(line: 212, column: 5, scope: !498, inlinedAt: !834)
!852 = !DILocation(line: 213, column: 3, scope: !498, inlinedAt: !834)
!853 = !DILocation(line: 1573, column: 15, scope: !793)
!854 = !DILocation(line: 1573, column: 23, scope: !793)
!855 = !DILocation(line: 1575, column: 14, scope: !793)
!856 = !DILocation(line: 1575, column: 12, scope: !793)
!857 = !DILocation(line: 595, column: 48, scope: !63, inlinedAt: !858)
!858 = distinct !DILocation(line: 1579, column: 65, scope: !793)
!859 = !DILocation(line: 1579, column: 72, scope: !793)
!860 = !DILocation(line: 1039, column: 18, scope: !69, inlinedAt: !861)
!861 = distinct !DILocation(line: 1579, column: 53, scope: !793)
!862 = !DILocation(line: 1039, column: 7, scope: !69, inlinedAt: !861)
!863 = !DILocation(line: 1040, column: 11, scope: !69, inlinedAt: !861)
!864 = !DILocation(line: 598, column: 47, scope: !19, inlinedAt: !865)
!865 = distinct !DILocation(line: 1041, column: 27, scope: !69, inlinedAt: !861)
!866 = !DILocation(line: 1042, column: 13, scope: !69, inlinedAt: !861)
!867 = !DILocation(line: 1042, column: 7, scope: !69, inlinedAt: !861)
!868 = !DILocation(line: 1579, column: 82, scope: !793)
!869 = !DILocation(line: 340, column: 13, scope: !82, inlinedAt: !870)
!870 = distinct !DILocation(line: 1579, column: 49, scope: !793)
!871 = !DILocation(line: 340, column: 7, scope: !82, inlinedAt: !870)
!872 = !DILocation(line: 120, column: 13, scope: !87, inlinedAt: !873)
!873 = distinct !DILocation(line: 55, column: 19, scope: !89, inlinedAt: !874)
!874 = distinct !DILocation(line: 343, column: 25, scope: !82, inlinedAt: !870)
!875 = !DILocation(line: 120, column: 9, scope: !87, inlinedAt: !873)
!876 = !DILocation(line: 121, column: 7, scope: !87, inlinedAt: !873)
!877 = !DILocation(line: 125, column: 59, scope: !87, inlinedAt: !873)
!878 = !DILocation(line: 271, column: 10, scope: !96, inlinedAt: !879)
!879 = distinct !DILocation(line: 295, column: 10, scope: !98, inlinedAt: !880)
!880 = distinct !DILocation(line: 125, column: 32, scope: !87, inlinedAt: !873)
!881 = !DILocation(line: 0, scope: !82, inlinedAt: !870)
!882 = !DILocation(line: 347, column: 32, scope: !82, inlinedAt: !870)
!883 = !DILocation(line: 348, column: 32, scope: !82, inlinedAt: !870)
!884 = !DILocation(line: 500, column: 14, scope: !885, inlinedAt: !886)
!885 = distinct !DISubprogram(name: "push_back", scope: !83, file: !83, line: 499, type: !9, scopeLine: 499, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!886 = distinct !DILocation(line: 1580, column: 9, scope: !793)
!887 = !DILocation(line: 500, column: 7, scope: !885, inlinedAt: !886)
!888 = !DILocation(line: 501, column: 18, scope: !885, inlinedAt: !886)
!889 = !DILocation(line: 501, column: 9, scope: !885, inlinedAt: !886)
!890 = !DILocation(line: 502, column: 38, scope: !885, inlinedAt: !886)
!891 = !DILocation(line: 503, column: 34, scope: !885, inlinedAt: !886)
!892 = !DILocation(line: 503, column: 39, scope: !885, inlinedAt: !886)
!893 = !DILocation(line: 504, column: 66, scope: !885, inlinedAt: !886)
!894 = !DILocation(line: 506, column: 5, scope: !885, inlinedAt: !886)
!895 = !DILocation(line: 507, column: 45, scope: !885, inlinedAt: !886)
!896 = !DILocation(line: 41, column: 18, scope: !897, inlinedAt: !899)
!897 = distinct !DISubprogram(name: "operator()<unsigned long, unsigned long>", scope: !898, file: !898, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!898 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!899 = distinct !DILocation(line: 30, column: 10, scope: !900, inlinedAt: !902)
!900 = distinct !DISubprogram(name: "max<unsigned long, std::__1::__less<void, void> >", scope: !901, file: !901, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!901 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/max.h", directory: "")
!902 = distinct !DILocation(line: 36, column: 10, scope: !903, inlinedAt: !904)
!903 = distinct !DISubprogram(name: "max<unsigned long>", scope: !901, file: !901, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!904 = distinct !DILocation(line: 507, column: 23, scope: !885, inlinedAt: !886)
!905 = !DILocation(line: 507, column: 23, scope: !885, inlinedAt: !886)
!906 = !DILocation(line: 120, column: 13, scope: !87, inlinedAt: !907)
!907 = distinct !DILocation(line: 55, column: 19, scope: !89, inlinedAt: !908)
!908 = distinct !DILocation(line: 343, column: 25, scope: !82, inlinedAt: !909)
!909 = distinct !DILocation(line: 508, column: 47, scope: !885, inlinedAt: !886)
!910 = !DILocation(line: 120, column: 9, scope: !87, inlinedAt: !907)
!911 = !DILocation(line: 121, column: 7, scope: !87, inlinedAt: !907)
!912 = !DILocation(line: 125, column: 59, scope: !87, inlinedAt: !907)
!913 = !DILocation(line: 271, column: 10, scope: !96, inlinedAt: !914)
!914 = distinct !DILocation(line: 295, column: 10, scope: !98, inlinedAt: !915)
!915 = distinct !DILocation(line: 125, column: 32, scope: !87, inlinedAt: !907)
!916 = !DILocation(line: 508, column: 60, scope: !885, inlinedAt: !886)
!917 = !DILocation(line: 347, column: 32, scope: !82, inlinedAt: !909)
!918 = !DILocation(line: 348, column: 32, scope: !82, inlinedAt: !909)
!919 = !DILocation(line: 354, column: 7, scope: !159, inlinedAt: !920)
!920 = distinct !DILocation(line: 514, column: 5, scope: !885, inlinedAt: !886)
!921 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !922)
!922 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !923)
!923 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !924)
!924 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !925)
!925 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !926)
!926 = distinct !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !920)
!927 = !DILocation(line: 1007, column: 57, scope: !928, inlinedAt: !929)
!928 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !14, file: !14, line: 1002, type: !9, scopeLine: 1002, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!929 = distinct !DILocation(line: 1581, column: 11, scope: !793)
!930 = !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !920)
!931 = !DILocation(line: 0, scope: !793)
!932 = !DILocation(line: 173, column: 28, scope: !50, inlinedAt: !933)
!933 = distinct !DILocation(line: 296, column: 9, scope: !52, inlinedAt: !934)
!934 = distinct !DILocation(line: 516, column: 3, scope: !885, inlinedAt: !886)
!935 = !DILocation(line: 173, column: 5, scope: !50, inlinedAt: !933)
!936 = !DILocation(line: 517, column: 3, scope: !885, inlinedAt: !886)
!937 = !DILocation(line: 238, column: 21, scope: !108, inlinedAt: !938)
!938 = distinct !DILocation(line: 41, column: 20, scope: !111, inlinedAt: !939)
!939 = distinct !DILocation(line: 109, column: 19, scope: !114, inlinedAt: !940)
!940 = distinct !DILocation(line: 133, column: 10, scope: !117, inlinedAt: !941)
!941 = distinct !DILocation(line: 112, column: 10, scope: !119, inlinedAt: !942)
!942 = distinct !DILocation(line: 122, column: 10, scope: !121, inlinedAt: !943)
!943 = distinct !DILocation(line: 647, column: 12, scope: !123, inlinedAt: !944)
!944 = distinct !DILocation(line: 1006, column: 20, scope: !928, inlinedAt: !929)
!945 = !DILocation(line: 41, column: 5, scope: !111, inlinedAt: !939)
!946 = !DILocation(line: 42, column: 19, scope: !111, inlinedAt: !939)
!947 = !{!948, !950, !952, !954}
!948 = distinct !{!948, !949, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_: argument 0"}
!949 = distinct !{!949, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_"}
!950 = distinct !{!950, !951, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_: argument 0"}
!951 = distinct !{!951, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_"}
!952 = distinct !{!952, !953, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_: argument 0"}
!953 = distinct !{!953, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_"}
!954 = distinct !{!954, !955, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_: argument 0"}
!955 = distinct !{!955, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_"}
!956 = !DILocation(line: 42, column: 17, scope: !111, inlinedAt: !939)
!957 = distinct !{!957, !945, !958, !142, !143, !144}
!958 = !DILocation(line: 45, column: 5, scope: !111, inlinedAt: !939)
!959 = !DILocation(line: 132, column: 13, scope: !146, inlinedAt: !960)
!960 = distinct !DILocation(line: 119, column: 22, scope: !148, inlinedAt: !961)
!961 = distinct !DILocation(line: 42, column: 19, scope: !111, inlinedAt: !939)
!962 = !DILocation(line: 132, column: 13, scope: !146, inlinedAt: !963)
!963 = distinct !DILocation(line: 42, column: 7, scope: !111, inlinedAt: !939)
!964 = distinct !{!964, !945, !958, !142, !143}
!965 = !DILocation(line: 0, scope: !111, inlinedAt: !939)
!966 = !DILocation(line: 1009, column: 80, scope: !928, inlinedAt: !929)
!967 = !DILocation(line: 64, column: 49, scope: !485, inlinedAt: !968)
!968 = distinct !DILocation(line: 105, column: 12, scope: !487, inlinedAt: !969)
!969 = distinct !DILocation(line: 109, column: 19, scope: !489, inlinedAt: !970)
!970 = distinct !DILocation(line: 133, column: 10, scope: !491, inlinedAt: !971)
!971 = distinct !DILocation(line: 112, column: 10, scope: !493, inlinedAt: !972)
!972 = distinct !DILocation(line: 122, column: 10, scope: !495, inlinedAt: !973)
!973 = distinct !DILocation(line: 647, column: 12, scope: !974, inlinedAt: !975)
!974 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<int>, int *, int *, int, void>", scope: !124, file: !124, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!975 = distinct !DILocation(line: 1009, column: 16, scope: !928, inlinedAt: !929)
!976 = !DILocation(line: 211, column: 22, scope: !498, inlinedAt: !977)
!977 = distinct !DILocation(line: 66, column: 3, scope: !485, inlinedAt: !968)
!978 = !DILocation(line: 211, column: 14, scope: !498, inlinedAt: !977)
!979 = !DILocation(line: 212, column: 5, scope: !498, inlinedAt: !977)
!980 = !DILocation(line: 42, column: 11, scope: !155, inlinedAt: !981)
!981 = distinct !DILocation(line: 1010, column: 3, scope: !928, inlinedAt: !929)
!982 = !DILocation(line: 213, column: 3, scope: !498, inlinedAt: !977)
!983 = !DILocation(line: 68, column: 42, scope: !485, inlinedAt: !968)
!984 = !DILocation(line: 43, column: 7, scope: !155, inlinedAt: !981)
!985 = !DILocation(line: 43, column: 7, scope: !155, inlinedAt: !986)
!986 = distinct !DILocation(line: 1011, column: 3, scope: !928, inlinedAt: !929)
!987 = !DILocation(line: 43, column: 7, scope: !155, inlinedAt: !988)
!988 = distinct !DILocation(line: 1012, column: 3, scope: !928, inlinedAt: !929)
!989 = !DILocation(line: 354, column: 7, scope: !159, inlinedAt: !990)
!990 = distinct !DILocation(line: 1582, column: 3, scope: !793)
!991 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !992)
!992 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !993)
!993 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !994)
!994 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !995)
!995 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !996)
!996 = distinct !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !990)
!997 = !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !990)
!998 = !DILocation(line: 1584, column: 1, scope: !793)
!999 = !DILocation(line: 354, column: 7, scope: !159, inlinedAt: !1000)
!1000 = distinct !DILocation(line: 1582, column: 3, scope: !793)
!1001 = !DILocation(line: 280, column: 3, scope: !30, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 302, column: 10, scope: !33, inlinedAt: !1003)
!1003 = distinct !DILocation(line: 317, column: 12, scope: !35, inlinedAt: !1004)
!1004 = distinct !DILocation(line: 139, column: 7, scope: !37, inlinedAt: !1005)
!1005 = distinct !DILocation(line: 289, column: 9, scope: !40, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !1000)
!1007 = !DILocation(line: 355, column: 5, scope: !159, inlinedAt: !1000)
!1008 = distinct !DISubprogram(name: "__throw_length_error", scope: !14, file: !14, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1009 = !DILocation(line: 940, column: 78, scope: !1008)
!1010 = distinct !DISubprogram(name: "__throw_length_error", scope: !1011, file: !1011, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1011 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!1012 = !DILocation(line: 241, column: 3, scope: !1010)
!1013 = !DILocation(line: 241, column: 9, scope: !1010)
!1014 = !DILocation(line: 245, column: 1, scope: !1010)
!1015 = distinct !DISubprogram(name: "length_error", scope: !1011, file: !1011, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1016 = !DILocation(line: 152, column: 66, scope: !1015)
!1017 = !DILocation(line: 152, column: 83, scope: !1015)
!1018 = !{!1019, !1019, i64 0}
!1019 = !{!"vtable pointer", !59, i64 0}
!1020 = !DILocation(line: 152, column: 84, scope: !1015)
!1021 = distinct !DISubprogram(name: "__throw_bad_array_new_length", scope: !31, file: !31, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1022 = !DILocation(line: 174, column: 3, scope: !1021)
!1023 = !DILocation(line: 174, column: 9, scope: !1021)
!1024 = distinct !DISubprogram(name: "__throw_length_error", scope: !14, file: !14, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1025 = !DILocation(line: 940, column: 78, scope: !1024)
