; ModuleID = 's03_list_forward_list.cpp'
source_filename = "s03_list_forward_list.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::list" = type { %"class.std::__1::__list_imp" }
%"class.std::__1::__list_imp" = type { %"struct.std::__1::__list_node_base", %"class.std::__1::__compressed_pair" }
%"struct.std::__1::__list_node_base" = type { ptr, ptr }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { i64 }
%"struct.std::__1::__list_node" = type <{ %"struct.std::__1::__list_node_base", %union.anon, [4 x i8] }>
%union.anon = type { i32 }
%"class.std::__1::__list_imp.2" = type { %"struct.std::__1::__list_node_base.3", %"class.std::__1::__compressed_pair.4" }
%"struct.std::__1::__list_node_base.3" = type { ptr, ptr }
%"class.std::__1::__compressed_pair.4" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__list_node.32" = type { %"struct.std::__1::__list_node_base.3", %union.anon.33 }
%union.anon.33 = type { i64 }
%"class.std::__1::forward_list" = type { %"class.std::__1::__forward_list_base" }
%"class.std::__1::__forward_list_base" = type { %"class.std::__1::__compressed_pair.10" }
%"class.std::__1::__compressed_pair.10" = type { %"struct.std::__1::__compressed_pair_elem.11" }
%"struct.std::__1::__compressed_pair_elem.11" = type { %"struct.std::__1::__forward_begin_node" }
%"struct.std::__1::__forward_begin_node" = type { ptr }
%"struct.std::__1::__forward_list_node" = type <{ %"struct.std::__1::__forward_begin_node", %union.anon.28, [4 x i8] }>
%union.anon.28 = type { i32 }
%"struct.std::__1::__list_node_base.20" = type { ptr, ptr }
%"class.std::__1::__list_imp.19" = type { %"struct.std::__1::__list_node_base.20", %"class.std::__1::__compressed_pair.21" }
%"class.std::__1::__compressed_pair.21" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__list_node.36" = type { %"struct.std::__1::__list_node_base.20", %union.anon.37 }
%union.anon.37 = type { double }

$_ZNSt3__110__list_impIiNS_9allocatorIiEEED2Ev = comdat any

$_ZNSt3__14listIiNS_9allocatorIiEEE6uniqueINS_10__equal_toEEEvT_ = comdat any

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z17list_splice_mergei(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %2 = alloca %"class.std::__1::list", align 8
  %3 = alloca %"class.std::__1::list", align 8
  %4 = alloca %"class.std::__1::list", align 8
  %5 = alloca %"class.std::__1::list", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #7, !dbg !11
  store ptr %3, ptr %3, align 8, !dbg !12, !tbaa !20
  %6 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %3, i64 0, i32 1, !dbg !25
  store ptr %3, ptr %6, align 8, !dbg !25, !tbaa !26
  %7 = getelementptr inbounds %"class.std::__1::__list_imp", ptr %3, i64 0, i32 1, !dbg !27
  store i64 0, ptr %7, align 8, !dbg !28, !tbaa !34
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4) #7, !dbg !11
  store ptr %4, ptr %4, align 8, !dbg !37, !tbaa !20
  %8 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %4, i64 0, i32 1, !dbg !41
  store ptr %4, ptr %8, align 8, !dbg !41, !tbaa !26
  %9 = getelementptr inbounds %"class.std::__1::__list_imp", ptr %4, i64 0, i32 1, !dbg !42
  store i64 0, ptr %9, align 8, !dbg !43, !tbaa !34
  %10 = icmp sgt i32 %0, 0, !dbg !46
  br i1 %10, label %11, label %108, !dbg !47

11:                                               ; preds = %1
  %12 = zext nneg i32 %0 to i64, !dbg !46
  br label %83, !dbg !47

13:                                               ; preds = %97
  %14 = load ptr, ptr %6, align 8, !dbg !48, !tbaa !57
  %15 = load ptr, ptr %8, align 8, !dbg !60, !tbaa !57
  %16 = icmp ne ptr %14, %3, !dbg !63
  %17 = icmp ne ptr %15, %4
  %18 = select i1 %16, i1 %17, i1 false, !dbg !68
  br i1 %18, label %19, label %71, !dbg !68

19:                                               ; preds = %13, %61
  %20 = phi i64 [ %62, %61 ], [ %12, %13 ]
  %21 = phi i64 [ %63, %61 ], [ %95, %13 ]
  %22 = phi ptr [ %65, %61 ], [ %14, %13 ]
  %23 = phi ptr [ %64, %61 ], [ %15, %13 ]
  %24 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %23, i64 0, i32 1, !dbg !69
  %25 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %22, i64 0, i32 1, !dbg !74
  %26 = load i32, ptr %24, align 4, !dbg !77, !tbaa !81
  %27 = load i32, ptr %25, align 4, !dbg !83, !tbaa !81
  %28 = icmp slt i32 %26, %27, !dbg !84
  br i1 %28, label %29, label %58, !dbg !85

29:                                               ; preds = %19
  %30 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %23, i64 0, i32 1, !dbg !86
  %31 = load ptr, ptr %30, align 8, !dbg !86, !tbaa !26
  %32 = icmp eq ptr %31, %4, !dbg !97
  br i1 %32, label %44, label %33, !dbg !100

33:                                               ; preds = %29, %39
  %34 = phi i64 [ %42, %39 ], [ 1, %29 ]
  %35 = phi ptr [ %41, %39 ], [ %31, %29 ]
  %36 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %35, i64 0, i32 1, !dbg !101
  %37 = load i32, ptr %36, align 4, !dbg !104, !tbaa !81
  %38 = icmp slt i32 %37, %27, !dbg !106
  br i1 %38, label %39, label %44, !dbg !107

39:                                               ; preds = %33
  %40 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %35, i64 0, i32 1, !dbg !108
  %41 = load ptr, ptr %40, align 8, !dbg !108, !tbaa !26
  %42 = add i64 %34, 1, !dbg !110
  %43 = icmp eq ptr %41, %4, !dbg !97
  br i1 %43, label %44, label %33, !dbg !100, !llvm.loop !111

44:                                               ; preds = %39, %33, %29
  %45 = phi ptr [ %4, %29 ], [ %35, %33 ], [ %4, %39 ], !dbg !114
  %46 = phi i64 [ 1, %29 ], [ %34, %33 ], [ %42, %39 ], !dbg !114
  %47 = add i64 %21, %46, !dbg !115
  store i64 %47, ptr %7, align 8, !dbg !115, !tbaa !116
  %48 = sub i64 %20, %46, !dbg !117
  store i64 %48, ptr %9, align 8, !dbg !117, !tbaa !116
  %49 = load ptr, ptr %45, align 8, !dbg !118, !tbaa !20
  %50 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %49, i64 0, i32 1, !dbg !119
  %51 = load ptr, ptr %50, align 8, !dbg !119, !tbaa !26
  %52 = load ptr, ptr %23, align 8, !dbg !122, !tbaa !20
  %53 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %52, i64 0, i32 1, !dbg !123
  store ptr %51, ptr %53, align 8, !dbg !124, !tbaa !26
  store ptr %52, ptr %51, align 8, !dbg !125, !tbaa !20
  %54 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %22, i64 0, i32 1, !dbg !126
  %55 = load ptr, ptr %54, align 8, !dbg !126, !tbaa !26
  %56 = load ptr, ptr %22, align 8, !dbg !131, !tbaa !20
  %57 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %56, i64 0, i32 1, !dbg !134
  store ptr %23, ptr %57, align 8, !dbg !135, !tbaa !26
  store ptr %56, ptr %23, align 8, !dbg !136, !tbaa !20
  store ptr %49, ptr %22, align 8, !dbg !137, !tbaa !20
  store ptr %22, ptr %50, align 8, !dbg !138, !tbaa !26
  br label %61, !dbg !139

58:                                               ; preds = %19
  %59 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %22, i64 0, i32 1, !dbg !140
  %60 = load ptr, ptr %59, align 8, !dbg !140, !tbaa !26
  br label %61

61:                                               ; preds = %58, %44
  %62 = phi i64 [ %48, %44 ], [ %20, %58 ]
  %63 = phi i64 [ %47, %44 ], [ %21, %58 ]
  %64 = phi ptr [ %45, %44 ], [ %23, %58 ], !dbg !114
  %65 = phi ptr [ %55, %44 ], [ %60, %58 ], !dbg !114
  %66 = icmp ne ptr %65, %3, !dbg !63
  %67 = icmp ne ptr %64, %4
  %68 = and i1 %67, %66, !dbg !68
  br i1 %68, label %19, label %69, !dbg !68, !llvm.loop !142

69:                                               ; preds = %61
  %70 = icmp eq i64 %62, 0, !dbg !145
  br i1 %70, label %108, label %71, !dbg !152

71:                                               ; preds = %13, %69
  %72 = phi i64 [ %62, %69 ], [ %12, %13 ]
  %73 = phi i64 [ %63, %69 ], [ %95, %13 ]
  %74 = load ptr, ptr %8, align 8, !dbg !153, !tbaa !57
  %75 = load ptr, ptr %4, align 8, !dbg !154, !tbaa !155
  %76 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %75, i64 0, i32 1, !dbg !156
  %77 = load ptr, ptr %76, align 8, !dbg !156, !tbaa !26
  %78 = load ptr, ptr %74, align 8, !dbg !158, !tbaa !20
  %79 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %78, i64 0, i32 1, !dbg !159
  store ptr %77, ptr %79, align 8, !dbg !160, !tbaa !26
  store ptr %78, ptr %77, align 8, !dbg !161, !tbaa !20
  %80 = load ptr, ptr %3, align 8, !dbg !162, !tbaa !20
  %81 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %80, i64 0, i32 1, !dbg !164
  store ptr %74, ptr %81, align 8, !dbg !165, !tbaa !26
  store ptr %80, ptr %74, align 8, !dbg !166, !tbaa !20
  store ptr %75, ptr %3, align 8, !dbg !167, !tbaa !20
  store ptr %3, ptr %76, align 8, !dbg !168, !tbaa !26
  %82 = add i64 %73, %72, !dbg !169
  store i64 %82, ptr %7, align 8, !dbg !169, !tbaa !116
  store i64 0, ptr %9, align 8, !dbg !170, !tbaa !116
  br label %108, !dbg !171

83:                                               ; preds = %11, %97
  %84 = phi ptr [ %88, %97 ], [ %3, %11 ]
  %85 = phi i64 [ %95, %97 ], [ 0, %11 ]
  %86 = phi ptr [ %96, %97 ], [ %4, %11 ]
  %87 = phi i64 [ %102, %97 ], [ 0, %11 ]
  %88 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #8
          to label %89 unwind label %104, !dbg !172

89:                                               ; preds = %83
  %90 = trunc i64 %87 to i32
  %91 = shl nuw nsw i32 %90, 1, !dbg !191
  %92 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %88, i64 0, i32 1, !dbg !192
  %93 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %88, i64 0, i32 1, !dbg !200
  store i32 %91, ptr %93, align 4, !dbg !202, !tbaa !81
  store ptr %3, ptr %92, align 8, !dbg !207, !tbaa !26
  store ptr %84, ptr %88, align 8, !dbg !210, !tbaa !20
  %94 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %84, i64 0, i32 1, !dbg !211
  store ptr %88, ptr %94, align 8, !dbg !212, !tbaa !26
  store ptr %88, ptr %3, align 8, !dbg !213, !tbaa !155
  %95 = add i64 %85, 1, !dbg !214
  store i64 %95, ptr %7, align 8, !dbg !214, !tbaa !116
  %96 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #8
          to label %97 unwind label %106, !dbg !215

97:                                               ; preds = %89
  %98 = or disjoint i32 %91, 1, !dbg !223
  %99 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %96, i64 0, i32 1, !dbg !224
  %100 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %96, i64 0, i32 1, !dbg !228
  store i32 %98, ptr %100, align 4, !dbg !230, !tbaa !81
  store ptr %4, ptr %99, align 8, !dbg !233, !tbaa !26
  store ptr %86, ptr %96, align 8, !dbg !235, !tbaa !20
  %101 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %86, i64 0, i32 1, !dbg !236
  store ptr %96, ptr %101, align 8, !dbg !237, !tbaa !26
  store ptr %96, ptr %4, align 8, !dbg !238, !tbaa !155
  %102 = add nuw nsw i64 %87, 1, !dbg !239
  store i64 %102, ptr %9, align 8, !dbg !239, !tbaa !116
  %103 = icmp eq i64 %102, %12, !dbg !46
  br i1 %103, label %13, label %83, !dbg !47, !llvm.loop !240

104:                                              ; preds = %83
  %105 = landingpad { ptr, i32 }
          cleanup, !dbg !242
  br label %262, !dbg !243

106:                                              ; preds = %89
  %107 = landingpad { ptr, i32 }
          cleanup, !dbg !242
  br label %262, !dbg !244

108:                                              ; preds = %1, %69, %71
  %109 = phi i64 [ %63, %69 ], [ %82, %71 ], [ 0, %1 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #7, !dbg !245
  store ptr %5, ptr %5, align 8, !dbg !246, !tbaa !20
  %110 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %5, i64 0, i32 1, !dbg !251
  store ptr %5, ptr %110, align 8, !dbg !251, !tbaa !26
  %111 = getelementptr inbounds %"class.std::__1::__list_imp", ptr %5, i64 0, i32 1, !dbg !252
  store i64 0, ptr %111, align 8, !dbg !253, !tbaa !34
  %112 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #8
          to label %113 unwind label %128, !dbg !256

113:                                              ; preds = %108
  %114 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %112, i64 0, i32 1, !dbg !266
  %115 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %112, i64 0, i32 1, !dbg !270
  store i32 100, ptr %115, align 4, !dbg !272, !tbaa !81
  store ptr %5, ptr %114, align 8, !dbg !277, !tbaa !26
  store ptr %5, ptr %112, align 8, !dbg !279, !tbaa !20
  store ptr %112, ptr %110, align 8, !dbg !280, !tbaa !26
  store ptr %112, ptr %5, align 8, !dbg !281, !tbaa !155
  store i64 1, ptr %111, align 8, !dbg !282, !tbaa !116
  %116 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #8
          to label %117 unwind label %128, !dbg !256

117:                                              ; preds = %113
  %118 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %116, i64 0, i32 1, !dbg !266
  %119 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %116, i64 0, i32 1, !dbg !270
  store i32 200, ptr %119, align 4, !dbg !272, !tbaa !81
  store ptr %112, ptr %116, align 8, !dbg !279, !tbaa !20
  store ptr %116, ptr %114, align 8, !dbg !280, !tbaa !26
  %120 = load ptr, ptr %6, align 8, !dbg !283, !tbaa !57
  store ptr %5, ptr %110, align 8, !dbg !286, !tbaa !26
  store ptr %5, ptr %5, align 8, !dbg !289, !tbaa !20
  %121 = load ptr, ptr %120, align 8, !dbg !290, !tbaa !20
  %122 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %121, i64 0, i32 1, !dbg !292
  store ptr %112, ptr %122, align 8, !dbg !293, !tbaa !26
  store ptr %121, ptr %112, align 8, !dbg !294, !tbaa !20
  store ptr %116, ptr %120, align 8, !dbg !295, !tbaa !20
  store ptr %120, ptr %118, align 8, !dbg !296, !tbaa !26
  %123 = add i64 %109, 2, !dbg !297
  store i64 %123, ptr %7, align 8, !dbg !297, !tbaa !116
  store i64 0, ptr %111, align 8, !dbg !298, !tbaa !116
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #7, !dbg !299
  store ptr %2, ptr %2, align 8, !dbg !302, !tbaa !20
  %124 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %2, i64 0, i32 1, !dbg !308
  store ptr %2, ptr %124, align 8, !dbg !308, !tbaa !26
  %125 = getelementptr inbounds %"class.std::__1::__list_imp", ptr %2, i64 0, i32 1, !dbg !309
  %126 = load ptr, ptr %6, align 8, !dbg !310, !tbaa !57
  %127 = icmp eq ptr %126, %3, !dbg !313
  br i1 %127, label %206, label %144, !dbg !316

128:                                              ; preds = %113, %108
  %129 = landingpad { ptr, i32 }
          cleanup, !dbg !317
  br label %260, !dbg !318

130:                                              ; preds = %200
  %131 = icmp eq i64 %203, 0, !dbg !319
  br i1 %131, label %206, label %132, !dbg !325

132:                                              ; preds = %130
  %133 = load ptr, ptr %124, align 8, !dbg !326, !tbaa !57
  %134 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %201, i64 0, i32 1, !dbg !327
  %135 = load ptr, ptr %134, align 8, !dbg !327, !tbaa !26
  %136 = load ptr, ptr %133, align 8, !dbg !329, !tbaa !20
  %137 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %136, i64 0, i32 1, !dbg !330
  store ptr %135, ptr %137, align 8, !dbg !331, !tbaa !26
  store ptr %136, ptr %135, align 8, !dbg !332, !tbaa !20
  store i64 0, ptr %125, align 8, !dbg !333, !tbaa !116
  %138 = icmp eq ptr %133, %2, !dbg !334
  br i1 %138, label %206, label %139, !dbg !335

139:                                              ; preds = %132, %139
  %140 = phi ptr [ %142, %139 ], [ %133, %132 ]
  %141 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %140, i64 0, i32 1, !dbg !336
  %142 = load ptr, ptr %141, align 8, !dbg !336, !tbaa !26
  call void @_ZdlPv(ptr noundef %140) #9, !dbg !337
  %143 = icmp eq ptr %142, %2, !dbg !334
  br i1 %143, label %206, label %139, !dbg !335

144:                                              ; preds = %117, %200
  %145 = phi ptr [ %201, %200 ], [ %2, %117 ]
  %146 = phi i64 [ %202, %200 ], [ %123, %117 ]
  %147 = phi ptr [ %204, %200 ], [ %126, %117 ]
  %148 = phi i64 [ %203, %200 ], [ 0, %117 ]
  %149 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %147, i64 0, i32 1, !dbg !350
  %150 = load i32, ptr %149, align 4, !dbg !353, !tbaa !81
  %151 = srem i32 %150, 3, !dbg !354
  %152 = icmp eq i32 %151, 0, !dbg !357
  %153 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %147, i64 0, i32 1, !dbg !358
  %154 = load ptr, ptr %153, align 8, !dbg !358, !tbaa !26
  br i1 %152, label %155, label %200, !dbg !359

155:                                              ; preds = %144
  %156 = icmp eq ptr %154, %3, !dbg !360
  br i1 %156, label %167, label %157, !dbg !363

157:                                              ; preds = %155, %163
  %158 = phi ptr [ %165, %163 ], [ %154, %155 ]
  %159 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %158, i64 0, i32 1, !dbg !364
  %160 = load i32, ptr %159, align 4, !dbg !367, !tbaa !81
  %161 = srem i32 %160, 3, !dbg !368
  %162 = icmp eq i32 %161, 0, !dbg !370
  br i1 %162, label %163, label %167, !dbg !371

163:                                              ; preds = %157
  %164 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %158, i64 0, i32 1, !dbg !372
  %165 = load ptr, ptr %164, align 8, !dbg !372, !tbaa !26
  %166 = icmp eq ptr %165, %3, !dbg !360
  br i1 %166, label %167, label %157, !dbg !363, !llvm.loop !374

167:                                              ; preds = %163, %157, %155
  %168 = phi ptr [ %3, %155 ], [ %158, %157 ], [ %3, %163 ], !dbg !358
  %169 = phi i1 [ true, %155 ], [ %162, %157 ], [ %162, %163 ], !dbg !360
  %170 = icmp eq ptr %147, %168, !dbg !376
  br i1 %170, label %193, label %171, !dbg !383

171:                                              ; preds = %167
  %172 = load ptr, ptr %168, align 8, !dbg !384, !tbaa !20
  %173 = icmp eq ptr %172, %147, !dbg !387
  br i1 %173, label %183, label %174, !dbg !395

174:                                              ; preds = %171, %174
  %175 = phi i64 [ %177, %174 ], [ 0, %171 ]
  %176 = phi ptr [ %179, %174 ], [ %147, %171 ]
  %177 = add nuw nsw i64 %175, 1, !dbg !396
  %178 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %176, i64 0, i32 1, !dbg !397
  %179 = load ptr, ptr %178, align 8, !dbg !397, !tbaa !26
  %180 = icmp eq ptr %179, %172, !dbg !387
  br i1 %180, label %181, label %174, !dbg !395, !llvm.loop !400

181:                                              ; preds = %174
  %182 = add nuw nsw i64 %175, 2, !dbg !402
  br label %183, !dbg !402

183:                                              ; preds = %181, %171
  %184 = phi i64 [ 1, %171 ], [ %182, %181 ], !dbg !403
  %185 = sub i64 %146, %184, !dbg !404
  store i64 %185, ptr %7, align 8, !dbg !404, !tbaa !116
  %186 = add i64 %184, %148, !dbg !405
  %187 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %172, i64 0, i32 1, !dbg !406
  %188 = load ptr, ptr %187, align 8, !dbg !406, !tbaa !26
  %189 = load ptr, ptr %147, align 8, !dbg !408, !tbaa !20
  %190 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %189, i64 0, i32 1, !dbg !409
  store ptr %188, ptr %190, align 8, !dbg !410, !tbaa !26
  store ptr %189, ptr %188, align 8, !dbg !411, !tbaa !20
  %191 = load ptr, ptr %2, align 8, !dbg !412, !tbaa !20
  %192 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %191, i64 0, i32 1, !dbg !414
  store ptr %147, ptr %192, align 8, !dbg !415, !tbaa !26
  store ptr %191, ptr %147, align 8, !dbg !416, !tbaa !20
  store ptr %172, ptr %2, align 8, !dbg !417, !tbaa !20
  store ptr %2, ptr %187, align 8, !dbg !418, !tbaa !26
  br label %193, !dbg !419

193:                                              ; preds = %183, %167
  %194 = phi ptr [ %145, %167 ], [ %172, %183 ]
  %195 = phi i64 [ %146, %167 ], [ %185, %183 ]
  %196 = phi i64 [ %148, %167 ], [ %186, %183 ]
  br i1 %169, label %200, label %197, !dbg !420

197:                                              ; preds = %193
  %198 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %168, i64 0, i32 1, !dbg !421
  %199 = load ptr, ptr %198, align 8, !dbg !421, !tbaa !26
  br label %200, !dbg !423

200:                                              ; preds = %197, %193, %144
  %201 = phi ptr [ %194, %197 ], [ %194, %193 ], [ %145, %144 ]
  %202 = phi i64 [ %195, %197 ], [ %195, %193 ], [ %146, %144 ]
  %203 = phi i64 [ %196, %197 ], [ %196, %193 ], [ %148, %144 ]
  %204 = phi ptr [ %199, %197 ], [ %168, %193 ], [ %154, %144 ], !dbg !424
  %205 = icmp eq ptr %204, %3, !dbg !313
  br i1 %205, label %130, label %144, !dbg !316, !llvm.loop !426

206:                                              ; preds = %139, %132, %130, %117
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #7, !dbg !428
  invoke void @_ZNSt3__14listIiNS_9allocatorIiEEE6uniqueINS_10__equal_toEEEvT_(ptr noundef nonnull align 8 dereferenceable(24) %3)
          to label %207 unwind label %258, !dbg !429

207:                                              ; preds = %206
  %208 = load i64, ptr %7, align 8, !dbg !432, !tbaa !116
  %209 = load i64, ptr %111, align 8, !dbg !435, !tbaa !116
  %210 = icmp eq i64 %209, 0, !dbg !439
  br i1 %210, label %224, label %211, !dbg !440

211:                                              ; preds = %207
  %212 = load ptr, ptr %110, align 8, !dbg !441, !tbaa !57
  %213 = load ptr, ptr %5, align 8, !dbg !442, !tbaa !20
  %214 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %213, i64 0, i32 1, !dbg !443
  %215 = load ptr, ptr %214, align 8, !dbg !443, !tbaa !26
  %216 = load ptr, ptr %212, align 8, !dbg !445, !tbaa !20
  %217 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %216, i64 0, i32 1, !dbg !446
  store ptr %215, ptr %217, align 8, !dbg !447, !tbaa !26
  store ptr %216, ptr %215, align 8, !dbg !448, !tbaa !20
  store i64 0, ptr %111, align 8, !dbg !449, !tbaa !116
  %218 = icmp eq ptr %212, %5, !dbg !450
  br i1 %218, label %224, label %219, !dbg !451

219:                                              ; preds = %211, %219
  %220 = phi ptr [ %222, %219 ], [ %212, %211 ]
  %221 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %220, i64 0, i32 1, !dbg !452
  %222 = load ptr, ptr %221, align 8, !dbg !452, !tbaa !26
  call void @_ZdlPv(ptr noundef %220) #9, !dbg !453
  %223 = icmp eq ptr %222, %5, !dbg !450
  br i1 %223, label %224, label %219, !dbg !451

224:                                              ; preds = %219, %207, %211
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #7, !dbg !242
  %225 = load i64, ptr %9, align 8, !dbg !460, !tbaa !116
  %226 = icmp eq i64 %225, 0, !dbg !464
  br i1 %226, label %240, label %227, !dbg !465

227:                                              ; preds = %224
  %228 = load ptr, ptr %8, align 8, !dbg !466, !tbaa !57
  %229 = load ptr, ptr %4, align 8, !dbg !467, !tbaa !20
  %230 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %229, i64 0, i32 1, !dbg !468
  %231 = load ptr, ptr %230, align 8, !dbg !468, !tbaa !26
  %232 = load ptr, ptr %228, align 8, !dbg !470, !tbaa !20
  %233 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %232, i64 0, i32 1, !dbg !471
  store ptr %231, ptr %233, align 8, !dbg !472, !tbaa !26
  store ptr %232, ptr %231, align 8, !dbg !473, !tbaa !20
  store i64 0, ptr %9, align 8, !dbg !474, !tbaa !116
  %234 = icmp eq ptr %228, %4, !dbg !475
  br i1 %234, label %240, label %235, !dbg !476

235:                                              ; preds = %227, %235
  %236 = phi ptr [ %238, %235 ], [ %228, %227 ]
  %237 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %236, i64 0, i32 1, !dbg !477
  %238 = load ptr, ptr %237, align 8, !dbg !477, !tbaa !26
  call void @_ZdlPv(ptr noundef %236) #9, !dbg !478
  %239 = icmp eq ptr %238, %4, !dbg !475
  br i1 %239, label %240, label %235, !dbg !476

240:                                              ; preds = %235, %224, %227
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #7, !dbg !242
  %241 = load i64, ptr %7, align 8, !dbg !485, !tbaa !116
  %242 = icmp eq i64 %241, 0, !dbg !489
  br i1 %242, label %256, label %243, !dbg !490

243:                                              ; preds = %240
  %244 = load ptr, ptr %6, align 8, !dbg !491, !tbaa !57
  %245 = load ptr, ptr %3, align 8, !dbg !492, !tbaa !20
  %246 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %245, i64 0, i32 1, !dbg !493
  %247 = load ptr, ptr %246, align 8, !dbg !493, !tbaa !26
  %248 = load ptr, ptr %244, align 8, !dbg !495, !tbaa !20
  %249 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %248, i64 0, i32 1, !dbg !496
  store ptr %247, ptr %249, align 8, !dbg !497, !tbaa !26
  store ptr %248, ptr %247, align 8, !dbg !498, !tbaa !20
  store i64 0, ptr %7, align 8, !dbg !499, !tbaa !116
  %250 = icmp eq ptr %244, %3, !dbg !500
  br i1 %250, label %256, label %251, !dbg !501

251:                                              ; preds = %243, %251
  %252 = phi ptr [ %254, %251 ], [ %244, %243 ]
  %253 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %252, i64 0, i32 1, !dbg !502
  %254 = load ptr, ptr %253, align 8, !dbg !502, !tbaa !26
  call void @_ZdlPv(ptr noundef %252) #9, !dbg !503
  %255 = icmp eq ptr %254, %3, !dbg !500
  br i1 %255, label %256, label %251, !dbg !501

256:                                              ; preds = %251, %240, %243
  %257 = trunc i64 %208 to i32, !dbg !510
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #7, !dbg !242
  ret i32 %257, !dbg !242

258:                                              ; preds = %206
  %259 = landingpad { ptr, i32 }
          cleanup, !dbg !242
  br label %260, !dbg !242

260:                                              ; preds = %258, %128
  %261 = phi { ptr, i32 } [ %259, %258 ], [ %129, %128 ]
  call void @_ZNSt3__110__list_impIiNS_9allocatorIiEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %5) #7, !dbg !511
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #7, !dbg !242
  br label %262, !dbg !242

262:                                              ; preds = %104, %106, %260
  %263 = phi { ptr, i32 } [ %261, %260 ], [ %107, %106 ], [ %105, %104 ]
  call void @_ZNSt3__110__list_impIiNS_9allocatorIiEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %4) #7, !dbg !242
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #7, !dbg !242
  call void @_ZNSt3__110__list_impIiNS_9allocatorIiEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #7, !dbg !242
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #7, !dbg !242
  resume { ptr, i32 } %263, !dbg !242
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110__list_impIiNS_9allocatorIiEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !323 {
  %2 = getelementptr inbounds %"class.std::__1::__list_imp", ptr %0, i64 0, i32 1, !dbg !512
  %3 = load i64, ptr %2, align 8, !dbg !517, !tbaa !116
  %4 = icmp eq i64 %3, 0, !dbg !518
  br i1 %4, label %19, label %5, !dbg !519

5:                                                ; preds = %1
  %6 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %0, i64 0, i32 1, !dbg !520
  %7 = load ptr, ptr %6, align 8, !dbg !520, !tbaa !57
  %8 = load ptr, ptr %0, align 8, !dbg !521, !tbaa !20
  %9 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %8, i64 0, i32 1, !dbg !522
  %10 = load ptr, ptr %9, align 8, !dbg !522, !tbaa !26
  %11 = load ptr, ptr %7, align 8, !dbg !524, !tbaa !20
  %12 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %11, i64 0, i32 1, !dbg !525
  store ptr %10, ptr %12, align 8, !dbg !526, !tbaa !26
  store ptr %11, ptr %10, align 8, !dbg !527, !tbaa !20
  store i64 0, ptr %2, align 8, !dbg !528, !tbaa !116
  %13 = icmp eq ptr %7, %0, !dbg !529
  br i1 %13, label %19, label %14, !dbg !530

14:                                               ; preds = %5, %14
  %15 = phi ptr [ %17, %14 ], [ %7, %5 ]
  %16 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %15, i64 0, i32 1, !dbg !531
  %17 = load ptr, ptr %16, align 8, !dbg !531, !tbaa !26
  tail call void @_ZdlPv(ptr noundef %15) #9, !dbg !532
  %18 = icmp eq ptr %17, %0, !dbg !529
  br i1 %18, label %19, label %14, !dbg !530

19:                                               ; preds = %14, %1, %5
  ret void, !dbg !539
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z16list_reverse_sumRNSt3__14listIlNS_9allocatorIlEEEE(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !540 {
  %2 = getelementptr inbounds %"class.std::__1::__list_imp.2", ptr %0, i64 0, i32 1, !dbg !541
  %3 = load i64, ptr %2, align 8, !dbg !546, !tbaa !116
  %4 = icmp ugt i64 %3, 1, !dbg !547
  %5 = getelementptr inbounds %"struct.std::__1::__list_node_base.3", ptr %0, i64 0, i32 1
  %6 = load ptr, ptr %5, align 8, !dbg !548, !tbaa !549
  br i1 %4, label %7, label %20, !dbg !550

7:                                                ; preds = %1
  %8 = icmp eq ptr %6, %0, !dbg !551
  br i1 %8, label %11, label %14, !dbg !552

9:                                                ; preds = %14
  %10 = load ptr, ptr %5, align 8, !dbg !553, !tbaa !549
  br label %11, !dbg !557

11:                                               ; preds = %9, %7
  %12 = phi ptr [ %10, %9 ], [ %0, %7 ], !dbg !553
  %13 = load ptr, ptr %0, align 8, !dbg !557, !tbaa !549
  store ptr %12, ptr %0, align 8, !dbg !558, !tbaa !549
  store ptr %13, ptr %5, align 8, !dbg !559, !tbaa !549
  br label %20, !dbg !560

14:                                               ; preds = %7, %14
  %15 = phi ptr [ %18, %14 ], [ %6, %7 ]
  %16 = getelementptr inbounds %"struct.std::__1::__list_node_base.3", ptr %15, i64 0, i32 1, !dbg !561
  %17 = load ptr, ptr %15, align 8, !dbg !562, !tbaa !549
  %18 = load ptr, ptr %16, align 8, !dbg !564, !tbaa !549
  store ptr %18, ptr %15, align 8, !dbg !565, !tbaa !549
  store ptr %17, ptr %16, align 8, !dbg !566, !tbaa !549
  %19 = icmp eq ptr %18, %0, !dbg !551
  br i1 %19, label %9, label %14, !dbg !552, !llvm.loop !567

20:                                               ; preds = %1, %11
  %21 = phi ptr [ %13, %11 ], [ %6, %1 ], !dbg !569
  %22 = icmp eq ptr %21, %0, !dbg !570
  br i1 %22, label %23, label %25, !dbg !569

23:                                               ; preds = %25, %20
  %24 = phi i64 [ 0, %20 ], [ %33, %25 ], !dbg !548
  ret i64 %24, !dbg !575

25:                                               ; preds = %20, %25
  %26 = phi ptr [ %35, %25 ], [ %21, %20 ]
  %27 = phi i64 [ %33, %25 ], [ 0, %20 ]
  %28 = phi i64 [ %31, %25 ], [ 1, %20 ]
  %29 = getelementptr inbounds %"struct.std::__1::__list_node.32", ptr %26, i64 0, i32 1, !dbg !576
  %30 = load i64, ptr %29, align 8, !dbg !569, !tbaa !116
  %31 = add nuw nsw i64 %28, 1, !dbg !581
  %32 = mul nsw i64 %30, %28, !dbg !582
  %33 = add nsw i64 %32, %27, !dbg !583
  %34 = getelementptr inbounds %"struct.std::__1::__list_node_base.3", ptr %26, i64 0, i32 1, !dbg !569
  %35 = load ptr, ptr %34, align 8, !dbg !569, !tbaa !584
  %36 = icmp eq ptr %35, %0, !dbg !570
  br i1 %36, label %23, label %25, !dbg !569, !llvm.loop !586
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z16forward_list_opsi(i32 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !588 {
  %2 = alloca %"class.std::__1::forward_list", align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #7, !dbg !589
  %3 = icmp sgt i32 %0, 0, !dbg !590
  br i1 %3, label %10, label %21, !dbg !591

4:                                                ; preds = %14, %4
  %5 = phi i64 [ %7, %4 ], [ 0, %14 ]
  %6 = phi ptr [ %8, %4 ], [ %13, %14 ]
  %7 = add nuw nsw i64 %5, 1, !dbg !592
  %8 = load ptr, ptr %6, align 8, !dbg !600, !tbaa !603
  %9 = icmp eq ptr %8, null, !dbg !605
  br i1 %9, label %21, label %4, !dbg !610, !llvm.loop !611

10:                                               ; preds = %1, %14
  %11 = phi i32 [ %17, %14 ], [ 0, %1 ]
  %12 = phi ptr [ %13, %14 ], [ null, %1 ]
  %13 = invoke noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #8
          to label %14 unwind label %19, !dbg !613

14:                                               ; preds = %10
  %15 = sub nsw i32 %0, %11, !dbg !626
  store ptr %12, ptr %13, align 8, !dbg !627, !tbaa !603
  %16 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %13, i64 0, i32 1, !dbg !634
  store i32 %15, ptr %16, align 4, !dbg !637, !tbaa !81
  %17 = add nuw nsw i32 %11, 1, !dbg !642
  %18 = icmp eq i32 %17, %0, !dbg !590
  br i1 %18, label %4, label %10, !dbg !591, !llvm.loop !643

19:                                               ; preds = %10
  %20 = landingpad { ptr, i32 }
          cleanup, !dbg !645
  store ptr %12, ptr %2, align 8, !dbg !646, !tbaa !603
  br label %92, !dbg !591

21:                                               ; preds = %4, %1
  %22 = phi ptr [ null, %1 ], [ %13, %4 ]
  %23 = phi i64 [ 0, %1 ], [ %7, %4 ], !dbg !647
  %24 = tail call fastcc noundef ptr @"_ZNSt3__112forward_listIiNS_9allocatorIiEEE6__sortIZ16forward_list_opsiE3$_0EEPNS_19__forward_list_nodeIiPvEES9_lRT_"(ptr noundef %22, i64 noundef %23), !dbg !648
  store ptr %24, ptr %2, align 8, !dbg !649, !tbaa !603
  %25 = invoke noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #8
          to label %26 unwind label %82, !dbg !650

26:                                               ; preds = %21
  store ptr %24, ptr %25, align 8, !dbg !659, !tbaa !603
  %27 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %25, i64 0, i32 1, !dbg !663
  store i32 42, ptr %27, align 4, !dbg !665, !tbaa !81
  store ptr %25, ptr %2, align 8, !dbg !668, !tbaa !603
  br label %28, !dbg !669

28:                                               ; preds = %60, %26
  %29 = phi ptr [ null, %26 ], [ %61, %60 ], !dbg !672
  %30 = phi ptr [ %25, %26 ], [ %63, %60 ]
  %31 = phi ptr [ %2, %26 ], [ %62, %60 ]
  %32 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %30, i64 0, i32 1, !dbg !681
  %33 = load i32, ptr %32, align 4, !dbg !683, !tbaa !81
  %34 = icmp eq i32 %33, 3, !dbg !684
  br i1 %34, label %35, label %60, !dbg !685

35:                                               ; preds = %28
  %36 = load ptr, ptr %30, align 8, !dbg !686, !tbaa !603
  %37 = icmp eq ptr %36, null, !dbg !694
  br i1 %37, label %46, label %38, !dbg !697

38:                                               ; preds = %35, %43
  %39 = phi ptr [ %44, %43 ], [ %36, %35 ]
  %40 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %39, i64 0, i32 1, !dbg !698
  %41 = load i32, ptr %40, align 4, !dbg !702, !tbaa !81
  %42 = icmp eq i32 %41, 3, !dbg !703
  br i1 %42, label %43, label %46, !dbg !704

43:                                               ; preds = %38
  %44 = load ptr, ptr %39, align 8, !dbg !705, !tbaa !603
  %45 = icmp eq ptr %44, null, !dbg !694
  br i1 %45, label %46, label %38, !dbg !697, !llvm.loop !707

46:                                               ; preds = %43, %38, %35
  %47 = phi ptr [ null, %35 ], [ %39, %38 ], [ null, %43 ], !dbg !709
  %48 = icmp eq ptr %31, %47, !dbg !710
  br i1 %48, label %57, label %49, !dbg !717

49:                                               ; preds = %46, %49
  %50 = phi ptr [ %51, %49 ], [ %31, %46 ], !dbg !718
  %51 = load ptr, ptr %50, align 8, !dbg !719, !tbaa !603
  %52 = icmp eq ptr %51, %47, !dbg !720
  br i1 %52, label %53, label %49, !dbg !721, !llvm.loop !722

53:                                               ; preds = %49
  %54 = icmp eq ptr %50, %31, !dbg !724
  br i1 %54, label %57, label %55, !dbg !727

55:                                               ; preds = %53
  store ptr %29, ptr %50, align 8, !dbg !728, !tbaa !603
  %56 = load ptr, ptr %31, align 8, !dbg !729, !tbaa !603
  store ptr %47, ptr %31, align 8, !dbg !730, !tbaa !603
  br label %57, !dbg !731

57:                                               ; preds = %55, %53, %46
  %58 = phi ptr [ %29, %46 ], [ %29, %53 ], [ %56, %55 ], !dbg !709
  %59 = icmp eq ptr %47, null, !dbg !732
  br i1 %59, label %65, label %60, !dbg !734

60:                                               ; preds = %57, %28
  %61 = phi ptr [ %58, %57 ], [ %29, %28 ], !dbg !672
  %62 = phi ptr [ %47, %57 ], [ %30, %28 ], !dbg !709
  %63 = load ptr, ptr %62, align 8, !dbg !735, !tbaa !603
  %64 = icmp eq ptr %63, null, !dbg !736
  br i1 %64, label %65, label %28, !dbg !669, !llvm.loop !737

65:                                               ; preds = %60, %57
  %66 = phi ptr [ %58, %57 ], [ %61, %60 ], !dbg !672
  %67 = icmp eq ptr %66, null, !dbg !739
  br i1 %67, label %72, label %68, !dbg !744

68:                                               ; preds = %65, %68
  %69 = phi ptr [ %70, %68 ], [ %66, %65 ]
  %70 = load ptr, ptr %69, align 8, !dbg !745, !tbaa !603
  call void @_ZdlPv(ptr noundef nonnull %69) #9, !dbg !746
  %71 = icmp eq ptr %70, null, !dbg !739
  br i1 %71, label %72, label %68, !dbg !744

72:                                               ; preds = %68, %65
  %73 = load ptr, ptr %2, align 8, !dbg !756, !tbaa !603
  %74 = icmp eq ptr %73, null, !dbg !759
  br i1 %74, label %80, label %84, !dbg !762

75:                                               ; preds = %84
  br i1 %74, label %80, label %76, !dbg !763

76:                                               ; preds = %75, %76
  %77 = phi ptr [ %78, %76 ], [ %73, %75 ]
  %78 = load ptr, ptr %77, align 8, !dbg !766, !tbaa !603
  call void @_ZdlPv(ptr noundef nonnull %77) #9, !dbg !767
  %79 = icmp eq ptr %78, null, !dbg !774
  br i1 %79, label %80, label %76, !dbg !763

80:                                               ; preds = %76, %72, %75
  %81 = phi i32 [ %89, %75 ], [ 0, %72 ], [ %89, %76 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #7, !dbg !645
  ret i32 %81, !dbg !645

82:                                               ; preds = %21
  %83 = landingpad { ptr, i32 }
          cleanup, !dbg !645
  br label %92, !dbg !775

84:                                               ; preds = %72, %84
  %85 = phi i32 [ %89, %84 ], [ 0, %72 ]
  %86 = phi ptr [ %90, %84 ], [ %73, %72 ]
  %87 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %86, i64 0, i32 1, !dbg !776
  %88 = load i32, ptr %87, align 4, !dbg !762, !tbaa !81
  %89 = xor i32 %88, %85, !dbg !779
  %90 = load ptr, ptr %86, align 8, !dbg !780, !tbaa !603
  %91 = icmp eq ptr %90, null, !dbg !759
  br i1 %91, label %75, label %84, !dbg !762, !llvm.loop !782

92:                                               ; preds = %82, %19
  %93 = phi ptr [ %24, %82 ], [ %12, %19 ], !dbg !785
  %94 = phi { ptr, i32 } [ %83, %82 ], [ %20, %19 ]
  %95 = icmp eq ptr %93, null, !dbg !788
  br i1 %95, label %100, label %96, !dbg !789

96:                                               ; preds = %92, %96
  %97 = phi ptr [ %98, %96 ], [ %93, %92 ]
  %98 = load ptr, ptr %97, align 8, !dbg !790, !tbaa !603
  tail call void @_ZdlPv(ptr noundef nonnull %97) #9, !dbg !791
  %99 = icmp eq ptr %98, null, !dbg !788
  br i1 %99, label %100, label %96, !dbg !789

100:                                              ; preds = %96, %92
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #7, !dbg !645
  resume { ptr, i32 } %94, !dbg !645
}

; Function Attrs: mustprogress nofree nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z14list_sort_descRNSt3__14listIdNS_9allocatorIdEEEE(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #4 personality ptr @__gxx_personality_v0 !dbg !798 {
  %2 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %0, i64 0, i32 1, !dbg !799
  %3 = load ptr, ptr %2, align 8, !dbg !799, !tbaa !806
  %4 = getelementptr inbounds %"class.std::__1::__list_imp.19", ptr %0, i64 0, i32 1, !dbg !810
  %5 = load i64, ptr %4, align 8, !dbg !813, !tbaa !116
  %6 = tail call fastcc ptr @"_ZNSt3__14listIdNS_9allocatorIdEEE6__sortIZ14list_sort_descRS3_E3$_0EENS_15__list_iteratorIdPvEES9_S9_mRT_"(ptr %3, ptr nonnull %0, i64 noundef %5), !dbg !814
  ret void, !dbg !815
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #5

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZNSt3__14listIiNS_9allocatorIiEEE6uniqueINS_10__equal_toEEEvT_(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !816 {
  %2 = alloca %"class.std::__1::list", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #7, !dbg !817
  store ptr %2, ptr %2, align 8, !dbg !818, !tbaa !20
  %3 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %2, i64 0, i32 1, !dbg !822
  store ptr %2, ptr %3, align 8, !dbg !822, !tbaa !26
  %4 = getelementptr inbounds %"class.std::__1::__list_imp", ptr %2, i64 0, i32 1, !dbg !823
  %5 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %0, i64 0, i32 1, !dbg !824
  %6 = load ptr, ptr %5, align 8, !dbg !824, !tbaa !57
  %7 = icmp eq ptr %6, %0, !dbg !827
  br i1 %7, label %66, label %8, !dbg !830

8:                                                ; preds = %1
  %9 = icmp eq ptr %2, %0
  %10 = getelementptr inbounds %"class.std::__1::__list_imp", ptr %0, i64 0, i32 1
  br i1 %9, label %13, label %11, !dbg !831

11:                                               ; preds = %8
  %12 = load i64, ptr %10, align 8, !tbaa !116
  br label %44, !dbg !830

13:                                               ; preds = %8, %38
  %14 = phi ptr [ %39, %38 ], [ %6, %8 ]
  %15 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %14, i64 0, i32 1, !dbg !833
  %16 = load ptr, ptr %15, align 8, !dbg !833, !tbaa !26
  %17 = icmp eq ptr %16, %0, !dbg !838
  br i1 %17, label %27, label %41, !dbg !841

18:                                               ; preds = %41, %23
  %19 = phi ptr [ %16, %41 ], [ %25, %23 ]
  %20 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %19, i64 0, i32 1, !dbg !842
  %21 = load i32, ptr %20, align 4, !dbg !845, !tbaa !81
  %22 = icmp eq i32 %43, %21, !dbg !848
  br i1 %22, label %23, label %27, !dbg !849

23:                                               ; preds = %18
  %24 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %19, i64 0, i32 1, !dbg !850
  %25 = load ptr, ptr %24, align 8, !dbg !850, !tbaa !26
  %26 = icmp eq ptr %25, %0, !dbg !838
  br i1 %26, label %27, label %18, !dbg !841, !llvm.loop !852

27:                                               ; preds = %23, %18, %13
  %28 = phi ptr [ %0, %13 ], [ %19, %18 ], [ %0, %23 ], !dbg !854
  %29 = icmp eq ptr %16, %28, !dbg !855
  br i1 %29, label %38, label %30, !dbg !858

30:                                               ; preds = %27
  %31 = load ptr, ptr %28, align 8, !dbg !859, !tbaa !20
  %32 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %31, i64 0, i32 1, !dbg !861
  %33 = load ptr, ptr %32, align 8, !dbg !861, !tbaa !26
  %34 = load ptr, ptr %16, align 8, !dbg !863, !tbaa !20
  %35 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %34, i64 0, i32 1, !dbg !864
  store ptr %33, ptr %35, align 8, !dbg !865, !tbaa !26
  store ptr %34, ptr %33, align 8, !dbg !866, !tbaa !20
  %36 = load ptr, ptr %0, align 8, !dbg !867, !tbaa !20
  %37 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %36, i64 0, i32 1, !dbg !869
  store ptr %16, ptr %37, align 8, !dbg !870, !tbaa !26
  store ptr %36, ptr %16, align 8, !dbg !871, !tbaa !20
  store ptr %31, ptr %0, align 8, !dbg !872, !tbaa !20
  store ptr %0, ptr %32, align 8, !dbg !873, !tbaa !26
  br label %38, !dbg !874

38:                                               ; preds = %30, %27
  %39 = phi ptr [ %28, %30 ], [ %16, %27 ], !dbg !854
  %40 = icmp eq ptr %39, %0, !dbg !827
  br i1 %40, label %66, label %13, !dbg !830, !llvm.loop !875

41:                                               ; preds = %13
  %42 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %14, i64 0, i32 1, !dbg !877
  %43 = load i32, ptr %42, align 4, !tbaa !81
  br label %18, !dbg !841

44:                                               ; preds = %11, %104
  %45 = phi i64 [ %105, %104 ], [ %12, %11 ]
  %46 = phi ptr [ %107, %104 ], [ %6, %11 ]
  %47 = phi i64 [ %106, %104 ], [ 0, %11 ]
  %48 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %46, i64 0, i32 1, !dbg !833
  %49 = load ptr, ptr %48, align 8, !dbg !833, !tbaa !26
  %50 = icmp eq ptr %49, %0, !dbg !838
  br i1 %50, label %79, label %67, !dbg !841

51:                                               ; preds = %104
  %52 = icmp eq i64 %106, 0, !dbg !880
  br i1 %52, label %66, label %53, !dbg !884

53:                                               ; preds = %51
  %54 = load ptr, ptr %3, align 8, !dbg !885, !tbaa !57
  %55 = load ptr, ptr %2, align 8, !dbg !886, !tbaa !20
  %56 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %55, i64 0, i32 1, !dbg !887
  %57 = load ptr, ptr %56, align 8, !dbg !887, !tbaa !26
  %58 = load ptr, ptr %54, align 8, !dbg !889, !tbaa !20
  %59 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %58, i64 0, i32 1, !dbg !890
  store ptr %57, ptr %59, align 8, !dbg !891, !tbaa !26
  store ptr %58, ptr %57, align 8, !dbg !892, !tbaa !20
  store i64 0, ptr %4, align 8, !dbg !893, !tbaa !116
  %60 = icmp eq ptr %54, %2, !dbg !894
  br i1 %60, label %66, label %61, !dbg !895

61:                                               ; preds = %53, %61
  %62 = phi ptr [ %64, %61 ], [ %54, %53 ]
  %63 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %62, i64 0, i32 1, !dbg !896
  %64 = load ptr, ptr %63, align 8, !dbg !896, !tbaa !26
  call void @_ZdlPv(ptr noundef %62) #9, !dbg !897
  %65 = icmp eq ptr %64, %2, !dbg !894
  br i1 %65, label %66, label %61, !dbg !895

66:                                               ; preds = %61, %38, %1, %51, %53
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #7, !dbg !904
  ret void, !dbg !904

67:                                               ; preds = %44
  %68 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %46, i64 0, i32 1, !dbg !877
  %69 = load i32, ptr %68, align 4, !tbaa !81
  br label %70, !dbg !841

70:                                               ; preds = %67, %75
  %71 = phi ptr [ %49, %67 ], [ %77, %75 ]
  %72 = getelementptr inbounds %"struct.std::__1::__list_node", ptr %71, i64 0, i32 1, !dbg !842
  %73 = load i32, ptr %72, align 4, !dbg !845, !tbaa !81
  %74 = icmp eq i32 %69, %73, !dbg !848
  br i1 %74, label %75, label %79, !dbg !849

75:                                               ; preds = %70
  %76 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %71, i64 0, i32 1, !dbg !850
  %77 = load ptr, ptr %76, align 8, !dbg !850, !tbaa !26
  %78 = icmp eq ptr %77, %0, !dbg !838
  br i1 %78, label %79, label %70, !dbg !841, !llvm.loop !852

79:                                               ; preds = %75, %70, %44
  %80 = phi ptr [ %0, %44 ], [ %71, %70 ], [ %0, %75 ], !dbg !854
  %81 = icmp eq ptr %49, %80, !dbg !855
  br i1 %81, label %104, label %82, !dbg !858

82:                                               ; preds = %79
  %83 = load ptr, ptr %80, align 8, !dbg !859, !tbaa !20
  %84 = icmp eq ptr %83, %49, !dbg !905
  br i1 %84, label %94, label %85, !dbg !910

85:                                               ; preds = %82, %85
  %86 = phi i64 [ %88, %85 ], [ 0, %82 ]
  %87 = phi ptr [ %90, %85 ], [ %49, %82 ]
  %88 = add nuw nsw i64 %86, 1, !dbg !911
  %89 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %87, i64 0, i32 1, !dbg !912
  %90 = load ptr, ptr %89, align 8, !dbg !912, !tbaa !26
  %91 = icmp eq ptr %90, %83, !dbg !905
  br i1 %91, label %92, label %85, !dbg !910, !llvm.loop !914

92:                                               ; preds = %85
  %93 = add nuw nsw i64 %86, 2, !dbg !916
  br label %94, !dbg !916

94:                                               ; preds = %92, %82
  %95 = phi i64 [ 1, %82 ], [ %93, %92 ], !dbg !917
  %96 = sub i64 %45, %95, !dbg !918
  store i64 %96, ptr %10, align 8, !dbg !918, !tbaa !116
  %97 = add i64 %47, %95, !dbg !919
  %98 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %83, i64 0, i32 1, !dbg !861
  %99 = load ptr, ptr %98, align 8, !dbg !861, !tbaa !26
  %100 = load ptr, ptr %49, align 8, !dbg !863, !tbaa !20
  %101 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %100, i64 0, i32 1, !dbg !864
  store ptr %99, ptr %101, align 8, !dbg !865, !tbaa !26
  store ptr %100, ptr %99, align 8, !dbg !866, !tbaa !20
  %102 = load ptr, ptr %2, align 8, !dbg !867, !tbaa !20
  %103 = getelementptr inbounds %"struct.std::__1::__list_node_base", ptr %102, i64 0, i32 1, !dbg !869
  store ptr %49, ptr %103, align 8, !dbg !870, !tbaa !26
  store ptr %102, ptr %49, align 8, !dbg !871, !tbaa !20
  store ptr %83, ptr %2, align 8, !dbg !872, !tbaa !20
  store ptr %2, ptr %98, align 8, !dbg !873, !tbaa !26
  br label %104, !dbg !874

104:                                              ; preds = %94, %79
  %105 = phi i64 [ %96, %94 ], [ %45, %79 ]
  %106 = phi i64 [ %97, %94 ], [ %47, %79 ]
  %107 = phi ptr [ %80, %94 ], [ %49, %79 ], !dbg !854
  %108 = icmp eq ptr %107, %0, !dbg !827
  br i1 %108, label %51, label %44, !dbg !830, !llvm.loop !875
}

; Function Attrs: mustprogress nofree nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define internal fastcc noundef ptr @"_ZNSt3__112forward_listIiNS_9allocatorIiEEE6__sortIZ16forward_list_opsiE3$_0EEPNS_19__forward_list_nodeIiPvEES9_lRT_"(ptr noundef %0, i64 noundef %1) unnamed_addr #4 align 2 personality ptr @__gxx_personality_v0 !dbg !920 {
  switch i64 %1, label %11 [
    i64 0, label %81
    i64 1, label %81
    i64 2, label %3
  ], !dbg !922

3:                                                ; preds = %2
  %4 = load ptr, ptr %0, align 8, !dbg !923, !tbaa !603
  %5 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %4, i64 0, i32 1, !dbg !924
  %6 = load i32, ptr %5, align 4, !dbg !926, !tbaa !81
  %7 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %0, i64 0, i32 1, !dbg !927
  %8 = load i32, ptr %7, align 4, !dbg !929, !tbaa !81
  %9 = icmp sgt i32 %6, %8, !dbg !930
  br i1 %9, label %10, label %81, !dbg !933

10:                                               ; preds = %3
  store ptr %0, ptr %4, align 8, !dbg !934, !tbaa !603
  store ptr null, ptr %0, align 8, !dbg !935, !tbaa !603
  br label %81, !dbg !936

11:                                               ; preds = %2
  %12 = sdiv i64 %1, 2, !dbg !937
  %13 = sub nsw i64 %1, %12, !dbg !938
  %14 = icmp sgt i64 %1, 3, !dbg !939
  br i1 %14, label %15, label %21, !dbg !943

15:                                               ; preds = %11, %15
  %16 = phi i64 [ %18, %15 ], [ %12, %11 ]
  %17 = phi ptr [ %19, %15 ], [ %0, %11 ]
  %18 = add nsw i64 %16, -1, !dbg !944
  %19 = load ptr, ptr %17, align 8, !dbg !945, !tbaa !603
  %20 = icmp ugt i64 %18, 1, !dbg !939
  br i1 %20, label %15, label %21, !dbg !943, !llvm.loop !947

21:                                               ; preds = %15, %11
  %22 = phi ptr [ %0, %11 ], [ %19, %15 ]
  %23 = load ptr, ptr %22, align 8, !dbg !949, !tbaa !603
  store ptr null, ptr %22, align 8, !dbg !950, !tbaa !603
  %24 = tail call fastcc noundef ptr @"_ZNSt3__112forward_listIiNS_9allocatorIiEEE6__sortIZ16forward_list_opsiE3$_0EEPNS_19__forward_list_nodeIiPvEES9_lRT_"(ptr noundef %0, i64 noundef %12), !dbg !951
  %25 = tail call fastcc noundef ptr @"_ZNSt3__112forward_listIiNS_9allocatorIiEEE6__sortIZ16forward_list_opsiE3$_0EEPNS_19__forward_list_nodeIiPvEES9_lRT_"(ptr noundef %23, i64 noundef %13), !dbg !952
  %26 = icmp eq ptr %24, null, !dbg !953
  br i1 %26, label %81, label %27, !dbg !956

27:                                               ; preds = %21
  %28 = icmp eq ptr %25, null, !dbg !957
  br i1 %28, label %81, label %29, !dbg !958

29:                                               ; preds = %27
  %30 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %25, i64 0, i32 1, !dbg !959
  %31 = load i32, ptr %30, align 4, !dbg !961, !tbaa !81
  %32 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %24, i64 0, i32 1, !dbg !962
  %33 = load i32, ptr %32, align 4, !dbg !964, !tbaa !81
  %34 = icmp sgt i32 %31, %33, !dbg !965
  br i1 %34, label %35, label %44, !dbg !967

35:                                               ; preds = %29, %39
  %36 = phi ptr [ %37, %39 ], [ %25, %29 ], !dbg !968
  %37 = load ptr, ptr %36, align 8, !dbg !969, !tbaa !603
  %38 = icmp eq ptr %37, null, !dbg !970
  br i1 %38, label %43, label %39, !dbg !971

39:                                               ; preds = %35
  %40 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %37, i64 0, i32 1, !dbg !972
  %41 = load i32, ptr %40, align 4, !dbg !974, !tbaa !81
  %42 = icmp sgt i32 %41, %33, !dbg !975
  br i1 %42, label %35, label %43, !dbg !977, !llvm.loop !978

43:                                               ; preds = %39, %35
  store ptr %24, ptr %36, align 8, !dbg !980, !tbaa !603
  br label %44, !dbg !981

44:                                               ; preds = %43, %29
  %45 = phi ptr [ %37, %43 ], [ %25, %29 ]
  %46 = phi ptr [ %25, %43 ], [ %24, %29 ], !dbg !968
  %47 = load ptr, ptr %24, align 8, !dbg !968, !tbaa !603
  %48 = icmp ne ptr %47, null, !dbg !982
  %49 = icmp ne ptr %45, null, !dbg !983
  %50 = and i1 %49, %48, !dbg !983
  br i1 %50, label %51, label %76, !dbg !984

51:                                               ; preds = %44, %70
  %52 = phi ptr [ %72, %70 ], [ %47, %44 ]
  %53 = phi ptr [ %52, %70 ], [ %24, %44 ]
  %54 = phi ptr [ %71, %70 ], [ %45, %44 ]
  %55 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %54, i64 0, i32 1, !dbg !985
  %56 = load i32, ptr %55, align 4, !dbg !987, !tbaa !81
  %57 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %52, i64 0, i32 1, !dbg !988
  %58 = load i32, ptr %57, align 4, !dbg !990, !tbaa !81
  %59 = icmp sgt i32 %56, %58, !dbg !991
  br i1 %59, label %60, label %70, !dbg !993

60:                                               ; preds = %51, %64
  %61 = phi ptr [ %62, %64 ], [ %54, %51 ], !dbg !968
  %62 = load ptr, ptr %61, align 8, !dbg !994, !tbaa !603
  %63 = icmp eq ptr %62, null, !dbg !995
  br i1 %63, label %68, label %64, !dbg !996

64:                                               ; preds = %60
  %65 = getelementptr inbounds %"struct.std::__1::__forward_list_node", ptr %62, i64 0, i32 1, !dbg !997
  %66 = load i32, ptr %65, align 4, !dbg !999, !tbaa !81
  %67 = icmp sgt i32 %66, %58, !dbg !1000
  br i1 %67, label %60, label %68, !dbg !1002, !llvm.loop !1003

68:                                               ; preds = %64, %60
  store ptr %54, ptr %53, align 8, !dbg !1005, !tbaa !603
  %69 = load ptr, ptr %61, align 8, !dbg !1006, !tbaa !603
  store ptr %52, ptr %61, align 8, !dbg !1007, !tbaa !603
  br label %70, !dbg !1008

70:                                               ; preds = %68, %51
  %71 = phi ptr [ %69, %68 ], [ %54, %51 ], !dbg !968
  %72 = load ptr, ptr %52, align 8, !dbg !968, !tbaa !603
  %73 = icmp ne ptr %72, null, !dbg !982
  %74 = icmp ne ptr %71, null, !dbg !983
  %75 = select i1 %73, i1 %74, i1 false, !dbg !983
  br i1 %75, label %51, label %76, !dbg !984, !llvm.loop !1009

76:                                               ; preds = %70, %44
  %77 = phi ptr [ %45, %44 ], [ %71, %70 ], !dbg !968
  %78 = phi ptr [ %24, %44 ], [ %52, %70 ], !dbg !968
  %79 = phi i1 [ %49, %44 ], [ %74, %70 ], !dbg !983
  br i1 %79, label %80, label %81, !dbg !1011

80:                                               ; preds = %76
  store ptr %77, ptr %78, align 8, !dbg !1012, !tbaa !603
  br label %81, !dbg !1013

81:                                               ; preds = %80, %76, %27, %21, %3, %10, %2, %2
  %82 = phi ptr [ %0, %2 ], [ %0, %2 ], [ %4, %10 ], [ %0, %3 ], [ %25, %21 ], [ %24, %27 ], [ %46, %80 ], [ %46, %76 ], !dbg !1014
  ret ptr %82, !dbg !1015
}

; Function Attrs: mustprogress nofree nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define internal fastcc ptr @"_ZNSt3__14listIdNS_9allocatorIdEEE6__sortIZ14list_sort_descRS3_E3$_0EENS_15__list_iteratorIdPvEES9_S9_mRT_"(ptr %0, ptr %1, i64 noundef %2) unnamed_addr #4 align 2 !dbg !1016 {
  switch i64 %2, label %18 [
    i64 0, label %115
    i64 1, label %115
    i64 2, label %4
  ], !dbg !1017

4:                                                ; preds = %3
  %5 = load ptr, ptr %1, align 8, !dbg !1018, !tbaa !1021
  %6 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %5, i64 0, i32 1, !dbg !1022
  %7 = load double, ptr %6, align 8, !dbg !1027, !tbaa !1028
  %8 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %0, i64 0, i32 1, !dbg !1030
  %9 = load double, ptr %8, align 8, !dbg !1033, !tbaa !1028
  %10 = fcmp ogt double %7, %9, !dbg !1034
  br i1 %10, label %11, label %115, !dbg !1037

11:                                               ; preds = %4
  %12 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %5, i64 0, i32 1, !dbg !1038
  %13 = load ptr, ptr %12, align 8, !dbg !1038, !tbaa !1041
  %14 = load ptr, ptr %5, align 8, !dbg !1042, !tbaa !1021
  %15 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %14, i64 0, i32 1, !dbg !1043
  store ptr %13, ptr %15, align 8, !dbg !1044, !tbaa !1041
  store ptr %14, ptr %13, align 8, !dbg !1045, !tbaa !1021
  %16 = load ptr, ptr %0, align 8, !dbg !1046, !tbaa !1021
  %17 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %16, i64 0, i32 1, !dbg !1049
  store ptr %5, ptr %17, align 8, !dbg !1050, !tbaa !1041
  store ptr %16, ptr %5, align 8, !dbg !1051, !tbaa !1021
  store ptr %5, ptr %0, align 8, !dbg !1052, !tbaa !1021
  store ptr %0, ptr %12, align 8, !dbg !1053, !tbaa !1041
  br label %115

18:                                               ; preds = %3
  %19 = lshr i64 %2, 1, !dbg !1054
  br label %20, !dbg !1055

20:                                               ; preds = %18, %20
  %21 = phi i64 [ %25, %20 ], [ %19, %18 ]
  %22 = phi ptr [ %24, %20 ], [ %0, %18 ]
  %23 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %22, i64 0, i32 1, !dbg !1062
  %24 = load ptr, ptr %23, align 8, !dbg !1062, !tbaa !1041
  %25 = add nsw i64 %21, -1, !dbg !1065
  %26 = icmp ugt i64 %21, 1, !dbg !1066
  br i1 %26, label %20, label %27, !dbg !1055, !llvm.loop !1067

27:                                               ; preds = %20
  %28 = tail call fastcc ptr @"_ZNSt3__14listIdNS_9allocatorIdEEE6__sortIZ14list_sort_descRS3_E3$_0EENS_15__list_iteratorIdPvEES9_S9_mRT_"(ptr %0, ptr %24, i64 noundef %19), !dbg !1069
  %29 = sub i64 %2, %19, !dbg !1070
  %30 = tail call fastcc ptr @"_ZNSt3__14listIdNS_9allocatorIdEEE6__sortIZ14list_sort_descRS3_E3$_0EENS_15__list_iteratorIdPvEES9_S9_mRT_"(ptr %24, ptr %1, i64 noundef %29), !dbg !1071
  %31 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %30, i64 0, i32 1, !dbg !1072
  %32 = load double, ptr %31, align 8, !dbg !1075, !tbaa !1028
  %33 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %28, i64 0, i32 1, !dbg !1076
  %34 = load double, ptr %33, align 8, !dbg !1079, !tbaa !1028
  %35 = fcmp ogt double %32, %34, !dbg !1080
  br i1 %35, label %36, label %60, !dbg !1082

36:                                               ; preds = %27
  %37 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %30, i64 0, i32 1, !dbg !1083
  %38 = load ptr, ptr %37, align 8, !dbg !1083, !tbaa !1041
  %39 = icmp eq ptr %38, %1, !dbg !1088
  br i1 %39, label %49, label %40, !dbg !1093

40:                                               ; preds = %36, %45
  %41 = phi ptr [ %47, %45 ], [ %38, %36 ]
  %42 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %41, i64 0, i32 1, !dbg !1094
  %43 = load double, ptr %42, align 8, !dbg !1097, !tbaa !1028
  %44 = fcmp ogt double %43, %34, !dbg !1098
  br i1 %44, label %45, label %49, !dbg !1100

45:                                               ; preds = %40
  %46 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %41, i64 0, i32 1, !dbg !1101
  %47 = load ptr, ptr %46, align 8, !dbg !1101, !tbaa !1041
  %48 = icmp eq ptr %47, %1, !dbg !1088
  br i1 %48, label %49, label %40, !dbg !1093, !llvm.loop !1103

49:                                               ; preds = %40, %45, %36
  %50 = phi ptr [ %1, %36 ], [ %1, %45 ], [ %41, %40 ], !dbg !1105
  %51 = load ptr, ptr %50, align 8, !dbg !1106, !tbaa !1021
  %52 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %51, i64 0, i32 1, !dbg !1107
  %53 = load ptr, ptr %52, align 8, !dbg !1107, !tbaa !1041
  %54 = load ptr, ptr %30, align 8, !dbg !1109, !tbaa !1021
  %55 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %54, i64 0, i32 1, !dbg !1110
  store ptr %53, ptr %55, align 8, !dbg !1111, !tbaa !1041
  store ptr %54, ptr %53, align 8, !dbg !1112, !tbaa !1021
  %56 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %28, i64 0, i32 1, !dbg !1113
  %57 = load ptr, ptr %56, align 8, !dbg !1113, !tbaa !1041
  %58 = load ptr, ptr %28, align 8, !dbg !1118, !tbaa !1021
  %59 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %58, i64 0, i32 1, !dbg !1120
  store ptr %30, ptr %59, align 8, !dbg !1121, !tbaa !1041
  store ptr %58, ptr %30, align 8, !dbg !1122, !tbaa !1021
  store ptr %51, ptr %28, align 8, !dbg !1123, !tbaa !1021
  store ptr %28, ptr %52, align 8, !dbg !1124, !tbaa !1041
  br label %63, !dbg !1125

60:                                               ; preds = %27
  %61 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %28, i64 0, i32 1, !dbg !1126
  %62 = load ptr, ptr %61, align 8, !dbg !1126, !tbaa !1041
  br label %63

63:                                               ; preds = %60, %49
  %64 = phi ptr [ %57, %49 ], [ %62, %60 ], !dbg !1105
  %65 = phi ptr [ %50, %49 ], [ %30, %60 ], !dbg !1105
  %66 = phi ptr [ %30, %49 ], [ %28, %60 ], !dbg !1105
  %67 = icmp ne ptr %64, %65, !dbg !1128
  %68 = icmp ne ptr %65, %1
  %69 = select i1 %67, i1 %68, i1 false, !dbg !1131
  br i1 %69, label %70, label %115, !dbg !1131

70:                                               ; preds = %63, %108
  %71 = phi ptr [ %111, %108 ], [ %65, %63 ]
  %72 = phi ptr [ %110, %108 ], [ %65, %63 ]
  %73 = phi ptr [ %109, %108 ], [ %64, %63 ]
  %74 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %71, i64 0, i32 1, !dbg !1132
  %75 = load double, ptr %74, align 8, !dbg !1135, !tbaa !1028
  %76 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %73, i64 0, i32 1, !dbg !1136
  %77 = load double, ptr %76, align 8, !dbg !1139, !tbaa !1028
  %78 = fcmp ogt double %75, %77, !dbg !1140
  br i1 %78, label %79, label %105, !dbg !1142

79:                                               ; preds = %70
  %80 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %71, i64 0, i32 1, !dbg !1143
  %81 = load ptr, ptr %80, align 8, !dbg !1143, !tbaa !1041
  %82 = icmp eq ptr %81, %1, !dbg !1148
  br i1 %82, label %92, label %83, !dbg !1151

83:                                               ; preds = %79, %88
  %84 = phi ptr [ %90, %88 ], [ %81, %79 ]
  %85 = getelementptr inbounds %"struct.std::__1::__list_node.36", ptr %84, i64 0, i32 1, !dbg !1152
  %86 = load double, ptr %85, align 8, !dbg !1155, !tbaa !1028
  %87 = fcmp ogt double %86, %77, !dbg !1156
  br i1 %87, label %88, label %92, !dbg !1158

88:                                               ; preds = %83
  %89 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %84, i64 0, i32 1, !dbg !1159
  %90 = load ptr, ptr %89, align 8, !dbg !1159, !tbaa !1041
  %91 = icmp eq ptr %90, %1, !dbg !1148
  br i1 %91, label %92, label %83, !dbg !1151, !llvm.loop !1161

92:                                               ; preds = %83, %88, %79
  %93 = phi ptr [ %1, %79 ], [ %1, %88 ], [ %84, %83 ], !dbg !1105
  %94 = load ptr, ptr %93, align 8, !dbg !1163, !tbaa !1021
  %95 = icmp eq ptr %72, %71, !dbg !1164
  %96 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %94, i64 0, i32 1, !dbg !1166
  %97 = load ptr, ptr %96, align 8, !dbg !1166, !tbaa !1041
  %98 = load ptr, ptr %71, align 8, !dbg !1168, !tbaa !1021
  %99 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %98, i64 0, i32 1, !dbg !1169
  store ptr %97, ptr %99, align 8, !dbg !1170, !tbaa !1041
  store ptr %98, ptr %97, align 8, !dbg !1171, !tbaa !1021
  %100 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %73, i64 0, i32 1, !dbg !1172
  %101 = load ptr, ptr %100, align 8, !dbg !1172, !tbaa !1041
  %102 = select i1 %95, ptr %93, ptr %72, !dbg !1177
  %103 = load ptr, ptr %73, align 8, !dbg !1178, !tbaa !1021
  %104 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %103, i64 0, i32 1, !dbg !1180
  store ptr %71, ptr %104, align 8, !dbg !1181, !tbaa !1041
  store ptr %103, ptr %71, align 8, !dbg !1182, !tbaa !1021
  store ptr %94, ptr %73, align 8, !dbg !1183, !tbaa !1021
  store ptr %73, ptr %96, align 8, !dbg !1184, !tbaa !1041
  br label %108, !dbg !1185

105:                                              ; preds = %70
  %106 = getelementptr inbounds %"struct.std::__1::__list_node_base.20", ptr %73, i64 0, i32 1, !dbg !1186
  %107 = load ptr, ptr %106, align 8, !dbg !1186, !tbaa !1041
  br label %108

108:                                              ; preds = %105, %92
  %109 = phi ptr [ %101, %92 ], [ %107, %105 ], !dbg !1105
  %110 = phi ptr [ %102, %92 ], [ %72, %105 ], !dbg !1105
  %111 = phi ptr [ %93, %92 ], [ %71, %105 ], !dbg !1105
  %112 = icmp ne ptr %109, %110, !dbg !1128
  %113 = icmp ne ptr %111, %1
  %114 = select i1 %112, i1 %113, i1 false, !dbg !1131
  br i1 %114, label %70, label %115, !dbg !1131, !llvm.loop !1188

115:                                              ; preds = %108, %63, %4, %3, %3, %11
  %116 = phi ptr [ %5, %11 ], [ %0, %3 ], [ %0, %3 ], [ %0, %4 ], [ %66, %63 ], [ %66, %108 ], !dbg !1105
  ret ptr %116, !dbg !1191
}

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nounwind }
attributes #8 = { builtin allocsize(0) }
attributes #9 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s03_list_forward_list.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "list_splice_merge", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 3, scope: !8)
!12 = !DILocation(line: 303, column: 9, scope: !13, inlinedAt: !15)
!13 = distinct !DISubprogram(name: "__list_node_base", scope: !14, file: !14, line: 302, type: !9, scopeLine: 304, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/list", directory: "")
!15 = distinct !DILocation(line: 606, column: 33, scope: !16, inlinedAt: !17)
!16 = distinct !DISubprogram(name: "__list_imp", scope: !14, file: !14, line: 606, type: !9, scopeLine: 607, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = distinct !DILocation(line: 702, column: 25, scope: !18, inlinedAt: !19)
!18 = distinct !DISubprogram(name: "list", scope: !14, file: !14, line: 702, type: !9, scopeLine: 702, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!19 = distinct !DILocation(line: 5, column: 18, scope: !8)
!20 = !{!21, !22, i64 0}
!21 = !{!"_ZTSNSt3__116__list_node_baseIiPvEE", !22, i64 0, !22, i64 8}
!22 = !{!"any pointer", !23, i64 0}
!23 = !{!"omnipotent char", !24, i64 0}
!24 = !{!"Simple C++ TBAA"}
!25 = !DILocation(line: 304, column: 9, scope: !13, inlinedAt: !15)
!26 = !{!21, !22, i64 8}
!27 = !DILocation(line: 607, column: 7, scope: !16, inlinedAt: !17)
!28 = !DILocation(line: 54, column: 9, scope: !29, inlinedAt: !31)
!29 = distinct !DISubprogram(name: "__compressed_pair_elem<int, void>", scope: !30, file: !30, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!30 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!31 = distinct !DILocation(line: 119, column: 9, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__compressed_pair<int, std::__1::__default_init_tag>", scope: !30, file: !30, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = distinct !DILocation(line: 607, column: 7, scope: !16, inlinedAt: !17)
!34 = !{!35, !36, i64 0}
!35 = !{!"_ZTSNSt3__122__compressed_pair_elemImLi0ELb0EEE", !36, i64 0}
!36 = !{!"long", !23, i64 0}
!37 = !DILocation(line: 303, column: 9, scope: !13, inlinedAt: !38)
!38 = distinct !DILocation(line: 606, column: 33, scope: !16, inlinedAt: !39)
!39 = distinct !DILocation(line: 702, column: 25, scope: !18, inlinedAt: !40)
!40 = distinct !DILocation(line: 5, column: 21, scope: !8)
!41 = !DILocation(line: 304, column: 9, scope: !13, inlinedAt: !38)
!42 = !DILocation(line: 607, column: 7, scope: !16, inlinedAt: !39)
!43 = !DILocation(line: 54, column: 9, scope: !29, inlinedAt: !44)
!44 = distinct !DILocation(line: 119, column: 9, scope: !32, inlinedAt: !45)
!45 = distinct !DILocation(line: 607, column: 7, scope: !16, inlinedAt: !39)
!46 = !DILocation(line: 6, column: 21, scope: !8)
!47 = !DILocation(line: 6, column: 3, scope: !8)
!48 = !DILocation(line: 529, column: 77, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "begin", scope: !14, file: !14, line: 529, type: !9, scopeLine: 529, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 774, column: 67, scope: !51, inlinedAt: !52)
!51 = distinct !DISubprogram(name: "begin", scope: !14, file: !14, line: 774, type: !9, scopeLine: 774, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = distinct !DILocation(line: 1558, column: 21, scope: !53, inlinedAt: !54)
!53 = distinct !DISubprogram(name: "merge<std::__1::__less<void, void> >", scope: !14, file: !14, line: 1556, type: !9, scopeLine: 1556, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!54 = distinct !DILocation(line: 1551, column: 3, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "merge", scope: !14, file: !14, line: 1550, type: !9, scopeLine: 1550, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = distinct !DILocation(line: 7, column: 5, scope: !8)
!57 = !{!58, !22, i64 8}
!58 = !{!"_ZTSNSt3__110__list_impIiNS_9allocatorIiEEEE", !21, i64 0, !59, i64 16}
!59 = !{!"_ZTSNSt3__117__compressed_pairImNS_9allocatorINS_11__list_nodeIiPvEEEEEE", !35, i64 0}
!60 = !DILocation(line: 529, column: 77, scope: !49, inlinedAt: !61)
!61 = distinct !DILocation(line: 774, column: 67, scope: !51, inlinedAt: !62)
!62 = distinct !DILocation(line: 1560, column: 25, scope: !53, inlinedAt: !54)
!63 = !DILocation(line: 403, column: 23, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "operator==", scope: !14, file: !14, line: 402, type: !9, scopeLine: 402, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = distinct !DILocation(line: 406, column: 18, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "operator!=", scope: !14, file: !14, line: 405, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = distinct !DILocation(line: 1562, column: 17, scope: !53, inlinedAt: !54)
!68 = !DILocation(line: 1562, column: 25, scope: !53, inlinedAt: !54)
!69 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "__get_value", scope: !14, file: !14, line: 326, type: !9, scopeLine: 326, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = distinct !DILocation(line: 377, column: 83, scope: !72, inlinedAt: !73)
!72 = distinct !DISubprogram(name: "operator*", scope: !14, file: !14, line: 377, type: !9, scopeLine: 377, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = distinct !DILocation(line: 1563, column: 18, scope: !53, inlinedAt: !54)
!74 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !75)
!75 = distinct !DILocation(line: 377, column: 83, scope: !72, inlinedAt: !76)
!76 = distinct !DILocation(line: 1563, column: 25, scope: !53, inlinedAt: !54)
!77 = !DILocation(line: 41, column: 12, scope: !78, inlinedAt: !80)
!78 = distinct !DISubprogram(name: "operator()<int, int>", scope: !79, file: !79, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!80 = distinct !DILocation(line: 1563, column: 11, scope: !53, inlinedAt: !54)
!81 = !{!82, !82, i64 0}
!82 = !{!"int", !23, i64 0}
!83 = !DILocation(line: 41, column: 20, scope: !78, inlinedAt: !80)
!84 = !DILocation(line: 41, column: 18, scope: !78, inlinedAt: !80)
!85 = !DILocation(line: 1563, column: 11, scope: !53, inlinedAt: !54)
!86 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !88)
!87 = distinct !DISubprogram(name: "operator++", scope: !14, file: !14, line: 382, type: !9, scopeLine: 382, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = distinct !DILocation(line: 49, column: 7, scope: !89, inlinedAt: !91)
!89 = distinct !DISubprogram(name: "__advance<std::__1::__list_iterator<int, void *> >", scope: !90, file: !90, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/advance.h", directory: "")
!91 = distinct !DILocation(line: 71, column: 3, scope: !92, inlinedAt: !93)
!92 = distinct !DISubprogram(name: "advance<std::__1::__list_iterator<int, void *>, long, long, void>", scope: !90, file: !90, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = distinct !DILocation(line: 35, column: 3, scope: !94, inlinedAt: !96)
!94 = distinct !DISubprogram(name: "next<std::__1::__list_iterator<int, void *>, 0>", scope: !95, file: !95, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/next.h", directory: "")
!96 = distinct !DILocation(line: 1565, column: 26, scope: !53, inlinedAt: !54)
!97 = !DILocation(line: 403, column: 23, scope: !64, inlinedAt: !98)
!98 = distinct !DILocation(line: 406, column: 18, scope: !66, inlinedAt: !99)
!99 = distinct !DILocation(line: 1566, column: 21, scope: !53, inlinedAt: !54)
!100 = !DILocation(line: 1566, column: 29, scope: !53, inlinedAt: !54)
!101 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !102)
!102 = distinct !DILocation(line: 377, column: 83, scope: !72, inlinedAt: !103)
!103 = distinct !DILocation(line: 1566, column: 39, scope: !53, inlinedAt: !54)
!104 = !DILocation(line: 41, column: 12, scope: !78, inlinedAt: !105)
!105 = distinct !DILocation(line: 1566, column: 32, scope: !53, inlinedAt: !54)
!106 = !DILocation(line: 41, column: 18, scope: !78, inlinedAt: !105)
!107 = !DILocation(line: 1566, column: 9, scope: !53, inlinedAt: !54)
!108 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !109)
!109 = distinct !DILocation(line: 1566, column: 54, scope: !53, inlinedAt: !54)
!110 = !DILocation(line: 1566, column: 68, scope: !53, inlinedAt: !54)
!111 = distinct !{!111, !107, !112, !113}
!112 = !DILocation(line: 1567, column: 11, scope: !53, inlinedAt: !54)
!113 = !{!"llvm.loop.mustprogress"}
!114 = !DILocation(line: 0, scope: !53, inlinedAt: !54)
!115 = !DILocation(line: 1568, column: 22, scope: !53, inlinedAt: !54)
!116 = !{!36, !36, i64 0}
!117 = !DILocation(line: 1569, column: 20, scope: !53, inlinedAt: !54)
!118 = !DILocation(line: 1571, column: 43, scope: !53, inlinedAt: !54)
!119 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !121)
!120 = distinct !DISubprogram(name: "__unlink_nodes", scope: !14, file: !14, line: 600, type: !9, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!121 = distinct !DILocation(line: 1573, column: 9, scope: !53, inlinedAt: !54)
!122 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !121)
!123 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !121)
!124 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !121)
!125 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !121)
!126 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !127)
!127 = distinct !DILocation(line: 49, column: 7, scope: !89, inlinedAt: !128)
!128 = distinct !DILocation(line: 71, column: 3, scope: !92, inlinedAt: !129)
!129 = distinct !DILocation(line: 35, column: 3, scope: !94, inlinedAt: !130)
!130 = distinct !DILocation(line: 1574, column: 16, scope: !53, inlinedAt: !54)
!131 = !DILocation(line: 973, column: 8, scope: !132, inlinedAt: !133)
!132 = distinct !DISubprogram(name: "__link_nodes", scope: !14, file: !14, line: 972, type: !9, scopeLine: 972, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!133 = distinct !DILocation(line: 1575, column: 9, scope: !53, inlinedAt: !54)
!134 = !DILocation(line: 973, column: 17, scope: !132, inlinedAt: !133)
!135 = !DILocation(line: 973, column: 25, scope: !132, inlinedAt: !133)
!136 = !DILocation(line: 974, column: 25, scope: !132, inlinedAt: !133)
!137 = !DILocation(line: 975, column: 25, scope: !132, inlinedAt: !133)
!138 = !DILocation(line: 976, column: 25, scope: !132, inlinedAt: !133)
!139 = !DILocation(line: 1577, column: 7, scope: !53, inlinedAt: !54)
!140 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !141)
!141 = distinct !DILocation(line: 1578, column: 9, scope: !53, inlinedAt: !54)
!142 = distinct !{!142, !143, !144, !113}
!143 = !DILocation(line: 1562, column: 5, scope: !53, inlinedAt: !54)
!144 = !DILocation(line: 1579, column: 5, scope: !53, inlinedAt: !54)
!145 = !DILocation(line: 527, column: 70, scope: !146, inlinedAt: !147)
!146 = distinct !DISubprogram(name: "empty", scope: !14, file: !14, line: 527, type: !9, scopeLine: 527, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = distinct !DILocation(line: 769, column: 99, scope: !148, inlinedAt: !149)
!148 = distinct !DISubprogram(name: "empty", scope: !14, file: !14, line: 769, type: !9, scopeLine: 769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = distinct !DILocation(line: 1456, column: 12, scope: !150, inlinedAt: !151)
!150 = distinct !DISubprogram(name: "splice", scope: !14, file: !14, line: 1453, type: !9, scopeLine: 1453, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!151 = distinct !DILocation(line: 1580, column: 5, scope: !53, inlinedAt: !54)
!152 = !DILocation(line: 1456, column: 7, scope: !150, inlinedAt: !151)
!153 = !DILocation(line: 1457, column: 37, scope: !150, inlinedAt: !151)
!154 = !DILocation(line: 1458, column: 37, scope: !150, inlinedAt: !151)
!155 = !{!58, !22, i64 0}
!156 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !157)
!157 = distinct !DILocation(line: 1459, column: 5, scope: !150, inlinedAt: !151)
!158 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !157)
!159 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !157)
!160 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !157)
!161 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !157)
!162 = !DILocation(line: 973, column: 8, scope: !132, inlinedAt: !163)
!163 = distinct !DILocation(line: 1460, column: 5, scope: !150, inlinedAt: !151)
!164 = !DILocation(line: 973, column: 17, scope: !132, inlinedAt: !163)
!165 = !DILocation(line: 973, column: 25, scope: !132, inlinedAt: !163)
!166 = !DILocation(line: 974, column: 25, scope: !132, inlinedAt: !163)
!167 = !DILocation(line: 975, column: 25, scope: !132, inlinedAt: !163)
!168 = !DILocation(line: 976, column: 25, scope: !132, inlinedAt: !163)
!169 = !DILocation(line: 1461, column: 18, scope: !150, inlinedAt: !151)
!170 = !DILocation(line: 1462, column: 16, scope: !150, inlinedAt: !151)
!171 = !DILocation(line: 1463, column: 3, scope: !150, inlinedAt: !151)
!172 = !DILocation(line: 271, column: 10, scope: !173, inlinedAt: !175)
!173 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !174, file: !174, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!174 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!175 = distinct !DILocation(line: 295, column: 10, scope: !176, inlinedAt: !177)
!176 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !174, file: !174, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!177 = distinct !DILocation(line: 125, column: 32, scope: !178, inlinedAt: !180)
!178 = distinct !DISubprogram(name: "allocate", scope: !179, file: !179, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!179 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!180 = distinct !DILocation(line: 269, column: 16, scope: !181, inlinedAt: !183)
!181 = distinct !DISubprogram(name: "allocate", scope: !182, file: !182, line: 268, type: !9, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!182 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!183 = distinct !DILocation(line: 56, column: 16, scope: !184, inlinedAt: !186)
!184 = distinct !DISubprogram(name: "__allocation_guard<std::__1::allocator<std::__1::__list_node<int, void *> > >", scope: !185, file: !185, line: 53, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!185 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocation_guard.h", directory: "")
!186 = distinct !DILocation(line: 556, column: 42, scope: !187, inlinedAt: !188)
!187 = distinct !DISubprogram(name: "__create_node<int>", scope: !14, file: !14, line: 554, type: !9, scopeLine: 554, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!188 = distinct !DILocation(line: 1274, column: 33, scope: !189, inlinedAt: !190)
!189 = distinct !DISubprogram(name: "push_back", scope: !14, file: !14, line: 1273, type: !9, scopeLine: 1273, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!190 = distinct !DILocation(line: 6, column: 35, scope: !8)
!191 = !DILocation(line: 6, column: 47, scope: !8)
!192 = !DILocation(line: 307, column: 26, scope: !193, inlinedAt: !194)
!193 = distinct !DISubprogram(name: "__list_node_base", scope: !14, file: !14, line: 306, type: !9, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!194 = distinct !DILocation(line: 339, column: 94, scope: !195, inlinedAt: !196)
!195 = distinct !DISubprogram(name: "__list_node", scope: !14, file: !14, line: 339, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!196 = distinct !DILocation(line: 52, column: 46, scope: !197, inlinedAt: !199)
!197 = distinct !DISubprogram(name: "__construct_at<std::__1::__list_node<int, void *>, std::__1::__list_node_base<int, void *> *&, std::__1::__list_node_base<int, void *> *&, std::__1::__list_node<int, void *> *>", scope: !198, file: !198, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!198 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/construct_at.h", directory: "")
!199 = distinct !DILocation(line: 563, column: 5, scope: !187, inlinedAt: !188)
!200 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !201)
!201 = distinct !DILocation(line: 567, column: 50, scope: !187, inlinedAt: !188)
!202 = !DILocation(line: 173, column: 5, scope: !203, inlinedAt: !204)
!203 = distinct !DISubprogram(name: "construct<int, int>", scope: !179, file: !179, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!204 = distinct !DILocation(line: 296, column: 9, scope: !205, inlinedAt: !206)
!205 = distinct !DISubprogram(name: "construct<int, int, void>", scope: !182, file: !182, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!206 = distinct !DILocation(line: 566, column: 5, scope: !187, inlinedAt: !188)
!207 = !DILocation(line: 991, column: 25, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "__link_nodes_at_back", scope: !14, file: !14, line: 990, type: !9, scopeLine: 990, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 1276, column: 3, scope: !189, inlinedAt: !190)
!210 = !DILocation(line: 992, column: 25, scope: !208, inlinedAt: !209)
!211 = !DILocation(line: 993, column: 17, scope: !208, inlinedAt: !209)
!212 = !DILocation(line: 993, column: 25, scope: !208, inlinedAt: !209)
!213 = !DILocation(line: 994, column: 25, scope: !208, inlinedAt: !209)
!214 = !DILocation(line: 1277, column: 3, scope: !189, inlinedAt: !190)
!215 = !DILocation(line: 271, column: 10, scope: !173, inlinedAt: !216)
!216 = distinct !DILocation(line: 295, column: 10, scope: !176, inlinedAt: !217)
!217 = distinct !DILocation(line: 125, column: 32, scope: !178, inlinedAt: !218)
!218 = distinct !DILocation(line: 269, column: 16, scope: !181, inlinedAt: !219)
!219 = distinct !DILocation(line: 56, column: 16, scope: !184, inlinedAt: !220)
!220 = distinct !DILocation(line: 556, column: 42, scope: !187, inlinedAt: !221)
!221 = distinct !DILocation(line: 1274, column: 33, scope: !189, inlinedAt: !222)
!222 = distinct !DILocation(line: 6, column: 55, scope: !8)
!223 = !DILocation(line: 6, column: 71, scope: !8)
!224 = !DILocation(line: 307, column: 26, scope: !193, inlinedAt: !225)
!225 = distinct !DILocation(line: 339, column: 94, scope: !195, inlinedAt: !226)
!226 = distinct !DILocation(line: 52, column: 46, scope: !197, inlinedAt: !227)
!227 = distinct !DILocation(line: 563, column: 5, scope: !187, inlinedAt: !221)
!228 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !229)
!229 = distinct !DILocation(line: 567, column: 50, scope: !187, inlinedAt: !221)
!230 = !DILocation(line: 173, column: 5, scope: !203, inlinedAt: !231)
!231 = distinct !DILocation(line: 296, column: 9, scope: !205, inlinedAt: !232)
!232 = distinct !DILocation(line: 566, column: 5, scope: !187, inlinedAt: !221)
!233 = !DILocation(line: 991, column: 25, scope: !208, inlinedAt: !234)
!234 = distinct !DILocation(line: 1276, column: 3, scope: !189, inlinedAt: !222)
!235 = !DILocation(line: 992, column: 25, scope: !208, inlinedAt: !234)
!236 = !DILocation(line: 993, column: 17, scope: !208, inlinedAt: !234)
!237 = !DILocation(line: 993, column: 25, scope: !208, inlinedAt: !234)
!238 = !DILocation(line: 994, column: 25, scope: !208, inlinedAt: !234)
!239 = !DILocation(line: 1277, column: 3, scope: !189, inlinedAt: !222)
!240 = distinct !{!240, !47, !241, !113}
!241 = !DILocation(line: 6, column: 77, scope: !8)
!242 = !DILocation(line: 13, column: 1, scope: !8)
!243 = !DILocation(line: 6, column: 33, scope: !8)
!244 = !DILocation(line: 6, column: 53, scope: !8)
!245 = !DILocation(line: 8, column: 3, scope: !8)
!246 = !DILocation(line: 303, column: 9, scope: !13, inlinedAt: !247)
!247 = distinct !DILocation(line: 606, column: 33, scope: !16, inlinedAt: !248)
!248 = distinct !DILocation(line: 1066, column: 20, scope: !249, inlinedAt: !250)
!249 = distinct !DISubprogram(name: "list", scope: !14, file: !14, line: 1066, type: !9, scopeLine: 1066, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!250 = distinct !DILocation(line: 8, column: 18, scope: !8)
!251 = !DILocation(line: 304, column: 9, scope: !13, inlinedAt: !247)
!252 = !DILocation(line: 607, column: 7, scope: !16, inlinedAt: !248)
!253 = !DILocation(line: 54, column: 9, scope: !29, inlinedAt: !254)
!254 = distinct !DILocation(line: 119, column: 9, scope: !32, inlinedAt: !255)
!255 = distinct !DILocation(line: 607, column: 7, scope: !16, inlinedAt: !248)
!256 = !DILocation(line: 271, column: 10, scope: !173, inlinedAt: !257)
!257 = distinct !DILocation(line: 295, column: 10, scope: !176, inlinedAt: !258)
!258 = distinct !DILocation(line: 125, column: 32, scope: !178, inlinedAt: !259)
!259 = distinct !DILocation(line: 269, column: 16, scope: !181, inlinedAt: !260)
!260 = distinct !DILocation(line: 56, column: 16, scope: !184, inlinedAt: !261)
!261 = distinct !DILocation(line: 556, column: 42, scope: !262, inlinedAt: !263)
!262 = distinct !DISubprogram(name: "__create_node<const int &>", scope: !14, file: !14, line: 554, type: !9, scopeLine: 554, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!263 = distinct !DILocation(line: 1256, column: 33, scope: !264, inlinedAt: !265)
!264 = distinct !DISubprogram(name: "push_back", scope: !14, file: !14, line: 1255, type: !9, scopeLine: 1255, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!265 = distinct !DILocation(line: 1068, column: 5, scope: !249, inlinedAt: !250)
!266 = !DILocation(line: 307, column: 26, scope: !193, inlinedAt: !267)
!267 = distinct !DILocation(line: 339, column: 94, scope: !195, inlinedAt: !268)
!268 = distinct !DILocation(line: 52, column: 46, scope: !197, inlinedAt: !269)
!269 = distinct !DILocation(line: 563, column: 5, scope: !262, inlinedAt: !263)
!270 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !271)
!271 = distinct !DILocation(line: 567, column: 50, scope: !262, inlinedAt: !263)
!272 = !DILocation(line: 173, column: 5, scope: !273, inlinedAt: !274)
!273 = distinct !DISubprogram(name: "construct<int, const int &>", scope: !179, file: !179, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!274 = distinct !DILocation(line: 296, column: 9, scope: !275, inlinedAt: !276)
!275 = distinct !DISubprogram(name: "construct<int, const int &, void>", scope: !182, file: !182, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!276 = distinct !DILocation(line: 566, column: 5, scope: !262, inlinedAt: !263)
!277 = !DILocation(line: 991, column: 25, scope: !208, inlinedAt: !278)
!278 = distinct !DILocation(line: 1258, column: 3, scope: !264, inlinedAt: !265)
!279 = !DILocation(line: 992, column: 25, scope: !208, inlinedAt: !278)
!280 = !DILocation(line: 993, column: 25, scope: !208, inlinedAt: !278)
!281 = !DILocation(line: 994, column: 25, scope: !208, inlinedAt: !278)
!282 = !DILocation(line: 1259, column: 3, scope: !264, inlinedAt: !265)
!283 = !DILocation(line: 529, column: 77, scope: !49, inlinedAt: !284)
!284 = distinct !DILocation(line: 774, column: 67, scope: !51, inlinedAt: !285)
!285 = distinct !DILocation(line: 9, column: 14, scope: !8)
!286 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !287)
!287 = distinct !DILocation(line: 1459, column: 5, scope: !150, inlinedAt: !288)
!288 = distinct !DILocation(line: 9, column: 5, scope: !8)
!289 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !287)
!290 = !DILocation(line: 973, column: 8, scope: !132, inlinedAt: !291)
!291 = distinct !DILocation(line: 1460, column: 5, scope: !150, inlinedAt: !288)
!292 = !DILocation(line: 973, column: 17, scope: !132, inlinedAt: !291)
!293 = !DILocation(line: 973, column: 25, scope: !132, inlinedAt: !291)
!294 = !DILocation(line: 974, column: 25, scope: !132, inlinedAt: !291)
!295 = !DILocation(line: 975, column: 25, scope: !132, inlinedAt: !291)
!296 = !DILocation(line: 976, column: 25, scope: !132, inlinedAt: !291)
!297 = !DILocation(line: 1461, column: 18, scope: !150, inlinedAt: !288)
!298 = !DILocation(line: 1462, column: 16, scope: !150, inlinedAt: !288)
!299 = !DILocation(line: 1515, column: 3, scope: !300, inlinedAt: !301)
!300 = distinct !DISubprogram(name: "remove_if<(lambda at s03_list_forward_list.cpp:10:15)>", scope: !14, file: !14, line: 1514, type: !9, scopeLine: 1514, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!301 = distinct !DILocation(line: 10, column: 5, scope: !8)
!302 = !DILocation(line: 303, column: 9, scope: !13, inlinedAt: !303)
!303 = distinct !DILocation(line: 610, column: 33, scope: !304, inlinedAt: !305)
!304 = distinct !DISubprogram(name: "__list_imp", scope: !14, file: !14, line: 610, type: !9, scopeLine: 610, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!305 = distinct !DILocation(line: 703, column: 68, scope: !306, inlinedAt: !307)
!306 = distinct !DISubprogram(name: "list", scope: !14, file: !14, line: 703, type: !9, scopeLine: 703, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!307 = distinct !DILocation(line: 1515, column: 21, scope: !300, inlinedAt: !301)
!308 = !DILocation(line: 304, column: 9, scope: !13, inlinedAt: !303)
!309 = !DILocation(line: 610, column: 73, scope: !304, inlinedAt: !305)
!310 = !DILocation(line: 529, column: 77, scope: !49, inlinedAt: !311)
!311 = distinct !DILocation(line: 774, column: 67, scope: !51, inlinedAt: !312)
!312 = distinct !DILocation(line: 1516, column: 23, scope: !300, inlinedAt: !301)
!313 = !DILocation(line: 403, column: 23, scope: !64, inlinedAt: !314)
!314 = distinct !DILocation(line: 406, column: 18, scope: !66, inlinedAt: !315)
!315 = distinct !DILocation(line: 1516, column: 49, scope: !300, inlinedAt: !301)
!316 = !DILocation(line: 1516, column: 3, scope: !300, inlinedAt: !301)
!317 = !DILocation(line: 1069, column: 1, scope: !249, inlinedAt: !250)
!318 = !DILocation(line: 8, column: 18, scope: !8)
!319 = !DILocation(line: 527, column: 70, scope: !146, inlinedAt: !320)
!320 = distinct !DILocation(line: 627, column: 8, scope: !321, inlinedAt: !322)
!321 = distinct !DISubprogram(name: "clear", scope: !14, file: !14, line: 626, type: !9, scopeLine: 626, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!322 = distinct !DILocation(line: 622, column: 3, scope: !323, inlinedAt: !324)
!323 = distinct !DISubprogram(name: "~__list_imp", scope: !14, file: !14, line: 621, type: !9, scopeLine: 621, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!324 = distinct !DILocation(line: 1530, column: 1, scope: !300, inlinedAt: !301)
!325 = !DILocation(line: 627, column: 7, scope: !321, inlinedAt: !322)
!326 = !DILocation(line: 628, column: 33, scope: !321, inlinedAt: !322)
!327 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !328)
!328 = distinct !DILocation(line: 630, column: 5, scope: !321, inlinedAt: !322)
!329 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !328)
!330 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !328)
!331 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !328)
!332 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !328)
!333 = !DILocation(line: 631, column: 12, scope: !321, inlinedAt: !322)
!334 = !DILocation(line: 632, column: 16, scope: !321, inlinedAt: !322)
!335 = !DILocation(line: 632, column: 5, scope: !321, inlinedAt: !322)
!336 = !DILocation(line: 634, column: 34, scope: !321, inlinedAt: !322)
!337 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !339)
!338 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !174, file: !174, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!339 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !341)
!340 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !174, file: !174, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!341 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !343)
!342 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !174, file: !174, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!343 = distinct !DILocation(line: 139, column: 7, scope: !344, inlinedAt: !345)
!344 = distinct !DISubprogram(name: "deallocate", scope: !179, file: !179, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!345 = distinct !DILocation(line: 289, column: 9, scope: !346, inlinedAt: !347)
!346 = distinct !DISubprogram(name: "deallocate", scope: !182, file: !182, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!347 = distinct !DILocation(line: 578, column: 5, scope: !348, inlinedAt: !349)
!348 = distinct !DISubprogram(name: "__delete_node<>", scope: !14, file: !14, line: 572, type: !9, scopeLine: 572, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!349 = distinct !DILocation(line: 635, column: 7, scope: !321, inlinedAt: !322)
!350 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !351)
!351 = distinct !DILocation(line: 377, column: 83, scope: !72, inlinedAt: !352)
!352 = distinct !DILocation(line: 1517, column: 16, scope: !300, inlinedAt: !301)
!353 = !DILocation(line: 1517, column: 16, scope: !300, inlinedAt: !301)
!354 = !DILocation(line: 10, column: 36, scope: !355, inlinedAt: !356)
!355 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!356 = distinct !DILocation(line: 1517, column: 9, scope: !300, inlinedAt: !301)
!357 = !DILocation(line: 10, column: 40, scope: !355, inlinedAt: !356)
!358 = !DILocation(line: 0, scope: !300, inlinedAt: !301)
!359 = !DILocation(line: 1517, column: 9, scope: !300, inlinedAt: !301)
!360 = !DILocation(line: 403, column: 23, scope: !64, inlinedAt: !361)
!361 = distinct !DILocation(line: 406, column: 18, scope: !66, inlinedAt: !362)
!362 = distinct !DILocation(line: 1519, column: 18, scope: !300, inlinedAt: !301)
!363 = !DILocation(line: 1519, column: 25, scope: !300, inlinedAt: !301)
!364 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !365)
!365 = distinct !DILocation(line: 377, column: 83, scope: !72, inlinedAt: !366)
!366 = distinct !DILocation(line: 1519, column: 35, scope: !300, inlinedAt: !301)
!367 = !DILocation(line: 1519, column: 35, scope: !300, inlinedAt: !301)
!368 = !DILocation(line: 10, column: 36, scope: !355, inlinedAt: !369)
!369 = distinct !DILocation(line: 1519, column: 28, scope: !300, inlinedAt: !301)
!370 = !DILocation(line: 10, column: 40, scope: !355, inlinedAt: !369)
!371 = !DILocation(line: 1519, column: 7, scope: !300, inlinedAt: !301)
!372 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !373)
!373 = distinct !DILocation(line: 1519, column: 42, scope: !300, inlinedAt: !301)
!374 = distinct !{!374, !371, !375, !113}
!375 = !DILocation(line: 1520, column: 9, scope: !300, inlinedAt: !301)
!376 = !DILocation(line: 461, column: 23, scope: !377, inlinedAt: !378)
!377 = distinct !DISubprogram(name: "operator==", scope: !14, file: !14, line: 460, type: !9, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!378 = distinct !DILocation(line: 464, column: 18, scope: !379, inlinedAt: !380)
!379 = distinct !DISubprogram(name: "operator!=", scope: !14, file: !14, line: 463, type: !9, scopeLine: 463, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!380 = distinct !DILocation(line: 1479, column: 11, scope: !381, inlinedAt: !382)
!381 = distinct !DISubprogram(name: "splice", scope: !14, file: !14, line: 1478, type: !9, scopeLine: 1478, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!382 = distinct !DILocation(line: 1521, column: 23, scope: !300, inlinedAt: !301)
!383 = !DILocation(line: 1479, column: 7, scope: !381, inlinedAt: !382)
!384 = !DILocation(line: 451, column: 22, scope: !385, inlinedAt: !386)
!385 = distinct !DISubprogram(name: "operator--", scope: !14, file: !14, line: 450, type: !9, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!386 = distinct !DILocation(line: 1481, column: 5, scope: !381, inlinedAt: !382)
!387 = !DILocation(line: 461, column: 23, scope: !377, inlinedAt: !388)
!388 = distinct !DILocation(line: 464, column: 18, scope: !379, inlinedAt: !389)
!389 = distinct !DILocation(line: 33, column: 18, scope: !390, inlinedAt: !392)
!390 = distinct !DISubprogram(name: "__distance<std::__1::__list_const_iterator<int, void *> >", scope: !391, file: !391, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!391 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/distance.h", directory: "")
!392 = distinct !DILocation(line: 47, column: 10, scope: !393, inlinedAt: !394)
!393 = distinct !DISubprogram(name: "distance<std::__1::__list_const_iterator<int, void *> >", scope: !391, file: !391, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!394 = distinct !DILocation(line: 1484, column: 23, scope: !381, inlinedAt: !382)
!395 = !DILocation(line: 33, column: 3, scope: !390, inlinedAt: !392)
!396 = !DILocation(line: 34, column: 5, scope: !390, inlinedAt: !392)
!397 = !DILocation(line: 441, column: 22, scope: !398, inlinedAt: !399)
!398 = distinct !DISubprogram(name: "operator++", scope: !14, file: !14, line: 440, type: !9, scopeLine: 440, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!399 = distinct !DILocation(line: 33, column: 29, scope: !390, inlinedAt: !392)
!400 = distinct !{!400, !395, !401, !113}
!401 = !DILocation(line: 34, column: 7, scope: !390, inlinedAt: !392)
!402 = !DILocation(line: 1484, column: 47, scope: !381, inlinedAt: !382)
!403 = !DILocation(line: 0, scope: !390, inlinedAt: !392)
!404 = !DILocation(line: 1485, column: 18, scope: !381, inlinedAt: !382)
!405 = !DILocation(line: 1486, column: 20, scope: !381, inlinedAt: !382)
!406 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !407)
!407 = distinct !DILocation(line: 1488, column: 5, scope: !381, inlinedAt: !382)
!408 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !407)
!409 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !407)
!410 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !407)
!411 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !407)
!412 = !DILocation(line: 973, column: 8, scope: !132, inlinedAt: !413)
!413 = distinct !DILocation(line: 1489, column: 5, scope: !381, inlinedAt: !382)
!414 = !DILocation(line: 973, column: 17, scope: !132, inlinedAt: !413)
!415 = !DILocation(line: 973, column: 25, scope: !132, inlinedAt: !413)
!416 = !DILocation(line: 974, column: 25, scope: !132, inlinedAt: !413)
!417 = !DILocation(line: 975, column: 25, scope: !132, inlinedAt: !413)
!418 = !DILocation(line: 976, column: 25, scope: !132, inlinedAt: !413)
!419 = !DILocation(line: 1490, column: 3, scope: !381, inlinedAt: !382)
!420 = !DILocation(line: 1523, column: 11, scope: !300, inlinedAt: !301)
!421 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !422)
!422 = distinct !DILocation(line: 1524, column: 9, scope: !300, inlinedAt: !301)
!423 = !DILocation(line: 1524, column: 9, scope: !300, inlinedAt: !301)
!424 = !DILocation(line: 383, column: 12, scope: !87, inlinedAt: !425)
!425 = distinct !DILocation(line: 0, scope: !300, inlinedAt: !301)
!426 = distinct !{!426, !316, !427, !113}
!427 = !DILocation(line: 1527, column: 3, scope: !300, inlinedAt: !301)
!428 = !DILocation(line: 1530, column: 1, scope: !300, inlinedAt: !301)
!429 = !DILocation(line: 906, column: 64, scope: !430, inlinedAt: !431)
!430 = distinct !DISubprogram(name: "unique", scope: !14, file: !14, line: 906, type: !9, scopeLine: 906, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!431 = distinct !DILocation(line: 11, column: 5, scope: !8)
!432 = !DILocation(line: 768, column: 73, scope: !433, inlinedAt: !434)
!433 = distinct !DISubprogram(name: "size", scope: !14, file: !14, line: 768, type: !9, scopeLine: 768, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!434 = distinct !DILocation(line: 12, column: 29, scope: !8)
!435 = !DILocation(line: 527, column: 63, scope: !146, inlinedAt: !436)
!436 = distinct !DILocation(line: 627, column: 8, scope: !321, inlinedAt: !437)
!437 = distinct !DILocation(line: 622, column: 3, scope: !323, inlinedAt: !438)
!438 = distinct !DILocation(line: 13, column: 1, scope: !8)
!439 = !DILocation(line: 527, column: 70, scope: !146, inlinedAt: !436)
!440 = !DILocation(line: 627, column: 7, scope: !321, inlinedAt: !437)
!441 = !DILocation(line: 628, column: 33, scope: !321, inlinedAt: !437)
!442 = !DILocation(line: 630, column: 30, scope: !321, inlinedAt: !437)
!443 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !444)
!444 = distinct !DILocation(line: 630, column: 5, scope: !321, inlinedAt: !437)
!445 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !444)
!446 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !444)
!447 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !444)
!448 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !444)
!449 = !DILocation(line: 631, column: 12, scope: !321, inlinedAt: !437)
!450 = !DILocation(line: 632, column: 16, scope: !321, inlinedAt: !437)
!451 = !DILocation(line: 632, column: 5, scope: !321, inlinedAt: !437)
!452 = !DILocation(line: 634, column: 34, scope: !321, inlinedAt: !437)
!453 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !454)
!454 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !455)
!455 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !456)
!456 = distinct !DILocation(line: 139, column: 7, scope: !344, inlinedAt: !457)
!457 = distinct !DILocation(line: 289, column: 9, scope: !346, inlinedAt: !458)
!458 = distinct !DILocation(line: 578, column: 5, scope: !348, inlinedAt: !459)
!459 = distinct !DILocation(line: 635, column: 7, scope: !321, inlinedAt: !437)
!460 = !DILocation(line: 527, column: 63, scope: !146, inlinedAt: !461)
!461 = distinct !DILocation(line: 627, column: 8, scope: !321, inlinedAt: !462)
!462 = distinct !DILocation(line: 622, column: 3, scope: !323, inlinedAt: !463)
!463 = distinct !DILocation(line: 13, column: 1, scope: !8)
!464 = !DILocation(line: 527, column: 70, scope: !146, inlinedAt: !461)
!465 = !DILocation(line: 627, column: 7, scope: !321, inlinedAt: !462)
!466 = !DILocation(line: 628, column: 33, scope: !321, inlinedAt: !462)
!467 = !DILocation(line: 630, column: 30, scope: !321, inlinedAt: !462)
!468 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !469)
!469 = distinct !DILocation(line: 630, column: 5, scope: !321, inlinedAt: !462)
!470 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !469)
!471 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !469)
!472 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !469)
!473 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !469)
!474 = !DILocation(line: 631, column: 12, scope: !321, inlinedAt: !462)
!475 = !DILocation(line: 632, column: 16, scope: !321, inlinedAt: !462)
!476 = !DILocation(line: 632, column: 5, scope: !321, inlinedAt: !462)
!477 = !DILocation(line: 634, column: 34, scope: !321, inlinedAt: !462)
!478 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !479)
!479 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !480)
!480 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !481)
!481 = distinct !DILocation(line: 139, column: 7, scope: !344, inlinedAt: !482)
!482 = distinct !DILocation(line: 289, column: 9, scope: !346, inlinedAt: !483)
!483 = distinct !DILocation(line: 578, column: 5, scope: !348, inlinedAt: !484)
!484 = distinct !DILocation(line: 635, column: 7, scope: !321, inlinedAt: !462)
!485 = !DILocation(line: 527, column: 63, scope: !146, inlinedAt: !486)
!486 = distinct !DILocation(line: 627, column: 8, scope: !321, inlinedAt: !487)
!487 = distinct !DILocation(line: 622, column: 3, scope: !323, inlinedAt: !488)
!488 = distinct !DILocation(line: 13, column: 1, scope: !8)
!489 = !DILocation(line: 527, column: 70, scope: !146, inlinedAt: !486)
!490 = !DILocation(line: 627, column: 7, scope: !321, inlinedAt: !487)
!491 = !DILocation(line: 628, column: 33, scope: !321, inlinedAt: !487)
!492 = !DILocation(line: 630, column: 30, scope: !321, inlinedAt: !487)
!493 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !494)
!494 = distinct !DILocation(line: 630, column: 5, scope: !321, inlinedAt: !487)
!495 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !494)
!496 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !494)
!497 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !494)
!498 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !494)
!499 = !DILocation(line: 631, column: 12, scope: !321, inlinedAt: !487)
!500 = !DILocation(line: 632, column: 16, scope: !321, inlinedAt: !487)
!501 = !DILocation(line: 632, column: 5, scope: !321, inlinedAt: !487)
!502 = !DILocation(line: 634, column: 34, scope: !321, inlinedAt: !487)
!503 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !504)
!504 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !505)
!505 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !506)
!506 = distinct !DILocation(line: 139, column: 7, scope: !344, inlinedAt: !507)
!507 = distinct !DILocation(line: 289, column: 9, scope: !346, inlinedAt: !508)
!508 = distinct !DILocation(line: 578, column: 5, scope: !348, inlinedAt: !509)
!509 = distinct !DILocation(line: 635, column: 7, scope: !321, inlinedAt: !487)
!510 = !DILocation(line: 12, column: 27, scope: !8)
!511 = !DILocation(line: 0, scope: !8)
!512 = !DILocation(line: 510, column: 74, scope: !513, inlinedAt: !514)
!513 = distinct !DISubprogram(name: "__sz", scope: !14, file: !14, line: 510, type: !9, scopeLine: 510, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!514 = distinct !DILocation(line: 527, column: 63, scope: !146, inlinedAt: !515)
!515 = distinct !DILocation(line: 627, column: 8, scope: !321, inlinedAt: !516)
!516 = distinct !DILocation(line: 622, column: 3, scope: !323)
!517 = !DILocation(line: 527, column: 63, scope: !146, inlinedAt: !515)
!518 = !DILocation(line: 527, column: 70, scope: !146, inlinedAt: !515)
!519 = !DILocation(line: 627, column: 7, scope: !321, inlinedAt: !516)
!520 = !DILocation(line: 628, column: 33, scope: !321, inlinedAt: !516)
!521 = !DILocation(line: 630, column: 30, scope: !321, inlinedAt: !516)
!522 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !523)
!523 = distinct !DILocation(line: 630, column: 5, scope: !321, inlinedAt: !516)
!524 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !523)
!525 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !523)
!526 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !523)
!527 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !523)
!528 = !DILocation(line: 631, column: 12, scope: !321, inlinedAt: !516)
!529 = !DILocation(line: 632, column: 16, scope: !321, inlinedAt: !516)
!530 = !DILocation(line: 632, column: 5, scope: !321, inlinedAt: !516)
!531 = !DILocation(line: 634, column: 34, scope: !321, inlinedAt: !516)
!532 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !533)
!533 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !534)
!534 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !535)
!535 = distinct !DILocation(line: 139, column: 7, scope: !344, inlinedAt: !536)
!536 = distinct !DILocation(line: 289, column: 9, scope: !346, inlinedAt: !537)
!537 = distinct !DILocation(line: 578, column: 5, scope: !348, inlinedAt: !538)
!538 = distinct !DILocation(line: 635, column: 7, scope: !321, inlinedAt: !516)
!539 = !DILocation(line: 623, column: 1, scope: !323)
!540 = distinct !DISubprogram(name: "list_reverse_sum", scope: !1, file: !1, line: 15, type: !9, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!541 = !DILocation(line: 509, column: 62, scope: !542, inlinedAt: !543)
!542 = distinct !DISubprogram(name: "__sz", scope: !14, file: !14, line: 509, type: !9, scopeLine: 509, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!543 = distinct !DILocation(line: 1652, column: 13, scope: !544, inlinedAt: !545)
!544 = distinct !DISubprogram(name: "reverse", scope: !14, file: !14, line: 1651, type: !9, scopeLine: 1651, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!545 = distinct !DILocation(line: 16, column: 5, scope: !540)
!546 = !DILocation(line: 1652, column: 13, scope: !544, inlinedAt: !545)
!547 = !DILocation(line: 1652, column: 20, scope: !544, inlinedAt: !545)
!548 = !DILocation(line: 0, scope: !540)
!549 = !{!22, !22, i64 0}
!550 = !DILocation(line: 1652, column: 7, scope: !544, inlinedAt: !545)
!551 = !DILocation(line: 1654, column: 45, scope: !544, inlinedAt: !545)
!552 = !DILocation(line: 1654, column: 5, scope: !544, inlinedAt: !545)
!553 = !DILocation(line: 43, column: 9, scope: !554, inlinedAt: !556)
!554 = distinct !DISubprogram(name: "swap<std::__1::__list_node_base<long, void *> *>", scope: !555, file: !555, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!555 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!556 = distinct !DILocation(line: 1658, column: 5, scope: !544, inlinedAt: !545)
!557 = !DILocation(line: 42, column: 11, scope: !554, inlinedAt: !556)
!558 = !DILocation(line: 43, column: 7, scope: !554, inlinedAt: !556)
!559 = !DILocation(line: 44, column: 7, scope: !554, inlinedAt: !556)
!560 = !DILocation(line: 1659, column: 3, scope: !544, inlinedAt: !545)
!561 = !DILocation(line: 1655, column: 50, scope: !544, inlinedAt: !545)
!562 = !DILocation(line: 42, column: 11, scope: !554, inlinedAt: !563)
!563 = distinct !DILocation(line: 1655, column: 7, scope: !544, inlinedAt: !545)
!564 = !DILocation(line: 43, column: 9, scope: !554, inlinedAt: !563)
!565 = !DILocation(line: 43, column: 7, scope: !554, inlinedAt: !563)
!566 = !DILocation(line: 44, column: 7, scope: !554, inlinedAt: !563)
!567 = distinct !{!567, !552, !568, !113}
!568 = !DILocation(line: 1657, column: 5, scope: !544, inlinedAt: !545)
!569 = !DILocation(line: 18, column: 15, scope: !540)
!570 = !DILocation(line: 403, column: 23, scope: !571, inlinedAt: !572)
!571 = distinct !DISubprogram(name: "operator==", scope: !14, file: !14, line: 402, type: !9, scopeLine: 402, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!572 = distinct !DILocation(line: 406, column: 18, scope: !573, inlinedAt: !574)
!573 = distinct !DISubprogram(name: "operator!=", scope: !14, file: !14, line: 405, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!574 = distinct !DILocation(line: 18, column: 15, scope: !540)
!575 = !DILocation(line: 19, column: 3, scope: !540)
!576 = !DILocation(line: 326, column: 53, scope: !577, inlinedAt: !578)
!577 = distinct !DISubprogram(name: "__get_value", scope: !14, file: !14, line: 326, type: !9, scopeLine: 326, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!578 = distinct !DILocation(line: 377, column: 83, scope: !579, inlinedAt: !580)
!579 = distinct !DISubprogram(name: "operator*", scope: !14, file: !14, line: 377, type: !9, scopeLine: 377, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!580 = distinct !DILocation(line: 18, column: 15, scope: !540)
!581 = !DILocation(line: 18, column: 30, scope: !540)
!582 = !DILocation(line: 18, column: 27, scope: !540)
!583 = !DILocation(line: 18, column: 22, scope: !540)
!584 = !{!585, !22, i64 8}
!585 = !{!"_ZTSNSt3__116__list_node_baseIlPvEE", !22, i64 0, !22, i64 8}
!586 = distinct !{!586, !587, !581}
!587 = !DILocation(line: 18, column: 3, scope: !540)
!588 = distinct !DISubprogram(name: "forward_list_ops", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!589 = !DILocation(line: 23, column: 3, scope: !588)
!590 = !DILocation(line: 24, column: 21, scope: !588)
!591 = !DILocation(line: 24, column: 3, scope: !588)
!592 = !DILocation(line: 34, column: 5, scope: !593, inlinedAt: !594)
!593 = distinct !DISubprogram(name: "__distance<std::__1::__forward_list_iterator<std::__1::__forward_list_node<int, void *> *> >", scope: !391, file: !391, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!594 = distinct !DILocation(line: 47, column: 10, scope: !595, inlinedAt: !596)
!595 = distinct !DISubprogram(name: "distance<std::__1::__forward_list_iterator<std::__1::__forward_list_node<int, void *> *> >", scope: !391, file: !391, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!596 = distinct !DILocation(line: 1445, column: 77, scope: !597, inlinedAt: !599)
!597 = distinct !DISubprogram(name: "sort<(lambda at s03_list_forward_list.cpp:25:11)>", scope: !598, file: !598, line: 1444, type: !9, scopeLine: 1444, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!598 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/forward_list", directory: "")
!599 = distinct !DILocation(line: 25, column: 6, scope: !588)
!600 = !DILocation(line: 394, column: 47, scope: !601, inlinedAt: !602)
!601 = distinct !DISubprogram(name: "operator++", scope: !598, file: !598, line: 393, type: !9, scopeLine: 393, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!602 = distinct !DILocation(line: 33, column: 29, scope: !593, inlinedAt: !594)
!603 = !{!604, !22, i64 0}
!604 = !{!"_ZTSNSt3__120__forward_begin_nodeIPNS_19__forward_list_nodeIiPvEEEE", !22, i64 0}
!605 = !DILocation(line: 404, column: 23, scope: !606, inlinedAt: !607)
!606 = distinct !DISubprogram(name: "operator==", scope: !598, file: !598, line: 403, type: !9, scopeLine: 403, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!607 = distinct !DILocation(line: 407, column: 18, scope: !608, inlinedAt: !609)
!608 = distinct !DISubprogram(name: "operator!=", scope: !598, file: !598, line: 406, type: !9, scopeLine: 406, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!609 = distinct !DILocation(line: 33, column: 18, scope: !593, inlinedAt: !594)
!610 = !DILocation(line: 33, column: 3, scope: !593, inlinedAt: !594)
!611 = distinct !{!611, !610, !612, !113}
!612 = !DILocation(line: 34, column: 7, scope: !593, inlinedAt: !594)
!613 = !DILocation(line: 271, column: 10, scope: !173, inlinedAt: !614)
!614 = distinct !DILocation(line: 295, column: 10, scope: !176, inlinedAt: !615)
!615 = distinct !DILocation(line: 125, column: 32, scope: !616, inlinedAt: !617)
!616 = distinct !DISubprogram(name: "allocate", scope: !179, file: !179, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!617 = distinct !DILocation(line: 269, column: 16, scope: !618, inlinedAt: !619)
!618 = distinct !DISubprogram(name: "allocate", scope: !182, file: !182, line: 268, type: !9, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!619 = distinct !DILocation(line: 56, column: 16, scope: !620, inlinedAt: !621)
!620 = distinct !DISubprogram(name: "__allocation_guard<std::__1::allocator<std::__1::__forward_list_node<int, void *> > >", scope: !185, file: !185, line: 53, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!621 = distinct !DILocation(line: 545, column: 42, scope: !622, inlinedAt: !623)
!622 = distinct !DISubprogram(name: "__create_node<int>", scope: !598, file: !598, line: 543, type: !9, scopeLine: 543, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!623 = distinct !DILocation(line: 1090, column: 43, scope: !624, inlinedAt: !625)
!624 = distinct !DISubprogram(name: "push_front", scope: !598, file: !598, line: 1089, type: !9, scopeLine: 1089, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!625 = distinct !DILocation(line: 24, column: 34, scope: !588)
!626 = !DILocation(line: 24, column: 47, scope: !588)
!627 = !DILocation(line: 304, column: 70, scope: !628, inlinedAt: !629)
!628 = distinct !DISubprogram(name: "__forward_begin_node", scope: !598, file: !598, line: 304, type: !9, scopeLine: 304, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!629 = distinct !DILocation(line: 340, column: 73, scope: !630, inlinedAt: !631)
!630 = distinct !DISubprogram(name: "__forward_list_node", scope: !598, file: !598, line: 340, type: !9, scopeLine: 340, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!631 = distinct !DILocation(line: 52, column: 46, scope: !632, inlinedAt: !633)
!632 = distinct !DISubprogram(name: "__construct_at<std::__1::__forward_list_node<int, void *>, std::__1::__forward_list_node<int, void *> *&, std::__1::__forward_list_node<int, void *> *>", scope: !198, file: !198, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!633 = distinct !DILocation(line: 552, column: 5, scope: !622, inlinedAt: !623)
!634 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !636)
!635 = distinct !DISubprogram(name: "__get_value", scope: !598, file: !598, line: 330, type: !9, scopeLine: 330, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!636 = distinct !DILocation(line: 555, column: 67, scope: !622, inlinedAt: !623)
!637 = !DILocation(line: 173, column: 5, scope: !638, inlinedAt: !639)
!638 = distinct !DISubprogram(name: "construct<int, int>", scope: !179, file: !179, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!639 = distinct !DILocation(line: 296, column: 9, scope: !640, inlinedAt: !641)
!640 = distinct !DISubprogram(name: "construct<int, int, void>", scope: !182, file: !182, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!641 = distinct !DILocation(line: 555, column: 5, scope: !622, inlinedAt: !623)
!642 = !DILocation(line: 24, column: 26, scope: !588)
!643 = distinct !{!643, !591, !644, !113}
!644 = !DILocation(line: 24, column: 50, scope: !588)
!645 = !DILocation(line: 32, column: 1, scope: !588)
!646 = !DILocation(line: 1090, scope: !624, inlinedAt: !625)
!647 = !DILocation(line: 0, scope: !593, inlinedAt: !594)
!648 = !DILocation(line: 1445, column: 37, scope: !597, inlinedAt: !599)
!649 = !DILocation(line: 1445, column: 35, scope: !597, inlinedAt: !599)
!650 = !DILocation(line: 271, column: 10, scope: !173, inlinedAt: !651)
!651 = distinct !DILocation(line: 295, column: 10, scope: !176, inlinedAt: !652)
!652 = distinct !DILocation(line: 125, column: 32, scope: !616, inlinedAt: !653)
!653 = distinct !DILocation(line: 269, column: 16, scope: !618, inlinedAt: !654)
!654 = distinct !DILocation(line: 56, column: 16, scope: !620, inlinedAt: !655)
!655 = distinct !DILocation(line: 545, column: 42, scope: !622, inlinedAt: !656)
!656 = distinct !DILocation(line: 1122, column: 42, scope: !657, inlinedAt: !658)
!657 = distinct !DISubprogram(name: "insert_after", scope: !598, file: !598, line: 1120, type: !9, scopeLine: 1120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!658 = distinct !DILocation(line: 27, column: 6, scope: !588)
!659 = !DILocation(line: 304, column: 70, scope: !628, inlinedAt: !660)
!660 = distinct !DILocation(line: 340, column: 73, scope: !630, inlinedAt: !661)
!661 = distinct !DILocation(line: 52, column: 46, scope: !632, inlinedAt: !662)
!662 = distinct !DILocation(line: 552, column: 5, scope: !622, inlinedAt: !656)
!663 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !664)
!664 = distinct !DILocation(line: 555, column: 67, scope: !622, inlinedAt: !656)
!665 = !DILocation(line: 173, column: 5, scope: !638, inlinedAt: !666)
!666 = distinct !DILocation(line: 296, column: 9, scope: !640, inlinedAt: !667)
!667 = distinct !DILocation(line: 555, column: 5, scope: !622, inlinedAt: !656)
!668 = !DILocation(line: 1122, column: 34, scope: !657, inlinedAt: !658)
!669 = !DILocation(line: 1338, column: 3, scope: !670, inlinedAt: !671)
!670 = distinct !DISubprogram(name: "remove", scope: !598, file: !598, line: 1334, type: !9, scopeLine: 1334, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!671 = distinct !DILocation(line: 28, column: 6, scope: !588)
!672 = !DILocation(line: 54, column: 9, scope: !673, inlinedAt: !674)
!673 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::__forward_begin_node<std::__1::__forward_list_node<int, void *> *>, void>", scope: !30, file: !30, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!674 = distinct !DILocation(line: 119, column: 9, scope: !675, inlinedAt: !676)
!675 = distinct !DISubprogram(name: "__compressed_pair<std::__1::__forward_begin_node<std::__1::__forward_list_node<int, void *> *>, std::__1::allocator<std::__1::__forward_list_node<int, void *> > >", scope: !30, file: !30, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!676 = distinct !DILocation(line: 513, column: 9, scope: !677, inlinedAt: !678)
!677 = distinct !DISubprogram(name: "__forward_list_base", scope: !598, file: !598, line: 512, type: !9, scopeLine: 513, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!678 = distinct !DILocation(line: 913, column: 77, scope: !679, inlinedAt: !680)
!679 = distinct !DISubprogram(name: "forward_list", scope: !598, file: !598, line: 913, type: !9, scopeLine: 913, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!680 = distinct !DILocation(line: 1335, column: 29, scope: !670, inlinedAt: !671)
!681 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !682)
!682 = distinct !DILocation(line: 1339, column: 37, scope: !670, inlinedAt: !671)
!683 = !DILocation(line: 1339, column: 37, scope: !670, inlinedAt: !671)
!684 = !DILocation(line: 1339, column: 51, scope: !670, inlinedAt: !671)
!685 = !DILocation(line: 1339, column: 9, scope: !670, inlinedAt: !671)
!686 = !DILocation(line: 394, column: 47, scope: !601, inlinedAt: !687)
!687 = distinct !DILocation(line: 41, column: 5, scope: !688, inlinedAt: !689)
!688 = distinct !DISubprogram(name: "__advance<std::__1::__forward_list_iterator<std::__1::__forward_list_node<int, void *> *> >", scope: !90, file: !90, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!689 = distinct !DILocation(line: 71, column: 3, scope: !690, inlinedAt: !691)
!690 = distinct !DISubprogram(name: "advance<std::__1::__forward_list_iterator<std::__1::__forward_list_node<int, void *> *>, long, long, void>", scope: !90, file: !90, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!691 = distinct !DILocation(line: 35, column: 3, scope: !692, inlinedAt: !693)
!692 = distinct !DISubprogram(name: "next<std::__1::__forward_list_iterator<std::__1::__forward_list_node<int, void *> *>, 0>", scope: !95, file: !95, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!693 = distinct !DILocation(line: 1341, column: 22, scope: !670, inlinedAt: !671)
!694 = !DILocation(line: 404, column: 23, scope: !606, inlinedAt: !695)
!695 = distinct !DILocation(line: 407, column: 18, scope: !608, inlinedAt: !696)
!696 = distinct !DILocation(line: 1342, column: 18, scope: !670, inlinedAt: !671)
!697 = !DILocation(line: 1342, column: 25, scope: !670, inlinedAt: !671)
!698 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !699)
!699 = distinct !DILocation(line: 388, column: 91, scope: !700, inlinedAt: !701)
!700 = distinct !DISubprogram(name: "operator*", scope: !598, file: !598, line: 388, type: !9, scopeLine: 388, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!701 = distinct !DILocation(line: 1342, column: 28, scope: !670, inlinedAt: !671)
!702 = !DILocation(line: 1342, column: 28, scope: !670, inlinedAt: !671)
!703 = !DILocation(line: 1342, column: 33, scope: !670, inlinedAt: !671)
!704 = !DILocation(line: 1342, column: 7, scope: !670, inlinedAt: !671)
!705 = !DILocation(line: 394, column: 47, scope: !601, inlinedAt: !706)
!706 = distinct !DILocation(line: 1342, column: 41, scope: !670, inlinedAt: !671)
!707 = distinct !{!707, !704, !708, !113}
!708 = !DILocation(line: 1343, column: 11, scope: !670, inlinedAt: !671)
!709 = !DILocation(line: 0, scope: !670, inlinedAt: !671)
!710 = !DILocation(line: 471, column: 23, scope: !711, inlinedAt: !712)
!711 = distinct !DISubprogram(name: "operator==", scope: !598, file: !598, line: 470, type: !9, scopeLine: 470, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!712 = distinct !DILocation(line: 475, column: 18, scope: !713, inlinedAt: !714)
!713 = distinct !DISubprogram(name: "operator!=", scope: !598, file: !598, line: 474, type: !9, scopeLine: 474, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!714 = distinct !DILocation(line: 1304, column: 11, scope: !715, inlinedAt: !716)
!715 = distinct !DISubprogram(name: "splice_after", scope: !598, file: !598, line: 1302, type: !9, scopeLine: 1303, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!716 = distinct !DILocation(line: 1344, column: 23, scope: !670, inlinedAt: !671)
!717 = !DILocation(line: 1304, column: 18, scope: !715, inlinedAt: !716)
!718 = !DILocation(line: 0, scope: !715, inlinedAt: !716)
!719 = !DILocation(line: 1306, column: 33, scope: !715, inlinedAt: !716)
!720 = !DILocation(line: 1306, column: 41, scope: !715, inlinedAt: !716)
!721 = !DILocation(line: 1306, column: 5, scope: !715, inlinedAt: !716)
!722 = distinct !{!722, !721, !723, !113}
!723 = !DILocation(line: 1307, column: 9, scope: !715, inlinedAt: !716)
!724 = !DILocation(line: 471, column: 23, scope: !711, inlinedAt: !725)
!725 = distinct !DILocation(line: 475, column: 18, scope: !713, inlinedAt: !726)
!726 = distinct !DILocation(line: 1308, column: 13, scope: !715, inlinedAt: !716)
!727 = !DILocation(line: 1308, column: 9, scope: !715, inlinedAt: !716)
!728 = !DILocation(line: 1309, column: 36, scope: !715, inlinedAt: !716)
!729 = !DILocation(line: 1310, column: 57, scope: !715, inlinedAt: !716)
!730 = !DILocation(line: 1311, column: 36, scope: !715, inlinedAt: !716)
!731 = !DILocation(line: 1312, column: 5, scope: !715, inlinedAt: !716)
!732 = !DILocation(line: 404, column: 23, scope: !606, inlinedAt: !733)
!733 = distinct !DILocation(line: 1345, column: 15, scope: !670, inlinedAt: !671)
!734 = !DILocation(line: 1345, column: 11, scope: !670, inlinedAt: !671)
!735 = !DILocation(line: 1338, column: 58, scope: !670, inlinedAt: !671)
!736 = !DILocation(line: 1338, column: 66, scope: !670, inlinedAt: !671)
!737 = distinct !{!737, !669, !738, !113}
!738 = !DILocation(line: 1350, column: 3, scope: !670, inlinedAt: !671)
!739 = !DILocation(line: 636, column: 60, scope: !740, inlinedAt: !741)
!740 = distinct !DISubprogram(name: "clear", scope: !598, file: !598, line: 635, type: !9, scopeLine: 635, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!741 = distinct !DILocation(line: 617, column: 3, scope: !742, inlinedAt: !743)
!742 = distinct !DISubprogram(name: "~__forward_list_base", scope: !598, file: !598, line: 616, type: !9, scopeLine: 616, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!743 = distinct !DILocation(line: 1353, column: 1, scope: !670, inlinedAt: !671)
!744 = !DILocation(line: 636, column: 3, scope: !740, inlinedAt: !741)
!745 = !DILocation(line: 637, column: 34, scope: !740, inlinedAt: !741)
!746 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !747)
!747 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !748)
!748 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !749)
!749 = distinct !DILocation(line: 139, column: 7, scope: !750, inlinedAt: !751)
!750 = distinct !DISubprogram(name: "deallocate", scope: !179, file: !179, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!751 = distinct !DILocation(line: 289, column: 9, scope: !752, inlinedAt: !753)
!752 = distinct !DISubprogram(name: "deallocate", scope: !182, file: !182, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!753 = distinct !DILocation(line: 566, column: 5, scope: !754, inlinedAt: !755)
!754 = distinct !DISubprogram(name: "__delete_node<>", scope: !598, file: !598, line: 560, type: !9, scopeLine: 560, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!755 = distinct !DILocation(line: 638, column: 5, scope: !740, inlinedAt: !741)
!756 = !DILocation(line: 754, column: 94, scope: !757, inlinedAt: !758)
!757 = distinct !DISubprogram(name: "begin", scope: !598, file: !598, line: 754, type: !9, scopeLine: 754, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!758 = distinct !DILocation(line: 30, column: 14, scope: !588)
!759 = !DILocation(line: 404, column: 23, scope: !606, inlinedAt: !760)
!760 = distinct !DILocation(line: 407, column: 18, scope: !608, inlinedAt: !761)
!761 = distinct !DILocation(line: 30, column: 14, scope: !588)
!762 = !DILocation(line: 30, column: 14, scope: !588)
!763 = !DILocation(line: 636, column: 3, scope: !740, inlinedAt: !764)
!764 = distinct !DILocation(line: 617, column: 3, scope: !742, inlinedAt: !765)
!765 = distinct !DILocation(line: 32, column: 1, scope: !588)
!766 = !DILocation(line: 637, column: 34, scope: !740, inlinedAt: !764)
!767 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !768)
!768 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !769)
!769 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !770)
!770 = distinct !DILocation(line: 139, column: 7, scope: !750, inlinedAt: !771)
!771 = distinct !DILocation(line: 289, column: 9, scope: !752, inlinedAt: !772)
!772 = distinct !DILocation(line: 566, column: 5, scope: !754, inlinedAt: !773)
!773 = distinct !DILocation(line: 638, column: 5, scope: !740, inlinedAt: !764)
!774 = !DILocation(line: 636, column: 60, scope: !740, inlinedAt: !764)
!775 = !DILocation(line: 27, column: 3, scope: !588)
!776 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !777)
!777 = distinct !DILocation(line: 388, column: 91, scope: !700, inlinedAt: !778)
!778 = distinct !DILocation(line: 30, column: 14, scope: !588)
!779 = !DILocation(line: 30, column: 22, scope: !588)
!780 = !DILocation(line: 394, column: 47, scope: !601, inlinedAt: !781)
!781 = distinct !DILocation(line: 30, column: 14, scope: !588)
!782 = distinct !{!782, !783, !784}
!783 = !DILocation(line: 30, column: 3, scope: !588)
!784 = !DILocation(line: 30, column: 25, scope: !588)
!785 = !DILocation(line: 636, column: 47, scope: !740, inlinedAt: !786)
!786 = distinct !DILocation(line: 617, column: 3, scope: !742, inlinedAt: !787)
!787 = distinct !DILocation(line: 32, column: 1, scope: !588)
!788 = !DILocation(line: 636, column: 60, scope: !740, inlinedAt: !786)
!789 = !DILocation(line: 636, column: 3, scope: !740, inlinedAt: !786)
!790 = !DILocation(line: 637, column: 34, scope: !740, inlinedAt: !786)
!791 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !792)
!792 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !793)
!793 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !794)
!794 = distinct !DILocation(line: 139, column: 7, scope: !750, inlinedAt: !795)
!795 = distinct !DILocation(line: 289, column: 9, scope: !752, inlinedAt: !796)
!796 = distinct !DILocation(line: 566, column: 5, scope: !754, inlinedAt: !797)
!797 = distinct !DILocation(line: 638, column: 5, scope: !740, inlinedAt: !786)
!798 = distinct !DISubprogram(name: "list_sort_desc", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!799 = !DILocation(line: 529, column: 77, scope: !800, inlinedAt: !801)
!800 = distinct !DISubprogram(name: "begin", scope: !14, file: !14, line: 529, type: !9, scopeLine: 529, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!801 = distinct !DILocation(line: 774, column: 67, scope: !802, inlinedAt: !803)
!802 = distinct !DISubprogram(name: "begin", scope: !14, file: !14, line: 774, type: !9, scopeLine: 774, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!803 = distinct !DILocation(line: 1592, column: 10, scope: !804, inlinedAt: !805)
!804 = distinct !DISubprogram(name: "sort<(lambda at s03_list_forward_list.cpp:35:10)>", scope: !14, file: !14, line: 1591, type: !9, scopeLine: 1591, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!805 = distinct !DILocation(line: 35, column: 5, scope: !798)
!806 = !{!807, !22, i64 8}
!807 = !{!"_ZTSNSt3__110__list_impIdNS_9allocatorIdEEEE", !808, i64 0, !809, i64 16}
!808 = !{!"_ZTSNSt3__116__list_node_baseIdPvEE", !22, i64 0, !22, i64 8}
!809 = !{!"_ZTSNSt3__117__compressed_pairImNS_9allocatorINS_11__list_nodeIdPvEEEEEE", !35, i64 0}
!810 = !DILocation(line: 509, column: 62, scope: !811, inlinedAt: !812)
!811 = distinct !DISubprogram(name: "__sz", scope: !14, file: !14, line: 509, type: !9, scopeLine: 509, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!812 = distinct !DILocation(line: 1592, column: 32, scope: !804, inlinedAt: !805)
!813 = !DILocation(line: 1592, column: 32, scope: !804, inlinedAt: !805)
!814 = !DILocation(line: 1592, column: 3, scope: !804, inlinedAt: !805)
!815 = !DILocation(line: 36, column: 1, scope: !798)
!816 = distinct !DISubprogram(name: "unique<std::__1::__equal_to>", scope: !14, file: !14, line: 1534, type: !9, scopeLine: 1534, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!817 = !DILocation(line: 1535, column: 3, scope: !816)
!818 = !DILocation(line: 303, column: 9, scope: !13, inlinedAt: !819)
!819 = distinct !DILocation(line: 610, column: 33, scope: !304, inlinedAt: !820)
!820 = distinct !DILocation(line: 703, column: 68, scope: !306, inlinedAt: !821)
!821 = distinct !DILocation(line: 1535, column: 21, scope: !816)
!822 = !DILocation(line: 304, column: 9, scope: !13, inlinedAt: !819)
!823 = !DILocation(line: 610, column: 73, scope: !304, inlinedAt: !820)
!824 = !DILocation(line: 529, column: 77, scope: !49, inlinedAt: !825)
!825 = distinct !DILocation(line: 774, column: 67, scope: !51, inlinedAt: !826)
!826 = distinct !DILocation(line: 1536, column: 23, scope: !816)
!827 = !DILocation(line: 403, column: 23, scope: !64, inlinedAt: !828)
!828 = distinct !DILocation(line: 406, column: 18, scope: !66, inlinedAt: !829)
!829 = distinct !DILocation(line: 1536, column: 49, scope: !816)
!830 = !DILocation(line: 1536, column: 3, scope: !816)
!831 = !DILocation(line: 1483, column: 9, scope: !381, inlinedAt: !832)
!832 = distinct !DILocation(line: 1541, column: 23, scope: !816)
!833 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !834)
!834 = distinct !DILocation(line: 49, column: 7, scope: !89, inlinedAt: !835)
!835 = distinct !DILocation(line: 71, column: 3, scope: !92, inlinedAt: !836)
!836 = distinct !DILocation(line: 35, column: 3, scope: !94, inlinedAt: !837)
!837 = distinct !DILocation(line: 1537, column: 20, scope: !816)
!838 = !DILocation(line: 403, column: 23, scope: !64, inlinedAt: !839)
!839 = distinct !DILocation(line: 406, column: 18, scope: !66, inlinedAt: !840)
!840 = distinct !DILocation(line: 1538, column: 16, scope: !816)
!841 = !DILocation(line: 1538, column: 23, scope: !816)
!842 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !843)
!843 = distinct !DILocation(line: 377, column: 83, scope: !72, inlinedAt: !844)
!844 = distinct !DILocation(line: 1538, column: 46, scope: !816)
!845 = !DILocation(line: 25, column: 19, scope: !846, inlinedAt: !847)
!846 = distinct !DISubprogram(name: "operator()<int, int>", scope: !79, file: !79, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!847 = distinct !DILocation(line: 1538, column: 26, scope: !816)
!848 = !DILocation(line: 25, column: 16, scope: !846, inlinedAt: !847)
!849 = !DILocation(line: 1538, column: 5, scope: !816)
!850 = !DILocation(line: 383, column: 22, scope: !87, inlinedAt: !851)
!851 = distinct !DILocation(line: 1538, column: 53, scope: !816)
!852 = distinct !{!852, !849, !853, !113}
!853 = !DILocation(line: 1539, column: 7, scope: !816)
!854 = !DILocation(line: 0, scope: !816)
!855 = !DILocation(line: 403, column: 23, scope: !64, inlinedAt: !856)
!856 = distinct !DILocation(line: 406, column: 18, scope: !66, inlinedAt: !857)
!857 = distinct !DILocation(line: 1540, column: 15, scope: !816)
!858 = !DILocation(line: 1540, column: 9, scope: !816)
!859 = !DILocation(line: 451, column: 22, scope: !385, inlinedAt: !860)
!860 = distinct !DILocation(line: 1481, column: 5, scope: !381, inlinedAt: !832)
!861 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !862)
!862 = distinct !DILocation(line: 1488, column: 5, scope: !381, inlinedAt: !832)
!863 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !862)
!864 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !862)
!865 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !862)
!866 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !862)
!867 = !DILocation(line: 973, column: 8, scope: !132, inlinedAt: !868)
!868 = distinct !DILocation(line: 1489, column: 5, scope: !381, inlinedAt: !832)
!869 = !DILocation(line: 973, column: 17, scope: !132, inlinedAt: !868)
!870 = !DILocation(line: 973, column: 25, scope: !132, inlinedAt: !868)
!871 = !DILocation(line: 974, column: 25, scope: !132, inlinedAt: !868)
!872 = !DILocation(line: 975, column: 25, scope: !132, inlinedAt: !868)
!873 = !DILocation(line: 976, column: 25, scope: !132, inlinedAt: !868)
!874 = !DILocation(line: 1543, column: 5, scope: !816)
!875 = distinct !{!875, !830, !876, !113}
!876 = !DILocation(line: 1544, column: 3, scope: !816)
!877 = !DILocation(line: 326, column: 53, scope: !70, inlinedAt: !878)
!878 = distinct !DILocation(line: 377, column: 83, scope: !72, inlinedAt: !879)
!879 = distinct !DILocation(line: 1538, column: 40, scope: !816)
!880 = !DILocation(line: 527, column: 70, scope: !146, inlinedAt: !881)
!881 = distinct !DILocation(line: 627, column: 8, scope: !321, inlinedAt: !882)
!882 = distinct !DILocation(line: 622, column: 3, scope: !323, inlinedAt: !883)
!883 = distinct !DILocation(line: 1547, column: 1, scope: !816)
!884 = !DILocation(line: 627, column: 7, scope: !321, inlinedAt: !882)
!885 = !DILocation(line: 628, column: 33, scope: !321, inlinedAt: !882)
!886 = !DILocation(line: 630, column: 30, scope: !321, inlinedAt: !882)
!887 = !DILocation(line: 601, column: 32, scope: !120, inlinedAt: !888)
!888 = distinct !DILocation(line: 630, column: 5, scope: !321, inlinedAt: !882)
!889 = !DILocation(line: 601, column: 8, scope: !120, inlinedAt: !888)
!890 = !DILocation(line: 601, column: 17, scope: !120, inlinedAt: !888)
!891 = !DILocation(line: 601, column: 25, scope: !120, inlinedAt: !888)
!892 = !DILocation(line: 602, column: 25, scope: !120, inlinedAt: !888)
!893 = !DILocation(line: 631, column: 12, scope: !321, inlinedAt: !882)
!894 = !DILocation(line: 632, column: 16, scope: !321, inlinedAt: !882)
!895 = !DILocation(line: 632, column: 5, scope: !321, inlinedAt: !882)
!896 = !DILocation(line: 634, column: 34, scope: !321, inlinedAt: !882)
!897 = !DILocation(line: 280, column: 3, scope: !338, inlinedAt: !898)
!898 = distinct !DILocation(line: 302, column: 10, scope: !340, inlinedAt: !899)
!899 = distinct !DILocation(line: 317, column: 12, scope: !342, inlinedAt: !900)
!900 = distinct !DILocation(line: 139, column: 7, scope: !344, inlinedAt: !901)
!901 = distinct !DILocation(line: 289, column: 9, scope: !346, inlinedAt: !902)
!902 = distinct !DILocation(line: 578, column: 5, scope: !348, inlinedAt: !903)
!903 = distinct !DILocation(line: 635, column: 7, scope: !321, inlinedAt: !882)
!904 = !DILocation(line: 1547, column: 1, scope: !816)
!905 = !DILocation(line: 461, column: 23, scope: !377, inlinedAt: !906)
!906 = distinct !DILocation(line: 464, column: 18, scope: !379, inlinedAt: !907)
!907 = distinct !DILocation(line: 33, column: 18, scope: !390, inlinedAt: !908)
!908 = distinct !DILocation(line: 47, column: 10, scope: !393, inlinedAt: !909)
!909 = distinct !DILocation(line: 1484, column: 23, scope: !381, inlinedAt: !832)
!910 = !DILocation(line: 33, column: 3, scope: !390, inlinedAt: !908)
!911 = !DILocation(line: 34, column: 5, scope: !390, inlinedAt: !908)
!912 = !DILocation(line: 441, column: 22, scope: !398, inlinedAt: !913)
!913 = distinct !DILocation(line: 33, column: 29, scope: !390, inlinedAt: !908)
!914 = distinct !{!914, !910, !915, !113}
!915 = !DILocation(line: 34, column: 7, scope: !390, inlinedAt: !908)
!916 = !DILocation(line: 1484, column: 47, scope: !381, inlinedAt: !832)
!917 = !DILocation(line: 0, scope: !390, inlinedAt: !908)
!918 = !DILocation(line: 1485, column: 18, scope: !381, inlinedAt: !832)
!919 = !DILocation(line: 1486, column: 20, scope: !381, inlinedAt: !832)
!920 = distinct !DISubprogram(name: "__sort<(lambda at s03_list_forward_list.cpp:25:11)>", scope: !598, file: !598, line: 1451, type: !921, scopeLine: 1451, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!921 = !DISubroutineType(cc: DW_CC_nocall, types: !10)
!922 = !DILocation(line: 1452, column: 3, scope: !920)
!923 = !DILocation(line: 1457, column: 22, scope: !920)
!924 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !925)
!925 = distinct !DILocation(line: 1457, column: 31, scope: !920)
!926 = !DILocation(line: 1457, column: 31, scope: !920)
!927 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !928)
!928 = distinct !DILocation(line: 1457, column: 52, scope: !920)
!929 = !DILocation(line: 1457, column: 52, scope: !920)
!930 = !DILocation(line: 25, column: 39, scope: !931, inlinedAt: !932)
!931 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!932 = distinct !DILocation(line: 1457, column: 9, scope: !920)
!933 = !DILocation(line: 1457, column: 9, scope: !920)
!934 = !DILocation(line: 1459, column: 26, scope: !920)
!935 = !DILocation(line: 1460, column: 26, scope: !920)
!936 = !DILocation(line: 1462, column: 5, scope: !920)
!937 = !DILocation(line: 1465, column: 32, scope: !920)
!938 = !DILocation(line: 1466, column: 32, scope: !920)
!939 = !DILocation(line: 40, column: 14, scope: !688, inlinedAt: !940)
!940 = distinct !DILocation(line: 71, column: 3, scope: !690, inlinedAt: !941)
!941 = distinct !DILocation(line: 35, column: 3, scope: !692, inlinedAt: !942)
!942 = distinct !DILocation(line: 1467, column: 27, scope: !920)
!943 = !DILocation(line: 40, column: 3, scope: !688, inlinedAt: !940)
!944 = !DILocation(line: 1467, scope: !920)
!945 = !DILocation(line: 394, column: 47, scope: !601, inlinedAt: !946)
!946 = distinct !DILocation(line: 41, column: 5, scope: !688, inlinedAt: !940)
!947 = distinct !{!947, !943, !948, !113}
!948 = !DILocation(line: 41, column: 7, scope: !688, inlinedAt: !940)
!949 = !DILocation(line: 1468, column: 32, scope: !920)
!950 = !DILocation(line: 1469, column: 25, scope: !920)
!951 = !DILocation(line: 1470, column: 18, scope: !920)
!952 = !DILocation(line: 1470, column: 47, scope: !920)
!953 = !DILocation(line: 1409, column: 12, scope: !954, inlinedAt: !955)
!954 = distinct !DISubprogram(name: "__merge<(lambda at s03_list_forward_list.cpp:25:11)>", scope: !598, file: !598, line: 1408, type: !9, scopeLine: 1408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!955 = distinct !DILocation(line: 1470, column: 10, scope: !920)
!956 = !DILocation(line: 1409, column: 7, scope: !954, inlinedAt: !955)
!957 = !DILocation(line: 1411, column: 12, scope: !954, inlinedAt: !955)
!958 = !DILocation(line: 1411, column: 7, scope: !954, inlinedAt: !955)
!959 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !960)
!960 = distinct !DILocation(line: 1414, column: 20, scope: !954, inlinedAt: !955)
!961 = !DILocation(line: 1414, column: 20, scope: !954, inlinedAt: !955)
!962 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !963)
!963 = distinct !DILocation(line: 1414, column: 41, scope: !954, inlinedAt: !955)
!964 = !DILocation(line: 1414, column: 41, scope: !954, inlinedAt: !955)
!965 = !DILocation(line: 25, column: 39, scope: !931, inlinedAt: !966)
!966 = distinct !DILocation(line: 1414, column: 7, scope: !954, inlinedAt: !955)
!967 = !DILocation(line: 1414, column: 7, scope: !954, inlinedAt: !955)
!968 = !DILocation(line: 0, scope: !954, inlinedAt: !955)
!969 = !DILocation(line: 1416, column: 17, scope: !954, inlinedAt: !955)
!970 = !DILocation(line: 1416, column: 25, scope: !954, inlinedAt: !955)
!971 = !DILocation(line: 1416, column: 36, scope: !954, inlinedAt: !955)
!972 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !973)
!973 = distinct !DILocation(line: 1416, column: 60, scope: !954, inlinedAt: !955)
!974 = !DILocation(line: 1416, column: 60, scope: !954, inlinedAt: !955)
!975 = !DILocation(line: 25, column: 39, scope: !931, inlinedAt: !976)
!976 = distinct !DILocation(line: 1416, column: 39, scope: !954, inlinedAt: !955)
!977 = !DILocation(line: 1416, column: 5, scope: !954, inlinedAt: !955)
!978 = distinct !{!978, !977, !979, !113}
!979 = !DILocation(line: 1417, column: 18, scope: !954, inlinedAt: !955)
!980 = !DILocation(line: 1420, column: 18, scope: !954, inlinedAt: !955)
!981 = !DILocation(line: 1421, column: 3, scope: !954, inlinedAt: !955)
!982 = !DILocation(line: 1425, column: 15, scope: !954, inlinedAt: !955)
!983 = !DILocation(line: 1425, column: 26, scope: !954, inlinedAt: !955)
!984 = !DILocation(line: 1425, column: 3, scope: !954, inlinedAt: !955)
!985 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !986)
!986 = distinct !DILocation(line: 1426, column: 22, scope: !954, inlinedAt: !955)
!987 = !DILocation(line: 1426, column: 22, scope: !954, inlinedAt: !955)
!988 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !989)
!989 = distinct !DILocation(line: 1426, column: 43, scope: !954, inlinedAt: !955)
!990 = !DILocation(line: 1426, column: 43, scope: !954, inlinedAt: !955)
!991 = !DILocation(line: 25, column: 39, scope: !931, inlinedAt: !992)
!992 = distinct !DILocation(line: 1426, column: 9, scope: !954, inlinedAt: !955)
!993 = !DILocation(line: 1426, column: 9, scope: !954, inlinedAt: !955)
!994 = !DILocation(line: 1428, column: 19, scope: !954, inlinedAt: !955)
!995 = !DILocation(line: 1428, column: 27, scope: !954, inlinedAt: !955)
!996 = !DILocation(line: 1428, column: 38, scope: !954, inlinedAt: !955)
!997 = !DILocation(line: 330, column: 53, scope: !635, inlinedAt: !998)
!998 = distinct !DILocation(line: 1428, column: 62, scope: !954, inlinedAt: !955)
!999 = !DILocation(line: 1428, column: 62, scope: !954, inlinedAt: !955)
!1000 = !DILocation(line: 25, column: 39, scope: !931, inlinedAt: !1001)
!1001 = distinct !DILocation(line: 1428, column: 41, scope: !954, inlinedAt: !955)
!1002 = !DILocation(line: 1428, column: 7, scope: !954, inlinedAt: !955)
!1003 = distinct !{!1003, !1002, !1004, !113}
!1004 = !DILocation(line: 1429, column: 20, scope: !954, inlinedAt: !955)
!1005 = !DILocation(line: 1430, column: 20, scope: !954, inlinedAt: !955)
!1006 = !DILocation(line: 1431, column: 27, scope: !954, inlinedAt: !955)
!1007 = !DILocation(line: 1432, column: 20, scope: !954, inlinedAt: !955)
!1008 = !DILocation(line: 1433, column: 5, scope: !954, inlinedAt: !955)
!1009 = distinct !{!1009, !984, !1010, !113}
!1010 = !DILocation(line: 1436, column: 3, scope: !954, inlinedAt: !955)
!1011 = !DILocation(line: 1437, column: 7, scope: !954, inlinedAt: !955)
!1012 = !DILocation(line: 1438, column: 18, scope: !954, inlinedAt: !955)
!1013 = !DILocation(line: 1438, column: 5, scope: !954, inlinedAt: !955)
!1014 = !DILocation(line: 0, scope: !920)
!1015 = !DILocation(line: 1471, column: 1, scope: !920)
!1016 = distinct !DISubprogram(name: "__sort<(lambda at s03_list_forward_list.cpp:35:10)>", scope: !14, file: !14, line: 1598, type: !921, scopeLine: 1598, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1017 = !DILocation(line: 1599, column: 3, scope: !1016)
!1018 = !DILocation(line: 393, column: 22, scope: !1019, inlinedAt: !1020)
!1019 = distinct !DISubprogram(name: "operator--", scope: !14, file: !14, line: 392, type: !9, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1020 = distinct !DILocation(line: 1604, column: 17, scope: !1016)
!1021 = !{!808, !22, i64 0}
!1022 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1024)
!1023 = distinct !DISubprogram(name: "__get_value", scope: !14, file: !14, line: 326, type: !9, scopeLine: 326, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1024 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1026)
!1025 = distinct !DISubprogram(name: "operator*", scope: !14, file: !14, line: 377, type: !9, scopeLine: 377, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1026 = distinct !DILocation(line: 1604, column: 16, scope: !1016)
!1027 = !DILocation(line: 1604, column: 16, scope: !1016)
!1028 = !{!1029, !1029, i64 0}
!1029 = !{!"double", !23, i64 0}
!1030 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1031)
!1031 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 1604, column: 25, scope: !1016)
!1033 = !DILocation(line: 1604, column: 25, scope: !1016)
!1034 = !DILocation(line: 35, column: 44, scope: !1035, inlinedAt: !1036)
!1035 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1036 = distinct !DILocation(line: 1604, column: 9, scope: !1016)
!1037 = !DILocation(line: 1604, column: 9, scope: !1016)
!1038 = !DILocation(line: 601, column: 32, scope: !1039, inlinedAt: !1040)
!1039 = distinct !DISubprogram(name: "__unlink_nodes", scope: !14, file: !14, line: 600, type: !9, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1040 = distinct !DILocation(line: 1606, column: 7, scope: !1016)
!1041 = !{!808, !22, i64 8}
!1042 = !DILocation(line: 601, column: 8, scope: !1039, inlinedAt: !1040)
!1043 = !DILocation(line: 601, column: 17, scope: !1039, inlinedAt: !1040)
!1044 = !DILocation(line: 601, column: 25, scope: !1039, inlinedAt: !1040)
!1045 = !DILocation(line: 602, column: 25, scope: !1039, inlinedAt: !1040)
!1046 = !DILocation(line: 973, column: 8, scope: !1047, inlinedAt: !1048)
!1047 = distinct !DISubprogram(name: "__link_nodes", scope: !14, file: !14, line: 972, type: !9, scopeLine: 972, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1048 = distinct !DILocation(line: 1607, column: 7, scope: !1016)
!1049 = !DILocation(line: 973, column: 17, scope: !1047, inlinedAt: !1048)
!1050 = !DILocation(line: 973, column: 25, scope: !1047, inlinedAt: !1048)
!1051 = !DILocation(line: 974, column: 25, scope: !1047, inlinedAt: !1048)
!1052 = !DILocation(line: 975, column: 25, scope: !1047, inlinedAt: !1048)
!1053 = !DILocation(line: 976, column: 25, scope: !1047, inlinedAt: !1048)
!1054 = !DILocation(line: 1612, column: 24, scope: !1016)
!1055 = !DILocation(line: 48, column: 5, scope: !1056, inlinedAt: !1057)
!1056 = distinct !DISubprogram(name: "__advance<std::__1::__list_iterator<double, void *> >", scope: !90, file: !90, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1057 = distinct !DILocation(line: 71, column: 3, scope: !1058, inlinedAt: !1059)
!1058 = distinct !DISubprogram(name: "advance<std::__1::__list_iterator<double, void *>, long, long, void>", scope: !90, file: !90, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1059 = distinct !DILocation(line: 35, column: 3, scope: !1060, inlinedAt: !1061)
!1060 = distinct !DISubprogram(name: "next<std::__1::__list_iterator<double, void *>, 0>", scope: !95, file: !95, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1061 = distinct !DILocation(line: 1613, column: 20, scope: !1016)
!1062 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1064)
!1063 = distinct !DISubprogram(name: "operator++", scope: !14, file: !14, line: 382, type: !9, scopeLine: 382, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1064 = distinct !DILocation(line: 49, column: 7, scope: !1056, inlinedAt: !1057)
!1065 = !DILocation(line: 48, column: 21, scope: !1056, inlinedAt: !1057)
!1066 = !DILocation(line: 48, column: 16, scope: !1056, inlinedAt: !1057)
!1067 = distinct !{!1067, !1055, !1068, !113}
!1068 = !DILocation(line: 49, column: 9, scope: !1056, inlinedAt: !1057)
!1069 = !DILocation(line: 1614, column: 25, scope: !1016)
!1070 = !DILocation(line: 1615, column: 49, scope: !1016)
!1071 = !DILocation(line: 1615, column: 26, scope: !1016)
!1072 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1073)
!1073 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1074)
!1074 = distinct !DILocation(line: 1616, column: 14, scope: !1016)
!1075 = !DILocation(line: 1616, column: 14, scope: !1016)
!1076 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1077)
!1077 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1078)
!1078 = distinct !DILocation(line: 1616, column: 21, scope: !1016)
!1079 = !DILocation(line: 1616, column: 21, scope: !1016)
!1080 = !DILocation(line: 35, column: 44, scope: !1035, inlinedAt: !1081)
!1081 = distinct !DILocation(line: 1616, column: 7, scope: !1016)
!1082 = !DILocation(line: 1616, column: 7, scope: !1016)
!1083 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1084)
!1084 = distinct !DILocation(line: 49, column: 7, scope: !1056, inlinedAt: !1085)
!1085 = distinct !DILocation(line: 71, column: 3, scope: !1058, inlinedAt: !1086)
!1086 = distinct !DILocation(line: 35, column: 3, scope: !1060, inlinedAt: !1087)
!1087 = distinct !DILocation(line: 1617, column: 21, scope: !1016)
!1088 = !DILocation(line: 403, column: 23, scope: !1089, inlinedAt: !1090)
!1089 = distinct !DISubprogram(name: "operator==", scope: !14, file: !14, line: 402, type: !9, scopeLine: 402, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1090 = distinct !DILocation(line: 406, column: 18, scope: !1091, inlinedAt: !1092)
!1091 = distinct !DISubprogram(name: "operator!=", scope: !14, file: !14, line: 405, type: !9, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1092 = distinct !DILocation(line: 1618, column: 17, scope: !1016)
!1093 = !DILocation(line: 1618, column: 25, scope: !1016)
!1094 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1095)
!1095 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1096)
!1096 = distinct !DILocation(line: 1618, column: 35, scope: !1016)
!1097 = !DILocation(line: 1618, column: 35, scope: !1016)
!1098 = !DILocation(line: 35, column: 44, scope: !1035, inlinedAt: !1099)
!1099 = distinct !DILocation(line: 1618, column: 28, scope: !1016)
!1100 = !DILocation(line: 1618, column: 5, scope: !1016)
!1101 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1102)
!1102 = distinct !DILocation(line: 1618, column: 50, scope: !1016)
!1103 = distinct !{!1103, !1100, !1104, !113}
!1104 = !DILocation(line: 1619, column: 7, scope: !1016)
!1105 = !DILocation(line: 0, scope: !1016)
!1106 = !DILocation(line: 1621, column: 39, scope: !1016)
!1107 = !DILocation(line: 601, column: 32, scope: !1039, inlinedAt: !1108)
!1108 = distinct !DILocation(line: 1624, column: 5, scope: !1016)
!1109 = !DILocation(line: 601, column: 8, scope: !1039, inlinedAt: !1108)
!1110 = !DILocation(line: 601, column: 17, scope: !1039, inlinedAt: !1108)
!1111 = !DILocation(line: 601, column: 25, scope: !1039, inlinedAt: !1108)
!1112 = !DILocation(line: 602, column: 25, scope: !1039, inlinedAt: !1108)
!1113 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1114)
!1114 = distinct !DILocation(line: 49, column: 7, scope: !1056, inlinedAt: !1115)
!1115 = distinct !DILocation(line: 71, column: 3, scope: !1058, inlinedAt: !1116)
!1116 = distinct !DILocation(line: 35, column: 3, scope: !1060, inlinedAt: !1117)
!1117 = distinct !DILocation(line: 1625, column: 12, scope: !1016)
!1118 = !DILocation(line: 973, column: 8, scope: !1047, inlinedAt: !1119)
!1119 = distinct !DILocation(line: 1626, column: 5, scope: !1016)
!1120 = !DILocation(line: 973, column: 17, scope: !1047, inlinedAt: !1119)
!1121 = !DILocation(line: 973, column: 25, scope: !1047, inlinedAt: !1119)
!1122 = !DILocation(line: 974, column: 25, scope: !1047, inlinedAt: !1119)
!1123 = !DILocation(line: 975, column: 25, scope: !1047, inlinedAt: !1119)
!1124 = !DILocation(line: 976, column: 25, scope: !1047, inlinedAt: !1119)
!1125 = !DILocation(line: 1628, column: 3, scope: !1016)
!1126 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1127)
!1127 = distinct !DILocation(line: 1629, column: 5, scope: !1016)
!1128 = !DILocation(line: 403, column: 23, scope: !1089, inlinedAt: !1129)
!1129 = distinct !DILocation(line: 406, column: 18, scope: !1091, inlinedAt: !1130)
!1130 = distinct !DILocation(line: 1630, column: 15, scope: !1016)
!1131 = !DILocation(line: 1630, column: 23, scope: !1016)
!1132 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1133)
!1133 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1134)
!1134 = distinct !DILocation(line: 1631, column: 16, scope: !1016)
!1135 = !DILocation(line: 1631, column: 16, scope: !1016)
!1136 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1137)
!1137 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1138)
!1138 = distinct !DILocation(line: 1631, column: 23, scope: !1016)
!1139 = !DILocation(line: 1631, column: 23, scope: !1016)
!1140 = !DILocation(line: 35, column: 44, scope: !1035, inlinedAt: !1141)
!1141 = distinct !DILocation(line: 1631, column: 9, scope: !1016)
!1142 = !DILocation(line: 1631, column: 9, scope: !1016)
!1143 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1144)
!1144 = distinct !DILocation(line: 49, column: 7, scope: !1056, inlinedAt: !1145)
!1145 = distinct !DILocation(line: 71, column: 3, scope: !1058, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 35, column: 3, scope: !1060, inlinedAt: !1147)
!1147 = distinct !DILocation(line: 1632, column: 23, scope: !1016)
!1148 = !DILocation(line: 403, column: 23, scope: !1089, inlinedAt: !1149)
!1149 = distinct !DILocation(line: 406, column: 18, scope: !1091, inlinedAt: !1150)
!1150 = distinct !DILocation(line: 1633, column: 19, scope: !1016)
!1151 = !DILocation(line: 1633, column: 27, scope: !1016)
!1152 = !DILocation(line: 326, column: 53, scope: !1023, inlinedAt: !1153)
!1153 = distinct !DILocation(line: 377, column: 83, scope: !1025, inlinedAt: !1154)
!1154 = distinct !DILocation(line: 1633, column: 37, scope: !1016)
!1155 = !DILocation(line: 1633, column: 37, scope: !1016)
!1156 = !DILocation(line: 35, column: 44, scope: !1035, inlinedAt: !1157)
!1157 = distinct !DILocation(line: 1633, column: 30, scope: !1016)
!1158 = !DILocation(line: 1633, column: 7, scope: !1016)
!1159 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1160)
!1160 = distinct !DILocation(line: 1633, column: 52, scope: !1016)
!1161 = distinct !{!1161, !1158, !1162, !113}
!1162 = !DILocation(line: 1634, column: 9, scope: !1016)
!1163 = !DILocation(line: 1636, column: 41, scope: !1016)
!1164 = !DILocation(line: 403, column: 23, scope: !1089, inlinedAt: !1165)
!1165 = distinct !DILocation(line: 1637, column: 16, scope: !1016)
!1166 = !DILocation(line: 601, column: 32, scope: !1039, inlinedAt: !1167)
!1167 = distinct !DILocation(line: 1640, column: 7, scope: !1016)
!1168 = !DILocation(line: 601, column: 8, scope: !1039, inlinedAt: !1167)
!1169 = !DILocation(line: 601, column: 17, scope: !1039, inlinedAt: !1167)
!1170 = !DILocation(line: 601, column: 25, scope: !1039, inlinedAt: !1167)
!1171 = !DILocation(line: 602, column: 25, scope: !1039, inlinedAt: !1167)
!1172 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1173)
!1173 = distinct !DILocation(line: 49, column: 7, scope: !1056, inlinedAt: !1174)
!1174 = distinct !DILocation(line: 71, column: 3, scope: !1058, inlinedAt: !1175)
!1175 = distinct !DILocation(line: 35, column: 3, scope: !1060, inlinedAt: !1176)
!1176 = distinct !DILocation(line: 1641, column: 14, scope: !1016)
!1177 = !DILocation(line: 1637, column: 11, scope: !1016)
!1178 = !DILocation(line: 973, column: 8, scope: !1047, inlinedAt: !1179)
!1179 = distinct !DILocation(line: 1642, column: 7, scope: !1016)
!1180 = !DILocation(line: 973, column: 17, scope: !1047, inlinedAt: !1179)
!1181 = !DILocation(line: 973, column: 25, scope: !1047, inlinedAt: !1179)
!1182 = !DILocation(line: 974, column: 25, scope: !1047, inlinedAt: !1179)
!1183 = !DILocation(line: 975, column: 25, scope: !1047, inlinedAt: !1179)
!1184 = !DILocation(line: 976, column: 25, scope: !1047, inlinedAt: !1179)
!1185 = !DILocation(line: 1644, column: 5, scope: !1016)
!1186 = !DILocation(line: 383, column: 22, scope: !1063, inlinedAt: !1187)
!1187 = distinct !DILocation(line: 1645, column: 7, scope: !1016)
!1188 = distinct !{!1188, !1189, !1190, !113}
!1189 = !DILocation(line: 1630, column: 3, scope: !1016)
!1190 = !DILocation(line: 1646, column: 3, scope: !1016)
!1191 = !DILocation(line: 1648, column: 1, scope: !1016)
