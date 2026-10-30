; ModuleID = 'p07_kmp_search.cpp'
source_filename = "p07_kmp_search.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.3, i64, ptr }
%struct.anon.3 = type { i64 }
%"struct.std::__1::basic_string<char>::__short" = type { %struct.anon, [0 x i8], [23 x i8] }
%struct.anon = type { i8 }
%"class.std::__1::vector.8" = type { ptr, ptr, %"class.std::__1::__compressed_pair.9" }
%"class.std::__1::__compressed_pair.9" = type { %"struct.std::__1::__compressed_pair_elem.10" }
%"struct.std::__1::__compressed_pair_elem.10" = type { ptr }
%"class.std::__1::basic_string" = type { %"class.std::__1::__compressed_pair.1" }
%"class.std::__1::__compressed_pair.1" = type { %"struct.std::__1::__compressed_pair_elem.2" }
%"struct.std::__1::__compressed_pair_elem.2" = type { %"struct.std::__1::basic_string<char>::__rep" }
%"struct.std::__1::basic_string<char>::__rep" = type { %union.anon }
%union.anon = type { %"struct.std::__1::basic_string<char>::__long" }

$_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

$_ZSt28__throw_bad_array_new_lengthB8ne180100v = comdat any

$_ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_out_of_rangeB8ne180100Ev = comdat any

$_ZNSt3__120__throw_out_of_rangeB8ne180100EPKc = comdat any

$_ZNSt12out_of_rangeC2B8ne180100EPKc = comdat any

$_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ne180100Ev = comdat any

@.str = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"aab\00", align 1
@.str.2 = private unnamed_addr constant [6 x i8] c"cabca\00", align 1
@.str.3 = private unnamed_addr constant [9 x i8] c"abcabcab\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"ccccc\00", align 1
@__const.main.pats = private unnamed_addr constant [5 x ptr] [ptr @.str, ptr @.str.1, ptr @.str.2, ptr @.str.3, ptr @.str.4], align 16
@.str.5 = private unnamed_addr constant [47 x i8] c"%-9s kmp=%zu horspool=%zu naive=%zu first=%zu\0A\00", align 1
@.str.6 = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTISt20bad_array_new_length = external constant ptr
@.str.7 = private unnamed_addr constant [13 x i8] c"basic_string\00", align 1
@_ZTISt12out_of_range = external constant ptr
@_ZTVSt12out_of_range = external unnamed_addr constant { [5 x ptr] }, align 8

; Function Attrs: mustprogress uwtable
define dso_local void @_Z11kmp_failureRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE(ptr dead_on_unwind noalias writable sret(%"class.std::__1::vector") align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %3 = load i8, ptr %1, align 8, !dbg !11
  %4 = and i8 %3, 1, !dbg !11
  %5 = icmp eq i8 %4, 0, !dbg !17
  %6 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1, !dbg !18
  %7 = load i64, ptr %6, align 8, !dbg !18
  %8 = lshr i8 %3, 1, !dbg !18
  %9 = zext nneg i8 %8 to i64, !dbg !18
  %10 = select i1 %5, i64 %9, i64 %7, !dbg !18
  %11 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !19
  %12 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !23
  %13 = icmp eq i64 %10, 0, !dbg !24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false), !dbg !19
  br i1 %13, label %133, label %14, !dbg !25

14:                                               ; preds = %2
  %15 = icmp ugt i64 %10, 4611686018427387903, !dbg !26
  br i1 %15, label %16, label %18, !dbg !29

16:                                               ; preds = %14
  invoke void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #18
          to label %17 unwind label %21, !dbg !30

17:                                               ; preds = %16
  unreachable, !dbg !30

18:                                               ; preds = %14
  %19 = shl nuw i64 %10, 2, !dbg !31
  %20 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %19) #19
          to label %27 unwind label %21, !dbg !38

21:                                               ; preds = %18, %16
  %22 = landingpad { ptr, i32 }
          cleanup, !dbg !44
  %23 = load ptr, ptr %0, align 8, !dbg !45, !tbaa !51
  %24 = icmp eq ptr %23, null, !dbg !58
  br i1 %24, label %26, label %25, !dbg !59

25:                                               ; preds = %21
  store ptr %23, ptr %11, align 8, !dbg !60, !tbaa !65
  tail call void @_ZdlPv(ptr noundef nonnull %23) #20, !dbg !66
  br label %26, !dbg !78

26:                                               ; preds = %25, %21
  resume { ptr, i32 } %22, !dbg !44

27:                                               ; preds = %18
  store ptr %20, ptr %0, align 8, !dbg !79, !tbaa !51
  %28 = getelementptr inbounds i32, ptr %20, i64 %10, !dbg !80
  store ptr %28, ptr %12, align 8, !dbg !81, !tbaa !82
  tail call void @llvm.memset.p0.i64(ptr nonnull align 4 %20, i8 0, i64 %19, i1 false), !dbg !83, !tbaa !90
  store ptr %28, ptr %11, align 8, !dbg !92, !tbaa !65
  %29 = icmp eq i64 %10, 1, !dbg !95
  br i1 %29, label %133, label %30, !dbg !96

30:                                               ; preds = %27
  %31 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2
  %32 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2
  %33 = load ptr, ptr %31, align 8, !dbg !97
  %34 = select i1 %5, ptr %32, ptr %33
  %35 = select i1 %5, ptr %32, ptr %33
  %36 = getelementptr i32, ptr %20, i64 -1
  %37 = add nsw i64 %10, -1, !dbg !96
  %38 = and i64 %37, 1, !dbg !96
  %39 = icmp eq i64 %10, 2, !dbg !96
  br i1 %39, label %102, label %40, !dbg !96

40:                                               ; preds = %30
  %41 = and i64 %37, -2, !dbg !96
  br label %42, !dbg !96

42:                                               ; preds = %87, %40
  %43 = phi i64 [ 1, %40 ], [ %99, %87 ]
  %44 = phi i32 [ 0, %40 ], [ %97, %87 ]
  %45 = phi i64 [ 0, %40 ], [ %100, %87 ]
  %46 = icmp sgt i32 %44, 0, !dbg !100
  br i1 %46, label %47, label %60, !dbg !101

47:                                               ; preds = %42
  %48 = getelementptr inbounds i8, ptr %35, i64 %43
  %49 = load i8, ptr %48, align 1, !tbaa !102
  br label %50, !dbg !103

50:                                               ; preds = %47, %56
  %51 = phi i32 [ %58, %56 ], [ %44, %47 ]
  %52 = zext nneg i32 %51 to i64
  %53 = getelementptr inbounds i8, ptr %35, i64 %52, !dbg !104
  %54 = load i8, ptr %53, align 1, !dbg !106, !tbaa !102
  %55 = icmp eq i8 %49, %54, !dbg !107
  br i1 %55, label %60, label %56, !dbg !103

56:                                               ; preds = %50
  %57 = getelementptr i32, ptr %36, i64 %52, !dbg !108
  %58 = load i32, ptr %57, align 4, !dbg !111, !tbaa !90
  %59 = icmp sgt i32 %58, 0, !dbg !100
  br i1 %59, label %50, label %60, !dbg !101, !llvm.loop !112

60:                                               ; preds = %50, %56, %42
  %61 = phi ptr [ %34, %42 ], [ %35, %56 ], [ %35, %50 ], !dbg !97
  %62 = phi i32 [ %44, %42 ], [ %51, %50 ], [ %58, %56 ], !dbg !115
  %63 = getelementptr inbounds i8, ptr %61, i64 %43, !dbg !116
  %64 = load i8, ptr %63, align 1, !dbg !117, !tbaa !102
  %65 = sext i32 %62 to i64, !dbg !118
  %66 = getelementptr inbounds i8, ptr %61, i64 %65, !dbg !119
  %67 = load i8, ptr %66, align 1, !dbg !121, !tbaa !102
  %68 = icmp eq i8 %64, %67, !dbg !122
  %69 = zext i1 %68 to i32, !dbg !117
  %70 = add nsw i32 %62, %69, !dbg !117
  %71 = getelementptr inbounds i32, ptr %20, i64 %43, !dbg !123
  store i32 %70, ptr %71, align 4, !dbg !125, !tbaa !90
  %72 = add nuw i64 %43, 1, !dbg !126
  %73 = icmp sgt i32 %70, 0, !dbg !100
  br i1 %73, label %74, label %87, !dbg !101

74:                                               ; preds = %60
  %75 = getelementptr inbounds i8, ptr %35, i64 %72
  %76 = load i8, ptr %75, align 1, !tbaa !102
  br label %77, !dbg !103

77:                                               ; preds = %83, %74
  %78 = phi i32 [ %85, %83 ], [ %70, %74 ]
  %79 = zext nneg i32 %78 to i64
  %80 = getelementptr inbounds i8, ptr %35, i64 %79, !dbg !104
  %81 = load i8, ptr %80, align 1, !dbg !106, !tbaa !102
  %82 = icmp eq i8 %76, %81, !dbg !107
  br i1 %82, label %87, label %83, !dbg !103

83:                                               ; preds = %77
  %84 = getelementptr i32, ptr %36, i64 %79, !dbg !108
  %85 = load i32, ptr %84, align 4, !dbg !111, !tbaa !90
  %86 = icmp sgt i32 %85, 0, !dbg !100
  br i1 %86, label %77, label %87, !dbg !101, !llvm.loop !112

87:                                               ; preds = %77, %83, %60
  %88 = phi ptr [ %34, %60 ], [ %35, %83 ], [ %35, %77 ], !dbg !97
  %89 = phi i32 [ %70, %60 ], [ %78, %77 ], [ %85, %83 ], !dbg !115
  %90 = getelementptr inbounds i8, ptr %88, i64 %72, !dbg !116
  %91 = load i8, ptr %90, align 1, !dbg !117, !tbaa !102
  %92 = sext i32 %89 to i64, !dbg !118
  %93 = getelementptr inbounds i8, ptr %88, i64 %92, !dbg !119
  %94 = load i8, ptr %93, align 1, !dbg !121, !tbaa !102
  %95 = icmp eq i8 %91, %94, !dbg !122
  %96 = zext i1 %95 to i32, !dbg !117
  %97 = add nsw i32 %89, %96, !dbg !117
  %98 = getelementptr inbounds i32, ptr %20, i64 %72, !dbg !123
  store i32 %97, ptr %98, align 4, !dbg !125, !tbaa !90
  %99 = add nuw i64 %43, 2, !dbg !126
  %100 = add i64 %45, 2, !dbg !96
  %101 = icmp eq i64 %100, %41, !dbg !96
  br i1 %101, label %102, label %42, !dbg !96, !llvm.loop !127

102:                                              ; preds = %87, %30
  %103 = phi i64 [ 1, %30 ], [ %99, %87 ]
  %104 = phi i32 [ 0, %30 ], [ %97, %87 ]
  %105 = icmp eq i64 %38, 0, !dbg !101
  br i1 %105, label %133, label %106, !dbg !101

106:                                              ; preds = %102
  %107 = icmp sgt i32 %104, 0, !dbg !100
  br i1 %107, label %108, label %121, !dbg !101

108:                                              ; preds = %106
  %109 = getelementptr inbounds i8, ptr %35, i64 %103
  %110 = load i8, ptr %109, align 1, !tbaa !102
  br label %111, !dbg !103

111:                                              ; preds = %117, %108
  %112 = phi i32 [ %119, %117 ], [ %104, %108 ]
  %113 = zext nneg i32 %112 to i64
  %114 = getelementptr inbounds i8, ptr %35, i64 %113, !dbg !104
  %115 = load i8, ptr %114, align 1, !dbg !106, !tbaa !102
  %116 = icmp eq i8 %110, %115, !dbg !107
  br i1 %116, label %121, label %117, !dbg !103

117:                                              ; preds = %111
  %118 = getelementptr i32, ptr %36, i64 %113, !dbg !108
  %119 = load i32, ptr %118, align 4, !dbg !111, !tbaa !90
  %120 = icmp sgt i32 %119, 0, !dbg !100
  br i1 %120, label %111, label %121, !dbg !101, !llvm.loop !112

121:                                              ; preds = %111, %117, %106
  %122 = phi ptr [ %34, %106 ], [ %35, %117 ], [ %35, %111 ], !dbg !97
  %123 = phi i32 [ %104, %106 ], [ %112, %111 ], [ %119, %117 ], !dbg !115
  %124 = getelementptr inbounds i8, ptr %122, i64 %103, !dbg !116
  %125 = load i8, ptr %124, align 1, !dbg !117, !tbaa !102
  %126 = sext i32 %123 to i64, !dbg !118
  %127 = getelementptr inbounds i8, ptr %122, i64 %126, !dbg !119
  %128 = load i8, ptr %127, align 1, !dbg !121, !tbaa !102
  %129 = icmp eq i8 %125, %128, !dbg !122
  %130 = zext i1 %129 to i32, !dbg !117
  %131 = add nsw i32 %123, %130, !dbg !117
  %132 = getelementptr inbounds i32, ptr %20, i64 %103, !dbg !123
  store i32 %131, ptr %132, align 4, !dbg !125, !tbaa !90
  br label %133, !dbg !129

133:                                              ; preds = %121, %102, %2, %27
  ret void, !dbg !129
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress uwtable
define dso_local void @_Z10kmp_searchRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEES7_(ptr dead_on_unwind noalias writable sret(%"class.std::__1::vector.8") align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %2) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !130 {
  %4 = alloca %"class.std::__1::vector", align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false), !dbg !131
  %5 = load i8, ptr %2, align 8, !dbg !134
  %6 = and i8 %5, 1, !dbg !134
  %7 = icmp eq i8 %6, 0, !dbg !139
  %8 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %2, i64 0, i32 1, !dbg !140
  %9 = load i64, ptr %8, align 8, !dbg !140
  %10 = lshr i8 %5, 1, !dbg !140
  %11 = zext nneg i8 %10 to i64, !dbg !140
  %12 = select i1 %7, i64 %11, i64 %9, !dbg !140
  %13 = icmp eq i64 %12, 0, !dbg !141
  br i1 %13, label %230, label %14, !dbg !142

14:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4) #21, !dbg !143
  invoke void @_Z11kmp_failureRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::vector") align 8 %4, ptr noundef nonnull align 8 dereferenceable(24) %2)
          to label %15 unwind label %60, !dbg !144

15:                                               ; preds = %14
  %16 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1
  %17 = load i8, ptr %1, align 8, !dbg !145
  %18 = and i8 %17, 1, !dbg !145
  %19 = icmp eq i8 %18, 0, !dbg !148
  %20 = load i64, ptr %16, align 8, !dbg !149
  %21 = lshr i8 %17, 1, !dbg !149
  %22 = zext nneg i8 %21 to i64, !dbg !149
  %23 = select i1 %19, i64 %22, i64 %20, !dbg !149
  %24 = icmp eq i64 %23, 0, !dbg !150
  br i1 %24, label %54, label %25, !dbg !151

25:                                               ; preds = %15
  %26 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2
  %27 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2
  %28 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %2, i64 0, i32 2
  %29 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %2, i64 0, i32 2
  %30 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 1
  %31 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 2
  br label %32, !dbg !151

32:                                               ; preds = %25, %210
  %33 = phi i64 [ %20, %25 ], [ %211, %210 ]
  %34 = phi i8 [ %17, %25 ], [ %212, %210 ]
  %35 = phi ptr [ null, %25 ], [ %213, %210 ]
  %36 = phi ptr [ null, %25 ], [ %214, %210 ]
  %37 = phi ptr [ null, %25 ], [ %215, %210 ]
  %38 = phi i1 [ %19, %25 ], [ %218, %210 ]
  %39 = phi i64 [ 0, %25 ], [ %94, %210 ]
  %40 = phi i32 [ 0, %25 ], [ %216, %210 ]
  %41 = icmp sgt i32 %40, 0, !dbg !152
  %42 = load ptr, ptr %26, align 8, !dbg !153
  %43 = select i1 %38, ptr %27, ptr %42
  br i1 %41, label %44, label %72, !dbg !155

44:                                               ; preds = %32
  %45 = load i8, ptr %2, align 8
  %46 = and i8 %45, 1
  %47 = icmp eq i8 %46, 0
  %48 = load ptr, ptr %28, align 8
  %49 = select i1 %47, ptr %29, ptr %48
  %50 = load ptr, ptr %4, align 8
  %51 = getelementptr i32, ptr %50, i64 -1, !dbg !155
  %52 = getelementptr inbounds i8, ptr %43, i64 %39
  %53 = load i8, ptr %52, align 1, !tbaa !102
  br label %62, !dbg !155

54:                                               ; preds = %210, %15
  %55 = load ptr, ptr %4, align 8, !dbg !156, !tbaa !51
  %56 = icmp eq ptr %55, null, !dbg !160
  br i1 %56, label %59, label %57, !dbg !161

57:                                               ; preds = %54
  %58 = getelementptr inbounds %"class.std::__1::vector", ptr %4, i64 0, i32 1, !dbg !162
  store ptr %55, ptr %58, align 8, !dbg !165, !tbaa !65
  call void @_ZdlPv(ptr noundef nonnull %55) #20, !dbg !166
  br label %59, !dbg !172

59:                                               ; preds = %54, %57
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #21, !dbg !173
  br label %230

60:                                               ; preds = %14
  %61 = landingpad { ptr, i32 }
          cleanup, !dbg !173
  br label %223, !dbg !173

62:                                               ; preds = %44, %68
  %63 = phi i32 [ %40, %44 ], [ %70, %68 ]
  %64 = zext nneg i32 %63 to i64
  %65 = getelementptr inbounds i8, ptr %49, i64 %64, !dbg !174
  %66 = load i8, ptr %65, align 1, !dbg !176, !tbaa !102
  %67 = icmp eq i8 %53, %66, !dbg !177
  br i1 %67, label %72, label %68, !dbg !178

68:                                               ; preds = %62
  %69 = getelementptr i32, ptr %51, i64 %64, !dbg !179
  %70 = load i32, ptr %69, align 4, !dbg !181, !tbaa !90
  %71 = icmp sgt i32 %70, 0, !dbg !152
  br i1 %71, label %62, label %72, !dbg !155, !llvm.loop !182

72:                                               ; preds = %62, %68, %32
  %73 = phi i32 [ %40, %32 ], [ %70, %68 ], [ %63, %62 ], !dbg !184
  %74 = getelementptr inbounds i8, ptr %43, i64 %39, !dbg !185
  %75 = load i8, ptr %74, align 1, !dbg !186, !tbaa !102
  %76 = sext i32 %73 to i64, !dbg !187
  %77 = load i8, ptr %2, align 8, !dbg !188
  %78 = and i8 %77, 1, !dbg !188
  %79 = icmp eq i8 %78, 0, !dbg !195
  %80 = load ptr, ptr %28, align 8, !dbg !196
  %81 = select i1 %79, ptr %29, ptr %80, !dbg !196
  %82 = getelementptr inbounds i8, ptr %81, i64 %76, !dbg !197
  %83 = load i8, ptr %82, align 1, !dbg !198, !tbaa !102
  %84 = icmp eq i8 %75, %83, !dbg !199
  %85 = zext i1 %84 to i32, !dbg !186
  %86 = add nsw i32 %73, %85, !dbg !186
  %87 = icmp eq i8 %78, 0, !dbg !200
  %88 = load i64, ptr %8, align 8, !dbg !203
  %89 = lshr i8 %77, 1, !dbg !203
  %90 = zext nneg i8 %89 to i64, !dbg !203
  %91 = select i1 %87, i64 %90, i64 %88, !dbg !203
  %92 = trunc i64 %91 to i32, !dbg !204
  %93 = icmp eq i32 %86, %92, !dbg !205
  %94 = add nuw i64 %39, 1, !dbg !184
  br i1 %93, label %95, label %210, !dbg !206

95:                                               ; preds = %72
  %96 = sub i64 %94, %91, !dbg !207
  %97 = icmp ult ptr %37, %36, !dbg !208
  br i1 %97, label %98, label %100, !dbg !211

98:                                               ; preds = %95
  store i64 %96, ptr %37, align 8, !dbg !212, !tbaa !219
  %99 = getelementptr inbounds i64, ptr %37, i64 1, !dbg !221
  br label %189, !dbg !222

100:                                              ; preds = %95
  %101 = ptrtoint ptr %37 to i64, !dbg !223
  %102 = ptrtoint ptr %35 to i64, !dbg !223
  %103 = sub i64 %101, %102, !dbg !223
  %104 = ashr exact i64 %103, 3, !dbg !223
  %105 = add nsw i64 %104, 1, !dbg !228
  %106 = icmp ugt i64 %105, 2305843009213693951, !dbg !229
  br i1 %106, label %107, label %109, !dbg !232

107:                                              ; preds = %100
  invoke void @_ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #18
          to label %108 unwind label %202, !dbg !233

108:                                              ; preds = %107
  unreachable, !dbg !233

109:                                              ; preds = %100
  %110 = ptrtoint ptr %36 to i64, !dbg !234
  %111 = sub i64 %110, %102, !dbg !234
  %112 = icmp ult i64 %111, 9223372036854775800, !dbg !237
  %113 = ashr exact i64 %111, 2, !dbg !238
  %114 = call i64 @llvm.umax.i64(i64 %113, i64 %105), !dbg !238
  %115 = select i1 %112, i64 %114, i64 2305843009213693951, !dbg !238
  %116 = icmp eq i64 %115, 0, !dbg !239
  br i1 %116, label %124, label %117, !dbg !243

117:                                              ; preds = %109
  %118 = icmp ugt i64 %115, 2305843009213693951, !dbg !244
  br i1 %118, label %119, label %121, !dbg !249

119:                                              ; preds = %117
  invoke void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #18
          to label %120 unwind label %202, !dbg !250

120:                                              ; preds = %119
  unreachable, !dbg !250

121:                                              ; preds = %117
  %122 = shl nuw i64 %115, 3, !dbg !251
  %123 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %122) #19
          to label %124 unwind label %200, !dbg !252

124:                                              ; preds = %121, %109
  %125 = phi ptr [ null, %109 ], [ %123, %121 ], !dbg !255
  %126 = ptrtoint ptr %125 to i64, !dbg !256
  %127 = getelementptr inbounds i64, ptr %125, i64 %104, !dbg !256
  %128 = getelementptr inbounds i64, ptr %125, i64 %115, !dbg !257
  store i64 %96, ptr %127, align 8, !dbg !258, !tbaa !219
  %129 = getelementptr inbounds i64, ptr %127, i64 1, !dbg !261
  %130 = icmp eq ptr %37, %35, !dbg !262
  br i1 %130, label %185, label %131, !dbg !283

131:                                              ; preds = %124
  %132 = add i64 %101, -8, !dbg !283
  %133 = sub i64 %132, %102, !dbg !283
  %134 = lshr i64 %133, 3, !dbg !283
  %135 = add nuw nsw i64 %134, 1, !dbg !283
  %136 = icmp ult i64 %133, 472, !dbg !283
  br i1 %136, label %175, label %137, !dbg !283

137:                                              ; preds = %131
  %138 = add i64 %101, -8, !dbg !283
  %139 = sub i64 %138, %102, !dbg !283
  %140 = and i64 %139, -8, !dbg !283
  %141 = getelementptr i8, ptr %125, i64 -8, !dbg !283
  %142 = getelementptr i8, ptr %141, i64 %103, !dbg !283
  %143 = and i64 %139, -8, !dbg !283
  %144 = sub i64 0, %143, !dbg !283
  %145 = getelementptr i8, ptr %142, i64 %144, !dbg !283
  %146 = icmp ugt ptr %145, %142, !dbg !283
  %147 = getelementptr i8, ptr %37, i64 -8, !dbg !283
  %148 = sub i64 0, %140, !dbg !283
  %149 = getelementptr i8, ptr %147, i64 %148, !dbg !283
  %150 = icmp ugt ptr %149, %147, !dbg !283
  %151 = or i1 %146, %150, !dbg !283
  br i1 %151, label %175, label %152

152:                                              ; preds = %137
  %153 = add i64 %103, %126, !dbg !283
  %154 = sub i64 %101, %153, !dbg !283
  %155 = icmp ult i64 %154, 128, !dbg !283
  br i1 %155, label %175, label %156

156:                                              ; preds = %152
  %157 = and i64 %135, 4611686018427387900, !dbg !283
  %158 = mul i64 %157, -8, !dbg !283
  %159 = getelementptr i8, ptr %127, i64 %158, !dbg !283
  %160 = mul i64 %157, -8, !dbg !283
  %161 = getelementptr i8, ptr %37, i64 %160, !dbg !283
  %162 = getelementptr i64, ptr %37, i64 -4, !dbg !283
  %163 = getelementptr i64, ptr %127, i64 -4, !dbg !283
  br label %164, !dbg !283

164:                                              ; preds = %164, %156
  %165 = phi i64 [ 0, %156 ], [ %171, %164 ]
  %166 = mul i64 %165, -8, !dbg !283
  %167 = mul i64 %165, -8, !dbg !283
  %168 = getelementptr i8, ptr %162, i64 %167, !dbg !284
  %169 = load <4 x i64>, ptr %168, align 8, !dbg !284, !tbaa !219, !noalias !285
  %170 = getelementptr i8, ptr %163, i64 %166, !dbg !294
  store <4 x i64> %169, ptr %170, align 8, !dbg !294, !tbaa !219, !noalias !285
  %171 = add nuw i64 %165, 4
  %172 = icmp eq i64 %171, %157
  br i1 %172, label %173, label %164, !llvm.loop !295

173:                                              ; preds = %164
  %174 = icmp eq i64 %135, %157, !dbg !283
  br i1 %174, label %185, label %175, !dbg !283

175:                                              ; preds = %152, %137, %131, %173
  %176 = phi ptr [ %127, %152 ], [ %127, %137 ], [ %127, %131 ], [ %159, %173 ]
  %177 = phi ptr [ %37, %152 ], [ %37, %137 ], [ %37, %131 ], [ %161, %173 ]
  br label %178, !dbg !283

178:                                              ; preds = %175, %178
  %179 = phi ptr [ %183, %178 ], [ %176, %175 ], !dbg !299
  %180 = phi ptr [ %181, %178 ], [ %177, %175 ]
  %181 = getelementptr inbounds i64, ptr %180, i64 -1, !dbg !299
  %182 = load i64, ptr %181, align 8, !dbg !284, !tbaa !219, !noalias !285
  %183 = getelementptr inbounds i64, ptr %179, i64 -1, !dbg !305
  store i64 %182, ptr %183, align 8, !dbg !294, !tbaa !219, !noalias !285
  %184 = icmp eq ptr %181, %35, !dbg !262
  br i1 %184, label %185, label %178, !dbg !283, !llvm.loop !307

185:                                              ; preds = %178, %173, %124
  %186 = phi ptr [ %127, %124 ], [ %159, %173 ], [ %183, %178 ], !dbg !308
  store ptr %186, ptr %0, align 8, !dbg !308, !tbaa !82
  store ptr %129, ptr %30, align 8, !dbg !312, !tbaa !82
  store ptr %128, ptr %31, align 8, !dbg !314, !tbaa !82
  %187 = icmp eq ptr %35, null, !dbg !316
  br i1 %187, label %189, label %188, !dbg !316

188:                                              ; preds = %185
  call void @_ZdlPv(ptr noundef nonnull %35) #20, !dbg !319
  br label %189, !dbg !327

189:                                              ; preds = %188, %185, %98
  %190 = phi ptr [ %35, %98 ], [ %186, %185 ], [ %186, %188 ]
  %191 = phi ptr [ %36, %98 ], [ %128, %185 ], [ %128, %188 ]
  %192 = phi ptr [ %99, %98 ], [ %129, %185 ], [ %129, %188 ], !dbg !328
  store ptr %192, ptr %30, align 8, !dbg !329, !tbaa !330
  %193 = load ptr, ptr %4, align 8, !dbg !334, !tbaa !51
  %194 = sext i32 %86 to i64, !dbg !336
  %195 = getelementptr i32, ptr %193, i64 %194, !dbg !336
  %196 = getelementptr i32, ptr %195, i64 -1, !dbg !336
  %197 = load i32, ptr %196, align 4, !dbg !337, !tbaa !90
  %198 = load i8, ptr %1, align 8, !dbg !145
  %199 = load i64, ptr %16, align 8, !dbg !149
  br label %210, !dbg !338

200:                                              ; preds = %121
  %201 = landingpad { ptr, i32 }
          cleanup, !dbg !173
  br label %204, !dbg !173

202:                                              ; preds = %107, %119
  %203 = landingpad { ptr, i32 }
          cleanup, !dbg !173
  br label %204, !dbg !173

204:                                              ; preds = %202, %200
  %205 = phi { ptr, i32 } [ %201, %200 ], [ %203, %202 ]
  %206 = load ptr, ptr %4, align 8, !dbg !339, !tbaa !51
  %207 = icmp eq ptr %206, null, !dbg !342
  br i1 %207, label %223, label %208, !dbg !343

208:                                              ; preds = %204
  %209 = getelementptr inbounds %"class.std::__1::vector", ptr %4, i64 0, i32 1, !dbg !344
  store ptr %206, ptr %209, align 8, !dbg !347, !tbaa !65
  call void @_ZdlPv(ptr noundef nonnull %206) #20, !dbg !348
  br label %223, !dbg !354

210:                                              ; preds = %72, %189
  %211 = phi i64 [ %199, %189 ], [ %33, %72 ], !dbg !149
  %212 = phi i8 [ %198, %189 ], [ %34, %72 ], !dbg !145
  %213 = phi ptr [ %190, %189 ], [ %35, %72 ]
  %214 = phi ptr [ %191, %189 ], [ %36, %72 ]
  %215 = phi ptr [ %192, %189 ], [ %37, %72 ]
  %216 = phi i32 [ %197, %189 ], [ %86, %72 ], !dbg !184
  %217 = and i8 %212, 1, !dbg !145
  %218 = icmp eq i8 %217, 0, !dbg !148
  %219 = lshr i8 %212, 1, !dbg !149
  %220 = zext nneg i8 %219 to i64, !dbg !149
  %221 = select i1 %218, i64 %220, i64 %211, !dbg !149
  %222 = icmp ult i64 %94, %221, !dbg !150
  br i1 %222, label %32, label %54, !dbg !151, !llvm.loop !355

223:                                              ; preds = %208, %204, %60
  %224 = phi { ptr, i32 } [ %61, %60 ], [ %205, %204 ], [ %205, %208 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #21, !dbg !173
  %225 = load ptr, ptr %0, align 8, !dbg !357, !tbaa !362
  %226 = icmp eq ptr %225, null, !dbg !363
  br i1 %226, label %229, label %227, !dbg !364

227:                                              ; preds = %223
  %228 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 1, !dbg !365
  store ptr %225, ptr %228, align 8, !dbg !370, !tbaa !330
  call void @_ZdlPv(ptr noundef nonnull %225) #20, !dbg !371
  br label %229, !dbg !377

229:                                              ; preds = %223, %227
  resume { ptr, i32 } %224, !dbg !173

230:                                              ; preds = %59, %3
  ret void, !dbg !173
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z14horspool_countRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEES7_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !378 {
  %3 = alloca [256 x i64], align 16
  %4 = load i8, ptr %1, align 8, !dbg !379
  %5 = and i8 %4, 1, !dbg !379
  %6 = icmp eq i8 %5, 0, !dbg !382
  %7 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1, !dbg !383
  %8 = load i64, ptr %7, align 8, !dbg !383
  %9 = lshr i8 %4, 1, !dbg !383
  %10 = zext nneg i8 %9 to i64, !dbg !383
  %11 = select i1 %6, i64 %10, i64 %8, !dbg !383
  %12 = load i8, ptr %0, align 8, !dbg !384
  %13 = and i8 %12, 1, !dbg !384
  %14 = icmp eq i8 %13, 0, !dbg !387
  %15 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !388
  %16 = load i64, ptr %15, align 8, !dbg !388
  %17 = lshr i8 %12, 1, !dbg !388
  %18 = zext nneg i8 %17 to i64, !dbg !388
  %19 = select i1 %14, i64 %18, i64 %16, !dbg !388
  %20 = add i64 %11, -1, !dbg !389
  %21 = icmp ult i64 %20, %19, !dbg !389
  br i1 %21, label %22, label %170, !dbg !389

22:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(i64 2048, ptr nonnull %3) #21, !dbg !390
  %23 = insertelement <4 x i64> poison, i64 %11, i64 0, !dbg !391
  %24 = shufflevector <4 x i64> %23, <4 x i64> poison, <4 x i32> zeroinitializer, !dbg !391
  store <4 x i64> %24, ptr %3, align 16, !dbg !392, !tbaa !219
  %25 = getelementptr inbounds i8, ptr %3, i64 32, !dbg !391
  store <4 x i64> %24, ptr %25, align 16, !dbg !392, !tbaa !219
  %26 = getelementptr inbounds i8, ptr %3, i64 64, !dbg !391
  store <4 x i64> %24, ptr %26, align 16, !dbg !392, !tbaa !219
  %27 = getelementptr inbounds i8, ptr %3, i64 96, !dbg !391
  store <4 x i64> %24, ptr %27, align 16, !dbg !392, !tbaa !219
  %28 = getelementptr inbounds i8, ptr %3, i64 128, !dbg !391
  store <4 x i64> %24, ptr %28, align 16, !dbg !392, !tbaa !219
  %29 = getelementptr inbounds i8, ptr %3, i64 160, !dbg !391
  store <4 x i64> %24, ptr %29, align 16, !dbg !392, !tbaa !219
  %30 = getelementptr inbounds i8, ptr %3, i64 192, !dbg !391
  store <4 x i64> %24, ptr %30, align 16, !dbg !392, !tbaa !219
  %31 = getelementptr inbounds i8, ptr %3, i64 224, !dbg !391
  store <4 x i64> %24, ptr %31, align 16, !dbg !392, !tbaa !219
  %32 = getelementptr inbounds i8, ptr %3, i64 256, !dbg !391
  store <4 x i64> %24, ptr %32, align 16, !dbg !392, !tbaa !219
  %33 = getelementptr inbounds i8, ptr %3, i64 288, !dbg !391
  store <4 x i64> %24, ptr %33, align 16, !dbg !392, !tbaa !219
  %34 = getelementptr inbounds i8, ptr %3, i64 320, !dbg !391
  store <4 x i64> %24, ptr %34, align 16, !dbg !392, !tbaa !219
  %35 = getelementptr inbounds i8, ptr %3, i64 352, !dbg !391
  store <4 x i64> %24, ptr %35, align 16, !dbg !392, !tbaa !219
  %36 = getelementptr inbounds i8, ptr %3, i64 384, !dbg !391
  store <4 x i64> %24, ptr %36, align 16, !dbg !392, !tbaa !219
  %37 = getelementptr inbounds i8, ptr %3, i64 416, !dbg !391
  store <4 x i64> %24, ptr %37, align 16, !dbg !392, !tbaa !219
  %38 = getelementptr inbounds i8, ptr %3, i64 448, !dbg !391
  store <4 x i64> %24, ptr %38, align 16, !dbg !392, !tbaa !219
  %39 = getelementptr inbounds i8, ptr %3, i64 480, !dbg !391
  store <4 x i64> %24, ptr %39, align 16, !dbg !392, !tbaa !219
  %40 = getelementptr inbounds i8, ptr %3, i64 512, !dbg !391
  store <4 x i64> %24, ptr %40, align 16, !dbg !392, !tbaa !219
  %41 = getelementptr inbounds i8, ptr %3, i64 544, !dbg !391
  store <4 x i64> %24, ptr %41, align 16, !dbg !392, !tbaa !219
  %42 = getelementptr inbounds i8, ptr %3, i64 576, !dbg !391
  store <4 x i64> %24, ptr %42, align 16, !dbg !392, !tbaa !219
  %43 = getelementptr inbounds i8, ptr %3, i64 608, !dbg !391
  store <4 x i64> %24, ptr %43, align 16, !dbg !392, !tbaa !219
  %44 = getelementptr inbounds i8, ptr %3, i64 640, !dbg !391
  store <4 x i64> %24, ptr %44, align 16, !dbg !392, !tbaa !219
  %45 = getelementptr inbounds i8, ptr %3, i64 672, !dbg !391
  store <4 x i64> %24, ptr %45, align 16, !dbg !392, !tbaa !219
  %46 = getelementptr inbounds i8, ptr %3, i64 704, !dbg !391
  store <4 x i64> %24, ptr %46, align 16, !dbg !392, !tbaa !219
  %47 = getelementptr inbounds i8, ptr %3, i64 736, !dbg !391
  store <4 x i64> %24, ptr %47, align 16, !dbg !392, !tbaa !219
  %48 = getelementptr inbounds i8, ptr %3, i64 768, !dbg !391
  store <4 x i64> %24, ptr %48, align 16, !dbg !392, !tbaa !219
  %49 = getelementptr inbounds i8, ptr %3, i64 800, !dbg !391
  store <4 x i64> %24, ptr %49, align 16, !dbg !392, !tbaa !219
  %50 = getelementptr inbounds i8, ptr %3, i64 832, !dbg !391
  store <4 x i64> %24, ptr %50, align 16, !dbg !392, !tbaa !219
  %51 = getelementptr inbounds i8, ptr %3, i64 864, !dbg !391
  store <4 x i64> %24, ptr %51, align 16, !dbg !392, !tbaa !219
  %52 = getelementptr inbounds i8, ptr %3, i64 896, !dbg !391
  store <4 x i64> %24, ptr %52, align 16, !dbg !392, !tbaa !219
  %53 = getelementptr inbounds i8, ptr %3, i64 928, !dbg !391
  store <4 x i64> %24, ptr %53, align 16, !dbg !392, !tbaa !219
  %54 = getelementptr inbounds i8, ptr %3, i64 960, !dbg !391
  store <4 x i64> %24, ptr %54, align 16, !dbg !392, !tbaa !219
  %55 = getelementptr inbounds i8, ptr %3, i64 992, !dbg !391
  store <4 x i64> %24, ptr %55, align 16, !dbg !392, !tbaa !219
  %56 = getelementptr inbounds i8, ptr %3, i64 1024, !dbg !391
  store <4 x i64> %24, ptr %56, align 16, !dbg !392, !tbaa !219
  %57 = getelementptr inbounds i8, ptr %3, i64 1056, !dbg !391
  store <4 x i64> %24, ptr %57, align 16, !dbg !392, !tbaa !219
  %58 = getelementptr inbounds i8, ptr %3, i64 1088, !dbg !391
  store <4 x i64> %24, ptr %58, align 16, !dbg !392, !tbaa !219
  %59 = getelementptr inbounds i8, ptr %3, i64 1120, !dbg !391
  store <4 x i64> %24, ptr %59, align 16, !dbg !392, !tbaa !219
  %60 = getelementptr inbounds i8, ptr %3, i64 1152, !dbg !391
  store <4 x i64> %24, ptr %60, align 16, !dbg !392, !tbaa !219
  %61 = getelementptr inbounds i8, ptr %3, i64 1184, !dbg !391
  store <4 x i64> %24, ptr %61, align 16, !dbg !392, !tbaa !219
  %62 = getelementptr inbounds i8, ptr %3, i64 1216, !dbg !391
  store <4 x i64> %24, ptr %62, align 16, !dbg !392, !tbaa !219
  %63 = getelementptr inbounds i8, ptr %3, i64 1248, !dbg !391
  store <4 x i64> %24, ptr %63, align 16, !dbg !392, !tbaa !219
  %64 = getelementptr inbounds i8, ptr %3, i64 1280, !dbg !391
  store <4 x i64> %24, ptr %64, align 16, !dbg !392, !tbaa !219
  %65 = getelementptr inbounds i8, ptr %3, i64 1312, !dbg !391
  store <4 x i64> %24, ptr %65, align 16, !dbg !392, !tbaa !219
  %66 = getelementptr inbounds i8, ptr %3, i64 1344, !dbg !391
  store <4 x i64> %24, ptr %66, align 16, !dbg !392, !tbaa !219
  %67 = getelementptr inbounds i8, ptr %3, i64 1376, !dbg !391
  store <4 x i64> %24, ptr %67, align 16, !dbg !392, !tbaa !219
  %68 = getelementptr inbounds i8, ptr %3, i64 1408, !dbg !391
  store <4 x i64> %24, ptr %68, align 16, !dbg !392, !tbaa !219
  %69 = getelementptr inbounds i8, ptr %3, i64 1440, !dbg !391
  store <4 x i64> %24, ptr %69, align 16, !dbg !392, !tbaa !219
  %70 = getelementptr inbounds i8, ptr %3, i64 1472, !dbg !391
  store <4 x i64> %24, ptr %70, align 16, !dbg !392, !tbaa !219
  %71 = getelementptr inbounds i8, ptr %3, i64 1504, !dbg !391
  store <4 x i64> %24, ptr %71, align 16, !dbg !392, !tbaa !219
  %72 = getelementptr inbounds i8, ptr %3, i64 1536, !dbg !391
  store <4 x i64> %24, ptr %72, align 16, !dbg !392, !tbaa !219
  %73 = getelementptr inbounds i8, ptr %3, i64 1568, !dbg !391
  store <4 x i64> %24, ptr %73, align 16, !dbg !392, !tbaa !219
  %74 = getelementptr inbounds i8, ptr %3, i64 1600, !dbg !391
  store <4 x i64> %24, ptr %74, align 16, !dbg !392, !tbaa !219
  %75 = getelementptr inbounds i8, ptr %3, i64 1632, !dbg !391
  store <4 x i64> %24, ptr %75, align 16, !dbg !392, !tbaa !219
  %76 = getelementptr inbounds i8, ptr %3, i64 1664, !dbg !391
  store <4 x i64> %24, ptr %76, align 16, !dbg !392, !tbaa !219
  %77 = getelementptr inbounds i8, ptr %3, i64 1696, !dbg !391
  store <4 x i64> %24, ptr %77, align 16, !dbg !392, !tbaa !219
  %78 = getelementptr inbounds i8, ptr %3, i64 1728, !dbg !391
  store <4 x i64> %24, ptr %78, align 16, !dbg !392, !tbaa !219
  %79 = getelementptr inbounds i8, ptr %3, i64 1760, !dbg !391
  store <4 x i64> %24, ptr %79, align 16, !dbg !392, !tbaa !219
  %80 = getelementptr inbounds i8, ptr %3, i64 1792, !dbg !391
  store <4 x i64> %24, ptr %80, align 16, !dbg !392, !tbaa !219
  %81 = getelementptr inbounds i8, ptr %3, i64 1824, !dbg !391
  store <4 x i64> %24, ptr %81, align 16, !dbg !392, !tbaa !219
  %82 = getelementptr inbounds i8, ptr %3, i64 1856, !dbg !391
  store <4 x i64> %24, ptr %82, align 16, !dbg !392, !tbaa !219
  %83 = getelementptr inbounds i8, ptr %3, i64 1888, !dbg !391
  store <4 x i64> %24, ptr %83, align 16, !dbg !392, !tbaa !219
  %84 = getelementptr inbounds i8, ptr %3, i64 1920, !dbg !391
  store <4 x i64> %24, ptr %84, align 16, !dbg !392, !tbaa !219
  %85 = getelementptr inbounds i8, ptr %3, i64 1952, !dbg !391
  store <4 x i64> %24, ptr %85, align 16, !dbg !392, !tbaa !219
  %86 = getelementptr inbounds i8, ptr %3, i64 1984, !dbg !391
  store <4 x i64> %24, ptr %86, align 16, !dbg !392, !tbaa !219
  %87 = getelementptr inbounds i8, ptr %3, i64 2016, !dbg !391
  store <4 x i64> %24, ptr %87, align 16, !dbg !392, !tbaa !219
  %88 = icmp ugt i64 %11, 1, !dbg !393
  br i1 %88, label %89, label %117, !dbg !394

89:                                               ; preds = %22
  %90 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2
  %91 = load ptr, ptr %90, align 8
  %92 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2
  %93 = select i1 %6, ptr %92, ptr %91
  %94 = icmp ult i64 %11, 5, !dbg !394
  br i1 %94, label %114, label %95, !dbg !394

95:                                               ; preds = %89
  %96 = and i64 %20, -4, !dbg !394
  %97 = or disjoint i64 %96, 1, !dbg !394
  %98 = insertelement <4 x i64> poison, i64 %11, i64 0, !dbg !394
  %99 = shufflevector <4 x i64> %98, <4 x i64> poison, <4 x i32> zeroinitializer, !dbg !394
  br label %100, !dbg !394

100:                                              ; preds = %100, %95
  %101 = phi i64 [ 0, %95 ], [ %109, %100 ]
  %102 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %95 ], [ %110, %100 ]
  %103 = xor <4 x i64> %102, <i64 -1, i64 -1, i64 -1, i64 -1>, !dbg !395
  %104 = add <4 x i64> %99, %103, !dbg !395
  %105 = getelementptr inbounds i8, ptr %93, i64 %101, !dbg !396
  %106 = load <4 x i8>, ptr %105, align 1, !dbg !398, !tbaa !102
  %107 = zext <4 x i8> %106 to <4 x i64>, !dbg !399
  %108 = getelementptr inbounds [256 x i64], ptr %3, i64 0, <4 x i64> %107, !dbg !399
  call void @llvm.masked.scatter.v4i64.v4p0(<4 x i64> %104, <4 x ptr> %108, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>), !dbg !400, !tbaa !219
  %109 = add nuw i64 %101, 4
  %110 = add <4 x i64> %102, <i64 4, i64 4, i64 4, i64 4>
  %111 = icmp eq i64 %109, %96
  br i1 %111, label %112, label %100, !llvm.loop !401

112:                                              ; preds = %100
  %113 = icmp eq i64 %20, %96, !dbg !394
  br i1 %113, label %117, label %114, !dbg !394

114:                                              ; preds = %89, %112
  %115 = phi i64 [ 1, %89 ], [ %97, %112 ]
  %116 = phi i64 [ 0, %89 ], [ %96, %112 ]
  br label %130, !dbg !394

117:                                              ; preds = %130, %112, %22
  %118 = icmp ugt i64 %11, %19, !dbg !403
  br i1 %118, label %168, label %119, !dbg !404

119:                                              ; preds = %117
  %120 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2
  %121 = load ptr, ptr %120, align 8
  %122 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2
  %123 = select i1 %14, ptr %122, ptr %121
  %124 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2
  %125 = load ptr, ptr %124, align 8
  %126 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2
  %127 = select i1 %6, ptr %126, ptr %125
  %128 = getelementptr i8, ptr %123, i64 -1, !dbg !404
  %129 = getelementptr i8, ptr %123, i64 -1, !dbg !404
  br label %141, !dbg !404

130:                                              ; preds = %114, %130
  %131 = phi i64 [ %139, %130 ], [ %115, %114 ]
  %132 = phi i64 [ %131, %130 ], [ %116, %114 ]
  %133 = xor i64 %132, -1, !dbg !395
  %134 = add i64 %11, %133, !dbg !395
  %135 = getelementptr inbounds i8, ptr %93, i64 %132, !dbg !396
  %136 = load i8, ptr %135, align 1, !dbg !398, !tbaa !102
  %137 = zext i8 %136 to i64, !dbg !399
  %138 = getelementptr inbounds [256 x i64], ptr %3, i64 0, i64 %137, !dbg !399
  store i64 %134, ptr %138, align 8, !dbg !400, !tbaa !219
  %139 = add nuw i64 %131, 1, !dbg !405
  %140 = icmp eq i64 %139, %11, !dbg !393
  br i1 %140, label %117, label %130, !dbg !394, !llvm.loop !406

141:                                              ; preds = %119, %158
  %142 = phi i64 [ %11, %119 ], [ %166, %158 ]
  %143 = phi i64 [ 0, %119 ], [ %165, %158 ]
  %144 = phi i64 [ 0, %119 ], [ %159, %158 ]
  %145 = getelementptr i8, ptr %128, i64 %143
  br label %146, !dbg !407

146:                                              ; preds = %141, %149
  %147 = phi i64 [ %152, %149 ], [ %11, %141 ], !dbg !408
  %148 = icmp eq i64 %147, 0, !dbg !409
  br i1 %148, label %156, label %149, !dbg !409

149:                                              ; preds = %146
  %150 = getelementptr i8, ptr %145, i64 %147, !dbg !410
  %151 = load i8, ptr %150, align 1, !dbg !412, !tbaa !102
  %152 = add i64 %147, -1, !dbg !413
  %153 = getelementptr inbounds i8, ptr %127, i64 %152, !dbg !414
  %154 = load i8, ptr %153, align 1, !dbg !416, !tbaa !102
  %155 = icmp eq i8 %151, %154, !dbg !417
  br i1 %155, label %146, label %158, !dbg !407, !llvm.loop !418

156:                                              ; preds = %146
  %157 = add i64 %144, 1, !dbg !420
  br label %158, !dbg !420

158:                                              ; preds = %149, %156
  %159 = phi i64 [ %157, %156 ], [ %144, %149 ], !dbg !408
  %160 = getelementptr i8, ptr %129, i64 %142, !dbg !421
  %161 = load i8, ptr %160, align 1, !dbg !423, !tbaa !102
  %162 = zext i8 %161 to i64, !dbg !424
  %163 = getelementptr inbounds [256 x i64], ptr %3, i64 0, i64 %162, !dbg !424
  %164 = load i64, ptr %163, align 8, !dbg !424, !tbaa !219
  %165 = add i64 %164, %143, !dbg !425
  %166 = add i64 %165, %11, !dbg !426
  %167 = icmp ugt i64 %166, %19, !dbg !403
  br i1 %167, label %168, label %141, !dbg !404, !llvm.loop !427

168:                                              ; preds = %158, %117
  %169 = phi i64 [ 0, %117 ], [ %159, %158 ], !dbg !408
  call void @llvm.lifetime.end.p0(i64 2048, ptr nonnull %3) #21, !dbg !429
  br label %170

170:                                              ; preds = %2, %168
  %171 = phi i64 [ %169, %168 ], [ 0, %2 ], !dbg !408
  ret i64 %171, !dbg !429
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i64 @_Z11naive_countRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEES7_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1) local_unnamed_addr #0 !dbg !430 {
  %3 = load i8, ptr %1, align 8
  %4 = and i8 %3, 1
  %5 = icmp eq i8 %4, 0
  %6 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1
  %7 = load i64, ptr %6, align 8
  %8 = lshr i8 %3, 1
  %9 = zext nneg i8 %8 to i64
  %10 = select i1 %5, i64 %9, i64 %7
  %11 = freeze i64 %10
  %12 = load i8, ptr %0, align 8
  %13 = and i8 %12, 1
  %14 = icmp eq i8 %13, 0
  %15 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1
  %16 = load i64, ptr %15, align 8
  %17 = lshr i8 %12, 1
  %18 = zext nneg i8 %17 to i64
  %19 = select i1 %14, i64 %18, i64 %16
  %20 = icmp ugt i64 %11, %19, !dbg !431
  br i1 %20, label %31, label %21, !dbg !432

21:                                               ; preds = %2
  %22 = icmp eq i64 %11, -1
  %23 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2
  %24 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2
  %25 = load ptr, ptr %24, align 8
  %26 = select i1 %5, ptr %23, ptr %25
  %27 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2
  %28 = load ptr, ptr %27, align 8
  %29 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2
  %30 = select i1 %14, ptr %29, ptr %28
  br i1 %22, label %37, label %33

31:                                               ; preds = %38, %2
  %32 = phi i64 [ 0, %2 ], [ %47, %38 ], !dbg !433
  ret i64 %32, !dbg !434

33:                                               ; preds = %21, %38
  %34 = phi i64 [ %48, %38 ], [ 0, %21 ]
  %35 = phi i64 [ %47, %38 ], [ 0, %21 ]
  %36 = icmp ult i64 %19, %34, !dbg !435
  br i1 %36, label %37, label %38, !dbg !440

37:                                               ; preds = %33, %21
  tail call void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_out_of_rangeB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #18, !dbg !441
  unreachable, !dbg !441

38:                                               ; preds = %33
  %39 = sub i64 %19, %34, !dbg !442
  %40 = tail call i64 @llvm.umin.i64(i64 %39, i64 %11), !dbg !443
  %41 = getelementptr inbounds i8, ptr %30, i64 %34, !dbg !444
  %42 = tail call i32 @bcmp(ptr %41, ptr %26, i64 %40), !dbg !445
  %43 = icmp eq i32 %42, 0, !dbg !449
  %44 = icmp uge i64 %39, %11, !dbg !450
  %45 = and i1 %44, %43, !dbg !451
  %46 = zext i1 %45 to i64, !dbg !452
  %47 = add i64 %35, %46, !dbg !452
  %48 = add i64 %34, 1, !dbg !453
  %49 = add i64 %11, %48, !dbg !454
  %50 = icmp ugt i64 %49, %19, !dbg !431
  br i1 %50, label %31, label %33, !dbg !432, !llvm.loop !455
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z9make_textm(ptr dead_on_unwind noalias writable sret(%"class.std::__1::basic_string") align 8 %0, i64 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !457 {
  %3 = icmp ugt i64 %1, -9, !dbg !458
  br i1 %3, label %4, label %5, !dbg !463

4:                                                ; preds = %2
  tail call void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #18, !dbg !464
  unreachable, !dbg !464

5:                                                ; preds = %2
  %6 = icmp ult i64 %1, 23, !dbg !465
  br i1 %6, label %18, label %7, !dbg !468

7:                                                ; preds = %5
  %8 = and i64 %1, -8, !dbg !469
  %9 = add nuw i64 %8, 8, !dbg !469
  %10 = or i64 %1, 7, !dbg !474
  %11 = icmp eq i64 %10, 23, !dbg !475
  %12 = select i1 %11, i64 %9, i64 %10, !dbg !476
  %13 = add i64 %12, 1, !dbg !477
  %14 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %13) #19, !dbg !478
  %15 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2, !dbg !485
  store ptr %14, ptr %15, align 8, !dbg !488, !tbaa !102
  %16 = or i64 %13, 1, !dbg !489
  store i64 %16, ptr %0, align 8, !dbg !489
  %17 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !492
  store i64 %1, ptr %17, align 8, !dbg !495, !tbaa !102
  br label %25, !dbg !496

18:                                               ; preds = %5
  %19 = trunc i64 %1 to i8, !dbg !504
  %20 = shl nuw nsw i8 %19, 1, !dbg !507
  store i8 %20, ptr %0, align 8, !dbg !508
  %21 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, !dbg !509
  %22 = icmp eq i64 %1, 0, !dbg !512
  br i1 %22, label %23, label %25, !dbg !496

23:                                               ; preds = %18
  %24 = getelementptr inbounds i8, ptr %21, i64 %1, !dbg !513
  store i8 0, ptr %24, align 1, !dbg !514, !tbaa !102
  br label %90, !dbg !517

25:                                               ; preds = %18, %7
  %26 = phi ptr [ %14, %7 ], [ %21, %18 ]
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %26, i8 97, i64 %1, i1 false), !dbg !518, !tbaa !102
  %27 = getelementptr inbounds i8, ptr %26, i64 %1, !dbg !513
  store i8 0, ptr %27, align 1, !dbg !514, !tbaa !102
  %28 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2
  %29 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2
  %30 = and i64 %1, 1, !dbg !517
  %31 = icmp eq i64 %1, 1, !dbg !517
  br i1 %31, label %77, label %32, !dbg !517

32:                                               ; preds = %25
  %33 = and i64 %1, -2, !dbg !517
  br label %34, !dbg !517

34:                                               ; preds = %34, %32
  %35 = phi i64 [ 0, %32 ], [ %67, %34 ]
  %36 = phi i32 [ 7, %32 ], [ %54, %34 ]
  %37 = phi i64 [ 0, %32 ], [ %68, %34 ]
  %38 = mul i32 %36, 1103515245, !dbg !519
  %39 = add i32 %38, 12345, !dbg !520
  %40 = lshr i32 %39, 16, !dbg !521
  %41 = trunc i32 %40 to i16, !dbg !522
  %42 = urem i16 %41, 3, !dbg !522
  %43 = zext nneg i16 %42 to i64, !dbg !523
  %44 = getelementptr inbounds [4 x i8], ptr @.str, i64 0, i64 %43, !dbg !523
  %45 = load i8, ptr %44, align 1, !dbg !523, !tbaa !102
  %46 = load i8, ptr %0, align 8, !dbg !524
  %47 = and i8 %46, 1, !dbg !524
  %48 = icmp eq i8 %47, 0, !dbg !530
  %49 = load ptr, ptr %28, align 8, !dbg !531
  %50 = select i1 %48, ptr %29, ptr %49, !dbg !531
  %51 = getelementptr inbounds i8, ptr %50, i64 %35, !dbg !532
  store i8 %45, ptr %51, align 1, !dbg !533, !tbaa !102
  %52 = or disjoint i64 %35, 1, !dbg !534
  %53 = mul i32 %39, 1103515245, !dbg !519
  %54 = add i32 %53, 12345, !dbg !520
  %55 = lshr i32 %54, 16, !dbg !521
  %56 = trunc i32 %55 to i16, !dbg !522
  %57 = urem i16 %56, 3, !dbg !522
  %58 = zext nneg i16 %57 to i64, !dbg !523
  %59 = getelementptr inbounds [4 x i8], ptr @.str, i64 0, i64 %58, !dbg !523
  %60 = load i8, ptr %59, align 1, !dbg !523, !tbaa !102
  %61 = load i8, ptr %0, align 8, !dbg !524
  %62 = and i8 %61, 1, !dbg !524
  %63 = icmp eq i8 %62, 0, !dbg !530
  %64 = load ptr, ptr %28, align 8, !dbg !531
  %65 = select i1 %63, ptr %29, ptr %64, !dbg !531
  %66 = getelementptr inbounds i8, ptr %65, i64 %52, !dbg !532
  store i8 %60, ptr %66, align 1, !dbg !533, !tbaa !102
  %67 = add nuw i64 %35, 2, !dbg !534
  %68 = add i64 %37, 2, !dbg !517
  %69 = icmp eq i64 %68, %33, !dbg !517
  br i1 %69, label %70, label %34, !dbg !517, !llvm.loop !535

70:                                               ; preds = %34
  %71 = mul i32 %54, 1103515245, !dbg !519
  %72 = add i32 %71, 12345, !dbg !520
  %73 = lshr i32 %72, 16, !dbg !521
  %74 = trunc i32 %73 to i16, !dbg !522
  %75 = urem i16 %74, 3, !dbg !522
  %76 = zext nneg i16 %75 to i64, !dbg !523
  br label %77, !dbg !517

77:                                               ; preds = %70, %25
  %78 = phi i64 [ 0, %25 ], [ %67, %70 ]
  %79 = phi i64 [ 0, %25 ], [ %76, %70 ]
  %80 = icmp eq i64 %30, 0, !dbg !517
  br i1 %80, label %90, label %81, !dbg !517

81:                                               ; preds = %77
  %82 = getelementptr inbounds [4 x i8], ptr @.str, i64 0, i64 %79, !dbg !523
  %83 = load i8, ptr %82, align 1, !dbg !523, !tbaa !102
  %84 = load i8, ptr %0, align 8, !dbg !524
  %85 = and i8 %84, 1, !dbg !524
  %86 = icmp eq i8 %85, 0, !dbg !530
  %87 = load ptr, ptr %28, align 8, !dbg !531
  %88 = select i1 %86, ptr %29, ptr %87, !dbg !531
  %89 = getelementptr inbounds i8, ptr %88, i64 %78, !dbg !532
  store i8 %83, ptr %89, align 1, !dbg !533, !tbaa !102
  br label %90, !dbg !537

90:                                               ; preds = %81, %77, %23
  ret void, !dbg !537
}

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !538 {
  %1 = alloca %"class.std::__1::basic_string", align 8
  %2 = alloca %"class.std::__1::basic_string", align 8
  %3 = alloca %"class.std::__1::vector.8", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %1) #21, !dbg !539
  tail call void @llvm.experimental.noalias.scope.decl(metadata !540), !dbg !543
  %4 = tail call noalias noundef nonnull dereferenceable(20008) ptr @_Znwm(i64 noundef 20008) #19, !dbg !544, !noalias !540
  %5 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2, !dbg !552
  store ptr %4, ptr %5, align 8, !dbg !554, !tbaa !102, !alias.scope !540
  store i64 20009, ptr %1, align 8, !dbg !555, !alias.scope !540
  %6 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1, !dbg !557
  store i64 20000, ptr %6, align 8, !dbg !559, !tbaa !102, !alias.scope !540
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(20000) %4, i8 97, i64 20000, i1 false), !dbg !560, !tbaa !102
  %7 = getelementptr inbounds i8, ptr %4, i64 20000, !dbg !564
  store i8 0, ptr %7, align 1, !dbg !565, !tbaa !102
  %8 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2
  br label %9, !dbg !567

9:                                                ; preds = %9, %0
  %10 = phi i64 [ 0, %0 ], [ %41, %9 ]
  %11 = phi i32 [ 7, %0 ], [ %28, %9 ]
  %12 = mul i32 %11, 1103515245, !dbg !568
  %13 = add i32 %12, 12345, !dbg !569
  %14 = lshr i32 %13, 16, !dbg !570
  %15 = trunc i32 %14 to i16, !dbg !571
  %16 = urem i16 %15, 3, !dbg !571
  %17 = zext nneg i16 %16 to i64, !dbg !572
  %18 = getelementptr inbounds [4 x i8], ptr @.str, i64 0, i64 %17, !dbg !572
  %19 = load i8, ptr %18, align 1, !dbg !572, !tbaa !102, !noalias !540
  %20 = load i8, ptr %1, align 8, !dbg !573, !alias.scope !540
  %21 = and i8 %20, 1, !dbg !573
  %22 = icmp eq i8 %21, 0, !dbg !577
  %23 = load ptr, ptr %5, align 8, !dbg !578, !alias.scope !540
  %24 = select i1 %22, ptr %8, ptr %23, !dbg !578
  %25 = getelementptr inbounds i8, ptr %24, i64 %10, !dbg !579
  store i8 %19, ptr %25, align 1, !dbg !580, !tbaa !102
  %26 = or disjoint i64 %10, 1, !dbg !581
  %27 = mul i32 %13, 1103515245, !dbg !568
  %28 = add i32 %27, 12345, !dbg !569
  %29 = lshr i32 %28, 16, !dbg !570
  %30 = trunc i32 %29 to i16, !dbg !571
  %31 = urem i16 %30, 3, !dbg !571
  %32 = zext nneg i16 %31 to i64, !dbg !572
  %33 = getelementptr inbounds [4 x i8], ptr @.str, i64 0, i64 %32, !dbg !572
  %34 = load i8, ptr %33, align 1, !dbg !572, !tbaa !102, !noalias !540
  %35 = load i8, ptr %1, align 8, !dbg !573, !alias.scope !540
  %36 = and i8 %35, 1, !dbg !573
  %37 = icmp eq i8 %36, 0, !dbg !577
  %38 = load ptr, ptr %5, align 8, !dbg !578, !alias.scope !540
  %39 = select i1 %37, ptr %8, ptr %38, !dbg !578
  %40 = getelementptr inbounds i8, ptr %39, i64 %26, !dbg !579
  store i8 %34, ptr %40, align 1, !dbg !580, !tbaa !102
  %41 = add nuw nsw i64 %10, 2, !dbg !581
  %42 = icmp eq i64 %41, 20000, !dbg !582
  br i1 %42, label %43, label %9, !dbg !567, !llvm.loop !583

43:                                               ; preds = %9
  %44 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %2, i64 0, i32 2
  %45 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %2, i64 0, i32 1
  %46 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %2, i64 0, i32 2
  %47 = getelementptr inbounds %"class.std::__1::vector.8", ptr %3, i64 0, i32 1
  br label %52, !dbg !585

48:                                               ; preds = %144
  br i1 %99, label %51, label %49, !dbg !586

49:                                               ; preds = %48
  %50 = load ptr, ptr %5, align 8, !dbg !589, !tbaa !102
  call void @_ZdlPv(ptr noundef %50) #20, !dbg !592
  br label %51, !dbg !600

51:                                               ; preds = %48, %49
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %1) #21, !dbg !601
  ret i32 0, !dbg !601

52:                                               ; preds = %43, %144
  %53 = phi i64 [ 0, %43 ], [ %145, %144 ]
  %54 = getelementptr inbounds i8, ptr @__const.main.pats, i64 %53, !dbg !585
  %55 = load ptr, ptr %54, align 8, !dbg !585, !tbaa !82
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #21, !dbg !602
  %56 = call noundef i64 @strlen(ptr noundef nonnull dereferenceable(1) %55) #21, !dbg !603
  %57 = icmp ugt i64 %56, -9, !dbg !611
  br i1 %57, label %58, label %60, !dbg !614

58:                                               ; preds = %52
  invoke void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %2) #18
          to label %59 unwind label %149, !dbg !615

59:                                               ; preds = %58
  unreachable, !dbg !615

60:                                               ; preds = %52
  %61 = icmp ult i64 %56, 23, !dbg !616
  br i1 %61, label %72, label %62, !dbg !618

62:                                               ; preds = %60
  %63 = and i64 %56, -8, !dbg !619
  %64 = add nuw i64 %63, 8, !dbg !619
  %65 = or i64 %56, 7, !dbg !622
  %66 = icmp eq i64 %65, 23, !dbg !623
  %67 = select i1 %66, i64 %64, i64 %65, !dbg !624
  %68 = add i64 %67, 1, !dbg !625
  %69 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %68) #19
          to label %70 unwind label %147, !dbg !626

70:                                               ; preds = %62
  store ptr %69, ptr %44, align 8, !dbg !631, !tbaa !102
  %71 = or i64 %68, 1, !dbg !633
  store i64 %71, ptr %2, align 8, !dbg !633
  store i64 %56, ptr %45, align 8, !dbg !635, !tbaa !102
  br label %76, !dbg !637

72:                                               ; preds = %60
  %73 = trunc i64 %56 to i8, !dbg !658
  %74 = shl nuw nsw i8 %73, 1, !dbg !660
  store i8 %74, ptr %2, align 8, !dbg !661
  %75 = icmp eq i64 %56, 0, !dbg !662
  br i1 %75, label %78, label %76, !dbg !637

76:                                               ; preds = %72, %70
  %77 = phi ptr [ %69, %70 ], [ %46, %72 ]
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %77, ptr align 1 %55, i64 %56, i1 false), !dbg !663
  br label %78, !dbg !664

78:                                               ; preds = %76, %72
  %79 = phi ptr [ %46, %72 ], [ %77, %76 ]
  %80 = getelementptr inbounds i8, ptr %79, i64 %56, !dbg !665
  store i8 0, ptr %80, align 1, !dbg !666, !tbaa !102
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #21, !dbg !668
  invoke void @_Z10kmp_searchRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEES7_(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::vector.8") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %2)
          to label %81 unwind label %151, !dbg !669

81:                                               ; preds = %78
  %82 = load ptr, ptr %47, align 8, !dbg !670, !tbaa !330
  %83 = load ptr, ptr %3, align 8, !dbg !672, !tbaa !362
  %84 = ptrtoint ptr %82 to i64, !dbg !673
  %85 = ptrtoint ptr %83 to i64, !dbg !673
  %86 = sub i64 %84, %85, !dbg !673
  %87 = ashr exact i64 %86, 3, !dbg !673
  %88 = call noundef i64 @_Z14horspool_countRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEES7_(ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %2), !dbg !674
  %89 = load i8, ptr %2, align 8
  %90 = and i8 %89, 1
  %91 = icmp eq i8 %90, 0
  %92 = load i64, ptr %45, align 8
  %93 = lshr i8 %89, 1
  %94 = zext nneg i8 %93 to i64
  %95 = select i1 %91, i64 %94, i64 %92
  %96 = freeze i64 %95
  %97 = load i8, ptr %1, align 8
  %98 = and i8 %97, 1
  %99 = icmp eq i8 %98, 0
  %100 = load i64, ptr %6, align 8
  %101 = lshr i8 %97, 1
  %102 = zext nneg i8 %101 to i64
  %103 = select i1 %99, i64 %102, i64 %100
  %104 = icmp ugt i64 %96, %103, !dbg !675
  br i1 %104, label %130, label %105, !dbg !677

105:                                              ; preds = %81
  %106 = icmp eq i64 %96, -1
  %107 = load ptr, ptr %44, align 8
  %108 = select i1 %91, ptr %46, ptr %107
  %109 = load ptr, ptr %5, align 8
  %110 = select i1 %99, ptr %8, ptr %109
  br i1 %106, label %115, label %111

111:                                              ; preds = %105, %117
  %112 = phi i64 [ %127, %117 ], [ 0, %105 ]
  %113 = phi i64 [ %126, %117 ], [ 0, %105 ]
  %114 = icmp ult i64 %103, %112, !dbg !678
  br i1 %114, label %115, label %117, !dbg !681

115:                                              ; preds = %105, %111
  invoke void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_out_of_rangeB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %1) #18
          to label %116 unwind label %155, !dbg !682

116:                                              ; preds = %115
  unreachable, !dbg !682

117:                                              ; preds = %111
  %118 = sub i64 %103, %112, !dbg !683
  %119 = call i64 @llvm.umin.i64(i64 %118, i64 %96), !dbg !684
  %120 = getelementptr inbounds i8, ptr %110, i64 %112, !dbg !685
  %121 = call i32 @bcmp(ptr %120, ptr %108, i64 %119), !dbg !686
  %122 = icmp eq i32 %121, 0, !dbg !688
  %123 = icmp uge i64 %118, %96, !dbg !689
  %124 = and i1 %123, %122, !dbg !690
  %125 = zext i1 %124 to i64, !dbg !691
  %126 = add i64 %113, %125, !dbg !691
  %127 = add i64 %112, 1, !dbg !692
  %128 = add i64 %127, %96, !dbg !693
  %129 = icmp ugt i64 %128, %103, !dbg !675
  br i1 %129, label %130, label %111, !dbg !677, !llvm.loop !694

130:                                              ; preds = %117, %81
  %131 = phi i64 [ 0, %81 ], [ %126, %117 ], !dbg !696
  %132 = icmp eq ptr %83, %82, !dbg !697
  br i1 %132, label %135, label %133, !dbg !700

133:                                              ; preds = %130
  %134 = load i64, ptr %83, align 8, !dbg !701, !tbaa !219
  br label %135, !dbg !700

135:                                              ; preds = %130, %133
  %136 = phi i64 [ %134, %133 ], [ 0, %130 ], !dbg !700
  %137 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %55, i64 noundef %87, i64 noundef %88, i64 noundef %131, i64 noundef %136), !dbg !702
  %138 = load ptr, ptr %3, align 8, !dbg !703, !tbaa !362
  %139 = icmp eq ptr %138, null, !dbg !706
  br i1 %139, label %141, label %140, !dbg !707

140:                                              ; preds = %135
  store ptr %138, ptr %47, align 8, !dbg !708, !tbaa !330
  call void @_ZdlPv(ptr noundef nonnull %138) #20, !dbg !711
  br label %141, !dbg !717

141:                                              ; preds = %135, %140
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #21, !dbg !718
  br i1 %91, label %144, label %142, !dbg !719

142:                                              ; preds = %141
  %143 = load ptr, ptr %44, align 8, !dbg !721, !tbaa !102
  call void @_ZdlPv(ptr noundef %143) #20, !dbg !723
  br label %144, !dbg !729

144:                                              ; preds = %141, %142
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #21, !dbg !718
  %145 = add nuw nsw i64 %53, 8, !dbg !585
  %146 = icmp eq i64 %145, 40, !dbg !585
  br i1 %146, label %48, label %52, !dbg !585, !llvm.loop !730

147:                                              ; preds = %62
  %148 = landingpad { ptr, i32 }
          cleanup, !dbg !601
  br label %166, !dbg !601

149:                                              ; preds = %58
  %150 = landingpad { ptr, i32 }
          cleanup, !dbg !601
  br label %166, !dbg !601

151:                                              ; preds = %78
  %152 = landingpad { ptr, i32 }
          cleanup, !dbg !601
  %153 = load i8, ptr %2, align 8, !dbg !732
  %154 = and i8 %153, 1, !dbg !732
  br label %160, !dbg !601

155:                                              ; preds = %115
  %156 = landingpad { ptr, i32 }
          cleanup, !dbg !601
  %157 = load ptr, ptr %3, align 8, !dbg !735, !tbaa !362
  %158 = icmp eq ptr %157, null, !dbg !738
  br i1 %158, label %160, label %159, !dbg !739

159:                                              ; preds = %155
  store ptr %157, ptr %47, align 8, !dbg !740, !tbaa !330
  call void @_ZdlPv(ptr noundef nonnull %157) #20, !dbg !743
  br label %160, !dbg !749

160:                                              ; preds = %159, %155, %151
  %161 = phi i8 [ %90, %159 ], [ %90, %155 ], [ %154, %151 ], !dbg !732
  %162 = phi { ptr, i32 } [ %156, %159 ], [ %156, %155 ], [ %152, %151 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #21, !dbg !718
  %163 = icmp eq i8 %161, 0, !dbg !750
  br i1 %163, label %166, label %164, !dbg !751

164:                                              ; preds = %160
  %165 = load ptr, ptr %44, align 8, !dbg !752, !tbaa !102
  call void @_ZdlPv(ptr noundef %165) #20, !dbg !754
  br label %166, !dbg !760

166:                                              ; preds = %147, %149, %164, %160
  %167 = phi { ptr, i32 } [ %162, %160 ], [ %162, %164 ], [ %148, %147 ], [ %150, %149 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #21, !dbg !718
  %168 = load i8, ptr %1, align 8, !dbg !761
  %169 = and i8 %168, 1, !dbg !761
  %170 = icmp eq i8 %169, 0, !dbg !764
  br i1 %170, label %173, label %171, !dbg !765

171:                                              ; preds = %166
  %172 = load ptr, ptr %5, align 8, !dbg !766, !tbaa !102
  call void @_ZdlPv(ptr noundef %172) #20, !dbg !768
  br label %173, !dbg !774

173:                                              ; preds = %166, %171
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %1) #21, !dbg !601
  resume { ptr, i32 } %167, !dbg !601
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #4

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorIiNS_9allocatorIiEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #6 comdat align 2 !dbg !775 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.6) #18, !dbg !776
  unreachable, !dbg !776
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #7 comdat personality ptr @__gxx_personality_v0 !dbg !777 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #21, !dbg !779
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !780

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #18, !dbg !779
  unreachable, !dbg !779

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !781
  tail call void @__cxa_free_exception(ptr %2) #21, !dbg !779
  resume { ptr, i32 } %5, !dbg !779
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !782 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !783
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !784, !tbaa !785
  ret void, !dbg !787
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #8

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #9

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() local_unnamed_addr #7 comdat !dbg !788 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #21, !dbg !789
  tail call void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %1) #21, !dbg !790
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt20bad_array_new_length, ptr nonnull @_ZNSt20bad_array_new_lengthD1Ev) #18, !dbg !789
  unreachable, !dbg !789
}

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #6 comdat align 2 !dbg !791 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.6) #18, !dbg !792
  unreachable, !dbg !792
}

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_out_of_rangeB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #6 comdat align 2 !dbg !793 {
  tail call void @_ZNSt3__120__throw_out_of_rangeB8ne180100EPKc(ptr noundef nonnull @.str.7) #18, !dbg !794
  unreachable, !dbg !794
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_out_of_rangeB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #7 comdat personality ptr @__gxx_personality_v0 !dbg !795 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #21, !dbg !796
  invoke void @_ZNSt12out_of_rangeC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !797

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12out_of_range, ptr nonnull @_ZNSt12out_of_rangeD1Ev) #18, !dbg !796
  unreachable, !dbg !796

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !798
  tail call void @__cxa_free_exception(ptr %2) #21, !dbg !796
  resume { ptr, i32 } %5, !dbg !796
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12out_of_rangeC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !799 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !800
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12out_of_range, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !801, !tbaa !785
  ret void, !dbg !802
}

; Function Attrs: nounwind
declare void @_ZNSt12out_of_rangeD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #8

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #6 comdat align 2 !dbg !803 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.7) #18, !dbg !804
  unreachable, !dbg !804
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #11

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr nocapture noundef) local_unnamed_addr #12

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #13

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #15

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #15

; Function Attrs: nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr nocapture, ptr nocapture, i64) local_unnamed_addr #16

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(write)
declare void @llvm.masked.scatter.v4i64.v4p0(<4 x i64>, <4 x ptr>, i32 immarg, <4 x i1>) #17

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress norecurse uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { mustprogress nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #13 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #14 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #15 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { nofree nounwind willreturn memory(argmem: read) }
attributes #17 = { nocallback nofree nosync nounwind willreturn memory(write) }
attributes #18 = { noreturn }
attributes #19 = { builtin allocsize(0) }
attributes #20 = { builtin nounwind }
attributes #21 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "p07_kmp_search.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "kmp_failure", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "__is_long", scope: !13, file: !13, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!14 = distinct !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !16)
!15 = distinct !DISubprogram(name: "size", scope: !13, file: !13, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!16 = distinct !DILocation(line: 8, column: 31, scope: !8)
!17 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !14)
!18 = !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !16)
!19 = !DILocation(line: 727, column: 11, scope: !20, inlinedAt: !22)
!20 = distinct !DISubprogram(name: "vector", scope: !21, file: !21, line: 1141, type: !9, scopeLine: 1141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!21 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!22 = distinct !DILocation(line: 8, column: 22, scope: !8)
!23 = !DILocation(line: 728, column: 46, scope: !20, inlinedAt: !22)
!24 = !DILocation(line: 1143, column: 11, scope: !20, inlinedAt: !22)
!25 = !DILocation(line: 1143, column: 7, scope: !20, inlinedAt: !22)
!26 = !DILocation(line: 739, column: 13, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__vallocate", scope: !21, file: !21, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = distinct !DILocation(line: 1144, column: 5, scope: !20, inlinedAt: !22)
!29 = !DILocation(line: 739, column: 9, scope: !27, inlinedAt: !28)
!30 = !DILocation(line: 740, column: 7, scope: !27, inlinedAt: !28)
!31 = !DILocation(line: 125, column: 59, scope: !32, inlinedAt: !34)
!32 = distinct !DISubprogram(name: "allocate", scope: !33, file: !33, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!34 = distinct !DILocation(line: 55, column: 19, scope: !35, inlinedAt: !37)
!35 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<int> >", scope: !36, file: !36, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!36 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!37 = distinct !DILocation(line: 741, column: 25, scope: !27, inlinedAt: !28)
!38 = !DILocation(line: 271, column: 10, scope: !39, inlinedAt: !41)
!39 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !40, file: !40, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!41 = distinct !DILocation(line: 295, column: 10, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !40, file: !40, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 125, column: 32, scope: !32, inlinedAt: !34)
!44 = !DILocation(line: 1148, column: 1, scope: !20, inlinedAt: !22)
!45 = !DILocation(line: 489, column: 18, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "operator()", scope: !21, file: !21, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = distinct !DILocation(line: 86, column: 7, scope: !48, inlinedAt: !50)
!48 = distinct !DISubprogram(name: "~__exception_guard_exceptions", scope: !49, file: !49, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!49 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/exception_guard.h", directory: "")
!50 = distinct !DILocation(line: 1148, column: 1, scope: !20, inlinedAt: !22)
!51 = !{!52, !53, i64 0}
!52 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !53, i64 0, !53, i64 8, !56, i64 16}
!53 = !{!"any pointer", !54, i64 0}
!54 = !{!"omnipotent char", !55, i64 0}
!55 = !{!"Simple C++ TBAA"}
!56 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !57, i64 0}
!57 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !53, i64 0}
!58 = !DILocation(line: 489, column: 27, scope: !46, inlinedAt: !47)
!59 = !DILocation(line: 489, column: 11, scope: !46, inlinedAt: !47)
!60 = !DILocation(line: 927, column: 18, scope: !61, inlinedAt: !62)
!61 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !21, file: !21, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = distinct !DILocation(line: 920, column: 5, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "__clear", scope: !21, file: !21, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 490, column: 16, scope: !46, inlinedAt: !47)
!65 = !{!52, !53, i64 8}
!66 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !40, file: !40, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !70)
!69 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !40, file: !40, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !72)
!71 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !40, file: !40, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = distinct !DILocation(line: 139, column: 7, scope: !73, inlinedAt: !74)
!73 = distinct !DISubprogram(name: "deallocate", scope: !33, file: !33, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!74 = distinct !DILocation(line: 289, column: 9, scope: !75, inlinedAt: !77)
!75 = distinct !DISubprogram(name: "deallocate", scope: !76, file: !76, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!77 = distinct !DILocation(line: 492, column: 9, scope: !46, inlinedAt: !47)
!78 = !DILocation(line: 493, column: 7, scope: !46, inlinedAt: !47)
!79 = !DILocation(line: 742, column: 23, scope: !27, inlinedAt: !28)
!80 = !DILocation(line: 744, column: 34, scope: !27, inlinedAt: !28)
!81 = !DILocation(line: 744, column: 23, scope: !27, inlinedAt: !28)
!82 = !{!53, !53, i64 0}
!83 = !DILocation(line: 173, column: 5, scope: !84, inlinedAt: !85)
!84 = distinct !DISubprogram(name: "construct<int, const int &>", scope: !33, file: !33, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = distinct !DILocation(line: 296, column: 9, scope: !86, inlinedAt: !87)
!86 = distinct !DISubprogram(name: "construct<int, const int &, void>", scope: !76, file: !76, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = distinct !DILocation(line: 1073, column: 5, scope: !88, inlinedAt: !89)
!88 = distinct !DISubprogram(name: "__construct_at_end", scope: !21, file: !21, line: 1069, type: !9, scopeLine: 1069, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = distinct !DILocation(line: 1145, column: 5, scope: !20, inlinedAt: !22)
!90 = !{!91, !91, i64 0}
!91 = !{!"int", !54, i64 0}
!92 = !DILocation(line: 882, column: 19, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !21, file: !21, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 1075, column: 1, scope: !88, inlinedAt: !89)
!95 = !DILocation(line: 10, column: 26, scope: !8)
!96 = !DILocation(line: 10, column: 5, scope: !8)
!97 = !DILocation(line: 1222, column: 37, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "operator[]", scope: !13, file: !13, line: 1220, type: !9, scopeLine: 1220, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!99 = distinct !DILocation(line: 12, column: 13, scope: !8)
!100 = !DILocation(line: 11, column: 18, scope: !8)
!101 = !DILocation(line: 11, column: 22, scope: !8)
!102 = !{!54, !54, i64 0}
!103 = !DILocation(line: 11, column: 9, scope: !8)
!104 = !DILocation(line: 0, scope: !98, inlinedAt: !105)
!105 = distinct !DILocation(line: 11, column: 35, scope: !8)
!106 = !DILocation(line: 11, column: 35, scope: !8)
!107 = !DILocation(line: 11, column: 32, scope: !8)
!108 = !DILocation(line: 1394, column: 10, scope: !109, inlinedAt: !110)
!109 = distinct !DISubprogram(name: "operator[]", scope: !21, file: !21, line: 1392, type: !9, scopeLine: 1392, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = distinct !DILocation(line: 11, column: 47, scope: !8)
!111 = !DILocation(line: 11, column: 47, scope: !8)
!112 = distinct !{!112, !103, !113, !114}
!113 = !DILocation(line: 11, column: 57, scope: !8)
!114 = !{!"llvm.loop.mustprogress"}
!115 = !DILocation(line: 0, scope: !8)
!116 = !DILocation(line: 0, scope: !98, inlinedAt: !99)
!117 = !DILocation(line: 12, column: 13, scope: !8)
!118 = !DILocation(line: 12, column: 27, scope: !8)
!119 = !DILocation(line: 0, scope: !98, inlinedAt: !120)
!120 = distinct !DILocation(line: 12, column: 23, scope: !8)
!121 = !DILocation(line: 12, column: 23, scope: !8)
!122 = !DILocation(line: 12, column: 20, scope: !8)
!123 = !DILocation(line: 1394, column: 10, scope: !109, inlinedAt: !124)
!124 = distinct !DILocation(line: 13, column: 9, scope: !8)
!125 = !DILocation(line: 13, column: 17, scope: !8)
!126 = !DILocation(line: 10, column: 40, scope: !8)
!127 = distinct !{!127, !96, !128, !114}
!128 = !DILocation(line: 14, column: 5, scope: !8)
!129 = !DILocation(line: 16, column: 1, scope: !8)
!130 = distinct !DISubprogram(name: "kmp_search", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = !DILocation(line: 727, column: 11, scope: !132, inlinedAt: !133)
!132 = distinct !DISubprogram(name: "vector", scope: !21, file: !21, line: 415, type: !9, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!133 = distinct !DILocation(line: 19, column: 25, scope: !130)
!134 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !135)
!135 = distinct !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !136)
!136 = distinct !DILocation(line: 1217, column: 12, scope: !137, inlinedAt: !138)
!137 = distinct !DISubprogram(name: "empty", scope: !13, file: !13, line: 1216, type: !9, scopeLine: 1216, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = distinct !DILocation(line: 20, column: 13, scope: !130)
!139 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !135)
!140 = !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !136)
!141 = !DILocation(line: 1217, column: 19, scope: !137, inlinedAt: !138)
!142 = !DILocation(line: 20, column: 9, scope: !130)
!143 = !DILocation(line: 21, column: 5, scope: !130)
!144 = !DILocation(line: 21, column: 29, scope: !130)
!145 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !146)
!146 = distinct !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !147)
!147 = distinct !DILocation(line: 23, column: 33, scope: !130)
!148 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !146)
!149 = !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !147)
!150 = !DILocation(line: 23, column: 26, scope: !130)
!151 = !DILocation(line: 23, column: 5, scope: !130)
!152 = !DILocation(line: 24, column: 18, scope: !130)
!153 = !DILocation(line: 1222, column: 37, scope: !98, inlinedAt: !154)
!154 = distinct !DILocation(line: 25, column: 13, scope: !130)
!155 = !DILocation(line: 24, column: 22, scope: !130)
!156 = !DILocation(line: 489, column: 18, scope: !46, inlinedAt: !157)
!157 = distinct !DILocation(line: 501, column: 67, scope: !158, inlinedAt: !159)
!158 = distinct !DISubprogram(name: "~vector", scope: !21, file: !21, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!159 = distinct !DILocation(line: 32, column: 1, scope: !130)
!160 = !DILocation(line: 489, column: 27, scope: !46, inlinedAt: !157)
!161 = !DILocation(line: 489, column: 11, scope: !46, inlinedAt: !157)
!162 = !DILocation(line: 924, column: 38, scope: !61, inlinedAt: !163)
!163 = distinct !DILocation(line: 920, column: 5, scope: !63, inlinedAt: !164)
!164 = distinct !DILocation(line: 490, column: 16, scope: !46, inlinedAt: !157)
!165 = !DILocation(line: 927, column: 18, scope: !61, inlinedAt: !163)
!166 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !167)
!167 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !168)
!168 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !169)
!169 = distinct !DILocation(line: 139, column: 7, scope: !73, inlinedAt: !170)
!170 = distinct !DILocation(line: 289, column: 9, scope: !75, inlinedAt: !171)
!171 = distinct !DILocation(line: 492, column: 9, scope: !46, inlinedAt: !157)
!172 = !DILocation(line: 493, column: 7, scope: !46, inlinedAt: !157)
!173 = !DILocation(line: 32, column: 1, scope: !130)
!174 = !DILocation(line: 0, scope: !98, inlinedAt: !175)
!175 = distinct !DILocation(line: 24, column: 36, scope: !130)
!176 = !DILocation(line: 24, column: 36, scope: !130)
!177 = !DILocation(line: 24, column: 33, scope: !130)
!178 = !DILocation(line: 24, column: 9, scope: !130)
!179 = !DILocation(line: 1394, column: 10, scope: !109, inlinedAt: !180)
!180 = distinct !DILocation(line: 24, column: 48, scope: !130)
!181 = !DILocation(line: 24, column: 48, scope: !130)
!182 = distinct !{!182, !178, !183, !114}
!183 = !DILocation(line: 24, column: 58, scope: !130)
!184 = !DILocation(line: 0, scope: !130)
!185 = !DILocation(line: 0, scope: !98, inlinedAt: !154)
!186 = !DILocation(line: 25, column: 13, scope: !130)
!187 = !DILocation(line: 25, column: 28, scope: !130)
!188 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !189)
!189 = distinct !DILocation(line: 1883, column: 12, scope: !190, inlinedAt: !191)
!190 = distinct !DISubprogram(name: "__get_pointer", scope: !13, file: !13, line: 1882, type: !9, scopeLine: 1882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!191 = distinct !DILocation(line: 1597, column: 30, scope: !192, inlinedAt: !193)
!192 = distinct !DISubprogram(name: "data", scope: !13, file: !13, line: 1596, type: !9, scopeLine: 1596, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!193 = distinct !DILocation(line: 1225, column: 14, scope: !98, inlinedAt: !194)
!194 = distinct !DILocation(line: 25, column: 24, scope: !130)
!195 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !189)
!196 = !DILocation(line: 1883, column: 12, scope: !190, inlinedAt: !191)
!197 = !DILocation(line: 0, scope: !98, inlinedAt: !194)
!198 = !DILocation(line: 25, column: 24, scope: !130)
!199 = !DILocation(line: 25, column: 21, scope: !130)
!200 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !201)
!201 = distinct !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !202)
!202 = distinct !DILocation(line: 26, column: 27, scope: !130)
!203 = !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !202)
!204 = !DILocation(line: 26, column: 23, scope: !130)
!205 = !DILocation(line: 26, column: 15, scope: !130)
!206 = !DILocation(line: 26, column: 13, scope: !130)
!207 = !DILocation(line: 27, column: 34, scope: !130)
!208 = !DILocation(line: 1475, column: 13, scope: !209, inlinedAt: !210)
!209 = distinct !DISubprogram(name: "push_back", scope: !21, file: !21, line: 1473, type: !9, scopeLine: 1473, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!210 = distinct !DILocation(line: 27, column: 18, scope: !130)
!211 = !DILocation(line: 1475, column: 7, scope: !209, inlinedAt: !210)
!212 = !DILocation(line: 173, column: 5, scope: !213, inlinedAt: !214)
!213 = distinct !DISubprogram(name: "construct<unsigned long, unsigned long>", scope: !33, file: !33, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!214 = distinct !DILocation(line: 296, column: 9, scope: !215, inlinedAt: !216)
!215 = distinct !DISubprogram(name: "construct<unsigned long, unsigned long, void>", scope: !76, file: !76, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!216 = distinct !DILocation(line: 902, column: 5, scope: !217, inlinedAt: !218)
!217 = distinct !DISubprogram(name: "__construct_one_at_end<unsigned long>", scope: !21, file: !21, line: 900, type: !9, scopeLine: 900, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!218 = distinct !DILocation(line: 1476, column: 5, scope: !209, inlinedAt: !210)
!219 = !{!220, !220, i64 0}
!220 = !{!"long", !54, i64 0}
!221 = !DILocation(line: 903, column: 5, scope: !217, inlinedAt: !218)
!222 = !DILocation(line: 1478, column: 3, scope: !209, inlinedAt: !210)
!223 = !DILocation(line: 595, column: 48, scope: !224, inlinedAt: !225)
!224 = distinct !DISubprogram(name: "size", scope: !21, file: !21, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!225 = distinct !DILocation(line: 1451, column: 63, scope: !226, inlinedAt: !227)
!226 = distinct !DISubprogram(name: "__push_back_slow_path<unsigned long>", scope: !21, file: !21, line: 1449, type: !9, scopeLine: 1449, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!227 = distinct !DILocation(line: 1479, column: 13, scope: !209, inlinedAt: !210)
!228 = !DILocation(line: 1451, column: 70, scope: !226, inlinedAt: !227)
!229 = !DILocation(line: 1039, column: 18, scope: !230, inlinedAt: !231)
!230 = distinct !DISubprogram(name: "__recommend", scope: !21, file: !21, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!231 = distinct !DILocation(line: 1451, column: 51, scope: !226, inlinedAt: !227)
!232 = !DILocation(line: 1039, column: 7, scope: !230, inlinedAt: !231)
!233 = !DILocation(line: 1040, column: 11, scope: !230, inlinedAt: !231)
!234 = !DILocation(line: 598, column: 47, scope: !235, inlinedAt: !236)
!235 = distinct !DISubprogram(name: "capacity", scope: !21, file: !21, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!236 = distinct !DILocation(line: 1041, column: 27, scope: !230, inlinedAt: !231)
!237 = !DILocation(line: 1042, column: 13, scope: !230, inlinedAt: !231)
!238 = !DILocation(line: 1042, column: 7, scope: !230, inlinedAt: !231)
!239 = !DILocation(line: 340, column: 13, scope: !240, inlinedAt: !242)
!240 = distinct !DISubprogram(name: "__split_buffer", scope: !241, file: !241, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!241 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!242 = distinct !DILocation(line: 1451, column: 47, scope: !226, inlinedAt: !227)
!243 = !DILocation(line: 340, column: 7, scope: !240, inlinedAt: !242)
!244 = !DILocation(line: 120, column: 13, scope: !245, inlinedAt: !246)
!245 = distinct !DISubprogram(name: "allocate", scope: !33, file: !33, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!246 = distinct !DILocation(line: 55, column: 19, scope: !247, inlinedAt: !248)
!247 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<unsigned long> >", scope: !36, file: !36, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!248 = distinct !DILocation(line: 343, column: 25, scope: !240, inlinedAt: !242)
!249 = !DILocation(line: 120, column: 9, scope: !245, inlinedAt: !246)
!250 = !DILocation(line: 121, column: 7, scope: !245, inlinedAt: !246)
!251 = !DILocation(line: 125, column: 59, scope: !245, inlinedAt: !246)
!252 = !DILocation(line: 271, column: 10, scope: !39, inlinedAt: !253)
!253 = distinct !DILocation(line: 295, column: 10, scope: !42, inlinedAt: !254)
!254 = distinct !DILocation(line: 125, column: 32, scope: !245, inlinedAt: !246)
!255 = !DILocation(line: 0, scope: !240, inlinedAt: !242)
!256 = !DILocation(line: 347, column: 32, scope: !240, inlinedAt: !242)
!257 = !DILocation(line: 348, column: 32, scope: !240, inlinedAt: !242)
!258 = !DILocation(line: 173, column: 5, scope: !213, inlinedAt: !259)
!259 = distinct !DILocation(line: 296, column: 9, scope: !215, inlinedAt: !260)
!260 = distinct !DILocation(line: 1453, column: 3, scope: !226, inlinedAt: !227)
!261 = !DILocation(line: 1454, column: 13, scope: !226, inlinedAt: !227)
!262 = !DILocation(line: 238, column: 21, scope: !263, inlinedAt: !265)
!263 = distinct !DISubprogram(name: "operator!=<unsigned long *, unsigned long *>", scope: !264, file: !264, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!264 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!265 = distinct !DILocation(line: 41, column: 20, scope: !266, inlinedAt: !268)
!266 = distinct !DISubprogram(name: "operator()<std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *> >", scope: !267, file: !267, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!267 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move.h", directory: "")
!268 = distinct !DILocation(line: 109, column: 19, scope: !269, inlinedAt: !271)
!269 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *>, 0>", scope: !270, file: !270, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!270 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!271 = distinct !DILocation(line: 133, column: 10, scope: !272, inlinedAt: !273)
!272 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *> >", scope: !270, file: !270, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!273 = distinct !DILocation(line: 112, column: 10, scope: !274, inlinedAt: !275)
!274 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *> >", scope: !267, file: !267, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!275 = distinct !DILocation(line: 122, column: 10, scope: !276, inlinedAt: !277)
!276 = distinct !DISubprogram(name: "move<std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *> >", scope: !267, file: !267, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!277 = distinct !DILocation(line: 647, column: 12, scope: !278, inlinedAt: !280)
!278 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<unsigned long>, std::__1::reverse_iterator<unsigned long *>, std::__1::reverse_iterator<unsigned long *>, unsigned long, void>", scope: !279, file: !279, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!279 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!280 = distinct !DILocation(line: 990, column: 20, scope: !281, inlinedAt: !282)
!281 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !21, file: !21, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!282 = distinct !DILocation(line: 1455, column: 3, scope: !226, inlinedAt: !227)
!283 = !DILocation(line: 41, column: 5, scope: !266, inlinedAt: !268)
!284 = !DILocation(line: 42, column: 19, scope: !266, inlinedAt: !268)
!285 = !{!286, !288, !290, !292}
!286 = distinct !{!286, !287, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPmEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_: argument 0"}
!287 = distinct !{!287, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPmEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_"}
!288 = distinct !{!288, !289, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPmEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_: argument 0"}
!289 = distinct !{!289, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPmEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_"}
!290 = distinct !{!290, !291, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPmEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_: argument 0"}
!291 = distinct !{!291, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPmEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_"}
!292 = distinct !{!292, !293, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPmEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_: argument 0"}
!293 = distinct !{!293, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPmEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_"}
!294 = !DILocation(line: 42, column: 17, scope: !266, inlinedAt: !268)
!295 = distinct !{!295, !283, !296, !114, !297, !298}
!296 = !DILocation(line: 45, column: 5, scope: !266, inlinedAt: !268)
!297 = !{!"llvm.loop.isvectorized", i32 1}
!298 = !{!"llvm.loop.unroll.runtime.disable"}
!299 = !DILocation(line: 132, column: 13, scope: !300, inlinedAt: !301)
!300 = distinct !DISubprogram(name: "operator*", scope: !264, file: !264, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!301 = distinct !DILocation(line: 119, column: 22, scope: !302, inlinedAt: !304)
!302 = distinct !DISubprogram(name: "__iter_move<std::__1::reverse_iterator<unsigned long *> &, 0>", scope: !303, file: !303, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!303 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iterator_operations.h", directory: "")
!304 = distinct !DILocation(line: 42, column: 19, scope: !266, inlinedAt: !268)
!305 = !DILocation(line: 132, column: 13, scope: !300, inlinedAt: !306)
!306 = distinct !DILocation(line: 42, column: 7, scope: !266, inlinedAt: !268)
!307 = distinct !{!307, !283, !296, !114, !297}
!308 = !DILocation(line: 43, column: 7, scope: !309, inlinedAt: !311)
!309 = distinct !DISubprogram(name: "swap<unsigned long *>", scope: !310, file: !310, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!310 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!311 = distinct !DILocation(line: 993, column: 3, scope: !281, inlinedAt: !282)
!312 = !DILocation(line: 43, column: 7, scope: !309, inlinedAt: !313)
!313 = distinct !DILocation(line: 994, column: 3, scope: !281, inlinedAt: !282)
!314 = !DILocation(line: 43, column: 7, scope: !309, inlinedAt: !315)
!315 = distinct !DILocation(line: 995, column: 3, scope: !281, inlinedAt: !282)
!316 = !DILocation(line: 354, column: 7, scope: !317, inlinedAt: !318)
!317 = distinct !DISubprogram(name: "~__split_buffer", scope: !241, file: !241, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!318 = distinct !DILocation(line: 1457, column: 1, scope: !226, inlinedAt: !227)
!319 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !320)
!320 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !321)
!321 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !322)
!322 = distinct !DILocation(line: 139, column: 7, scope: !323, inlinedAt: !324)
!323 = distinct !DISubprogram(name: "deallocate", scope: !33, file: !33, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!324 = distinct !DILocation(line: 289, column: 9, scope: !325, inlinedAt: !326)
!325 = distinct !DISubprogram(name: "deallocate", scope: !76, file: !76, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!326 = distinct !DILocation(line: 355, column: 5, scope: !317, inlinedAt: !318)
!327 = !DILocation(line: 355, column: 5, scope: !317, inlinedAt: !318)
!328 = !DILocation(line: 0, scope: !209, inlinedAt: !210)
!329 = !DILocation(line: 1481, column: 16, scope: !209, inlinedAt: !210)
!330 = !{!331, !53, i64 8}
!331 = !{!"_ZTSNSt3__16vectorImNS_9allocatorImEEEE", !53, i64 0, !53, i64 8, !332, i64 16}
!332 = !{!"_ZTSNSt3__117__compressed_pairIPmNS_9allocatorImEEEE", !333, i64 0}
!333 = !{!"_ZTSNSt3__122__compressed_pair_elemIPmLi0ELb0EEE", !53, i64 0}
!334 = !DILocation(line: 1394, column: 16, scope: !109, inlinedAt: !335)
!335 = distinct !DILocation(line: 28, column: 17, scope: !130)
!336 = !DILocation(line: 1394, column: 10, scope: !109, inlinedAt: !335)
!337 = !DILocation(line: 28, column: 17, scope: !130)
!338 = !DILocation(line: 29, column: 9, scope: !130)
!339 = !DILocation(line: 489, column: 18, scope: !46, inlinedAt: !340)
!340 = distinct !DILocation(line: 501, column: 67, scope: !158, inlinedAt: !341)
!341 = distinct !DILocation(line: 32, column: 1, scope: !130)
!342 = !DILocation(line: 489, column: 27, scope: !46, inlinedAt: !340)
!343 = !DILocation(line: 489, column: 11, scope: !46, inlinedAt: !340)
!344 = !DILocation(line: 924, column: 38, scope: !61, inlinedAt: !345)
!345 = distinct !DILocation(line: 920, column: 5, scope: !63, inlinedAt: !346)
!346 = distinct !DILocation(line: 490, column: 16, scope: !46, inlinedAt: !340)
!347 = !DILocation(line: 927, column: 18, scope: !61, inlinedAt: !345)
!348 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !349)
!349 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !350)
!350 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !351)
!351 = distinct !DILocation(line: 139, column: 7, scope: !73, inlinedAt: !352)
!352 = distinct !DILocation(line: 289, column: 9, scope: !75, inlinedAt: !353)
!353 = distinct !DILocation(line: 492, column: 9, scope: !46, inlinedAt: !340)
!354 = !DILocation(line: 493, column: 7, scope: !46, inlinedAt: !340)
!355 = distinct !{!355, !151, !356, !114}
!356 = !DILocation(line: 30, column: 5, scope: !130)
!357 = !DILocation(line: 489, column: 18, scope: !358, inlinedAt: !359)
!358 = distinct !DISubprogram(name: "operator()", scope: !21, file: !21, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!359 = distinct !DILocation(line: 501, column: 67, scope: !360, inlinedAt: !361)
!360 = distinct !DISubprogram(name: "~vector", scope: !21, file: !21, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!361 = distinct !DILocation(line: 32, column: 1, scope: !130)
!362 = !{!331, !53, i64 0}
!363 = !DILocation(line: 489, column: 27, scope: !358, inlinedAt: !359)
!364 = !DILocation(line: 489, column: 11, scope: !358, inlinedAt: !359)
!365 = !DILocation(line: 924, column: 38, scope: !366, inlinedAt: !367)
!366 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !21, file: !21, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!367 = distinct !DILocation(line: 920, column: 5, scope: !368, inlinedAt: !369)
!368 = distinct !DISubprogram(name: "__clear", scope: !21, file: !21, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!369 = distinct !DILocation(line: 490, column: 16, scope: !358, inlinedAt: !359)
!370 = !DILocation(line: 927, column: 18, scope: !366, inlinedAt: !367)
!371 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !372)
!372 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !373)
!373 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !374)
!374 = distinct !DILocation(line: 139, column: 7, scope: !323, inlinedAt: !375)
!375 = distinct !DILocation(line: 289, column: 9, scope: !325, inlinedAt: !376)
!376 = distinct !DILocation(line: 492, column: 9, scope: !358, inlinedAt: !359)
!377 = !DILocation(line: 493, column: 7, scope: !358, inlinedAt: !359)
!378 = distinct !DISubprogram(name: "horspool_count", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!379 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !380)
!380 = distinct !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !381)
!381 = distinct !DILocation(line: 35, column: 20, scope: !378)
!382 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !380)
!383 = !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !381)
!384 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !385)
!385 = distinct !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !386)
!386 = distinct !DILocation(line: 35, column: 37, scope: !378)
!387 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !385)
!388 = !DILocation(line: 1177, column: 12, scope: !15, inlinedAt: !386)
!389 = !DILocation(line: 36, column: 16, scope: !378)
!390 = !DILocation(line: 37, column: 5, scope: !378)
!391 = !DILocation(line: 38, column: 20, scope: !378)
!392 = !DILocation(line: 38, column: 31, scope: !378)
!393 = !DILocation(line: 39, column: 30, scope: !378)
!394 = !DILocation(line: 39, column: 5, scope: !378)
!395 = !DILocation(line: 39, column: 77, scope: !378)
!396 = !DILocation(line: 0, scope: !98, inlinedAt: !397)
!397 = distinct !DILocation(line: 39, column: 61, scope: !378)
!398 = !DILocation(line: 39, column: 61, scope: !378)
!399 = !DILocation(line: 39, column: 40, scope: !378)
!400 = !DILocation(line: 39, column: 69, scope: !378)
!401 = distinct !{!401, !394, !402, !114, !297, !298}
!402 = !DILocation(line: 39, column: 79, scope: !378)
!403 = !DILocation(line: 41, column: 20, scope: !378)
!404 = !DILocation(line: 41, column: 5, scope: !378)
!405 = !DILocation(line: 39, column: 26, scope: !378)
!406 = distinct !{!406, !394, !402, !114, !298, !297}
!407 = !DILocation(line: 43, column: 9, scope: !378)
!408 = !DILocation(line: 0, scope: !378)
!409 = !DILocation(line: 43, column: 22, scope: !378)
!410 = !DILocation(line: 0, scope: !98, inlinedAt: !411)
!411 = distinct !DILocation(line: 43, column: 25, scope: !378)
!412 = !DILocation(line: 43, column: 25, scope: !378)
!413 = !DILocation(line: 43, column: 52, scope: !378)
!414 = !DILocation(line: 0, scope: !98, inlinedAt: !415)
!415 = distinct !DILocation(line: 43, column: 46, scope: !378)
!416 = !DILocation(line: 43, column: 46, scope: !378)
!417 = !DILocation(line: 43, column: 43, scope: !378)
!418 = distinct !{!418, !407, !419, !114}
!419 = !DILocation(line: 43, column: 60, scope: !378)
!420 = !DILocation(line: 44, column: 21, scope: !378)
!421 = !DILocation(line: 0, scope: !98, inlinedAt: !422)
!422 = distinct !DILocation(line: 45, column: 37, scope: !378)
!423 = !DILocation(line: 45, column: 37, scope: !378)
!424 = !DILocation(line: 45, column: 16, scope: !378)
!425 = !DILocation(line: 45, column: 13, scope: !378)
!426 = !DILocation(line: 41, column: 16, scope: !378)
!427 = distinct !{!427, !404, !428, !114}
!428 = !DILocation(line: 46, column: 5, scope: !378)
!429 = !DILocation(line: 48, column: 1, scope: !378)
!430 = distinct !DISubprogram(name: "naive_count", scope: !1, file: !1, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!431 = !DILocation(line: 52, column: 39, scope: !430)
!432 = !DILocation(line: 52, column: 5, scope: !430)
!433 = !DILocation(line: 0, scope: !430)
!434 = !DILocation(line: 54, column: 5, scope: !430)
!435 = !DILocation(line: 3602, column: 14, scope: !436, inlinedAt: !437)
!436 = distinct !DISubprogram(name: "compare", scope: !13, file: !13, line: 3598, type: !9, scopeLine: 3599, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!437 = distinct !DILocation(line: 3626, column: 10, scope: !438, inlinedAt: !439)
!438 = distinct !DISubprogram(name: "compare", scope: !13, file: !13, line: 3625, type: !9, scopeLine: 3625, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!439 = distinct !DILocation(line: 53, column: 18, scope: !430)
!440 = !DILocation(line: 3602, column: 21, scope: !436, inlinedAt: !437)
!441 = !DILocation(line: 3603, column: 5, scope: !436, inlinedAt: !437)
!442 = !DILocation(line: 3604, column: 42, scope: !436, inlinedAt: !437)
!443 = !DILocation(line: 3604, column: 22, scope: !436, inlinedAt: !437)
!444 = !DILocation(line: 3605, column: 50, scope: !436, inlinedAt: !437)
!445 = !DILocation(line: 222, column: 14, scope: !446, inlinedAt: !448)
!446 = distinct !DISubprogram(name: "compare", scope: !447, file: !447, line: 204, type: !9, scopeLine: 204, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!447 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/char_traits.h", directory: "")
!448 = distinct !DILocation(line: 3605, column: 22, scope: !436, inlinedAt: !437)
!449 = !DILocation(line: 3606, column: 11, scope: !436, inlinedAt: !437)
!450 = !DILocation(line: 3606, column: 7, scope: !436, inlinedAt: !437)
!451 = !DILocation(line: 53, column: 46, scope: !430)
!452 = !DILocation(line: 53, column: 13, scope: !430)
!453 = !DILocation(line: 52, column: 55, scope: !430)
!454 = !DILocation(line: 52, column: 26, scope: !430)
!455 = distinct !{!455, !432, !456, !114}
!456 = !DILocation(line: 53, column: 54, scope: !430)
!457 = distinct !DISubprogram(name: "make_text", scope: !1, file: !1, line: 57, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!458 = !DILocation(line: 2253, column: 11, scope: !459, inlinedAt: !460)
!459 = distinct !DISubprogram(name: "__init", scope: !13, file: !13, line: 2249, type: !9, scopeLine: 2249, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!460 = distinct !DILocation(line: 983, column: 5, scope: !461, inlinedAt: !462)
!461 = distinct !DISubprogram(name: "basic_string", scope: !13, file: !13, line: 981, type: !9, scopeLine: 982, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!462 = distinct !DILocation(line: 58, column: 17, scope: !457)
!463 = !DILocation(line: 2253, column: 7, scope: !459, inlinedAt: !460)
!464 = !DILocation(line: 2254, column: 5, scope: !459, inlinedAt: !460)
!465 = !DILocation(line: 1788, column: 99, scope: !466, inlinedAt: !467)
!466 = distinct !DISubprogram(name: "__fits_in_sso", scope: !13, file: !13, line: 1788, type: !9, scopeLine: 1788, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!467 = distinct !DILocation(line: 2256, column: 7, scope: !459, inlinedAt: !460)
!468 = !DILocation(line: 2256, column: 7, scope: !459, inlinedAt: !460)
!469 = !DILocation(line: 1937, column: 30, scope: !470, inlinedAt: !471)
!470 = distinct !DISubprogram(name: "__align_it<8UL>", scope: !13, file: !13, line: 1936, type: !9, scopeLine: 1936, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!471 = distinct !DILocation(line: 1947, column: 9, scope: !472, inlinedAt: !473)
!472 = distinct !DISubprogram(name: "__recommend", scope: !13, file: !13, line: 1942, type: !9, scopeLine: 1942, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!473 = distinct !DILocation(line: 2260, column: 61, scope: !459, inlinedAt: !460)
!474 = !DILocation(line: 1947, column: 106, scope: !472, inlinedAt: !473)
!475 = !DILocation(line: 1948, column: 17, scope: !472, inlinedAt: !473)
!476 = !DILocation(line: 1948, column: 9, scope: !472, inlinedAt: !473)
!477 = !DILocation(line: 2260, column: 78, scope: !459, inlinedAt: !460)
!478 = !DILocation(line: 271, column: 10, scope: !39, inlinedAt: !479)
!479 = distinct !DILocation(line: 295, column: 10, scope: !42, inlinedAt: !480)
!480 = distinct !DILocation(line: 125, column: 32, scope: !481, inlinedAt: !482)
!481 = distinct !DISubprogram(name: "allocate", scope: !33, file: !33, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!482 = distinct !DILocation(line: 55, column: 19, scope: !483, inlinedAt: !484)
!483 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<char> >", scope: !36, file: !36, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!484 = distinct !DILocation(line: 2260, column: 25, scope: !459, inlinedAt: !460)
!485 = !DILocation(line: 1865, column: 22, scope: !486, inlinedAt: !487)
!486 = distinct !DISubprogram(name: "__set_long_pointer", scope: !13, file: !13, line: 1864, type: !9, scopeLine: 1864, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!487 = distinct !DILocation(line: 2263, column: 5, scope: !459, inlinedAt: !460)
!488 = !DILocation(line: 1865, column: 30, scope: !486, inlinedAt: !487)
!489 = !DILocation(line: 1857, column: 33, scope: !490, inlinedAt: !491)
!490 = distinct !DISubprogram(name: "__set_long_cap", scope: !13, file: !13, line: 1855, type: !9, scopeLine: 1855, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!491 = distinct !DILocation(line: 2264, column: 5, scope: !459, inlinedAt: !460)
!492 = !DILocation(line: 1843, column: 22, scope: !493, inlinedAt: !494)
!493 = distinct !DISubprogram(name: "__set_long_size", scope: !13, file: !13, line: 1842, type: !9, scopeLine: 1842, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!494 = distinct !DILocation(line: 2265, column: 5, scope: !459, inlinedAt: !460)
!495 = !DILocation(line: 1843, column: 30, scope: !493, inlinedAt: !494)
!496 = !DILocation(line: 27, column: 3, scope: !497, inlinedAt: !499)
!497 = distinct !DISubprogram(name: "__fill_n<char *, unsigned long, char>", scope: !498, file: !498, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!498 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/fill_n.h", directory: "")
!499 = distinct !DILocation(line: 35, column: 10, scope: !500, inlinedAt: !501)
!500 = distinct !DISubprogram(name: "fill_n<char *, unsigned long, char>", scope: !498, file: !498, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!501 = distinct !DILocation(line: 252, column: 5, scope: !502, inlinedAt: !503)
!502 = distinct !DISubprogram(name: "assign", scope: !447, file: !447, line: 251, type: !9, scopeLine: 251, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!503 = distinct !DILocation(line: 2267, column: 3, scope: !459, inlinedAt: !460)
!504 = !DILocation(line: 1832, column: 35, scope: !505, inlinedAt: !506)
!505 = distinct !DISubprogram(name: "__set_short_size", scope: !13, file: !13, line: 1830, type: !9, scopeLine: 1830, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!506 = distinct !DILocation(line: 2257, column: 5, scope: !459, inlinedAt: !460)
!507 = !DILocation(line: 1832, column: 33, scope: !505, inlinedAt: !506)
!508 = !DILocation(line: 1833, column: 33, scope: !505, inlinedAt: !506)
!509 = !DILocation(line: 1874, column: 65, scope: !510, inlinedAt: !511)
!510 = distinct !DISubprogram(name: "__get_short_pointer", scope: !13, file: !13, line: 1873, type: !9, scopeLine: 1873, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!511 = distinct !DILocation(line: 2258, column: 11, scope: !459, inlinedAt: !460)
!512 = !DILocation(line: 27, column: 14, scope: !497, inlinedAt: !499)
!513 = !DILocation(line: 2268, column: 23, scope: !459, inlinedAt: !460)
!514 = !DILocation(line: 190, column: 10, scope: !515, inlinedAt: !516)
!515 = distinct !DISubprogram(name: "assign", scope: !447, file: !447, line: 189, type: !9, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!516 = distinct !DILocation(line: 2268, column: 3, scope: !459, inlinedAt: !460)
!517 = !DILocation(line: 60, column: 5, scope: !457)
!518 = !DILocation(line: 28, column: 14, scope: !497, inlinedAt: !499)
!519 = !DILocation(line: 61, column: 15, scope: !457)
!520 = !DILocation(line: 61, column: 29, scope: !457)
!521 = !DILocation(line: 62, column: 25, scope: !457)
!522 = !DILocation(line: 62, column: 32, scope: !457)
!523 = !DILocation(line: 62, column: 16, scope: !457)
!524 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !525)
!525 = distinct !DILocation(line: 1880, column: 12, scope: !526, inlinedAt: !527)
!526 = distinct !DISubprogram(name: "__get_pointer", scope: !13, file: !13, line: 1879, type: !9, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!527 = distinct !DILocation(line: 1233, column: 14, scope: !528, inlinedAt: !529)
!528 = distinct !DISubprogram(name: "operator[]", scope: !13, file: !13, line: 1228, type: !9, scopeLine: 1228, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!529 = distinct !DILocation(line: 62, column: 9, scope: !457)
!530 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !525)
!531 = !DILocation(line: 1880, column: 12, scope: !526, inlinedAt: !527)
!532 = !DILocation(line: 0, scope: !528, inlinedAt: !529)
!533 = !DILocation(line: 62, column: 14, scope: !457)
!534 = !DILocation(line: 60, column: 31, scope: !457)
!535 = distinct !{!535, !517, !536, !114}
!536 = !DILocation(line: 63, column: 5, scope: !457)
!537 = !DILocation(line: 65, column: 1, scope: !457)
!538 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 67, type: !9, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!539 = !DILocation(line: 68, column: 5, scope: !538)
!540 = !{!541}
!541 = distinct !{!541, !542, !"_Z9make_textm: argument 0"}
!542 = distinct !{!542, !"_Z9make_textm"}
!543 = !DILocation(line: 68, column: 24, scope: !538)
!544 = !DILocation(line: 271, column: 10, scope: !39, inlinedAt: !545)
!545 = distinct !DILocation(line: 295, column: 10, scope: !42, inlinedAt: !546)
!546 = distinct !DILocation(line: 125, column: 32, scope: !481, inlinedAt: !547)
!547 = distinct !DILocation(line: 55, column: 19, scope: !483, inlinedAt: !548)
!548 = distinct !DILocation(line: 2260, column: 25, scope: !459, inlinedAt: !549)
!549 = distinct !DILocation(line: 983, column: 5, scope: !461, inlinedAt: !550)
!550 = distinct !DILocation(line: 58, column: 17, scope: !457, inlinedAt: !551)
!551 = distinct !DILocation(line: 68, column: 24, scope: !538)
!552 = !DILocation(line: 1865, column: 22, scope: !486, inlinedAt: !553)
!553 = distinct !DILocation(line: 2263, column: 5, scope: !459, inlinedAt: !549)
!554 = !DILocation(line: 1865, column: 30, scope: !486, inlinedAt: !553)
!555 = !DILocation(line: 1857, column: 33, scope: !490, inlinedAt: !556)
!556 = distinct !DILocation(line: 2264, column: 5, scope: !459, inlinedAt: !549)
!557 = !DILocation(line: 1843, column: 22, scope: !493, inlinedAt: !558)
!558 = distinct !DILocation(line: 2265, column: 5, scope: !459, inlinedAt: !549)
!559 = !DILocation(line: 1843, column: 30, scope: !493, inlinedAt: !558)
!560 = !DILocation(line: 28, column: 14, scope: !497, inlinedAt: !561)
!561 = distinct !DILocation(line: 35, column: 10, scope: !500, inlinedAt: !562)
!562 = distinct !DILocation(line: 252, column: 5, scope: !502, inlinedAt: !563)
!563 = distinct !DILocation(line: 2267, column: 3, scope: !459, inlinedAt: !549)
!564 = !DILocation(line: 2268, column: 23, scope: !459, inlinedAt: !549)
!565 = !DILocation(line: 190, column: 10, scope: !515, inlinedAt: !566)
!566 = distinct !DILocation(line: 2268, column: 3, scope: !459, inlinedAt: !549)
!567 = !DILocation(line: 60, column: 5, scope: !457, inlinedAt: !551)
!568 = !DILocation(line: 61, column: 15, scope: !457, inlinedAt: !551)
!569 = !DILocation(line: 61, column: 29, scope: !457, inlinedAt: !551)
!570 = !DILocation(line: 62, column: 25, scope: !457, inlinedAt: !551)
!571 = !DILocation(line: 62, column: 32, scope: !457, inlinedAt: !551)
!572 = !DILocation(line: 62, column: 16, scope: !457, inlinedAt: !551)
!573 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !574)
!574 = distinct !DILocation(line: 1880, column: 12, scope: !526, inlinedAt: !575)
!575 = distinct !DILocation(line: 1233, column: 14, scope: !528, inlinedAt: !576)
!576 = distinct !DILocation(line: 62, column: 9, scope: !457, inlinedAt: !551)
!577 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !574)
!578 = !DILocation(line: 1880, column: 12, scope: !526, inlinedAt: !575)
!579 = !DILocation(line: 0, scope: !528, inlinedAt: !576)
!580 = !DILocation(line: 62, column: 14, scope: !457, inlinedAt: !551)
!581 = !DILocation(line: 60, column: 31, scope: !457, inlinedAt: !551)
!582 = !DILocation(line: 60, column: 26, scope: !457, inlinedAt: !551)
!583 = distinct !{!583, !567, !584, !114}
!584 = !DILocation(line: 63, column: 5, scope: !457, inlinedAt: !551)
!585 = !DILocation(line: 70, column: 24, scope: !538)
!586 = !DILocation(line: 1104, column: 9, scope: !587, inlinedAt: !588)
!587 = distinct !DISubprogram(name: "~basic_string", scope: !13, file: !13, line: 1102, type: !9, scopeLine: 1102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!588 = distinct !DILocation(line: 78, column: 1, scope: !538)
!589 = !DILocation(line: 1868, column: 29, scope: !590, inlinedAt: !591)
!590 = distinct !DISubprogram(name: "__get_long_pointer", scope: !13, file: !13, line: 1867, type: !9, scopeLine: 1867, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!591 = distinct !DILocation(line: 1105, column: 45, scope: !587, inlinedAt: !588)
!592 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !593)
!593 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !594)
!594 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !595)
!595 = distinct !DILocation(line: 139, column: 7, scope: !596, inlinedAt: !597)
!596 = distinct !DISubprogram(name: "deallocate", scope: !33, file: !33, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!597 = distinct !DILocation(line: 289, column: 9, scope: !598, inlinedAt: !599)
!598 = distinct !DISubprogram(name: "deallocate", scope: !76, file: !76, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!599 = distinct !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !588)
!600 = !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !588)
!601 = !DILocation(line: 78, column: 1, scope: !538)
!602 = !DILocation(line: 71, column: 9, scope: !538)
!603 = !DILocation(line: 49, column: 10, scope: !604, inlinedAt: !606)
!604 = distinct !DISubprogram(name: "__constexpr_strlen", scope: !605, file: !605, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!605 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!606 = distinct !DILocation(line: 227, column: 12, scope: !607, inlinedAt: !608)
!607 = distinct !DISubprogram(name: "length", scope: !447, file: !447, line: 226, type: !9, scopeLine: 226, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!608 = distinct !DILocation(line: 954, column: 17, scope: !609, inlinedAt: !610)
!609 = distinct !DISubprogram(name: "basic_string<0>", scope: !13, file: !13, line: 951, type: !9, scopeLine: 952, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!610 = distinct !DILocation(line: 71, column: 21, scope: !538)
!611 = !DILocation(line: 2205, column: 12, scope: !612, inlinedAt: !613)
!612 = distinct !DISubprogram(name: "__init", scope: !13, file: !13, line: 2202, type: !9, scopeLine: 2202, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!613 = distinct !DILocation(line: 954, column: 5, scope: !609, inlinedAt: !610)
!614 = !DILocation(line: 2205, column: 7, scope: !612, inlinedAt: !613)
!615 = !DILocation(line: 2206, column: 5, scope: !612, inlinedAt: !613)
!616 = !DILocation(line: 1788, column: 99, scope: !466, inlinedAt: !617)
!617 = distinct !DILocation(line: 2208, column: 7, scope: !612, inlinedAt: !613)
!618 = !DILocation(line: 2208, column: 7, scope: !612, inlinedAt: !613)
!619 = !DILocation(line: 1937, column: 30, scope: !470, inlinedAt: !620)
!620 = distinct !DILocation(line: 1947, column: 9, scope: !472, inlinedAt: !621)
!621 = distinct !DILocation(line: 2212, column: 61, scope: !612, inlinedAt: !613)
!622 = !DILocation(line: 1947, column: 106, scope: !472, inlinedAt: !621)
!623 = !DILocation(line: 1948, column: 17, scope: !472, inlinedAt: !621)
!624 = !DILocation(line: 1948, column: 9, scope: !472, inlinedAt: !621)
!625 = !DILocation(line: 2212, column: 79, scope: !612, inlinedAt: !613)
!626 = !DILocation(line: 271, column: 10, scope: !39, inlinedAt: !627)
!627 = distinct !DILocation(line: 295, column: 10, scope: !42, inlinedAt: !628)
!628 = distinct !DILocation(line: 125, column: 32, scope: !481, inlinedAt: !629)
!629 = distinct !DILocation(line: 55, column: 19, scope: !483, inlinedAt: !630)
!630 = distinct !DILocation(line: 2212, column: 25, scope: !612, inlinedAt: !613)
!631 = !DILocation(line: 1865, column: 30, scope: !486, inlinedAt: !632)
!632 = distinct !DILocation(line: 2215, column: 5, scope: !612, inlinedAt: !613)
!633 = !DILocation(line: 1857, column: 33, scope: !490, inlinedAt: !634)
!634 = distinct !DILocation(line: 2216, column: 5, scope: !612, inlinedAt: !613)
!635 = !DILocation(line: 1843, column: 30, scope: !493, inlinedAt: !636)
!636 = distinct !DILocation(line: 2217, column: 5, scope: !612, inlinedAt: !613)
!637 = !DILocation(line: 211, column: 14, scope: !638, inlinedAt: !639)
!638 = distinct !DISubprogram(name: "__constexpr_memmove<char, const char, 0>", scope: !605, file: !605, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!639 = distinct !DILocation(line: 66, column: 3, scope: !640, inlinedAt: !641)
!640 = distinct !DISubprogram(name: "__copy_trivial_impl<const char, char>", scope: !270, file: !270, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!641 = distinct !DILocation(line: 104, column: 12, scope: !642, inlinedAt: !644)
!642 = distinct !DISubprogram(name: "operator()<const char, char, 0>", scope: !643, file: !643, line: 103, type: !9, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!643 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy.h", directory: "")
!644 = distinct !DILocation(line: 109, column: 19, scope: !645, inlinedAt: !646)
!645 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial>, const char *, const char *, char *, 0>", scope: !270, file: !270, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!646 = distinct !DILocation(line: 133, column: 10, scope: !647, inlinedAt: !648)
!647 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial, const char *, const char *, char *>", scope: !270, file: !270, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!648 = distinct !DILocation(line: 111, column: 10, scope: !649, inlinedAt: !650)
!649 = distinct !DISubprogram(name: "__copy<std::__1::_ClassicAlgPolicy, const char *, const char *, char *>", scope: !643, file: !643, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!650 = distinct !DILocation(line: 118, column: 10, scope: !651, inlinedAt: !652)
!651 = distinct !DISubprogram(name: "copy<const char *, char *>", scope: !643, file: !643, line: 117, type: !9, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!652 = distinct !DILocation(line: 55, column: 10, scope: !653, inlinedAt: !655)
!653 = distinct !DISubprogram(name: "copy_n<const char *, unsigned long, char *, 0>", scope: !654, file: !654, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!654 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_n.h", directory: "")
!655 = distinct !DILocation(line: 246, column: 5, scope: !656, inlinedAt: !657)
!656 = distinct !DISubprogram(name: "copy", scope: !447, file: !447, line: 243, type: !9, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!657 = distinct !DILocation(line: 2219, column: 3, scope: !612, inlinedAt: !613)
!658 = !DILocation(line: 1832, column: 35, scope: !505, inlinedAt: !659)
!659 = distinct !DILocation(line: 2209, column: 5, scope: !612, inlinedAt: !613)
!660 = !DILocation(line: 1832, column: 33, scope: !505, inlinedAt: !659)
!661 = !DILocation(line: 1833, column: 33, scope: !505, inlinedAt: !659)
!662 = !DILocation(line: 211, column: 22, scope: !638, inlinedAt: !639)
!663 = !DILocation(line: 212, column: 5, scope: !638, inlinedAt: !639)
!664 = !DILocation(line: 213, column: 3, scope: !638, inlinedAt: !639)
!665 = !DILocation(line: 2220, column: 23, scope: !612, inlinedAt: !613)
!666 = !DILocation(line: 190, column: 10, scope: !515, inlinedAt: !667)
!667 = distinct !DILocation(line: 2220, column: 3, scope: !612, inlinedAt: !613)
!668 = !DILocation(line: 72, column: 9, scope: !538)
!669 = !DILocation(line: 72, column: 36, scope: !538)
!670 = !DILocation(line: 595, column: 41, scope: !224, inlinedAt: !671)
!671 = distinct !DILocation(line: 73, column: 80, scope: !538)
!672 = !DILocation(line: 595, column: 56, scope: !224, inlinedAt: !671)
!673 = !DILocation(line: 595, column: 48, scope: !224, inlinedAt: !671)
!674 = !DILocation(line: 74, column: 21, scope: !538)
!675 = !DILocation(line: 52, column: 39, scope: !430, inlinedAt: !676)
!676 = distinct !DILocation(line: 74, column: 48, scope: !538)
!677 = !DILocation(line: 52, column: 5, scope: !430, inlinedAt: !676)
!678 = !DILocation(line: 3602, column: 14, scope: !436, inlinedAt: !679)
!679 = distinct !DILocation(line: 3626, column: 10, scope: !438, inlinedAt: !680)
!680 = distinct !DILocation(line: 53, column: 18, scope: !430, inlinedAt: !676)
!681 = !DILocation(line: 3602, column: 21, scope: !436, inlinedAt: !679)
!682 = !DILocation(line: 3603, column: 5, scope: !436, inlinedAt: !679)
!683 = !DILocation(line: 3604, column: 42, scope: !436, inlinedAt: !679)
!684 = !DILocation(line: 3604, column: 22, scope: !436, inlinedAt: !679)
!685 = !DILocation(line: 3605, column: 50, scope: !436, inlinedAt: !679)
!686 = !DILocation(line: 222, column: 14, scope: !446, inlinedAt: !687)
!687 = distinct !DILocation(line: 3605, column: 22, scope: !436, inlinedAt: !679)
!688 = !DILocation(line: 3606, column: 11, scope: !436, inlinedAt: !679)
!689 = !DILocation(line: 3606, column: 7, scope: !436, inlinedAt: !679)
!690 = !DILocation(line: 53, column: 46, scope: !430, inlinedAt: !676)
!691 = !DILocation(line: 53, column: 13, scope: !430, inlinedAt: !676)
!692 = !DILocation(line: 52, column: 55, scope: !430, inlinedAt: !676)
!693 = !DILocation(line: 52, column: 26, scope: !430, inlinedAt: !676)
!694 = distinct !{!694, !677, !695, !114}
!695 = !DILocation(line: 53, column: 54, scope: !430, inlinedAt: !676)
!696 = !DILocation(line: 0, scope: !430, inlinedAt: !676)
!697 = !DILocation(line: 601, column: 27, scope: !698, inlinedAt: !699)
!698 = distinct !DISubprogram(name: "empty", scope: !21, file: !21, line: 600, type: !9, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!699 = distinct !DILocation(line: 75, column: 26, scope: !538)
!700 = !DILocation(line: 75, column: 21, scope: !538)
!701 = !DILocation(line: 75, column: 48, scope: !538)
!702 = !DILocation(line: 73, column: 9, scope: !538)
!703 = !DILocation(line: 489, column: 18, scope: !358, inlinedAt: !704)
!704 = distinct !DILocation(line: 501, column: 67, scope: !360, inlinedAt: !705)
!705 = distinct !DILocation(line: 76, column: 5, scope: !538)
!706 = !DILocation(line: 489, column: 27, scope: !358, inlinedAt: !704)
!707 = !DILocation(line: 489, column: 11, scope: !358, inlinedAt: !704)
!708 = !DILocation(line: 927, column: 18, scope: !366, inlinedAt: !709)
!709 = distinct !DILocation(line: 920, column: 5, scope: !368, inlinedAt: !710)
!710 = distinct !DILocation(line: 490, column: 16, scope: !358, inlinedAt: !704)
!711 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !712)
!712 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !713)
!713 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !714)
!714 = distinct !DILocation(line: 139, column: 7, scope: !323, inlinedAt: !715)
!715 = distinct !DILocation(line: 289, column: 9, scope: !325, inlinedAt: !716)
!716 = distinct !DILocation(line: 492, column: 9, scope: !358, inlinedAt: !704)
!717 = !DILocation(line: 493, column: 7, scope: !358, inlinedAt: !704)
!718 = !DILocation(line: 76, column: 5, scope: !538)
!719 = !DILocation(line: 1104, column: 9, scope: !587, inlinedAt: !720)
!720 = distinct !DILocation(line: 76, column: 5, scope: !538)
!721 = !DILocation(line: 1868, column: 29, scope: !590, inlinedAt: !722)
!722 = distinct !DILocation(line: 1105, column: 45, scope: !587, inlinedAt: !720)
!723 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !724)
!724 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !725)
!725 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !726)
!726 = distinct !DILocation(line: 139, column: 7, scope: !596, inlinedAt: !727)
!727 = distinct !DILocation(line: 289, column: 9, scope: !598, inlinedAt: !728)
!728 = distinct !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !720)
!729 = !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !720)
!730 = distinct !{!730, !731, !718}
!731 = !DILocation(line: 70, column: 5, scope: !538)
!732 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !733)
!733 = distinct !DILocation(line: 1104, column: 9, scope: !587, inlinedAt: !734)
!734 = distinct !DILocation(line: 76, column: 5, scope: !538)
!735 = !DILocation(line: 489, column: 18, scope: !358, inlinedAt: !736)
!736 = distinct !DILocation(line: 501, column: 67, scope: !360, inlinedAt: !737)
!737 = distinct !DILocation(line: 76, column: 5, scope: !538)
!738 = !DILocation(line: 489, column: 27, scope: !358, inlinedAt: !736)
!739 = !DILocation(line: 489, column: 11, scope: !358, inlinedAt: !736)
!740 = !DILocation(line: 927, column: 18, scope: !366, inlinedAt: !741)
!741 = distinct !DILocation(line: 920, column: 5, scope: !368, inlinedAt: !742)
!742 = distinct !DILocation(line: 490, column: 16, scope: !358, inlinedAt: !736)
!743 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !744)
!744 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !745)
!745 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !746)
!746 = distinct !DILocation(line: 139, column: 7, scope: !323, inlinedAt: !747)
!747 = distinct !DILocation(line: 289, column: 9, scope: !325, inlinedAt: !748)
!748 = distinct !DILocation(line: 492, column: 9, scope: !358, inlinedAt: !736)
!749 = !DILocation(line: 493, column: 7, scope: !358, inlinedAt: !736)
!750 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !733)
!751 = !DILocation(line: 1104, column: 9, scope: !587, inlinedAt: !734)
!752 = !DILocation(line: 1868, column: 29, scope: !590, inlinedAt: !753)
!753 = distinct !DILocation(line: 1105, column: 45, scope: !587, inlinedAt: !734)
!754 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !755)
!755 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !756)
!756 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !757)
!757 = distinct !DILocation(line: 139, column: 7, scope: !596, inlinedAt: !758)
!758 = distinct !DILocation(line: 289, column: 9, scope: !598, inlinedAt: !759)
!759 = distinct !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !734)
!760 = !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !734)
!761 = !DILocation(line: 1773, column: 29, scope: !12, inlinedAt: !762)
!762 = distinct !DILocation(line: 1104, column: 9, scope: !587, inlinedAt: !763)
!763 = distinct !DILocation(line: 78, column: 1, scope: !538)
!764 = !DILocation(line: 1773, column: 12, scope: !12, inlinedAt: !762)
!765 = !DILocation(line: 1104, column: 9, scope: !587, inlinedAt: !763)
!766 = !DILocation(line: 1868, column: 29, scope: !590, inlinedAt: !767)
!767 = distinct !DILocation(line: 1105, column: 45, scope: !587, inlinedAt: !763)
!768 = !DILocation(line: 280, column: 3, scope: !67, inlinedAt: !769)
!769 = distinct !DILocation(line: 302, column: 10, scope: !69, inlinedAt: !770)
!770 = distinct !DILocation(line: 317, column: 12, scope: !71, inlinedAt: !771)
!771 = distinct !DILocation(line: 139, column: 7, scope: !596, inlinedAt: !772)
!772 = distinct !DILocation(line: 289, column: 9, scope: !598, inlinedAt: !773)
!773 = distinct !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !763)
!774 = !DILocation(line: 1105, column: 7, scope: !587, inlinedAt: !763)
!775 = distinct !DISubprogram(name: "__throw_length_error", scope: !21, file: !21, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!776 = !DILocation(line: 940, column: 78, scope: !775)
!777 = distinct !DISubprogram(name: "__throw_length_error", scope: !778, file: !778, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!778 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!779 = !DILocation(line: 241, column: 3, scope: !777)
!780 = !DILocation(line: 241, column: 9, scope: !777)
!781 = !DILocation(line: 245, column: 1, scope: !777)
!782 = distinct !DISubprogram(name: "length_error", scope: !778, file: !778, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!783 = !DILocation(line: 152, column: 66, scope: !782)
!784 = !DILocation(line: 152, column: 83, scope: !782)
!785 = !{!786, !786, i64 0}
!786 = !{!"vtable pointer", !55, i64 0}
!787 = !DILocation(line: 152, column: 84, scope: !782)
!788 = distinct !DISubprogram(name: "__throw_bad_array_new_length", scope: !40, file: !40, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!789 = !DILocation(line: 174, column: 3, scope: !788)
!790 = !DILocation(line: 174, column: 9, scope: !788)
!791 = distinct !DISubprogram(name: "__throw_length_error", scope: !21, file: !21, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!792 = !DILocation(line: 940, column: 78, scope: !791)
!793 = distinct !DISubprogram(name: "__throw_out_of_range", scope: !13, file: !13, line: 2116, type: !9, scopeLine: 2116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!794 = !DILocation(line: 2117, column: 5, scope: !793)
!795 = distinct !DISubprogram(name: "__throw_out_of_range", scope: !778, file: !778, line: 247, type: !9, scopeLine: 247, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!796 = !DILocation(line: 249, column: 3, scope: !795)
!797 = !DILocation(line: 249, column: 9, scope: !795)
!798 = !DILocation(line: 253, column: 1, scope: !795)
!799 = distinct !DISubprogram(name: "out_of_range", scope: !778, file: !778, line: 163, type: !9, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!800 = !DILocation(line: 163, column: 66, scope: !799)
!801 = !DILocation(line: 163, column: 83, scope: !799)
!802 = !DILocation(line: 163, column: 84, scope: !799)
!803 = distinct !DISubprogram(name: "__throw_length_error", scope: !13, file: !13, line: 2112, type: !9, scopeLine: 2112, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!804 = !DILocation(line: 2113, column: 5, scope: !803)
