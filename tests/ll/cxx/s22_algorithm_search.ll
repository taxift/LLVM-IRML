; ModuleID = 's22_algorithm_search.cpp'
source_filename = "s22_algorithm_search.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"struct.std::__1::__less.13" = type { i8 }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef zeroext i1 @_Z17alg_binary_searchRKNSt3__16vectorIiNS_9allocatorIiEEEEi(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = load ptr, ptr %0, align 8, !dbg !11, !tbaa !15
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !22
  %5 = load ptr, ptr %4, align 8, !dbg !22, !tbaa !25
  %6 = icmp eq ptr %5, %3, !dbg !26
  br i1 %6, label %30, label %7, !dbg !37

7:                                                ; preds = %2
  %8 = ptrtoint ptr %3 to i64, !dbg !38
  %9 = ptrtoint ptr %5 to i64, !dbg !38
  %10 = sub i64 %9, %8, !dbg !38
  %11 = ashr exact i64 %10, 2, !dbg !38
  br label %12, !dbg !37

12:                                               ; preds = %12, %7
  %13 = phi ptr [ %3, %7 ], [ %23, %12 ]
  %14 = phi i64 [ %11, %7 ], [ %22, %12 ]
  %15 = lshr i64 %14, 1, !dbg !50
  %16 = getelementptr inbounds i32, ptr %13, i64 %15, !dbg !54
  %17 = load i32, ptr %16, align 4, !dbg !64, !tbaa !71
  %18 = icmp slt i32 %17, %1, !dbg !73
  %19 = getelementptr inbounds i32, ptr %16, i64 1, !dbg !74
  %20 = xor i64 %15, -1, !dbg !74
  %21 = add i64 %14, %20, !dbg !74
  %22 = select i1 %18, i64 %21, i64 %15, !dbg !74
  %23 = select i1 %18, ptr %19, ptr %13, !dbg !74
  %24 = icmp eq i64 %22, 0, !dbg !26
  br i1 %24, label %25, label %12, !dbg !37, !llvm.loop !75

25:                                               ; preds = %12
  %26 = icmp eq ptr %23, %5, !dbg !78
  br i1 %26, label %30, label %27, !dbg !83

27:                                               ; preds = %25
  %28 = load i32, ptr %23, align 4, !dbg !84, !tbaa !71
  %29 = icmp sle i32 %28, %1, !dbg !86
  br label %30

30:                                               ; preds = %2, %25, %27
  %31 = phi i1 [ false, %25 ], [ %29, %27 ], [ false, %2 ], !dbg !87
  ret i1 %31, !dbg !88
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z15alg_lower_upperRKNSt3__16vectorIiNS_9allocatorIiEEEEi(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !89 {
  %3 = load ptr, ptr %0, align 8, !dbg !90, !tbaa !15
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !92
  %5 = load ptr, ptr %4, align 8, !dbg !92, !tbaa !25
  %6 = icmp eq ptr %5, %3, !dbg !94
  %7 = ptrtoint ptr %3 to i64, !dbg !100
  br i1 %6, label %38, label %8, !dbg !101

8:                                                ; preds = %2
  %9 = ptrtoint ptr %5 to i64, !dbg !102
  %10 = sub i64 %9, %7, !dbg !102
  %11 = ashr exact i64 %10, 2, !dbg !102
  br label %12, !dbg !101

12:                                               ; preds = %12, %8
  %13 = phi ptr [ %3, %8 ], [ %23, %12 ]
  %14 = phi i64 [ %11, %8 ], [ %22, %12 ]
  %15 = lshr i64 %14, 1, !dbg !107
  %16 = getelementptr inbounds i32, ptr %13, i64 %15, !dbg !109
  %17 = load i32, ptr %16, align 4, !dbg !114, !tbaa !71
  %18 = icmp slt i32 %17, %1, !dbg !117
  %19 = getelementptr inbounds i32, ptr %16, i64 1, !dbg !118
  %20 = xor i64 %15, -1, !dbg !118
  %21 = add i64 %14, %20, !dbg !118
  %22 = select i1 %18, i64 %21, i64 %15, !dbg !118
  %23 = select i1 %18, ptr %19, ptr %13, !dbg !118
  %24 = icmp eq i64 %22, 0, !dbg !94
  br i1 %24, label %25, label %12, !dbg !101, !llvm.loop !119

25:                                               ; preds = %12, %25
  %26 = phi i64 [ %36, %25 ], [ %11, %12 ]
  %27 = phi ptr [ %35, %25 ], [ %3, %12 ]
  %28 = lshr i64 %26, 1, !dbg !121
  %29 = getelementptr inbounds i32, ptr %27, i64 %28, !dbg !130
  %30 = load i32, ptr %29, align 4, !dbg !139, !tbaa !71
  %31 = icmp sgt i32 %30, %1, !dbg !142
  %32 = getelementptr inbounds i32, ptr %29, i64 1, !dbg !143
  %33 = xor i64 %28, -1, !dbg !143
  %34 = add i64 %26, %33, !dbg !143
  %35 = select i1 %31, ptr %27, ptr %32, !dbg !143
  %36 = select i1 %31, i64 %28, i64 %34, !dbg !143
  %37 = icmp eq i64 %36, 0, !dbg !144
  br i1 %37, label %38, label %25, !dbg !145, !llvm.loop !146

38:                                               ; preds = %25, %2
  %39 = phi ptr [ %3, %2 ], [ %23, %25 ]
  %40 = phi ptr [ %3, %2 ], [ %35, %25 ]
  %41 = ptrtoint ptr %40 to i64, !dbg !148
  %42 = ptrtoint ptr %39 to i64, !dbg !148
  %43 = sub i64 %41, %42, !dbg !148
  %44 = ashr exact i64 %43, 2, !dbg !148
  %45 = mul nsw i64 %44, 1000, !dbg !150
  %46 = sub i64 %42, %7, !dbg !151
  %47 = ashr exact i64 %46, 2, !dbg !151
  %48 = add nsw i64 %45, %47, !dbg !153
  ret i64 %48, !dbg !154
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress uwtable
define dso_local noundef i64 @_Z10alg_uniqueRNSt3__16vectorIiNS_9allocatorIiEEEE(ptr nocapture noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !155 {
  %2 = alloca %"struct.std::__1::__less.13", align 1
  %3 = load ptr, ptr %0, align 8, !dbg !156, !tbaa !15
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !159
  %5 = load ptr, ptr %4, align 8, !dbg !159, !tbaa !25
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %2) #9, !dbg !162
  call void @_ZNSt3__16__sortIRNS_6__lessIiiEEPiEEvT0_S5_T_(ptr noundef %3, ptr noundef %5, ptr noundef nonnull align 1 dereferenceable(1) %2), !dbg !172
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %2) #9, !dbg !173
  %6 = load ptr, ptr %0, align 8, !dbg !174, !tbaa !15
  %7 = load ptr, ptr %4, align 8, !dbg !176, !tbaa !25
  %8 = icmp eq ptr %6, %7, !dbg !178
  br i1 %8, label %35, label %9, !dbg !191

9:                                                ; preds = %1, %13
  %10 = phi ptr [ %11, %13 ], [ %6, %1 ]
  %11 = getelementptr inbounds i32, ptr %10, i64 1, !dbg !192
  %12 = icmp eq ptr %11, %7, !dbg !195
  br i1 %12, label %54, label %13, !dbg !199

13:                                               ; preds = %9
  %14 = load i32, ptr %10, align 4, !dbg !200, !tbaa !71
  %15 = load i32, ptr %11, align 4, !dbg !203, !tbaa !71
  %16 = icmp eq i32 %14, %15, !dbg !204
  br i1 %16, label %17, label %9, !dbg !205, !llvm.loop !206

17:                                               ; preds = %13
  %18 = getelementptr inbounds i32, ptr %10, i64 2, !dbg !208
  %19 = icmp eq ptr %18, %7, !dbg !210
  br i1 %19, label %32, label %20, !dbg !213

20:                                               ; preds = %17, %28
  %21 = phi i32 [ %24, %28 ], [ %14, %17 ], !dbg !214
  %22 = phi ptr [ %30, %28 ], [ %18, %17 ]
  %23 = phi ptr [ %29, %28 ], [ %10, %17 ]
  %24 = load i32, ptr %22, align 4, !dbg !216, !tbaa !71
  %25 = icmp eq i32 %21, %24, !dbg !217
  br i1 %25, label %28, label %26, !dbg !218

26:                                               ; preds = %20
  %27 = getelementptr inbounds i32, ptr %23, i64 1, !dbg !219
  store i32 %24, ptr %27, align 4, !dbg !221, !tbaa !71
  br label %28, !dbg !222

28:                                               ; preds = %26, %20
  %29 = phi ptr [ %23, %20 ], [ %27, %26 ], !dbg !223
  %30 = getelementptr inbounds i32, ptr %22, i64 1, !dbg !208
  %31 = icmp eq ptr %30, %7, !dbg !210
  br i1 %31, label %32, label %20, !dbg !213, !llvm.loop !224

32:                                               ; preds = %28, %17
  %33 = phi ptr [ %10, %17 ], [ %29, %28 ], !dbg !226
  %34 = getelementptr inbounds i32, ptr %33, i64 1, !dbg !227
  br label %35

35:                                               ; preds = %1, %32
  %36 = phi ptr [ %34, %32 ], [ %6, %1 ], !dbg !223
  %37 = ptrtoint ptr %36 to i64, !dbg !229
  %38 = ptrtoint ptr %6 to i64, !dbg !229
  %39 = sub i64 %37, %38, !dbg !229
  %40 = getelementptr inbounds i8, ptr %6, i64 %39, !dbg !234
  %41 = icmp eq ptr %36, %7, !dbg !235
  br i1 %41, label %54, label %42, !dbg !238

42:                                               ; preds = %35
  %43 = ptrtoint ptr %7 to i64, !dbg !239
  %44 = sub i64 %43, %37, !dbg !239
  %45 = getelementptr inbounds i8, ptr %40, i64 %44, !dbg !241
  %46 = ptrtoint ptr %45 to i64, !dbg !242
  %47 = sub i64 %43, %46, !dbg !242
  %48 = icmp eq ptr %7, %45, !dbg !257
  br i1 %48, label %51, label %49, !dbg !261

49:                                               ; preds = %42
  call void @llvm.memmove.p0.p0.i64(ptr align 4 %40, ptr align 4 %45, i64 %47, i1 false), !dbg !262
  %50 = load ptr, ptr %0, align 8, !dbg !263, !tbaa !15
  br label %51, !dbg !266

51:                                               ; preds = %49, %42
  %52 = phi ptr [ %50, %49 ], [ %6, %42 ], !dbg !263
  %53 = getelementptr inbounds i8, ptr %40, i64 %47, !dbg !267
  store ptr %53, ptr %4, align 8, !dbg !268, !tbaa !25
  br label %54, !dbg !273

54:                                               ; preds = %9, %35, %51
  %55 = phi ptr [ %6, %35 ], [ %52, %51 ], [ %6, %9 ], !dbg !263
  %56 = phi ptr [ %7, %35 ], [ %53, %51 ], [ %7, %9 ], !dbg !274
  %57 = ptrtoint ptr %56 to i64, !dbg !275
  %58 = ptrtoint ptr %55 to i64, !dbg !275
  %59 = sub i64 %57, %58, !dbg !275
  %60 = ashr exact i64 %59, 2, !dbg !275
  ret i64 %60, !dbg !276
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z10alg_rotateRNSt3__16vectorIiNS_9allocatorIiEEEEm(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i64 noundef %1) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !277 {
  %3 = load ptr, ptr %0, align 8, !dbg !278, !tbaa !15
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !281
  %5 = load ptr, ptr %4, align 8, !dbg !281, !tbaa !25
  %6 = icmp eq ptr %3, %5, !dbg !282
  br i1 %6, label %161, label %7, !dbg !283

7:                                                ; preds = %2
  %8 = ptrtoint ptr %5 to i64, !dbg !284
  %9 = ptrtoint ptr %3 to i64, !dbg !284
  %10 = sub i64 %8, %9, !dbg !284
  %11 = ashr exact i64 %10, 2, !dbg !284
  %12 = urem i64 %1, %11, !dbg !286
  %13 = getelementptr inbounds i32, ptr %3, i64 %12, !dbg !287
  %14 = icmp eq i64 %12, 0, !dbg !292
  %15 = icmp eq ptr %13, %5
  %16 = or i1 %14, %15, !dbg !299
  br i1 %16, label %161, label %17, !dbg !299

17:                                               ; preds = %7
  %18 = icmp eq i64 %12, 1, !dbg !300
  br i1 %18, label %19, label %24, !dbg !304

19:                                               ; preds = %17
  %20 = load i32, ptr %3, align 4, !dbg !305, !tbaa !71
  %21 = ptrtoint ptr %13 to i64, !dbg !308
  %22 = sub i64 %8, %21, !dbg !308
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 4 %3, ptr nonnull align 4 %13, i64 %22, i1 false), !dbg !317
  %23 = getelementptr inbounds i8, ptr %3, i64 %22, !dbg !319
  store i32 %20, ptr %23, align 4, !dbg !320, !tbaa !71
  br label %161, !dbg !321

24:                                               ; preds = %17
  %25 = getelementptr inbounds i32, ptr %13, i64 1, !dbg !322
  %26 = icmp eq ptr %25, %5, !dbg !332
  br i1 %26, label %27, label %38, !dbg !334

27:                                               ; preds = %24
  %28 = getelementptr inbounds i32, ptr %5, i64 -1, !dbg !335
  %29 = load i32, ptr %28, align 4, !dbg !346, !tbaa !71
  %30 = icmp eq ptr %28, %3, !dbg !347
  br i1 %30, label %37, label %31, !dbg !360

31:                                               ; preds = %27
  %32 = ptrtoint ptr %28 to i64, !dbg !361
  %33 = sub i64 %32, %9, !dbg !361
  %34 = ashr exact i64 %33, 2, !dbg !361
  %35 = sub nsw i64 0, %34, !dbg !362
  %36 = getelementptr inbounds i32, ptr %5, i64 %35, !dbg !362
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 4 %36, ptr align 4 %3, i64 %33, i1 false), !dbg !363
  br label %37, !dbg !364

37:                                               ; preds = %31, %27
  store i32 %29, ptr %3, align 4, !dbg !365, !tbaa !71
  br label %161, !dbg !366

38:                                               ; preds = %24
  %39 = ptrtoint ptr %13 to i64, !dbg !367
  %40 = shl nsw i64 %12, 2, !dbg !367
  %41 = sub i64 %8, %39, !dbg !372
  %42 = ashr exact i64 %41, 2, !dbg !372
  %43 = icmp eq i64 %12, %42, !dbg !380
  br i1 %43, label %44, label %54, !dbg !381

44:                                               ; preds = %38, %44
  %45 = phi ptr [ %49, %44 ], [ %3, %38 ]
  %46 = phi ptr [ %50, %44 ], [ %13, %38 ]
  %47 = load i32, ptr %45, align 4, !dbg !382, !tbaa !71
  %48 = load i32, ptr %46, align 4, !dbg !394, !tbaa !71
  store i32 %48, ptr %45, align 4, !dbg !395, !tbaa !71
  store i32 %47, ptr %46, align 4, !dbg !396, !tbaa !71
  %49 = getelementptr inbounds i32, ptr %45, i64 1, !dbg !397
  %50 = getelementptr inbounds i32, ptr %46, i64 1, !dbg !399
  %51 = icmp ne ptr %49, %13, !dbg !401
  %52 = icmp ne ptr %50, %5
  %53 = select i1 %51, i1 %52, i1 false, !dbg !404
  br i1 %53, label %44, label %161, !dbg !404, !llvm.loop !405

54:                                               ; preds = %38, %54
  %55 = phi i64 [ %57, %54 ], [ %42, %38 ]
  %56 = phi i64 [ %55, %54 ], [ %12, %38 ]
  %57 = srem i64 %56, %55, !dbg !408
  %58 = icmp eq i64 %57, 0, !dbg !411
  br i1 %58, label %59, label %54, !dbg !412, !llvm.loop !413

59:                                               ; preds = %54
  %60 = getelementptr inbounds i32, ptr %3, i64 %55, !dbg !416
  %61 = add i64 %55, 4611686018427387903, !dbg !419
  %62 = and i64 %61, 4611686018427387903, !dbg !419
  %63 = and i64 %55, 3, !dbg !419
  %64 = icmp eq i64 %63, 0, !dbg !419
  br i1 %64, label %87, label %65, !dbg !419

65:                                               ; preds = %59, %84
  %66 = phi ptr [ %68, %84 ], [ %60, %59 ]
  %67 = phi i64 [ %85, %84 ], [ 0, %59 ]
  %68 = getelementptr inbounds i32, ptr %66, i64 -1, !dbg !420
  %69 = load i32, ptr %68, align 4, !dbg !423, !tbaa !71
  %70 = getelementptr inbounds i8, ptr %68, i64 %40, !dbg !424
  br label %71, !dbg !427

71:                                               ; preds = %71, %65
  %72 = phi ptr [ %68, %65 ], [ %73, %71 ], !dbg !428
  %73 = phi ptr [ %70, %65 ], [ %82, %71 ], !dbg !428
  %74 = load i32, ptr %73, align 4, !dbg !429, !tbaa !71
  store i32 %74, ptr %72, align 4, !dbg !430, !tbaa !71
  %75 = ptrtoint ptr %73 to i64, !dbg !431
  %76 = sub i64 %8, %75, !dbg !432
  %77 = ashr exact i64 %76, 2, !dbg !432
  %78 = icmp slt i64 %12, %77, !dbg !437
  %79 = getelementptr inbounds i32, ptr %73, i64 %12, !dbg !438
  %80 = sub nsw i64 %12, %77, !dbg !438
  %81 = getelementptr inbounds i32, ptr %3, i64 %80, !dbg !438
  %82 = select i1 %78, ptr %79, ptr %81, !dbg !438
  %83 = icmp eq ptr %82, %68, !dbg !439
  br i1 %83, label %84, label %71, !dbg !442, !llvm.loop !443

84:                                               ; preds = %71
  store i32 %69, ptr %73, align 4, !dbg !445, !tbaa !71
  %85 = add i64 %67, 1, !dbg !419
  %86 = icmp eq i64 %85, %63, !dbg !419
  br i1 %86, label %87, label %65, !dbg !419, !llvm.loop !446

87:                                               ; preds = %84, %59
  %88 = phi ptr [ %60, %59 ], [ %68, %84 ]
  %89 = icmp ult i64 %62, 3, !dbg !419
  br i1 %89, label %161, label %90, !dbg !419

90:                                               ; preds = %87, %159
  %91 = phi ptr [ %143, %159 ], [ %88, %87 ]
  %92 = getelementptr inbounds i32, ptr %91, i64 -1, !dbg !420
  %93 = load i32, ptr %92, align 4, !dbg !423, !tbaa !71
  %94 = getelementptr inbounds i8, ptr %92, i64 %40, !dbg !424
  br label %95, !dbg !427

95:                                               ; preds = %95, %90
  %96 = phi ptr [ %92, %90 ], [ %97, %95 ], !dbg !428
  %97 = phi ptr [ %94, %90 ], [ %106, %95 ], !dbg !428
  %98 = load i32, ptr %97, align 4, !dbg !429, !tbaa !71
  store i32 %98, ptr %96, align 4, !dbg !430, !tbaa !71
  %99 = ptrtoint ptr %97 to i64, !dbg !431
  %100 = sub i64 %8, %99, !dbg !432
  %101 = ashr exact i64 %100, 2, !dbg !432
  %102 = icmp slt i64 %12, %101, !dbg !437
  %103 = getelementptr inbounds i32, ptr %97, i64 %12, !dbg !438
  %104 = sub nsw i64 %12, %101, !dbg !438
  %105 = getelementptr inbounds i32, ptr %3, i64 %104, !dbg !438
  %106 = select i1 %102, ptr %103, ptr %105, !dbg !438
  %107 = icmp eq ptr %106, %92, !dbg !439
  br i1 %107, label %108, label %95, !dbg !442, !llvm.loop !443

108:                                              ; preds = %95
  store i32 %93, ptr %97, align 4, !dbg !445, !tbaa !71
  %109 = getelementptr inbounds i32, ptr %91, i64 -2, !dbg !420
  %110 = load i32, ptr %109, align 4, !dbg !423, !tbaa !71
  %111 = getelementptr inbounds i8, ptr %109, i64 %40, !dbg !424
  br label %112, !dbg !427

112:                                              ; preds = %112, %108
  %113 = phi ptr [ %109, %108 ], [ %114, %112 ], !dbg !428
  %114 = phi ptr [ %111, %108 ], [ %123, %112 ], !dbg !428
  %115 = load i32, ptr %114, align 4, !dbg !429, !tbaa !71
  store i32 %115, ptr %113, align 4, !dbg !430, !tbaa !71
  %116 = ptrtoint ptr %114 to i64, !dbg !431
  %117 = sub i64 %8, %116, !dbg !432
  %118 = ashr exact i64 %117, 2, !dbg !432
  %119 = icmp slt i64 %12, %118, !dbg !437
  %120 = getelementptr inbounds i32, ptr %114, i64 %12, !dbg !438
  %121 = sub nsw i64 %12, %118, !dbg !438
  %122 = getelementptr inbounds i32, ptr %3, i64 %121, !dbg !438
  %123 = select i1 %119, ptr %120, ptr %122, !dbg !438
  %124 = icmp eq ptr %123, %109, !dbg !439
  br i1 %124, label %125, label %112, !dbg !442, !llvm.loop !443

125:                                              ; preds = %112
  store i32 %110, ptr %114, align 4, !dbg !445, !tbaa !71
  %126 = getelementptr inbounds i32, ptr %91, i64 -3, !dbg !420
  %127 = load i32, ptr %126, align 4, !dbg !423, !tbaa !71
  %128 = getelementptr inbounds i8, ptr %126, i64 %40, !dbg !424
  br label %129, !dbg !427

129:                                              ; preds = %129, %125
  %130 = phi ptr [ %126, %125 ], [ %131, %129 ], !dbg !428
  %131 = phi ptr [ %128, %125 ], [ %140, %129 ], !dbg !428
  %132 = load i32, ptr %131, align 4, !dbg !429, !tbaa !71
  store i32 %132, ptr %130, align 4, !dbg !430, !tbaa !71
  %133 = ptrtoint ptr %131 to i64, !dbg !431
  %134 = sub i64 %8, %133, !dbg !432
  %135 = ashr exact i64 %134, 2, !dbg !432
  %136 = icmp slt i64 %12, %135, !dbg !437
  %137 = getelementptr inbounds i32, ptr %131, i64 %12, !dbg !438
  %138 = sub nsw i64 %12, %135, !dbg !438
  %139 = getelementptr inbounds i32, ptr %3, i64 %138, !dbg !438
  %140 = select i1 %136, ptr %137, ptr %139, !dbg !438
  %141 = icmp eq ptr %140, %126, !dbg !439
  br i1 %141, label %142, label %129, !dbg !442, !llvm.loop !443

142:                                              ; preds = %129
  store i32 %127, ptr %131, align 4, !dbg !445, !tbaa !71
  %143 = getelementptr inbounds i32, ptr %91, i64 -4, !dbg !420
  %144 = load i32, ptr %143, align 4, !dbg !423, !tbaa !71
  %145 = getelementptr inbounds i8, ptr %143, i64 %40, !dbg !424
  br label %146, !dbg !427

146:                                              ; preds = %146, %142
  %147 = phi ptr [ %143, %142 ], [ %148, %146 ], !dbg !428
  %148 = phi ptr [ %145, %142 ], [ %157, %146 ], !dbg !428
  %149 = load i32, ptr %148, align 4, !dbg !429, !tbaa !71
  store i32 %149, ptr %147, align 4, !dbg !430, !tbaa !71
  %150 = ptrtoint ptr %148 to i64, !dbg !431
  %151 = sub i64 %8, %150, !dbg !432
  %152 = ashr exact i64 %151, 2, !dbg !432
  %153 = icmp slt i64 %12, %152, !dbg !437
  %154 = getelementptr inbounds i32, ptr %148, i64 %12, !dbg !438
  %155 = sub nsw i64 %12, %152, !dbg !438
  %156 = getelementptr inbounds i32, ptr %3, i64 %155, !dbg !438
  %157 = select i1 %153, ptr %154, ptr %156, !dbg !438
  %158 = icmp eq ptr %157, %143, !dbg !439
  br i1 %158, label %159, label %146, !dbg !442, !llvm.loop !443

159:                                              ; preds = %146
  store i32 %144, ptr %148, align 4, !dbg !445, !tbaa !71
  %160 = icmp eq ptr %143, %3, !dbg !448
  br i1 %160, label %161, label %90, !dbg !419, !llvm.loop !451

161:                                              ; preds = %87, %159, %44, %37, %19, %7, %2
  ret void, !dbg !453
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z8alg_iotaRNSt3__16vectorIiNS_9allocatorIiEEEEi(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !454 {
  %3 = load ptr, ptr %0, align 8, !dbg !455, !tbaa !15
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !457
  %5 = load ptr, ptr %4, align 8, !dbg !457, !tbaa !25
  %6 = icmp eq ptr %3, %5, !dbg !459
  br i1 %6, label %43, label %7, !dbg !465

7:                                                ; preds = %2
  %8 = ptrtoint ptr %5 to i64, !dbg !459
  %9 = ptrtoint ptr %3 to i64, !dbg !457
  %10 = add i64 %8, -4, !dbg !465
  %11 = sub i64 %10, %9, !dbg !465
  %12 = lshr i64 %11, 2, !dbg !465
  %13 = add nuw nsw i64 %12, 1, !dbg !465
  %14 = icmp ult i64 %11, 28, !dbg !465
  br i1 %14, label %34, label %15, !dbg !465

15:                                               ; preds = %7
  %16 = and i64 %13, 9223372036854775800, !dbg !465
  %17 = trunc i64 %16 to i32, !dbg !465
  %18 = add i32 %17, %1, !dbg !465
  %19 = shl i64 %16, 2, !dbg !465
  %20 = getelementptr i8, ptr %3, i64 %19, !dbg !465
  %21 = insertelement <8 x i32> poison, i32 %1, i64 0, !dbg !465
  %22 = shufflevector <8 x i32> %21, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !465
  %23 = add <8 x i32> %22, <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>, !dbg !465
  br label %24, !dbg !465

24:                                               ; preds = %24, %15
  %25 = phi i64 [ 0, %15 ], [ %29, %24 ]
  %26 = phi <8 x i32> [ %23, %15 ], [ %30, %24 ]
  %27 = shl i64 %25, 2, !dbg !465
  %28 = getelementptr i8, ptr %3, i64 %27, !dbg !465
  store <8 x i32> %26, ptr %28, align 4, !dbg !466, !tbaa !71
  %29 = add nuw i64 %25, 8
  %30 = add <8 x i32> %26, <i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8, i32 8>
  %31 = icmp eq i64 %29, %16
  br i1 %31, label %32, label %24, !llvm.loop !467

32:                                               ; preds = %24
  %33 = icmp eq i64 %13, %16, !dbg !465
  br i1 %33, label %43, label %34, !dbg !465

34:                                               ; preds = %7, %32
  %35 = phi i32 [ %1, %7 ], [ %18, %32 ]
  %36 = phi ptr [ %3, %7 ], [ %20, %32 ]
  br label %37, !dbg !465

37:                                               ; preds = %34, %37
  %38 = phi i32 [ %41, %37 ], [ %35, %34 ]
  %39 = phi ptr [ %40, %37 ], [ %36, %34 ]
  store i32 %38, ptr %39, align 4, !dbg !466, !tbaa !71
  %40 = getelementptr inbounds i32, ptr %39, i64 1, !dbg !471
  %41 = add nsw i32 %38, 1, !dbg !473
  %42 = icmp eq ptr %40, %5, !dbg !459
  br i1 %42, label %43, label %37, !dbg !465, !llvm.loop !474

43:                                               ; preds = %37, %32, %2
  ret void, !dbg !475
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z11alg_gcd_lcmll(i64 noundef %0, i64 noundef %1) local_unnamed_addr #5 !dbg !476 {
  %3 = icmp eq i64 %0, -9223372036854775808, !dbg !477
  %4 = sub nsw i64 0, %0, !dbg !477
  %5 = select i1 %3, i64 0, i64 %4, !dbg !477
  %6 = icmp slt i64 %0, 0, !dbg !477
  %7 = select i1 %6, i64 %5, i64 %0, !dbg !477
  %8 = icmp eq i64 %1, -9223372036854775808, !dbg !483
  %9 = sub nsw i64 0, %1, !dbg !483
  %10 = select i1 %8, i64 0, i64 %9, !dbg !483
  %11 = icmp slt i64 %1, 0, !dbg !483
  %12 = select i1 %11, i64 %10, i64 %1, !dbg !483
  %13 = icmp eq i64 %12, 0, !dbg !485
  br i1 %13, label %23, label %14, !dbg !488

14:                                               ; preds = %2, %14
  %15 = phi i64 [ %17, %14 ], [ %12, %2 ]
  %16 = phi i64 [ %15, %14 ], [ %7, %2 ]
  %17 = urem i64 %16, %15, !dbg !489
  %18 = icmp eq i64 %17, 0, !dbg !485
  br i1 %18, label %19, label %14, !dbg !488

19:                                               ; preds = %14
  %20 = icmp eq i64 %0, 0, !dbg !490
  %21 = icmp eq i64 %1, 0
  %22 = or i1 %20, %21, !dbg !493
  br i1 %22, label %37, label %27, !dbg !493

23:                                               ; preds = %2
  %24 = icmp eq i64 %0, 0, !dbg !490
  %25 = icmp eq i64 %1, 0
  %26 = or i1 %24, %25, !dbg !493
  br i1 %26, label %37, label %32, !dbg !493

27:                                               ; preds = %19, %27
  %28 = phi i64 [ %30, %27 ], [ %12, %19 ]
  %29 = phi i64 [ %28, %27 ], [ %7, %19 ]
  %30 = urem i64 %29, %28, !dbg !494
  %31 = icmp eq i64 %30, 0, !dbg !497
  br i1 %31, label %32, label %27, !dbg !498

32:                                               ; preds = %27, %23
  %33 = phi i64 [ %7, %23 ], [ %15, %27 ]
  %34 = phi i64 [ %7, %23 ], [ %28, %27 ]
  %35 = sdiv i64 %7, %34, !dbg !499
  %36 = mul nsw i64 %35, %12, !dbg !500
  br label %37

37:                                               ; preds = %23, %19, %32
  %38 = phi i64 [ %33, %32 ], [ %15, %19 ], [ %7, %23 ]
  %39 = phi i64 [ %36, %32 ], [ 0, %19 ], [ 0, %23 ], !dbg !501
  %40 = add nsw i64 %39, %38, !dbg !502
  ret i64 %40, !dbg !503
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z18alg_pair_swap_moveii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 personality ptr @__gxx_personality_v0 !dbg !504 {
  %3 = mul nsw i32 %1, 10, !dbg !505
  %4 = add nsw i32 %3, %0, !dbg !506
  %5 = add nsw i32 %4, 5, !dbg !507
  ret i32 %5, !dbg !508
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local i64 @_Z10alg_minmaxRKNSt3__16vectorIiNS_9allocatorIiEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !509 {
  %2 = load ptr, ptr %0, align 8, !dbg !510, !tbaa !15
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !512
  %4 = load ptr, ptr %3, align 8, !dbg !512, !tbaa !25
  %5 = icmp eq ptr %2, %4, !dbg !514
  br i1 %5, label %64, label %6, !dbg !523

6:                                                ; preds = %1
  %7 = getelementptr inbounds i32, ptr %2, i64 1, !dbg !524
  %8 = icmp eq ptr %7, %4, !dbg !527
  br i1 %8, label %64, label %9, !dbg !529

9:                                                ; preds = %6
  %10 = load i32, ptr %7, align 4, !dbg !530, !tbaa !71
  %11 = load i32, ptr %2, align 4, !dbg !535, !tbaa !71
  %12 = icmp slt i32 %10, %11, !dbg !536
  %13 = select i1 %12, ptr %7, ptr %2
  %14 = select i1 %12, ptr %2, ptr %7
  %15 = getelementptr inbounds i32, ptr %2, i64 2, !dbg !537
  %16 = icmp eq ptr %15, %4, !dbg !539
  br i1 %16, label %64, label %17, !dbg !542

17:                                               ; preds = %9
  %18 = tail call i32 @llvm.smax.i32(i32 %10, i32 %11)
  %19 = tail call i32 @llvm.smin.i32(i32 %10, i32 %11)
  br label %20, !dbg !543

20:                                               ; preds = %57, %17
  %21 = phi i32 [ %58, %57 ], [ %18, %17 ]
  %22 = phi i32 [ %59, %57 ], [ %19, %17 ]
  %23 = phi ptr [ %62, %57 ], [ %15, %17 ]
  %24 = phi ptr [ %61, %57 ], [ %14, %17 ]
  %25 = phi ptr [ %60, %57 ], [ %13, %17 ]
  %26 = phi ptr [ %23, %57 ], [ %2, %17 ]
  %27 = getelementptr inbounds i32, ptr %26, i64 3, !dbg !544
  %28 = icmp eq ptr %27, %4, !dbg !546
  br i1 %28, label %29, label %37, !dbg !543

29:                                               ; preds = %20
  %30 = load i32, ptr %23, align 4, !dbg !548, !tbaa !71
  %31 = load i32, ptr %25, align 4, !dbg !552, !tbaa !71
  %32 = icmp slt i32 %30, %31, !dbg !553
  br i1 %32, label %64, label %33, !dbg !554

33:                                               ; preds = %29
  %34 = load i32, ptr %24, align 4, !dbg !555, !tbaa !71
  %35 = icmp slt i32 %30, %34, !dbg !559
  %36 = select i1 %35, ptr %24, ptr %23, !dbg !560
  br label %64, !dbg !560

37:                                               ; preds = %20
  %38 = load i32, ptr %27, align 4, !dbg !561, !tbaa !71
  %39 = load i32, ptr %23, align 4, !dbg !565, !tbaa !71
  %40 = icmp slt i32 %38, %39, !dbg !566
  br i1 %40, label %41, label %50, !dbg !567

41:                                               ; preds = %37
  %42 = load i32, ptr %25, align 4, !dbg !568, !tbaa !71
  %43 = icmp slt i32 %38, %42, !dbg !572
  %44 = tail call i32 @llvm.smin.i32(i32 %38, i32 %42)
  %45 = select i1 %43, ptr %27, ptr %25, !dbg !573
  %46 = load i32, ptr %24, align 4, !dbg !574, !tbaa !71
  %47 = icmp slt i32 %39, %46, !dbg !578
  %48 = tail call i32 @llvm.smax.i32(i32 %39, i32 %46)
  %49 = select i1 %47, ptr %24, ptr %23, !dbg !579
  br label %57, !dbg !579

50:                                               ; preds = %37
  %51 = icmp slt i32 %39, %22, !dbg !580
  %52 = tail call i32 @llvm.smin.i32(i32 %39, i32 %22)
  %53 = select i1 %51, ptr %23, ptr %25, !dbg !584
  %54 = icmp slt i32 %38, %21, !dbg !585
  %55 = tail call i32 @llvm.smax.i32(i32 %38, i32 %21)
  %56 = select i1 %54, ptr %24, ptr %27, !dbg !589
  br label %57, !dbg !589

57:                                               ; preds = %50, %41
  %58 = phi i32 [ %48, %41 ], [ %55, %50 ]
  %59 = phi i32 [ %44, %41 ], [ %52, %50 ]
  %60 = phi ptr [ %45, %41 ], [ %53, %50 ], !dbg !590
  %61 = phi ptr [ %49, %41 ], [ %56, %50 ], !dbg !590
  %62 = getelementptr inbounds i32, ptr %23, i64 2, !dbg !537
  %63 = icmp eq ptr %62, %4, !dbg !539
  br i1 %63, label %64, label %20, !dbg !542

64:                                               ; preds = %57, %1, %6, %9, %29, %33
  %65 = phi ptr [ %2, %1 ], [ %2, %6 ], [ %23, %29 ], [ %25, %33 ], [ %13, %9 ], [ %60, %57 ], !dbg !590
  %66 = phi ptr [ %2, %1 ], [ %2, %6 ], [ %24, %29 ], [ %36, %33 ], [ %14, %9 ], [ %61, %57 ], !dbg !591
  %67 = load i32, ptr %65, align 4, !dbg !595, !tbaa !71
  %68 = load i32, ptr %66, align 4, !dbg !598, !tbaa !71
  %69 = zext i32 %68 to i64, !dbg !599
  %70 = shl nuw i64 %69, 32, !dbg !599
  %71 = zext i32 %67 to i64, !dbg !599
  %72 = or disjoint i64 %70, %71, !dbg !599
  ret i64 %72, !dbg !599
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #6

declare void @_ZNSt3__16__sortIRNS_6__lessIiiEEPiEEvT0_S5_T_(ptr noundef, ptr noundef, ptr noundef nonnull align 1 dereferenceable(1)) local_unnamed_addr #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s22_algorithm_search.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "alg_binary_search", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!14 = distinct !DILocation(line: 8, column: 31, scope: !8)
!15 = !{!16, !17, i64 0}
!16 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !17, i64 0, !17, i64 8, !20, i64 16}
!17 = !{!"any pointer", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !21, i64 0}
!21 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !17, i64 0}
!22 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!24 = distinct !DILocation(line: 8, column: 42, scope: !8)
!25 = !{!16, !17, i64 8}
!26 = !DILocation(line: 35, column: 16, scope: !27, inlinedAt: !29)
!27 = distinct !DISubprogram(name: "__lower_bound<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<const int *>, int, std::__1::__identity, std::__1::__less<void, void> >", scope: !28, file: !28, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/lower_bound.h", directory: "")
!29 = distinct !DILocation(line: 54, column: 10, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "lower_bound<std::__1::__wrap_iter<const int *>, int, std::__1::__less<void, void> &>", scope: !28, file: !28, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = distinct !DILocation(line: 27, column: 13, scope: !32, inlinedAt: !34)
!32 = distinct !DISubprogram(name: "binary_search<std::__1::__wrap_iter<const int *>, int, std::__1::__less<void, void> >", scope: !33, file: !33, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/binary_search.h", directory: "")
!34 = distinct !DILocation(line: 34, column: 10, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "binary_search<std::__1::__wrap_iter<const int *>, int>", scope: !33, file: !33, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!36 = distinct !DILocation(line: 8, column: 10, scope: !8)
!37 = !DILocation(line: 35, column: 3, scope: !27, inlinedAt: !29)
!38 = !DILocation(line: 189, column: 21, scope: !39, inlinedAt: !41)
!39 = distinct !DISubprogram(name: "operator-<const int *, const int *>", scope: !40, file: !40, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!41 = distinct !DILocation(line: 41, column: 17, scope: !42, inlinedAt: !44)
!42 = distinct !DISubprogram(name: "__distance<std::__1::__wrap_iter<const int *> >", scope: !43, file: !43, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/distance.h", directory: "")
!44 = distinct !DILocation(line: 47, column: 10, scope: !45, inlinedAt: !46)
!45 = distinct !DISubprogram(name: "distance<std::__1::__wrap_iter<const int *> >", scope: !43, file: !43, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = distinct !DILocation(line: 92, column: 12, scope: !47, inlinedAt: !49)
!47 = distinct !DISubprogram(name: "distance<std::__1::__wrap_iter<const int *> >", scope: !48, file: !48, line: 91, type: !9, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iterator_operations.h", directory: "")
!49 = distinct !DILocation(line: 33, column: 16, scope: !27, inlinedAt: !29)
!50 = !DILocation(line: 27, column: 85, scope: !51, inlinedAt: !53)
!51 = distinct !DISubprogram(name: "__half_positive<long, 0>", scope: !52, file: !52, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/half_positive.h", directory: "")
!53 = distinct !DILocation(line: 36, column: 17, scope: !27, inlinedAt: !29)
!54 = !DILocation(line: 77, column: 10, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "operator+=", scope: !40, file: !40, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = distinct !DILocation(line: 58, column: 7, scope: !57, inlinedAt: !59)
!57 = distinct !DISubprogram(name: "__advance<std::__1::__wrap_iter<const int *> >", scope: !58, file: !58, line: 57, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!58 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/advance.h", directory: "")
!59 = distinct !DILocation(line: 71, column: 3, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "advance<std::__1::__wrap_iter<const int *>, long, long, void>", scope: !58, file: !58, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = distinct !DILocation(line: 85, column: 5, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "advance<std::__1::__wrap_iter<const int *>, long>", scope: !48, file: !48, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!63 = distinct !DILocation(line: 38, column: 5, scope: !27, inlinedAt: !29)
!64 = !DILocation(line: 41, column: 12, scope: !65, inlinedAt: !67)
!65 = distinct !DISubprogram(name: "operator()<int, int>", scope: !66, file: !66, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!67 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !70)
!68 = distinct !DISubprogram(name: "__invoke<std::__1::__less<void, void> &, const int &, const int &>", scope: !69, file: !69, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!69 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__type_traits/invoke.h", directory: "")
!70 = distinct !DILocation(line: 39, column: 9, scope: !27, inlinedAt: !29)
!71 = !{!72, !72, i64 0}
!72 = !{!"int", !18, i64 0}
!73 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !67)
!74 = !DILocation(line: 39, column: 9, scope: !27, inlinedAt: !29)
!75 = distinct !{!75, !37, !76, !77}
!76 = !DILocation(line: 45, column: 3, scope: !27, inlinedAt: !29)
!77 = !{!"llvm.loop.mustprogress"}
!78 = !DILocation(line: 109, column: 21, scope: !79, inlinedAt: !80)
!79 = distinct !DISubprogram(name: "operator==<const int *>", scope: !40, file: !40, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!80 = distinct !DILocation(line: 133, column: 16, scope: !81, inlinedAt: !82)
!81 = distinct !DISubprogram(name: "operator!=<const int *>", scope: !40, file: !40, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!82 = distinct !DILocation(line: 28, column: 18, scope: !32, inlinedAt: !34)
!83 = !DILocation(line: 28, column: 28, scope: !32, inlinedAt: !34)
!84 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !85)
!85 = distinct !DILocation(line: 28, column: 32, scope: !32, inlinedAt: !34)
!86 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !85)
!87 = !DILocation(line: 0, scope: !32, inlinedAt: !34)
!88 = !DILocation(line: 8, column: 3, scope: !8)
!89 = distinct !DISubprogram(name: "alg_lower_upper", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !91)
!91 = distinct !DILocation(line: 12, column: 32, scope: !89)
!92 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !93)
!93 = distinct !DILocation(line: 12, column: 43, scope: !89)
!94 = !DILocation(line: 35, column: 16, scope: !27, inlinedAt: !95)
!95 = distinct !DILocation(line: 54, column: 10, scope: !96, inlinedAt: !97)
!96 = distinct !DISubprogram(name: "lower_bound<std::__1::__wrap_iter<const int *>, int, std::__1::__less<void, void> >", scope: !28, file: !28, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = distinct !DILocation(line: 60, column: 10, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "lower_bound<std::__1::__wrap_iter<const int *>, int>", scope: !28, file: !28, line: 59, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = distinct !DILocation(line: 12, column: 13, scope: !89)
!100 = !DILocation(line: 0, scope: !89)
!101 = !DILocation(line: 35, column: 3, scope: !27, inlinedAt: !95)
!102 = !DILocation(line: 189, column: 21, scope: !39, inlinedAt: !103)
!103 = distinct !DILocation(line: 41, column: 17, scope: !42, inlinedAt: !104)
!104 = distinct !DILocation(line: 47, column: 10, scope: !45, inlinedAt: !105)
!105 = distinct !DILocation(line: 92, column: 12, scope: !47, inlinedAt: !106)
!106 = distinct !DILocation(line: 33, column: 16, scope: !27, inlinedAt: !95)
!107 = !DILocation(line: 27, column: 85, scope: !51, inlinedAt: !108)
!108 = distinct !DILocation(line: 36, column: 17, scope: !27, inlinedAt: !95)
!109 = !DILocation(line: 77, column: 10, scope: !55, inlinedAt: !110)
!110 = distinct !DILocation(line: 58, column: 7, scope: !57, inlinedAt: !111)
!111 = distinct !DILocation(line: 71, column: 3, scope: !60, inlinedAt: !112)
!112 = distinct !DILocation(line: 85, column: 5, scope: !62, inlinedAt: !113)
!113 = distinct !DILocation(line: 38, column: 5, scope: !27, inlinedAt: !95)
!114 = !DILocation(line: 41, column: 12, scope: !65, inlinedAt: !115)
!115 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !116)
!116 = distinct !DILocation(line: 39, column: 9, scope: !27, inlinedAt: !95)
!117 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !115)
!118 = !DILocation(line: 39, column: 9, scope: !27, inlinedAt: !95)
!119 = distinct !{!119, !101, !120, !77}
!120 = !DILocation(line: 45, column: 3, scope: !27, inlinedAt: !95)
!121 = !DILocation(line: 27, column: 85, scope: !51, inlinedAt: !122)
!122 = distinct !DILocation(line: 38, column: 23, scope: !123, inlinedAt: !125)
!123 = distinct !DISubprogram(name: "__upper_bound<std::__1::_ClassicAlgPolicy, std::__1::__less<void, void>, std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<const int *>, int, std::__1::__identity>", scope: !124, file: !124, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!124 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/upper_bound.h", directory: "")
!125 = distinct !DILocation(line: 54, column: 10, scope: !126, inlinedAt: !127)
!126 = distinct !DISubprogram(name: "upper_bound<std::__1::__wrap_iter<const int *>, int, std::__1::__less<void, void> >", scope: !124, file: !124, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = distinct !DILocation(line: 61, column: 10, scope: !128, inlinedAt: !129)
!128 = distinct !DISubprogram(name: "upper_bound<std::__1::__wrap_iter<const int *>, int>", scope: !124, file: !124, line: 60, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = distinct !DILocation(line: 13, column: 13, scope: !89)
!130 = !DILocation(line: 77, column: 10, scope: !55, inlinedAt: !131)
!131 = distinct !DILocation(line: 58, column: 7, scope: !57, inlinedAt: !132)
!132 = distinct !DILocation(line: 71, column: 3, scope: !60, inlinedAt: !133)
!133 = distinct !DILocation(line: 35, column: 3, scope: !134, inlinedAt: !136)
!134 = distinct !DISubprogram(name: "next<std::__1::__wrap_iter<const int *>, 0>", scope: !135, file: !135, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!135 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/next.h", directory: "")
!136 = distinct !DILocation(line: 149, column: 12, scope: !137, inlinedAt: !138)
!137 = distinct !DISubprogram(name: "next<std::__1::__wrap_iter<const int *> &>", scope: !48, file: !48, line: 148, type: !9, scopeLine: 148, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = distinct !DILocation(line: 39, column: 23, scope: !123, inlinedAt: !125)
!139 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !140)
!140 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !141)
!141 = distinct !DILocation(line: 40, column: 9, scope: !123, inlinedAt: !125)
!142 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !140)
!143 = !DILocation(line: 40, column: 9, scope: !123, inlinedAt: !125)
!144 = !DILocation(line: 37, column: 16, scope: !123, inlinedAt: !125)
!145 = !DILocation(line: 37, column: 3, scope: !123, inlinedAt: !125)
!146 = distinct !{!146, !145, !147, !77}
!147 = !DILocation(line: 46, column: 3, scope: !123, inlinedAt: !125)
!148 = !DILocation(line: 189, column: 21, scope: !39, inlinedAt: !149)
!149 = distinct !DILocation(line: 14, column: 14, scope: !89)
!150 = !DILocation(line: 14, column: 20, scope: !89)
!151 = !DILocation(line: 189, column: 21, scope: !39, inlinedAt: !152)
!152 = distinct !DILocation(line: 14, column: 33, scope: !89)
!153 = !DILocation(line: 14, column: 27, scope: !89)
!154 = !DILocation(line: 14, column: 3, scope: !89)
!155 = distinct !DISubprogram(name: "alg_unique", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!156 = !DILocation(line: 1369, column: 28, scope: !157, inlinedAt: !158)
!157 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!158 = distinct !DILocation(line: 18, column: 15, scope: !155)
!159 = !DILocation(line: 1381, column: 28, scope: !160, inlinedAt: !161)
!160 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!161 = distinct !DILocation(line: 18, column: 26, scope: !155)
!162 = !DILocation(line: 961, column: 3, scope: !163, inlinedAt: !165)
!163 = distinct !DISubprogram(name: "__sort_dispatch<std::__1::_ClassicAlgPolicy, int, 0>", scope: !164, file: !164, line: 960, type: !9, scopeLine: 960, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!164 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/sort.h", directory: "")
!165 = distinct !DILocation(line: 996, column: 5, scope: !166, inlinedAt: !167)
!166 = distinct !DISubprogram(name: "__sort_impl<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *>, std::__1::__less<void, void> >", scope: !164, file: !164, line: 989, type: !9, scopeLine: 989, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!167 = distinct !DILocation(line: 1004, column: 3, scope: !168, inlinedAt: !169)
!168 = distinct !DISubprogram(name: "sort<std::__1::__wrap_iter<int *>, std::__1::__less<void, void> >", scope: !164, file: !164, line: 1003, type: !9, scopeLine: 1003, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!169 = distinct !DILocation(line: 1010, column: 3, scope: !170, inlinedAt: !171)
!170 = distinct !DISubprogram(name: "sort<std::__1::__wrap_iter<int *> >", scope: !164, file: !164, line: 1009, type: !9, scopeLine: 1009, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!171 = distinct !DILocation(line: 18, column: 3, scope: !155)
!172 = !DILocation(line: 962, column: 3, scope: !163, inlinedAt: !165)
!173 = !DILocation(line: 963, column: 1, scope: !163, inlinedAt: !165)
!174 = !DILocation(line: 1369, column: 28, scope: !157, inlinedAt: !175)
!175 = distinct !DILocation(line: 19, column: 25, scope: !155)
!176 = !DILocation(line: 1381, column: 28, scope: !160, inlinedAt: !177)
!177 = distinct !DILocation(line: 19, column: 36, scope: !155)
!178 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !180)
!179 = distinct !DISubprogram(name: "operator==<int *>", scope: !40, file: !40, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!180 = distinct !DILocation(line: 31, column: 15, scope: !181, inlinedAt: !183)
!181 = distinct !DISubprogram(name: "__adjacent_find<std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__equal_to &>", scope: !182, file: !182, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!182 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/adjacent_find.h", directory: "")
!183 = distinct !DILocation(line: 34, column: 13, scope: !184, inlinedAt: !186)
!184 = distinct !DISubprogram(name: "__unique<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__equal_to &>", scope: !185, file: !185, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!185 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/unique.h", directory: "")
!186 = distinct !DILocation(line: 51, column: 10, scope: !187, inlinedAt: !188)
!187 = distinct !DISubprogram(name: "unique<std::__1::__wrap_iter<int *>, std::__1::__equal_to>", scope: !185, file: !185, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!188 = distinct !DILocation(line: 57, column: 10, scope: !189, inlinedAt: !190)
!189 = distinct !DISubprogram(name: "unique<std::__1::__wrap_iter<int *> >", scope: !185, file: !185, line: 56, type: !9, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!190 = distinct !DILocation(line: 19, column: 11, scope: !155)
!191 = !DILocation(line: 31, column: 7, scope: !181, inlinedAt: !183)
!192 = !DILocation(line: 53, column: 5, scope: !193, inlinedAt: !194)
!193 = distinct !DISubprogram(name: "operator++", scope: !40, file: !40, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!194 = distinct !DILocation(line: 34, column: 10, scope: !181, inlinedAt: !183)
!195 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !196)
!196 = distinct !DILocation(line: 133, column: 16, scope: !197, inlinedAt: !198)
!197 = distinct !DISubprogram(name: "operator!=<int *>", scope: !40, file: !40, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!198 = distinct !DILocation(line: 34, column: 16, scope: !181, inlinedAt: !183)
!199 = !DILocation(line: 34, column: 3, scope: !181, inlinedAt: !183)
!200 = !DILocation(line: 25, column: 12, scope: !201, inlinedAt: !202)
!201 = distinct !DISubprogram(name: "operator()<int, int>", scope: !66, file: !66, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!202 = distinct !DILocation(line: 35, column: 9, scope: !181, inlinedAt: !183)
!203 = !DILocation(line: 25, column: 19, scope: !201, inlinedAt: !202)
!204 = !DILocation(line: 25, column: 16, scope: !201, inlinedAt: !202)
!205 = !DILocation(line: 35, column: 9, scope: !181, inlinedAt: !183)
!206 = distinct !{!206, !199, !207, !77}
!207 = !DILocation(line: 38, column: 3, scope: !181, inlinedAt: !183)
!208 = !DILocation(line: 53, column: 5, scope: !193, inlinedAt: !209)
!209 = distinct !DILocation(line: 39, column: 17, scope: !184, inlinedAt: !186)
!210 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !211)
!211 = distinct !DILocation(line: 133, column: 16, scope: !197, inlinedAt: !212)
!212 = distinct !DILocation(line: 39, column: 23, scope: !184, inlinedAt: !186)
!213 = !DILocation(line: 39, column: 5, scope: !184, inlinedAt: !186)
!214 = !DILocation(line: 25, column: 12, scope: !201, inlinedAt: !215)
!215 = distinct !DILocation(line: 40, column: 12, scope: !184, inlinedAt: !186)
!216 = !DILocation(line: 25, column: 19, scope: !201, inlinedAt: !215)
!217 = !DILocation(line: 25, column: 16, scope: !201, inlinedAt: !215)
!218 = !DILocation(line: 40, column: 11, scope: !184, inlinedAt: !186)
!219 = !DILocation(line: 53, column: 5, scope: !193, inlinedAt: !220)
!220 = distinct !DILocation(line: 41, column: 10, scope: !184, inlinedAt: !186)
!221 = !DILocation(line: 41, column: 20, scope: !184, inlinedAt: !186)
!222 = !DILocation(line: 41, column: 9, scope: !184, inlinedAt: !186)
!223 = !DILocation(line: 0, scope: !184, inlinedAt: !186)
!224 = distinct !{!224, !213, !225, !77}
!225 = !DILocation(line: 41, column: 59, scope: !184, inlinedAt: !186)
!226 = !DILocation(line: 34, column: 11, scope: !184, inlinedAt: !186)
!227 = !DILocation(line: 53, column: 5, scope: !193, inlinedAt: !228)
!228 = distinct !DILocation(line: 42, column: 5, scope: !184, inlinedAt: !186)
!229 = !DILocation(line: 189, column: 21, scope: !230, inlinedAt: !231)
!230 = distinct !DISubprogram(name: "operator-<const int *, int *>", scope: !40, file: !40, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!231 = distinct !DILocation(line: 1540, column: 43, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "erase", scope: !13, file: !13, line: 1538, type: !9, scopeLine: 1538, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!233 = distinct !DILocation(line: 19, column: 5, scope: !155)
!234 = !DILocation(line: 1540, column: 32, scope: !232, inlinedAt: !233)
!235 = !DILocation(line: 109, column: 21, scope: !79, inlinedAt: !236)
!236 = distinct !DILocation(line: 133, column: 16, scope: !81, inlinedAt: !237)
!237 = distinct !DILocation(line: 1541, column: 15, scope: !232, inlinedAt: !233)
!238 = !DILocation(line: 1541, column: 7, scope: !232, inlinedAt: !233)
!239 = !DILocation(line: 189, column: 21, scope: !39, inlinedAt: !240)
!240 = distinct !DILocation(line: 1542, column: 53, scope: !232, inlinedAt: !233)
!241 = !DILocation(line: 1542, column: 43, scope: !232, inlinedAt: !233)
!242 = !DILocation(line: 64, column: 49, scope: !243, inlinedAt: !245)
!243 = distinct !DISubprogram(name: "__copy_trivial_impl<int, int>", scope: !244, file: !244, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!244 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!245 = distinct !DILocation(line: 105, column: 12, scope: !246, inlinedAt: !248)
!246 = distinct !DISubprogram(name: "operator()<int, int, 0>", scope: !247, file: !247, line: 104, type: !9, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!247 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move.h", directory: "")
!248 = distinct !DILocation(line: 109, column: 19, scope: !249, inlinedAt: !250)
!249 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, int *, int *, int *, 0>", scope: !244, file: !244, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!250 = distinct !DILocation(line: 133, column: 10, scope: !251, inlinedAt: !252)
!251 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, int *, int *, int *>", scope: !244, file: !244, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!252 = distinct !DILocation(line: 112, column: 10, scope: !253, inlinedAt: !254)
!253 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, int *, int *, int *>", scope: !247, file: !247, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!254 = distinct !DILocation(line: 122, column: 10, scope: !255, inlinedAt: !256)
!255 = distinct !DISubprogram(name: "move<int *, int *>", scope: !247, file: !247, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!256 = distinct !DILocation(line: 1542, column: 29, scope: !232, inlinedAt: !233)
!257 = !DILocation(line: 211, column: 22, scope: !258, inlinedAt: !260)
!258 = distinct !DISubprogram(name: "__constexpr_memmove<int, int, 0>", scope: !259, file: !259, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!259 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!260 = distinct !DILocation(line: 66, column: 3, scope: !243, inlinedAt: !245)
!261 = !DILocation(line: 211, column: 14, scope: !258, inlinedAt: !260)
!262 = !DILocation(line: 212, column: 5, scope: !258, inlinedAt: !260)
!263 = !DILocation(line: 595, column: 56, scope: !264, inlinedAt: !265)
!264 = distinct !DISubprogram(name: "size", scope: !13, file: !13, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!265 = distinct !DILocation(line: 20, column: 12, scope: !155)
!266 = !DILocation(line: 213, column: 3, scope: !258, inlinedAt: !260)
!267 = !DILocation(line: 68, column: 42, scope: !243, inlinedAt: !245)
!268 = !DILocation(line: 927, column: 18, scope: !269, inlinedAt: !270)
!269 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !13, file: !13, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!270 = distinct !DILocation(line: 816, column: 5, scope: !271, inlinedAt: !272)
!271 = distinct !DISubprogram(name: "__destruct_at_end", scope: !13, file: !13, line: 814, type: !9, scopeLine: 814, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!272 = distinct !DILocation(line: 1542, column: 11, scope: !232, inlinedAt: !233)
!273 = !DILocation(line: 1543, column: 3, scope: !232, inlinedAt: !233)
!274 = !DILocation(line: 595, column: 41, scope: !264, inlinedAt: !265)
!275 = !DILocation(line: 595, column: 48, scope: !264, inlinedAt: !265)
!276 = !DILocation(line: 20, column: 3, scope: !155)
!277 = distinct !DISubprogram(name: "alg_rotate", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!278 = !DILocation(line: 601, column: 18, scope: !279, inlinedAt: !280)
!279 = distinct !DISubprogram(name: "empty", scope: !13, file: !13, line: 600, type: !9, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!280 = distinct !DILocation(line: 24, column: 9, scope: !277)
!281 = !DILocation(line: 601, column: 36, scope: !279, inlinedAt: !280)
!282 = !DILocation(line: 601, column: 27, scope: !279, inlinedAt: !280)
!283 = !DILocation(line: 24, column: 7, scope: !277)
!284 = !DILocation(line: 595, column: 48, scope: !264, inlinedAt: !285)
!285 = distinct !DILocation(line: 25, column: 62, scope: !277)
!286 = !DILocation(line: 25, column: 58, scope: !277)
!287 = !DILocation(line: 77, column: 10, scope: !288, inlinedAt: !289)
!288 = distinct !DISubprogram(name: "operator+=", scope: !40, file: !40, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!289 = distinct !DILocation(line: 73, column: 9, scope: !290, inlinedAt: !291)
!290 = distinct !DISubprogram(name: "operator+", scope: !40, file: !40, line: 71, type: !9, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!291 = distinct !DILocation(line: 25, column: 36, scope: !277)
!292 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !293)
!293 = distinct !DILocation(line: 177, column: 15, scope: !294, inlinedAt: !296)
!294 = distinct !DISubprogram(name: "__rotate<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !295, file: !295, line: 173, type: !9, scopeLine: 173, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!295 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/rotate.h", directory: "")
!296 = distinct !DILocation(line: 191, column: 10, scope: !297, inlinedAt: !298)
!297 = distinct !DISubprogram(name: "rotate<std::__1::__wrap_iter<int *> >", scope: !295, file: !295, line: 190, type: !9, scopeLine: 190, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!298 = distinct !DILocation(line: 25, column: 3, scope: !277)
!299 = !DILocation(line: 177, column: 7, scope: !294, inlinedAt: !296)
!300 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !301)
!301 = distinct !DILocation(line: 162, column: 45, scope: !302, inlinedAt: !303)
!302 = distinct !DISubprogram(name: "__rotate_impl<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *> >", scope: !295, file: !295, line: 155, type: !9, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!303 = distinct !DILocation(line: 183, column: 19, scope: !294, inlinedAt: !296)
!304 = !DILocation(line: 162, column: 9, scope: !302, inlinedAt: !303)
!305 = !DILocation(line: 37, column: 28, scope: !306, inlinedAt: !307)
!306 = distinct !DISubprogram(name: "__rotate_left<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *> >", scope: !295, file: !295, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!307 = distinct !DILocation(line: 163, column: 14, scope: !302, inlinedAt: !303)
!308 = !DILocation(line: 64, column: 49, scope: !243, inlinedAt: !309)
!309 = distinct !DILocation(line: 105, column: 12, scope: !246, inlinedAt: !310)
!310 = distinct !DILocation(line: 109, column: 19, scope: !311, inlinedAt: !312)
!311 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, 0>", scope: !244, file: !244, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!312 = distinct !DILocation(line: 133, column: 10, scope: !313, inlinedAt: !314)
!313 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !244, file: !244, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!314 = distinct !DILocation(line: 112, column: 10, scope: !315, inlinedAt: !316)
!315 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !247, file: !247, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!316 = distinct !DILocation(line: 38, column: 28, scope: !306, inlinedAt: !307)
!317 = !DILocation(line: 212, column: 5, scope: !258, inlinedAt: !318)
!318 = distinct !DILocation(line: 66, column: 3, scope: !243, inlinedAt: !309)
!319 = !DILocation(line: 68, column: 42, scope: !243, inlinedAt: !309)
!320 = !DILocation(line: 39, column: 26, scope: !306, inlinedAt: !307)
!321 = !DILocation(line: 163, column: 7, scope: !302, inlinedAt: !303)
!322 = !DILocation(line: 77, column: 10, scope: !288, inlinedAt: !323)
!323 = distinct !DILocation(line: 58, column: 7, scope: !324, inlinedAt: !325)
!324 = distinct !DISubprogram(name: "__advance<std::__1::__wrap_iter<int *> >", scope: !58, file: !58, line: 57, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!325 = distinct !DILocation(line: 71, column: 3, scope: !326, inlinedAt: !327)
!326 = distinct !DISubprogram(name: "advance<std::__1::__wrap_iter<int *>, long, long, void>", scope: !58, file: !58, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!327 = distinct !DILocation(line: 35, column: 3, scope: !328, inlinedAt: !329)
!328 = distinct !DISubprogram(name: "next<std::__1::__wrap_iter<int *>, 0>", scope: !135, file: !135, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!329 = distinct !DILocation(line: 149, column: 12, scope: !330, inlinedAt: !331)
!330 = distinct !DISubprogram(name: "next<std::__1::__wrap_iter<int *> &>", scope: !48, file: !48, line: 148, type: !9, scopeLine: 148, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!331 = distinct !DILocation(line: 164, column: 9, scope: !302, inlinedAt: !303)
!332 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !333)
!333 = distinct !DILocation(line: 164, column: 46, scope: !302, inlinedAt: !303)
!334 = !DILocation(line: 164, column: 9, scope: !302, inlinedAt: !303)
!335 = !DILocation(line: 77, column: 10, scope: !288, inlinedAt: !336)
!336 = distinct !DILocation(line: 58, column: 7, scope: !324, inlinedAt: !337)
!337 = distinct !DILocation(line: 71, column: 3, scope: !326, inlinedAt: !338)
!338 = distinct !DILocation(line: 34, column: 3, scope: !339, inlinedAt: !341)
!339 = distinct !DISubprogram(name: "prev<std::__1::__wrap_iter<int *>, 0>", scope: !340, file: !340, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!340 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/prev.h", directory: "")
!341 = distinct !DILocation(line: 156, column: 12, scope: !342, inlinedAt: !343)
!342 = distinct !DISubprogram(name: "prev<std::__1::__wrap_iter<int *> &>", scope: !48, file: !48, line: 155, type: !9, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!343 = distinct !DILocation(line: 49, column: 34, scope: !344, inlinedAt: !345)
!344 = distinct !DISubprogram(name: "__rotate_right<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *> >", scope: !295, file: !295, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!345 = distinct !DILocation(line: 165, column: 14, scope: !302, inlinedAt: !303)
!346 = !DILocation(line: 50, column: 34, scope: !344, inlinedAt: !345)
!347 = !DILocation(line: 211, column: 22, scope: !258, inlinedAt: !348)
!348 = distinct !DILocation(line: 77, column: 3, scope: !349, inlinedAt: !350)
!349 = distinct !DISubprogram(name: "__copy_backward_trivial_impl<int, int>", scope: !244, file: !244, line: 73, type: !9, scopeLine: 73, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!350 = distinct !DILocation(line: 114, column: 12, scope: !351, inlinedAt: !353)
!351 = distinct !DISubprogram(name: "operator()<int, int, 0>", scope: !352, file: !352, line: 113, type: !9, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!352 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move_backward.h", directory: "")
!353 = distinct !DILocation(line: 109, column: 19, scope: !354, inlinedAt: !355)
!354 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_backward_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_backward_trivial>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, 0>", scope: !244, file: !244, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!355 = distinct !DILocation(line: 133, column: 10, scope: !356, inlinedAt: !357)
!356 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_backward_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_backward_trivial, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !244, file: !244, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!357 = distinct !DILocation(line: 125, column: 10, scope: !358, inlinedAt: !359)
!358 = distinct !DISubprogram(name: "__move_backward<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !352, file: !352, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!359 = distinct !DILocation(line: 51, column: 34, scope: !344, inlinedAt: !345)
!360 = !DILocation(line: 211, column: 14, scope: !258, inlinedAt: !348)
!361 = !DILocation(line: 74, column: 49, scope: !349, inlinedAt: !350)
!362 = !DILocation(line: 75, column: 12, scope: !349, inlinedAt: !350)
!363 = !DILocation(line: 212, column: 5, scope: !258, inlinedAt: !348)
!364 = !DILocation(line: 213, column: 3, scope: !258, inlinedAt: !348)
!365 = !DILocation(line: 52, column: 32, scope: !344, inlinedAt: !345)
!366 = !DILocation(line: 165, column: 7, scope: !302, inlinedAt: !303)
!367 = !DILocation(line: 189, column: 21, scope: !368, inlinedAt: !369)
!368 = distinct !DISubprogram(name: "operator-<int *, int *>", scope: !40, file: !40, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!369 = distinct !DILocation(line: 102, column: 41, scope: !370, inlinedAt: !371)
!370 = distinct !DISubprogram(name: "__rotate_gcd<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *> >", scope: !295, file: !295, line: 97, type: !9, scopeLine: 97, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!371 = distinct !DILocation(line: 166, column: 12, scope: !302, inlinedAt: !303)
!372 = !DILocation(line: 189, column: 21, scope: !368, inlinedAt: !373)
!373 = distinct !DILocation(line: 41, column: 17, scope: !374, inlinedAt: !375)
!374 = distinct !DISubprogram(name: "__distance<std::__1::__wrap_iter<int *> >", scope: !43, file: !43, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!375 = distinct !DILocation(line: 47, column: 10, scope: !376, inlinedAt: !377)
!376 = distinct !DISubprogram(name: "distance<std::__1::__wrap_iter<int *> >", scope: !43, file: !43, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!377 = distinct !DILocation(line: 92, column: 12, scope: !378, inlinedAt: !379)
!378 = distinct !DISubprogram(name: "distance<std::__1::__wrap_iter<int *> >", scope: !48, file: !48, line: 91, type: !9, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!379 = distinct !DILocation(line: 103, column: 32, scope: !370, inlinedAt: !371)
!380 = !DILocation(line: 104, column: 12, scope: !370, inlinedAt: !371)
!381 = !DILocation(line: 104, column: 7, scope: !370, inlinedAt: !371)
!382 = !DILocation(line: 42, column: 11, scope: !383, inlinedAt: !385)
!383 = distinct !DISubprogram(name: "swap<int>", scope: !384, file: !384, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!384 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!385 = distinct !DILocation(line: 26, column: 3, scope: !386, inlinedAt: !388)
!386 = distinct !DISubprogram(name: "iter_swap<std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !387, file: !387, line: 23, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!387 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iter_swap.h", directory: "")
!388 = distinct !DILocation(line: 137, column: 5, scope: !389, inlinedAt: !390)
!389 = distinct !DISubprogram(name: "iter_swap<std::__1::__wrap_iter<int *> &, std::__1::__wrap_iter<int *> &>", scope: !48, file: !48, line: 136, type: !9, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!390 = distinct !DILocation(line: 31, column: 5, scope: !391, inlinedAt: !393)
!391 = distinct !DISubprogram(name: "__swap_ranges<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !392, file: !392, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!392 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/swap_ranges.h", directory: "")
!393 = distinct !DILocation(line: 105, column: 5, scope: !370, inlinedAt: !371)
!394 = !DILocation(line: 43, column: 9, scope: !383, inlinedAt: !385)
!395 = !DILocation(line: 43, column: 7, scope: !383, inlinedAt: !385)
!396 = !DILocation(line: 44, column: 7, scope: !383, inlinedAt: !385)
!397 = !DILocation(line: 53, column: 5, scope: !193, inlinedAt: !398)
!398 = distinct !DILocation(line: 32, column: 5, scope: !391, inlinedAt: !393)
!399 = !DILocation(line: 53, column: 5, scope: !193, inlinedAt: !400)
!400 = distinct !DILocation(line: 33, column: 5, scope: !391, inlinedAt: !393)
!401 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !402)
!402 = distinct !DILocation(line: 133, column: 16, scope: !197, inlinedAt: !403)
!403 = distinct !DILocation(line: 30, column: 19, scope: !391, inlinedAt: !393)
!404 = !DILocation(line: 30, column: 30, scope: !391, inlinedAt: !393)
!405 = distinct !{!405, !406, !407, !77}
!406 = !DILocation(line: 30, column: 3, scope: !391, inlinedAt: !393)
!407 = !DILocation(line: 34, column: 3, scope: !391, inlinedAt: !393)
!408 = !DILocation(line: 88, column: 25, scope: !409, inlinedAt: !410)
!409 = distinct !DISubprogram(name: "__algo_gcd<long>", scope: !295, file: !295, line: 86, type: !9, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!410 = distinct !DILocation(line: 108, column: 31, scope: !370, inlinedAt: !371)
!411 = !DILocation(line: 91, column: 12, scope: !409, inlinedAt: !410)
!412 = !DILocation(line: 91, column: 3, scope: !409, inlinedAt: !410)
!413 = distinct !{!413, !414, !415, !77}
!414 = !DILocation(line: 87, column: 3, scope: !409, inlinedAt: !410)
!415 = !DILocation(line: 91, column: 15, scope: !409, inlinedAt: !410)
!416 = !DILocation(line: 77, column: 10, scope: !288, inlinedAt: !417)
!417 = distinct !DILocation(line: 73, column: 9, scope: !290, inlinedAt: !418)
!418 = distinct !DILocation(line: 109, column: 44, scope: !370, inlinedAt: !371)
!419 = !DILocation(line: 109, column: 3, scope: !370, inlinedAt: !371)
!420 = !DILocation(line: 63, column: 5, scope: !421, inlinedAt: !422)
!421 = distinct !DISubprogram(name: "operator--", scope: !40, file: !40, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!422 = distinct !DILocation(line: 110, column: 38, scope: !370, inlinedAt: !371)
!423 = !DILocation(line: 110, column: 20, scope: !370, inlinedAt: !371)
!424 = !DILocation(line: 77, column: 10, scope: !288, inlinedAt: !425)
!425 = distinct !DILocation(line: 73, column: 9, scope: !290, inlinedAt: !426)
!426 = distinct !DILocation(line: 112, column: 39, scope: !370, inlinedAt: !371)
!427 = !DILocation(line: 113, column: 5, scope: !370, inlinedAt: !371)
!428 = !DILocation(line: 0, scope: !370, inlinedAt: !371)
!429 = !DILocation(line: 114, column: 35, scope: !370, inlinedAt: !371)
!430 = !DILocation(line: 114, column: 33, scope: !370, inlinedAt: !371)
!431 = !DILocation(line: 115, column: 33, scope: !370, inlinedAt: !371)
!432 = !DILocation(line: 189, column: 21, scope: !368, inlinedAt: !433)
!433 = distinct !DILocation(line: 41, column: 17, scope: !374, inlinedAt: !434)
!434 = distinct !DILocation(line: 47, column: 10, scope: !376, inlinedAt: !435)
!435 = distinct !DILocation(line: 92, column: 12, scope: !378, inlinedAt: !436)
!436 = distinct !DILocation(line: 116, column: 35, scope: !370, inlinedAt: !371)
!437 = !DILocation(line: 117, column: 16, scope: !370, inlinedAt: !371)
!438 = !DILocation(line: 117, column: 11, scope: !370, inlinedAt: !371)
!439 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !440)
!440 = distinct !DILocation(line: 133, column: 16, scope: !197, inlinedAt: !441)
!441 = distinct !DILocation(line: 121, column: 19, scope: !370, inlinedAt: !371)
!442 = !DILocation(line: 121, column: 5, scope: !370, inlinedAt: !371)
!443 = distinct !{!443, !427, !444, !77}
!444 = !DILocation(line: 121, column: 25, scope: !370, inlinedAt: !371)
!445 = !DILocation(line: 122, column: 11, scope: !370, inlinedAt: !371)
!446 = distinct !{!446, !447}
!447 = !{!"llvm.loop.unroll.disable"}
!448 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !449)
!449 = distinct !DILocation(line: 133, column: 16, scope: !197, inlinedAt: !450)
!450 = distinct !DILocation(line: 109, column: 55, scope: !370, inlinedAt: !371)
!451 = distinct !{!451, !419, !452, !77}
!452 = !DILocation(line: 123, column: 3, scope: !370, inlinedAt: !371)
!453 = !DILocation(line: 26, column: 1, scope: !277)
!454 = distinct !DISubprogram(name: "alg_iota", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!455 = !DILocation(line: 1369, column: 28, scope: !157, inlinedAt: !456)
!456 = distinct !DILocation(line: 29, column: 15, scope: !454)
!457 = !DILocation(line: 1381, column: 28, scope: !160, inlinedAt: !458)
!458 = distinct !DILocation(line: 29, column: 26, scope: !454)
!459 = !DILocation(line: 109, column: 21, scope: !179, inlinedAt: !460)
!460 = distinct !DILocation(line: 133, column: 16, scope: !197, inlinedAt: !461)
!461 = distinct !DILocation(line: 24, column: 18, scope: !462, inlinedAt: !464)
!462 = distinct !DISubprogram(name: "iota<std::__1::__wrap_iter<int *>, int>", scope: !463, file: !463, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!463 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/iota.h", directory: "")
!464 = distinct !DILocation(line: 29, column: 3, scope: !454)
!465 = !DILocation(line: 24, column: 3, scope: !462, inlinedAt: !464)
!466 = !DILocation(line: 25, column: 14, scope: !462, inlinedAt: !464)
!467 = distinct !{!467, !465, !468, !77, !469, !470}
!468 = !DILocation(line: 25, column: 16, scope: !462, inlinedAt: !464)
!469 = !{!"llvm.loop.isvectorized", i32 1}
!470 = !{!"llvm.loop.unroll.runtime.disable"}
!471 = !DILocation(line: 53, column: 5, scope: !193, inlinedAt: !472)
!472 = distinct !DILocation(line: 24, column: 29, scope: !462, inlinedAt: !464)
!473 = !DILocation(line: 24, column: 46, scope: !462, inlinedAt: !464)
!474 = distinct !{!474, !465, !468, !77, !470, !469}
!475 = !DILocation(line: 30, column: 1, scope: !454)
!476 = distinct !DISubprogram(name: "alg_gcd_lcm", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!477 = !DILocation(line: 39, column: 9, scope: !478, inlinedAt: !480)
!478 = distinct !DISubprogram(name: "operator()", scope: !479, file: !479, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!479 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/gcd_lcm.h", directory: "")
!480 = distinct !DILocation(line: 66, column: 35, scope: !481, inlinedAt: !482)
!481 = distinct !DISubprogram(name: "gcd<long, long>", scope: !479, file: !479, line: 59, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!482 = distinct !DILocation(line: 33, column: 10, scope: !476)
!483 = !DILocation(line: 39, column: 9, scope: !478, inlinedAt: !484)
!484 = distinct !DILocation(line: 66, column: 80, scope: !481, inlinedAt: !482)
!485 = !DILocation(line: 55, column: 14, scope: !486, inlinedAt: !487)
!486 = distinct !DISubprogram(name: "__gcd<unsigned long>", scope: !479, file: !479, line: 53, type: !9, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!487 = distinct !DILocation(line: 66, column: 7, scope: !481, inlinedAt: !482)
!488 = !DILocation(line: 55, column: 10, scope: !486, inlinedAt: !487)
!489 = !DILocation(line: 55, column: 52, scope: !486, inlinedAt: !487)
!490 = !DILocation(line: 74, column: 11, scope: !491, inlinedAt: !492)
!491 = distinct !DISubprogram(name: "lcm<long, long>", scope: !479, file: !479, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!492 = distinct !DILocation(line: 33, column: 27, scope: !476)
!493 = !DILocation(line: 74, column: 16, scope: !491, inlinedAt: !492)
!494 = !DILocation(line: 55, column: 52, scope: !486, inlinedAt: !495)
!495 = distinct !DILocation(line: 66, column: 7, scope: !481, inlinedAt: !496)
!496 = distinct !DILocation(line: 78, column: 44, scope: !491, inlinedAt: !492)
!497 = !DILocation(line: 55, column: 14, scope: !486, inlinedAt: !495)
!498 = !DILocation(line: 55, column: 10, scope: !486, inlinedAt: !495)
!499 = !DILocation(line: 78, column: 42, scope: !491, inlinedAt: !492)
!500 = !DILocation(line: 81, column: 17, scope: !491, inlinedAt: !492)
!501 = !DILocation(line: 0, scope: !491, inlinedAt: !492)
!502 = !DILocation(line: 33, column: 25, scope: !476)
!503 = !DILocation(line: 33, column: 3, scope: !476)
!504 = distinct !DISubprogram(name: "alg_pair_swap_move", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!505 = !DILocation(line: 40, column: 18, scope: !504)
!506 = !DILocation(line: 40, column: 23, scope: !504)
!507 = !DILocation(line: 40, column: 33, scope: !504)
!508 = !DILocation(line: 41, column: 1, scope: !504)
!509 = distinct !DISubprogram(name: "alg_minmax", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!510 = !DILocation(line: 1375, column: 28, scope: !12, inlinedAt: !511)
!511 = distinct !DILocation(line: 44, column: 41, scope: !509)
!512 = !DILocation(line: 1387, column: 28, scope: !23, inlinedAt: !513)
!513 = distinct !DILocation(line: 44, column: 52, scope: !509)
!514 = !DILocation(line: 109, column: 21, scope: !79, inlinedAt: !515)
!515 = distinct !DILocation(line: 47, column: 15, scope: !516, inlinedAt: !518)
!516 = distinct !DISubprogram(name: "__minmax_element_impl<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<const int *>, std::__1::__identity, std::__1::__less<void, void> >", scope: !517, file: !517, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!517 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/minmax_element.h", directory: "")
!518 = distinct !DILocation(line: 89, column: 10, scope: !519, inlinedAt: !520)
!519 = distinct !DISubprogram(name: "minmax_element<std::__1::__wrap_iter<const int *>, std::__1::__less<void, void> >", scope: !517, file: !517, line: 83, type: !9, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!520 = distinct !DILocation(line: 96, column: 10, scope: !521, inlinedAt: !522)
!521 = distinct !DISubprogram(name: "minmax_element<std::__1::__wrap_iter<const int *> >", scope: !517, file: !517, line: 95, type: !9, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!522 = distinct !DILocation(line: 44, column: 19, scope: !509)
!523 = !DILocation(line: 47, column: 25, scope: !516, inlinedAt: !518)
!524 = !DILocation(line: 53, column: 5, scope: !525, inlinedAt: !526)
!525 = distinct !DISubprogram(name: "operator++", scope: !40, file: !40, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!526 = distinct !DILocation(line: 47, column: 28, scope: !516, inlinedAt: !518)
!527 = !DILocation(line: 109, column: 21, scope: !79, inlinedAt: !528)
!528 = distinct !DILocation(line: 47, column: 38, scope: !516, inlinedAt: !518)
!529 = !DILocation(line: 47, column: 7, scope: !516, inlinedAt: !518)
!530 = !DILocation(line: 41, column: 12, scope: !65, inlinedAt: !531)
!531 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !532)
!532 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !534)
!533 = distinct !DISubprogram(name: "operator()<std::__1::__wrap_iter<const int *> >", scope: !517, file: !517, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!534 = distinct !DILocation(line: 50, column: 7, scope: !516, inlinedAt: !518)
!535 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !531)
!536 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !531)
!537 = !DILocation(line: 53, column: 5, scope: !525, inlinedAt: !538)
!538 = distinct !DILocation(line: 55, column: 10, scope: !516, inlinedAt: !518)
!539 = !DILocation(line: 109, column: 21, scope: !79, inlinedAt: !540)
!540 = distinct !DILocation(line: 133, column: 16, scope: !81, inlinedAt: !541)
!541 = distinct !DILocation(line: 55, column: 20, scope: !516, inlinedAt: !518)
!542 = !DILocation(line: 55, column: 3, scope: !516, inlinedAt: !518)
!543 = !DILocation(line: 57, column: 9, scope: !516, inlinedAt: !518)
!544 = !DILocation(line: 53, column: 5, scope: !525, inlinedAt: !545)
!545 = distinct !DILocation(line: 57, column: 9, scope: !516, inlinedAt: !518)
!546 = !DILocation(line: 109, column: 21, scope: !79, inlinedAt: !547)
!547 = distinct !DILocation(line: 57, column: 19, scope: !516, inlinedAt: !518)
!548 = !DILocation(line: 41, column: 12, scope: !65, inlinedAt: !549)
!549 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !550)
!550 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !551)
!551 = distinct !DILocation(line: 58, column: 11, scope: !516, inlinedAt: !518)
!552 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !549)
!553 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !549)
!554 = !DILocation(line: 58, column: 11, scope: !516, inlinedAt: !518)
!555 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !556)
!556 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !557)
!557 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !558)
!558 = distinct !DILocation(line: 60, column: 17, scope: !516, inlinedAt: !518)
!559 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !556)
!560 = !DILocation(line: 60, column: 16, scope: !516, inlinedAt: !518)
!561 = !DILocation(line: 41, column: 12, scope: !65, inlinedAt: !562)
!562 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !563)
!563 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !564)
!564 = distinct !DILocation(line: 65, column: 9, scope: !516, inlinedAt: !518)
!565 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !562)
!566 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !562)
!567 = !DILocation(line: 65, column: 9, scope: !516, inlinedAt: !518)
!568 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !569)
!569 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !570)
!570 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !571)
!571 = distinct !DILocation(line: 66, column: 11, scope: !516, inlinedAt: !518)
!572 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !569)
!573 = !DILocation(line: 66, column: 11, scope: !516, inlinedAt: !518)
!574 = !DILocation(line: 41, column: 20, scope: !65, inlinedAt: !575)
!575 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !576)
!576 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !577)
!577 = distinct !DILocation(line: 68, column: 12, scope: !516, inlinedAt: !518)
!578 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !575)
!579 = !DILocation(line: 68, column: 11, scope: !516, inlinedAt: !518)
!580 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !581)
!581 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !582)
!582 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !583)
!583 = distinct !DILocation(line: 71, column: 11, scope: !516, inlinedAt: !518)
!584 = !DILocation(line: 71, column: 11, scope: !516, inlinedAt: !518)
!585 = !DILocation(line: 41, column: 18, scope: !65, inlinedAt: !586)
!586 = distinct !DILocation(line: 344, column: 25, scope: !68, inlinedAt: !587)
!587 = distinct !DILocation(line: 37, column: 12, scope: !533, inlinedAt: !588)
!588 = distinct !DILocation(line: 73, column: 12, scope: !516, inlinedAt: !518)
!589 = !DILocation(line: 73, column: 11, scope: !516, inlinedAt: !518)
!590 = !DILocation(line: 0, scope: !516, inlinedAt: !518)
!591 = !DILocation(line: 207, column: 41, scope: !592, inlinedAt: !594)
!592 = distinct !DISubprogram(name: "pair<std::__1::__wrap_iter<const int *> &, std::__1::__wrap_iter<const int *> &, 0>", scope: !593, file: !593, line: 204, type: !9, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!593 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/pair.h", directory: "")
!594 = distinct !DILocation(line: 46, column: 22, scope: !516, inlinedAt: !518)
!595 = !DILocation(line: 178, column: 15, scope: !596, inlinedAt: !597)
!596 = distinct !DISubprogram(name: "pair<true, 0>", scope: !593, file: !593, line: 176, type: !9, scopeLine: 178, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!597 = distinct !DILocation(line: 45, column: 10, scope: !509)
!598 = !DILocation(line: 178, column: 29, scope: !596, inlinedAt: !597)
!599 = !DILocation(line: 46, column: 1, scope: !509)
