; ModuleID = 's13_numeric_reduce.cpp'
source_filename = "s13_numeric_reduce.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::vector.2" = type { ptr, ptr, %"class.std::__1::__compressed_pair.3" }
%"class.std::__1::__compressed_pair.3" = type { %"struct.std::__1::__compressed_pair_elem.4" }
%"struct.std::__1::__compressed_pair_elem.4" = type { ptr }
%"class.std::__1::vector.10" = type { ptr, ptr, %"class.std::__1::__compressed_pair.11" }
%"class.std::__1::__compressed_pair.11" = type { %"struct.std::__1::__compressed_pair_elem.12" }
%"struct.std::__1::__compressed_pair_elem.12" = type { ptr }

$_ZNSt3__16vectorIiNS_9allocatorIiEEE8__appendEm = comdat any

$_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

$_ZSt28__throw_bad_array_new_lengthB8ne180100v = comdat any

@.str = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTISt20bad_array_new_length = external constant ptr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z14num_accumulateRKNSt3__16vectorIiNS_9allocatorIiEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !8 {
  %2 = load ptr, ptr %0, align 8, !dbg !11, !tbaa !15
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !22
  %4 = load ptr, ptr %3, align 8, !dbg !22, !tbaa !25
  %5 = icmp eq ptr %2, %4, !dbg !26
  br i1 %5, label %42, label %6, !dbg !35

6:                                                ; preds = %1
  %7 = ptrtoint ptr %4 to i64, !dbg !26
  %8 = ptrtoint ptr %2 to i64, !dbg !22
  %9 = add i64 %7, -4, !dbg !35
  %10 = sub i64 %9, %8, !dbg !35
  %11 = lshr i64 %10, 2, !dbg !35
  %12 = add nuw nsw i64 %11, 1, !dbg !35
  %13 = icmp ult i64 %10, 12, !dbg !35
  br i1 %13, label %31, label %14, !dbg !35

14:                                               ; preds = %6
  %15 = and i64 %12, 9223372036854775804, !dbg !35
  %16 = shl i64 %15, 2, !dbg !35
  %17 = getelementptr i8, ptr %2, i64 %16, !dbg !35
  br label %18, !dbg !35

18:                                               ; preds = %18, %14
  %19 = phi i64 [ 0, %14 ], [ %26, %18 ]
  %20 = phi <4 x i64> [ zeroinitializer, %14 ], [ %25, %18 ]
  %21 = shl i64 %19, 2, !dbg !35
  %22 = getelementptr i8, ptr %2, i64 %21, !dbg !35
  %23 = load <4 x i32>, ptr %22, align 4, !dbg !36, !tbaa !37
  %24 = sext <4 x i32> %23 to <4 x i64>, !dbg !36
  %25 = add <4 x i64> %20, %24, !dbg !39
  %26 = add nuw i64 %19, 4
  %27 = icmp eq i64 %26, %15
  br i1 %27, label %28, label %18, !llvm.loop !40

28:                                               ; preds = %18
  %29 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %25), !dbg !35
  %30 = icmp eq i64 %12, %15, !dbg !35
  br i1 %30, label %42, label %31, !dbg !35

31:                                               ; preds = %6, %28
  %32 = phi i64 [ 0, %6 ], [ %29, %28 ]
  %33 = phi ptr [ %2, %6 ], [ %17, %28 ]
  br label %34, !dbg !35

34:                                               ; preds = %31, %34
  %35 = phi i64 [ %39, %34 ], [ %32, %31 ]
  %36 = phi ptr [ %40, %34 ], [ %33, %31 ]
  %37 = load i32, ptr %36, align 4, !dbg !36, !tbaa !37
  %38 = sext i32 %37 to i64, !dbg !36
  %39 = add nsw i64 %35, %38, !dbg !39
  %40 = getelementptr inbounds i32, ptr %36, i64 1, !dbg !45
  %41 = icmp eq ptr %40, %4, !dbg !26
  br i1 %41, label %42, label %34, !dbg !35, !llvm.loop !48

42:                                               ; preds = %34, %28, %1
  %43 = phi i64 [ 0, %1 ], [ %29, %28 ], [ %39, %34 ]
  ret i64 %43, !dbg !49
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef double @_Z10num_reduceRKNSt3__16vectorIdNS_9allocatorIdEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !50 {
  %2 = load ptr, ptr %0, align 8, !dbg !51, !tbaa !54
  %3 = getelementptr inbounds %"class.std::__1::vector.2", ptr %0, i64 0, i32 1, !dbg !58
  %4 = load ptr, ptr %3, align 8, !dbg !58, !tbaa !61
  %5 = icmp eq ptr %2, %4, !dbg !62
  br i1 %5, label %13, label %6, !dbg !72

6:                                                ; preds = %1, %6
  %7 = phi double [ %10, %6 ], [ 0.000000e+00, %1 ]
  %8 = phi ptr [ %11, %6 ], [ %2, %1 ]
  %9 = load double, ptr %8, align 8, !dbg !73, !tbaa !77
  %10 = fadd double %7, %9, !dbg !79
  %11 = getelementptr inbounds double, ptr %8, i64 1, !dbg !80
  %12 = icmp eq ptr %11, %4, !dbg !62
  br i1 %12, label %13, label %6, !dbg !72, !llvm.loop !83

13:                                               ; preds = %6, %1
  %14 = phi double [ 0.000000e+00, %1 ], [ %10, %6 ]
  ret double %14, !dbg !85
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef float @_Z7num_dotRKNSt3__16vectorIfNS_9allocatorIfEEEES5_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1) local_unnamed_addr #0 !dbg !86 {
  %3 = load ptr, ptr %0, align 8, !dbg !87, !tbaa !90
  %4 = getelementptr inbounds %"class.std::__1::vector.10", ptr %0, i64 0, i32 1, !dbg !94
  %5 = load ptr, ptr %4, align 8, !dbg !94, !tbaa !97
  %6 = icmp eq ptr %3, %5, !dbg !98
  br i1 %6, label %20, label %7, !dbg !108

7:                                                ; preds = %2
  %8 = load ptr, ptr %1, align 8, !dbg !109, !tbaa !90
  br label %9, !dbg !108

9:                                                ; preds = %7, %9
  %10 = phi ptr [ %17, %9 ], [ %3, %7 ]
  %11 = phi float [ %16, %9 ], [ 0.000000e+00, %7 ]
  %12 = phi ptr [ %18, %9 ], [ %8, %7 ]
  %13 = load float, ptr %10, align 4, !dbg !111, !tbaa !114
  %14 = load float, ptr %12, align 4, !dbg !116, !tbaa !114
  %15 = fmul float %13, %14, !dbg !117
  %16 = fadd float %11, %15, !dbg !118
  %17 = getelementptr inbounds float, ptr %10, i64 1, !dbg !121
  %18 = getelementptr inbounds float, ptr %12, i64 1, !dbg !124
  %19 = icmp eq ptr %17, %5, !dbg !98
  br i1 %19, label %20, label %9, !dbg !108, !llvm.loop !126

20:                                               ; preds = %9, %2
  %21 = phi float [ 0.000000e+00, %2 ], [ %16, %9 ]
  ret float %21, !dbg !128
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z15num_sum_squaresRKNSt3__16vectorIiNS_9allocatorIiEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !129 {
  %2 = load ptr, ptr %0, align 8, !dbg !130, !tbaa !15
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !132
  %4 = load ptr, ptr %3, align 8, !dbg !132, !tbaa !25
  %5 = icmp eq ptr %2, %4, !dbg !134
  br i1 %5, label %44, label %6, !dbg !139

6:                                                ; preds = %1
  %7 = ptrtoint ptr %4 to i64, !dbg !134
  %8 = ptrtoint ptr %2 to i64, !dbg !132
  %9 = add i64 %7, -4, !dbg !139
  %10 = sub i64 %9, %8, !dbg !139
  %11 = lshr i64 %10, 2, !dbg !139
  %12 = add nuw nsw i64 %11, 1, !dbg !139
  %13 = icmp ult i64 %10, 12, !dbg !139
  br i1 %13, label %32, label %14, !dbg !139

14:                                               ; preds = %6
  %15 = and i64 %12, 9223372036854775804, !dbg !139
  %16 = shl i64 %15, 2, !dbg !139
  %17 = getelementptr i8, ptr %2, i64 %16, !dbg !139
  br label %18, !dbg !139

18:                                               ; preds = %18, %14
  %19 = phi i64 [ 0, %14 ], [ %27, %18 ]
  %20 = phi <4 x i64> [ zeroinitializer, %14 ], [ %26, %18 ]
  %21 = shl i64 %19, 2, !dbg !139
  %22 = getelementptr i8, ptr %2, i64 %21, !dbg !139
  %23 = load <4 x i32>, ptr %22, align 4, !dbg !140, !tbaa !37
  %24 = sext <4 x i32> %23 to <4 x i64>, !dbg !141
  %25 = mul nsw <4 x i64> %24, %24, !dbg !144
  %26 = add <4 x i64> %25, %20, !dbg !145
  %27 = add nuw i64 %19, 4
  %28 = icmp eq i64 %27, %15
  br i1 %28, label %29, label %18, !llvm.loop !148

29:                                               ; preds = %18
  %30 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %26), !dbg !139
  %31 = icmp eq i64 %12, %15, !dbg !139
  br i1 %31, label %44, label %32, !dbg !139

32:                                               ; preds = %6, %29
  %33 = phi ptr [ %2, %6 ], [ %17, %29 ]
  %34 = phi i64 [ 0, %6 ], [ %30, %29 ]
  br label %35, !dbg !139

35:                                               ; preds = %32, %35
  %36 = phi ptr [ %42, %35 ], [ %33, %32 ]
  %37 = phi i64 [ %41, %35 ], [ %34, %32 ]
  %38 = load i32, ptr %36, align 4, !dbg !140, !tbaa !37
  %39 = sext i32 %38 to i64, !dbg !141
  %40 = mul nsw i64 %39, %39, !dbg !144
  %41 = add nuw nsw i64 %40, %37, !dbg !145
  %42 = getelementptr inbounds i32, ptr %36, i64 1, !dbg !150
  %43 = icmp eq ptr %42, %4, !dbg !134
  br i1 %43, label %44, label %35, !dbg !139, !llvm.loop !152

44:                                               ; preds = %35, %29, %1
  %45 = phi i64 [ 0, %1 ], [ %30, %29 ], [ %41, %35 ]
  ret i64 %45, !dbg !153
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z10num_prefixRKNSt3__16vectorIiNS_9allocatorIiEEEERS3_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !154 {
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !155
  %4 = load ptr, ptr %3, align 8, !dbg !155, !tbaa !25
  %5 = load ptr, ptr %0, align 8, !dbg !158, !tbaa !15
  %6 = ptrtoint ptr %4 to i64, !dbg !159
  %7 = ptrtoint ptr %5 to i64, !dbg !159
  %8 = sub i64 %6, %7, !dbg !159
  %9 = ashr exact i64 %8, 2, !dbg !159
  %10 = getelementptr inbounds %"class.std::__1::vector", ptr %1, i64 0, i32 1, !dbg !160
  %11 = load ptr, ptr %10, align 8, !dbg !160, !tbaa !25
  %12 = load ptr, ptr %1, align 8, !dbg !164, !tbaa !15
  %13 = ptrtoint ptr %11 to i64, !dbg !165
  %14 = ptrtoint ptr %12 to i64, !dbg !165
  %15 = sub i64 %13, %14, !dbg !165
  %16 = ashr exact i64 %15, 2, !dbg !165
  %17 = icmp ult i64 %16, %9, !dbg !166
  br i1 %17, label %18, label %21, !dbg !167

18:                                               ; preds = %2
  %19 = sub nsw i64 %9, %16, !dbg !168
  tail call void @_ZNSt3__16vectorIiNS_9allocatorIiEEE8__appendEm(ptr noundef nonnull align 8 dereferenceable(24) %1, i64 noundef %19), !dbg !169
  %20 = load ptr, ptr %0, align 8, !dbg !170, !tbaa !15
  br label %25, !dbg !172

21:                                               ; preds = %2
  %22 = icmp ugt i64 %16, %9, !dbg !173
  br i1 %22, label %23, label %25, !dbg !174

23:                                               ; preds = %21
  %24 = getelementptr inbounds i8, ptr %12, i64 %8, !dbg !175
  store ptr %24, ptr %10, align 8, !dbg !176, !tbaa !25
  br label %25, !dbg !181

25:                                               ; preds = %18, %21, %23
  %26 = phi ptr [ %20, %18 ], [ %5, %21 ], [ %5, %23 ], !dbg !170
  %27 = load ptr, ptr %3, align 8, !dbg !182, !tbaa !25
  %28 = icmp eq ptr %26, %27, !dbg !184
  br i1 %28, label %43, label %29, !dbg !192

29:                                               ; preds = %25
  %30 = load ptr, ptr %1, align 8, !dbg !193, !tbaa !15
  %31 = load i32, ptr %26, align 4, !dbg !196, !tbaa !37
  store i32 %31, ptr %30, align 4, !dbg !197, !tbaa !37
  %32 = getelementptr inbounds i32, ptr %26, i64 1, !dbg !198
  %33 = icmp eq ptr %32, %27, !dbg !200
  br i1 %33, label %43, label %34, !dbg !203

34:                                               ; preds = %29, %34
  %35 = phi i32 [ %40, %34 ], [ %31, %29 ]
  %36 = phi ptr [ %38, %34 ], [ %30, %29 ]
  %37 = phi ptr [ %41, %34 ], [ %32, %29 ]
  %38 = getelementptr inbounds i32, ptr %36, i64 1, !dbg !204
  %39 = load i32, ptr %37, align 4, !dbg !205, !tbaa !37
  %40 = add nsw i32 %39, %35, !dbg !210
  store i32 %40, ptr %38, align 4, !dbg !211, !tbaa !37
  %41 = getelementptr inbounds i32, ptr %37, i64 1, !dbg !212
  %42 = icmp eq ptr %41, %27, !dbg !214
  br i1 %42, label %43, label %34, !dbg !217, !llvm.loop !218

43:                                               ; preds = %34, %25, %29
  ret void, !dbg !220
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z13num_exclusiveRKNSt3__16vectorIiNS_9allocatorIiEEEERS3_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !221 {
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !222
  %4 = load ptr, ptr %3, align 8, !dbg !222, !tbaa !25
  %5 = load ptr, ptr %0, align 8, !dbg !224, !tbaa !15
  %6 = ptrtoint ptr %4 to i64, !dbg !225
  %7 = ptrtoint ptr %5 to i64, !dbg !225
  %8 = sub i64 %6, %7, !dbg !225
  %9 = ashr exact i64 %8, 2, !dbg !225
  %10 = getelementptr inbounds %"class.std::__1::vector", ptr %1, i64 0, i32 1, !dbg !226
  %11 = load ptr, ptr %10, align 8, !dbg !226, !tbaa !25
  %12 = load ptr, ptr %1, align 8, !dbg !229, !tbaa !15
  %13 = ptrtoint ptr %11 to i64, !dbg !230
  %14 = ptrtoint ptr %12 to i64, !dbg !230
  %15 = sub i64 %13, %14, !dbg !230
  %16 = ashr exact i64 %15, 2, !dbg !230
  %17 = icmp ult i64 %16, %9, !dbg !231
  br i1 %17, label %18, label %21, !dbg !232

18:                                               ; preds = %2
  %19 = sub nsw i64 %9, %16, !dbg !233
  tail call void @_ZNSt3__16vectorIiNS_9allocatorIiEEE8__appendEm(ptr noundef nonnull align 8 dereferenceable(24) %1, i64 noundef %19), !dbg !234
  %20 = load ptr, ptr %0, align 8, !dbg !235, !tbaa !15
  br label %25, !dbg !237

21:                                               ; preds = %2
  %22 = icmp ugt i64 %16, %9, !dbg !238
  br i1 %22, label %23, label %25, !dbg !239

23:                                               ; preds = %21
  %24 = getelementptr inbounds i8, ptr %12, i64 %8, !dbg !240
  store ptr %24, ptr %10, align 8, !dbg !241, !tbaa !25
  br label %25, !dbg !244

25:                                               ; preds = %18, %21, %23
  %26 = phi ptr [ %20, %18 ], [ %5, %21 ], [ %5, %23 ], !dbg !235
  %27 = load ptr, ptr %3, align 8, !dbg !245, !tbaa !25
  %28 = icmp eq ptr %26, %27, !dbg !247
  br i1 %28, label %43, label %29, !dbg !255

29:                                               ; preds = %25
  %30 = load ptr, ptr %1, align 8, !dbg !256, !tbaa !15
  %31 = load i32, ptr %26, align 4, !dbg !258, !tbaa !37
  store i32 0, ptr %30, align 4, !dbg !260, !tbaa !37
  %32 = getelementptr inbounds i32, ptr %26, i64 1, !dbg !261
  %33 = icmp eq ptr %32, %27, !dbg !263
  br i1 %33, label %43, label %34, !dbg !265

34:                                               ; preds = %29, %34
  %35 = phi ptr [ %41, %34 ], [ %32, %29 ]
  %36 = phi ptr [ %38, %34 ], [ %30, %29 ]
  %37 = phi i32 [ %40, %34 ], [ %31, %29 ]
  %38 = getelementptr inbounds i32, ptr %36, i64 1, !dbg !266
  %39 = load i32, ptr %35, align 4, !dbg !269, !tbaa !37
  %40 = add nsw i32 %39, %37, !dbg !271
  store i32 %37, ptr %38, align 4, !dbg !260, !tbaa !37
  %41 = getelementptr inbounds i32, ptr %35, i64 1, !dbg !261
  %42 = icmp eq ptr %41, %27, !dbg !263
  br i1 %42, label %43, label %34, !dbg !265, !llvm.loop !272

43:                                               ; preds = %34, %25, %29
  ret void, !dbg !275
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z17num_adjacent_diffRKNSt3__16vectorIiNS_9allocatorIiEEEERS3_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !276 {
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !277
  %4 = load ptr, ptr %3, align 8, !dbg !277, !tbaa !25
  %5 = load ptr, ptr %0, align 8, !dbg !279, !tbaa !15
  %6 = ptrtoint ptr %4 to i64, !dbg !280
  %7 = ptrtoint ptr %5 to i64, !dbg !280
  %8 = sub i64 %6, %7, !dbg !280
  %9 = ashr exact i64 %8, 2, !dbg !280
  %10 = getelementptr inbounds %"class.std::__1::vector", ptr %1, i64 0, i32 1, !dbg !281
  %11 = load ptr, ptr %10, align 8, !dbg !281, !tbaa !25
  %12 = load ptr, ptr %1, align 8, !dbg !284, !tbaa !15
  %13 = ptrtoint ptr %11 to i64, !dbg !285
  %14 = ptrtoint ptr %12 to i64, !dbg !285
  %15 = sub i64 %13, %14, !dbg !285
  %16 = ashr exact i64 %15, 2, !dbg !285
  %17 = icmp ult i64 %16, %9, !dbg !286
  br i1 %17, label %18, label %21, !dbg !287

18:                                               ; preds = %2
  %19 = sub nsw i64 %9, %16, !dbg !288
  tail call void @_ZNSt3__16vectorIiNS_9allocatorIiEEE8__appendEm(ptr noundef nonnull align 8 dereferenceable(24) %1, i64 noundef %19), !dbg !289
  %20 = load ptr, ptr %0, align 8, !dbg !290, !tbaa !15
  br label %25, !dbg !292

21:                                               ; preds = %2
  %22 = icmp ugt i64 %16, %9, !dbg !293
  br i1 %22, label %23, label %25, !dbg !294

23:                                               ; preds = %21
  %24 = getelementptr inbounds i8, ptr %12, i64 %8, !dbg !295
  store ptr %24, ptr %10, align 8, !dbg !296, !tbaa !25
  br label %25, !dbg !299

25:                                               ; preds = %18, %21, %23
  %26 = phi ptr [ %20, %18 ], [ %5, %21 ], [ %5, %23 ], !dbg !290
  %27 = ptrtoint ptr %26 to i64, !dbg !300
  %28 = load ptr, ptr %3, align 8, !dbg !300, !tbaa !25
  %29 = ptrtoint ptr %28 to i64, !dbg !302
  %30 = icmp eq ptr %26, %28, !dbg !302
  br i1 %30, label %82, label %31, !dbg !308

31:                                               ; preds = %25
  %32 = load ptr, ptr %1, align 8, !dbg !309, !tbaa !15
  %33 = load i32, ptr %26, align 4, !dbg !311, !tbaa !37
  store i32 %33, ptr %32, align 4, !dbg !312, !tbaa !37
  %34 = getelementptr inbounds i32, ptr %26, i64 1, !dbg !313
  %35 = icmp eq ptr %34, %28, !dbg !315
  br i1 %35, label %82, label %36, !dbg !318

36:                                               ; preds = %31
  %37 = ptrtoint ptr %32 to i64, !dbg !311
  %38 = add i64 %29, -8, !dbg !318
  %39 = sub i64 %38, %27, !dbg !318
  %40 = lshr i64 %39, 2, !dbg !318
  %41 = add nuw nsw i64 %40, 1, !dbg !318
  %42 = icmp ult i64 %39, 28, !dbg !318
  %43 = sub i64 %37, %27, !dbg !318
  %44 = icmp ult i64 %43, 128, !dbg !318
  %45 = or i1 %42, %44, !dbg !318
  br i1 %45, label %69, label %46, !dbg !318

46:                                               ; preds = %36
  %47 = and i64 %41, 9223372036854775800, !dbg !318
  %48 = shl i64 %47, 2, !dbg !318
  %49 = getelementptr i8, ptr %34, i64 %48, !dbg !318
  %50 = shl i64 %47, 2, !dbg !318
  %51 = getelementptr i8, ptr %32, i64 %50, !dbg !318
  %52 = insertelement <8 x i32> poison, i32 %33, i64 7, !dbg !318
  %53 = getelementptr i32, ptr %32, i64 1, !dbg !318
  br label %54, !dbg !318

54:                                               ; preds = %54, %46
  %55 = phi i64 [ 0, %46 ], [ %64, %54 ]
  %56 = phi <8 x i32> [ %52, %46 ], [ %61, %54 ]
  %57 = shl i64 %55, 2, !dbg !318
  %58 = getelementptr i8, ptr %34, i64 %57, !dbg !318
  %59 = shl i64 %55, 2, !dbg !318
  %60 = getelementptr i8, ptr %53, i64 %59, !dbg !319
  %61 = load <8 x i32>, ptr %58, align 4, !dbg !320, !tbaa !37
  %62 = shufflevector <8 x i32> %56, <8 x i32> %61, <8 x i32> <i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14>
  %63 = sub nsw <8 x i32> %61, %62, !dbg !321
  store <8 x i32> %63, ptr %60, align 4, !dbg !322, !tbaa !37
  %64 = add nuw i64 %55, 8
  %65 = icmp eq i64 %64, %47
  br i1 %65, label %66, label %54, !llvm.loop !323

66:                                               ; preds = %54
  %67 = icmp eq i64 %41, %47, !dbg !318
  %68 = extractelement <8 x i32> %61, i64 7, !dbg !318
  br i1 %67, label %82, label %69, !dbg !318

69:                                               ; preds = %36, %66
  %70 = phi ptr [ %49, %66 ], [ %34, %36 ]
  %71 = phi ptr [ %51, %66 ], [ %32, %36 ]
  %72 = phi i32 [ %68, %66 ], [ %33, %36 ]
  br label %73, !dbg !318

73:                                               ; preds = %69, %73
  %74 = phi ptr [ %80, %73 ], [ %70, %69 ]
  %75 = phi ptr [ %77, %73 ], [ %71, %69 ]
  %76 = phi i32 [ %78, %73 ], [ %72, %69 ]
  %77 = getelementptr inbounds i32, ptr %75, i64 1, !dbg !319
  %78 = load i32, ptr %74, align 4, !dbg !320, !tbaa !37
  %79 = sub nsw i32 %78, %76, !dbg !321
  store i32 %79, ptr %77, align 4, !dbg !322, !tbaa !37
  %80 = getelementptr inbounds i32, ptr %74, i64 1, !dbg !313
  %81 = icmp eq ptr %80, %28, !dbg !315
  br i1 %81, label %82, label %73, !dbg !318, !llvm.loop !325

82:                                               ; preds = %73, %66, %25, %31
  ret void, !dbg !326
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z17num_inner_productPKiS0_i(ptr noundef readonly %0, ptr nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 !dbg !327 {
  %4 = sext i32 %2 to i64, !dbg !328
  %5 = getelementptr inbounds i32, ptr %0, i64 %4, !dbg !328
  %6 = icmp eq i32 %2, 0, !dbg !329
  br i1 %6, label %49, label %7, !dbg !333

7:                                                ; preds = %3
  %8 = add nsw i64 %4, 4611686018427387903, !dbg !333
  %9 = and i64 %8, 4611686018427387903, !dbg !333
  %10 = add nuw nsw i64 %9, 1, !dbg !333
  %11 = icmp ult i64 %9, 7, !dbg !333
  br i1 %11, label %34, label %12, !dbg !333

12:                                               ; preds = %7
  %13 = and i64 %10, 9223372036854775800, !dbg !333
  %14 = shl i64 %13, 2, !dbg !333
  %15 = getelementptr i8, ptr %1, i64 %14, !dbg !333
  %16 = shl i64 %13, 2, !dbg !333
  %17 = getelementptr i8, ptr %0, i64 %16, !dbg !333
  br label %18, !dbg !333

18:                                               ; preds = %18, %12
  %19 = phi i64 [ 0, %12 ], [ %29, %18 ]
  %20 = phi <8 x i32> [ zeroinitializer, %12 ], [ %28, %18 ]
  %21 = shl i64 %19, 2, !dbg !333
  %22 = getelementptr i8, ptr %1, i64 %21, !dbg !333
  %23 = shl i64 %19, 2, !dbg !333
  %24 = getelementptr i8, ptr %0, i64 %23, !dbg !333
  %25 = load <8 x i32>, ptr %24, align 4, !dbg !334, !tbaa !37
  %26 = load <8 x i32>, ptr %22, align 4, !dbg !335, !tbaa !37
  %27 = mul nsw <8 x i32> %26, %25, !dbg !336
  %28 = add <8 x i32> %27, %20, !dbg !337
  %29 = add nuw i64 %19, 8
  %30 = icmp eq i64 %29, %13
  br i1 %30, label %31, label %18, !llvm.loop !338

31:                                               ; preds = %18
  %32 = tail call i32 @llvm.vector.reduce.add.v8i32(<8 x i32> %28), !dbg !333
  %33 = icmp eq i64 %10, %13, !dbg !333
  br i1 %33, label %49, label %34, !dbg !333

34:                                               ; preds = %7, %31
  %35 = phi i32 [ 0, %7 ], [ %32, %31 ]
  %36 = phi ptr [ %1, %7 ], [ %15, %31 ]
  %37 = phi ptr [ %0, %7 ], [ %17, %31 ]
  br label %38, !dbg !333

38:                                               ; preds = %34, %38
  %39 = phi i32 [ %45, %38 ], [ %35, %34 ]
  %40 = phi ptr [ %47, %38 ], [ %36, %34 ]
  %41 = phi ptr [ %46, %38 ], [ %37, %34 ]
  %42 = load i32, ptr %41, align 4, !dbg !334, !tbaa !37
  %43 = load i32, ptr %40, align 4, !dbg !335, !tbaa !37
  %44 = mul nsw i32 %43, %42, !dbg !336
  %45 = add nsw i32 %44, %39, !dbg !337
  %46 = getelementptr inbounds i32, ptr %41, i64 1, !dbg !340
  %47 = getelementptr inbounds i32, ptr %40, i64 1, !dbg !341
  %48 = icmp eq ptr %46, %5, !dbg !329
  br i1 %48, label %49, label %38, !dbg !333, !llvm.loop !342

49:                                               ; preds = %38, %31, %3
  %50 = phi i32 [ 0, %3 ], [ %32, %31 ], [ %45, %38 ]
  ret i32 %50, !dbg !343
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__16vectorIiNS_9allocatorIiEEE8__appendEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) local_unnamed_addr #1 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !344 {
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !345
  %4 = load ptr, ptr %3, align 8, !dbg !348, !tbaa !349
  %5 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !350
  %6 = load ptr, ptr %5, align 8, !dbg !350, !tbaa !349
  %7 = ptrtoint ptr %4 to i64, !dbg !351
  %8 = ptrtoint ptr %6 to i64, !dbg !351
  %9 = sub i64 %7, %8, !dbg !351
  %10 = ashr exact i64 %9, 2, !dbg !351
  %11 = icmp ult i64 %10, %1, !dbg !352
  br i1 %11, label %19, label %12, !dbg !353

12:                                               ; preds = %2
  %13 = icmp eq i64 %1, 0, !dbg !354
  br i1 %13, label %17, label %14, !dbg !357

14:                                               ; preds = %12
  %15 = shl i64 %1, 2, !dbg !357
  tail call void @llvm.memset.p0.i64(ptr align 4 %6, i8 0, i64 %15, i1 false), !dbg !358, !tbaa !37
  %16 = getelementptr i8, ptr %6, i64 %15, !dbg !357
  br label %17, !dbg !365

17:                                               ; preds = %12, %14
  %18 = phi ptr [ %6, %12 ], [ %16, %14 ], !dbg !368
  store ptr %18, ptr %5, align 8, !dbg !365, !tbaa !25
  br label %91, !dbg !369

19:                                               ; preds = %2
  %20 = load ptr, ptr %0, align 8, !dbg !370, !tbaa !349
  %21 = ptrtoint ptr %20 to i64, !dbg !372
  %22 = sub i64 %8, %21, !dbg !372
  %23 = ashr exact i64 %22, 2, !dbg !372
  %24 = add i64 %23, %1, !dbg !373
  %25 = icmp ugt i64 %24, 4611686018427387903, !dbg !374
  br i1 %25, label %26, label %27, !dbg !377

26:                                               ; preds = %19
  tail call void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #10, !dbg !378
  unreachable, !dbg !378

27:                                               ; preds = %19
  %28 = sub i64 %7, %21, !dbg !379
  %29 = icmp ult i64 %28, 9223372036854775804, !dbg !382
  %30 = ashr exact i64 %28, 1, !dbg !383
  %31 = tail call i64 @llvm.umax.i64(i64 %30, i64 %24), !dbg !383
  %32 = select i1 %29, i64 %31, i64 4611686018427387903, !dbg !383
  %33 = icmp eq i64 %32, 0, !dbg !384
  br i1 %33, label %40, label %34, !dbg !388

34:                                               ; preds = %27
  %35 = icmp ugt i64 %32, 4611686018427387903, !dbg !389
  br i1 %35, label %36, label %37, !dbg !395

36:                                               ; preds = %34
  tail call void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #10, !dbg !396
  unreachable, !dbg !396

37:                                               ; preds = %34
  %38 = shl nuw i64 %32, 2, !dbg !397
  %39 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %38) #11, !dbg !398
  br label %40

40:                                               ; preds = %37, %27
  %41 = phi ptr [ %39, %37 ], [ null, %27 ], !dbg !404
  %42 = ptrtoint ptr %41 to i64, !dbg !405
  %43 = getelementptr inbounds i32, ptr %41, i64 %23, !dbg !405
  %44 = getelementptr inbounds i32, ptr %41, i64 %32, !dbg !406
  %45 = shl i64 %1, 2, !dbg !407
  tail call void @llvm.memset.p0.i64(ptr align 4 %43, i8 0, i64 %45, i1 false), !dbg !410, !tbaa !37
  %46 = getelementptr i8, ptr %43, i64 %45, !dbg !407
  %47 = icmp eq ptr %6, %20, !dbg !413
  br i1 %47, label %87, label %48, !dbg !434

48:                                               ; preds = %40
  %49 = add i64 %8, -4, !dbg !434
  %50 = sub i64 %49, %21, !dbg !434
  %51 = lshr i64 %50, 2, !dbg !434
  %52 = add nuw nsw i64 %51, 1, !dbg !434
  %53 = icmp ult i64 %50, 60, !dbg !434
  br i1 %53, label %77, label %54, !dbg !434

54:                                               ; preds = %48
  %55 = add i64 %22, %42, !dbg !434
  %56 = sub i64 %8, %55, !dbg !434
  %57 = icmp ult i64 %56, 128, !dbg !434
  br i1 %57, label %77, label %58, !dbg !434

58:                                               ; preds = %54
  %59 = and i64 %52, 9223372036854775800, !dbg !434
  %60 = mul i64 %59, -4, !dbg !434
  %61 = getelementptr i8, ptr %43, i64 %60, !dbg !434
  %62 = mul i64 %59, -4, !dbg !434
  %63 = getelementptr i8, ptr %6, i64 %62, !dbg !434
  %64 = getelementptr i32, ptr %6, i64 -8, !dbg !434
  %65 = getelementptr i32, ptr %43, i64 -8, !dbg !434
  br label %66, !dbg !434

66:                                               ; preds = %66, %58
  %67 = phi i64 [ 0, %58 ], [ %73, %66 ]
  %68 = mul i64 %67, -4, !dbg !434
  %69 = mul i64 %67, -4, !dbg !434
  %70 = getelementptr i8, ptr %64, i64 %69, !dbg !435
  %71 = load <8 x i32>, ptr %70, align 4, !dbg !435, !tbaa !37, !noalias !436
  %72 = getelementptr i8, ptr %65, i64 %68, !dbg !445
  store <8 x i32> %71, ptr %72, align 4, !dbg !445, !tbaa !37, !noalias !436
  %73 = add nuw i64 %67, 8
  %74 = icmp eq i64 %73, %59
  br i1 %74, label %75, label %66, !llvm.loop !446

75:                                               ; preds = %66
  %76 = icmp eq i64 %52, %59, !dbg !434
  br i1 %76, label %87, label %77, !dbg !434

77:                                               ; preds = %54, %48, %75
  %78 = phi ptr [ %43, %54 ], [ %43, %48 ], [ %61, %75 ]
  %79 = phi ptr [ %6, %54 ], [ %6, %48 ], [ %63, %75 ]
  br label %80, !dbg !434

80:                                               ; preds = %77, %80
  %81 = phi ptr [ %85, %80 ], [ %78, %77 ], !dbg !448
  %82 = phi ptr [ %83, %80 ], [ %79, %77 ]
  %83 = getelementptr inbounds i32, ptr %82, i64 -1, !dbg !448
  %84 = load i32, ptr %83, align 4, !dbg !435, !tbaa !37, !noalias !436
  %85 = getelementptr inbounds i32, ptr %81, i64 -1, !dbg !454
  store i32 %84, ptr %85, align 4, !dbg !445, !tbaa !37, !noalias !436
  %86 = icmp eq ptr %83, %20, !dbg !413
  br i1 %86, label %87, label %80, !dbg !434, !llvm.loop !456

87:                                               ; preds = %80, %75, %40
  %88 = phi ptr [ %43, %40 ], [ %61, %75 ], [ %85, %80 ], !dbg !457
  store ptr %88, ptr %0, align 8, !dbg !457, !tbaa !349
  store ptr %46, ptr %5, align 8, !dbg !461, !tbaa !349
  store ptr %44, ptr %3, align 8, !dbg !463, !tbaa !349
  %89 = icmp eq ptr %20, null, !dbg !465
  br i1 %89, label %91, label %90, !dbg !465

90:                                               ; preds = %87
  tail call void @_ZdlPv(ptr noundef nonnull %20) #12, !dbg !468
  br label %91, !dbg !479

91:                                               ; preds = %90, %87, %17
  ret void, !dbg !480
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #2 comdat align 2 !dbg !481 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str) #10, !dbg !482
  unreachable, !dbg !482
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #3 comdat personality ptr @__gxx_personality_v0 !dbg !483 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #13, !dbg !485
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !486

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #10, !dbg !485
  unreachable, !dbg !485

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !487
  tail call void @__cxa_free_exception(ptr %2) #13, !dbg !485
  resume { ptr, i32 } %5, !dbg !485
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #1 comdat align 2 !dbg !488 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !489
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !490, !tbaa !491
  ret void, !dbg !493
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #4

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #5

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() local_unnamed_addr #3 comdat !dbg !494 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #13, !dbg !495
  tail call void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %1) #13, !dbg !496
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt20bad_array_new_length, ptr nonnull @_ZNSt20bad_array_new_lengthD1Ev) #10, !dbg !495
  unreachable, !dbg !495
}

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #4

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #4

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #6

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #7

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #9

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { noreturn }
attributes #11 = { builtin allocsize(0) }
attributes #12 = { builtin nounwind }
attributes #13 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s13_numeric_reduce.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "num_accumulate", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!14 = distinct !DILocation(line: 6, column: 28, scope: !8)
!15 = !{!16, !17, i64 0}
!16 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !17, i64 0, !17, i64 8, !20, i64 16}
!17 = !{!"any pointer", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !21, i64 0}
!21 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !17, i64 0}
!22 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = distinct !DILocation(line: 6, column: 39, scope: !8)
!25 = !{!16, !17, i64 8}
!26 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !29)
!27 = distinct !DISubprogram(name: "operator==<const int *>", scope: !28, file: !28, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!29 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "operator!=<const int *>", scope: !28, file: !28, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = distinct !DILocation(line: 28, column: 18, scope: !32, inlinedAt: !34)
!32 = distinct !DISubprogram(name: "accumulate<std::__1::__wrap_iter<const int *>, long>", scope: !33, file: !33, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/accumulate.h", directory: "")
!34 = distinct !DILocation(line: 6, column: 10, scope: !8)
!35 = !DILocation(line: 28, column: 3, scope: !32, inlinedAt: !34)
!36 = !DILocation(line: 32, column: 23, scope: !32, inlinedAt: !34)
!37 = !{!38, !38, i64 0}
!38 = !{!"int", !18, i64 0}
!39 = !DILocation(line: 32, column: 21, scope: !32, inlinedAt: !34)
!40 = distinct !{!40, !35, !41, !42, !43, !44}
!41 = !DILocation(line: 32, column: 24, scope: !32, inlinedAt: !34)
!42 = !{!"llvm.loop.mustprogress"}
!43 = !{!"llvm.loop.isvectorized", i32 1}
!44 = !{!"llvm.loop.unroll.runtime.disable"}
!45 = !DILocation(line: 53, column: 5, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "operator++", scope: !28, file: !28, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = distinct !DILocation(line: 28, column: 29, scope: !32, inlinedAt: !34)
!48 = distinct !{!48, !35, !41, !42, !44, !43}
!49 = !DILocation(line: 6, column: 3, scope: !8)
!50 = distinct !DISubprogram(name: "num_reduce", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = !DILocation(line: 1375, column: 28, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 10, column: 24, scope: !50)
!54 = !{!55, !17, i64 0}
!55 = !{!"_ZTSNSt3__16vectorIdNS_9allocatorIdEEEE", !17, i64 0, !17, i64 8, !56, i64 16}
!56 = !{!"_ZTSNSt3__117__compressed_pairIPdNS_9allocatorIdEEEE", !57, i64 0}
!57 = !{!"_ZTSNSt3__122__compressed_pair_elemIPdLi0ELb0EEE", !17, i64 0}
!58 = !DILocation(line: 1387, column: 28, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = distinct !DILocation(line: 10, column: 35, scope: !50)
!61 = !{!55, !17, i64 8}
!62 = !DILocation(line: 109, column: 21, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "operator==<const double *>", scope: !28, file: !28, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 133, column: 16, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "operator!=<const double *>", scope: !28, file: !28, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = distinct !DILocation(line: 31, column: 18, scope: !67, inlinedAt: !69)
!67 = distinct !DISubprogram(name: "reduce<std::__1::__wrap_iter<const double *>, double, std::__1::plus<void> >", scope: !68, file: !68, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/reduce.h", directory: "")
!69 = distinct !DILocation(line: 39, column: 10, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "reduce<std::__1::__wrap_iter<const double *>, double>", scope: !68, file: !68, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = distinct !DILocation(line: 10, column: 10, scope: !50)
!72 = !DILocation(line: 31, column: 3, scope: !67, inlinedAt: !69)
!73 = !DILocation(line: 56, column: 37, scope: !74, inlinedAt: !76)
!74 = distinct !DISubprogram(name: "operator()<double, const double &>", scope: !75, file: !75, line: 53, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/operations.h", directory: "")
!76 = distinct !DILocation(line: 32, column: 14, scope: !67, inlinedAt: !69)
!77 = !{!78, !78, i64 0}
!78 = !{!"double", !18, i64 0}
!79 = !DILocation(line: 56, column: 35, scope: !74, inlinedAt: !76)
!80 = !DILocation(line: 53, column: 5, scope: !81, inlinedAt: !82)
!81 = distinct !DISubprogram(name: "operator++", scope: !28, file: !28, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!82 = distinct !DILocation(line: 31, column: 29, scope: !67, inlinedAt: !69)
!83 = distinct !{!83, !72, !84, !42}
!84 = !DILocation(line: 32, column: 45, scope: !67, inlinedAt: !69)
!85 = !DILocation(line: 10, column: 3, scope: !50)
!86 = distinct !DISubprogram(name: "num_dot", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = !DILocation(line: 1375, column: 28, scope: !88, inlinedAt: !89)
!88 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = distinct !DILocation(line: 14, column: 34, scope: !86)
!90 = !{!91, !17, i64 0}
!91 = !{!"_ZTSNSt3__16vectorIfNS_9allocatorIfEEEE", !17, i64 0, !17, i64 8, !92, i64 16}
!92 = !{!"_ZTSNSt3__117__compressed_pairIPfNS_9allocatorIfEEEE", !93, i64 0}
!93 = !{!"_ZTSNSt3__122__compressed_pair_elemIPfLi0ELb0EEE", !17, i64 0}
!94 = !DILocation(line: 1387, column: 28, scope: !95, inlinedAt: !96)
!95 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = distinct !DILocation(line: 14, column: 45, scope: !86)
!97 = !{!91, !17, i64 8}
!98 = !DILocation(line: 109, column: 21, scope: !99, inlinedAt: !100)
!99 = distinct !DISubprogram(name: "operator==<const float *>", scope: !28, file: !28, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = distinct !DILocation(line: 133, column: 16, scope: !101, inlinedAt: !102)
!101 = distinct !DISubprogram(name: "operator!=<const float *>", scope: !28, file: !28, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = distinct !DILocation(line: 43, column: 19, scope: !103, inlinedAt: !105)
!103 = distinct !DISubprogram(name: "transform_reduce<std::__1::__wrap_iter<const float *>, std::__1::__wrap_iter<const float *>, float, std::__1::plus<void>, std::__1::multiplies<void> >", scope: !104, file: !104, line: 36, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/transform_reduce.h", directory: "")
!105 = distinct !DILocation(line: 51, column: 10, scope: !106, inlinedAt: !107)
!106 = distinct !DISubprogram(name: "transform_reduce<std::__1::__wrap_iter<const float *>, std::__1::__wrap_iter<const float *>, float>", scope: !104, file: !104, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = distinct !DILocation(line: 14, column: 10, scope: !86)
!108 = !DILocation(line: 43, column: 3, scope: !103, inlinedAt: !105)
!109 = !DILocation(line: 1375, column: 28, scope: !88, inlinedAt: !110)
!110 = distinct !DILocation(line: 14, column: 54, scope: !86)
!111 = !DILocation(line: 108, column: 12, scope: !112, inlinedAt: !113)
!112 = distinct !DISubprogram(name: "operator()<const float &, const float &>", scope: !75, file: !75, line: 105, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!113 = distinct !DILocation(line: 44, column: 38, scope: !103, inlinedAt: !105)
!114 = !{!115, !115, i64 0}
!115 = !{!"float", !18, i64 0}
!116 = !DILocation(line: 108, column: 37, scope: !112, inlinedAt: !113)
!117 = !DILocation(line: 108, column: 35, scope: !112, inlinedAt: !113)
!118 = !DILocation(line: 56, column: 35, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "operator()<float, float>", scope: !75, file: !75, line: 53, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = distinct !DILocation(line: 44, column: 14, scope: !103, inlinedAt: !105)
!121 = !DILocation(line: 53, column: 5, scope: !122, inlinedAt: !123)
!122 = distinct !DISubprogram(name: "operator++", scope: !28, file: !28, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!123 = distinct !DILocation(line: 43, column: 31, scope: !103, inlinedAt: !105)
!124 = !DILocation(line: 53, column: 5, scope: !122, inlinedAt: !125)
!125 = distinct !DILocation(line: 43, column: 49, scope: !103, inlinedAt: !105)
!126 = distinct !{!126, !108, !127, !42}
!127 = !DILocation(line: 44, column: 64, scope: !103, inlinedAt: !105)
!128 = !DILocation(line: 14, column: 3, scope: !86)
!129 = distinct !DISubprogram(name: "num_sum_squares", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!130 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !131)
!131 = distinct !DILocation(line: 18, column: 34, scope: !129)
!132 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !133)
!133 = distinct !DILocation(line: 18, column: 45, scope: !129)
!134 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !135)
!135 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !136)
!136 = distinct !DILocation(line: 30, column: 18, scope: !137, inlinedAt: !138)
!137 = distinct !DISubprogram(name: "transform_reduce<std::__1::__wrap_iter<const int *>, long, std::__1::plus<void>, (lambda at s13_numeric_reduce.cpp:19:32)>", scope: !104, file: !104, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = distinct !DILocation(line: 18, column: 10, scope: !129)
!139 = !DILocation(line: 30, column: 3, scope: !137, inlinedAt: !138)
!140 = !DILocation(line: 31, column: 41, scope: !137, inlinedAt: !138)
!141 = !DILocation(line: 19, column: 69, scope: !142, inlinedAt: !143)
!142 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!143 = distinct !DILocation(line: 31, column: 37, scope: !137, inlinedAt: !138)
!144 = !DILocation(line: 19, column: 72, scope: !142, inlinedAt: !143)
!145 = !DILocation(line: 56, column: 35, scope: !146, inlinedAt: !147)
!146 = distinct !DISubprogram(name: "operator()<long, long>", scope: !75, file: !75, line: 53, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = distinct !DILocation(line: 31, column: 14, scope: !137, inlinedAt: !138)
!148 = distinct !{!148, !139, !149, !42, !43, !44}
!149 = !DILocation(line: 31, column: 50, scope: !137, inlinedAt: !138)
!150 = !DILocation(line: 53, column: 5, scope: !46, inlinedAt: !151)
!151 = distinct !DILocation(line: 30, column: 29, scope: !137, inlinedAt: !138)
!152 = distinct !{!152, !139, !149, !42, !44, !43}
!153 = !DILocation(line: 18, column: 3, scope: !129)
!154 = distinct !DISubprogram(name: "num_prefix", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!155 = !DILocation(line: 595, column: 41, scope: !156, inlinedAt: !157)
!156 = distinct !DISubprogram(name: "size", scope: !13, file: !13, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!157 = distinct !DILocation(line: 23, column: 17, scope: !154)
!158 = !DILocation(line: 595, column: 56, scope: !156, inlinedAt: !157)
!159 = !DILocation(line: 595, column: 48, scope: !156, inlinedAt: !157)
!160 = !DILocation(line: 595, column: 41, scope: !156, inlinedAt: !161)
!161 = distinct !DILocation(line: 1748, column: 20, scope: !162, inlinedAt: !163)
!162 = distinct !DISubprogram(name: "resize", scope: !13, file: !13, line: 1747, type: !9, scopeLine: 1747, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!163 = distinct !DILocation(line: 23, column: 7, scope: !154)
!164 = !DILocation(line: 595, column: 56, scope: !156, inlinedAt: !161)
!165 = !DILocation(line: 595, column: 48, scope: !156, inlinedAt: !161)
!166 = !DILocation(line: 1749, column: 12, scope: !162, inlinedAt: !163)
!167 = !DILocation(line: 1749, column: 7, scope: !162, inlinedAt: !163)
!168 = !DILocation(line: 1750, column: 25, scope: !162, inlinedAt: !163)
!169 = !DILocation(line: 1750, column: 11, scope: !162, inlinedAt: !163)
!170 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !171)
!171 = distinct !DILocation(line: 24, column: 26, scope: !154)
!172 = !DILocation(line: 1750, column: 5, scope: !162, inlinedAt: !163)
!173 = !DILocation(line: 1751, column: 17, scope: !162, inlinedAt: !163)
!174 = !DILocation(line: 1751, column: 12, scope: !162, inlinedAt: !163)
!175 = !DILocation(line: 1752, column: 44, scope: !162, inlinedAt: !163)
!176 = !DILocation(line: 927, column: 18, scope: !177, inlinedAt: !178)
!177 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !13, file: !13, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!178 = distinct !DILocation(line: 816, column: 5, scope: !179, inlinedAt: !180)
!179 = distinct !DISubprogram(name: "__destruct_at_end", scope: !13, file: !13, line: 814, type: !9, scopeLine: 814, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!180 = distinct !DILocation(line: 1752, column: 11, scope: !162, inlinedAt: !163)
!181 = !DILocation(line: 1752, column: 5, scope: !162, inlinedAt: !163)
!182 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !183)
!183 = distinct !DILocation(line: 24, column: 38, scope: !154)
!184 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !185)
!185 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !186)
!186 = distinct !DILocation(line: 39, column: 15, scope: !187, inlinedAt: !189)
!187 = distinct !DISubprogram(name: "inclusive_scan<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<int *>, std::__1::plus<void> >", scope: !188, file: !188, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!188 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/inclusive_scan.h", directory: "")
!189 = distinct !DILocation(line: 52, column: 10, scope: !190, inlinedAt: !191)
!190 = distinct !DISubprogram(name: "inclusive_scan<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<int *> >", scope: !188, file: !188, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!191 = distinct !DILocation(line: 24, column: 3, scope: !154)
!192 = !DILocation(line: 39, column: 7, scope: !187, inlinedAt: !189)
!193 = !DILocation(line: 1369, column: 28, scope: !194, inlinedAt: !195)
!194 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!195 = distinct !DILocation(line: 24, column: 49, scope: !154)
!196 = !DILocation(line: 40, column: 67, scope: !187, inlinedAt: !189)
!197 = !DILocation(line: 41, column: 65, scope: !187, inlinedAt: !189)
!198 = !DILocation(line: 53, column: 5, scope: !46, inlinedAt: !199)
!199 = distinct !DILocation(line: 42, column: 9, scope: !187, inlinedAt: !189)
!200 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !201)
!201 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !202)
!202 = distinct !DILocation(line: 42, column: 19, scope: !187, inlinedAt: !189)
!203 = !DILocation(line: 42, column: 9, scope: !187, inlinedAt: !189)
!204 = !DILocation(line: 0, scope: !187, inlinedAt: !189)
!205 = !DILocation(line: 56, column: 37, scope: !206, inlinedAt: !207)
!206 = distinct !DISubprogram(name: "operator()<int &, const int &>", scope: !75, file: !75, line: 53, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!207 = distinct !DILocation(line: 30, column: 17, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "inclusive_scan<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<int *>, int, std::__1::plus<void> >", scope: !188, file: !188, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 43, column: 14, scope: !187, inlinedAt: !189)
!210 = !DILocation(line: 56, column: 35, scope: !206, inlinedAt: !207)
!211 = !DILocation(line: 31, column: 15, scope: !208, inlinedAt: !209)
!212 = !DILocation(line: 53, column: 5, scope: !46, inlinedAt: !213)
!213 = distinct !DILocation(line: 29, column: 29, scope: !208, inlinedAt: !209)
!214 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !215)
!215 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !216)
!216 = distinct !DILocation(line: 29, column: 18, scope: !208, inlinedAt: !209)
!217 = !DILocation(line: 29, column: 3, scope: !208, inlinedAt: !209)
!218 = distinct !{!218, !217, !219, !42}
!219 = !DILocation(line: 32, column: 3, scope: !208, inlinedAt: !209)
!220 = !DILocation(line: 25, column: 1, scope: !154)
!221 = distinct !DISubprogram(name: "num_exclusive", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!222 = !DILocation(line: 595, column: 41, scope: !156, inlinedAt: !223)
!223 = distinct !DILocation(line: 28, column: 17, scope: !221)
!224 = !DILocation(line: 595, column: 56, scope: !156, inlinedAt: !223)
!225 = !DILocation(line: 595, column: 48, scope: !156, inlinedAt: !223)
!226 = !DILocation(line: 595, column: 41, scope: !156, inlinedAt: !227)
!227 = distinct !DILocation(line: 1748, column: 20, scope: !162, inlinedAt: !228)
!228 = distinct !DILocation(line: 28, column: 7, scope: !221)
!229 = !DILocation(line: 595, column: 56, scope: !156, inlinedAt: !227)
!230 = !DILocation(line: 595, column: 48, scope: !156, inlinedAt: !227)
!231 = !DILocation(line: 1749, column: 12, scope: !162, inlinedAt: !228)
!232 = !DILocation(line: 1749, column: 7, scope: !162, inlinedAt: !228)
!233 = !DILocation(line: 1750, column: 25, scope: !162, inlinedAt: !228)
!234 = !DILocation(line: 1750, column: 11, scope: !162, inlinedAt: !228)
!235 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !236)
!236 = distinct !DILocation(line: 29, column: 26, scope: !221)
!237 = !DILocation(line: 1750, column: 5, scope: !162, inlinedAt: !228)
!238 = !DILocation(line: 1751, column: 17, scope: !162, inlinedAt: !228)
!239 = !DILocation(line: 1751, column: 12, scope: !162, inlinedAt: !228)
!240 = !DILocation(line: 1752, column: 44, scope: !162, inlinedAt: !228)
!241 = !DILocation(line: 927, column: 18, scope: !177, inlinedAt: !242)
!242 = distinct !DILocation(line: 816, column: 5, scope: !179, inlinedAt: !243)
!243 = distinct !DILocation(line: 1752, column: 11, scope: !162, inlinedAt: !228)
!244 = !DILocation(line: 1752, column: 5, scope: !162, inlinedAt: !228)
!245 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !246)
!246 = distinct !DILocation(line: 29, column: 38, scope: !221)
!247 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !248)
!248 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !249)
!249 = distinct !DILocation(line: 31, column: 15, scope: !250, inlinedAt: !252)
!250 = distinct !DISubprogram(name: "exclusive_scan<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<int *>, int, std::__1::plus<void> >", scope: !251, file: !251, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!251 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/exclusive_scan.h", directory: "")
!252 = distinct !DILocation(line: 49, column: 10, scope: !253, inlinedAt: !254)
!253 = distinct !DISubprogram(name: "exclusive_scan<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<int *>, int>", scope: !251, file: !251, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!254 = distinct !DILocation(line: 29, column: 3, scope: !221)
!255 = !DILocation(line: 31, column: 7, scope: !250, inlinedAt: !252)
!256 = !DILocation(line: 1369, column: 28, scope: !194, inlinedAt: !257)
!257 = distinct !DILocation(line: 29, column: 49, scope: !221)
!258 = !DILocation(line: 56, column: 37, scope: !206, inlinedAt: !259)
!259 = distinct !DILocation(line: 32, column: 15, scope: !250, inlinedAt: !252)
!260 = !DILocation(line: 34, column: 17, scope: !250, inlinedAt: !252)
!261 = !DILocation(line: 53, column: 5, scope: !46, inlinedAt: !262)
!262 = distinct !DILocation(line: 36, column: 7, scope: !250, inlinedAt: !252)
!263 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !264)
!264 = distinct !DILocation(line: 37, column: 19, scope: !250, inlinedAt: !252)
!265 = !DILocation(line: 37, column: 11, scope: !250, inlinedAt: !252)
!266 = !DILocation(line: 53, column: 5, scope: !267, inlinedAt: !268)
!267 = distinct !DISubprogram(name: "operator++", scope: !28, file: !28, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!268 = distinct !DILocation(line: 35, column: 7, scope: !250, inlinedAt: !252)
!269 = !DILocation(line: 56, column: 37, scope: !206, inlinedAt: !270)
!270 = distinct !DILocation(line: 40, column: 16, scope: !250, inlinedAt: !252)
!271 = !DILocation(line: 56, column: 35, scope: !206, inlinedAt: !270)
!272 = distinct !{!272, !273, !274, !42}
!273 = !DILocation(line: 33, column: 5, scope: !250, inlinedAt: !252)
!274 = !DILocation(line: 41, column: 5, scope: !250, inlinedAt: !252)
!275 = !DILocation(line: 30, column: 1, scope: !221)
!276 = distinct !DISubprogram(name: "num_adjacent_diff", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!277 = !DILocation(line: 595, column: 41, scope: !156, inlinedAt: !278)
!278 = distinct !DILocation(line: 33, column: 17, scope: !276)
!279 = !DILocation(line: 595, column: 56, scope: !156, inlinedAt: !278)
!280 = !DILocation(line: 595, column: 48, scope: !156, inlinedAt: !278)
!281 = !DILocation(line: 595, column: 41, scope: !156, inlinedAt: !282)
!282 = distinct !DILocation(line: 1748, column: 20, scope: !162, inlinedAt: !283)
!283 = distinct !DILocation(line: 33, column: 7, scope: !276)
!284 = !DILocation(line: 595, column: 56, scope: !156, inlinedAt: !282)
!285 = !DILocation(line: 595, column: 48, scope: !156, inlinedAt: !282)
!286 = !DILocation(line: 1749, column: 12, scope: !162, inlinedAt: !283)
!287 = !DILocation(line: 1749, column: 7, scope: !162, inlinedAt: !283)
!288 = !DILocation(line: 1750, column: 25, scope: !162, inlinedAt: !283)
!289 = !DILocation(line: 1750, column: 11, scope: !162, inlinedAt: !283)
!290 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !291)
!291 = distinct !DILocation(line: 34, column: 31, scope: !276)
!292 = !DILocation(line: 1750, column: 5, scope: !162, inlinedAt: !283)
!293 = !DILocation(line: 1751, column: 17, scope: !162, inlinedAt: !283)
!294 = !DILocation(line: 1751, column: 12, scope: !162, inlinedAt: !283)
!295 = !DILocation(line: 1752, column: 44, scope: !162, inlinedAt: !283)
!296 = !DILocation(line: 927, column: 18, scope: !177, inlinedAt: !297)
!297 = distinct !DILocation(line: 816, column: 5, scope: !179, inlinedAt: !298)
!298 = distinct !DILocation(line: 1752, column: 11, scope: !162, inlinedAt: !283)
!299 = !DILocation(line: 1752, column: 5, scope: !162, inlinedAt: !283)
!300 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !301)
!301 = distinct !DILocation(line: 34, column: 43, scope: !276)
!302 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !303)
!303 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !304)
!304 = distinct !DILocation(line: 29, column: 15, scope: !305, inlinedAt: !307)
!305 = distinct !DISubprogram(name: "adjacent_difference<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<int *> >", scope: !306, file: !306, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!306 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/adjacent_difference.h", directory: "")
!307 = distinct !DILocation(line: 34, column: 3, scope: !276)
!308 = !DILocation(line: 29, column: 7, scope: !305, inlinedAt: !307)
!309 = !DILocation(line: 1369, column: 28, scope: !194, inlinedAt: !310)
!310 = distinct !DILocation(line: 34, column: 54, scope: !276)
!311 = !DILocation(line: 30, column: 64, scope: !305, inlinedAt: !307)
!312 = !DILocation(line: 31, column: 15, scope: !305, inlinedAt: !307)
!313 = !DILocation(line: 53, column: 5, scope: !46, inlinedAt: !314)
!314 = distinct !DILocation(line: 32, scope: !305, inlinedAt: !307)
!315 = !DILocation(line: 109, column: 21, scope: !27, inlinedAt: !316)
!316 = distinct !DILocation(line: 133, column: 16, scope: !30, inlinedAt: !317)
!317 = distinct !DILocation(line: 32, column: 47, scope: !305, inlinedAt: !307)
!318 = !DILocation(line: 32, column: 5, scope: !305, inlinedAt: !307)
!319 = !DILocation(line: 53, column: 5, scope: !267, inlinedAt: !314)
!320 = !DILocation(line: 33, column: 66, scope: !305, inlinedAt: !307)
!321 = !DILocation(line: 37, column: 25, scope: !305, inlinedAt: !307)
!322 = !DILocation(line: 37, column: 17, scope: !305, inlinedAt: !307)
!323 = distinct !{!323, !318, !324, !42, !43, !44}
!324 = !DILocation(line: 40, column: 5, scope: !305, inlinedAt: !307)
!325 = distinct !{!325, !318, !324, !42, !43}
!326 = !DILocation(line: 35, column: 1, scope: !276)
!327 = distinct !DISubprogram(name: "num_inner_product", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!328 = !DILocation(line: 38, column: 34, scope: !327)
!329 = !DILocation(line: 28, column: 19, scope: !330, inlinedAt: !332)
!330 = distinct !DISubprogram(name: "inner_product<const int *, const int *, int>", scope: !331, file: !331, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!331 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/inner_product.h", directory: "")
!332 = distinct !DILocation(line: 38, column: 10, scope: !327)
!333 = !DILocation(line: 28, column: 3, scope: !330, inlinedAt: !332)
!334 = !DILocation(line: 32, column: 23, scope: !330, inlinedAt: !332)
!335 = !DILocation(line: 32, column: 35, scope: !330, inlinedAt: !332)
!336 = !DILocation(line: 32, column: 33, scope: !330, inlinedAt: !332)
!337 = !DILocation(line: 32, column: 21, scope: !330, inlinedAt: !332)
!338 = distinct !{!338, !333, !339, !42, !43, !44}
!339 = !DILocation(line: 32, column: 36, scope: !330, inlinedAt: !332)
!340 = !DILocation(line: 28, column: 31, scope: !330, inlinedAt: !332)
!341 = !DILocation(line: 28, column: 49, scope: !330, inlinedAt: !332)
!342 = distinct !{!342, !333, !339, !42, !44, !43}
!343 = !DILocation(line: 38, column: 3, scope: !327)
!344 = distinct !DISubprogram(name: "__append", scope: !13, file: !13, line: 1090, type: !9, scopeLine: 1090, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!345 = !DILocation(line: 913, column: 18, scope: !346, inlinedAt: !347)
!346 = distinct !DISubprogram(name: "__end_cap", scope: !13, file: !13, line: 912, type: !9, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!347 = distinct !DILocation(line: 1091, column: 36, scope: !344)
!348 = !DILocation(line: 1091, column: 36, scope: !344)
!349 = !{!17, !17, i64 0}
!350 = !DILocation(line: 1091, column: 56, scope: !344)
!351 = !DILocation(line: 1091, column: 48, scope: !344)
!352 = !DILocation(line: 1091, column: 64, scope: !344)
!353 = !DILocation(line: 1091, column: 7, scope: !344)
!354 = !DILocation(line: 1056, column: 43, scope: !355, inlinedAt: !356)
!355 = distinct !DISubprogram(name: "__construct_at_end", scope: !13, file: !13, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!356 = distinct !DILocation(line: 1092, column: 11, scope: !344)
!357 = !DILocation(line: 1056, column: 3, scope: !355, inlinedAt: !356)
!358 = !DILocation(line: 173, column: 5, scope: !359, inlinedAt: !361)
!359 = distinct !DISubprogram(name: "construct<int>", scope: !360, file: !360, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!360 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!361 = distinct !DILocation(line: 296, column: 9, scope: !362, inlinedAt: !364)
!362 = distinct !DISubprogram(name: "construct<int, void>", scope: !363, file: !363, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!363 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!364 = distinct !DILocation(line: 1057, column: 5, scope: !355, inlinedAt: !356)
!365 = !DILocation(line: 882, column: 19, scope: !366, inlinedAt: !367)
!366 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !13, file: !13, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!367 = distinct !DILocation(line: 1059, column: 1, scope: !355, inlinedAt: !356)
!368 = !DILocation(line: 0, scope: !355, inlinedAt: !356)
!369 = !DILocation(line: 1092, column: 5, scope: !344)
!370 = !DILocation(line: 595, column: 56, scope: !156, inlinedAt: !371)
!371 = distinct !DILocation(line: 1095, column: 65, scope: !344)
!372 = !DILocation(line: 595, column: 48, scope: !156, inlinedAt: !371)
!373 = !DILocation(line: 1095, column: 72, scope: !344)
!374 = !DILocation(line: 1039, column: 18, scope: !375, inlinedAt: !376)
!375 = distinct !DISubprogram(name: "__recommend", scope: !13, file: !13, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!376 = distinct !DILocation(line: 1095, column: 53, scope: !344)
!377 = !DILocation(line: 1039, column: 7, scope: !375, inlinedAt: !376)
!378 = !DILocation(line: 1040, column: 11, scope: !375, inlinedAt: !376)
!379 = !DILocation(line: 598, column: 47, scope: !380, inlinedAt: !381)
!380 = distinct !DISubprogram(name: "capacity", scope: !13, file: !13, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!381 = distinct !DILocation(line: 1041, column: 27, scope: !375, inlinedAt: !376)
!382 = !DILocation(line: 1042, column: 13, scope: !375, inlinedAt: !376)
!383 = !DILocation(line: 1042, column: 7, scope: !375, inlinedAt: !376)
!384 = !DILocation(line: 340, column: 13, scope: !385, inlinedAt: !387)
!385 = distinct !DISubprogram(name: "__split_buffer", scope: !386, file: !386, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!386 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!387 = distinct !DILocation(line: 1095, column: 49, scope: !344)
!388 = !DILocation(line: 340, column: 7, scope: !385, inlinedAt: !387)
!389 = !DILocation(line: 120, column: 13, scope: !390, inlinedAt: !391)
!390 = distinct !DISubprogram(name: "allocate", scope: !360, file: !360, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!391 = distinct !DILocation(line: 55, column: 19, scope: !392, inlinedAt: !394)
!392 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<int> >", scope: !393, file: !393, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!393 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!394 = distinct !DILocation(line: 343, column: 25, scope: !385, inlinedAt: !387)
!395 = !DILocation(line: 120, column: 9, scope: !390, inlinedAt: !391)
!396 = !DILocation(line: 121, column: 7, scope: !390, inlinedAt: !391)
!397 = !DILocation(line: 125, column: 59, scope: !390, inlinedAt: !391)
!398 = !DILocation(line: 271, column: 10, scope: !399, inlinedAt: !401)
!399 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !400, file: !400, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!400 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!401 = distinct !DILocation(line: 295, column: 10, scope: !402, inlinedAt: !403)
!402 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !400, file: !400, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!403 = distinct !DILocation(line: 125, column: 32, scope: !390, inlinedAt: !391)
!404 = !DILocation(line: 0, scope: !385, inlinedAt: !387)
!405 = !DILocation(line: 347, column: 32, scope: !385, inlinedAt: !387)
!406 = !DILocation(line: 348, column: 32, scope: !385, inlinedAt: !387)
!407 = !DILocation(line: 248, column: 3, scope: !408, inlinedAt: !409)
!408 = distinct !DISubprogram(name: "__construct_at_end", scope: !386, file: !386, line: 246, type: !9, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!409 = distinct !DILocation(line: 1096, column: 9, scope: !344)
!410 = !DILocation(line: 173, column: 5, scope: !359, inlinedAt: !411)
!411 = distinct !DILocation(line: 296, column: 9, scope: !362, inlinedAt: !412)
!412 = distinct !DILocation(line: 249, column: 5, scope: !408, inlinedAt: !409)
!413 = !DILocation(line: 238, column: 21, scope: !414, inlinedAt: !416)
!414 = distinct !DISubprogram(name: "operator!=<int *, int *>", scope: !415, file: !415, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!415 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!416 = distinct !DILocation(line: 41, column: 20, scope: !417, inlinedAt: !419)
!417 = distinct !DISubprogram(name: "operator()<std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !418, file: !418, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!418 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move.h", directory: "")
!419 = distinct !DILocation(line: 109, column: 19, scope: !420, inlinedAt: !422)
!420 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, 0>", scope: !421, file: !421, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!421 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!422 = distinct !DILocation(line: 133, column: 10, scope: !423, inlinedAt: !424)
!423 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !421, file: !421, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!424 = distinct !DILocation(line: 112, column: 10, scope: !425, inlinedAt: !426)
!425 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !418, file: !418, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!426 = distinct !DILocation(line: 122, column: 10, scope: !427, inlinedAt: !428)
!427 = distinct !DISubprogram(name: "move<std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *> >", scope: !418, file: !418, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!428 = distinct !DILocation(line: 647, column: 12, scope: !429, inlinedAt: !431)
!429 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<int>, std::__1::reverse_iterator<int *>, std::__1::reverse_iterator<int *>, int, void>", scope: !430, file: !430, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!430 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!431 = distinct !DILocation(line: 990, column: 20, scope: !432, inlinedAt: !433)
!432 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !13, file: !13, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!433 = distinct !DILocation(line: 1097, column: 5, scope: !344)
!434 = !DILocation(line: 41, column: 5, scope: !417, inlinedAt: !419)
!435 = !DILocation(line: 42, column: 19, scope: !417, inlinedAt: !419)
!436 = !{!437, !439, !441, !443}
!437 = distinct !{!437, !438, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_: argument 0"}
!438 = distinct !{!438, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPiEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_"}
!439 = distinct !{!439, !440, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_: argument 0"}
!440 = distinct !{!440, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPiEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_"}
!441 = distinct !{!441, !442, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_: argument 0"}
!442 = distinct !{!442, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPiEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_"}
!443 = distinct !{!443, !444, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_: argument 0"}
!444 = distinct !{!444, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPiEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_"}
!445 = !DILocation(line: 42, column: 17, scope: !417, inlinedAt: !419)
!446 = distinct !{!446, !434, !447, !42, !43, !44}
!447 = !DILocation(line: 45, column: 5, scope: !417, inlinedAt: !419)
!448 = !DILocation(line: 132, column: 13, scope: !449, inlinedAt: !450)
!449 = distinct !DISubprogram(name: "operator*", scope: !415, file: !415, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!450 = distinct !DILocation(line: 119, column: 22, scope: !451, inlinedAt: !453)
!451 = distinct !DISubprogram(name: "__iter_move<std::__1::reverse_iterator<int *> &, 0>", scope: !452, file: !452, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!452 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iterator_operations.h", directory: "")
!453 = distinct !DILocation(line: 42, column: 19, scope: !417, inlinedAt: !419)
!454 = !DILocation(line: 132, column: 13, scope: !449, inlinedAt: !455)
!455 = distinct !DILocation(line: 42, column: 7, scope: !417, inlinedAt: !419)
!456 = distinct !{!456, !434, !447, !42, !43}
!457 = !DILocation(line: 43, column: 7, scope: !458, inlinedAt: !460)
!458 = distinct !DISubprogram(name: "swap<int *>", scope: !459, file: !459, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!459 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!460 = distinct !DILocation(line: 993, column: 3, scope: !432, inlinedAt: !433)
!461 = !DILocation(line: 43, column: 7, scope: !458, inlinedAt: !462)
!462 = distinct !DILocation(line: 994, column: 3, scope: !432, inlinedAt: !433)
!463 = !DILocation(line: 43, column: 7, scope: !458, inlinedAt: !464)
!464 = distinct !DILocation(line: 995, column: 3, scope: !432, inlinedAt: !433)
!465 = !DILocation(line: 354, column: 7, scope: !466, inlinedAt: !467)
!466 = distinct !DISubprogram(name: "~__split_buffer", scope: !386, file: !386, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!467 = distinct !DILocation(line: 1098, column: 3, scope: !344)
!468 = !DILocation(line: 280, column: 3, scope: !469, inlinedAt: !470)
!469 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !400, file: !400, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!470 = distinct !DILocation(line: 302, column: 10, scope: !471, inlinedAt: !472)
!471 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !400, file: !400, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!472 = distinct !DILocation(line: 317, column: 12, scope: !473, inlinedAt: !474)
!473 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !400, file: !400, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!474 = distinct !DILocation(line: 139, column: 7, scope: !475, inlinedAt: !476)
!475 = distinct !DISubprogram(name: "deallocate", scope: !360, file: !360, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!476 = distinct !DILocation(line: 289, column: 9, scope: !477, inlinedAt: !478)
!477 = distinct !DISubprogram(name: "deallocate", scope: !363, file: !363, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!478 = distinct !DILocation(line: 355, column: 5, scope: !466, inlinedAt: !467)
!479 = !DILocation(line: 355, column: 5, scope: !466, inlinedAt: !467)
!480 = !DILocation(line: 1099, column: 1, scope: !344)
!481 = distinct !DISubprogram(name: "__throw_length_error", scope: !13, file: !13, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!482 = !DILocation(line: 940, column: 78, scope: !481)
!483 = distinct !DISubprogram(name: "__throw_length_error", scope: !484, file: !484, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!484 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!485 = !DILocation(line: 241, column: 3, scope: !483)
!486 = !DILocation(line: 241, column: 9, scope: !483)
!487 = !DILocation(line: 245, column: 1, scope: !483)
!488 = distinct !DISubprogram(name: "length_error", scope: !484, file: !484, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!489 = !DILocation(line: 152, column: 66, scope: !488)
!490 = !DILocation(line: 152, column: 83, scope: !488)
!491 = !{!492, !492, i64 0}
!492 = !{!"vtable pointer", !19, i64 0}
!493 = !DILocation(line: 152, column: 84, scope: !488)
!494 = distinct !DISubprogram(name: "__throw_bad_array_new_length", scope: !400, file: !400, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!495 = !DILocation(line: 174, column: 3, scope: !494)
!496 = !DILocation(line: 174, column: 9, scope: !494)
