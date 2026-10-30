; ModuleID = 'p06_base64.cpp'
source_filename = "p06_base64.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::basic_string" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { %"struct.std::__1::basic_string<char>::__rep" }
%"struct.std::__1::basic_string<char>::__rep" = type { %union.anon }
%union.anon = type { %"struct.std::__1::basic_string<char>::__long" }
%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.0, i64, ptr }
%struct.anon.0 = type { i64 }
%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair.2" }
%"class.std::__1::__compressed_pair.2" = type { %"struct.std::__1::__compressed_pair_elem.3" }
%"struct.std::__1::__compressed_pair_elem.3" = type { ptr }
%"struct.std::__1::basic_string<char>::__short" = type { %struct.anon, [0 x i8], [23 x i8] }
%struct.anon = type { i8 }

$_ZNKSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

@_ZL9kAlphabet = internal unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 16
@.str = private unnamed_addr constant [28 x i8] c"Many hands make light work.\00", align 1
@.str.2 = private unnamed_addr constant [23 x i8] c"round trips ok: %d/64\0A\00", align 1
@.str.3 = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8

; Function Attrs: mustprogress uwtable
define dso_local void @_Z13base64_encodePKhm(ptr dead_on_unwind noalias nonnull writable sret(%"class.std::__1::basic_string") align 8 %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false), !dbg !11
  %4 = add i64 %2, 2, !dbg !20
  %5 = udiv i64 %4, 3, !dbg !21
  %6 = shl i64 %5, 2, !dbg !22
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE7reserveEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %6)
          to label %7 unwind label %50, !dbg !23

7:                                                ; preds = %3
  %8 = icmp ugt i64 %2, 2, !dbg !24
  br i1 %8, label %9, label %54, !dbg !25

9:                                                ; preds = %7, %46
  %10 = phi i64 [ %48, %46 ], [ 2, %7 ]
  %11 = phi i64 [ %47, %46 ], [ 0, %7 ]
  %12 = getelementptr inbounds i8, ptr %1, i64 %11, !dbg !26
  %13 = load i8, ptr %12, align 1, !dbg !26, !tbaa !27
  %14 = zext i8 %13 to i32, !dbg !26
  %15 = getelementptr i8, ptr %12, i64 1, !dbg !30
  %16 = load i8, ptr %15, align 1, !dbg !30, !tbaa !27
  %17 = zext i8 %16 to i32, !dbg !30
  %18 = shl nuw nsw i32 %17, 8, !dbg !31
  %19 = getelementptr inbounds i8, ptr %1, i64 %10, !dbg !32
  %20 = load i8, ptr %19, align 1, !dbg !32, !tbaa !27
  %21 = zext i8 %20 to i32, !dbg !32
  %22 = or disjoint i32 %18, %21, !dbg !33
  %23 = lshr i32 %14, 2, !dbg !34
  %24 = zext nneg i32 %23 to i64, !dbg !35
  %25 = getelementptr inbounds [65 x i8], ptr @_ZL9kAlphabet, i64 0, i64 %24, !dbg !35
  %26 = load i8, ptr %25, align 1, !dbg !35, !tbaa !27
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext %26)
          to label %27 unwind label %52, !dbg !36

27:                                               ; preds = %9
  %28 = shl nuw nsw i32 %14, 16, !dbg !37
  %29 = or disjoint i32 %18, %28, !dbg !33
  %30 = lshr i32 %29, 12, !dbg !38
  %31 = and i32 %30, 63, !dbg !39
  %32 = zext nneg i32 %31 to i64, !dbg !40
  %33 = getelementptr inbounds [65 x i8], ptr @_ZL9kAlphabet, i64 0, i64 %32, !dbg !40
  %34 = load i8, ptr %33, align 1, !dbg !40, !tbaa !27
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext %34)
          to label %35 unwind label %52, !dbg !41

35:                                               ; preds = %27
  %36 = lshr i32 %22, 6, !dbg !42
  %37 = and i32 %36, 63, !dbg !43
  %38 = zext nneg i32 %37 to i64, !dbg !44
  %39 = getelementptr inbounds [65 x i8], ptr @_ZL9kAlphabet, i64 0, i64 %38, !dbg !44
  %40 = load i8, ptr %39, align 1, !dbg !44, !tbaa !27
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext %40)
          to label %41 unwind label %52, !dbg !45

41:                                               ; preds = %35
  %42 = and i32 %21, 63, !dbg !46
  %43 = zext nneg i32 %42 to i64, !dbg !47
  %44 = getelementptr inbounds [65 x i8], ptr @_ZL9kAlphabet, i64 0, i64 %43, !dbg !47
  %45 = load i8, ptr %44, align 1, !dbg !47, !tbaa !27
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext %45)
          to label %46 unwind label %52, !dbg !48

46:                                               ; preds = %41
  %47 = add i64 %11, 3, !dbg !49
  %48 = add i64 %11, 5, !dbg !50
  %49 = icmp ult i64 %48, %2, !dbg !24
  br i1 %49, label %9, label %54, !dbg !25, !llvm.loop !51

50:                                               ; preds = %3
  %51 = landingpad { ptr, i32 }
          cleanup, !dbg !54
  br label %95, !dbg !54

52:                                               ; preds = %41, %35, %27, %9
  %53 = landingpad { ptr, i32 }
          cleanup, !dbg !54
  br label %95, !dbg !52

54:                                               ; preds = %46, %7
  %55 = phi i64 [ 0, %7 ], [ %47, %46 ], !dbg !55
  %56 = icmp ult i64 %55, %2, !dbg !56
  br i1 %56, label %57, label %94, !dbg !57

57:                                               ; preds = %54
  %58 = getelementptr inbounds i8, ptr %1, i64 %55, !dbg !58
  %59 = load i8, ptr %58, align 1, !dbg !58, !tbaa !27
  %60 = zext i8 %59 to i32, !dbg !58
  %61 = shl nuw nsw i32 %60, 16, !dbg !59
  %62 = add nuw i64 %55, 1, !dbg !60
  %63 = icmp ult i64 %62, %2, !dbg !61
  br i1 %63, label %64, label %70, !dbg !62

64:                                               ; preds = %57
  %65 = getelementptr inbounds i8, ptr %1, i64 %62, !dbg !63
  %66 = load i8, ptr %65, align 1, !dbg !63, !tbaa !27
  %67 = zext i8 %66 to i32, !dbg !63
  %68 = shl nuw nsw i32 %67, 8, !dbg !64
  %69 = or disjoint i32 %68, %61, !dbg !65
  br label %70, !dbg !66

70:                                               ; preds = %64, %57
  %71 = phi i32 [ %69, %64 ], [ %61, %57 ], !dbg !55
  %72 = lshr i32 %71, 18, !dbg !67
  %73 = zext nneg i32 %72 to i64, !dbg !68
  %74 = getelementptr inbounds [65 x i8], ptr @_ZL9kAlphabet, i64 0, i64 %73, !dbg !68
  %75 = load i8, ptr %74, align 1, !dbg !68, !tbaa !27
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext %75)
          to label %76 unwind label %92, !dbg !69

76:                                               ; preds = %70
  %77 = lshr i32 %71, 12, !dbg !70
  %78 = and i32 %77, 63, !dbg !71
  %79 = zext nneg i32 %78 to i64, !dbg !72
  %80 = getelementptr inbounds [65 x i8], ptr @_ZL9kAlphabet, i64 0, i64 %79, !dbg !72
  %81 = load i8, ptr %80, align 1, !dbg !72, !tbaa !27
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext %81)
          to label %82 unwind label %92, !dbg !73

82:                                               ; preds = %76
  br i1 %63, label %83, label %89, !dbg !74

83:                                               ; preds = %82
  %84 = lshr i32 %71, 6, !dbg !75
  %85 = and i32 %84, 63, !dbg !76
  %86 = zext nneg i32 %85 to i64, !dbg !77
  %87 = getelementptr inbounds [65 x i8], ptr @_ZL9kAlphabet, i64 0, i64 %86, !dbg !77
  %88 = load i8, ptr %87, align 1, !dbg !77, !tbaa !27
  br label %89, !dbg !74

89:                                               ; preds = %82, %83
  %90 = phi i8 [ %88, %83 ], [ 61, %82 ], !dbg !74
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext %90)
          to label %91 unwind label %92, !dbg !78

91:                                               ; preds = %89
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 noundef signext 61)
          to label %94 unwind label %92, !dbg !79

92:                                               ; preds = %91, %89, %76, %70
  %93 = landingpad { ptr, i32 }
          cleanup, !dbg !54
  br label %95, !dbg !80

94:                                               ; preds = %54, %91
  ret void, !dbg !54

95:                                               ; preds = %52, %92, %50
  %96 = phi { ptr, i32 } [ %51, %50 ], [ %53, %52 ], [ %93, %92 ]
  %97 = load i8, ptr %0, align 8, !dbg !81
  %98 = and i8 %97, 1, !dbg !81
  %99 = icmp eq i8 %98, 0, !dbg !86
  br i1 %99, label %103, label %100, !dbg !87

100:                                              ; preds = %95
  %101 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2, !dbg !88
  %102 = load ptr, ptr %101, align 8, !dbg !88, !tbaa !27
  tail call void @_ZdlPv(ptr noundef %102) #15, !dbg !91
  br label %103, !dbg !105

103:                                              ; preds = %95, %100
  resume { ptr, i32 } %96, !dbg !54
}

declare void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE7reserveEm(ptr noundef nonnull align 8 dereferenceable(24), i64 noundef) local_unnamed_addr #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

declare void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24), i8 noundef signext) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z11decode_charc(i8 noundef signext %0) local_unnamed_addr #3 !dbg !106 {
  %2 = sext i8 %0 to i32, !dbg !107
  %3 = add i8 %0, -65, !dbg !108
  %4 = icmp ult i8 %3, 26, !dbg !108
  br i1 %4, label %5, label %7, !dbg !108

5:                                                ; preds = %1
  %6 = add nsw i32 %2, -65, !dbg !109
  br label %22, !dbg !110

7:                                                ; preds = %1
  %8 = add i8 %0, -97, !dbg !111
  %9 = icmp ult i8 %8, 26, !dbg !111
  br i1 %9, label %10, label %12, !dbg !111

10:                                               ; preds = %7
  %11 = add nsw i32 %2, -71, !dbg !112
  br label %22, !dbg !113

12:                                               ; preds = %7
  %13 = add i8 %0, -48, !dbg !114
  %14 = icmp ult i8 %13, 10, !dbg !114
  br i1 %14, label %15, label %17, !dbg !114

15:                                               ; preds = %12
  %16 = add nuw nsw i32 %2, 4, !dbg !115
  br label %22, !dbg !116

17:                                               ; preds = %12
  %18 = icmp eq i8 %0, 47, !dbg !117
  %19 = select i1 %18, i32 63, i32 -1, !dbg !117
  %20 = icmp eq i8 %0, 43, !dbg !117
  %21 = select i1 %20, i32 62, i32 %19, !dbg !117
  br label %22, !dbg !117

22:                                               ; preds = %17, %15, %10, %5
  %23 = phi i32 [ %6, %5 ], [ %11, %10 ], [ %16, %15 ], [ %21, %17 ], !dbg !118
  ret i32 %23, !dbg !119
}

; Function Attrs: mustprogress uwtable
define dso_local noundef zeroext i1 @_Z13base64_decodeRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_6vectorIhNS3_IhEEEE(ptr noundef nonnull readonly align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !120 {
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %1, i64 0, i32 1, !dbg !121
  %4 = load ptr, ptr %1, align 8, !dbg !127, !tbaa !128
  store ptr %4, ptr %3, align 8, !dbg !133, !tbaa !138
  %5 = load i8, ptr %0, align 8, !dbg !139
  %6 = and i8 %5, 1, !dbg !139
  %7 = icmp eq i8 %6, 0, !dbg !145
  %8 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2, !dbg !146
  %9 = load ptr, ptr %8, align 8, !dbg !146
  %10 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, !dbg !146
  %11 = select i1 %7, ptr %10, ptr %9, !dbg !146
  %12 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !147
  %13 = load i64, ptr %12, align 8, !dbg !147
  %14 = lshr i8 %5, 1, !dbg !147
  %15 = zext nneg i8 %14 to i64, !dbg !147
  %16 = select i1 %7, i64 %15, i64 %13, !dbg !147
  %17 = getelementptr inbounds i8, ptr %11, i64 %16, !dbg !152
  %18 = icmp eq i64 %16, 0, !dbg !153
  br i1 %18, label %215, label %19, !dbg !159

19:                                               ; preds = %2
  %20 = getelementptr inbounds %"class.std::__1::vector", ptr %1, i64 0, i32 2
  br label %21, !dbg !159

21:                                               ; preds = %19, %210
  %22 = phi ptr [ %4, %19 ], [ %211, %210 ]
  %23 = phi i32 [ 0, %19 ], [ %54, %210 ]
  %24 = phi i32 [ 0, %19 ], [ %212, %210 ]
  %25 = phi ptr [ %11, %19 ], [ %213, %210 ]
  %26 = load i8, ptr %25, align 1, !dbg !159, !tbaa !27
  %27 = icmp eq i8 %26, 61, !dbg !160
  br i1 %27, label %215, label %28, !dbg !161

28:                                               ; preds = %21
  %29 = sext i8 %26 to i32, !dbg !162
  %30 = add i8 %26, -65, !dbg !164
  %31 = icmp ult i8 %30, 26, !dbg !164
  br i1 %31, label %32, label %34, !dbg !164

32:                                               ; preds = %28
  %33 = add nsw i32 %29, -65, !dbg !165
  br label %48, !dbg !166

34:                                               ; preds = %28
  %35 = add i8 %26, -97, !dbg !167
  %36 = icmp ult i8 %35, 26, !dbg !167
  br i1 %36, label %37, label %39, !dbg !167

37:                                               ; preds = %34
  %38 = add nsw i32 %29, -71, !dbg !168
  br label %48, !dbg !169

39:                                               ; preds = %34
  %40 = add i8 %26, -48, !dbg !170
  %41 = icmp ult i8 %40, 10, !dbg !170
  br i1 %41, label %42, label %44, !dbg !170

42:                                               ; preds = %39
  %43 = add nuw nsw i32 %29, 4, !dbg !171
  br label %48, !dbg !172

44:                                               ; preds = %39
  %45 = icmp eq i8 %26, 47, !dbg !173
  %46 = select i1 %45, i32 63, i32 -1, !dbg !173
  %47 = icmp eq i8 %26, 43, !dbg !173
  br i1 %47, label %51, label %48, !dbg !173

48:                                               ; preds = %44, %32, %37, %42
  %49 = phi i32 [ %33, %32 ], [ %38, %37 ], [ %43, %42 ], [ %46, %44 ], !dbg !174
  %50 = icmp slt i32 %49, 0, !dbg !175
  br i1 %50, label %215, label %51, !dbg !176

51:                                               ; preds = %44, %48
  %52 = phi i32 [ %49, %48 ], [ 62, %44 ]
  %53 = shl i32 %23, 6, !dbg !177
  %54 = or i32 %52, %53, !dbg !178
  %55 = add nsw i32 %24, 6, !dbg !179
  %56 = icmp sgt i32 %24, 1, !dbg !180
  br i1 %56, label %57, label %210, !dbg !181

57:                                               ; preds = %51
  %58 = add nsw i32 %24, -2, !dbg !182
  %59 = lshr i32 %54, %58, !dbg !183
  %60 = trunc i32 %59 to i8, !dbg !184
  %61 = load ptr, ptr %20, align 8, !dbg !185, !tbaa !188
  %62 = icmp ult ptr %22, %61, !dbg !189
  br i1 %62, label %63, label %65, !dbg !190

63:                                               ; preds = %57
  store i8 %60, ptr %22, align 1, !dbg !191, !tbaa !27
  %64 = getelementptr inbounds i8, ptr %22, i64 1, !dbg !198
  br label %208, !dbg !199

65:                                               ; preds = %57
  %66 = load ptr, ptr %1, align 8, !dbg !200, !tbaa !188
  %67 = ptrtoint ptr %22 to i64, !dbg !204
  %68 = ptrtoint ptr %66 to i64, !dbg !204
  %69 = sub i64 %67, %68, !dbg !204
  %70 = add i64 %69, 1, !dbg !205
  %71 = icmp slt i64 %70, 0, !dbg !206
  br i1 %71, label %72, label %73, !dbg !209

72:                                               ; preds = %65
  tail call void @_ZNKSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %1) #16, !dbg !210
  unreachable, !dbg !210

73:                                               ; preds = %65
  %74 = ptrtoint ptr %61 to i64, !dbg !211
  %75 = sub i64 %74, %68, !dbg !211
  %76 = icmp ult i64 %75, 4611686018427387903, !dbg !214
  %77 = shl nuw nsw i64 %75, 1, !dbg !215
  %78 = tail call i64 @llvm.umax.i64(i64 %77, i64 %70), !dbg !215
  %79 = select i1 %76, i64 %78, i64 9223372036854775807, !dbg !215
  %80 = icmp eq i64 %79, 0, !dbg !216
  br i1 %80, label %83, label %81, !dbg !220

81:                                               ; preds = %73
  %82 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %79) #17, !dbg !221
  br label %83

83:                                               ; preds = %81, %73
  %84 = phi ptr [ %82, %81 ], [ null, %73 ], !dbg !231
  %85 = ptrtoint ptr %84 to i64, !dbg !232
  %86 = getelementptr inbounds i8, ptr %84, i64 %69, !dbg !232
  %87 = getelementptr inbounds i8, ptr %84, i64 %79, !dbg !233
  store i8 %60, ptr %86, align 1, !dbg !234, !tbaa !27
  %88 = getelementptr inbounds i8, ptr %86, i64 1, !dbg !237
  %89 = icmp eq ptr %22, %66, !dbg !238
  br i1 %89, label %203, label %90, !dbg !259

90:                                               ; preds = %83
  %91 = icmp ult i64 %69, 16, !dbg !259
  br i1 %91, label %152, label %92, !dbg !259

92:                                               ; preds = %90
  %93 = xor i64 %68, -1, !dbg !259
  %94 = add i64 %93, %67, !dbg !259
  %95 = getelementptr i8, ptr %84, i64 -1, !dbg !259
  %96 = getelementptr i8, ptr %95, i64 %69, !dbg !259
  %97 = sub i64 0, %94, !dbg !259
  %98 = getelementptr i8, ptr %96, i64 %97, !dbg !259
  %99 = icmp ugt ptr %98, %96, !dbg !259
  %100 = getelementptr i8, ptr %22, i64 -1, !dbg !259
  %101 = sub i64 0, %94, !dbg !259
  %102 = getelementptr i8, ptr %100, i64 %101, !dbg !259
  %103 = icmp ugt ptr %102, %100, !dbg !259
  %104 = or i1 %99, %103, !dbg !259
  %105 = sub i64 %68, %85
  %106 = icmp ult i64 %105, 128
  %107 = or i1 %104, %106
  br i1 %107, label %152, label %108

108:                                              ; preds = %92
  %109 = icmp ult i64 %69, 32, !dbg !259
  br i1 %109, label %132, label %110, !dbg !259

110:                                              ; preds = %108
  %111 = and i64 %69, -32, !dbg !259
  %112 = getelementptr i8, ptr %22, i64 -32, !dbg !259
  %113 = getelementptr i8, ptr %86, i64 -32, !dbg !259
  br label %114, !dbg !259

114:                                              ; preds = %114, %110
  %115 = phi i64 [ 0, %110 ], [ %121, %114 ]
  %116 = sub i64 0, %115, !dbg !259
  %117 = sub i64 0, %115, !dbg !259
  %118 = getelementptr i8, ptr %112, i64 %117, !dbg !260
  %119 = load <32 x i8>, ptr %118, align 1, !dbg !260, !tbaa !27, !noalias !261
  %120 = getelementptr i8, ptr %113, i64 %116, !dbg !270
  store <32 x i8> %119, ptr %120, align 1, !dbg !270, !tbaa !27, !noalias !261
  %121 = add nuw i64 %115, 32
  %122 = icmp eq i64 %121, %111
  br i1 %122, label %123, label %114, !llvm.loop !271

123:                                              ; preds = %114
  %124 = icmp eq i64 %69, %111, !dbg !259
  br i1 %124, label %201, label %125, !dbg !259

125:                                              ; preds = %123
  %126 = sub i64 0, %111, !dbg !259
  %127 = getelementptr i8, ptr %22, i64 %126, !dbg !259
  %128 = sub i64 0, %111, !dbg !259
  %129 = getelementptr i8, ptr %86, i64 %128, !dbg !259
  %130 = and i64 %69, 16, !dbg !259
  %131 = icmp eq i64 %130, 0, !dbg !259
  br i1 %131, label %152, label %132, !dbg !259

132:                                              ; preds = %108, %125
  %133 = phi i64 [ %111, %125 ], [ 0, %108 ]
  %134 = and i64 %69, -16, !dbg !259
  %135 = sub i64 0, %134, !dbg !259
  %136 = getelementptr i8, ptr %86, i64 %135, !dbg !259
  %137 = sub i64 0, %134, !dbg !259
  %138 = getelementptr i8, ptr %22, i64 %137, !dbg !259
  %139 = getelementptr i8, ptr %22, i64 -16, !dbg !259
  %140 = getelementptr i8, ptr %86, i64 -16, !dbg !259
  br label %141, !dbg !259

141:                                              ; preds = %141, %132
  %142 = phi i64 [ %133, %132 ], [ %148, %141 ]
  %143 = sub i64 0, %142, !dbg !259
  %144 = sub i64 0, %142, !dbg !259
  %145 = getelementptr i8, ptr %139, i64 %144, !dbg !260
  %146 = load <16 x i8>, ptr %145, align 1, !dbg !260, !tbaa !27, !noalias !261
  %147 = getelementptr i8, ptr %140, i64 %143, !dbg !270
  store <16 x i8> %146, ptr %147, align 1, !dbg !270, !tbaa !27, !noalias !261
  %148 = add nuw i64 %142, 16
  %149 = icmp eq i64 %148, %134
  br i1 %149, label %150, label %141, !llvm.loop !275

150:                                              ; preds = %141
  %151 = icmp eq i64 %69, %134, !dbg !259
  br i1 %151, label %201, label %152, !dbg !259

152:                                              ; preds = %92, %90, %125, %150
  %153 = phi ptr [ %86, %90 ], [ %86, %92 ], [ %129, %125 ], [ %136, %150 ]
  %154 = phi ptr [ %22, %90 ], [ %22, %92 ], [ %127, %125 ], [ %138, %150 ]
  %155 = ptrtoint ptr %154 to i64, !dbg !259
  %156 = sub i64 %155, %68, !dbg !259
  %157 = and i64 %156, 7, !dbg !259
  %158 = icmp eq i64 %157, 0, !dbg !259
  br i1 %158, label %168, label %159, !dbg !259

159:                                              ; preds = %152, %159
  %160 = phi ptr [ %165, %159 ], [ %153, %152 ], !dbg !276
  %161 = phi ptr [ %163, %159 ], [ %154, %152 ]
  %162 = phi i64 [ %166, %159 ], [ 0, %152 ]
  %163 = getelementptr inbounds i8, ptr %161, i64 -1, !dbg !276
  %164 = load i8, ptr %163, align 1, !dbg !260, !tbaa !27, !noalias !261
  %165 = getelementptr inbounds i8, ptr %160, i64 -1, !dbg !282
  store i8 %164, ptr %165, align 1, !dbg !270, !tbaa !27, !noalias !261
  %166 = add i64 %162, 1, !dbg !259
  %167 = icmp eq i64 %166, %157, !dbg !259
  br i1 %167, label %168, label %159, !dbg !259, !llvm.loop !284

168:                                              ; preds = %159, %152
  %169 = phi ptr [ %153, %152 ], [ %165, %159 ]
  %170 = phi ptr [ %154, %152 ], [ %163, %159 ]
  %171 = sub i64 %68, %155, !dbg !259
  %172 = icmp ugt i64 %171, -8, !dbg !259
  br i1 %172, label %201, label %173, !dbg !259

173:                                              ; preds = %168, %173
  %174 = phi ptr [ %199, %173 ], [ %169, %168 ], !dbg !276
  %175 = phi ptr [ %197, %173 ], [ %170, %168 ]
  %176 = getelementptr inbounds i8, ptr %175, i64 -1, !dbg !276
  %177 = load i8, ptr %176, align 1, !dbg !260, !tbaa !27, !noalias !261
  %178 = getelementptr inbounds i8, ptr %174, i64 -1, !dbg !282
  store i8 %177, ptr %178, align 1, !dbg !270, !tbaa !27, !noalias !261
  %179 = getelementptr inbounds i8, ptr %175, i64 -2, !dbg !276
  %180 = load i8, ptr %179, align 1, !dbg !260, !tbaa !27, !noalias !261
  %181 = getelementptr inbounds i8, ptr %174, i64 -2, !dbg !282
  store i8 %180, ptr %181, align 1, !dbg !270, !tbaa !27, !noalias !261
  %182 = getelementptr inbounds i8, ptr %175, i64 -3, !dbg !276
  %183 = load i8, ptr %182, align 1, !dbg !260, !tbaa !27, !noalias !261
  %184 = getelementptr inbounds i8, ptr %174, i64 -3, !dbg !282
  store i8 %183, ptr %184, align 1, !dbg !270, !tbaa !27, !noalias !261
  %185 = getelementptr inbounds i8, ptr %175, i64 -4, !dbg !276
  %186 = load i8, ptr %185, align 1, !dbg !260, !tbaa !27, !noalias !261
  %187 = getelementptr inbounds i8, ptr %174, i64 -4, !dbg !282
  store i8 %186, ptr %187, align 1, !dbg !270, !tbaa !27, !noalias !261
  %188 = getelementptr inbounds i8, ptr %175, i64 -5, !dbg !276
  %189 = load i8, ptr %188, align 1, !dbg !260, !tbaa !27, !noalias !261
  %190 = getelementptr inbounds i8, ptr %174, i64 -5, !dbg !282
  store i8 %189, ptr %190, align 1, !dbg !270, !tbaa !27, !noalias !261
  %191 = getelementptr inbounds i8, ptr %175, i64 -6, !dbg !276
  %192 = load i8, ptr %191, align 1, !dbg !260, !tbaa !27, !noalias !261
  %193 = getelementptr inbounds i8, ptr %174, i64 -6, !dbg !282
  store i8 %192, ptr %193, align 1, !dbg !270, !tbaa !27, !noalias !261
  %194 = getelementptr inbounds i8, ptr %175, i64 -7, !dbg !276
  %195 = load i8, ptr %194, align 1, !dbg !260, !tbaa !27, !noalias !261
  %196 = getelementptr inbounds i8, ptr %174, i64 -7, !dbg !282
  store i8 %195, ptr %196, align 1, !dbg !270, !tbaa !27, !noalias !261
  %197 = getelementptr inbounds i8, ptr %175, i64 -8, !dbg !276
  %198 = load i8, ptr %197, align 1, !dbg !260, !tbaa !27, !noalias !261
  %199 = getelementptr inbounds i8, ptr %174, i64 -8, !dbg !282
  store i8 %198, ptr %199, align 1, !dbg !270, !tbaa !27, !noalias !261
  %200 = icmp eq ptr %197, %66, !dbg !238
  br i1 %200, label %201, label %173, !dbg !259, !llvm.loop !286

201:                                              ; preds = %168, %173, %150, %123
  %202 = load ptr, ptr %1, align 8, !dbg !287, !tbaa !188
  br label %203, !dbg !287

203:                                              ; preds = %201, %83
  %204 = phi ptr [ %22, %83 ], [ %202, %201 ], !dbg !287
  %205 = phi ptr [ %86, %83 ], [ %84, %201 ], !dbg !291
  store ptr %205, ptr %1, align 8, !dbg !292, !tbaa !188
  store ptr %88, ptr %3, align 8, !dbg !293, !tbaa !188
  store ptr %87, ptr %20, align 8, !dbg !295, !tbaa !188
  %206 = icmp eq ptr %204, null, !dbg !297
  br i1 %206, label %208, label %207, !dbg !297

207:                                              ; preds = %203
  tail call void @_ZdlPv(ptr noundef nonnull %204) #15, !dbg !300
  br label %208, !dbg !308

208:                                              ; preds = %63, %203, %207
  %209 = phi ptr [ %64, %63 ], [ %88, %203 ], [ %88, %207 ], !dbg !309
  store ptr %209, ptr %3, align 8, !dbg !310, !tbaa !138
  br label %210, !dbg !311

210:                                              ; preds = %208, %51
  %211 = phi ptr [ %22, %51 ], [ %209, %208 ]
  %212 = phi i32 [ %55, %51 ], [ %58, %208 ]
  %213 = getelementptr inbounds i8, ptr %25, i64 1, !dbg !312
  %214 = icmp eq ptr %213, %17, !dbg !153
  br i1 %214, label %215, label %21, !dbg !159, !llvm.loop !315

215:                                              ; preds = %210, %48, %21, %2
  %216 = phi i1 [ true, %2 ], [ true, %21 ], [ false, %48 ], [ true, %210 ]
  ret i1 %216, !dbg !318
}

; Function Attrs: mustprogress uwtable
define dso_local noundef zeroext i1 @_Z10round_tripRKNSt3__16vectorIhNS_9allocatorIhEEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !319 {
  %2 = alloca %"class.std::__1::basic_string", align 8
  %3 = alloca %"class.std::__1::vector", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #18, !dbg !320
  %4 = load ptr, ptr %0, align 8, !dbg !321, !tbaa !128
  %5 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !324
  %6 = load ptr, ptr %5, align 8, !dbg !324, !tbaa !138
  %7 = ptrtoint ptr %6 to i64, !dbg !326
  %8 = ptrtoint ptr %4 to i64, !dbg !326
  %9 = sub i64 %7, %8, !dbg !326
  call void @_Z13base64_encodePKhm(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::basic_string") align 8 %2, ptr noundef %4, i64 noundef %9), !dbg !327
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #18, !dbg !328
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, i8 0, i64 24, i1 false), !dbg !329
  %10 = invoke noundef zeroext i1 @_Z13base64_decodeRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_6vectorIhNS3_IhEEEE(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %3)
          to label %11 unwind label %13, !dbg !332

11:                                               ; preds = %1
  %12 = load ptr, ptr %3, align 8, !dbg !333, !tbaa !128
  br i1 %10, label %27, label %42, !dbg !338

13:                                               ; preds = %1
  %14 = landingpad { ptr, i32 }
          cleanup, !dbg !339
  %15 = load ptr, ptr %3, align 8, !dbg !340, !tbaa !128
  %16 = icmp eq ptr %15, null, !dbg !343
  br i1 %16, label %19, label %17, !dbg !344

17:                                               ; preds = %13
  %18 = getelementptr inbounds %"class.std::__1::vector", ptr %3, i64 0, i32 1, !dbg !345
  store ptr %15, ptr %18, align 8, !dbg !348, !tbaa !138
  call void @_ZdlPv(ptr noundef nonnull %15) #15, !dbg !349
  br label %19, !dbg !355

19:                                               ; preds = %13, %17
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #18, !dbg !339
  %20 = load i8, ptr %2, align 8, !dbg !356
  %21 = and i8 %20, 1, !dbg !356
  %22 = icmp eq i8 %21, 0, !dbg !359
  br i1 %22, label %26, label %23, !dbg !360

23:                                               ; preds = %19
  %24 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %2, i64 0, i32 2, !dbg !361
  %25 = load ptr, ptr %24, align 8, !dbg !361, !tbaa !27
  call void @_ZdlPv(ptr noundef %25) #15, !dbg !363
  br label %26, !dbg !369

26:                                               ; preds = %19, %23
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #18, !dbg !339
  resume { ptr, i32 } %14, !dbg !339

27:                                               ; preds = %11
  %28 = getelementptr inbounds %"class.std::__1::vector", ptr %3, i64 0, i32 1, !dbg !370
  %29 = load ptr, ptr %28, align 8, !dbg !370, !tbaa !138
  %30 = ptrtoint ptr %29 to i64, !dbg !374
  %31 = ptrtoint ptr %12 to i64, !dbg !374
  %32 = sub i64 %30, %31, !dbg !374
  %33 = load ptr, ptr %5, align 8, !dbg !375, !tbaa !138
  %34 = load ptr, ptr %0, align 8, !dbg !377, !tbaa !128
  %35 = ptrtoint ptr %33 to i64, !dbg !378
  %36 = ptrtoint ptr %34 to i64, !dbg !378
  %37 = sub i64 %35, %36, !dbg !378
  %38 = icmp eq i64 %32, %37, !dbg !379
  br i1 %38, label %39, label %42, !dbg !380

39:                                               ; preds = %27
  %40 = call i32 @bcmp(ptr %12, ptr %34, i64 %32), !dbg !381
  %41 = icmp eq i32 %40, 0, !dbg !392
  br label %42

42:                                               ; preds = %39, %27, %11
  %43 = phi i1 [ false, %11 ], [ false, %27 ], [ %41, %39 ], !dbg !393
  %44 = icmp eq ptr %12, null, !dbg !394
  br i1 %44, label %47, label %45, !dbg !395

45:                                               ; preds = %42
  %46 = getelementptr inbounds %"class.std::__1::vector", ptr %3, i64 0, i32 1, !dbg !396
  store ptr %12, ptr %46, align 8, !dbg !399, !tbaa !138
  call void @_ZdlPv(ptr noundef nonnull %12) #15, !dbg !400
  br label %47, !dbg !406

47:                                               ; preds = %42, %45
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #18, !dbg !339
  %48 = load i8, ptr %2, align 8, !dbg !407
  %49 = and i8 %48, 1, !dbg !407
  %50 = icmp eq i8 %49, 0, !dbg !410
  br i1 %50, label %54, label %51, !dbg !411

51:                                               ; preds = %47
  %52 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %2, i64 0, i32 2, !dbg !412
  %53 = load ptr, ptr %52, align 8, !dbg !412, !tbaa !27
  call void @_ZdlPv(ptr noundef %53) #15, !dbg !414
  br label %54, !dbg !420

54:                                               ; preds = %47, %51
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #18, !dbg !339
  ret i1 %43, !dbg !339
}

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #4 personality ptr @__gxx_personality_v0 !dbg !421 {
  %1 = alloca %"class.std::__1::basic_string", align 8
  %2 = alloca %"class.std::__1::vector", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %1) #18, !dbg !422
  call void @_Z13base64_encodePKhm(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::basic_string") align 8 %1, ptr noundef nonnull @.str, i64 noundef 27), !dbg !423
  %3 = load i8, ptr %1, align 8, !dbg !424
  %4 = and i8 %3, 1, !dbg !424
  %5 = icmp eq i8 %4, 0, !dbg !431
  %6 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2, !dbg !432
  %7 = load ptr, ptr %6, align 8, !dbg !432
  %8 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2, !dbg !432
  %9 = select i1 %5, ptr %8, ptr %7, !dbg !432
  %10 = call i32 @puts(ptr nonnull dereferenceable(1) %9), !dbg !433
  %11 = getelementptr inbounds %"class.std::__1::vector", ptr %2, i64 0, i32 1
  %12 = getelementptr inbounds %"class.std::__1::vector", ptr %2, i64 0, i32 2
  br label %21, !dbg !434

13:                                               ; preds = %66
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, i32 noundef %63), !dbg !435
  %15 = load i8, ptr %1, align 8, !dbg !436
  %16 = and i8 %15, 1, !dbg !436
  %17 = icmp eq i8 %16, 0, !dbg !439
  br i1 %17, label %20, label %18, !dbg !440

18:                                               ; preds = %13
  %19 = load ptr, ptr %6, align 8, !dbg !441, !tbaa !27
  call void @_ZdlPv(ptr noundef %19) #15, !dbg !443
  br label %20, !dbg !449

20:                                               ; preds = %13, %18
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %1) #18, !dbg !450
  ret i32 0, !dbg !450

21:                                               ; preds = %0, %66
  %22 = phi i64 [ 0, %0 ], [ %67, %66 ]
  %23 = phi i32 [ 0, %0 ], [ %63, %66 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #18, !dbg !451
  %24 = icmp eq i64 %22, 0, !dbg !452
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false), !dbg !455
  br i1 %24, label %50, label %25, !dbg !456

25:                                               ; preds = %21
  %26 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %22) #17
          to label %29 unwind label %27, !dbg !457

27:                                               ; preds = %25
  %28 = landingpad { ptr, i32 }
          cleanup, !dbg !464
  br label %73

29:                                               ; preds = %25
  store ptr %26, ptr %2, align 8, !dbg !465, !tbaa !128
  %30 = getelementptr i8, ptr %26, i64 %22, !dbg !466
  store ptr %30, ptr %12, align 8, !dbg !467, !tbaa !188
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %26, i8 0, i64 %22, i1 false), !dbg !468, !tbaa !27
  store ptr %30, ptr %11, align 8, !dbg !475, !tbaa !138
  %31 = icmp ult i64 %22, 4, !dbg !478
  br i1 %31, label %48, label %32, !dbg !478

32:                                               ; preds = %29
  %33 = and i64 %22, 9223372036854775804, !dbg !478
  %34 = insertelement <4 x i64> poison, i64 %22, i64 0, !dbg !478
  %35 = shufflevector <4 x i64> %34, <4 x i64> poison, <4 x i32> zeroinitializer, !dbg !478
  br label %36, !dbg !478

36:                                               ; preds = %36, %32
  %37 = phi i64 [ 0, %32 ], [ %43, %36 ], !dbg !479
  %38 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %32 ], [ %44, %36 ]
  %39 = mul nuw nsw <4 x i64> %38, <i64 97, i64 97, i64 97, i64 97>, !dbg !480
  %40 = add nuw nsw <4 x i64> %39, %35, !dbg !481
  %41 = trunc <4 x i64> %40 to <4 x i8>, !dbg !482
  %42 = getelementptr inbounds i8, ptr %26, i64 %37, !dbg !483
  store <4 x i8> %41, ptr %42, align 1, !dbg !486, !tbaa !27
  %43 = add nuw i64 %37, 4, !dbg !479
  %44 = add <4 x i64> %38, <i64 4, i64 4, i64 4, i64 4>
  %45 = icmp eq i64 %43, %33, !dbg !479
  br i1 %45, label %46, label %36, !dbg !479, !llvm.loop !487

46:                                               ; preds = %36
  %47 = icmp eq i64 %22, %33, !dbg !478
  br i1 %47, label %50, label %48, !dbg !478

48:                                               ; preds = %29, %46
  %49 = phi i64 [ 0, %29 ], [ %33, %46 ]
  br label %53, !dbg !478

50:                                               ; preds = %53, %46, %21
  %51 = phi ptr [ null, %21 ], [ %26, %46 ], [ %26, %53 ]
  %52 = invoke noundef zeroext i1 @_Z10round_tripRKNSt3__16vectorIhNS_9allocatorIhEEEE(ptr noundef nonnull align 8 dereferenceable(24) %2)
          to label %61 unwind label %69, !dbg !489

53:                                               ; preds = %48, %53
  %54 = phi i64 [ %59, %53 ], [ %49, %48 ]
  %55 = mul nuw nsw i64 %54, 97, !dbg !480
  %56 = add nuw nsw i64 %55, %22, !dbg !481
  %57 = trunc i64 %56 to i8, !dbg !482
  %58 = getelementptr inbounds i8, ptr %26, i64 %54, !dbg !483
  store i8 %57, ptr %58, align 1, !dbg !486, !tbaa !27
  %59 = add nuw nsw i64 %54, 1, !dbg !479
  %60 = icmp eq i64 %59, %22, !dbg !490
  br i1 %60, label %50, label %53, !dbg !478, !llvm.loop !491

61:                                               ; preds = %50
  %62 = zext i1 %52 to i32, !dbg !489
  %63 = add nuw nsw i32 %23, %62, !dbg !492
  %64 = icmp eq ptr %51, null, !dbg !493
  br i1 %64, label %66, label %65, !dbg !496

65:                                               ; preds = %61
  call void @_ZdlPv(ptr noundef nonnull %51) #15, !dbg !497
  br label %66, !dbg !503

66:                                               ; preds = %61, %65
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #18, !dbg !504
  %67 = add nuw nsw i64 %22, 1, !dbg !505
  %68 = icmp eq i64 %67, 64, !dbg !506
  br i1 %68, label %13, label %21, !dbg !434, !llvm.loop !507

69:                                               ; preds = %50
  %70 = landingpad { ptr, i32 }
          cleanup, !dbg !450
  %71 = icmp eq ptr %51, null, !dbg !508
  br i1 %71, label %73, label %72, !dbg !511

72:                                               ; preds = %69
  call void @_ZdlPv(ptr noundef nonnull %51) #15, !dbg !512
  br label %73, !dbg !518

73:                                               ; preds = %27, %72, %69
  %74 = phi { ptr, i32 } [ %28, %27 ], [ %70, %69 ], [ %70, %72 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #18, !dbg !504
  %75 = load i8, ptr %1, align 8, !dbg !519
  %76 = and i8 %75, 1, !dbg !519
  %77 = icmp eq i8 %76, 0, !dbg !522
  br i1 %77, label %80, label %78, !dbg !523

78:                                               ; preds = %73
  %79 = load ptr, ptr %6, align 8, !dbg !524, !tbaa !27
  call void @_ZdlPv(ptr noundef %79) #15, !dbg !526
  br label %80, !dbg !532

80:                                               ; preds = %73, %78
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %1) #18, !dbg !450
  resume { ptr, i32 } %74, !dbg !450
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #7

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #8 comdat align 2 !dbg !533 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.3) #16, !dbg !534
  unreachable, !dbg !534
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #9 comdat personality ptr @__gxx_personality_v0 !dbg !535 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #18, !dbg !537
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !538

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #16, !dbg !537
  unreachable, !dbg !537

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !539
  tail call void @__cxa_free_exception(ptr %2) #18, !dbg !537
  resume { ptr, i32 } %5, !dbg !537
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !540 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !541
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !542, !tbaa !543
  ret void, !dbg !545
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #10

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #1

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr nocapture noundef readonly) local_unnamed_addr #12

; Function Attrs: nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr nocapture, ptr nocapture, i64) local_unnamed_addr #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #14

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress norecurse uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #8 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { nofree nounwind }
attributes #13 = { nofree nounwind willreturn memory(argmem: read) }
attributes #14 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { builtin nounwind }
attributes #16 = { noreturn }
attributes #17 = { builtin allocsize(0) }
attributes #18 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "p06_base64.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "base64_encode", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 50, column: 95, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "__compressed_pair_elem", scope: !13, file: !13, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!14 = distinct !DILocation(line: 119, column: 9, scope: !15, inlinedAt: !16)
!15 = distinct !DISubprogram(name: "__compressed_pair<std::__1::__value_init_tag, std::__1::__default_init_tag>", scope: !13, file: !13, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!16 = distinct !DILocation(line: 882, column: 9, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "basic_string", scope: !18, file: !18, line: 880, type: !9, scopeLine: 882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!19 = distinct !DILocation(line: 11, column: 17, scope: !8)
!20 = !DILocation(line: 12, column: 20, scope: !8)
!21 = !DILocation(line: 12, column: 25, scope: !8)
!22 = !DILocation(line: 12, column: 29, scope: !8)
!23 = !DILocation(line: 12, column: 9, scope: !8)
!24 = !DILocation(line: 14, column: 18, scope: !8)
!25 = !DILocation(line: 14, column: 5, scope: !8)
!26 = !DILocation(line: 15, column: 32, scope: !8)
!27 = !{!28, !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !DILocation(line: 15, column: 58, scope: !8)
!31 = !DILocation(line: 15, column: 70, scope: !8)
!32 = !DILocation(line: 15, column: 77, scope: !8)
!33 = !DILocation(line: 15, column: 75, scope: !8)
!34 = !DILocation(line: 16, column: 36, scope: !8)
!35 = !DILocation(line: 16, column: 23, scope: !8)
!36 = !DILocation(line: 16, column: 13, scope: !8)
!37 = !DILocation(line: 15, column: 40, scope: !8)
!38 = !DILocation(line: 17, column: 36, scope: !8)
!39 = !DILocation(line: 17, column: 43, scope: !8)
!40 = !DILocation(line: 17, column: 23, scope: !8)
!41 = !DILocation(line: 17, column: 13, scope: !8)
!42 = !DILocation(line: 18, column: 36, scope: !8)
!43 = !DILocation(line: 18, column: 42, scope: !8)
!44 = !DILocation(line: 18, column: 23, scope: !8)
!45 = !DILocation(line: 18, column: 13, scope: !8)
!46 = !DILocation(line: 19, column: 35, scope: !8)
!47 = !DILocation(line: 19, column: 23, scope: !8)
!48 = !DILocation(line: 19, column: 13, scope: !8)
!49 = !DILocation(line: 14, column: 25, scope: !8)
!50 = !DILocation(line: 14, column: 14, scope: !8)
!51 = distinct !{!51, !25, !52, !53}
!52 = !DILocation(line: 20, column: 5, scope: !8)
!53 = !{!"llvm.loop.mustprogress"}
!54 = !DILocation(line: 30, column: 1, scope: !8)
!55 = !DILocation(line: 0, scope: !8)
!56 = !DILocation(line: 21, column: 11, scope: !8)
!57 = !DILocation(line: 21, column: 9, scope: !8)
!58 = !DILocation(line: 22, column: 32, scope: !8)
!59 = !DILocation(line: 22, column: 40, scope: !8)
!60 = !DILocation(line: 23, column: 15, scope: !8)
!61 = !DILocation(line: 23, column: 19, scope: !8)
!62 = !DILocation(line: 23, column: 13, scope: !8)
!63 = !DILocation(line: 23, column: 39, scope: !8)
!64 = !DILocation(line: 23, column: 51, scope: !8)
!65 = !DILocation(line: 23, column: 26, scope: !8)
!66 = !DILocation(line: 23, column: 24, scope: !8)
!67 = !DILocation(line: 24, column: 36, scope: !8)
!68 = !DILocation(line: 24, column: 23, scope: !8)
!69 = !DILocation(line: 24, column: 13, scope: !8)
!70 = !DILocation(line: 25, column: 36, scope: !8)
!71 = !DILocation(line: 25, column: 43, scope: !8)
!72 = !DILocation(line: 25, column: 23, scope: !8)
!73 = !DILocation(line: 25, column: 13, scope: !8)
!74 = !DILocation(line: 26, column: 23, scope: !8)
!75 = !DILocation(line: 26, column: 48, scope: !8)
!76 = !DILocation(line: 26, column: 54, scope: !8)
!77 = !DILocation(line: 26, column: 35, scope: !8)
!78 = !DILocation(line: 26, column: 13, scope: !8)
!79 = !DILocation(line: 27, column: 13, scope: !8)
!80 = !DILocation(line: 28, column: 5, scope: !8)
!81 = !DILocation(line: 1773, column: 29, scope: !82, inlinedAt: !83)
!82 = distinct !DISubprogram(name: "__is_long", scope: !18, file: !18, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = distinct !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !85)
!84 = distinct !DISubprogram(name: "~basic_string", scope: !18, file: !18, line: 1102, type: !9, scopeLine: 1102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = distinct !DILocation(line: 30, column: 1, scope: !8)
!86 = !DILocation(line: 1773, column: 12, scope: !82, inlinedAt: !83)
!87 = !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !85)
!88 = !DILocation(line: 1868, column: 29, scope: !89, inlinedAt: !90)
!89 = distinct !DISubprogram(name: "__get_long_pointer", scope: !18, file: !18, line: 1867, type: !9, scopeLine: 1867, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!90 = distinct !DILocation(line: 1105, column: 45, scope: !84, inlinedAt: !85)
!91 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !94)
!92 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !93, file: !93, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!94 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !96)
!95 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !93, file: !93, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !98)
!97 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !93, file: !93, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = distinct !DILocation(line: 139, column: 7, scope: !99, inlinedAt: !101)
!99 = distinct !DISubprogram(name: "deallocate", scope: !100, file: !100, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!100 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!101 = distinct !DILocation(line: 289, column: 9, scope: !102, inlinedAt: !104)
!102 = distinct !DISubprogram(name: "deallocate", scope: !103, file: !103, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!103 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!104 = distinct !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !85)
!105 = !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !85)
!106 = distinct !DISubprogram(name: "decode_char", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = !DILocation(line: 33, column: 9, scope: !106)
!108 = !DILocation(line: 33, column: 18, scope: !106)
!109 = !DILocation(line: 33, column: 40, scope: !106)
!110 = !DILocation(line: 33, column: 31, scope: !106)
!111 = !DILocation(line: 34, column: 18, scope: !106)
!112 = !DILocation(line: 34, column: 46, scope: !106)
!113 = !DILocation(line: 34, column: 31, scope: !106)
!114 = !DILocation(line: 35, column: 18, scope: !106)
!115 = !DILocation(line: 35, column: 46, scope: !106)
!116 = !DILocation(line: 35, column: 31, scope: !106)
!117 = !DILocation(line: 36, column: 9, scope: !106)
!118 = !DILocation(line: 0, scope: !106)
!119 = !DILocation(line: 39, column: 1, scope: !106)
!120 = distinct !DISubprogram(name: "base64_decode", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!121 = !DILocation(line: 595, column: 41, scope: !122, inlinedAt: !124)
!122 = distinct !DISubprogram(name: "size", scope: !123, file: !123, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!123 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!124 = distinct !DILocation(line: 708, column: 28, scope: !125, inlinedAt: !126)
!125 = distinct !DISubprogram(name: "clear", scope: !123, file: !123, line: 707, type: !9, scopeLine: 707, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!126 = distinct !DILocation(line: 42, column: 9, scope: !120)
!127 = !DILocation(line: 595, column: 56, scope: !122, inlinedAt: !124)
!128 = !{!129, !130, i64 0}
!129 = !{!"_ZTSNSt3__16vectorIhNS_9allocatorIhEEEE", !130, i64 0, !130, i64 8, !131, i64 16}
!130 = !{!"any pointer", !28, i64 0}
!131 = !{!"_ZTSNSt3__117__compressed_pairIPhNS_9allocatorIhEEEE", !132, i64 0}
!132 = !{!"_ZTSNSt3__122__compressed_pair_elemIPhLi0ELb0EEE", !130, i64 0}
!133 = !DILocation(line: 927, column: 18, scope: !134, inlinedAt: !135)
!134 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !123, file: !123, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!135 = distinct !DILocation(line: 920, column: 5, scope: !136, inlinedAt: !137)
!136 = distinct !DISubprogram(name: "__clear", scope: !123, file: !123, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!137 = distinct !DILocation(line: 709, column: 5, scope: !125, inlinedAt: !126)
!138 = !{!129, !130, i64 8}
!139 = !DILocation(line: 1773, column: 29, scope: !82, inlinedAt: !140)
!140 = distinct !DILocation(line: 1883, column: 12, scope: !141, inlinedAt: !142)
!141 = distinct !DISubprogram(name: "__get_pointer", scope: !18, file: !18, line: 1882, type: !9, scopeLine: 1882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!142 = distinct !DILocation(line: 1147, column: 34, scope: !143, inlinedAt: !144)
!143 = distinct !DISubprogram(name: "begin", scope: !18, file: !18, line: 1146, type: !9, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!144 = distinct !DILocation(line: 45, column: 17, scope: !120)
!145 = !DILocation(line: 1773, column: 12, scope: !82, inlinedAt: !140)
!146 = !DILocation(line: 1883, column: 12, scope: !141, inlinedAt: !142)
!147 = !DILocation(line: 1177, column: 12, scope: !148, inlinedAt: !149)
!148 = distinct !DISubprogram(name: "size", scope: !18, file: !18, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = distinct !DILocation(line: 1153, column: 52, scope: !150, inlinedAt: !151)
!150 = distinct !DISubprogram(name: "end", scope: !18, file: !18, line: 1152, type: !9, scopeLine: 1152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!151 = distinct !DILocation(line: 45, column: 17, scope: !120)
!152 = !DILocation(line: 1153, column: 50, scope: !150, inlinedAt: !151)
!153 = !DILocation(line: 109, column: 21, scope: !154, inlinedAt: !156)
!154 = distinct !DISubprogram(name: "operator==<const char *>", scope: !155, file: !155, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!155 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!156 = distinct !DILocation(line: 133, column: 16, scope: !157, inlinedAt: !158)
!157 = distinct !DISubprogram(name: "operator!=<const char *>", scope: !155, file: !155, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!158 = distinct !DILocation(line: 45, column: 17, scope: !120)
!159 = !DILocation(line: 45, column: 17, scope: !120)
!160 = !DILocation(line: 46, column: 15, scope: !120)
!161 = !DILocation(line: 46, column: 13, scope: !120)
!162 = !DILocation(line: 33, column: 9, scope: !106, inlinedAt: !163)
!163 = distinct !DILocation(line: 47, column: 17, scope: !120)
!164 = !DILocation(line: 33, column: 18, scope: !106, inlinedAt: !163)
!165 = !DILocation(line: 33, column: 40, scope: !106, inlinedAt: !163)
!166 = !DILocation(line: 33, column: 31, scope: !106, inlinedAt: !163)
!167 = !DILocation(line: 34, column: 18, scope: !106, inlinedAt: !163)
!168 = !DILocation(line: 34, column: 46, scope: !106, inlinedAt: !163)
!169 = !DILocation(line: 34, column: 31, scope: !106, inlinedAt: !163)
!170 = !DILocation(line: 35, column: 18, scope: !106, inlinedAt: !163)
!171 = !DILocation(line: 35, column: 46, scope: !106, inlinedAt: !163)
!172 = !DILocation(line: 35, column: 31, scope: !106, inlinedAt: !163)
!173 = !DILocation(line: 36, column: 9, scope: !106, inlinedAt: !163)
!174 = !DILocation(line: 0, scope: !106, inlinedAt: !163)
!175 = !DILocation(line: 48, column: 15, scope: !120)
!176 = !DILocation(line: 48, column: 13, scope: !120)
!177 = !DILocation(line: 49, column: 20, scope: !120)
!178 = !DILocation(line: 49, column: 26, scope: !120)
!179 = !DILocation(line: 50, column: 14, scope: !120)
!180 = !DILocation(line: 51, column: 18, scope: !120)
!181 = !DILocation(line: 51, column: 13, scope: !120)
!182 = !DILocation(line: 52, column: 18, scope: !120)
!183 = !DILocation(line: 53, column: 41, scope: !120)
!184 = !DILocation(line: 53, column: 36, scope: !120)
!185 = !DILocation(line: 1475, column: 21, scope: !186, inlinedAt: !187)
!186 = distinct !DISubprogram(name: "push_back", scope: !123, file: !123, line: 1473, type: !9, scopeLine: 1473, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!187 = distinct !DILocation(line: 53, column: 17, scope: !120)
!188 = !{!130, !130, i64 0}
!189 = !DILocation(line: 1475, column: 13, scope: !186, inlinedAt: !187)
!190 = !DILocation(line: 1475, column: 7, scope: !186, inlinedAt: !187)
!191 = !DILocation(line: 173, column: 5, scope: !192, inlinedAt: !193)
!192 = distinct !DISubprogram(name: "construct<unsigned char, unsigned char>", scope: !100, file: !100, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!193 = distinct !DILocation(line: 296, column: 9, scope: !194, inlinedAt: !195)
!194 = distinct !DISubprogram(name: "construct<unsigned char, unsigned char, void>", scope: !103, file: !103, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!195 = distinct !DILocation(line: 902, column: 5, scope: !196, inlinedAt: !197)
!196 = distinct !DISubprogram(name: "__construct_one_at_end<unsigned char>", scope: !123, file: !123, line: 900, type: !9, scopeLine: 900, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!197 = distinct !DILocation(line: 1476, column: 5, scope: !186, inlinedAt: !187)
!198 = !DILocation(line: 903, column: 5, scope: !196, inlinedAt: !197)
!199 = !DILocation(line: 1478, column: 3, scope: !186, inlinedAt: !187)
!200 = !DILocation(line: 595, column: 56, scope: !122, inlinedAt: !201)
!201 = distinct !DILocation(line: 1451, column: 63, scope: !202, inlinedAt: !203)
!202 = distinct !DISubprogram(name: "__push_back_slow_path<unsigned char>", scope: !123, file: !123, line: 1449, type: !9, scopeLine: 1449, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!203 = distinct !DILocation(line: 1479, column: 13, scope: !186, inlinedAt: !187)
!204 = !DILocation(line: 595, column: 48, scope: !122, inlinedAt: !201)
!205 = !DILocation(line: 1451, column: 70, scope: !202, inlinedAt: !203)
!206 = !DILocation(line: 1039, column: 18, scope: !207, inlinedAt: !208)
!207 = distinct !DISubprogram(name: "__recommend", scope: !123, file: !123, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!208 = distinct !DILocation(line: 1451, column: 51, scope: !202, inlinedAt: !203)
!209 = !DILocation(line: 1039, column: 7, scope: !207, inlinedAt: !208)
!210 = !DILocation(line: 1040, column: 11, scope: !207, inlinedAt: !208)
!211 = !DILocation(line: 598, column: 47, scope: !212, inlinedAt: !213)
!212 = distinct !DISubprogram(name: "capacity", scope: !123, file: !123, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!213 = distinct !DILocation(line: 1041, column: 27, scope: !207, inlinedAt: !208)
!214 = !DILocation(line: 1042, column: 13, scope: !207, inlinedAt: !208)
!215 = !DILocation(line: 1042, column: 7, scope: !207, inlinedAt: !208)
!216 = !DILocation(line: 340, column: 13, scope: !217, inlinedAt: !219)
!217 = distinct !DISubprogram(name: "__split_buffer", scope: !218, file: !218, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!218 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!219 = distinct !DILocation(line: 1451, column: 47, scope: !202, inlinedAt: !203)
!220 = !DILocation(line: 340, column: 7, scope: !217, inlinedAt: !219)
!221 = !DILocation(line: 271, column: 10, scope: !222, inlinedAt: !223)
!222 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !93, file: !93, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!223 = distinct !DILocation(line: 295, column: 10, scope: !224, inlinedAt: !225)
!224 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !93, file: !93, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!225 = distinct !DILocation(line: 125, column: 32, scope: !226, inlinedAt: !227)
!226 = distinct !DISubprogram(name: "allocate", scope: !100, file: !100, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!227 = distinct !DILocation(line: 55, column: 19, scope: !228, inlinedAt: !230)
!228 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<unsigned char> >", scope: !229, file: !229, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!229 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!230 = distinct !DILocation(line: 343, column: 25, scope: !217, inlinedAt: !219)
!231 = !DILocation(line: 0, scope: !217, inlinedAt: !219)
!232 = !DILocation(line: 347, column: 32, scope: !217, inlinedAt: !219)
!233 = !DILocation(line: 348, column: 32, scope: !217, inlinedAt: !219)
!234 = !DILocation(line: 173, column: 5, scope: !192, inlinedAt: !235)
!235 = distinct !DILocation(line: 296, column: 9, scope: !194, inlinedAt: !236)
!236 = distinct !DILocation(line: 1453, column: 3, scope: !202, inlinedAt: !203)
!237 = !DILocation(line: 1454, column: 13, scope: !202, inlinedAt: !203)
!238 = !DILocation(line: 238, column: 21, scope: !239, inlinedAt: !241)
!239 = distinct !DISubprogram(name: "operator!=<unsigned char *, unsigned char *>", scope: !240, file: !240, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!240 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!241 = distinct !DILocation(line: 41, column: 20, scope: !242, inlinedAt: !244)
!242 = distinct !DISubprogram(name: "operator()<std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *> >", scope: !243, file: !243, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!243 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move.h", directory: "")
!244 = distinct !DILocation(line: 109, column: 19, scope: !245, inlinedAt: !247)
!245 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *>, 0>", scope: !246, file: !246, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!246 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!247 = distinct !DILocation(line: 133, column: 10, scope: !248, inlinedAt: !249)
!248 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *> >", scope: !246, file: !246, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!249 = distinct !DILocation(line: 112, column: 10, scope: !250, inlinedAt: !251)
!250 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *> >", scope: !243, file: !243, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!251 = distinct !DILocation(line: 122, column: 10, scope: !252, inlinedAt: !253)
!252 = distinct !DISubprogram(name: "move<std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *> >", scope: !243, file: !243, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!253 = distinct !DILocation(line: 647, column: 12, scope: !254, inlinedAt: !256)
!254 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<unsigned char>, std::__1::reverse_iterator<unsigned char *>, std::__1::reverse_iterator<unsigned char *>, unsigned char, void>", scope: !255, file: !255, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!255 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!256 = distinct !DILocation(line: 990, column: 20, scope: !257, inlinedAt: !258)
!257 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !123, file: !123, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!258 = distinct !DILocation(line: 1455, column: 3, scope: !202, inlinedAt: !203)
!259 = !DILocation(line: 41, column: 5, scope: !242, inlinedAt: !244)
!260 = !DILocation(line: 42, column: 19, scope: !242, inlinedAt: !244)
!261 = !{!262, !264, !266, !268}
!262 = distinct !{!262, !263, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPhEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_: argument 0"}
!263 = distinct !{!263, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPhEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_"}
!264 = distinct !{!264, !265, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPhEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_: argument 0"}
!265 = distinct !{!265, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPhEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_"}
!266 = distinct !{!266, !267, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPhEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_: argument 0"}
!267 = distinct !{!267, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPhEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_"}
!268 = distinct !{!268, !269, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPhEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_: argument 0"}
!269 = distinct !{!269, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPhEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_"}
!270 = !DILocation(line: 42, column: 17, scope: !242, inlinedAt: !244)
!271 = distinct !{!271, !259, !272, !53, !273, !274}
!272 = !DILocation(line: 45, column: 5, scope: !242, inlinedAt: !244)
!273 = !{!"llvm.loop.isvectorized", i32 1}
!274 = !{!"llvm.loop.unroll.runtime.disable"}
!275 = distinct !{!275, !259, !272, !53, !273, !274}
!276 = !DILocation(line: 132, column: 13, scope: !277, inlinedAt: !278)
!277 = distinct !DISubprogram(name: "operator*", scope: !240, file: !240, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!278 = distinct !DILocation(line: 119, column: 22, scope: !279, inlinedAt: !281)
!279 = distinct !DISubprogram(name: "__iter_move<std::__1::reverse_iterator<unsigned char *> &, 0>", scope: !280, file: !280, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!280 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iterator_operations.h", directory: "")
!281 = distinct !DILocation(line: 42, column: 19, scope: !242, inlinedAt: !244)
!282 = !DILocation(line: 132, column: 13, scope: !277, inlinedAt: !283)
!283 = distinct !DILocation(line: 42, column: 7, scope: !242, inlinedAt: !244)
!284 = distinct !{!284, !285}
!285 = !{!"llvm.loop.unroll.disable"}
!286 = distinct !{!286, !259, !272, !53, !273}
!287 = !DILocation(line: 42, column: 11, scope: !288, inlinedAt: !290)
!288 = distinct !DISubprogram(name: "swap<unsigned char *>", scope: !289, file: !289, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!289 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!290 = distinct !DILocation(line: 993, column: 3, scope: !257, inlinedAt: !258)
!291 = !DILocation(line: 0, scope: !242, inlinedAt: !244)
!292 = !DILocation(line: 43, column: 7, scope: !288, inlinedAt: !290)
!293 = !DILocation(line: 43, column: 7, scope: !288, inlinedAt: !294)
!294 = distinct !DILocation(line: 994, column: 3, scope: !257, inlinedAt: !258)
!295 = !DILocation(line: 43, column: 7, scope: !288, inlinedAt: !296)
!296 = distinct !DILocation(line: 995, column: 3, scope: !257, inlinedAt: !258)
!297 = !DILocation(line: 354, column: 7, scope: !298, inlinedAt: !299)
!298 = distinct !DISubprogram(name: "~__split_buffer", scope: !218, file: !218, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!299 = distinct !DILocation(line: 1457, column: 1, scope: !202, inlinedAt: !203)
!300 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !301)
!301 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !302)
!302 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !303)
!303 = distinct !DILocation(line: 139, column: 7, scope: !304, inlinedAt: !305)
!304 = distinct !DISubprogram(name: "deallocate", scope: !100, file: !100, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!305 = distinct !DILocation(line: 289, column: 9, scope: !306, inlinedAt: !307)
!306 = distinct !DISubprogram(name: "deallocate", scope: !103, file: !103, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!307 = distinct !DILocation(line: 355, column: 5, scope: !298, inlinedAt: !299)
!308 = !DILocation(line: 355, column: 5, scope: !298, inlinedAt: !299)
!309 = !DILocation(line: 0, scope: !186, inlinedAt: !187)
!310 = !DILocation(line: 1481, column: 16, scope: !186, inlinedAt: !187)
!311 = !DILocation(line: 54, column: 9, scope: !120)
!312 = !DILocation(line: 53, column: 5, scope: !313, inlinedAt: !314)
!313 = distinct !DISubprogram(name: "operator++", scope: !155, file: !155, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!314 = distinct !DILocation(line: 45, column: 17, scope: !120)
!315 = distinct !{!315, !316, !317}
!316 = !DILocation(line: 45, column: 5, scope: !120)
!317 = !DILocation(line: 55, column: 5, scope: !120)
!318 = !DILocation(line: 57, column: 1, scope: !120)
!319 = distinct !DISubprogram(name: "round_trip", scope: !1, file: !1, line: 59, type: !9, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!320 = !DILocation(line: 60, column: 5, scope: !319)
!321 = !DILocation(line: 634, column: 36, scope: !322, inlinedAt: !323)
!322 = distinct !DISubprogram(name: "data", scope: !123, file: !123, line: 633, type: !9, scopeLine: 633, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!323 = distinct !DILocation(line: 60, column: 42, scope: !319)
!324 = !DILocation(line: 595, column: 41, scope: !122, inlinedAt: !325)
!325 = distinct !DILocation(line: 60, column: 55, scope: !319)
!326 = !DILocation(line: 595, column: 48, scope: !122, inlinedAt: !325)
!327 = !DILocation(line: 60, column: 23, scope: !319)
!328 = !DILocation(line: 61, column: 5, scope: !319)
!329 = !DILocation(line: 727, column: 11, scope: !330, inlinedAt: !331)
!330 = distinct !DISubprogram(name: "vector", scope: !123, file: !123, line: 415, type: !9, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!331 = distinct !DILocation(line: 61, column: 26, scope: !319)
!332 = !DILocation(line: 62, column: 10, scope: !319)
!333 = !DILocation(line: 489, column: 18, scope: !334, inlinedAt: !335)
!334 = distinct !DISubprogram(name: "operator()", scope: !123, file: !123, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!335 = distinct !DILocation(line: 501, column: 67, scope: !336, inlinedAt: !337)
!336 = distinct !DISubprogram(name: "~vector", scope: !123, file: !123, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!337 = distinct !DILocation(line: 64, column: 1, scope: !319)
!338 = !DILocation(line: 62, column: 9, scope: !319)
!339 = !DILocation(line: 64, column: 1, scope: !319)
!340 = !DILocation(line: 489, column: 18, scope: !334, inlinedAt: !341)
!341 = distinct !DILocation(line: 501, column: 67, scope: !336, inlinedAt: !342)
!342 = distinct !DILocation(line: 64, column: 1, scope: !319)
!343 = !DILocation(line: 489, column: 27, scope: !334, inlinedAt: !341)
!344 = !DILocation(line: 489, column: 11, scope: !334, inlinedAt: !341)
!345 = !DILocation(line: 924, column: 38, scope: !134, inlinedAt: !346)
!346 = distinct !DILocation(line: 920, column: 5, scope: !136, inlinedAt: !347)
!347 = distinct !DILocation(line: 490, column: 16, scope: !334, inlinedAt: !341)
!348 = !DILocation(line: 927, column: 18, scope: !134, inlinedAt: !346)
!349 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !350)
!350 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !351)
!351 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !352)
!352 = distinct !DILocation(line: 139, column: 7, scope: !304, inlinedAt: !353)
!353 = distinct !DILocation(line: 289, column: 9, scope: !306, inlinedAt: !354)
!354 = distinct !DILocation(line: 492, column: 9, scope: !334, inlinedAt: !341)
!355 = !DILocation(line: 493, column: 7, scope: !334, inlinedAt: !341)
!356 = !DILocation(line: 1773, column: 29, scope: !82, inlinedAt: !357)
!357 = distinct !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !358)
!358 = distinct !DILocation(line: 64, column: 1, scope: !319)
!359 = !DILocation(line: 1773, column: 12, scope: !82, inlinedAt: !357)
!360 = !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !358)
!361 = !DILocation(line: 1868, column: 29, scope: !89, inlinedAt: !362)
!362 = distinct !DILocation(line: 1105, column: 45, scope: !84, inlinedAt: !358)
!363 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !364)
!364 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !365)
!365 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !366)
!366 = distinct !DILocation(line: 139, column: 7, scope: !99, inlinedAt: !367)
!367 = distinct !DILocation(line: 289, column: 9, scope: !102, inlinedAt: !368)
!368 = distinct !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !358)
!369 = !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !358)
!370 = !DILocation(line: 595, column: 41, scope: !122, inlinedAt: !371)
!371 = distinct !DILocation(line: 2862, column: 64, scope: !372, inlinedAt: !373)
!372 = distinct !DISubprogram(name: "operator==<unsigned char, std::__1::allocator<unsigned char> >", scope: !123, file: !123, line: 2861, type: !9, scopeLine: 2861, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!373 = distinct !DILocation(line: 63, column: 16, scope: !319)
!374 = !DILocation(line: 595, column: 48, scope: !122, inlinedAt: !371)
!375 = !DILocation(line: 595, column: 41, scope: !122, inlinedAt: !376)
!376 = distinct !DILocation(line: 2863, column: 22, scope: !372, inlinedAt: !373)
!377 = !DILocation(line: 595, column: 56, scope: !122, inlinedAt: !376)
!378 = !DILocation(line: 595, column: 48, scope: !122, inlinedAt: !376)
!379 = !DILocation(line: 2863, column: 15, scope: !372, inlinedAt: !373)
!380 = !DILocation(line: 2863, column: 29, scope: !372, inlinedAt: !373)
!381 = !DILocation(line: 111, column: 12, scope: !382, inlinedAt: !384)
!382 = distinct !DISubprogram(name: "__constexpr_memcmp_equal<unsigned char, unsigned char>", scope: !383, file: !383, line: 90, type: !9, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!383 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!384 = distinct !DILocation(line: 55, column: 10, scope: !385, inlinedAt: !387)
!385 = distinct !DISubprogram(name: "__equal_iter_impl<const unsigned char, const unsigned char, std::__1::__equal_to, 0>", scope: !386, file: !386, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!386 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/equal.h", directory: "")
!387 = distinct !DILocation(line: 61, column: 10, scope: !388, inlinedAt: !389)
!388 = distinct !DISubprogram(name: "equal<std::__1::__wrap_iter<const unsigned char *>, std::__1::__wrap_iter<const unsigned char *>, std::__1::__equal_to>", scope: !386, file: !386, line: 60, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!389 = distinct !DILocation(line: 68, column: 10, scope: !390, inlinedAt: !391)
!390 = distinct !DISubprogram(name: "equal<std::__1::__wrap_iter<const unsigned char *>, std::__1::__wrap_iter<const unsigned char *> >", scope: !386, file: !386, line: 67, type: !9, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!391 = distinct !DILocation(line: 2863, column: 32, scope: !372, inlinedAt: !373)
!392 = !DILocation(line: 111, column: 66, scope: !382, inlinedAt: !384)
!393 = !DILocation(line: 0, scope: !319)
!394 = !DILocation(line: 489, column: 27, scope: !334, inlinedAt: !335)
!395 = !DILocation(line: 489, column: 11, scope: !334, inlinedAt: !335)
!396 = !DILocation(line: 924, column: 38, scope: !134, inlinedAt: !397)
!397 = distinct !DILocation(line: 920, column: 5, scope: !136, inlinedAt: !398)
!398 = distinct !DILocation(line: 490, column: 16, scope: !334, inlinedAt: !335)
!399 = !DILocation(line: 927, column: 18, scope: !134, inlinedAt: !397)
!400 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !401)
!401 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !402)
!402 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !403)
!403 = distinct !DILocation(line: 139, column: 7, scope: !304, inlinedAt: !404)
!404 = distinct !DILocation(line: 289, column: 9, scope: !306, inlinedAt: !405)
!405 = distinct !DILocation(line: 492, column: 9, scope: !334, inlinedAt: !335)
!406 = !DILocation(line: 493, column: 7, scope: !334, inlinedAt: !335)
!407 = !DILocation(line: 1773, column: 29, scope: !82, inlinedAt: !408)
!408 = distinct !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !409)
!409 = distinct !DILocation(line: 64, column: 1, scope: !319)
!410 = !DILocation(line: 1773, column: 12, scope: !82, inlinedAt: !408)
!411 = !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !409)
!412 = !DILocation(line: 1868, column: 29, scope: !89, inlinedAt: !413)
!413 = distinct !DILocation(line: 1105, column: 45, scope: !84, inlinedAt: !409)
!414 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !415)
!415 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !416)
!416 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !417)
!417 = distinct !DILocation(line: 139, column: 7, scope: !99, inlinedAt: !418)
!418 = distinct !DILocation(line: 289, column: 9, scope: !102, inlinedAt: !419)
!419 = distinct !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !409)
!420 = !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !409)
!421 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 66, type: !9, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!422 = !DILocation(line: 68, column: 5, scope: !421)
!423 = !DILocation(line: 68, column: 21, scope: !421)
!424 = !DILocation(line: 1773, column: 29, scope: !82, inlinedAt: !425)
!425 = distinct !DILocation(line: 1883, column: 12, scope: !141, inlinedAt: !426)
!426 = distinct !DILocation(line: 1597, column: 30, scope: !427, inlinedAt: !428)
!427 = distinct !DISubprogram(name: "data", scope: !18, file: !18, line: 1596, type: !9, scopeLine: 1596, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!428 = distinct !DILocation(line: 1595, column: 106, scope: !429, inlinedAt: !430)
!429 = distinct !DISubprogram(name: "c_str", scope: !18, file: !18, line: 1595, type: !9, scopeLine: 1595, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!430 = distinct !DILocation(line: 69, column: 27, scope: !421)
!431 = !DILocation(line: 1773, column: 12, scope: !82, inlinedAt: !425)
!432 = !DILocation(line: 1883, column: 12, scope: !141, inlinedAt: !426)
!433 = !DILocation(line: 69, column: 5, scope: !421)
!434 = !DILocation(line: 71, column: 5, scope: !421)
!435 = !DILocation(line: 76, column: 5, scope: !421)
!436 = !DILocation(line: 1773, column: 29, scope: !82, inlinedAt: !437)
!437 = distinct !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !438)
!438 = distinct !DILocation(line: 78, column: 1, scope: !421)
!439 = !DILocation(line: 1773, column: 12, scope: !82, inlinedAt: !437)
!440 = !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !438)
!441 = !DILocation(line: 1868, column: 29, scope: !89, inlinedAt: !442)
!442 = distinct !DILocation(line: 1105, column: 45, scope: !84, inlinedAt: !438)
!443 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !444)
!444 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !445)
!445 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !446)
!446 = distinct !DILocation(line: 139, column: 7, scope: !99, inlinedAt: !447)
!447 = distinct !DILocation(line: 289, column: 9, scope: !102, inlinedAt: !448)
!448 = distinct !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !438)
!449 = !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !438)
!450 = !DILocation(line: 78, column: 1, scope: !421)
!451 = !DILocation(line: 72, column: 9, scope: !421)
!452 = !DILocation(line: 1120, column: 11, scope: !453, inlinedAt: !454)
!453 = distinct !DISubprogram(name: "vector", scope: !123, file: !123, line: 1118, type: !9, scopeLine: 1118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!454 = distinct !DILocation(line: 72, column: 30, scope: !421)
!455 = !DILocation(line: 727, column: 11, scope: !453, inlinedAt: !454)
!456 = !DILocation(line: 1120, column: 7, scope: !453, inlinedAt: !454)
!457 = !DILocation(line: 271, column: 10, scope: !222, inlinedAt: !458)
!458 = distinct !DILocation(line: 295, column: 10, scope: !224, inlinedAt: !459)
!459 = distinct !DILocation(line: 125, column: 32, scope: !226, inlinedAt: !460)
!460 = distinct !DILocation(line: 55, column: 19, scope: !228, inlinedAt: !461)
!461 = distinct !DILocation(line: 741, column: 25, scope: !462, inlinedAt: !463)
!462 = distinct !DISubprogram(name: "__vallocate", scope: !123, file: !123, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!463 = distinct !DILocation(line: 1121, column: 5, scope: !453, inlinedAt: !454)
!464 = !DILocation(line: 1125, column: 1, scope: !453, inlinedAt: !454)
!465 = !DILocation(line: 742, column: 23, scope: !462, inlinedAt: !463)
!466 = !DILocation(line: 744, column: 34, scope: !462, inlinedAt: !463)
!467 = !DILocation(line: 744, column: 23, scope: !462, inlinedAt: !463)
!468 = !DILocation(line: 173, column: 5, scope: !469, inlinedAt: !470)
!469 = distinct !DISubprogram(name: "construct<unsigned char>", scope: !100, file: !100, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!470 = distinct !DILocation(line: 296, column: 9, scope: !471, inlinedAt: !472)
!471 = distinct !DISubprogram(name: "construct<unsigned char, void>", scope: !103, file: !103, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!472 = distinct !DILocation(line: 1057, column: 5, scope: !473, inlinedAt: !474)
!473 = distinct !DISubprogram(name: "__construct_at_end", scope: !123, file: !123, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!474 = distinct !DILocation(line: 1122, column: 5, scope: !453, inlinedAt: !454)
!475 = !DILocation(line: 882, column: 19, scope: !476, inlinedAt: !477)
!476 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !123, file: !123, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!477 = distinct !DILocation(line: 1059, column: 1, scope: !473, inlinedAt: !474)
!478 = !DILocation(line: 73, column: 9, scope: !421)
!479 = !DILocation(line: 73, column: 37, scope: !421)
!480 = !DILocation(line: 73, column: 61, scope: !421)
!481 = !DILocation(line: 73, column: 66, scope: !421)
!482 = !DILocation(line: 73, column: 58, scope: !421)
!483 = !DILocation(line: 1394, column: 10, scope: !484, inlinedAt: !485)
!484 = distinct !DISubprogram(name: "operator[]", scope: !123, file: !123, line: 1392, type: !9, scopeLine: 1392, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!485 = distinct !DILocation(line: 73, column: 42, scope: !421)
!486 = !DILocation(line: 73, column: 47, scope: !421)
!487 = distinct !{!487, !478, !488, !53, !273, !274}
!488 = !DILocation(line: 73, column: 71, scope: !421)
!489 = !DILocation(line: 74, column: 15, scope: !421)
!490 = !DILocation(line: 73, column: 30, scope: !421)
!491 = distinct !{!491, !478, !488, !53, !274, !273}
!492 = !DILocation(line: 74, column: 12, scope: !421)
!493 = !DILocation(line: 489, column: 27, scope: !334, inlinedAt: !494)
!494 = distinct !DILocation(line: 501, column: 67, scope: !336, inlinedAt: !495)
!495 = distinct !DILocation(line: 75, column: 5, scope: !421)
!496 = !DILocation(line: 489, column: 11, scope: !334, inlinedAt: !494)
!497 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !498)
!498 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !499)
!499 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !500)
!500 = distinct !DILocation(line: 139, column: 7, scope: !304, inlinedAt: !501)
!501 = distinct !DILocation(line: 289, column: 9, scope: !306, inlinedAt: !502)
!502 = distinct !DILocation(line: 492, column: 9, scope: !334, inlinedAt: !494)
!503 = !DILocation(line: 493, column: 7, scope: !334, inlinedAt: !494)
!504 = !DILocation(line: 75, column: 5, scope: !421)
!505 = !DILocation(line: 71, column: 36, scope: !421)
!506 = !DILocation(line: 71, column: 30, scope: !421)
!507 = distinct !{!507, !434, !504, !53}
!508 = !DILocation(line: 489, column: 27, scope: !334, inlinedAt: !509)
!509 = distinct !DILocation(line: 501, column: 67, scope: !336, inlinedAt: !510)
!510 = distinct !DILocation(line: 75, column: 5, scope: !421)
!511 = !DILocation(line: 489, column: 11, scope: !334, inlinedAt: !509)
!512 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !513)
!513 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !514)
!514 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !515)
!515 = distinct !DILocation(line: 139, column: 7, scope: !304, inlinedAt: !516)
!516 = distinct !DILocation(line: 289, column: 9, scope: !306, inlinedAt: !517)
!517 = distinct !DILocation(line: 492, column: 9, scope: !334, inlinedAt: !509)
!518 = !DILocation(line: 493, column: 7, scope: !334, inlinedAt: !509)
!519 = !DILocation(line: 1773, column: 29, scope: !82, inlinedAt: !520)
!520 = distinct !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !521)
!521 = distinct !DILocation(line: 78, column: 1, scope: !421)
!522 = !DILocation(line: 1773, column: 12, scope: !82, inlinedAt: !520)
!523 = !DILocation(line: 1104, column: 9, scope: !84, inlinedAt: !521)
!524 = !DILocation(line: 1868, column: 29, scope: !89, inlinedAt: !525)
!525 = distinct !DILocation(line: 1105, column: 45, scope: !84, inlinedAt: !521)
!526 = !DILocation(line: 280, column: 3, scope: !92, inlinedAt: !527)
!527 = distinct !DILocation(line: 302, column: 10, scope: !95, inlinedAt: !528)
!528 = distinct !DILocation(line: 317, column: 12, scope: !97, inlinedAt: !529)
!529 = distinct !DILocation(line: 139, column: 7, scope: !99, inlinedAt: !530)
!530 = distinct !DILocation(line: 289, column: 9, scope: !102, inlinedAt: !531)
!531 = distinct !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !521)
!532 = !DILocation(line: 1105, column: 7, scope: !84, inlinedAt: !521)
!533 = distinct !DISubprogram(name: "__throw_length_error", scope: !123, file: !123, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!534 = !DILocation(line: 940, column: 78, scope: !533)
!535 = distinct !DISubprogram(name: "__throw_length_error", scope: !536, file: !536, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!536 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!537 = !DILocation(line: 241, column: 3, scope: !535)
!538 = !DILocation(line: 241, column: 9, scope: !535)
!539 = !DILocation(line: 245, column: 1, scope: !535)
!540 = distinct !DISubprogram(name: "length_error", scope: !536, file: !536, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!541 = !DILocation(line: 152, column: 66, scope: !540)
!542 = !DILocation(line: 152, column: 83, scope: !540)
!543 = !{!544, !544, i64 0}
!544 = !{!"vtable pointer", !29, i64 0}
!545 = !DILocation(line: 152, column: 84, scope: !540)
