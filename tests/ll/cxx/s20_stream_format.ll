; ModuleID = 's20_stream_format.cpp'
source_filename = "s20_stream_format.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::basic_ostream" = type { ptr, %"class.std::__1::basic_ios.base" }
%"class.std::__1::basic_ios.base" = type <{ %"class.std::__1::ios_base", ptr, i32 }>
%"class.std::__1::ios_base" = type { ptr, i32, i64, i64, i32, i32, ptr, ptr, ptr, ptr, i64, i64, ptr, i64, i64, ptr, i64, i64 }
%"class.std::__1::locale::id" = type <{ %"struct.std::__1::once_flag", i32, [4 x i8] }>
%"struct.std::__1::once_flag" = type { i64 }
%"class.std::__1::basic_string" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { %"struct.std::__1::basic_string<char>::__rep" }
%"struct.std::__1::basic_string<char>::__rep" = type { %union.anon }
%union.anon = type { %"struct.std::__1::basic_string<char>::__long" }
%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.0, i64, ptr }
%struct.anon.0 = type { i64 }
%"class.std::__1::basic_ostringstream" = type { %"class.std::__1::basic_ostream.base", %"class.std::__1::basic_stringbuf", %"class.std::__1::basic_ios.base" }
%"class.std::__1::basic_ostream.base" = type { ptr }
%"class.std::__1::basic_stringbuf" = type <{ %"class.std::__1::basic_streambuf", %"class.std::__1::basic_string", ptr, i32, [4 x i8] }>
%"class.std::__1::basic_streambuf" = type { ptr, %"class.std::__1::locale", ptr, ptr, ptr, ptr, ptr, ptr }
%"class.std::__1::locale" = type { ptr }
%"class.std::__1::basic_ios" = type <{ %"class.std::__1::ios_base", ptr, i32, [4 x i8] }>
%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair.2" }
%"class.std::__1::__compressed_pair.2" = type { %"struct.std::__1::__compressed_pair_elem.3" }
%"struct.std::__1::__compressed_pair_elem.3" = type { ptr }
%"class.std::__1::basic_istringstream" = type { %"class.std::__1::basic_istream.base", %"class.std::__1::basic_stringbuf", %"class.std::__1::basic_ios.base" }
%"class.std::__1::basic_istream.base" = type { ptr, i64 }
%"class.std::__1::basic_istream" = type { ptr, i64, %"class.std::__1::basic_ios.base" }
%"class.std::__1::vector.8" = type { ptr, ptr, %"class.std::__1::__compressed_pair.9" }
%"class.std::__1::__compressed_pair.9" = type { %"struct.std::__1::__compressed_pair_elem.10" }
%"struct.std::__1::__compressed_pair_elem.10" = type { ptr }
%"class.std::__1::basic_stringstream" = type { %"class.std::__1::basic_iostream.base", %"class.std::__1::basic_stringbuf", %"class.std::__1::basic_ios.base" }
%"class.std::__1::basic_iostream.base" = type { %"class.std::__1::basic_istream.base", %"class.std::__1::basic_ostream.base" }
%"class.std::__1::basic_istream<char>::sentry" = type { i8 }
%"struct.std::__1::basic_string<char>::__short" = type { %struct.anon, [0 x i8], [23 x i8] }
%struct.anon = type { i8 }
%"class.std::__1::basic_ostream<char>::sentry" = type { i8, ptr }
%"struct.std::__1::__split_buffer" = type { ptr, ptr, ptr, %"class.std::__1::__compressed_pair.16" }
%"class.std::__1::__compressed_pair.16" = type { %"struct.std::__1::__compressed_pair_elem.10", %"struct.std::__1::__compressed_pair_elem.17" }
%"struct.std::__1::__compressed_pair_elem.17" = type { ptr }

$_ZNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev = comdat any

$_ZNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ne180100ERKNS_12basic_stringIcS2_S4_EEj = comdat any

$_ZNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev = comdat any

$_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ne180100ERKNS_12basic_stringIcS2_S4_EEj = comdat any

$_ZNSt3__17getlineB8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_ = comdat any

$_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev = comdat any

$_ZNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEED2B8ne180100Ev = comdat any

$__clang_call_terminate = comdat any

$_ZNSt3__124__put_character_sequenceB8ne180100IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m = comdat any

$_ZNSt3__116__pad_and_outputB8ne180100IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_ = comdat any

$_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

$_ZSt28__throw_bad_array_new_lengthB8ne180100v = comdat any

$_ZNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE15__init_buf_ptrsB8ne180100Ev = comdat any

$_ZNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE21__push_back_slow_pathIRKS6_EEPS6_OT_ = comdat any

$_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm = comdat any

$_ZNSt3__114__split_bufferINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS6_EEED2Ev = comdat any

$_ZNKSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE20__throw_length_errorB8ne180100Ev = comdat any

@.str = private unnamed_addr constant [4 x i8] c" | \00", align 1
@.str.1 = private unnamed_addr constant [3 x i8] c"0x\00", align 1
@_ZNSt3__14coutE = external global %"class.std::__1::basic_ostream", align 8
@_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE = external unnamed_addr constant { [5 x ptr], [5 x ptr] }, align 8
@_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE = external unnamed_addr constant [4 x ptr], align 8
@_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE = external unnamed_addr constant { [16 x ptr] }, align 8
@_ZTVNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE = external unnamed_addr constant { [5 x ptr], [5 x ptr] }, align 8
@_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE = external unnamed_addr constant [4 x ptr], align 8
@_ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE = external unnamed_addr constant { [5 x ptr], [5 x ptr], [5 x ptr] }, align 8
@_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE = external unnamed_addr constant [10 x ptr], align 8
@.str.2 = private unnamed_addr constant [13 x i8] c"basic_string\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTISt20bad_array_new_length = external constant ptr
@_ZNSt3__15ctypeIcE2idE = external global %"class.std::__1::locale::id", align 8
@.str.3 = private unnamed_addr constant [7 x i8] c"vector\00", align 1

; Function Attrs: mustprogress uwtable
define dso_local void @_Z9fmt_tableRKNSt3__16vectorIdNS_9allocatorIdEEEE(ptr dead_on_unwind noalias writable sret(%"class.std::__1::basic_string") align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !8 {
  %3 = alloca i8, align 1
  %4 = alloca %"class.std::__1::basic_ostringstream", align 8
  call void @llvm.lifetime.start.p0(i64 264, ptr nonnull %4) #16, !dbg !11
  %5 = getelementptr inbounds i8, ptr %4, i64 112, !dbg !12
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !12, !tbaa !16
  %6 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, !dbg !19
  %7 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1), align 8, !dbg !20
  store ptr %7, ptr %4, align 8, !dbg !20, !tbaa !16
  %8 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 2), align 8, !dbg !20
  %9 = getelementptr i8, ptr %7, i64 -24, !dbg !20
  %10 = load i64, ptr %9, align 8, !dbg !20
  %11 = getelementptr inbounds i8, ptr %4, i64 %10, !dbg !20
  store ptr %8, ptr %11, align 8, !dbg !20, !tbaa !16
  %12 = load ptr, ptr %4, align 8, !dbg !24, !tbaa !16
  %13 = getelementptr i8, ptr %12, i64 -24, !dbg !24
  %14 = load i64, ptr %13, align 8, !dbg !24
  %15 = getelementptr inbounds i8, ptr %4, i64 %14, !dbg !24
  invoke void @_ZNSt3__18ios_base4initEPv(ptr noundef nonnull align 8 dereferenceable(136) %15, ptr noundef nonnull %6)
          to label %16 unwind label %19, !dbg !25

16:                                               ; preds = %2
  %17 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 1, !dbg !29
  store ptr null, ptr %17, align 8, !dbg !30, !tbaa !31
  %18 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 2, !dbg !38
  store i32 -1, ptr %18, align 8, !dbg !39, !tbaa !40
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 3), ptr %4, align 8, !dbg !12, !tbaa !16
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !12, !tbaa !16
  invoke void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEEC2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6)
          to label %27 unwind label %21, !dbg !41

19:                                               ; preds = %2
  %20 = landingpad { ptr, i32 }
          cleanup, !dbg !44
  br label %25, !dbg !44

21:                                               ; preds = %16
  %22 = landingpad { ptr, i32 }
          cleanup, !dbg !44
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !44
  br label %25, !dbg !44

23:                                               ; preds = %91, %25
  %24 = phi { ptr, i32 } [ %26, %25 ], [ %92, %91 ]
  resume { ptr, i32 } %24, !dbg !45

25:                                               ; preds = %21, %19
  %26 = phi { ptr, i32 } [ %22, %21 ], [ %20, %19 ]
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %5) #16, !dbg !44
  br label %23

27:                                               ; preds = %16
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !46, !tbaa !16
  %28 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 1, !dbg !41
  %29 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 3, !dbg !47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %28, i8 0, i64 32, i1 false), !dbg !48
  store i32 16, ptr %29, align 8, !dbg !47, !tbaa !49
  %30 = getelementptr inbounds %"class.std::__1::vector", ptr %1, i64 0, i32 1
  %31 = getelementptr inbounds %"class.std::__1::ios_base", ptr %4, i64 0, i32 3, !dbg !57
  %32 = load ptr, ptr %30, align 8, !dbg !58, !tbaa !62
  %33 = load ptr, ptr %1, align 8, !dbg !66, !tbaa !67
  %34 = icmp eq ptr %32, %33, !dbg !68
  br i1 %34, label %35, label %36, !dbg !69

35:                                               ; preds = %63, %27
  invoke void @_ZNKSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE3strEv(ptr dead_on_unwind writable sret(%"class.std::__1::basic_string") align 8 %0, ptr noundef nonnull align 8 dereferenceable(100) %6)
          to label %76 unwind label %89, !dbg !70

36:                                               ; preds = %27, %63
  %37 = phi i64 [ %64, %63 ], [ 0, %27 ]
  %38 = load ptr, ptr %4, align 8, !dbg !73, !tbaa !16
  %39 = getelementptr i8, ptr %38, i64 -24, !dbg !73
  %40 = load i64, ptr %39, align 8, !dbg !73
  %41 = getelementptr i8, ptr %31, i64 %40, !dbg !77
  store i64 4, ptr %41, align 8, !dbg !80, !tbaa !81
  %42 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEm(ptr noundef nonnull align 8 dereferenceable(8) %4, i64 noundef %37)
          to label %43 unwind label %72, !dbg !82

43:                                               ; preds = %36
  %44 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__124__put_character_sequenceB8ne180100IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m(ptr noundef nonnull align 8 dereferenceable(8) %42, ptr noundef nonnull @.str, i64 noundef 3)
          to label %45 unwind label %72, !dbg !83

45:                                               ; preds = %43
  %46 = load ptr, ptr %44, align 8, !dbg !86, !tbaa !16
  %47 = getelementptr i8, ptr %46, i64 -24, !dbg !86
  %48 = load i64, ptr %47, align 8, !dbg !86
  %49 = getelementptr inbounds i8, ptr %44, i64 %48, !dbg !86
  %50 = getelementptr inbounds %"class.std::__1::ios_base", ptr %49, i64 0, i32 1, !dbg !89
  %51 = load i32, ptr %50, align 8, !dbg !89, !tbaa !94
  %52 = and i32 %51, -261, !dbg !95
  %53 = or disjoint i32 %52, 4, !dbg !98
  store i32 %53, ptr %50, align 8, !dbg !98, !tbaa !94
  %54 = load i64, ptr %47, align 8, !dbg !99
  %55 = getelementptr inbounds i8, ptr %44, i64 %54, !dbg !99
  %56 = getelementptr inbounds %"class.std::__1::ios_base", ptr %55, i64 0, i32 2, !dbg !102
  store i64 3, ptr %56, align 8, !dbg !105, !tbaa !106
  %57 = load ptr, ptr %1, align 8, !dbg !107, !tbaa !67
  %58 = getelementptr inbounds double, ptr %57, i64 %37, !dbg !110
  %59 = load double, ptr %58, align 8, !dbg !111, !tbaa !112
  %60 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd(ptr noundef nonnull align 8 dereferenceable(8) %44, double noundef %59)
          to label %61 unwind label %74, !dbg !114

61:                                               ; preds = %45
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %3)
  store i8 10, ptr %3, align 1, !tbaa !115
  %62 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__124__put_character_sequenceB8ne180100IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m(ptr noundef nonnull align 8 dereferenceable(8) %60, ptr noundef nonnull %3, i64 noundef 1)
          to label %63 unwind label %74, !dbg !116

63:                                               ; preds = %61
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %3), !dbg !119
  %64 = add nuw i64 %37, 1, !dbg !120
  %65 = load ptr, ptr %30, align 8, !dbg !58, !tbaa !62
  %66 = load ptr, ptr %1, align 8, !dbg !66, !tbaa !67
  %67 = ptrtoint ptr %65 to i64, !dbg !121
  %68 = ptrtoint ptr %66 to i64, !dbg !121
  %69 = sub i64 %67, %68, !dbg !121
  %70 = ashr exact i64 %69, 3, !dbg !121
  %71 = icmp ult i64 %64, %70, !dbg !68
  br i1 %71, label %36, label %35, !dbg !69, !llvm.loop !122

72:                                               ; preds = %43, %36
  %73 = landingpad { ptr, i32 }
          cleanup, !dbg !125
  br label %91, !dbg !125

74:                                               ; preds = %61, %45
  %75 = landingpad { ptr, i32 }
          cleanup, !dbg !125
  br label %91, !dbg !126

76:                                               ; preds = %35
  %77 = load ptr, ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !127
  store ptr %77, ptr %4, align 8, !dbg !127, !tbaa !16
  %78 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 3), align 8, !dbg !127
  %79 = getelementptr i8, ptr %77, i64 -24, !dbg !127
  %80 = load i64, ptr %79, align 8, !dbg !127
  %81 = getelementptr inbounds i8, ptr %4, i64 %80, !dbg !127
  store ptr %78, ptr %81, align 8, !dbg !127, !tbaa !16
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !132, !tbaa !16
  %82 = load i8, ptr %28, align 8, !dbg !135
  %83 = and i8 %82, 1, !dbg !135
  %84 = icmp eq i8 %83, 0, !dbg !141
  br i1 %84, label %88, label %85, !dbg !142

85:                                               ; preds = %76
  %86 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !143
  %87 = load ptr, ptr %86, align 8, !dbg !143, !tbaa !115
  call void @_ZdlPv(ptr noundef %87) #17, !dbg !146
  br label %88, !dbg !160

88:                                               ; preds = %76, %85
  call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6) #16, !dbg !132
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !127
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %5) #16, !dbg !161
  call void @llvm.lifetime.end.p0(i64 264, ptr nonnull %4) #16, !dbg !125
  ret void, !dbg !125

89:                                               ; preds = %35
  %90 = landingpad { ptr, i32 }
          cleanup, !dbg !125
  br label %91, !dbg !125

91:                                               ; preds = %72, %74, %89
  %92 = phi { ptr, i32 } [ %90, %89 ], [ %75, %74 ], [ %73, %72 ]
  call void @_ZNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(112) %4) #16, !dbg !125
  call void @llvm.lifetime.end.p0(i64 264, ptr nonnull %4) #16, !dbg !125
  br label %23
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare i32 @__gxx_personality_v0(...)

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEm(ptr noundef nonnull align 8 dereferenceable(8), i64 noundef) local_unnamed_addr #2

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd(ptr noundef nonnull align 8 dereferenceable(8), double noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) unnamed_addr #3 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !130 {
  %2 = load ptr, ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !162
  store ptr %2, ptr %0, align 8, !dbg !162, !tbaa !16
  %3 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 3), align 8, !dbg !162
  %4 = getelementptr i8, ptr %2, i64 -24, !dbg !162
  %5 = load i64, ptr %4, align 8, !dbg !162
  %6 = getelementptr inbounds i8, ptr %0, i64 %5, !dbg !162
  store ptr %3, ptr %6, align 8, !dbg !162, !tbaa !16
  %7 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %0, i64 0, i32 1, !dbg !162
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %7, align 8, !dbg !164, !tbaa !16
  %8 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %0, i64 0, i32 1, i32 1, !dbg !164
  %9 = load i8, ptr %8, align 8, !dbg !166
  %10 = and i8 %9, 1, !dbg !166
  %11 = icmp eq i8 %10, 0, !dbg !169
  br i1 %11, label %15, label %12, !dbg !170

12:                                               ; preds = %1
  %13 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %0, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !171
  %14 = load ptr, ptr %13, align 8, !dbg !171, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %14) #17, !dbg !173
  br label %15, !dbg !179

15:                                               ; preds = %1, %12
  tail call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %7) #16, !dbg !164
  tail call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !162
  %16 = getelementptr inbounds i8, ptr %0, i64 112, !dbg !180
  tail call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %16) #16, !dbg !180
  ret void, !dbg !180
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z7fmt_hexj(ptr dead_on_unwind noalias writable sret(%"class.std::__1::basic_string") align 8 %0, i32 noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !181 {
  %3 = alloca %"class.std::__1::locale", align 8
  %4 = alloca %"class.std::__1::basic_ostringstream", align 8
  call void @llvm.lifetime.start.p0(i64 264, ptr nonnull %4) #16, !dbg !182
  %5 = getelementptr inbounds i8, ptr %4, i64 112, !dbg !183
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !183, !tbaa !16
  %6 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, !dbg !185
  %7 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1), align 8, !dbg !186
  store ptr %7, ptr %4, align 8, !dbg !186, !tbaa !16
  %8 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 2), align 8, !dbg !186
  %9 = getelementptr i8, ptr %7, i64 -24, !dbg !186
  %10 = load i64, ptr %9, align 8, !dbg !186
  %11 = getelementptr inbounds i8, ptr %4, i64 %10, !dbg !186
  store ptr %8, ptr %11, align 8, !dbg !186, !tbaa !16
  %12 = load ptr, ptr %4, align 8, !dbg !188, !tbaa !16
  %13 = getelementptr i8, ptr %12, i64 -24, !dbg !188
  %14 = load i64, ptr %13, align 8, !dbg !188
  %15 = getelementptr inbounds i8, ptr %4, i64 %14, !dbg !188
  invoke void @_ZNSt3__18ios_base4initEPv(ptr noundef nonnull align 8 dereferenceable(136) %15, ptr noundef nonnull %6)
          to label %16 unwind label %19, !dbg !189

16:                                               ; preds = %2
  %17 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 1, !dbg !191
  store ptr null, ptr %17, align 8, !dbg !192, !tbaa !31
  %18 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 2, !dbg !193
  store i32 -1, ptr %18, align 8, !dbg !194, !tbaa !40
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 3), ptr %4, align 8, !dbg !183, !tbaa !16
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !183, !tbaa !16
  invoke void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEEC2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6)
          to label %27 unwind label %21, !dbg !195

19:                                               ; preds = %2
  %20 = landingpad { ptr, i32 }
          cleanup, !dbg !197
  br label %25, !dbg !197

21:                                               ; preds = %16
  %22 = landingpad { ptr, i32 }
          cleanup, !dbg !197
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !197
  br label %25, !dbg !197

23:                                               ; preds = %90, %25
  %24 = phi { ptr, i32 } [ %26, %25 ], [ %91, %90 ]
  resume { ptr, i32 } %24, !dbg !198

25:                                               ; preds = %21, %19
  %26 = phi { ptr, i32 } [ %22, %21 ], [ %20, %19 ]
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %5) #16, !dbg !197
  br label %23

27:                                               ; preds = %16
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !199, !tbaa !16
  %28 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 1, !dbg !195
  %29 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 3, !dbg !200
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %28, i8 0, i64 32, i1 false), !dbg !201
  store i32 16, ptr %29, align 8, !dbg !200, !tbaa !49
  %30 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__124__put_character_sequenceB8ne180100IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull @.str.1, i64 noundef 2)
          to label %31 unwind label %84, !dbg !202

31:                                               ; preds = %27
  %32 = load ptr, ptr %30, align 8, !dbg !204, !tbaa !16
  %33 = getelementptr i8, ptr %32, i64 -24, !dbg !204
  %34 = load i64, ptr %33, align 8, !dbg !204
  %35 = getelementptr inbounds i8, ptr %30, i64 %34, !dbg !204
  %36 = getelementptr inbounds %"class.std::__1::ios_base", ptr %35, i64 0, i32 1, !dbg !206
  %37 = load i32, ptr %36, align 8, !dbg !206, !tbaa !94
  %38 = and i32 %37, -75, !dbg !210
  %39 = or disjoint i32 %38, 8, !dbg !212
  store i32 %39, ptr %36, align 8, !dbg !212, !tbaa !94
  %40 = load i64, ptr %33, align 8, !dbg !213
  %41 = getelementptr inbounds i8, ptr %30, i64 %40, !dbg !213
  %42 = getelementptr inbounds %"class.std::__1::ios_base", ptr %41, i64 0, i32 1, !dbg !215
  %43 = load i32, ptr %42, align 8, !dbg !215, !tbaa !94
  %44 = or i32 %43, 16384, !dbg !220
  store i32 %44, ptr %42, align 8, !dbg !220, !tbaa !94
  %45 = load i64, ptr %33, align 8, !dbg !221
  %46 = getelementptr inbounds i8, ptr %30, i64 %45, !dbg !221
  %47 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %46, i64 0, i32 2, !dbg !224
  %48 = load i32, ptr %47, align 8, !dbg !224, !tbaa !40
  %49 = icmp eq i32 %48, -1, !dbg !227
  br i1 %49, label %50, label %63, !dbg !231

50:                                               ; preds = %31
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #16, !dbg !232
  invoke void @_ZNKSt3__18ios_base6getlocEv(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::locale") align 8 %3, ptr noundef nonnull align 8 dereferenceable(136) %46)
          to label %51 unwind label %86, !dbg !232

51:                                               ; preds = %50
  %52 = invoke noundef nonnull align 8 dereferenceable(25) ptr @_ZNKSt3__16locale9use_facetERNS0_2idE(ptr noundef nonnull align 8 dereferenceable(8) %3, ptr noundef nonnull align 8 dereferenceable(12) @_ZNSt3__15ctypeIcE2idE)
          to label %53 unwind label %58, !dbg !235

53:                                               ; preds = %51
  %54 = load ptr, ptr %52, align 8, !dbg !239, !tbaa !16
  %55 = getelementptr inbounds ptr, ptr %54, i64 7, !dbg !239
  %56 = load ptr, ptr %55, align 8, !dbg !239
  %57 = invoke noundef signext i8 %56(ptr noundef nonnull align 8 dereferenceable(25) %52, i8 noundef signext 32)
          to label %60 unwind label %58, !dbg !239

58:                                               ; preds = %53, %51
  %59 = landingpad { ptr, i32 }
          cleanup, !dbg !242
  call void @_ZNSt3__16localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %3) #16, !dbg !243
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #16, !dbg !243
  br label %90

60:                                               ; preds = %53
  call void @_ZNSt3__16localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %3) #16, !dbg !243
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #16, !dbg !243
  %61 = sext i8 %57 to i32, !dbg !244
  store i32 %61, ptr %47, align 8, !dbg !245, !tbaa !40
  %62 = load ptr, ptr %30, align 8, !dbg !246, !tbaa !16
  br label %63, !dbg !248

63:                                               ; preds = %60, %31
  %64 = phi ptr [ %62, %60 ], [ %32, %31 ], !dbg !246
  store i32 48, ptr %47, align 8, !dbg !249, !tbaa !40
  %65 = getelementptr i8, ptr %64, i64 -24, !dbg !246
  %66 = load i64, ptr %65, align 8, !dbg !246
  %67 = getelementptr inbounds i8, ptr %30, i64 %66, !dbg !246
  %68 = getelementptr inbounds %"class.std::__1::ios_base", ptr %67, i64 0, i32 3, !dbg !250
  store i64 8, ptr %68, align 8, !dbg !252, !tbaa !81
  %69 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj(ptr noundef nonnull align 8 dereferenceable(8) %30, i32 noundef %1)
          to label %70 unwind label %88, !dbg !253

70:                                               ; preds = %63
  invoke void @_ZNKSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE3strEv(ptr dead_on_unwind writable sret(%"class.std::__1::basic_string") align 8 %0, ptr noundef nonnull align 8 dereferenceable(100) %6)
          to label %71 unwind label %84, !dbg !254

71:                                               ; preds = %70
  %72 = load ptr, ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !256
  store ptr %72, ptr %4, align 8, !dbg !256, !tbaa !16
  %73 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 3), align 8, !dbg !256
  %74 = getelementptr i8, ptr %72, i64 -24, !dbg !256
  %75 = load i64, ptr %74, align 8, !dbg !256
  %76 = getelementptr inbounds i8, ptr %4, i64 %75, !dbg !256
  store ptr %73, ptr %76, align 8, !dbg !256, !tbaa !16
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !259, !tbaa !16
  %77 = load i8, ptr %28, align 8, !dbg !261
  %78 = and i8 %77, 1, !dbg !261
  %79 = icmp eq i8 %78, 0, !dbg !264
  br i1 %79, label %83, label %80, !dbg !265

80:                                               ; preds = %71
  %81 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !266
  %82 = load ptr, ptr %81, align 8, !dbg !266, !tbaa !115
  call void @_ZdlPv(ptr noundef %82) #17, !dbg !268
  br label %83, !dbg !274

83:                                               ; preds = %71, %80
  call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6) #16, !dbg !259
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !256
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %5) #16, !dbg !275
  call void @llvm.lifetime.end.p0(i64 264, ptr nonnull %4) #16, !dbg !276
  ret void, !dbg !276

84:                                               ; preds = %70, %27
  %85 = landingpad { ptr, i32 }
          cleanup, !dbg !276
  br label %90, !dbg !276

86:                                               ; preds = %50
  %87 = landingpad { ptr, i32 }
          cleanup, !dbg !276
  br label %90, !dbg !276

88:                                               ; preds = %63
  %89 = landingpad { ptr, i32 }
          cleanup, !dbg !276
  br label %90, !dbg !277

90:                                               ; preds = %88, %58, %86, %84
  %91 = phi { ptr, i32 } [ %85, %84 ], [ %89, %88 ], [ %87, %86 ], [ %59, %58 ]
  call void @_ZNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(112) %4) #16, !dbg !276
  call void @llvm.lifetime.end.p0(i64 264, ptr nonnull %4) #16, !dbg !276
  br label %23
}

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj(ptr noundef nonnull align 8 dereferenceable(8), i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z14fmt_parse_intsRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !278 {
  %2 = alloca %"class.std::__1::basic_istringstream", align 8
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 272, ptr nonnull %2) #16, !dbg !279
  call void @_ZNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ne180100ERKNS_12basic_stringIcS2_S4_EEj(ptr noundef nonnull align 8 dereferenceable(120) %2, ptr noundef nonnull align 8 dereferenceable(24) %0, i32 noundef 8), !dbg !280
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #16, !dbg !281
  br label %4, !dbg !282

4:                                                ; preds = %16, %1
  %5 = phi i32 [ 0, %1 ], [ %18, %16 ], !dbg !283
  %6 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEErsERi(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(4) %3)
          to label %7 unwind label %19, !dbg !284

7:                                                ; preds = %4
  %8 = load ptr, ptr %6, align 8, !dbg !285, !tbaa !16
  %9 = getelementptr i8, ptr %8, i64 -24, !dbg !285
  %10 = load i64, ptr %9, align 8, !dbg !285
  %11 = getelementptr inbounds i8, ptr %6, i64 %10, !dbg !285
  %12 = getelementptr inbounds %"class.std::__1::ios_base", ptr %11, i64 0, i32 4, !dbg !286
  %13 = load i32, ptr %12, align 8, !dbg !286, !tbaa !293
  %14 = and i32 %13, 5, !dbg !294
  %15 = icmp eq i32 %14, 0, !dbg !295
  br i1 %15, label %16, label %21, !dbg !282

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !296, !tbaa !297
  %18 = add nsw i32 %17, %5, !dbg !298
  br label %4, !dbg !282, !llvm.loop !299

19:                                               ; preds = %4
  %20 = landingpad { ptr, i32 }
          cleanup, !dbg !300
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #16, !dbg !300
  call void @_ZNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(120) %2) #16, !dbg !300
  call void @llvm.lifetime.end.p0(i64 272, ptr nonnull %2) #16, !dbg !300
  resume { ptr, i32 } %20, !dbg !300

21:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #16, !dbg !300
  %22 = load ptr, ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !301
  store ptr %22, ptr %2, align 8, !dbg !301, !tbaa !16
  %23 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 3), align 8, !dbg !301
  %24 = getelementptr i8, ptr %22, i64 -24, !dbg !301
  %25 = load i64, ptr %24, align 8, !dbg !301
  %26 = getelementptr inbounds i8, ptr %2, i64 %25, !dbg !301
  store ptr %23, ptr %26, align 8, !dbg !301, !tbaa !16
  %27 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %2, i64 0, i32 1, !dbg !301
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %27, align 8, !dbg !306, !tbaa !16
  %28 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %2, i64 0, i32 1, i32 1, !dbg !306
  %29 = load i8, ptr %28, align 8, !dbg !308
  %30 = and i8 %29, 1, !dbg !308
  %31 = icmp eq i8 %30, 0, !dbg !311
  br i1 %31, label %35, label %32, !dbg !312

32:                                               ; preds = %21
  %33 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %2, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !313
  %34 = load ptr, ptr %33, align 8, !dbg !313, !tbaa !115
  call void @_ZdlPv(ptr noundef %34) #17, !dbg !315
  br label %35, !dbg !321

35:                                               ; preds = %21, %32
  call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %27) #16, !dbg !306
  call void @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !301
  %36 = getelementptr inbounds i8, ptr %2, i64 120, !dbg !322
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %36) #16, !dbg !322
  call void @llvm.lifetime.end.p0(i64 272, ptr nonnull %2) #16, !dbg !300
  ret i32 %5, !dbg !300
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ne180100ERKNS_12basic_stringIcS2_S4_EEj(ptr noundef nonnull align 8 dereferenceable(120) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i32 noundef %2) unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !323 {
  %4 = getelementptr inbounds i8, ptr %0, i64 120, !dbg !324
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %4, align 8, !dbg !324, !tbaa !16
  %5 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %0, i64 0, i32 1, !dbg !325
  %6 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1), align 8, !dbg !326
  store ptr %6, ptr %0, align 8, !dbg !326, !tbaa !16
  %7 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 2), align 8, !dbg !326
  %8 = getelementptr i8, ptr %6, i64 -24, !dbg !326
  %9 = load i64, ptr %8, align 8, !dbg !326
  %10 = getelementptr inbounds i8, ptr %0, i64 %9, !dbg !326
  store ptr %7, ptr %10, align 8, !dbg !326, !tbaa !16
  %11 = getelementptr inbounds %"class.std::__1::basic_istream", ptr %0, i64 0, i32 1, !dbg !330
  store i64 0, ptr %11, align 8, !dbg !330, !tbaa !331
  %12 = load ptr, ptr %0, align 8, !dbg !333, !tbaa !16
  %13 = getelementptr i8, ptr %12, i64 -24, !dbg !333
  %14 = load i64, ptr %13, align 8, !dbg !333
  %15 = getelementptr inbounds i8, ptr %0, i64 %14, !dbg !333
  invoke void @_ZNSt3__18ios_base4initEPv(ptr noundef nonnull align 8 dereferenceable(136) %15, ptr noundef nonnull %5)
          to label %16 unwind label %35, !dbg !334

16:                                               ; preds = %3
  %17 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 1, !dbg !336
  store ptr null, ptr %17, align 8, !dbg !337, !tbaa !31
  %18 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 2, !dbg !338
  store i32 -1, ptr %18, align 8, !dbg !339, !tbaa !40
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 3), ptr %0, align 8, !dbg !324, !tbaa !16
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %4, align 8, !dbg !324, !tbaa !16
  invoke void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEEC2Ev(ptr noundef nonnull align 8 dereferenceable(64) %5)
          to label %19 unwind label %37, !dbg !340

19:                                               ; preds = %16
  %20 = or i32 %2, 8, !dbg !343
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %5, align 8, !dbg !344, !tbaa !16
  %21 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %0, i64 0, i32 1, i32 1, !dbg !345
  %22 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %0, i64 0, i32 1, i32 3, !dbg !346
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %21, i8 0, i64 32, i1 false), !dbg !347
  store i32 %20, ptr %22, align 8, !dbg !346, !tbaa !49
  %23 = invoke noundef nonnull align 8 dereferenceable(24) ptr @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEaSERKS5_(ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) %1)
          to label %24 unwind label %25, !dbg !348

24:                                               ; preds = %19
  invoke void @_ZNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE15__init_buf_ptrsB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(100) %5)
          to label %34 unwind label %25, !dbg !351

25:                                               ; preds = %24, %19
  %26 = landingpad { ptr, i32 }
          cleanup, !dbg !352
  %27 = load i8, ptr %21, align 8, !dbg !353
  %28 = and i8 %27, 1, !dbg !353
  %29 = icmp eq i8 %28, 0, !dbg !356
  br i1 %29, label %33, label %30, !dbg !357

30:                                               ; preds = %25
  %31 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %0, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !358
  %32 = load ptr, ptr %31, align 8, !dbg !358, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %32) #17, !dbg !360
  br label %33, !dbg !366

33:                                               ; preds = %30, %25
  tail call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %5) #16, !dbg !352
  br label %39

34:                                               ; preds = %24
  ret void, !dbg !367

35:                                               ; preds = %3
  %36 = landingpad { ptr, i32 }
          cleanup, !dbg !367
  br label %41, !dbg !367

37:                                               ; preds = %16
  %38 = landingpad { ptr, i32 }
          cleanup, !dbg !367
  br label %39, !dbg !367

39:                                               ; preds = %33, %37
  %40 = phi { ptr, i32 } [ %38, %37 ], [ %26, %33 ]
  tail call void @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !367
  br label %41, !dbg !367

41:                                               ; preds = %39, %35
  %42 = phi { ptr, i32 } [ %40, %39 ], [ %36, %35 ]
  tail call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %4) #16, !dbg !367
  resume { ptr, i32 } %42, !dbg !367
}

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEErsERi(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 4 dereferenceable(4)) local_unnamed_addr #2

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(120) %0) unnamed_addr #3 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !304 {
  %2 = load ptr, ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !368
  store ptr %2, ptr %0, align 8, !dbg !368, !tbaa !16
  %3 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 3), align 8, !dbg !368
  %4 = getelementptr i8, ptr %2, i64 -24, !dbg !368
  %5 = load i64, ptr %4, align 8, !dbg !368
  %6 = getelementptr inbounds i8, ptr %0, i64 %5, !dbg !368
  store ptr %3, ptr %6, align 8, !dbg !368, !tbaa !16
  %7 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %0, i64 0, i32 1, !dbg !368
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %7, align 8, !dbg !370, !tbaa !16
  %8 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %0, i64 0, i32 1, i32 1, !dbg !370
  %9 = load i8, ptr %8, align 8, !dbg !372
  %10 = and i8 %9, 1, !dbg !372
  %11 = icmp eq i8 %10, 0, !dbg !375
  br i1 %11, label %15, label %12, !dbg !376

12:                                               ; preds = %1
  %13 = getelementptr inbounds %"class.std::__1::basic_istringstream", ptr %0, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !377
  %14 = load ptr, ptr %13, align 8, !dbg !377, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %14) #17, !dbg !379
  br label %15, !dbg !385

15:                                               ; preds = %1, %12
  tail call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %7) #16, !dbg !370
  tail call void @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !368
  %16 = getelementptr inbounds i8, ptr %0, i64 120, !dbg !386
  tail call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %16) #16, !dbg !386
  ret void, !dbg !386
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z9fmt_splitRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEc(ptr dead_on_unwind noalias writable sret(%"class.std::__1::vector.8") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i8 noundef signext %2) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !387 {
  %4 = alloca %"class.std::__1::basic_stringstream", align 8
  %5 = alloca %"class.std::__1::basic_string", align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false), !dbg !388
  call void @llvm.lifetime.start.p0(i64 280, ptr nonnull %4) #16, !dbg !391
  invoke void @_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ne180100ERKNS_12basic_stringIcS2_S4_EEj(ptr noundef nonnull align 8 dereferenceable(128) %4, ptr noundef nonnull align 8 dereferenceable(24) %1, i32 noundef 24)
          to label %6 unwind label %42, !dbg !392

6:                                                ; preds = %3
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #16, !dbg !393
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false), !dbg !394
  %7 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 1
  %8 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 2
  %9 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %5, i64 0, i32 2
  %10 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %5, i64 0, i32 1
  br label %11, !dbg !402

11:                                               ; preds = %40, %6
  %12 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt3__17getlineB8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(24) %5, i8 noundef signext %2)
          to label %13 unwind label %44, !dbg !403

13:                                               ; preds = %11
  %14 = load ptr, ptr %12, align 8, !dbg !403, !tbaa !16
  %15 = getelementptr i8, ptr %14, i64 -24, !dbg !403
  %16 = load i64, ptr %15, align 8, !dbg !403
  %17 = getelementptr inbounds i8, ptr %12, i64 %16, !dbg !403
  %18 = getelementptr inbounds %"class.std::__1::ios_base", ptr %17, i64 0, i32 4, !dbg !404
  %19 = load i32, ptr %18, align 8, !dbg !404, !tbaa !293
  %20 = and i32 %19, 5, !dbg !408
  %21 = icmp eq i32 %20, 0, !dbg !409
  br i1 %21, label %22, label %54, !dbg !402

22:                                               ; preds = %13
  %23 = load ptr, ptr %7, align 8, !dbg !410, !tbaa !413
  %24 = load ptr, ptr %8, align 8, !dbg !417, !tbaa !418
  %25 = icmp ult ptr %23, %24, !dbg !419
  br i1 %25, label %26, label %38, !dbg !420

26:                                               ; preds = %22
  %27 = load i8, ptr %5, align 8, !dbg !421
  %28 = and i8 %27, 1, !dbg !421
  %29 = icmp eq i8 %28, 0, !dbg !431
  br i1 %29, label %30, label %31, !dbg !432

30:                                               ; preds = %26
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %23, ptr noundef nonnull align 8 dereferenceable(24) %5, i64 24, i1 false), !dbg !433, !tbaa.struct !434
  br label %36, !dbg !436

31:                                               ; preds = %26
  %32 = load ptr, ptr %9, align 8, !dbg !437, !tbaa !115
  %33 = load i64, ptr %10, align 8, !dbg !440, !tbaa !115
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm(ptr noundef nonnull align 8 dereferenceable(24) %23, ptr noundef %32, i64 noundef %33)
          to label %36 unwind label %34, !dbg !443

34:                                               ; preds = %31
  %35 = landingpad { ptr, i32 }
          cleanup, !dbg !444
  store ptr %23, ptr %7, align 8, !dbg !445, !tbaa !413
  br label %46

36:                                               ; preds = %31, %30
  %37 = getelementptr inbounds %"class.std::__1::basic_string", ptr %23, i64 1, !dbg !448
  br label %40, !dbg !449

38:                                               ; preds = %22
  %39 = invoke noundef ptr @_ZNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE21__push_back_slow_pathIRKS6_EEPS6_OT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %5)
          to label %40 unwind label %44, !dbg !450

40:                                               ; preds = %38, %36
  %41 = phi ptr [ %37, %36 ], [ %39, %38 ], !dbg !451
  store ptr %41, ptr %7, align 8, !dbg !452, !tbaa !413
  br label %11, !dbg !453

42:                                               ; preds = %3
  %43 = landingpad { ptr, i32 }
          cleanup, !dbg !454
  br label %78, !dbg !454

44:                                               ; preds = %38, %11
  %45 = landingpad { ptr, i32 }
          cleanup, !dbg !454
  br label %46, !dbg !454

46:                                               ; preds = %34, %44
  %47 = phi { ptr, i32 } [ %45, %44 ], [ %35, %34 ]
  %48 = load i8, ptr %5, align 8, !dbg !455
  %49 = and i8 %48, 1, !dbg !455
  %50 = icmp eq i8 %49, 0, !dbg !458
  br i1 %50, label %53, label %51, !dbg !459

51:                                               ; preds = %46
  %52 = load ptr, ptr %9, align 8, !dbg !460, !tbaa !115
  call void @_ZdlPv(ptr noundef %52) #17, !dbg !462
  br label %53, !dbg !468

53:                                               ; preds = %46, %51
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #16, !dbg !454
  call void @_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(128) %4) #16, !dbg !454
  br label %78, !dbg !454

54:                                               ; preds = %13
  %55 = load i8, ptr %5, align 8, !dbg !469
  %56 = and i8 %55, 1, !dbg !469
  %57 = icmp eq i8 %56, 0, !dbg !472
  br i1 %57, label %60, label %58, !dbg !473

58:                                               ; preds = %54
  %59 = load ptr, ptr %9, align 8, !dbg !474, !tbaa !115
  call void @_ZdlPv(ptr noundef %59) #17, !dbg !476
  br label %60, !dbg !482

60:                                               ; preds = %54, %58
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #16, !dbg !454
  %61 = load ptr, ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !483
  store ptr %61, ptr %4, align 8, !dbg !483, !tbaa !16
  %62 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 8), align 8, !dbg !483
  %63 = getelementptr i8, ptr %61, i64 -24, !dbg !483
  %64 = load i64, ptr %63, align 8, !dbg !483
  %65 = getelementptr inbounds i8, ptr %4, i64 %64, !dbg !483
  store ptr %62, ptr %65, align 8, !dbg !483, !tbaa !16
  %66 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 9), align 8, !dbg !483
  %67 = getelementptr inbounds i8, ptr %4, i64 16, !dbg !483
  store ptr %66, ptr %67, align 8, !dbg !483, !tbaa !16
  %68 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %4, i64 0, i32 1, !dbg !483
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %68, align 8, !dbg !488, !tbaa !16
  %69 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %4, i64 0, i32 1, i32 1, !dbg !488
  %70 = load i8, ptr %69, align 8, !dbg !490
  %71 = and i8 %70, 1, !dbg !490
  %72 = icmp eq i8 %71, 0, !dbg !493
  br i1 %72, label %76, label %73, !dbg !494

73:                                               ; preds = %60
  %74 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %4, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !495
  %75 = load ptr, ptr %74, align 8, !dbg !495, !tbaa !115
  call void @_ZdlPv(ptr noundef %75) #17, !dbg !497
  br label %76, !dbg !503

76:                                               ; preds = %60, %73
  call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %68) #16, !dbg !488
  call void @_ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !483
  %77 = getelementptr inbounds i8, ptr %4, i64 128, !dbg !504
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %77) #16, !dbg !504
  call void @llvm.lifetime.end.p0(i64 280, ptr nonnull %4) #16, !dbg !454
  ret void, !dbg !454

78:                                               ; preds = %53, %42
  %79 = phi { ptr, i32 } [ %47, %53 ], [ %43, %42 ]
  call void @llvm.lifetime.end.p0(i64 280, ptr nonnull %4) #16, !dbg !454
  call void @_ZNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #16, !dbg !454
  resume { ptr, i32 } %79, !dbg !454
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ne180100ERKNS_12basic_stringIcS2_S4_EEj(ptr noundef nonnull align 8 dereferenceable(128) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i32 noundef %2) unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !505 {
  %4 = getelementptr inbounds i8, ptr %0, i64 128, !dbg !506
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 2, i64 3), ptr %4, align 8, !dbg !506, !tbaa !16
  %5 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !506
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !506, !tbaa !16
  %6 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %0, i64 0, i32 1, !dbg !507
  %7 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 2), align 8, !dbg !508
  store ptr %7, ptr %0, align 8, !dbg !508, !tbaa !16
  %8 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 3), align 8, !dbg !508
  %9 = getelementptr i8, ptr %7, i64 -24, !dbg !508
  %10 = load i64, ptr %9, align 8, !dbg !508
  %11 = getelementptr inbounds i8, ptr %0, i64 %10, !dbg !508
  store ptr %8, ptr %11, align 8, !dbg !508, !tbaa !16
  %12 = getelementptr inbounds %"class.std::__1::basic_istream", ptr %0, i64 0, i32 1, !dbg !512
  store i64 0, ptr %12, align 8, !dbg !512, !tbaa !331
  %13 = load ptr, ptr %0, align 8, !dbg !513, !tbaa !16
  %14 = getelementptr i8, ptr %13, i64 -24, !dbg !513
  %15 = load i64, ptr %14, align 8, !dbg !513
  %16 = getelementptr inbounds i8, ptr %0, i64 %15, !dbg !513
  invoke void @_ZNSt3__18ios_base4initEPv(ptr noundef nonnull align 8 dereferenceable(136) %16, ptr noundef nonnull %6)
          to label %17 unwind label %45, !dbg !514

17:                                               ; preds = %3
  %18 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %16, i64 0, i32 1, !dbg !516
  store ptr null, ptr %18, align 8, !dbg !517, !tbaa !31
  %19 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %16, i64 0, i32 2, !dbg !518
  store i32 -1, ptr %19, align 8, !dbg !519, !tbaa !40
  %20 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 4), align 8, !dbg !520
  store ptr %20, ptr %5, align 8, !dbg !520, !tbaa !16
  %21 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 5), align 8, !dbg !520
  %22 = getelementptr i8, ptr %20, i64 -24, !dbg !520
  %23 = load i64, ptr %22, align 8, !dbg !520
  %24 = getelementptr inbounds i8, ptr %5, i64 %23, !dbg !520
  store ptr %21, ptr %24, align 8, !dbg !520, !tbaa !16
  %25 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1), align 8, !dbg !523
  store ptr %25, ptr %0, align 8, !dbg !523, !tbaa !16
  %26 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 6), align 8, !dbg !523
  %27 = getelementptr i8, ptr %25, i64 -24, !dbg !523
  %28 = load i64, ptr %27, align 8, !dbg !523
  %29 = getelementptr inbounds i8, ptr %0, i64 %28, !dbg !523
  store ptr %26, ptr %29, align 8, !dbg !523, !tbaa !16
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 3), ptr %0, align 8, !dbg !506, !tbaa !16
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 2, i64 3), ptr %4, align 8, !dbg !506, !tbaa !16
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !506, !tbaa !16
  invoke void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEEC2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6)
          to label %30 unwind label %47, !dbg !524

30:                                               ; preds = %17
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !526, !tbaa !16
  %31 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %0, i64 0, i32 1, i32 1, !dbg !527
  %32 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %0, i64 0, i32 1, i32 3, !dbg !528
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %31, i8 0, i64 32, i1 false), !dbg !529
  store i32 %2, ptr %32, align 8, !dbg !528, !tbaa !49
  %33 = invoke noundef nonnull align 8 dereferenceable(24) ptr @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEaSERKS5_(ptr noundef nonnull align 8 dereferenceable(24) %31, ptr noundef nonnull align 8 dereferenceable(24) %1)
          to label %34 unwind label %35, !dbg !530

34:                                               ; preds = %30
  invoke void @_ZNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE15__init_buf_ptrsB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(100) %6)
          to label %44 unwind label %35, !dbg !532

35:                                               ; preds = %34, %30
  %36 = landingpad { ptr, i32 }
          cleanup, !dbg !533
  %37 = load i8, ptr %31, align 8, !dbg !534
  %38 = and i8 %37, 1, !dbg !534
  %39 = icmp eq i8 %38, 0, !dbg !537
  br i1 %39, label %43, label %40, !dbg !538

40:                                               ; preds = %35
  %41 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %0, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !539
  %42 = load ptr, ptr %41, align 8, !dbg !539, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %42) #17, !dbg !541
  br label %43, !dbg !547

43:                                               ; preds = %40, %35
  tail call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6) #16, !dbg !533
  br label %49

44:                                               ; preds = %34
  ret void, !dbg !548

45:                                               ; preds = %3
  %46 = landingpad { ptr, i32 }
          cleanup, !dbg !548
  br label %51, !dbg !548

47:                                               ; preds = %17
  %48 = landingpad { ptr, i32 }
          cleanup, !dbg !548
  br label %49, !dbg !548

49:                                               ; preds = %43, %47
  %50 = phi { ptr, i32 } [ %48, %47 ], [ %36, %43 ]
  tail call void @_ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !548
  br label %51, !dbg !548

51:                                               ; preds = %49, %45
  %52 = phi { ptr, i32 } [ %50, %49 ], [ %46, %45 ]
  tail call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %4) #16, !dbg !548
  resume { ptr, i32 } %52, !dbg !548
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt3__17getlineB8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i8 noundef signext %2) local_unnamed_addr #0 comdat personality ptr @__gxx_personality_v0 !dbg !549 {
  %4 = alloca %"class.std::__1::basic_istream<char>::sentry", align 1
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %4) #16, !dbg !550
  call void @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEE6sentryC1ERS3_b(ptr noundef nonnull align 1 dereferenceable(1) %4, ptr noundef nonnull align 8 dereferenceable(16) %0, i1 noundef zeroext true), !dbg !551
  %5 = load i8, ptr %4, align 1, !dbg !552, !tbaa !555, !range !558, !noundef !10
  %6 = icmp eq i8 %5, 0, !dbg !552
  br i1 %6, label %94, label %7, !dbg !559

7:                                                ; preds = %3
  %8 = load i8, ptr %1, align 8, !dbg !560
  %9 = and i8 %8, 1, !dbg !560
  %10 = icmp eq i8 %9, 0, !dbg !566
  br i1 %10, label %15, label %11, !dbg !568

11:                                               ; preds = %7
  %12 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1, !dbg !569
  %13 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2, !dbg !570
  %14 = load ptr, ptr %13, align 8, !dbg !570, !tbaa !115
  store i8 0, ptr %14, align 1, !dbg !572, !tbaa !115
  store i64 0, ptr %12, align 8, !dbg !575, !tbaa !115
  br label %17, !dbg !578

15:                                               ; preds = %7
  %16 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2, !dbg !579
  store i8 0, ptr %16, align 1, !dbg !582, !tbaa !115
  store i8 0, ptr %1, align 8, !dbg !584
  br label %17

17:                                               ; preds = %11, %15
  %18 = getelementptr %"class.std::__1::ios_base", ptr %0, i64 0, i32 6, !dbg !587
  %19 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1
  br label %20, !dbg !587

20:                                               ; preds = %51, %17
  %21 = phi i64 [ 0, %17 ], [ %47, %51 ], !dbg !588
  %22 = load ptr, ptr %0, align 8, !dbg !589, !tbaa !16
  %23 = getelementptr i8, ptr %22, i64 -24, !dbg !589
  %24 = load i64, ptr %23, align 8, !dbg !589
  %25 = getelementptr i8, ptr %18, i64 %24, !dbg !590
  %26 = load ptr, ptr %25, align 8, !dbg !590, !tbaa !595
  %27 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %26, i64 0, i32 3, !dbg !596
  %28 = load ptr, ptr %27, align 8, !dbg !596, !tbaa !600
  %29 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %26, i64 0, i32 4, !dbg !601
  %30 = load ptr, ptr %29, align 8, !dbg !601, !tbaa !602
  %31 = icmp eq ptr %28, %30, !dbg !603
  br i1 %31, label %32, label %37, !dbg !596

32:                                               ; preds = %20
  %33 = load ptr, ptr %26, align 8, !dbg !604, !tbaa !16
  %34 = getelementptr inbounds ptr, ptr %33, i64 10, !dbg !604
  %35 = load ptr, ptr %34, align 8, !dbg !604
  %36 = invoke noundef i32 %35(ptr noundef nonnull align 8 dereferenceable(64) %26)
          to label %41 unwind label %43, !dbg !604

37:                                               ; preds = %20
  %38 = getelementptr inbounds i8, ptr %28, i64 1, !dbg !605
  store ptr %38, ptr %27, align 8, !dbg !605, !tbaa !600
  %39 = load i8, ptr %28, align 1, !dbg !606, !tbaa !115
  %40 = zext i8 %39 to i32, !dbg !607
  br label %45, !dbg !610

41:                                               ; preds = %32
  %42 = icmp eq i32 %36, -1, !dbg !611
  br i1 %42, label %78, label %45, !dbg !610

43:                                               ; preds = %32
  %44 = landingpad { ptr, i32 }
          catch ptr null, !dbg !613
  br label %60, !dbg !613

45:                                               ; preds = %37, %41
  %46 = phi i32 [ %40, %37 ], [ %36, %41 ]
  %47 = add i64 %21, 1, !dbg !614
  %48 = trunc i32 %46 to i8, !dbg !615
  %49 = icmp eq i8 %48, %2, !dbg !618
  br i1 %49, label %84, label %50, !dbg !621

50:                                               ; preds = %45
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24) %1, i8 noundef signext %48)
          to label %51 unwind label %58, !dbg !622

51:                                               ; preds = %50
  %52 = load i8, ptr %1, align 8, !dbg !623
  %53 = and i8 %52, 1, !dbg !623
  %54 = icmp ne i8 %53, 0, !dbg !626
  %55 = load i64, ptr %19, align 8, !dbg !627
  %56 = icmp eq i64 %55, -9, !dbg !628
  %57 = select i1 %54, i1 %56, i1 false, !dbg !628
  br i1 %57, label %84, label %20, !dbg !629

58:                                               ; preds = %50
  %59 = landingpad { ptr, i32 }
          catch ptr null, !dbg !613
  br label %60, !dbg !630

60:                                               ; preds = %43, %58
  %61 = phi { ptr, i32 } [ %59, %58 ], [ %44, %43 ]
  %62 = extractvalue { ptr, i32 } %61, 0, !dbg !613
  %63 = call ptr @__cxa_begin_catch(ptr %62) #16, !dbg !631
  %64 = load ptr, ptr %0, align 8, !dbg !632, !tbaa !16
  %65 = getelementptr i8, ptr %64, i64 -24, !dbg !632
  %66 = load i64, ptr %65, align 8, !dbg !632
  %67 = getelementptr inbounds i8, ptr %0, i64 %66, !dbg !632
  %68 = getelementptr inbounds %"class.std::__1::ios_base", ptr %67, i64 0, i32 4, !dbg !633
  %69 = load i32, ptr %68, align 8, !dbg !633, !tbaa !293
  %70 = or i32 %69, 1, !dbg !633
  store i32 %70, ptr %68, align 8, !dbg !633, !tbaa !293
  %71 = load i64, ptr %65, align 8, !dbg !636
  %72 = getelementptr inbounds i8, ptr %0, i64 %71, !dbg !636
  %73 = getelementptr inbounds %"class.std::__1::ios_base", ptr %72, i64 0, i32 5, !dbg !637
  %74 = load i32, ptr %73, align 4, !dbg !637, !tbaa !642
  %75 = and i32 %74, 1, !dbg !643
  %76 = icmp eq i32 %75, 0, !dbg !636
  br i1 %76, label %83, label %77, !dbg !636

77:                                               ; preds = %60
  invoke void @__cxa_rethrow() #18
          to label %98 unwind label %81, !dbg !644

78:                                               ; preds = %41
  %79 = icmp eq i64 %21, 0, !dbg !645
  %80 = select i1 %79, i32 6, i32 2, !dbg !646
  br label %84, !dbg !646

81:                                               ; preds = %77
  %82 = landingpad { ptr, i32 }
          cleanup, !dbg !613
  invoke void @__cxa_end_catch()
          to label %93 unwind label %95, !dbg !647

83:                                               ; preds = %60
  call void @__cxa_end_catch(), !dbg !647
  br label %84, !dbg !647

84:                                               ; preds = %51, %45, %78, %83
  %85 = phi i32 [ 1, %83 ], [ %80, %78 ], [ 4, %51 ], [ 0, %45 ], !dbg !648
  %86 = load ptr, ptr %0, align 8, !dbg !649, !tbaa !16
  %87 = getelementptr i8, ptr %86, i64 -24, !dbg !649
  %88 = load i64, ptr %87, align 8, !dbg !649
  %89 = getelementptr inbounds i8, ptr %0, i64 %88, !dbg !649
  %90 = getelementptr inbounds %"class.std::__1::ios_base", ptr %89, i64 0, i32 4, !dbg !650
  %91 = load i32, ptr %90, align 8, !dbg !650, !tbaa !293
  %92 = or i32 %91, %85, !dbg !655
  call void @_ZNSt3__18ios_base5clearEj(ptr noundef nonnull align 8 dereferenceable(136) %89, i32 noundef %92), !dbg !656
  br label %94, !dbg !657

93:                                               ; preds = %81
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %4) #16, !dbg !613
  resume { ptr, i32 } %82, !dbg !613

94:                                               ; preds = %84, %3
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %4) #16, !dbg !613
  ret ptr %0, !dbg !658

95:                                               ; preds = %81
  %96 = landingpad { ptr, i32 }
          catch ptr null, !dbg !647
  %97 = extractvalue { ptr, i32 } %96, 0, !dbg !647
  call void @__clang_call_terminate(ptr %97) #19, !dbg !647
  unreachable, !dbg !647

98:                                               ; preds = %77
  unreachable
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(128) %0) unnamed_addr #3 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !486 {
  %2 = load ptr, ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !659
  store ptr %2, ptr %0, align 8, !dbg !659, !tbaa !16
  %3 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 8), align 8, !dbg !659
  %4 = getelementptr i8, ptr %2, i64 -24, !dbg !659
  %5 = load i64, ptr %4, align 8, !dbg !659
  %6 = getelementptr inbounds i8, ptr %0, i64 %5, !dbg !659
  store ptr %3, ptr %6, align 8, !dbg !659, !tbaa !16
  %7 = load ptr, ptr getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 9), align 8, !dbg !659
  %8 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !659
  store ptr %7, ptr %8, align 8, !dbg !659, !tbaa !16
  %9 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %0, i64 0, i32 1, !dbg !659
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %9, align 8, !dbg !661, !tbaa !16
  %10 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %0, i64 0, i32 1, i32 1, !dbg !661
  %11 = load i8, ptr %10, align 8, !dbg !663
  %12 = and i8 %11, 1, !dbg !663
  %13 = icmp eq i8 %12, 0, !dbg !666
  br i1 %13, label %17, label %14, !dbg !667

14:                                               ; preds = %1
  %15 = getelementptr inbounds %"class.std::__1::basic_stringstream", ptr %0, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !668
  %16 = load ptr, ptr %15, align 8, !dbg !668, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %16) #17, !dbg !670
  br label %17, !dbg !676

17:                                               ; preds = %1, %14
  tail call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %9) #16, !dbg !661
  tail call void @_ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull getelementptr inbounds ([10 x ptr], ptr @_ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !659
  %18 = getelementptr inbounds i8, ptr %0, i64 128, !dbg !677
  tail call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %18) #16, !dbg !677
  ret void, !dbg !677
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !678 {
  %2 = load ptr, ptr %0, align 8, !dbg !679, !tbaa !682
  %3 = icmp eq ptr %2, null, !dbg !683
  br i1 %3, label %23, label %4, !dbg !684

4:                                                ; preds = %1
  %5 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 1, !dbg !685
  %6 = load ptr, ptr %5, align 8, !dbg !685, !tbaa !413
  %7 = icmp eq ptr %6, %2, !dbg !690
  br i1 %7, label %21, label %8, !dbg !691

8:                                                ; preds = %4, %17
  %9 = phi ptr [ %10, %17 ], [ %6, %4 ]
  %10 = getelementptr inbounds %"class.std::__1::basic_string", ptr %9, i64 -1, !dbg !692
  %11 = load i8, ptr %10, align 8, !dbg !693
  %12 = and i8 %11, 1, !dbg !693
  %13 = icmp eq i8 %12, 0, !dbg !700
  br i1 %13, label %17, label %14, !dbg !701

14:                                               ; preds = %8
  %15 = getelementptr %"class.std::__1::basic_string", ptr %9, i64 -1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !702
  %16 = load ptr, ptr %15, align 8, !dbg !702, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %16) #17, !dbg !704
  br label %17, !dbg !710

17:                                               ; preds = %14, %8
  %18 = icmp eq ptr %10, %2, !dbg !690
  br i1 %18, label %19, label %8, !dbg !691

19:                                               ; preds = %17
  %20 = load ptr, ptr %0, align 8, !dbg !711, !tbaa !682
  br label %21, !dbg !712

21:                                               ; preds = %19, %4
  %22 = phi ptr [ %20, %19 ], [ %2, %4 ], !dbg !711
  store ptr %2, ptr %5, align 8, !dbg !712, !tbaa !413
  tail call void @_ZdlPv(ptr noundef %22) #17, !dbg !713
  br label %23, !dbg !721

23:                                               ; preds = %1, %21
  ret void, !dbg !722
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z9fmt_printRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEd(ptr noundef nonnull align 8 dereferenceable(24) %0, double noundef %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !723 {
  %3 = alloca %"class.std::__1::locale", align 8
  %4 = load ptr, ptr @_ZNSt3__14coutE, align 8, !dbg !724, !tbaa !16
  %5 = getelementptr i8, ptr %4, i64 -24, !dbg !724
  %6 = load i64, ptr %5, align 8, !dbg !724
  %7 = getelementptr inbounds i8, ptr @_ZNSt3__14coutE, i64 %6, !dbg !724
  %8 = getelementptr inbounds %"class.std::__1::ios_base", ptr %7, i64 0, i32 1, !dbg !726
  %9 = load i32, ptr %8, align 8, !dbg !726, !tbaa !94
  %10 = and i32 %9, -177, !dbg !730
  %11 = or disjoint i32 %10, 32, !dbg !732
  store i32 %11, ptr %8, align 8, !dbg !732, !tbaa !94
  %12 = load i64, ptr %5, align 8, !dbg !733
  %13 = getelementptr inbounds i8, ptr @_ZNSt3__14coutE, i64 %12, !dbg !733
  %14 = getelementptr inbounds %"class.std::__1::ios_base", ptr %13, i64 0, i32 3, !dbg !735
  store i64 10, ptr %14, align 8, !dbg !737, !tbaa !81
  %15 = load i8, ptr %0, align 8, !dbg !738
  %16 = and i8 %15, 1, !dbg !738
  %17 = icmp eq i8 %16, 0, !dbg !746
  %18 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2, !dbg !747
  %19 = load ptr, ptr %18, align 8, !dbg !747
  %20 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, !dbg !747
  %21 = select i1 %17, ptr %20, ptr %19, !dbg !747
  %22 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !748
  %23 = load i64, ptr %22, align 8, !dbg !748
  %24 = lshr i8 %15, 1, !dbg !748
  %25 = zext nneg i8 %24 to i64, !dbg !748
  %26 = select i1 %17, i64 %25, i64 %23, !dbg !748
  %27 = tail call noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__124__put_character_sequenceB8ne180100IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m(ptr noundef nonnull align 8 dereferenceable(8) @_ZNSt3__14coutE, ptr noundef %21, i64 noundef %26), !dbg !750
  %28 = load ptr, ptr %27, align 8, !dbg !751, !tbaa !16
  %29 = getelementptr i8, ptr %28, i64 -24, !dbg !751
  %30 = load i64, ptr %29, align 8, !dbg !751
  %31 = getelementptr inbounds i8, ptr %27, i64 %30, !dbg !751
  %32 = getelementptr inbounds %"class.std::__1::ios_base", ptr %31, i64 0, i32 1, !dbg !753
  %33 = load i32, ptr %32, align 8, !dbg !753, !tbaa !94
  %34 = and i32 %33, -177, !dbg !757
  %35 = or disjoint i32 %34, 128, !dbg !759
  store i32 %35, ptr %32, align 8, !dbg !759, !tbaa !94
  %36 = load i64, ptr %29, align 8, !dbg !760
  %37 = getelementptr inbounds i8, ptr %27, i64 %36, !dbg !760
  %38 = getelementptr inbounds %"class.std::__1::ios_base", ptr %37, i64 0, i32 1, !dbg !762
  %39 = load i32, ptr %38, align 8, !dbg !762, !tbaa !94
  %40 = and i32 %39, -261, !dbg !766
  %41 = or disjoint i32 %40, 256, !dbg !768
  store i32 %41, ptr %38, align 8, !dbg !768, !tbaa !94
  %42 = load i64, ptr %29, align 8, !dbg !769
  %43 = getelementptr inbounds i8, ptr %27, i64 %42, !dbg !769
  %44 = getelementptr inbounds %"class.std::__1::ios_base", ptr %43, i64 0, i32 2, !dbg !771
  store i64 2, ptr %44, align 8, !dbg !773, !tbaa !106
  %45 = tail call noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd(ptr noundef nonnull align 8 dereferenceable(8) %27, double noundef %1), !dbg !774
  %46 = load ptr, ptr %45, align 8, !dbg !775, !tbaa !16
  %47 = getelementptr i8, ptr %46, i64 -24, !dbg !775
  %48 = load i64, ptr %47, align 8, !dbg !775
  %49 = getelementptr inbounds i8, ptr %45, i64 %48, !dbg !775
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #16, !dbg !780
  call void @_ZNKSt3__18ios_base6getlocEv(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::locale") align 8 %3, ptr noundef nonnull align 8 dereferenceable(136) %49), !dbg !780
  %50 = invoke noundef nonnull align 8 dereferenceable(25) ptr @_ZNKSt3__16locale9use_facetERNS0_2idE(ptr noundef nonnull align 8 dereferenceable(8) %3, ptr noundef nonnull align 8 dereferenceable(12) @_ZNSt3__15ctypeIcE2idE)
          to label %51 unwind label %56, !dbg !782

51:                                               ; preds = %2
  %52 = load ptr, ptr %50, align 8, !dbg !784, !tbaa !16
  %53 = getelementptr inbounds ptr, ptr %52, i64 7, !dbg !784
  %54 = load ptr, ptr %53, align 8, !dbg !784
  %55 = invoke noundef signext i8 %54(ptr noundef nonnull align 8 dereferenceable(25) %50, i8 noundef signext 10)
          to label %58 unwind label %56, !dbg !784

56:                                               ; preds = %51, %2
  %57 = landingpad { ptr, i32 }
          cleanup, !dbg !786
  call void @_ZNSt3__16localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %3) #16, !dbg !787
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #16, !dbg !787
  resume { ptr, i32 } %57, !dbg !787

58:                                               ; preds = %51
  call void @_ZNSt3__16localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %3) #16, !dbg !787
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #16, !dbg !787
  %59 = call noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc(ptr noundef nonnull align 8 dereferenceable(8) %45, i8 noundef signext %55), !dbg !788
  %60 = call noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv(ptr noundef nonnull align 8 dereferenceable(8) %45), !dbg !789
  ret void, !dbg !790
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z8fmt_boolb(ptr dead_on_unwind noalias writable sret(%"class.std::__1::basic_string") align 8 %0, i1 noundef zeroext %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !791 {
  %3 = alloca i8, align 1
  %4 = alloca %"class.std::__1::basic_ostringstream", align 8
  call void @llvm.lifetime.start.p0(i64 264, ptr nonnull %4) #16, !dbg !792
  %5 = getelementptr inbounds i8, ptr %4, i64 112, !dbg !793
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !793, !tbaa !16
  %6 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, !dbg !795
  %7 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1), align 8, !dbg !796
  store ptr %7, ptr %4, align 8, !dbg !796, !tbaa !16
  %8 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 2), align 8, !dbg !796
  %9 = getelementptr i8, ptr %7, i64 -24, !dbg !796
  %10 = load i64, ptr %9, align 8, !dbg !796
  %11 = getelementptr inbounds i8, ptr %4, i64 %10, !dbg !796
  store ptr %8, ptr %11, align 8, !dbg !796, !tbaa !16
  %12 = load ptr, ptr %4, align 8, !dbg !798, !tbaa !16
  %13 = getelementptr i8, ptr %12, i64 -24, !dbg !798
  %14 = load i64, ptr %13, align 8, !dbg !798
  %15 = getelementptr inbounds i8, ptr %4, i64 %14, !dbg !798
  invoke void @_ZNSt3__18ios_base4initEPv(ptr noundef nonnull align 8 dereferenceable(136) %15, ptr noundef nonnull %6)
          to label %16 unwind label %19, !dbg !799

16:                                               ; preds = %2
  %17 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 1, !dbg !801
  store ptr null, ptr %17, align 8, !dbg !802, !tbaa !31
  %18 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %15, i64 0, i32 2, !dbg !803
  store i32 -1, ptr %18, align 8, !dbg !804, !tbaa !40
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 3), ptr %4, align 8, !dbg !793, !tbaa !16
  store ptr getelementptr inbounds ({ [5 x ptr], [5 x ptr] }, ptr @_ZTVNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 1, i64 3), ptr %5, align 8, !dbg !793, !tbaa !16
  invoke void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEEC2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6)
          to label %27 unwind label %21, !dbg !805

19:                                               ; preds = %2
  %20 = landingpad { ptr, i32 }
          cleanup, !dbg !807
  br label %25, !dbg !807

21:                                               ; preds = %16
  %22 = landingpad { ptr, i32 }
          cleanup, !dbg !807
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !807
  br label %25, !dbg !807

23:                                               ; preds = %63, %25
  %24 = phi { ptr, i32 } [ %26, %25 ], [ %64, %63 ]
  resume { ptr, i32 } %24, !dbg !808

25:                                               ; preds = %21, %19
  %26 = phi { ptr, i32 } [ %22, %21 ], [ %20, %19 ]
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %5) #16, !dbg !807
  br label %23

27:                                               ; preds = %16
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !809, !tbaa !16
  %28 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 1, !dbg !805
  %29 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 3, !dbg !810
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %28, i8 0, i64 32, i1 false), !dbg !811
  store i32 16, ptr %29, align 8, !dbg !810, !tbaa !49
  %30 = load ptr, ptr %4, align 8, !dbg !812, !tbaa !16
  %31 = getelementptr i8, ptr %30, i64 -24, !dbg !812
  %32 = load i64, ptr %31, align 8, !dbg !812
  %33 = getelementptr inbounds i8, ptr %4, i64 %32, !dbg !812
  %34 = getelementptr inbounds %"class.std::__1::ios_base", ptr %33, i64 0, i32 1, !dbg !814
  %35 = load i32, ptr %34, align 8, !dbg !814, !tbaa !94
  %36 = or i32 %35, 1, !dbg !818
  store i32 %36, ptr %34, align 8, !dbg !818, !tbaa !94
  %37 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEb(ptr noundef nonnull align 8 dereferenceable(8) %4, i1 noundef zeroext %1)
          to label %38 unwind label %63, !dbg !819

38:                                               ; preds = %27
  call void @llvm.lifetime.start.p0(i64 1, ptr nonnull %3)
  store i8 32, ptr %3, align 1, !tbaa !115
  %39 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__124__put_character_sequenceB8ne180100IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m(ptr noundef nonnull align 8 dereferenceable(8) %37, ptr noundef nonnull %3, i64 noundef 1)
          to label %40 unwind label %63, !dbg !820

40:                                               ; preds = %38
  call void @llvm.lifetime.end.p0(i64 1, ptr nonnull %3), !dbg !822
  %41 = load ptr, ptr %39, align 8, !dbg !823, !tbaa !16
  %42 = getelementptr i8, ptr %41, i64 -24, !dbg !823
  %43 = load i64, ptr %42, align 8, !dbg !823
  %44 = getelementptr inbounds i8, ptr %39, i64 %43, !dbg !823
  %45 = getelementptr inbounds %"class.std::__1::ios_base", ptr %44, i64 0, i32 1, !dbg !825
  %46 = load i32, ptr %45, align 8, !dbg !829, !tbaa !94
  %47 = and i32 %46, -2, !dbg !829
  store i32 %47, ptr %45, align 8, !dbg !829, !tbaa !94
  %48 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEb(ptr noundef nonnull align 8 dereferenceable(8) %39, i1 noundef zeroext %1)
          to label %49 unwind label %63, !dbg !830

49:                                               ; preds = %40
  invoke void @_ZNKSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE3strEv(ptr dead_on_unwind writable sret(%"class.std::__1::basic_string") align 8 %0, ptr noundef nonnull align 8 dereferenceable(100) %6)
          to label %50 unwind label %63, !dbg !831

50:                                               ; preds = %49
  %51 = load ptr, ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, align 8, !dbg !833
  store ptr %51, ptr %4, align 8, !dbg !833, !tbaa !16
  %52 = load ptr, ptr getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 3), align 8, !dbg !833
  %53 = getelementptr i8, ptr %51, i64 -24, !dbg !833
  %54 = load i64, ptr %53, align 8, !dbg !833
  %55 = getelementptr inbounds i8, ptr %4, i64 %54, !dbg !833
  store ptr %52, ptr %55, align 8, !dbg !833, !tbaa !16
  store ptr getelementptr inbounds ({ [16 x ptr] }, ptr @_ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, inrange i32 0, i64 2), ptr %6, align 8, !dbg !836, !tbaa !16
  %56 = load i8, ptr %28, align 8, !dbg !838
  %57 = and i8 %56, 1, !dbg !838
  %58 = icmp eq i8 %57, 0, !dbg !841
  br i1 %58, label %62, label %59, !dbg !842

59:                                               ; preds = %50
  %60 = getelementptr inbounds %"class.std::__1::basic_ostringstream", ptr %4, i64 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !843
  %61 = load ptr, ptr %60, align 8, !dbg !843, !tbaa !115
  call void @_ZdlPv(ptr noundef %61) #17, !dbg !845
  br label %62, !dbg !851

62:                                               ; preds = %50, %59
  call void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64) %6) #16, !dbg !836
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull getelementptr inbounds ([4 x ptr], ptr @_ZTTNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE, i64 0, i64 1)) #16, !dbg !833
  call void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148) %5) #16, !dbg !852
  call void @llvm.lifetime.end.p0(i64 264, ptr nonnull %4) #16, !dbg !853
  ret void, !dbg !853

63:                                               ; preds = %49, %38, %40, %27
  %64 = landingpad { ptr, i32 }
          cleanup, !dbg !853
  call void @_ZNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev(ptr noundef nonnull align 8 dereferenceable(112) %4) #16, !dbg !853
  call void @llvm.lifetime.end.p0(i64 264, ptr nonnull %4) #16, !dbg !853
  br label %23
}

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEb(ptr noundef nonnull align 8 dereferenceable(8), i1 noundef zeroext) local_unnamed_addr #2

; Function Attrs: nounwind
declare void @_ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(148)) unnamed_addr #5

; Function Attrs: nounwind
declare void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(8), ptr noundef) unnamed_addr #5

; Function Attrs: nounwind
declare void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(64)) unnamed_addr #5

; Function Attrs: nounwind
declare void @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #5

; Function Attrs: nounwind
declare void @_ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef) unnamed_addr #5

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #6 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #16
  tail call void @_ZSt9terminatev() #19
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #7

declare void @_ZNSt3__18ios_base4initEPv(ptr noundef nonnull align 8 dereferenceable(136), ptr noundef) local_unnamed_addr #2

declare void @_ZNSt3__115basic_streambufIcNS_11char_traitsIcEEEC2Ev(ptr noundef nonnull align 8 dereferenceable(64)) unnamed_addr #2

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__124__put_character_sequenceB8ne180100IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m(ptr noundef nonnull align 8 dereferenceable(8) %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat personality ptr @__gxx_personality_v0 !dbg !854 {
  %4 = alloca %"class.std::__1::locale", align 8
  %5 = alloca %"class.std::__1::basic_ostream<char>::sentry", align 8
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %5) #16, !dbg !855
  invoke void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(8) %0)
          to label %6 unwind label %51, !dbg !856

6:                                                ; preds = %3
  %7 = load i8, ptr %5, align 8, !dbg !857, !tbaa !860, !range !558, !noundef !10
  %8 = icmp eq i8 %7, 0, !dbg !857
  br i1 %8, label %57, label %9, !dbg !862

9:                                                ; preds = %6
  %10 = load ptr, ptr %0, align 8, !dbg !863, !tbaa !16
  %11 = getelementptr i8, ptr %10, i64 -24, !dbg !863
  %12 = load i64, ptr %11, align 8, !dbg !863
  %13 = getelementptr inbounds i8, ptr %0, i64 %12, !dbg !863
  %14 = getelementptr inbounds %"class.std::__1::ios_base", ptr %13, i64 0, i32 6, !dbg !867
  %15 = load ptr, ptr %14, align 8, !dbg !867, !tbaa !595
  %16 = getelementptr inbounds %"class.std::__1::ios_base", ptr %13, i64 0, i32 1, !dbg !870
  %17 = load i32, ptr %16, align 8, !dbg !870, !tbaa !94
  %18 = getelementptr inbounds %"class.std::__1::basic_ios", ptr %13, i64 0, i32 2, !dbg !873
  %19 = load i32, ptr %18, align 8, !dbg !873, !tbaa !40
  %20 = icmp eq i32 %19, -1, !dbg !876
  br i1 %20, label %21, label %33, !dbg !878

21:                                               ; preds = %9
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #16, !dbg !879
  invoke void @_ZNKSt3__18ios_base6getlocEv(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::locale") align 8 %4, ptr noundef nonnull align 8 dereferenceable(136) %13)
          to label %22 unwind label %55, !dbg !879

22:                                               ; preds = %21
  %23 = invoke noundef nonnull align 8 dereferenceable(25) ptr @_ZNKSt3__16locale9use_facetERNS0_2idE(ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull align 8 dereferenceable(12) @_ZNSt3__15ctypeIcE2idE)
          to label %24 unwind label %29, !dbg !881

24:                                               ; preds = %22
  %25 = load ptr, ptr %23, align 8, !dbg !883, !tbaa !16
  %26 = getelementptr inbounds ptr, ptr %25, i64 7, !dbg !883
  %27 = load ptr, ptr %26, align 8, !dbg !883
  %28 = invoke noundef signext i8 %27(ptr noundef nonnull align 8 dereferenceable(25) %23, i8 noundef signext 32)
          to label %31 unwind label %29, !dbg !883

29:                                               ; preds = %24, %22
  %30 = landingpad { ptr, i32 }
          catch ptr null, !dbg !885
  call void @_ZNSt3__16localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #16, !dbg !886
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #16, !dbg !886
  br label %58

31:                                               ; preds = %24
  call void @_ZNSt3__16localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #16, !dbg !886
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #16, !dbg !886
  %32 = sext i8 %28 to i32, !dbg !887
  store i32 %32, ptr %18, align 8, !dbg !888, !tbaa !40
  br label %33, !dbg !889

33:                                               ; preds = %31, %9
  %34 = phi i32 [ %32, %31 ], [ %19, %9 ], !dbg !890
  %35 = trunc i32 %34 to i8, !dbg !890
  %36 = and i32 %17, 176, !dbg !891
  %37 = icmp eq i32 %36, 32, !dbg !892
  %38 = getelementptr inbounds i8, ptr %1, i64 %2, !dbg !893
  %39 = select i1 %37, ptr %38, ptr %1, !dbg !893
  %40 = invoke ptr @_ZNSt3__116__pad_and_outputB8ne180100IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_(ptr %15, ptr noundef %1, ptr noundef %39, ptr noundef %38, ptr noundef nonnull align 8 dereferenceable(136) %13, i8 noundef signext %35)
          to label %41 unwind label %55, !dbg !894

41:                                               ; preds = %33
  %42 = icmp eq ptr %40, null, !dbg !895
  br i1 %42, label %43, label %57, !dbg !894

43:                                               ; preds = %41
  %44 = load ptr, ptr %0, align 8, !dbg !898, !tbaa !16
  %45 = getelementptr i8, ptr %44, i64 -24, !dbg !898
  %46 = load i64, ptr %45, align 8, !dbg !898
  %47 = getelementptr inbounds i8, ptr %0, i64 %46, !dbg !898
  %48 = getelementptr inbounds %"class.std::__1::ios_base", ptr %47, i64 0, i32 4, !dbg !899
  %49 = load i32, ptr %48, align 8, !dbg !899, !tbaa !293
  %50 = or i32 %49, 5, !dbg !902
  invoke void @_ZNSt3__18ios_base5clearEj(ptr noundef nonnull align 8 dereferenceable(136) %47, i32 noundef %50)
          to label %57 unwind label %53, !dbg !903

51:                                               ; preds = %3
  %52 = landingpad { ptr, i32 }
          catch ptr null, !dbg !904
  br label %60, !dbg !904

53:                                               ; preds = %43
  %54 = landingpad { ptr, i32 }
          catch ptr null, !dbg !904
  br label %58, !dbg !904

55:                                               ; preds = %21, %33
  %56 = landingpad { ptr, i32 }
          catch ptr null, !dbg !904
  br label %58, !dbg !894

57:                                               ; preds = %43, %41, %6
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #16, !dbg !905
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %5) #16, !dbg !905
  br label %69, !dbg !905

58:                                               ; preds = %55, %29, %53
  %59 = phi { ptr, i32 } [ %54, %53 ], [ %56, %55 ], [ %30, %29 ]
  call void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #16, !dbg !905
  br label %60, !dbg !905

60:                                               ; preds = %58, %51
  %61 = phi { ptr, i32 } [ %59, %58 ], [ %52, %51 ]
  %62 = extractvalue { ptr, i32 } %61, 0, !dbg !904
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %5) #16, !dbg !905
  %63 = call ptr @__cxa_begin_catch(ptr %62) #16, !dbg !905
  %64 = load ptr, ptr %0, align 8, !dbg !906, !tbaa !16
  %65 = getelementptr i8, ptr %64, i64 -24, !dbg !906
  %66 = load i64, ptr %65, align 8, !dbg !906
  %67 = getelementptr inbounds i8, ptr %0, i64 %66, !dbg !906
  invoke void @_ZNSt3__18ios_base33__set_badbit_and_consider_rethrowEv(ptr noundef nonnull align 8 dereferenceable(136) %67)
          to label %68 unwind label %70, !dbg !907

68:                                               ; preds = %60
  call void @__cxa_end_catch(), !dbg !908
  br label %69, !dbg !908

69:                                               ; preds = %68, %57
  ret ptr %0, !dbg !909

70:                                               ; preds = %60
  %71 = landingpad { ptr, i32 }
          cleanup, !dbg !904
  invoke void @__cxa_end_catch()
          to label %72 unwind label %73, !dbg !908

72:                                               ; preds = %70
  resume { ptr, i32 } %71, !dbg !908

73:                                               ; preds = %70
  %74 = landingpad { ptr, i32 }
          catch ptr null, !dbg !908
  %75 = extractvalue { ptr, i32 } %74, 0, !dbg !908
  call void @__clang_call_terminate(ptr %75) #19, !dbg !908
  unreachable, !dbg !908
}

declare void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #2

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden ptr @_ZNSt3__116__pad_and_outputB8ne180100IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_(ptr %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef nonnull align 8 dereferenceable(136) %4, i8 noundef signext %5) local_unnamed_addr #0 comdat personality ptr @__gxx_personality_v0 !dbg !910 {
  %7 = alloca %"class.std::__1::basic_string", align 8
  %8 = icmp eq ptr %0, null, !dbg !912
  br i1 %8, label %86, label %9, !dbg !913

9:                                                ; preds = %6
  %10 = ptrtoint ptr %3 to i64, !dbg !914
  %11 = ptrtoint ptr %1 to i64, !dbg !914
  %12 = sub i64 %10, %11, !dbg !914
  %13 = getelementptr inbounds %"class.std::__1::ios_base", ptr %4, i64 0, i32 3, !dbg !915
  %14 = load i64, ptr %13, align 8, !dbg !915, !tbaa !81
  %15 = icmp sgt i64 %14, %12, !dbg !918
  %16 = sub nsw i64 %14, %12, !dbg !919
  %17 = select i1 %15, i64 %16, i64 0, !dbg !919
  %18 = ptrtoint ptr %2 to i64, !dbg !920
  %19 = sub i64 %18, %11, !dbg !920
  %20 = icmp sgt i64 %19, 0, !dbg !921
  br i1 %20, label %21, label %27, !dbg !922

21:                                               ; preds = %9
  %22 = load ptr, ptr %0, align 8, !dbg !923, !tbaa !16
  %23 = getelementptr inbounds ptr, ptr %22, i64 12, !dbg !923
  %24 = load ptr, ptr %23, align 8, !dbg !923
  %25 = tail call noundef i64 %24(ptr noundef nonnull align 8 dereferenceable(64) %0, ptr noundef %1, i64 noundef %19), !dbg !923
  %26 = icmp eq i64 %25, %19, !dbg !926
  br i1 %26, label %27, label %86, !dbg !927

27:                                               ; preds = %21, %9
  %28 = icmp sgt i64 %17, 0, !dbg !928
  br i1 %28, label %29, label %76, !dbg !929

29:                                               ; preds = %27
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %7) #16, !dbg !930
  %30 = icmp ult i64 %17, 23, !dbg !931
  br i1 %30, label %42, label %31, !dbg !938

31:                                               ; preds = %29
  %32 = and i64 %17, 9223372036854775800, !dbg !939
  %33 = add nuw i64 %32, 8, !dbg !939
  %34 = or i64 %17, 7, !dbg !944
  %35 = icmp eq i64 %34, 23, !dbg !945
  %36 = select i1 %35, i64 %33, i64 %34, !dbg !946
  %37 = add nuw i64 %36, 1, !dbg !947
  %38 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %37) #20, !dbg !948
  %39 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %7, i64 0, i32 2, !dbg !958
  store ptr %38, ptr %39, align 8, !dbg !961, !tbaa !115
  %40 = or i64 %37, 1, !dbg !962
  store i64 %40, ptr %7, align 8, !dbg !962
  %41 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %7, i64 0, i32 1, !dbg !965
  store i64 %17, ptr %41, align 8, !dbg !967, !tbaa !115
  br label %46, !dbg !968

42:                                               ; preds = %29
  %43 = trunc i64 %17 to i8, !dbg !976
  %44 = shl nuw nsw i8 %43, 1, !dbg !978
  store i8 %44, ptr %7, align 8, !dbg !979
  %45 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %7, i64 0, i32 2, !dbg !980
  br label %46, !dbg !968

46:                                               ; preds = %31, %42
  %47 = phi ptr [ %38, %31 ], [ %45, %42 ]
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %47, i8 %5, i64 %17, i1 false), !dbg !982, !tbaa !115
  %48 = getelementptr inbounds i8, ptr %47, i64 %17, !dbg !983
  store i8 0, ptr %48, align 1, !dbg !984, !tbaa !115
  %49 = load i8, ptr %7, align 8, !dbg !986
  %50 = and i8 %49, 1, !dbg !986
  %51 = icmp eq i8 %50, 0, !dbg !992
  %52 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %7, i64 0, i32 2, !dbg !993
  %53 = load ptr, ptr %52, align 8, !dbg !993
  %54 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %7, i64 0, i32 2, !dbg !993
  %55 = select i1 %51, ptr %54, ptr %53, !dbg !993
  %56 = load ptr, ptr %0, align 8, !dbg !994, !tbaa !16
  %57 = getelementptr inbounds ptr, ptr %56, i64 12, !dbg !994
  %58 = load ptr, ptr %57, align 8, !dbg !994
  %59 = invoke noundef i64 %58(ptr noundef nonnull align 8 dereferenceable(64) %0, ptr noundef %55, i64 noundef %17)
          to label %60 unwind label %68, !dbg !994

60:                                               ; preds = %46
  %61 = icmp eq i64 %59, %17, !dbg !996
  %62 = load i8, ptr %7, align 8, !dbg !997
  %63 = and i8 %62, 1, !dbg !997
  %64 = icmp eq i8 %63, 0, !dbg !1000
  br i1 %64, label %67, label %65, !dbg !1001

65:                                               ; preds = %60
  %66 = load ptr, ptr %52, align 8, !dbg !1002, !tbaa !115
  call void @_ZdlPv(ptr noundef %66) #17, !dbg !1004
  br label %67, !dbg !1010

67:                                               ; preds = %60, %65
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %7) #16, !dbg !1011
  br i1 %61, label %76, label %86

68:                                               ; preds = %46
  %69 = landingpad { ptr, i32 }
          cleanup, !dbg !1012
  %70 = load i8, ptr %7, align 8, !dbg !1013
  %71 = and i8 %70, 1, !dbg !1013
  %72 = icmp eq i8 %71, 0, !dbg !1016
  br i1 %72, label %75, label %73, !dbg !1017

73:                                               ; preds = %68
  %74 = load ptr, ptr %52, align 8, !dbg !1018, !tbaa !115
  call void @_ZdlPv(ptr noundef %74) #17, !dbg !1020
  br label %75, !dbg !1026

75:                                               ; preds = %68, %73
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %7) #16, !dbg !1011
  resume { ptr, i32 } %69, !dbg !1012

76:                                               ; preds = %67, %27
  %77 = sub i64 %10, %18, !dbg !1027
  %78 = icmp sgt i64 %77, 0, !dbg !1028
  br i1 %78, label %79, label %85, !dbg !1029

79:                                               ; preds = %76
  %80 = load ptr, ptr %0, align 8, !dbg !1030, !tbaa !16
  %81 = getelementptr inbounds ptr, ptr %80, i64 12, !dbg !1030
  %82 = load ptr, ptr %81, align 8, !dbg !1030
  %83 = call noundef i64 %82(ptr noundef nonnull align 8 dereferenceable(64) %0, ptr noundef %2, i64 noundef %77), !dbg !1030
  %84 = icmp eq i64 %83, %77, !dbg !1032
  br i1 %84, label %85, label %86, !dbg !1033

85:                                               ; preds = %79, %76
  store i64 0, ptr %13, align 8, !dbg !1034, !tbaa !81
  br label %86, !dbg !1036

86:                                               ; preds = %85, %67, %21, %79, %6
  %87 = phi ptr [ null, %6 ], [ %0, %85 ], [ null, %67 ], [ null, %21 ], [ null, %79 ], !dbg !1037
  ret ptr %87, !dbg !1012
}

; Function Attrs: nounwind
declare void @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #5

declare void @_ZNSt3__18ios_base33__set_badbit_and_consider_rethrowEv(ptr noundef nonnull align 8 dereferenceable(136)) local_unnamed_addr #2

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #8

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #9 comdat align 2 !dbg !1038 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.2) #18, !dbg !1039
  unreachable, !dbg !1039
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #10 comdat personality ptr @__gxx_personality_v0 !dbg !1040 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #16, !dbg !1042
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !1043

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #18, !dbg !1042
  unreachable, !dbg !1042

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !1044
  tail call void @__cxa_free_exception(ptr %2) #16, !dbg !1042
  resume { ptr, i32 } %5, !dbg !1042
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #0 comdat align 2 !dbg !1045 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !1046
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !1047, !tbaa !16
  ret void, !dbg !1048
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #5

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #2

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() local_unnamed_addr #10 comdat !dbg !1049 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #16, !dbg !1050
  tail call void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %1) #16, !dbg !1051
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt20bad_array_new_length, ptr nonnull @_ZNSt20bad_array_new_lengthD1Ev) #18, !dbg !1050
  unreachable, !dbg !1050
}

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #5

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #5

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #11

declare void @_ZNKSt3__18ios_base6getlocEv(ptr dead_on_unwind writable sret(%"class.std::__1::locale") align 8, ptr noundef nonnull align 8 dereferenceable(136)) local_unnamed_addr #2

; Function Attrs: nounwind
declare void @_ZNSt3__16localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #5

declare noundef ptr @_ZNKSt3__16locale9use_facetERNS0_2idE(ptr noundef nonnull align 8 dereferenceable(8), ptr noundef nonnull align 8 dereferenceable(12)) local_unnamed_addr #2

declare void @_ZNSt3__18ios_base5clearEj(ptr noundef nonnull align 8 dereferenceable(136), i32 noundef) local_unnamed_addr #2

declare void @_ZNKSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE3strEv(ptr dead_on_unwind writable sret(%"class.std::__1::basic_string") align 8, ptr noundef nonnull align 8 dereferenceable(100)) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #12

declare noundef nonnull align 8 dereferenceable(24) ptr @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEaSERKS5_(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(24)) local_unnamed_addr #2

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE15__init_buf_ptrsB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(100) %0) local_unnamed_addr #0 comdat align 2 !dbg !1052 {
  %2 = getelementptr inbounds %"class.std::__1::basic_stringbuf", ptr %0, i64 0, i32 2, !dbg !1053
  store ptr null, ptr %2, align 8, !dbg !1054, !tbaa !1055
  %3 = getelementptr inbounds %"class.std::__1::basic_stringbuf", ptr %0, i64 0, i32 1, !dbg !1056
  %4 = load i8, ptr %3, align 8, !dbg !1057
  %5 = and i8 %4, 1, !dbg !1057
  %6 = icmp eq i8 %5, 0, !dbg !1061
  %7 = getelementptr inbounds %"class.std::__1::basic_stringbuf", ptr %0, i64 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !1062
  %8 = load ptr, ptr %7, align 8, !dbg !1062
  %9 = getelementptr inbounds i8, ptr %0, i64 65, !dbg !1062
  %10 = select i1 %6, ptr %9, ptr %8, !dbg !1062
  %11 = getelementptr inbounds %"class.std::__1::basic_stringbuf", ptr %0, i64 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 1, !dbg !1063
  %12 = load i64, ptr %11, align 8, !dbg !1063
  %13 = lshr i8 %4, 1, !dbg !1063
  %14 = zext nneg i8 %13 to i64, !dbg !1063
  %15 = select i1 %6, i64 %14, i64 %12, !dbg !1063
  %16 = freeze i64 %15, !dbg !1065
  %17 = getelementptr inbounds %"class.std::__1::basic_stringbuf", ptr %0, i64 0, i32 3, !dbg !1066
  %18 = load i32, ptr %17, align 8, !dbg !1066, !tbaa !49
  %19 = and i32 %18, 8, !dbg !1067
  %20 = icmp eq i32 %19, 0, !dbg !1066
  br i1 %20, label %26, label %21, !dbg !1066

21:                                               ; preds = %1
  %22 = getelementptr inbounds i8, ptr %10, i64 %16, !dbg !1068
  store ptr %22, ptr %2, align 8, !dbg !1069, !tbaa !1055
  %23 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %0, i64 0, i32 2, !dbg !1070
  store ptr %10, ptr %23, align 8, !dbg !1073, !tbaa !1074
  %24 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %0, i64 0, i32 3, !dbg !1075
  store ptr %10, ptr %24, align 8, !dbg !1076, !tbaa !600
  %25 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %0, i64 0, i32 4, !dbg !1077
  store ptr %22, ptr %25, align 8, !dbg !1078, !tbaa !602
  br label %26, !dbg !1079

26:                                               ; preds = %21, %1
  %27 = and i32 %18, 16, !dbg !1080
  %28 = icmp eq i32 %27, 0, !dbg !1081
  br i1 %28, label %65, label %29, !dbg !1081

29:                                               ; preds = %26
  %30 = getelementptr inbounds i8, ptr %10, i64 %16, !dbg !1082
  store ptr %30, ptr %2, align 8, !dbg !1083, !tbaa !1055
  %31 = load i64, ptr %3, align 8, !dbg !1084
  %32 = and i64 %31, -2, !dbg !1084
  %33 = add i64 %32, -1, !dbg !1084
  %34 = select i1 %6, i64 22, i64 %33, !dbg !1084
  tail call void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6resizeEmc(ptr noundef nonnull align 8 dereferenceable(24) %3, i64 noundef %34, i8 noundef signext 0), !dbg !1087
  %35 = load i8, ptr %3, align 8, !dbg !1090
  %36 = and i8 %35, 1, !dbg !1090
  %37 = icmp eq i8 %36, 0, !dbg !1093
  %38 = load i64, ptr %11, align 8, !dbg !1094
  %39 = lshr i8 %35, 1, !dbg !1094
  %40 = zext nneg i8 %39 to i64, !dbg !1094
  %41 = select i1 %37, i64 %40, i64 %38, !dbg !1094
  %42 = getelementptr inbounds i8, ptr %10, i64 %41, !dbg !1095
  %43 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %0, i64 0, i32 6, !dbg !1096
  store ptr %10, ptr %43, align 8, !dbg !1099, !tbaa !1100
  %44 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %0, i64 0, i32 5, !dbg !1101
  store ptr %10, ptr %44, align 8, !dbg !1102, !tbaa !1103
  %45 = getelementptr inbounds %"class.std::__1::basic_streambuf", ptr %0, i64 0, i32 7, !dbg !1104
  store ptr %42, ptr %45, align 8, !dbg !1105, !tbaa !1106
  %46 = load i32, ptr %17, align 8, !dbg !1107, !tbaa !49
  %47 = and i32 %46, 3, !dbg !1108
  %48 = icmp eq i32 %47, 0, !dbg !1107
  br i1 %48, label %65, label %49, !dbg !1107

49:                                               ; preds = %29
  %50 = icmp ugt i64 %16, 2147483647, !dbg !1109
  br i1 %50, label %51, label %59, !dbg !1065

51:                                               ; preds = %49
  %52 = add i64 %16, -2147483648, !dbg !1065
  %53 = urem i64 %52, 2147483647, !dbg !1065
  %54 = sub nuw i64 %52, %53, !dbg !1065
  %55 = add i64 %16, -2147483647, !dbg !1065
  %56 = getelementptr i8, ptr %10, i64 %54, !dbg !1065
  %57 = getelementptr i8, ptr %56, i64 2147483647, !dbg !1065
  %58 = sub i64 %55, %54, !dbg !1065
  store ptr %57, ptr %43, align 8, !dbg !1110, !tbaa !1100
  br label %59, !dbg !1065

59:                                               ; preds = %51, %49
  %60 = phi ptr [ %57, %51 ], [ %10, %49 ]
  %61 = phi i64 [ %58, %51 ], [ %16, %49 ], !dbg !1113
  %62 = icmp eq i64 %61, 0, !dbg !1114
  br i1 %62, label %65, label %63, !dbg !1115

63:                                               ; preds = %59
  %64 = getelementptr inbounds i8, ptr %60, i64 %61, !dbg !1116
  store ptr %64, ptr %43, align 8, !dbg !1116, !tbaa !1100
  br label %65, !dbg !1118

65:                                               ; preds = %29, %63, %59, %26
  ret void, !dbg !1119
}

declare void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6resizeEmc(ptr noundef nonnull align 8 dereferenceable(24), i64 noundef, i8 noundef signext) local_unnamed_addr #2

declare void @_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEE6sentryC1ERS3_b(ptr noundef nonnull align 1 dereferenceable(1), ptr noundef nonnull align 8 dereferenceable(16), i1 noundef zeroext) unnamed_addr #2

declare void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc(ptr noundef nonnull align 8 dereferenceable(24), i8 noundef signext) local_unnamed_addr #2

declare void @__cxa_rethrow() local_unnamed_addr

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr dso_local noundef ptr @_ZNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE21__push_back_slow_pathIRKS6_EEPS6_OT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #13 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !1120 {
  %3 = alloca %"struct.std::__1::__split_buffer", align 8
  %4 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 2, !dbg !1121
  call void @llvm.lifetime.start.p0(i64 40, ptr nonnull %3) #16, !dbg !1124
  %5 = getelementptr inbounds %"class.std::__1::vector.8", ptr %0, i64 0, i32 1, !dbg !1125
  %6 = load ptr, ptr %5, align 8, !dbg !1125, !tbaa !418
  %7 = load ptr, ptr %0, align 8, !dbg !1128, !tbaa !418
  %8 = ptrtoint ptr %6 to i64, !dbg !1129
  %9 = ptrtoint ptr %7 to i64, !dbg !1129
  %10 = sub i64 %8, %9, !dbg !1129
  %11 = sdiv exact i64 %10, 24, !dbg !1129
  %12 = add nsw i64 %11, 1, !dbg !1130
  %13 = icmp ugt i64 %12, 768614336404564650, !dbg !1131
  br i1 %13, label %14, label %15, !dbg !1134

14:                                               ; preds = %2
  tail call void @_ZNKSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #18, !dbg !1135
  unreachable, !dbg !1135

15:                                               ; preds = %2
  %16 = load ptr, ptr %4, align 8, !dbg !1136, !tbaa !418
  %17 = ptrtoint ptr %16 to i64, !dbg !1139
  %18 = sub i64 %17, %9, !dbg !1139
  %19 = sdiv exact i64 %18, 24, !dbg !1139
  %20 = icmp ult i64 %19, 384307168202282325, !dbg !1140
  %21 = shl nuw nsw i64 %19, 1, !dbg !1141
  %22 = tail call i64 @llvm.umax.i64(i64 %21, i64 %12), !dbg !1141
  %23 = select i1 %20, i64 %22, i64 768614336404564650, !dbg !1141
  %24 = getelementptr inbounds %"struct.std::__1::__split_buffer", ptr %3, i64 0, i32 3, !dbg !1142
  %25 = getelementptr inbounds %"struct.std::__1::__split_buffer", ptr %3, i64 0, i32 3, i32 1, !dbg !1146
  store ptr %4, ptr %25, align 8, !dbg !1149, !tbaa !418
  %26 = icmp eq i64 %23, 0, !dbg !1152
  br i1 %26, label %33, label %27, !dbg !1153

27:                                               ; preds = %15
  %28 = icmp ugt i64 %23, 768614336404564650, !dbg !1154
  br i1 %28, label %29, label %30, !dbg !1159

29:                                               ; preds = %27
  tail call void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #18, !dbg !1160
  unreachable, !dbg !1160

30:                                               ; preds = %27
  %31 = mul nuw i64 %23, 24, !dbg !1161
  %32 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %31) #20, !dbg !1162
  br label %33

33:                                               ; preds = %15, %30
  %34 = phi ptr [ %32, %30 ], [ null, %15 ], !dbg !1165
  store ptr %34, ptr %3, align 8, !dbg !1165, !tbaa !1166
  %35 = getelementptr inbounds %"class.std::__1::basic_string", ptr %34, i64 %11, !dbg !1170
  %36 = getelementptr inbounds %"struct.std::__1::__split_buffer", ptr %3, i64 0, i32 2, !dbg !1171
  store ptr %35, ptr %36, align 8, !dbg !1172, !tbaa !1173
  %37 = getelementptr inbounds %"struct.std::__1::__split_buffer", ptr %3, i64 0, i32 1, !dbg !1174
  store ptr %35, ptr %37, align 8, !dbg !1175, !tbaa !1176
  %38 = getelementptr inbounds %"class.std::__1::basic_string", ptr %34, i64 %23, !dbg !1177
  store ptr %38, ptr %24, align 8, !dbg !1178, !tbaa !418
  %39 = load i8, ptr %1, align 8, !dbg !1179
  %40 = and i8 %39, 1, !dbg !1179
  %41 = icmp eq i8 %40, 0, !dbg !1184
  br i1 %41, label %42, label %43, !dbg !1185

42:                                               ; preds = %33
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %35, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !dbg !1186, !tbaa.struct !434
  br label %53, !dbg !1187

43:                                               ; preds = %33
  %44 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2, !dbg !1188
  %45 = load ptr, ptr %44, align 8, !dbg !1188, !tbaa !115
  %46 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1, !dbg !1190
  %47 = load i64, ptr %46, align 8, !dbg !1190, !tbaa !115
  invoke void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm(ptr noundef nonnull align 8 dereferenceable(24) %35, ptr noundef %45, i64 noundef %47)
          to label %48 unwind label %92, !dbg !1192

48:                                               ; preds = %43
  %49 = load ptr, ptr %36, align 8, !dbg !1193, !tbaa !1173
  %50 = load ptr, ptr %5, align 8, !dbg !1194, !tbaa !418
  %51 = load ptr, ptr %0, align 8, !dbg !1197, !tbaa !418
  %52 = load ptr, ptr %37, align 8, !dbg !1198, !tbaa !1176
  br label %53, !dbg !1192

53:                                               ; preds = %48, %42
  %54 = phi ptr [ %52, %48 ], [ %35, %42 ], !dbg !1198
  %55 = phi ptr [ %51, %48 ], [ %7, %42 ], !dbg !1197
  %56 = phi ptr [ %50, %48 ], [ %6, %42 ], !dbg !1194
  %57 = phi ptr [ %49, %48 ], [ %35, %42 ], !dbg !1193
  %58 = getelementptr inbounds %"class.std::__1::basic_string", ptr %57, i64 1, !dbg !1193
  %59 = icmp eq ptr %56, %55, !dbg !1199
  br i1 %59, label %69, label %60, !dbg !1206

60:                                               ; preds = %53, %60
  %61 = phi ptr [ %63, %60 ], [ %54, %53 ], !dbg !1207
  %62 = phi ptr [ %64, %60 ], [ %56, %53 ]
  %63 = getelementptr inbounds %"class.std::__1::basic_string", ptr %61, i64 -1, !dbg !1217
  %64 = getelementptr inbounds %"class.std::__1::basic_string", ptr %62, i64 -1, !dbg !1218
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %63, ptr noundef nonnull align 8 dereferenceable(24) %64, i64 24, i1 false), !dbg !1220
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %64, i8 0, i64 24, i1 false), !dbg !1227
  %65 = icmp eq ptr %64, %55, !dbg !1199
  br i1 %65, label %66, label %60, !dbg !1206, !llvm.loop !1228

66:                                               ; preds = %60
  %67 = load ptr, ptr %0, align 8, !dbg !1230, !tbaa !418
  %68 = load ptr, ptr %5, align 8, !dbg !1234, !tbaa !418
  br label %69, !dbg !1236

69:                                               ; preds = %66, %53
  %70 = phi ptr [ %55, %53 ], [ %68, %66 ], !dbg !1234
  %71 = phi ptr [ %55, %53 ], [ %67, %66 ], !dbg !1230
  %72 = phi ptr [ %54, %53 ], [ %63, %66 ], !dbg !1237
  store ptr %72, ptr %0, align 8, !dbg !1238, !tbaa !418
  store ptr %71, ptr %37, align 8, !dbg !1239, !tbaa !418
  store ptr %58, ptr %5, align 8, !dbg !1240, !tbaa !418
  %73 = load ptr, ptr %4, align 8, !dbg !1241, !tbaa !418
  %74 = load ptr, ptr %24, align 8, !dbg !1243, !tbaa !418
  store ptr %74, ptr %4, align 8, !dbg !1244, !tbaa !418
  store ptr %73, ptr %24, align 8, !dbg !1245, !tbaa !418
  store ptr %71, ptr %3, align 8, !dbg !1246, !tbaa !1166
  %75 = icmp eq ptr %70, %71, !dbg !1247
  br i1 %75, label %87, label %76, !dbg !1256

76:                                               ; preds = %69, %85
  %77 = phi ptr [ %78, %85 ], [ %70, %69 ]
  %78 = getelementptr inbounds %"class.std::__1::basic_string", ptr %77, i64 -1, !dbg !1257
  store ptr %78, ptr %36, align 8, !dbg !1257, !tbaa !1173
  %79 = load i8, ptr %78, align 8, !dbg !1258
  %80 = and i8 %79, 1, !dbg !1258
  %81 = icmp eq i8 %80, 0, !dbg !1263
  br i1 %81, label %85, label %82, !dbg !1264

82:                                               ; preds = %76
  %83 = getelementptr %"class.std::__1::basic_string", ptr %77, i64 -1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !1265
  %84 = load ptr, ptr %83, align 8, !dbg !1265, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %84) #17, !dbg !1267
  br label %85, !dbg !1273

85:                                               ; preds = %82, %76
  %86 = icmp eq ptr %78, %71, !dbg !1247
  br i1 %86, label %87, label %76, !dbg !1256

87:                                               ; preds = %85, %69
  %88 = phi ptr [ %70, %69 ], [ %71, %85 ], !dbg !1274
  %89 = icmp eq ptr %88, null, !dbg !1274
  br i1 %89, label %91, label %90, !dbg !1274

90:                                               ; preds = %87
  tail call void @_ZdlPv(ptr noundef nonnull %88) #17, !dbg !1275
  br label %91, !dbg !1281

91:                                               ; preds = %87, %90
  call void @llvm.lifetime.end.p0(i64 40, ptr nonnull %3) #16, !dbg !1282
  ret ptr %58, !dbg !1282

92:                                               ; preds = %43
  %93 = landingpad { ptr, i32 }
          cleanup, !dbg !1282
  call void @_ZNSt3__114__split_bufferINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS6_EEED2Ev(ptr noundef nonnull align 8 dereferenceable(40) %3) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(i64 40, ptr nonnull %3) #16, !dbg !1282
  resume { ptr, i32 } %93, !dbg !1282
}

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local void @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #14 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !1283 {
  %4 = icmp ult i64 %2, 23, !dbg !1284
  br i1 %4, label %5, label %9, !dbg !1286

5:                                                ; preds = %3
  %6 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, !dbg !1287
  %7 = trunc i64 %2 to i8, !dbg !1289
  %8 = shl nuw nsw i8 %7, 1, !dbg !1291
  store i8 %8, ptr %0, align 8, !dbg !1292
  br label %23, !dbg !1293

9:                                                ; preds = %3
  %10 = icmp ugt i64 %2, -9, !dbg !1294
  br i1 %10, label %11, label %12, !dbg !1295

11:                                               ; preds = %9
  tail call void @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #18, !dbg !1296
  unreachable, !dbg !1296

12:                                               ; preds = %9
  %13 = and i64 %2, -8, !dbg !1297
  %14 = add nuw i64 %13, 8, !dbg !1297
  %15 = or i64 %2, 7, !dbg !1300
  %16 = icmp eq i64 %15, 23, !dbg !1301
  %17 = select i1 %16, i64 %14, i64 %15, !dbg !1302
  %18 = add i64 %17, 1, !dbg !1303
  %19 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %18) #20, !dbg !1304
  %20 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 2, !dbg !1309
  store ptr %19, ptr %20, align 8, !dbg !1311, !tbaa !115
  %21 = or i64 %18, 1, !dbg !1312
  store i64 %21, ptr %0, align 8, !dbg !1312
  %22 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %0, i64 0, i32 1, !dbg !1314
  store i64 %2, ptr %22, align 8, !dbg !1316, !tbaa !115
  br label %23

23:                                               ; preds = %12, %5
  %24 = phi ptr [ %6, %5 ], [ %19, %12 ], !dbg !1317
  %25 = add nuw i64 %2, 1, !dbg !1318
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %24, ptr noundef nonnull align 1 dereferenceable(1) %1, i64 %25, i1 false), !dbg !1319
  ret void, !dbg !1342
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #8

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__114__split_bufferINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS6_EEED2Ev(ptr noundef nonnull align 8 dereferenceable(40) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !1254 {
  %2 = getelementptr inbounds %"struct.std::__1::__split_buffer", ptr %0, i64 0, i32 1, !dbg !1343
  %3 = load ptr, ptr %2, align 8, !dbg !1343, !tbaa !1176
  %4 = getelementptr inbounds %"struct.std::__1::__split_buffer", ptr %0, i64 0, i32 2
  %5 = load ptr, ptr %4, align 8, !dbg !1345, !tbaa !1173
  %6 = icmp eq ptr %5, %3, !dbg !1348
  br i1 %6, label %20, label %7, !dbg !1349

7:                                                ; preds = %1, %17
  %8 = phi ptr [ %18, %17 ], [ %5, %1 ]
  %9 = getelementptr inbounds %"class.std::__1::basic_string", ptr %8, i64 -1, !dbg !1350
  store ptr %9, ptr %4, align 8, !dbg !1350, !tbaa !1173
  %10 = load i8, ptr %9, align 8, !dbg !1351
  %11 = and i8 %10, 1, !dbg !1351
  %12 = icmp eq i8 %11, 0, !dbg !1356
  br i1 %12, label %17, label %13, !dbg !1357

13:                                               ; preds = %7
  %14 = getelementptr %"class.std::__1::basic_string", ptr %8, i64 -1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 2, !dbg !1358
  %15 = load ptr, ptr %14, align 8, !dbg !1358, !tbaa !115
  tail call void @_ZdlPv(ptr noundef %15) #17, !dbg !1360
  %16 = load ptr, ptr %4, align 8, !dbg !1345, !tbaa !1173
  br label %17, !dbg !1366

17:                                               ; preds = %13, %7
  %18 = phi ptr [ %9, %7 ], [ %16, %13 ], !dbg !1345
  %19 = icmp eq ptr %18, %3, !dbg !1348
  br i1 %19, label %20, label %7, !dbg !1349

20:                                               ; preds = %17, %1
  %21 = load ptr, ptr %0, align 8, !dbg !1367, !tbaa !1166
  %22 = icmp eq ptr %21, null, !dbg !1367
  br i1 %22, label %24, label %23, !dbg !1367

23:                                               ; preds = %20
  tail call void @_ZdlPv(ptr noundef nonnull %21) #17, !dbg !1368
  br label %24, !dbg !1374

24:                                               ; preds = %23, %20
  ret void, !dbg !1375
}

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #9 comdat align 2 !dbg !1376 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.3) #18, !dbg !1377
  unreachable, !dbg !1377
}

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc(ptr noundef nonnull align 8 dereferenceable(8), i8 noundef signext) local_unnamed_addr #2

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv(ptr noundef nonnull align 8 dereferenceable(8)) local_unnamed_addr #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #15

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #13 = { inlinehint mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #14 = { mustprogress noinline uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #15 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { nounwind }
attributes #17 = { builtin nounwind }
attributes #18 = { noreturn }
attributes #19 = { noreturn nounwind }
attributes #20 = { builtin allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s20_stream_format.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "fmt_table", scope: !1, file: !1, line: 7, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 3, scope: !8)
!12 = !DILocation(line: 901, column: 110, scope: !13, inlinedAt: !15)
!13 = distinct !DISubprogram(name: "basic_ostringstream", scope: !14, file: !14, line: 901, type: !9, scopeLine: 901, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/sstream", directory: "")
!15 = distinct !DILocation(line: 8, column: 22, scope: !8)
!16 = !{!17, !17, i64 0}
!17 = !{!"vtable pointer", !18, i64 0}
!18 = !{!"Simple C++ TBAA"}
!19 = !DILocation(line: 901, column: 81, scope: !13, inlinedAt: !15)
!20 = !DILocation(line: 218, column: 111, scope: !21, inlinedAt: !23)
!21 = distinct !DISubprogram(name: "basic_ostream", scope: !22, file: !22, line: 218, type: !9, scopeLine: 218, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!22 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/ostream", directory: "")
!23 = distinct !DILocation(line: 901, column: 49, scope: !13, inlinedAt: !15)
!24 = !DILocation(line: 219, column: 11, scope: !21, inlinedAt: !23)
!25 = !DILocation(line: 599, column: 13, scope: !26, inlinedAt: !28)
!26 = distinct !DISubprogram(name: "init", scope: !27, file: !27, line: 598, type: !9, scopeLine: 598, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/ios", directory: "")
!28 = distinct !DILocation(line: 219, column: 11, scope: !21, inlinedAt: !23)
!29 = !DILocation(line: 600, column: 3, scope: !26, inlinedAt: !28)
!30 = !DILocation(line: 600, column: 11, scope: !26, inlinedAt: !28)
!31 = !{!32, !37, i64 136}
!32 = !{!"_ZTSNSt3__19basic_iosIcNS_11char_traitsIcEEEE", !33, i64 0, !37, i64 136, !34, i64 144}
!33 = !{!"_ZTSNSt3__18ios_baseE", !34, i64 8, !36, i64 16, !36, i64 24, !34, i64 32, !34, i64 36, !37, i64 40, !37, i64 48, !37, i64 56, !37, i64 64, !36, i64 72, !36, i64 80, !37, i64 88, !36, i64 96, !36, i64 104, !37, i64 112, !36, i64 120, !36, i64 128}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !18, i64 0}
!36 = !{!"long", !35, i64 0}
!37 = !{!"any pointer", !35, i64 0}
!38 = !DILocation(line: 601, column: 3, scope: !26, inlinedAt: !28)
!39 = !DILocation(line: 601, column: 11, scope: !26, inlinedAt: !28)
!40 = !{!32, !34, i64 144}
!41 = !DILocation(line: 325, column: 34, scope: !42, inlinedAt: !43)
!42 = distinct !DISubprogram(name: "basic_stringbuf", scope: !14, file: !14, line: 325, type: !9, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = distinct !DILocation(line: 901, column: 89, scope: !13, inlinedAt: !15)
!44 = !DILocation(line: 901, column: 111, scope: !13, inlinedAt: !15)
!45 = !DILocation(line: 0, scope: !8)
!46 = !DILocation(line: 325, column: 109, scope: !42, inlinedAt: !43)
!47 = !DILocation(line: 325, column: 94, scope: !42, inlinedAt: !43)
!48 = !DILocation(line: 325, column: 78, scope: !42, inlinedAt: !43)
!49 = !{!50, !34, i64 96}
!50 = !{!"_ZTSNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE", !51, i64 0, !53, i64 64, !37, i64 88, !34, i64 96}
!51 = !{!"_ZTSNSt3__115basic_streambufIcNS_11char_traitsIcEEEE", !52, i64 8, !37, i64 16, !37, i64 24, !37, i64 32, !37, i64 40, !37, i64 48, !37, i64 56}
!52 = !{!"_ZTSNSt3__16localeE", !37, i64 0}
!53 = !{!"_ZTSNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE", !54, i64 0}
!54 = !{!"_ZTSNSt3__117__compressed_pairINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5__repES5_EE", !55, i64 0}
!55 = !{!"_ZTSNSt3__122__compressed_pair_elemINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5__repELi0ELb0EEE", !56, i64 0}
!56 = !{!"_ZTSNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5__repE", !35, i64 0}
!57 = !DILocation(line: 9, column: 8, scope: !8)
!58 = !DILocation(line: 595, column: 41, scope: !59, inlinedAt: !61)
!59 = distinct !DISubprogram(name: "size", scope: !60, file: !60, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!61 = distinct !DILocation(line: 9, column: 36, scope: !8)
!62 = !{!63, !37, i64 8}
!63 = !{!"_ZTSNSt3__16vectorIdNS_9allocatorIdEEEE", !37, i64 0, !37, i64 8, !64, i64 16}
!64 = !{!"_ZTSNSt3__117__compressed_pairIPdNS_9allocatorIdEEEE", !65, i64 0}
!65 = !{!"_ZTSNSt3__122__compressed_pair_elemIPdLi0ELb0EEE", !37, i64 0}
!66 = !DILocation(line: 595, column: 56, scope: !59, inlinedAt: !61)
!67 = !{!63, !37, i64 0}
!68 = !DILocation(line: 9, column: 29, scope: !8)
!69 = !DILocation(line: 9, column: 3, scope: !8)
!70 = !DILocation(line: 955, column: 64, scope: !71, inlinedAt: !72)
!71 = distinct !DISubprogram(name: "str", scope: !14, file: !14, line: 955, type: !9, scopeLine: 955, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = distinct !DILocation(line: 11, column: 13, scope: !8)
!73 = !DILocation(line: 204, column: 5, scope: !74, inlinedAt: !76)
!74 = distinct !DISubprogram(name: "operator<<<char, std::__1::char_traits<char> >", scope: !75, file: !75, line: 203, type: !9, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/iomanip", directory: "")
!76 = distinct !DILocation(line: 10, column: 8, scope: !8)
!77 = !DILocation(line: 493, column: 20, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "width", scope: !27, file: !27, line: 492, type: !9, scopeLine: 492, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = distinct !DILocation(line: 204, column: 10, scope: !74, inlinedAt: !76)
!80 = !DILocation(line: 494, column: 18, scope: !78, inlinedAt: !79)
!81 = !{!33, !36, i64 24}
!82 = !DILocation(line: 10, column: 24, scope: !8)
!83 = !DILocation(line: 787, column: 10, scope: !84, inlinedAt: !85)
!84 = distinct !DISubprogram(name: "operator<<<std::__1::char_traits<char> >", scope: !22, file: !22, line: 786, type: !9, scopeLine: 786, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = distinct !DILocation(line: 10, column: 29, scope: !8)
!86 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !88)
!87 = distinct !DISubprogram(name: "operator<<", scope: !22, file: !22, line: 251, type: !9, scopeLine: 251, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = distinct !DILocation(line: 10, column: 38, scope: !8)
!89 = !DILocation(line: 472, column: 18, scope: !90, inlinedAt: !91)
!90 = distinct !DISubprogram(name: "setf", scope: !27, file: !27, line: 471, type: !9, scopeLine: 471, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = distinct !DILocation(line: 805, column: 9, scope: !92, inlinedAt: !93)
!92 = distinct !DISubprogram(name: "fixed", scope: !27, file: !27, line: 804, type: !9, scopeLine: 804, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!93 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !88)
!94 = !{!33, !34, i64 8}
!95 = !DILocation(line: 469, column: 83, scope: !96, inlinedAt: !97)
!96 = distinct !DISubprogram(name: "unsetf", scope: !27, file: !27, line: 469, type: !9, scopeLine: 469, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = distinct !DILocation(line: 473, column: 3, scope: !90, inlinedAt: !91)
!98 = !DILocation(line: 474, column: 15, scope: !90, inlinedAt: !91)
!99 = !DILocation(line: 179, column: 5, scope: !100, inlinedAt: !101)
!100 = distinct !DISubprogram(name: "operator<<<char, std::__1::char_traits<char> >", scope: !75, file: !75, line: 178, type: !9, scopeLine: 178, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = distinct !DILocation(line: 10, column: 52, scope: !8)
!102 = !DILocation(line: 483, column: 20, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "precision", scope: !27, file: !27, line: 482, type: !9, scopeLine: 482, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 179, column: 10, scope: !100, inlinedAt: !101)
!105 = !DILocation(line: 484, column: 18, scope: !103, inlinedAt: !104)
!106 = !{!33, !36, i64 16}
!107 = !DILocation(line: 1401, column: 16, scope: !108, inlinedAt: !109)
!108 = distinct !DISubprogram(name: "operator[]", scope: !60, file: !60, line: 1399, type: !9, scopeLine: 1399, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!109 = distinct !DILocation(line: 10, column: 79, scope: !8)
!110 = !DILocation(line: 1401, column: 10, scope: !108, inlinedAt: !109)
!111 = !DILocation(line: 10, column: 79, scope: !8)
!112 = !{!113, !113, i64 0}
!113 = !{!"double", !35, i64 0}
!114 = !DILocation(line: 10, column: 76, scope: !8)
!115 = !{!35, !35, i64 0}
!116 = !DILocation(line: 726, column: 10, scope: !117, inlinedAt: !118)
!117 = distinct !DISubprogram(name: "operator<<<std::__1::char_traits<char> >", scope: !22, file: !22, line: 725, type: !9, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!118 = distinct !DILocation(line: 10, column: 87, scope: !8)
!119 = !DILocation(line: 726, column: 3, scope: !117, inlinedAt: !118)
!120 = !DILocation(line: 9, column: 44, scope: !8)
!121 = !DILocation(line: 595, column: 48, scope: !59, inlinedAt: !61)
!122 = distinct !{!122, !69, !123, !124}
!123 = !DILocation(line: 10, column: 90, scope: !8)
!124 = !{!"llvm.loop.mustprogress"}
!125 = !DILocation(line: 12, column: 1, scope: !8)
!126 = !DILocation(line: 10, column: 5, scope: !8)
!127 = !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !129)
!128 = distinct !DISubprogram(name: "~basic_ostringstream", scope: !14, file: !14, line: 1103, type: !9, scopeLine: 1103, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = distinct !DILocation(line: 1103, column: 56, scope: !130, inlinedAt: !131)
!130 = distinct !DISubprogram(name: "~basic_ostringstream", scope: !14, file: !14, line: 1103, type: !9, scopeLine: 1103, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = distinct !DILocation(line: 12, column: 1, scope: !8)
!132 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !134)
!133 = distinct !DISubprogram(name: "~basic_stringbuf", scope: !14, file: !14, line: 1101, type: !9, scopeLine: 1101, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!134 = distinct !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !129)
!135 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !138)
!136 = distinct !DISubprogram(name: "__is_long", scope: !137, file: !137, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!137 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!138 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !140)
!139 = distinct !DISubprogram(name: "~basic_string", scope: !137, file: !137, line: 1102, type: !9, scopeLine: 1102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!140 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !134)
!141 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !138)
!142 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !140)
!143 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !145)
!144 = distinct !DISubprogram(name: "__get_long_pointer", scope: !137, file: !137, line: 1867, type: !9, scopeLine: 1867, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!145 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !140)
!146 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !149)
!147 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !148, file: !148, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!148 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!149 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !151)
!150 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !148, file: !148, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!151 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !153)
!152 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !148, file: !148, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!153 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !156)
!154 = distinct !DISubprogram(name: "deallocate", scope: !155, file: !155, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!155 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!156 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !159)
!157 = distinct !DISubprogram(name: "deallocate", scope: !158, file: !158, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!158 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!159 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !140)
!160 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !140)
!161 = !DILocation(line: 1103, column: 56, scope: !130, inlinedAt: !131)
!162 = !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !163)
!163 = distinct !DILocation(line: 1103, column: 56, scope: !130)
!164 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !165)
!165 = distinct !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !163)
!166 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !167)
!167 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !168)
!168 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !165)
!169 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !167)
!170 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !168)
!171 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !172)
!172 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !168)
!173 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !174)
!174 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !175)
!175 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !176)
!176 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !177)
!177 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !178)
!178 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !168)
!179 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !168)
!180 = !DILocation(line: 1103, column: 56, scope: !130)
!181 = distinct !DISubprogram(name: "fmt_hex", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!182 = !DILocation(line: 15, column: 3, scope: !181)
!183 = !DILocation(line: 901, column: 110, scope: !13, inlinedAt: !184)
!184 = distinct !DILocation(line: 15, column: 22, scope: !181)
!185 = !DILocation(line: 901, column: 81, scope: !13, inlinedAt: !184)
!186 = !DILocation(line: 218, column: 111, scope: !21, inlinedAt: !187)
!187 = distinct !DILocation(line: 901, column: 49, scope: !13, inlinedAt: !184)
!188 = !DILocation(line: 219, column: 11, scope: !21, inlinedAt: !187)
!189 = !DILocation(line: 599, column: 13, scope: !26, inlinedAt: !190)
!190 = distinct !DILocation(line: 219, column: 11, scope: !21, inlinedAt: !187)
!191 = !DILocation(line: 600, column: 3, scope: !26, inlinedAt: !190)
!192 = !DILocation(line: 600, column: 11, scope: !26, inlinedAt: !190)
!193 = !DILocation(line: 601, column: 3, scope: !26, inlinedAt: !190)
!194 = !DILocation(line: 601, column: 11, scope: !26, inlinedAt: !190)
!195 = !DILocation(line: 325, column: 34, scope: !42, inlinedAt: !196)
!196 = distinct !DILocation(line: 901, column: 89, scope: !13, inlinedAt: !184)
!197 = !DILocation(line: 901, column: 111, scope: !13, inlinedAt: !184)
!198 = !DILocation(line: 0, scope: !181)
!199 = !DILocation(line: 325, column: 109, scope: !42, inlinedAt: !196)
!200 = !DILocation(line: 325, column: 94, scope: !42, inlinedAt: !196)
!201 = !DILocation(line: 325, column: 78, scope: !42, inlinedAt: !196)
!202 = !DILocation(line: 787, column: 10, scope: !84, inlinedAt: !203)
!203 = distinct !DILocation(line: 16, column: 6, scope: !181)
!204 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !205)
!205 = distinct !DILocation(line: 16, column: 14, scope: !181)
!206 = !DILocation(line: 472, column: 18, scope: !90, inlinedAt: !207)
!207 = distinct !DILocation(line: 795, column: 9, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "hex", scope: !27, file: !27, line: 794, type: !9, scopeLine: 794, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !205)
!210 = !DILocation(line: 469, column: 83, scope: !96, inlinedAt: !211)
!211 = distinct !DILocation(line: 473, column: 3, scope: !90, inlinedAt: !207)
!212 = !DILocation(line: 474, column: 15, scope: !90, inlinedAt: !207)
!213 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !214)
!214 = distinct !DILocation(line: 16, column: 26, scope: !181)
!215 = !DILocation(line: 464, column: 18, scope: !216, inlinedAt: !217)
!216 = distinct !DISubprogram(name: "setf", scope: !27, file: !27, line: 463, type: !9, scopeLine: 463, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!217 = distinct !DILocation(line: 755, column: 9, scope: !218, inlinedAt: !219)
!218 = distinct !DISubprogram(name: "uppercase", scope: !27, file: !27, line: 754, type: !9, scopeLine: 754, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!219 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !214)
!220 = !DILocation(line: 465, column: 15, scope: !216, inlinedAt: !217)
!221 = !DILocation(line: 151, column: 5, scope: !222, inlinedAt: !223)
!222 = distinct !DISubprogram(name: "operator<<<std::__1::char_traits<char> >", scope: !75, file: !75, line: 150, type: !9, scopeLine: 150, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!223 = distinct !DILocation(line: 16, column: 44, scope: !181)
!224 = !DILocation(line: 658, column: 52, scope: !225, inlinedAt: !226)
!225 = distinct !DISubprogram(name: "fill", scope: !27, file: !27, line: 657, type: !9, scopeLine: 657, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!226 = distinct !DILocation(line: 151, column: 10, scope: !222, inlinedAt: !223)
!227 = !DILocation(line: 266, column: 17, scope: !228, inlinedAt: !230)
!228 = distinct !DISubprogram(name: "eq_int_type", scope: !229, file: !229, line: 265, type: !9, scopeLine: 265, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!229 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/char_traits.h", directory: "")
!230 = distinct !DILocation(line: 658, column: 7, scope: !225, inlinedAt: !226)
!231 = !DILocation(line: 658, column: 7, scope: !225, inlinedAt: !226)
!232 = !DILocation(line: 646, column: 44, scope: !233, inlinedAt: !234)
!233 = distinct !DISubprogram(name: "widen", scope: !27, file: !27, line: 645, type: !9, scopeLine: 645, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!234 = distinct !DILocation(line: 659, column: 15, scope: !225, inlinedAt: !226)
!235 = !DILocation(line: 186, column: 42, scope: !236, inlinedAt: !238)
!236 = distinct !DISubprogram(name: "use_facet<std::__1::ctype<char> >", scope: !237, file: !237, line: 185, type: !9, scopeLine: 185, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!237 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__locale", directory: "")
!238 = distinct !DILocation(line: 646, column: 10, scope: !233, inlinedAt: !234)
!239 = !DILocation(line: 583, column: 66, scope: !240, inlinedAt: !241)
!240 = distinct !DISubprogram(name: "widen", scope: !237, file: !237, line: 583, type: !9, scopeLine: 583, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!241 = distinct !DILocation(line: 646, column: 54, scope: !233, inlinedAt: !234)
!242 = !DILocation(line: 647, column: 1, scope: !233, inlinedAt: !234)
!243 = !DILocation(line: 646, column: 3, scope: !233, inlinedAt: !234)
!244 = !DILocation(line: 659, column: 15, scope: !225, inlinedAt: !226)
!245 = !DILocation(line: 659, column: 13, scope: !225, inlinedAt: !226)
!246 = !DILocation(line: 204, column: 5, scope: !74, inlinedAt: !247)
!247 = distinct !DILocation(line: 16, column: 65, scope: !181)
!248 = !DILocation(line: 659, column: 5, scope: !225, inlinedAt: !226)
!249 = !DILocation(line: 661, column: 17, scope: !225, inlinedAt: !226)
!250 = !DILocation(line: 493, column: 20, scope: !78, inlinedAt: !251)
!251 = distinct !DILocation(line: 204, column: 10, scope: !74, inlinedAt: !247)
!252 = !DILocation(line: 494, column: 18, scope: !78, inlinedAt: !251)
!253 = !DILocation(line: 16, column: 81, scope: !181)
!254 = !DILocation(line: 955, column: 64, scope: !71, inlinedAt: !255)
!255 = distinct !DILocation(line: 17, column: 13, scope: !181)
!256 = !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !257)
!257 = distinct !DILocation(line: 1103, column: 56, scope: !130, inlinedAt: !258)
!258 = distinct !DILocation(line: 18, column: 1, scope: !181)
!259 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !260)
!260 = distinct !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !257)
!261 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !262)
!262 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !263)
!263 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !260)
!264 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !262)
!265 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !263)
!266 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !267)
!267 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !263)
!268 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !269)
!269 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !270)
!270 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !271)
!271 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !272)
!272 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !273)
!273 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !263)
!274 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !263)
!275 = !DILocation(line: 1103, column: 56, scope: !130, inlinedAt: !258)
!276 = !DILocation(line: 18, column: 1, scope: !181)
!277 = !DILocation(line: 16, column: 3, scope: !181)
!278 = distinct !DISubprogram(name: "fmt_parse_ints", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!279 = !DILocation(line: 21, column: 3, scope: !278)
!280 = !DILocation(line: 21, column: 22, scope: !278)
!281 = !DILocation(line: 22, column: 3, scope: !278)
!282 = !DILocation(line: 23, column: 3, scope: !278)
!283 = !DILocation(line: 0, scope: !278)
!284 = !DILocation(line: 23, column: 13, scope: !278)
!285 = !DILocation(line: 23, column: 10, scope: !278)
!286 = !DILocation(line: 508, column: 68, scope: !287, inlinedAt: !288)
!287 = distinct !DISubprogram(name: "fail", scope: !27, file: !27, line: 508, type: !9, scopeLine: 508, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!288 = distinct !DILocation(line: 547, column: 62, scope: !289, inlinedAt: !290)
!289 = distinct !DISubprogram(name: "fail", scope: !27, file: !27, line: 547, type: !9, scopeLine: 547, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!290 = distinct !DILocation(line: 538, column: 66, scope: !291, inlinedAt: !292)
!291 = distinct !DISubprogram(name: "operator bool", scope: !27, file: !27, line: 538, type: !9, scopeLine: 538, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!292 = distinct !DILocation(line: 23, column: 10, scope: !278)
!293 = !{!33, !34, i64 32}
!294 = !DILocation(line: 508, column: 79, scope: !287, inlinedAt: !288)
!295 = !DILocation(line: 508, column: 101, scope: !287, inlinedAt: !288)
!296 = !DILocation(line: 23, column: 24, scope: !278)
!297 = !{!34, !34, i64 0}
!298 = !DILocation(line: 23, column: 21, scope: !278)
!299 = distinct !{!299, !282, !296, !124}
!300 = !DILocation(line: 25, column: 1, scope: !278)
!301 = !DILocation(line: 1104, column: 56, scope: !302, inlinedAt: !303)
!302 = distinct !DISubprogram(name: "~basic_istringstream", scope: !14, file: !14, line: 1104, type: !9, scopeLine: 1104, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!303 = distinct !DILocation(line: 1104, column: 56, scope: !304, inlinedAt: !305)
!304 = distinct !DISubprogram(name: "~basic_istringstream", scope: !14, file: !14, line: 1104, type: !9, scopeLine: 1104, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!305 = distinct !DILocation(line: 25, column: 1, scope: !278)
!306 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !307)
!307 = distinct !DILocation(line: 1104, column: 56, scope: !302, inlinedAt: !303)
!308 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !309)
!309 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !310)
!310 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !307)
!311 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !309)
!312 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !310)
!313 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !314)
!314 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !310)
!315 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !316)
!316 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !317)
!317 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !318)
!318 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !319)
!319 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !320)
!320 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !310)
!321 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !310)
!322 = !DILocation(line: 1104, column: 56, scope: !304, inlinedAt: !305)
!323 = distinct !DISubprogram(name: "basic_istringstream", scope: !14, file: !14, line: 800, type: !9, scopeLine: 801, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!324 = !DILocation(line: 801, column: 82, scope: !323)
!325 = !DILocation(line: 801, column: 41, scope: !323)
!326 = !DILocation(line: 201, column: 18, scope: !327, inlinedAt: !329)
!327 = distinct !DISubprogram(name: "basic_istream", scope: !328, file: !328, line: 200, type: !9, scopeLine: 201, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!328 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/istream", directory: "")
!329 = distinct !DILocation(line: 801, column: 9, scope: !323)
!330 = !DILocation(line: 201, column: 9, scope: !327, inlinedAt: !329)
!331 = !{!332, !36, i64 8}
!332 = !{!"_ZTSNSt3__113basic_istreamIcNS_11char_traitsIcEEEE", !36, i64 8}
!333 = !DILocation(line: 202, column: 11, scope: !327, inlinedAt: !329)
!334 = !DILocation(line: 599, column: 13, scope: !26, inlinedAt: !335)
!335 = distinct !DILocation(line: 202, column: 11, scope: !327, inlinedAt: !329)
!336 = !DILocation(line: 600, column: 3, scope: !26, inlinedAt: !335)
!337 = !DILocation(line: 600, column: 11, scope: !26, inlinedAt: !335)
!338 = !DILocation(line: 601, column: 3, scope: !26, inlinedAt: !335)
!339 = !DILocation(line: 601, column: 11, scope: !26, inlinedAt: !335)
!340 = !DILocation(line: 327, column: 34, scope: !341, inlinedAt: !342)
!341 = distinct !DISubprogram(name: "basic_stringbuf", scope: !14, file: !14, line: 327, type: !9, scopeLine: 329, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!342 = distinct !DILocation(line: 801, column: 49, scope: !323)
!343 = !DILocation(line: 801, column: 66, scope: !323)
!344 = !DILocation(line: 329, column: 69, scope: !341, inlinedAt: !342)
!345 = !DILocation(line: 329, column: 9, scope: !341, inlinedAt: !342)
!346 = !DILocation(line: 329, column: 54, scope: !341, inlinedAt: !342)
!347 = !DILocation(line: 329, column: 38, scope: !341, inlinedAt: !342)
!348 = !DILocation(line: 420, column: 12, scope: !349, inlinedAt: !350)
!349 = distinct !DISubprogram(name: "str", scope: !14, file: !14, line: 419, type: !9, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!350 = distinct !DILocation(line: 330, column: 5, scope: !341, inlinedAt: !342)
!351 = !DILocation(line: 421, column: 5, scope: !349, inlinedAt: !350)
!352 = !DILocation(line: 331, column: 3, scope: !341, inlinedAt: !342)
!353 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !354)
!354 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !355)
!355 = distinct !DILocation(line: 331, column: 3, scope: !341, inlinedAt: !342)
!356 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !354)
!357 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !355)
!358 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !359)
!359 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !355)
!360 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !361)
!361 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !362)
!362 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !363)
!363 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !364)
!364 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !365)
!365 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !355)
!366 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !355)
!367 = !DILocation(line: 801, column: 83, scope: !323)
!368 = !DILocation(line: 1104, column: 56, scope: !302, inlinedAt: !369)
!369 = distinct !DILocation(line: 1104, column: 56, scope: !304)
!370 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !371)
!371 = distinct !DILocation(line: 1104, column: 56, scope: !302, inlinedAt: !369)
!372 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !373)
!373 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !374)
!374 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !371)
!375 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !373)
!376 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !374)
!377 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !378)
!378 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !374)
!379 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !380)
!380 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !381)
!381 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !382)
!382 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !383)
!383 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !384)
!384 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !374)
!385 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !374)
!386 = !DILocation(line: 1104, column: 56, scope: !304)
!387 = distinct !DISubprogram(name: "fmt_split", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!388 = !DILocation(line: 727, column: 11, scope: !389, inlinedAt: !390)
!389 = distinct !DISubprogram(name: "vector", scope: !60, file: !60, line: 415, type: !9, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!390 = distinct !DILocation(line: 28, column: 28, scope: !387)
!391 = !DILocation(line: 29, column: 3, scope: !387)
!392 = !DILocation(line: 29, column: 21, scope: !387)
!393 = !DILocation(line: 30, column: 3, scope: !387)
!394 = !DILocation(line: 50, column: 95, scope: !395, inlinedAt: !397)
!395 = distinct !DISubprogram(name: "__compressed_pair_elem", scope: !396, file: !396, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!396 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!397 = distinct !DILocation(line: 119, column: 9, scope: !398, inlinedAt: !399)
!398 = distinct !DISubprogram(name: "__compressed_pair<std::__1::__value_init_tag, std::__1::__default_init_tag>", scope: !396, file: !396, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!399 = distinct !DILocation(line: 882, column: 9, scope: !400, inlinedAt: !401)
!400 = distinct !DISubprogram(name: "basic_string", scope: !137, file: !137, line: 880, type: !9, scopeLine: 882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!401 = distinct !DILocation(line: 30, column: 15, scope: !387)
!402 = !DILocation(line: 31, column: 3, scope: !387)
!403 = !DILocation(line: 31, column: 10, scope: !387)
!404 = !DILocation(line: 508, column: 68, scope: !287, inlinedAt: !405)
!405 = distinct !DILocation(line: 547, column: 62, scope: !289, inlinedAt: !406)
!406 = distinct !DILocation(line: 538, column: 66, scope: !291, inlinedAt: !407)
!407 = distinct !DILocation(line: 31, column: 10, scope: !387)
!408 = !DILocation(line: 508, column: 79, scope: !287, inlinedAt: !405)
!409 = !DILocation(line: 508, column: 101, scope: !287, inlinedAt: !405)
!410 = !DILocation(line: 1462, column: 25, scope: !411, inlinedAt: !412)
!411 = distinct !DISubprogram(name: "push_back", scope: !60, file: !60, line: 1461, type: !9, scopeLine: 1461, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!412 = distinct !DILocation(line: 31, column: 44, scope: !387)
!413 = !{!414, !37, i64 8}
!414 = !{!"_ZTSNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEEE", !37, i64 0, !37, i64 8, !415, i64 16}
!415 = !{!"_ZTSNSt3__117__compressed_pairIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEEE", !416, i64 0}
!416 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEELi0ELb0EEE", !37, i64 0}
!417 = !DILocation(line: 1463, column: 21, scope: !411, inlinedAt: !412)
!418 = !{!37, !37, i64 0}
!419 = !DILocation(line: 1463, column: 13, scope: !411, inlinedAt: !412)
!420 = !DILocation(line: 1463, column: 7, scope: !411, inlinedAt: !412)
!421 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !422)
!422 = distinct !DILocation(line: 898, column: 16, scope: !423, inlinedAt: !424)
!423 = distinct !DISubprogram(name: "basic_string", scope: !137, file: !137, line: 896, type: !9, scopeLine: 897, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!424 = distinct !DILocation(line: 173, column: 24, scope: !425, inlinedAt: !426)
!425 = distinct !DISubprogram(name: "construct<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > &>", scope: !155, file: !155, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!426 = distinct !DILocation(line: 296, column: 9, scope: !427, inlinedAt: !428)
!427 = distinct !DISubprogram(name: "construct<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > &, void>", scope: !158, file: !158, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!428 = distinct !DILocation(line: 902, column: 5, scope: !429, inlinedAt: !430)
!429 = distinct !DISubprogram(name: "__construct_one_at_end<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > &>", scope: !60, file: !60, line: 900, type: !9, scopeLine: 900, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!430 = distinct !DILocation(line: 1464, column: 5, scope: !411, inlinedAt: !412)
!431 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !422)
!432 = !DILocation(line: 898, column: 9, scope: !423, inlinedAt: !424)
!433 = !DILocation(line: 899, column: 20, scope: !423, inlinedAt: !424)
!434 = !{i64 0, i64 1, !115, i64 0, i64 1, !115, i64 1, i64 0, !115, i64 1, i64 23, !115, i64 0, i64 8, !435, i64 0, i64 8, !435, i64 8, i64 8, !435, i64 16, i64 8, !418, i64 0, i64 24, !115}
!435 = !{!36, !36, i64 0}
!436 = !DILocation(line: 901, column: 5, scope: !423, inlinedAt: !424)
!437 = !DILocation(line: 1871, column: 29, scope: !438, inlinedAt: !439)
!438 = distinct !DISubprogram(name: "__get_long_pointer", scope: !137, file: !137, line: 1870, type: !9, scopeLine: 1870, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!439 = distinct !DILocation(line: 902, column: 57, scope: !423, inlinedAt: !424)
!440 = !DILocation(line: 1846, column: 29, scope: !441, inlinedAt: !442)
!441 = distinct !DISubprogram(name: "__get_long_size", scope: !137, file: !137, line: 1845, type: !9, scopeLine: 1845, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!442 = distinct !DILocation(line: 902, column: 86, scope: !423, inlinedAt: !424)
!443 = !DILocation(line: 902, column: 7, scope: !423, inlinedAt: !424)
!444 = !DILocation(line: 904, column: 3, scope: !429, inlinedAt: !430)
!445 = !DILocation(line: 882, column: 19, scope: !446, inlinedAt: !447)
!446 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !60, file: !60, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!447 = distinct !DILocation(line: 904, column: 3, scope: !429, inlinedAt: !430)
!448 = !DILocation(line: 903, column: 5, scope: !429, inlinedAt: !430)
!449 = !DILocation(line: 1466, column: 3, scope: !411, inlinedAt: !412)
!450 = !DILocation(line: 1467, column: 13, scope: !411, inlinedAt: !412)
!451 = !DILocation(line: 0, scope: !411, inlinedAt: !412)
!452 = !DILocation(line: 1469, column: 16, scope: !411, inlinedAt: !412)
!453 = !DILocation(line: 1470, column: 1, scope: !411, inlinedAt: !412)
!454 = !DILocation(line: 33, column: 1, scope: !387)
!455 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !456)
!456 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !457)
!457 = distinct !DILocation(line: 33, column: 1, scope: !387)
!458 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !456)
!459 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !457)
!460 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !461)
!461 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !457)
!462 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !463)
!463 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !464)
!464 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !465)
!465 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !466)
!466 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !467)
!467 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !457)
!468 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !457)
!469 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !470)
!470 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !471)
!471 = distinct !DILocation(line: 33, column: 1, scope: !387)
!472 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !470)
!473 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !471)
!474 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !475)
!475 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !471)
!476 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !477)
!477 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !478)
!478 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !479)
!479 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !480)
!480 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !481)
!481 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !471)
!482 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !471)
!483 = !DILocation(line: 1102, column: 56, scope: !484, inlinedAt: !485)
!484 = distinct !DISubprogram(name: "~basic_stringstream", scope: !14, file: !14, line: 1102, type: !9, scopeLine: 1102, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!485 = distinct !DILocation(line: 1102, column: 56, scope: !486, inlinedAt: !487)
!486 = distinct !DISubprogram(name: "~basic_stringstream", scope: !14, file: !14, line: 1102, type: !9, scopeLine: 1102, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!487 = distinct !DILocation(line: 33, column: 1, scope: !387)
!488 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !489)
!489 = distinct !DILocation(line: 1102, column: 56, scope: !484, inlinedAt: !485)
!490 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !491)
!491 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !492)
!492 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !489)
!493 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !491)
!494 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !492)
!495 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !496)
!496 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !492)
!497 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !498)
!498 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !499)
!499 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !500)
!500 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !501)
!501 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !502)
!502 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !492)
!503 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !492)
!504 = !DILocation(line: 1102, column: 56, scope: !486, inlinedAt: !487)
!505 = distinct !DISubprogram(name: "basic_stringstream", scope: !14, file: !14, line: 1015, type: !9, scopeLine: 1017, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!506 = !DILocation(line: 1017, column: 68, scope: !505)
!507 = !DILocation(line: 1017, column: 42, scope: !505)
!508 = !DILocation(line: 201, column: 18, scope: !327, inlinedAt: !509)
!509 = distinct !DILocation(line: 1173, column: 9, scope: !510, inlinedAt: !511)
!510 = distinct !DISubprogram(name: "basic_iostream", scope: !328, file: !328, line: 1172, type: !9, scopeLine: 1173, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!511 = distinct !DILocation(line: 1017, column: 9, scope: !505)
!512 = !DILocation(line: 201, column: 9, scope: !327, inlinedAt: !509)
!513 = !DILocation(line: 202, column: 11, scope: !327, inlinedAt: !509)
!514 = !DILocation(line: 599, column: 13, scope: !26, inlinedAt: !515)
!515 = distinct !DILocation(line: 202, column: 11, scope: !327, inlinedAt: !509)
!516 = !DILocation(line: 600, column: 3, scope: !26, inlinedAt: !515)
!517 = !DILocation(line: 600, column: 11, scope: !26, inlinedAt: !515)
!518 = !DILocation(line: 601, column: 3, scope: !26, inlinedAt: !515)
!519 = !DILocation(line: 601, column: 11, scope: !26, inlinedAt: !515)
!520 = !DILocation(line: 295, column: 41, scope: !521, inlinedAt: !522)
!521 = distinct !DISubprogram(name: "basic_ostream", scope: !22, file: !22, line: 295, type: !9, scopeLine: 295, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!522 = distinct !DILocation(line: 1172, column: 50, scope: !510, inlinedAt: !511)
!523 = !DILocation(line: 1173, column: 46, scope: !510, inlinedAt: !511)
!524 = !DILocation(line: 327, column: 34, scope: !341, inlinedAt: !525)
!525 = distinct !DILocation(line: 1017, column: 50, scope: !505)
!526 = !DILocation(line: 329, column: 69, scope: !341, inlinedAt: !525)
!527 = !DILocation(line: 329, column: 9, scope: !341, inlinedAt: !525)
!528 = !DILocation(line: 329, column: 54, scope: !341, inlinedAt: !525)
!529 = !DILocation(line: 329, column: 38, scope: !341, inlinedAt: !525)
!530 = !DILocation(line: 420, column: 12, scope: !349, inlinedAt: !531)
!531 = distinct !DILocation(line: 330, column: 5, scope: !341, inlinedAt: !525)
!532 = !DILocation(line: 421, column: 5, scope: !349, inlinedAt: !531)
!533 = !DILocation(line: 331, column: 3, scope: !341, inlinedAt: !525)
!534 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !535)
!535 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !536)
!536 = distinct !DILocation(line: 331, column: 3, scope: !341, inlinedAt: !525)
!537 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !535)
!538 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !536)
!539 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !540)
!540 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !536)
!541 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !542)
!542 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !543)
!543 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !544)
!544 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !545)
!545 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !546)
!546 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !536)
!547 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !536)
!548 = !DILocation(line: 1017, column: 69, scope: !505)
!549 = distinct !DISubprogram(name: "getline<char, std::__1::char_traits<char>, std::__1::allocator<char> >", scope: !328, file: !328, line: 1250, type: !9, scopeLine: 1250, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!550 = !DILocation(line: 1252, column: 3, scope: !549)
!551 = !DILocation(line: 1252, column: 51, scope: !549)
!552 = !DILocation(line: 306, column: 65, scope: !553, inlinedAt: !554)
!553 = distinct !DISubprogram(name: "operator bool", scope: !328, file: !328, line: 306, type: !9, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!554 = distinct !DILocation(line: 1253, column: 7, scope: !549)
!555 = !{!556, !557, i64 0}
!556 = !{!"_ZTSNSt3__113basic_istreamIcNS_11char_traitsIcEEE6sentryE", !557, i64 0}
!557 = !{!"bool", !35, i64 0}
!558 = !{i8 0, i8 2}
!559 = !DILocation(line: 1253, column: 7, scope: !549)
!560 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !561)
!561 = distinct !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !563)
!562 = distinct !DISubprogram(name: "size", scope: !137, file: !137, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!563 = distinct !DILocation(line: 3167, column: 26, scope: !564, inlinedAt: !565)
!564 = distinct !DISubprogram(name: "clear", scope: !137, file: !137, line: 3166, type: !9, scopeLine: 3166, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!565 = distinct !DILocation(line: 1257, column: 13, scope: !549)
!566 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !567)
!567 = distinct !DILocation(line: 3168, column: 7, scope: !564, inlinedAt: !565)
!568 = !DILocation(line: 3168, column: 7, scope: !564, inlinedAt: !565)
!569 = !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !563)
!570 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !571)
!571 = distinct !DILocation(line: 3169, column: 26, scope: !564, inlinedAt: !565)
!572 = !DILocation(line: 190, column: 10, scope: !573, inlinedAt: !574)
!573 = distinct !DISubprogram(name: "assign", scope: !229, file: !229, line: 189, type: !9, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!574 = distinct !DILocation(line: 3169, column: 5, scope: !564, inlinedAt: !565)
!575 = !DILocation(line: 1843, column: 30, scope: !576, inlinedAt: !577)
!576 = distinct !DISubprogram(name: "__set_long_size", scope: !137, file: !137, line: 1842, type: !9, scopeLine: 1842, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!577 = distinct !DILocation(line: 3170, column: 5, scope: !564, inlinedAt: !565)
!578 = !DILocation(line: 3171, column: 3, scope: !564, inlinedAt: !565)
!579 = !DILocation(line: 1874, column: 65, scope: !580, inlinedAt: !581)
!580 = distinct !DISubprogram(name: "__get_short_pointer", scope: !137, file: !137, line: 1873, type: !9, scopeLine: 1873, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!581 = distinct !DILocation(line: 3172, column: 26, scope: !564, inlinedAt: !565)
!582 = !DILocation(line: 190, column: 10, scope: !573, inlinedAt: !583)
!583 = distinct !DILocation(line: 3172, column: 5, scope: !564, inlinedAt: !565)
!584 = !DILocation(line: 1833, column: 33, scope: !585, inlinedAt: !586)
!585 = distinct !DISubprogram(name: "__set_short_size", scope: !137, file: !137, line: 1830, type: !9, scopeLine: 1830, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!586 = distinct !DILocation(line: 3173, column: 5, scope: !564, inlinedAt: !565)
!587 = !DILocation(line: 1259, column: 7, scope: !549)
!588 = !DILocation(line: 1258, column: 18, scope: !549)
!589 = !DILocation(line: 1260, column: 42, scope: !549)
!590 = !DILocation(line: 367, column: 54, scope: !591, inlinedAt: !592)
!591 = distinct !DISubprogram(name: "rdbuf", scope: !27, file: !27, line: 367, type: !9, scopeLine: 367, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!592 = distinct !DILocation(line: 619, column: 74, scope: !593, inlinedAt: !594)
!593 = distinct !DISubprogram(name: "rdbuf", scope: !27, file: !27, line: 618, type: !9, scopeLine: 618, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!594 = distinct !DILocation(line: 1260, column: 47, scope: !549)
!595 = !{!33, !37, i64 40}
!596 = !DILocation(line: 184, column: 9, scope: !597, inlinedAt: !599)
!597 = distinct !DISubprogram(name: "sbumpc", scope: !598, file: !598, line: 183, type: !9, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!598 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/streambuf", directory: "")
!599 = distinct !DILocation(line: 1260, column: 56, scope: !549)
!600 = !{!51, !37, i64 24}
!601 = !DILocation(line: 184, column: 20, scope: !597, inlinedAt: !599)
!602 = !{!51, !37, i64 32}
!603 = !DILocation(line: 184, column: 17, scope: !597, inlinedAt: !599)
!604 = !DILocation(line: 185, column: 14, scope: !597, inlinedAt: !599)
!605 = !DILocation(line: 186, column: 45, scope: !597, inlinedAt: !599)
!606 = !DILocation(line: 186, column: 37, scope: !597, inlinedAt: !599)
!607 = !DILocation(line: 263, column: 21, scope: !608, inlinedAt: !609)
!608 = distinct !DISubprogram(name: "to_int_type", scope: !229, file: !229, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!609 = distinct !DILocation(line: 186, column: 12, scope: !597, inlinedAt: !599)
!610 = !DILocation(line: 1261, column: 13, scope: !549)
!611 = !DILocation(line: 266, column: 17, scope: !228, inlinedAt: !612)
!612 = distinct !DILocation(line: 1261, column: 13, scope: !549)
!613 = !DILocation(line: 1289, column: 1, scope: !549)
!614 = !DILocation(line: 1265, column: 9, scope: !549)
!615 = !DILocation(line: 260, column: 22, scope: !616, inlinedAt: !617)
!616 = distinct !DISubprogram(name: "to_char_type", scope: !229, file: !229, line: 259, type: !9, scopeLine: 259, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!617 = distinct !DILocation(line: 1266, column: 23, scope: !549)
!618 = !DILocation(line: 195, column: 17, scope: !619, inlinedAt: !620)
!619 = distinct !DISubprogram(name: "eq", scope: !229, file: !229, line: 194, type: !9, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!620 = distinct !DILocation(line: 1267, column: 13, scope: !549)
!621 = !DILocation(line: 1267, column: 13, scope: !549)
!622 = !DILocation(line: 1269, column: 15, scope: !549)
!623 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !624)
!624 = distinct !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !625)
!625 = distinct !DILocation(line: 1270, column: 19, scope: !549)
!626 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !624)
!627 = !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !625)
!628 = !DILocation(line: 1270, column: 26, scope: !549)
!629 = !DILocation(line: 1270, column: 13, scope: !549)
!630 = !DILocation(line: 1274, column: 7, scope: !549)
!631 = !DILocation(line: 1278, column: 5, scope: !549)
!632 = !DILocation(line: 1280, column: 7, scope: !549)
!633 = !DILocation(line: 0, scope: !634, inlinedAt: !635)
!634 = distinct !DISubprogram(name: "__setstate_nothrow", scope: !27, file: !27, line: 355, type: !9, scopeLine: 355, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!635 = distinct !DILocation(line: 1280, column: 12, scope: !549)
!636 = !DILocation(line: 1281, column: 11, scope: !549)
!637 = !DILocation(line: 512, column: 86, scope: !638, inlinedAt: !639)
!638 = distinct !DISubprogram(name: "exceptions", scope: !27, file: !27, line: 512, type: !9, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!639 = distinct !DILocation(line: 550, column: 71, scope: !640, inlinedAt: !641)
!640 = distinct !DISubprogram(name: "exceptions", scope: !27, file: !27, line: 550, type: !9, scopeLine: 550, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!641 = distinct !DILocation(line: 1281, column: 16, scope: !549)
!642 = !{!33, !34, i64 36}
!643 = !DILocation(line: 1281, column: 29, scope: !549)
!644 = !DILocation(line: 1282, column: 9, scope: !549)
!645 = !DILocation(line: 1275, column: 18, scope: !549)
!646 = !DILocation(line: 1275, column: 11, scope: !549)
!647 = !DILocation(line: 1284, column: 5, scope: !549)
!648 = !DILocation(line: 0, scope: !549)
!649 = !DILocation(line: 1286, column: 5, scope: !549)
!650 = !DILocation(line: 502, column: 79, scope: !651, inlinedAt: !652)
!651 = distinct !DISubprogram(name: "setstate", scope: !27, file: !27, line: 502, type: !9, scopeLine: 502, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!652 = distinct !DILocation(line: 544, column: 68, scope: !653, inlinedAt: !654)
!653 = distinct !DISubprogram(name: "setstate", scope: !27, file: !27, line: 544, type: !9, scopeLine: 544, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!654 = distinct !DILocation(line: 1286, column: 10, scope: !549)
!655 = !DILocation(line: 502, column: 90, scope: !651, inlinedAt: !652)
!656 = !DILocation(line: 502, column: 73, scope: !651, inlinedAt: !652)
!657 = !DILocation(line: 1287, column: 3, scope: !549)
!658 = !DILocation(line: 1288, column: 3, scope: !549)
!659 = !DILocation(line: 1102, column: 56, scope: !484, inlinedAt: !660)
!660 = distinct !DILocation(line: 1102, column: 56, scope: !486)
!661 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !662)
!662 = distinct !DILocation(line: 1102, column: 56, scope: !484, inlinedAt: !660)
!663 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !664)
!664 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !665)
!665 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !662)
!666 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !664)
!667 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !665)
!668 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !669)
!669 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !665)
!670 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !671)
!671 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !672)
!672 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !673)
!673 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !674)
!674 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !675)
!675 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !665)
!676 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !665)
!677 = !DILocation(line: 1102, column: 56, scope: !486)
!678 = distinct !DISubprogram(name: "~vector", scope: !60, file: !60, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!679 = !DILocation(line: 489, column: 18, scope: !680, inlinedAt: !681)
!680 = distinct !DISubprogram(name: "operator()", scope: !60, file: !60, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!681 = distinct !DILocation(line: 501, column: 67, scope: !678)
!682 = !{!414, !37, i64 0}
!683 = !DILocation(line: 489, column: 27, scope: !680, inlinedAt: !681)
!684 = !DILocation(line: 489, column: 11, scope: !680, inlinedAt: !681)
!685 = !DILocation(line: 924, column: 38, scope: !686, inlinedAt: !687)
!686 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !60, file: !60, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!687 = distinct !DILocation(line: 920, column: 5, scope: !688, inlinedAt: !689)
!688 = distinct !DISubprogram(name: "__clear", scope: !60, file: !60, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!689 = distinct !DILocation(line: 490, column: 16, scope: !680, inlinedAt: !681)
!690 = !DILocation(line: 925, column: 23, scope: !686, inlinedAt: !687)
!691 = !DILocation(line: 925, column: 5, scope: !686, inlinedAt: !687)
!692 = !DILocation(line: 926, column: 60, scope: !686, inlinedAt: !687)
!693 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !694)
!694 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !695)
!695 = distinct !DILocation(line: 176, column: 87, scope: !696, inlinedAt: !697)
!696 = distinct !DISubprogram(name: "destroy", scope: !155, file: !155, line: 176, type: !9, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!697 = distinct !DILocation(line: 311, column: 9, scope: !698, inlinedAt: !699)
!698 = distinct !DISubprogram(name: "destroy<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, void>", scope: !158, file: !158, line: 309, type: !9, scopeLine: 309, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!699 = distinct !DILocation(line: 926, column: 7, scope: !686, inlinedAt: !687)
!700 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !694)
!701 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !695)
!702 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !703)
!703 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !695)
!704 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !705)
!705 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !706)
!706 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !707)
!707 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !708)
!708 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !709)
!709 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !695)
!710 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !695)
!711 = !DILocation(line: 492, column: 61, scope: !680, inlinedAt: !681)
!712 = !DILocation(line: 927, column: 18, scope: !686, inlinedAt: !687)
!713 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !714)
!714 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !715)
!715 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !716)
!716 = distinct !DILocation(line: 139, column: 7, scope: !717, inlinedAt: !718)
!717 = distinct !DISubprogram(name: "deallocate", scope: !155, file: !155, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!718 = distinct !DILocation(line: 289, column: 9, scope: !719, inlinedAt: !720)
!719 = distinct !DISubprogram(name: "deallocate", scope: !158, file: !158, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!720 = distinct !DILocation(line: 492, column: 9, scope: !680, inlinedAt: !681)
!721 = !DILocation(line: 493, column: 7, scope: !680, inlinedAt: !681)
!722 = !DILocation(line: 501, column: 95, scope: !678)
!723 = distinct !DISubprogram(name: "fmt_print", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!724 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !725)
!725 = distinct !DILocation(line: 36, column: 13, scope: !723)
!726 = !DILocation(line: 472, column: 18, scope: !90, inlinedAt: !727)
!727 = distinct !DILocation(line: 780, column: 9, scope: !728, inlinedAt: !729)
!728 = distinct !DISubprogram(name: "left", scope: !27, file: !27, line: 779, type: !9, scopeLine: 779, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!729 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !725)
!730 = !DILocation(line: 469, column: 83, scope: !96, inlinedAt: !731)
!731 = distinct !DILocation(line: 473, column: 3, scope: !90, inlinedAt: !727)
!732 = !DILocation(line: 474, column: 15, scope: !90, inlinedAt: !727)
!733 = !DILocation(line: 204, column: 5, scope: !74, inlinedAt: !734)
!734 = distinct !DILocation(line: 36, column: 26, scope: !723)
!735 = !DILocation(line: 493, column: 20, scope: !78, inlinedAt: !736)
!736 = distinct !DILocation(line: 204, column: 10, scope: !74, inlinedAt: !734)
!737 = !DILocation(line: 494, column: 18, scope: !78, inlinedAt: !736)
!738 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !739)
!739 = distinct !DILocation(line: 1883, column: 12, scope: !740, inlinedAt: !741)
!740 = distinct !DISubprogram(name: "__get_pointer", scope: !137, file: !137, line: 1882, type: !9, scopeLine: 1882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!741 = distinct !DILocation(line: 1597, column: 30, scope: !742, inlinedAt: !743)
!742 = distinct !DISubprogram(name: "data", scope: !137, file: !137, line: 1596, type: !9, scopeLine: 1596, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!743 = distinct !DILocation(line: 926, column: 52, scope: !744, inlinedAt: !745)
!744 = distinct !DISubprogram(name: "operator<<<char, std::__1::char_traits<char>, std::__1::allocator<char> >", scope: !22, file: !22, line: 925, type: !9, scopeLine: 925, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!745 = distinct !DILocation(line: 36, column: 43, scope: !723)
!746 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !739)
!747 = !DILocation(line: 1883, column: 12, scope: !740, inlinedAt: !741)
!748 = !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !749)
!749 = distinct !DILocation(line: 926, column: 66, scope: !744, inlinedAt: !745)
!750 = !DILocation(line: 926, column: 10, scope: !744, inlinedAt: !745)
!751 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !752)
!752 = distinct !DILocation(line: 36, column: 51, scope: !723)
!753 = !DILocation(line: 472, column: 18, scope: !90, inlinedAt: !754)
!754 = distinct !DILocation(line: 785, column: 9, scope: !755, inlinedAt: !756)
!755 = distinct !DISubprogram(name: "right", scope: !27, file: !27, line: 784, type: !9, scopeLine: 784, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!756 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !752)
!757 = !DILocation(line: 469, column: 83, scope: !96, inlinedAt: !758)
!758 = distinct !DILocation(line: 473, column: 3, scope: !90, inlinedAt: !754)
!759 = !DILocation(line: 474, column: 15, scope: !90, inlinedAt: !754)
!760 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !761)
!761 = distinct !DILocation(line: 37, column: 13, scope: !723)
!762 = !DILocation(line: 472, column: 18, scope: !90, inlinedAt: !763)
!763 = distinct !DILocation(line: 810, column: 9, scope: !764, inlinedAt: !765)
!764 = distinct !DISubprogram(name: "scientific", scope: !27, file: !27, line: 809, type: !9, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!765 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !761)
!766 = !DILocation(line: 469, column: 83, scope: !96, inlinedAt: !767)
!767 = distinct !DILocation(line: 473, column: 3, scope: !90, inlinedAt: !763)
!768 = !DILocation(line: 474, column: 15, scope: !90, inlinedAt: !763)
!769 = !DILocation(line: 179, column: 5, scope: !100, inlinedAt: !770)
!770 = distinct !DILocation(line: 37, column: 32, scope: !723)
!771 = !DILocation(line: 483, column: 20, scope: !103, inlinedAt: !772)
!772 = distinct !DILocation(line: 179, column: 10, scope: !100, inlinedAt: !770)
!773 = !DILocation(line: 484, column: 18, scope: !103, inlinedAt: !772)
!774 = !DILocation(line: 37, column: 56, scope: !723)
!775 = !DILocation(line: 892, column: 12, scope: !776, inlinedAt: !777)
!776 = distinct !DISubprogram(name: "endl<char, std::__1::char_traits<char> >", scope: !22, file: !22, line: 891, type: !9, scopeLine: 891, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!777 = distinct !DILocation(line: 242, column: 12, scope: !778, inlinedAt: !779)
!778 = distinct !DISubprogram(name: "operator<<", scope: !22, file: !22, line: 241, type: !9, scopeLine: 241, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!779 = distinct !DILocation(line: 37, column: 61, scope: !723)
!780 = !DILocation(line: 646, column: 44, scope: !233, inlinedAt: !781)
!781 = distinct !DILocation(line: 892, column: 17, scope: !776, inlinedAt: !777)
!782 = !DILocation(line: 186, column: 42, scope: !236, inlinedAt: !783)
!783 = distinct !DILocation(line: 646, column: 10, scope: !233, inlinedAt: !781)
!784 = !DILocation(line: 583, column: 66, scope: !240, inlinedAt: !785)
!785 = distinct !DILocation(line: 646, column: 54, scope: !233, inlinedAt: !781)
!786 = !DILocation(line: 647, column: 1, scope: !233, inlinedAt: !781)
!787 = !DILocation(line: 646, column: 3, scope: !233, inlinedAt: !781)
!788 = !DILocation(line: 892, column: 8, scope: !776, inlinedAt: !777)
!789 = !DILocation(line: 893, column: 8, scope: !776, inlinedAt: !777)
!790 = !DILocation(line: 38, column: 1, scope: !723)
!791 = distinct !DISubprogram(name: "fmt_bool", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!792 = !DILocation(line: 41, column: 3, scope: !791)
!793 = !DILocation(line: 901, column: 110, scope: !13, inlinedAt: !794)
!794 = distinct !DILocation(line: 41, column: 22, scope: !791)
!795 = !DILocation(line: 901, column: 81, scope: !13, inlinedAt: !794)
!796 = !DILocation(line: 218, column: 111, scope: !21, inlinedAt: !797)
!797 = distinct !DILocation(line: 901, column: 49, scope: !13, inlinedAt: !794)
!798 = !DILocation(line: 219, column: 11, scope: !21, inlinedAt: !797)
!799 = !DILocation(line: 599, column: 13, scope: !26, inlinedAt: !800)
!800 = distinct !DILocation(line: 219, column: 11, scope: !21, inlinedAt: !797)
!801 = !DILocation(line: 600, column: 3, scope: !26, inlinedAt: !800)
!802 = !DILocation(line: 600, column: 11, scope: !26, inlinedAt: !800)
!803 = !DILocation(line: 601, column: 3, scope: !26, inlinedAt: !800)
!804 = !DILocation(line: 601, column: 11, scope: !26, inlinedAt: !800)
!805 = !DILocation(line: 325, column: 34, scope: !42, inlinedAt: !806)
!806 = distinct !DILocation(line: 901, column: 89, scope: !13, inlinedAt: !794)
!807 = !DILocation(line: 901, column: 111, scope: !13, inlinedAt: !794)
!808 = !DILocation(line: 0, scope: !791)
!809 = !DILocation(line: 325, column: 109, scope: !42, inlinedAt: !806)
!810 = !DILocation(line: 325, column: 94, scope: !42, inlinedAt: !806)
!811 = !DILocation(line: 325, column: 78, scope: !42, inlinedAt: !806)
!812 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !813)
!813 = distinct !DILocation(line: 42, column: 6, scope: !791)
!814 = !DILocation(line: 464, column: 18, scope: !216, inlinedAt: !815)
!815 = distinct !DILocation(line: 705, column: 9, scope: !816, inlinedAt: !817)
!816 = distinct !DISubprogram(name: "boolalpha", scope: !27, file: !27, line: 704, type: !9, scopeLine: 704, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!817 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !813)
!818 = !DILocation(line: 465, column: 15, scope: !216, inlinedAt: !815)
!819 = !DILocation(line: 42, column: 24, scope: !791)
!820 = !DILocation(line: 726, column: 10, scope: !117, inlinedAt: !821)
!821 = distinct !DILocation(line: 42, column: 29, scope: !791)
!822 = !DILocation(line: 726, column: 3, scope: !117, inlinedAt: !821)
!823 = !DILocation(line: 252, column: 10, scope: !87, inlinedAt: !824)
!824 = distinct !DILocation(line: 42, column: 36, scope: !791)
!825 = !DILocation(line: 469, column: 71, scope: !96, inlinedAt: !826)
!826 = distinct !DILocation(line: 710, column: 9, scope: !827, inlinedAt: !828)
!827 = distinct !DISubprogram(name: "noboolalpha", scope: !27, file: !27, line: 709, type: !9, scopeLine: 709, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!828 = distinct !DILocation(line: 252, column: 5, scope: !87, inlinedAt: !824)
!829 = !DILocation(line: 469, column: 83, scope: !96, inlinedAt: !826)
!830 = !DILocation(line: 42, column: 56, scope: !791)
!831 = !DILocation(line: 955, column: 64, scope: !71, inlinedAt: !832)
!832 = distinct !DILocation(line: 43, column: 13, scope: !791)
!833 = !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !834)
!834 = distinct !DILocation(line: 1103, column: 56, scope: !130, inlinedAt: !835)
!835 = distinct !DILocation(line: 44, column: 1, scope: !791)
!836 = !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !837)
!837 = distinct !DILocation(line: 1103, column: 56, scope: !128, inlinedAt: !834)
!838 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !839)
!839 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !840)
!840 = distinct !DILocation(line: 1101, column: 56, scope: !133, inlinedAt: !837)
!841 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !839)
!842 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !840)
!843 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !844)
!844 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !840)
!845 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !846)
!846 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !847)
!847 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !848)
!848 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !849)
!849 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !850)
!850 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !840)
!851 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !840)
!852 = !DILocation(line: 1103, column: 56, scope: !130, inlinedAt: !835)
!853 = !DILocation(line: 44, column: 1, scope: !791)
!854 = distinct !DISubprogram(name: "__put_character_sequence<char, std::__1::char_traits<char> >", scope: !22, file: !22, line: 667, type: !9, scopeLine: 667, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!855 = !DILocation(line: 671, column: 5, scope: !854)
!856 = !DILocation(line: 671, column: 53, scope: !854)
!857 = !DILocation(line: 309, column: 65, scope: !858, inlinedAt: !859)
!858 = distinct !DISubprogram(name: "operator bool", scope: !22, file: !22, line: 309, type: !9, scopeLine: 309, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!859 = distinct !DILocation(line: 672, column: 9, scope: !854)
!860 = !{!861, !557, i64 0}
!861 = !{!"_ZTSNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryE", !557, i64 0, !37, i64 8}
!862 = !DILocation(line: 672, column: 9, scope: !854)
!863 = !DILocation(line: 53, column: 84, scope: !864, inlinedAt: !866)
!864 = distinct !DISubprogram(name: "ostreambuf_iterator", scope: !865, file: !865, line: 53, type: !9, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!865 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/ostreambuf_iterator.h", directory: "")
!866 = distinct !DILocation(line: 675, column: 15, scope: !854)
!867 = !DILocation(line: 367, column: 54, scope: !591, inlinedAt: !868)
!868 = distinct !DILocation(line: 619, column: 74, scope: !593, inlinedAt: !869)
!869 = distinct !DILocation(line: 53, column: 88, scope: !864, inlinedAt: !866)
!870 = !DILocation(line: 455, column: 82, scope: !871, inlinedAt: !872)
!871 = distinct !DISubprogram(name: "flags", scope: !27, file: !27, line: 455, type: !9, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!872 = distinct !DILocation(line: 677, column: 21, scope: !854)
!873 = !DILocation(line: 651, column: 52, scope: !874, inlinedAt: !875)
!874 = distinct !DISubprogram(name: "fill", scope: !27, file: !27, line: 650, type: !9, scopeLine: 650, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!875 = distinct !DILocation(line: 680, column: 20, scope: !854)
!876 = !DILocation(line: 266, column: 17, scope: !228, inlinedAt: !877)
!877 = distinct !DILocation(line: 651, column: 7, scope: !874, inlinedAt: !875)
!878 = !DILocation(line: 651, column: 7, scope: !874, inlinedAt: !875)
!879 = !DILocation(line: 646, column: 44, scope: !233, inlinedAt: !880)
!880 = distinct !DILocation(line: 652, column: 15, scope: !874, inlinedAt: !875)
!881 = !DILocation(line: 186, column: 42, scope: !236, inlinedAt: !882)
!882 = distinct !DILocation(line: 646, column: 10, scope: !233, inlinedAt: !880)
!883 = !DILocation(line: 583, column: 66, scope: !240, inlinedAt: !884)
!884 = distinct !DILocation(line: 646, column: 54, scope: !233, inlinedAt: !880)
!885 = !DILocation(line: 647, column: 1, scope: !233, inlinedAt: !880)
!886 = !DILocation(line: 646, column: 3, scope: !233, inlinedAt: !880)
!887 = !DILocation(line: 652, column: 15, scope: !874, inlinedAt: !875)
!888 = !DILocation(line: 652, column: 13, scope: !874, inlinedAt: !875)
!889 = !DILocation(line: 652, column: 5, scope: !874, inlinedAt: !875)
!890 = !DILocation(line: 653, column: 10, scope: !874, inlinedAt: !875)
!891 = !DILocation(line: 677, column: 29, scope: !854)
!892 = !DILocation(line: 677, column: 54, scope: !854)
!893 = !DILocation(line: 677, column: 15, scope: !854)
!894 = !DILocation(line: 674, column: 11, scope: !854)
!895 = !DILocation(line: 63, column: 72, scope: !896, inlinedAt: !897)
!896 = distinct !DISubprogram(name: "failed", scope: !865, file: !865, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!897 = distinct !DILocation(line: 681, column: 16, scope: !854)
!898 = !DILocation(line: 682, column: 9, scope: !854)
!899 = !DILocation(line: 502, column: 79, scope: !651, inlinedAt: !900)
!900 = distinct !DILocation(line: 544, column: 68, scope: !653, inlinedAt: !901)
!901 = distinct !DILocation(line: 682, column: 14, scope: !854)
!902 = !DILocation(line: 502, column: 90, scope: !651, inlinedAt: !900)
!903 = !DILocation(line: 502, column: 73, scope: !651, inlinedAt: !900)
!904 = !DILocation(line: 690, column: 1, scope: !854)
!905 = !DILocation(line: 685, column: 3, scope: !854)
!906 = !DILocation(line: 686, column: 5, scope: !854)
!907 = !DILocation(line: 686, column: 10, scope: !854)
!908 = !DILocation(line: 687, column: 3, scope: !854)
!909 = !DILocation(line: 689, column: 3, scope: !854)
!910 = distinct !DISubprogram(name: "__pad_and_output<char, std::__1::char_traits<char> >", scope: !911, file: !911, line: 1240, type: !9, scopeLine: 1246, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!911 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/locale", directory: "")
!912 = !DILocation(line: 1247, column: 19, scope: !910)
!913 = !DILocation(line: 1247, column: 7, scope: !910)
!914 = !DILocation(line: 1249, column: 26, scope: !910)
!915 = !DILocation(line: 490, column: 74, scope: !916, inlinedAt: !917)
!916 = distinct !DISubprogram(name: "width", scope: !27, file: !27, line: 490, type: !9, scopeLine: 490, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!917 = distinct !DILocation(line: 1250, column: 27, scope: !910)
!918 = !DILocation(line: 1251, column: 12, scope: !910)
!919 = !DILocation(line: 1251, column: 7, scope: !910)
!920 = !DILocation(line: 1255, column: 26, scope: !910)
!921 = !DILocation(line: 1256, column: 12, scope: !910)
!922 = !DILocation(line: 1256, column: 7, scope: !910)
!923 = !DILocation(line: 219, column: 12, scope: !924, inlinedAt: !925)
!924 = distinct !DISubprogram(name: "sputn", scope: !598, file: !598, line: 218, type: !9, scopeLine: 218, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!925 = distinct !DILocation(line: 1257, column: 22, scope: !910)
!926 = !DILocation(line: 1257, column: 40, scope: !910)
!927 = !DILocation(line: 1257, column: 9, scope: !910)
!928 = !DILocation(line: 1262, column: 12, scope: !910)
!929 = !DILocation(line: 1262, column: 7, scope: !910)
!930 = !DILocation(line: 1263, column: 5, scope: !910)
!931 = !DILocation(line: 1788, column: 99, scope: !932, inlinedAt: !933)
!932 = distinct !DISubprogram(name: "__fits_in_sso", scope: !137, file: !137, line: 1788, type: !9, scopeLine: 1788, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!933 = distinct !DILocation(line: 2256, column: 7, scope: !934, inlinedAt: !935)
!934 = distinct !DISubprogram(name: "__init", scope: !137, file: !137, line: 2249, type: !9, scopeLine: 2249, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!935 = distinct !DILocation(line: 983, column: 5, scope: !936, inlinedAt: !937)
!936 = distinct !DISubprogram(name: "basic_string", scope: !137, file: !137, line: 981, type: !9, scopeLine: 982, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!937 = distinct !DILocation(line: 1263, column: 35, scope: !910)
!938 = !DILocation(line: 2256, column: 7, scope: !934, inlinedAt: !935)
!939 = !DILocation(line: 1937, column: 30, scope: !940, inlinedAt: !941)
!940 = distinct !DISubprogram(name: "__align_it<8UL>", scope: !137, file: !137, line: 1936, type: !9, scopeLine: 1936, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!941 = distinct !DILocation(line: 1947, column: 9, scope: !942, inlinedAt: !943)
!942 = distinct !DISubprogram(name: "__recommend", scope: !137, file: !137, line: 1942, type: !9, scopeLine: 1942, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!943 = distinct !DILocation(line: 2260, column: 61, scope: !934, inlinedAt: !935)
!944 = !DILocation(line: 1947, column: 106, scope: !942, inlinedAt: !943)
!945 = !DILocation(line: 1948, column: 17, scope: !942, inlinedAt: !943)
!946 = !DILocation(line: 1948, column: 9, scope: !942, inlinedAt: !943)
!947 = !DILocation(line: 2260, column: 78, scope: !934, inlinedAt: !935)
!948 = !DILocation(line: 271, column: 10, scope: !949, inlinedAt: !950)
!949 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !148, file: !148, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!950 = distinct !DILocation(line: 295, column: 10, scope: !951, inlinedAt: !952)
!951 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !148, file: !148, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!952 = distinct !DILocation(line: 125, column: 32, scope: !953, inlinedAt: !954)
!953 = distinct !DISubprogram(name: "allocate", scope: !155, file: !155, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!954 = distinct !DILocation(line: 55, column: 19, scope: !955, inlinedAt: !957)
!955 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<char> >", scope: !956, file: !956, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!956 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!957 = distinct !DILocation(line: 2260, column: 25, scope: !934, inlinedAt: !935)
!958 = !DILocation(line: 1865, column: 22, scope: !959, inlinedAt: !960)
!959 = distinct !DISubprogram(name: "__set_long_pointer", scope: !137, file: !137, line: 1864, type: !9, scopeLine: 1864, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!960 = distinct !DILocation(line: 2263, column: 5, scope: !934, inlinedAt: !935)
!961 = !DILocation(line: 1865, column: 30, scope: !959, inlinedAt: !960)
!962 = !DILocation(line: 1857, column: 33, scope: !963, inlinedAt: !964)
!963 = distinct !DISubprogram(name: "__set_long_cap", scope: !137, file: !137, line: 1855, type: !9, scopeLine: 1855, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!964 = distinct !DILocation(line: 2264, column: 5, scope: !934, inlinedAt: !935)
!965 = !DILocation(line: 1843, column: 22, scope: !576, inlinedAt: !966)
!966 = distinct !DILocation(line: 2265, column: 5, scope: !934, inlinedAt: !935)
!967 = !DILocation(line: 1843, column: 30, scope: !576, inlinedAt: !966)
!968 = !DILocation(line: 27, column: 3, scope: !969, inlinedAt: !971)
!969 = distinct !DISubprogram(name: "__fill_n<char *, unsigned long, char>", scope: !970, file: !970, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!970 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/fill_n.h", directory: "")
!971 = distinct !DILocation(line: 35, column: 10, scope: !972, inlinedAt: !973)
!972 = distinct !DISubprogram(name: "fill_n<char *, unsigned long, char>", scope: !970, file: !970, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!973 = distinct !DILocation(line: 252, column: 5, scope: !974, inlinedAt: !975)
!974 = distinct !DISubprogram(name: "assign", scope: !229, file: !229, line: 251, type: !9, scopeLine: 251, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!975 = distinct !DILocation(line: 2267, column: 3, scope: !934, inlinedAt: !935)
!976 = !DILocation(line: 1832, column: 35, scope: !585, inlinedAt: !977)
!977 = distinct !DILocation(line: 2257, column: 5, scope: !934, inlinedAt: !935)
!978 = !DILocation(line: 1832, column: 33, scope: !585, inlinedAt: !977)
!979 = !DILocation(line: 1833, column: 33, scope: !585, inlinedAt: !977)
!980 = !DILocation(line: 1874, column: 65, scope: !580, inlinedAt: !981)
!981 = distinct !DILocation(line: 2258, column: 11, scope: !934, inlinedAt: !935)
!982 = !DILocation(line: 28, column: 14, scope: !969, inlinedAt: !971)
!983 = !DILocation(line: 2268, column: 23, scope: !934, inlinedAt: !935)
!984 = !DILocation(line: 190, column: 10, scope: !573, inlinedAt: !985)
!985 = distinct !DILocation(line: 2268, column: 3, scope: !934, inlinedAt: !935)
!986 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !987)
!987 = distinct !DILocation(line: 1880, column: 12, scope: !988, inlinedAt: !989)
!988 = distinct !DISubprogram(name: "__get_pointer", scope: !137, file: !137, line: 1879, type: !9, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!989 = distinct !DILocation(line: 1601, column: 30, scope: !990, inlinedAt: !991)
!990 = distinct !DISubprogram(name: "data", scope: !137, file: !137, line: 1600, type: !9, scopeLine: 1600, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!991 = distinct !DILocation(line: 1264, column: 33, scope: !910)
!992 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !987)
!993 = !DILocation(line: 1880, column: 12, scope: !988, inlinedAt: !989)
!994 = !DILocation(line: 219, column: 12, scope: !924, inlinedAt: !995)
!995 = distinct !DILocation(line: 1264, column: 22, scope: !910)
!996 = !DILocation(line: 1264, column: 47, scope: !910)
!997 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !998)
!998 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !999)
!999 = distinct !DILocation(line: 1268, column: 3, scope: !910)
!1000 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !998)
!1001 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !999)
!1002 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !1003)
!1003 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !999)
!1004 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !1005)
!1005 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !1007)
!1007 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !1008)
!1008 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !1009)
!1009 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !999)
!1010 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !999)
!1011 = !DILocation(line: 1268, column: 3, scope: !910)
!1012 = !DILocation(line: 1278, column: 1, scope: !910)
!1013 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !1014)
!1014 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 1268, column: 3, scope: !910)
!1016 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !1014)
!1017 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !1015)
!1018 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !1019)
!1019 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !1015)
!1020 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !1021)
!1021 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !1022)
!1022 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !1024)
!1024 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !1025)
!1025 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !1015)
!1026 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !1015)
!1027 = !DILocation(line: 1269, column: 15, scope: !910)
!1028 = !DILocation(line: 1270, column: 12, scope: !910)
!1029 = !DILocation(line: 1270, column: 7, scope: !910)
!1030 = !DILocation(line: 219, column: 12, scope: !924, inlinedAt: !1031)
!1031 = distinct !DILocation(line: 1271, column: 22, scope: !910)
!1032 = !DILocation(line: 1271, column: 40, scope: !910)
!1033 = !DILocation(line: 1271, column: 9, scope: !910)
!1034 = !DILocation(line: 494, column: 18, scope: !78, inlinedAt: !1035)
!1035 = distinct !DILocation(line: 1276, column: 9, scope: !910)
!1036 = !DILocation(line: 1277, column: 3, scope: !910)
!1037 = !DILocation(line: 0, scope: !910)
!1038 = distinct !DISubprogram(name: "__throw_length_error", scope: !137, file: !137, line: 2112, type: !9, scopeLine: 2112, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1039 = !DILocation(line: 2113, column: 5, scope: !1038)
!1040 = distinct !DISubprogram(name: "__throw_length_error", scope: !1041, file: !1041, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1041 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!1042 = !DILocation(line: 241, column: 3, scope: !1040)
!1043 = !DILocation(line: 241, column: 9, scope: !1040)
!1044 = !DILocation(line: 245, column: 1, scope: !1040)
!1045 = distinct !DISubprogram(name: "length_error", scope: !1041, file: !1041, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1046 = !DILocation(line: 152, column: 66, scope: !1045)
!1047 = !DILocation(line: 152, column: 83, scope: !1045)
!1048 = !DILocation(line: 152, column: 84, scope: !1045)
!1049 = distinct !DISubprogram(name: "__throw_bad_array_new_length", scope: !148, file: !148, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1050 = !DILocation(line: 174, column: 3, scope: !1049)
!1051 = !DILocation(line: 174, column: 9, scope: !1049)
!1052 = distinct !DISubprogram(name: "__init_buf_ptrs", scope: !14, file: !14, line: 626, type: !9, scopeLine: 626, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1053 = !DILocation(line: 627, column: 3, scope: !1052)
!1054 = !DILocation(line: 627, column: 40, scope: !1052)
!1055 = !{!50, !37, i64 88}
!1056 = !DILocation(line: 628, column: 65, scope: !1052)
!1057 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !1058)
!1058 = distinct !DILocation(line: 1880, column: 12, scope: !988, inlinedAt: !1059)
!1059 = distinct !DILocation(line: 1601, column: 30, scope: !990, inlinedAt: !1060)
!1060 = distinct !DILocation(line: 628, column: 72, scope: !1052)
!1061 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !1058)
!1062 = !DILocation(line: 1880, column: 12, scope: !988, inlinedAt: !1059)
!1063 = !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !1064)
!1064 = distinct !DILocation(line: 629, column: 49, scope: !1052)
!1065 = !DILocation(line: 639, column: 7, scope: !1052)
!1066 = !DILocation(line: 630, column: 7, scope: !1052)
!1067 = !DILocation(line: 630, column: 15, scope: !1052)
!1068 = !DILocation(line: 631, column: 20, scope: !1052)
!1069 = !DILocation(line: 631, column: 11, scope: !1052)
!1070 = !DILocation(line: 236, column: 5, scope: !1071, inlinedAt: !1072)
!1071 = distinct !DISubprogram(name: "setg", scope: !598, file: !598, line: 235, type: !9, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1072 = distinct !DILocation(line: 632, column: 11, scope: !1052)
!1073 = !DILocation(line: 236, column: 13, scope: !1071, inlinedAt: !1072)
!1074 = !{!51, !37, i64 16}
!1075 = !DILocation(line: 237, column: 5, scope: !1071, inlinedAt: !1072)
!1076 = !DILocation(line: 237, column: 13, scope: !1071, inlinedAt: !1072)
!1077 = !DILocation(line: 238, column: 5, scope: !1071, inlinedAt: !1072)
!1078 = !DILocation(line: 238, column: 13, scope: !1071, inlinedAt: !1072)
!1079 = !DILocation(line: 633, column: 3, scope: !1052)
!1080 = !DILocation(line: 634, column: 15, scope: !1052)
!1081 = !DILocation(line: 634, column: 7, scope: !1052)
!1082 = !DILocation(line: 635, column: 20, scope: !1052)
!1083 = !DILocation(line: 635, column: 11, scope: !1052)
!1084 = !DILocation(line: 1192, column: 13, scope: !1085, inlinedAt: !1086)
!1085 = distinct !DISubprogram(name: "capacity", scope: !137, file: !137, line: 1191, type: !9, scopeLine: 1191, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1086 = distinct !DILocation(line: 636, column: 26, scope: !1052)
!1087 = !DILocation(line: 1196, column: 84, scope: !1088, inlinedAt: !1089)
!1088 = distinct !DISubprogram(name: "resize", scope: !137, file: !137, line: 1196, type: !9, scopeLine: 1196, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1089 = distinct !DILocation(line: 636, column: 12, scope: !1052)
!1090 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !1091)
!1091 = distinct !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !1092)
!1092 = distinct !DILocation(line: 637, column: 40, scope: !1052)
!1093 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !1091)
!1094 = !DILocation(line: 1177, column: 12, scope: !562, inlinedAt: !1092)
!1095 = !DILocation(line: 637, column: 31, scope: !1052)
!1096 = !DILocation(line: 251, column: 15, scope: !1097, inlinedAt: !1098)
!1097 = distinct !DISubprogram(name: "setp", scope: !598, file: !598, line: 250, type: !9, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1098 = distinct !DILocation(line: 637, column: 11, scope: !1052)
!1099 = !DILocation(line: 251, column: 23, scope: !1097, inlinedAt: !1098)
!1100 = !{!51, !37, i64 48}
!1101 = !DILocation(line: 251, column: 5, scope: !1097, inlinedAt: !1098)
!1102 = !DILocation(line: 251, column: 13, scope: !1097, inlinedAt: !1098)
!1103 = !{!51, !37, i64 40}
!1104 = !DILocation(line: 252, column: 5, scope: !1097, inlinedAt: !1098)
!1105 = !DILocation(line: 252, column: 23, scope: !1097, inlinedAt: !1098)
!1106 = !{!51, !37, i64 56}
!1107 = !DILocation(line: 638, column: 9, scope: !1052)
!1108 = !DILocation(line: 638, column: 17, scope: !1052)
!1109 = !DILocation(line: 639, column: 19, scope: !1052)
!1110 = !DILocation(line: 246, column: 71, scope: !1111, inlinedAt: !1112)
!1111 = distinct !DISubprogram(name: "pbump", scope: !598, file: !598, line: 246, type: !9, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1112 = distinct !DILocation(line: 640, column: 15, scope: !1052)
!1113 = !DILocation(line: 0, scope: !1052)
!1114 = !DILocation(line: 643, column: 16, scope: !1052)
!1115 = !DILocation(line: 643, column: 11, scope: !1052)
!1116 = !DILocation(line: 246, column: 71, scope: !1111, inlinedAt: !1117)
!1117 = distinct !DILocation(line: 644, column: 15, scope: !1052)
!1118 = !DILocation(line: 644, column: 9, scope: !1052)
!1119 = !DILocation(line: 647, column: 1, scope: !1052)
!1120 = distinct !DISubprogram(name: "__push_back_slow_path<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > &>", scope: !60, file: !60, line: 1449, type: !9, scopeLine: 1449, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1121 = !DILocation(line: 907, column: 18, scope: !1122, inlinedAt: !1123)
!1122 = distinct !DISubprogram(name: "__alloc", scope: !60, file: !60, line: 906, type: !9, scopeLine: 906, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1123 = distinct !DILocation(line: 1450, column: 31, scope: !1120)
!1124 = !DILocation(line: 1451, column: 3, scope: !1120)
!1125 = !DILocation(line: 595, column: 41, scope: !1126, inlinedAt: !1127)
!1126 = distinct !DISubprogram(name: "size", scope: !60, file: !60, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1127 = distinct !DILocation(line: 1451, column: 63, scope: !1120)
!1128 = !DILocation(line: 595, column: 56, scope: !1126, inlinedAt: !1127)
!1129 = !DILocation(line: 595, column: 48, scope: !1126, inlinedAt: !1127)
!1130 = !DILocation(line: 1451, column: 70, scope: !1120)
!1131 = !DILocation(line: 1039, column: 18, scope: !1132, inlinedAt: !1133)
!1132 = distinct !DISubprogram(name: "__recommend", scope: !60, file: !60, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1133 = distinct !DILocation(line: 1451, column: 51, scope: !1120)
!1134 = !DILocation(line: 1039, column: 7, scope: !1132, inlinedAt: !1133)
!1135 = !DILocation(line: 1040, column: 11, scope: !1132, inlinedAt: !1133)
!1136 = !DILocation(line: 598, column: 35, scope: !1137, inlinedAt: !1138)
!1137 = distinct !DISubprogram(name: "capacity", scope: !60, file: !60, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1138 = distinct !DILocation(line: 1041, column: 27, scope: !1132, inlinedAt: !1133)
!1139 = !DILocation(line: 598, column: 47, scope: !1137, inlinedAt: !1138)
!1140 = !DILocation(line: 1042, column: 13, scope: !1132, inlinedAt: !1133)
!1141 = !DILocation(line: 1042, column: 7, scope: !1132, inlinedAt: !1133)
!1142 = !DILocation(line: 339, column: 7, scope: !1143, inlinedAt: !1145)
!1143 = distinct !DISubprogram(name: "__split_buffer", scope: !1144, file: !1144, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1144 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!1145 = distinct !DILocation(line: 1451, column: 47, scope: !1120)
!1146 = !DILocation(line: 119, column: 74, scope: !1147, inlinedAt: !1148)
!1147 = distinct !DISubprogram(name: "__compressed_pair<std::nullptr_t, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &>", scope: !396, file: !396, line: 118, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1148 = distinct !DILocation(line: 339, column: 7, scope: !1143, inlinedAt: !1145)
!1149 = !DILocation(line: 54, column: 9, scope: !1150, inlinedAt: !1151)
!1150 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > &, void>", scope: !396, file: !396, line: 53, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1151 = distinct !DILocation(line: 119, column: 42, scope: !1147, inlinedAt: !1148)
!1152 = !DILocation(line: 340, column: 13, scope: !1143, inlinedAt: !1145)
!1153 = !DILocation(line: 340, column: 7, scope: !1143, inlinedAt: !1145)
!1154 = !DILocation(line: 120, column: 13, scope: !1155, inlinedAt: !1156)
!1155 = distinct !DISubprogram(name: "allocate", scope: !155, file: !155, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1156 = distinct !DILocation(line: 55, column: 19, scope: !1157, inlinedAt: !1158)
!1157 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > >", scope: !956, file: !956, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1158 = distinct !DILocation(line: 343, column: 25, scope: !1143, inlinedAt: !1145)
!1159 = !DILocation(line: 120, column: 9, scope: !1155, inlinedAt: !1156)
!1160 = !DILocation(line: 121, column: 7, scope: !1155, inlinedAt: !1156)
!1161 = !DILocation(line: 125, column: 59, scope: !1155, inlinedAt: !1156)
!1162 = !DILocation(line: 271, column: 10, scope: !949, inlinedAt: !1163)
!1163 = distinct !DILocation(line: 295, column: 10, scope: !951, inlinedAt: !1164)
!1164 = distinct !DILocation(line: 125, column: 32, scope: !1155, inlinedAt: !1156)
!1165 = !DILocation(line: 0, scope: !1143, inlinedAt: !1145)
!1166 = !{!1167, !37, i64 0}
!1167 = !{!"_ZTSNSt3__114__split_bufferINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS6_EEEE", !37, i64 0, !37, i64 8, !37, i64 16, !1168, i64 24}
!1168 = !{!"_ZTSNSt3__117__compressed_pairIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS6_EEEE", !416, i64 0, !1169, i64 8}
!1169 = !{!"_ZTSNSt3__122__compressed_pair_elemIRNS_9allocatorINS_12basic_stringIcNS_11char_traitsIcEENS1_IcEEEEEELi1ELb0EEE", !37, i64 0}
!1170 = !DILocation(line: 347, column: 32, scope: !1143, inlinedAt: !1145)
!1171 = !DILocation(line: 347, column: 14, scope: !1143, inlinedAt: !1145)
!1172 = !DILocation(line: 347, column: 21, scope: !1143, inlinedAt: !1145)
!1173 = !{!1167, !37, i64 16}
!1174 = !DILocation(line: 347, column: 3, scope: !1143, inlinedAt: !1145)
!1175 = !DILocation(line: 347, column: 12, scope: !1143, inlinedAt: !1145)
!1176 = !{!1167, !37, i64 8}
!1177 = !DILocation(line: 348, column: 32, scope: !1143, inlinedAt: !1145)
!1178 = !DILocation(line: 348, column: 21, scope: !1143, inlinedAt: !1145)
!1179 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !1180)
!1180 = distinct !DILocation(line: 898, column: 16, scope: !423, inlinedAt: !1181)
!1181 = distinct !DILocation(line: 173, column: 24, scope: !425, inlinedAt: !1182)
!1182 = distinct !DILocation(line: 296, column: 9, scope: !427, inlinedAt: !1183)
!1183 = distinct !DILocation(line: 1453, column: 3, scope: !1120)
!1184 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !1180)
!1185 = !DILocation(line: 898, column: 9, scope: !423, inlinedAt: !1181)
!1186 = !DILocation(line: 899, column: 20, scope: !423, inlinedAt: !1181)
!1187 = !DILocation(line: 901, column: 5, scope: !423, inlinedAt: !1181)
!1188 = !DILocation(line: 1871, column: 29, scope: !438, inlinedAt: !1189)
!1189 = distinct !DILocation(line: 902, column: 57, scope: !423, inlinedAt: !1181)
!1190 = !DILocation(line: 1846, column: 29, scope: !441, inlinedAt: !1191)
!1191 = distinct !DILocation(line: 902, column: 86, scope: !423, inlinedAt: !1181)
!1192 = !DILocation(line: 902, column: 7, scope: !423, inlinedAt: !1181)
!1193 = !DILocation(line: 1454, column: 13, scope: !1120)
!1194 = !DILocation(line: 991, column: 42, scope: !1195, inlinedAt: !1196)
!1195 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !60, file: !60, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1196 = distinct !DILocation(line: 1455, column: 3, scope: !1120)
!1197 = !DILocation(line: 991, column: 60, scope: !1195, inlinedAt: !1196)
!1198 = !DILocation(line: 991, column: 84, scope: !1195, inlinedAt: !1196)
!1199 = !DILocation(line: 238, column: 21, scope: !1200, inlinedAt: !1202)
!1200 = distinct !DISubprogram(name: "operator!=<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > *, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > *>", scope: !1201, file: !1201, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1201 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!1202 = distinct !DILocation(line: 610, column: 19, scope: !1203, inlinedAt: !1205)
!1203 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >, std::__1::reverse_iterator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > *>, std::__1::reverse_iterator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > *>, std::__1::reverse_iterator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > *> >", scope: !1204, file: !1204, line: 604, type: !9, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1204 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!1205 = distinct !DILocation(line: 990, column: 20, scope: !1195, inlinedAt: !1196)
!1206 = !DILocation(line: 610, column: 3, scope: !1203, inlinedAt: !1205)
!1207 = !DILocation(line: 131, column: 19, scope: !1208, inlinedAt: !1209)
!1208 = distinct !DISubprogram(name: "operator*", scope: !1201, file: !1201, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1209 = distinct !DILocation(line: 146, column: 106, scope: !1210, inlinedAt: !1211)
!1210 = distinct !DISubprogram(name: "operator->", scope: !1201, file: !1201, line: 146, type: !9, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1211 = distinct !DILocation(line: 216, column: 34, scope: !1212, inlinedAt: !1214)
!1212 = distinct !DISubprogram(name: "__call", scope: !1213, file: !1213, line: 215, type: !9, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1213 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/pointer_traits.h", directory: "")
!1214 = distinct !DILocation(line: 208, column: 10, scope: !1215, inlinedAt: !1216)
!1215 = distinct !DISubprogram(name: "__to_address<std::__1::reverse_iterator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > *>, void>", scope: !1213, file: !1213, line: 207, type: !9, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1216 = distinct !DILocation(line: 612, column: 50, scope: !1203, inlinedAt: !1205)
!1217 = !DILocation(line: 132, column: 13, scope: !1208, inlinedAt: !1209)
!1218 = !DILocation(line: 132, column: 13, scope: !1208, inlinedAt: !1219)
!1219 = distinct !DILocation(line: 612, column: 101, scope: !1203, inlinedAt: !1205)
!1220 = !DILocation(line: 925, column: 9, scope: !1221, inlinedAt: !1222)
!1221 = distinct !DISubprogram(name: "basic_string", scope: !137, file: !137, line: 916, type: !9, scopeLine: 925, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1222 = distinct !DILocation(line: 173, column: 24, scope: !1223, inlinedAt: !1224)
!1223 = distinct !DISubprogram(name: "construct<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >", scope: !155, file: !155, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1224 = distinct !DILocation(line: 296, column: 9, scope: !1225, inlinedAt: !1226)
!1225 = distinct !DISubprogram(name: "construct<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, void>", scope: !158, file: !158, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1226 = distinct !DILocation(line: 612, column: 5, scope: !1203, inlinedAt: !1205)
!1227 = !DILocation(line: 926, column: 24, scope: !1221, inlinedAt: !1222)
!1228 = distinct !{!1228, !1206, !1229, !124}
!1229 = !DILocation(line: 618, column: 3, scope: !1203, inlinedAt: !1205)
!1230 = !DILocation(line: 42, column: 11, scope: !1231, inlinedAt: !1233)
!1231 = distinct !DISubprogram(name: "swap<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > *>", scope: !1232, file: !1232, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1232 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!1233 = distinct !DILocation(line: 993, column: 3, scope: !1195, inlinedAt: !1196)
!1234 = !DILocation(line: 42, column: 11, scope: !1231, inlinedAt: !1235)
!1235 = distinct !DILocation(line: 994, column: 3, scope: !1195, inlinedAt: !1196)
!1236 = !DILocation(line: 990, column: 18, scope: !1195, inlinedAt: !1196)
!1237 = !DILocation(line: 620, column: 10, scope: !1203, inlinedAt: !1205)
!1238 = !DILocation(line: 43, column: 7, scope: !1231, inlinedAt: !1233)
!1239 = !DILocation(line: 44, column: 7, scope: !1231, inlinedAt: !1233)
!1240 = !DILocation(line: 43, column: 7, scope: !1231, inlinedAt: !1235)
!1241 = !DILocation(line: 42, column: 11, scope: !1231, inlinedAt: !1242)
!1242 = distinct !DILocation(line: 995, column: 3, scope: !1195, inlinedAt: !1196)
!1243 = !DILocation(line: 43, column: 9, scope: !1231, inlinedAt: !1242)
!1244 = !DILocation(line: 43, column: 7, scope: !1231, inlinedAt: !1242)
!1245 = !DILocation(line: 44, column: 7, scope: !1231, inlinedAt: !1242)
!1246 = !DILocation(line: 996, column: 16, scope: !1195, inlinedAt: !1196)
!1247 = !DILocation(line: 326, column: 21, scope: !1248, inlinedAt: !1249)
!1248 = distinct !DISubprogram(name: "__destruct_at_end", scope: !1144, file: !1144, line: 325, type: !9, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1249 = distinct !DILocation(line: 184, column: 5, scope: !1250, inlinedAt: !1251)
!1250 = distinct !DISubprogram(name: "__destruct_at_end", scope: !1144, file: !1144, line: 183, type: !9, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1251 = distinct !DILocation(line: 120, column: 80, scope: !1252, inlinedAt: !1253)
!1252 = distinct !DISubprogram(name: "clear", scope: !1144, file: !1144, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1253 = distinct !DILocation(line: 353, column: 3, scope: !1254, inlinedAt: !1255)
!1254 = distinct !DISubprogram(name: "~__split_buffer", scope: !1144, file: !1144, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1255 = distinct !DILocation(line: 1457, column: 1, scope: !1120)
!1256 = !DILocation(line: 326, column: 3, scope: !1248, inlinedAt: !1249)
!1257 = !DILocation(line: 327, column: 58, scope: !1248, inlinedAt: !1249)
!1258 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !1259)
!1259 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !1260)
!1260 = distinct !DILocation(line: 176, column: 87, scope: !696, inlinedAt: !1261)
!1261 = distinct !DILocation(line: 311, column: 9, scope: !698, inlinedAt: !1262)
!1262 = distinct !DILocation(line: 327, column: 5, scope: !1248, inlinedAt: !1249)
!1263 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !1259)
!1264 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !1260)
!1265 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !1266)
!1266 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !1260)
!1267 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !1268)
!1268 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !1269)
!1269 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !1270)
!1270 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !1271)
!1271 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !1272)
!1272 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !1260)
!1273 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !1260)
!1274 = !DILocation(line: 354, column: 7, scope: !1254, inlinedAt: !1255)
!1275 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !1277)
!1277 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !1278)
!1278 = distinct !DILocation(line: 139, column: 7, scope: !717, inlinedAt: !1279)
!1279 = distinct !DILocation(line: 289, column: 9, scope: !719, inlinedAt: !1280)
!1280 = distinct !DILocation(line: 355, column: 5, scope: !1254, inlinedAt: !1255)
!1281 = !DILocation(line: 355, column: 5, scope: !1254, inlinedAt: !1255)
!1282 = !DILocation(line: 1457, column: 1, scope: !1120)
!1283 = distinct !DISubprogram(name: "__init_copy_ctor_external", scope: !137, file: !137, line: 2226, type: !9, scopeLine: 2226, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1284 = !DILocation(line: 1788, column: 99, scope: !932, inlinedAt: !1285)
!1285 = distinct !DILocation(line: 2231, column: 7, scope: !1283)
!1286 = !DILocation(line: 2231, column: 7, scope: !1283)
!1287 = !DILocation(line: 1874, column: 65, scope: !580, inlinedAt: !1288)
!1288 = distinct !DILocation(line: 2232, column: 11, scope: !1283)
!1289 = !DILocation(line: 1832, column: 35, scope: !585, inlinedAt: !1290)
!1290 = distinct !DILocation(line: 2233, column: 5, scope: !1283)
!1291 = !DILocation(line: 1832, column: 33, scope: !585, inlinedAt: !1290)
!1292 = !DILocation(line: 1833, column: 33, scope: !585, inlinedAt: !1290)
!1293 = !DILocation(line: 2234, column: 3, scope: !1283)
!1294 = !DILocation(line: 2235, column: 14, scope: !1283)
!1295 = !DILocation(line: 2235, column: 9, scope: !1283)
!1296 = !DILocation(line: 2236, column: 7, scope: !1283)
!1297 = !DILocation(line: 1937, column: 30, scope: !940, inlinedAt: !1298)
!1298 = distinct !DILocation(line: 1947, column: 9, scope: !942, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 2237, column: 61, scope: !1283)
!1300 = !DILocation(line: 1947, column: 106, scope: !942, inlinedAt: !1299)
!1301 = !DILocation(line: 1948, column: 17, scope: !942, inlinedAt: !1299)
!1302 = !DILocation(line: 1948, column: 9, scope: !942, inlinedAt: !1299)
!1303 = !DILocation(line: 2237, column: 79, scope: !1283)
!1304 = !DILocation(line: 271, column: 10, scope: !949, inlinedAt: !1305)
!1305 = distinct !DILocation(line: 295, column: 10, scope: !951, inlinedAt: !1306)
!1306 = distinct !DILocation(line: 125, column: 32, scope: !953, inlinedAt: !1307)
!1307 = distinct !DILocation(line: 55, column: 19, scope: !955, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 2237, column: 25, scope: !1283)
!1309 = !DILocation(line: 1865, column: 22, scope: !959, inlinedAt: !1310)
!1310 = distinct !DILocation(line: 2240, column: 5, scope: !1283)
!1311 = !DILocation(line: 1865, column: 30, scope: !959, inlinedAt: !1310)
!1312 = !DILocation(line: 1857, column: 33, scope: !963, inlinedAt: !1313)
!1313 = distinct !DILocation(line: 2241, column: 5, scope: !1283)
!1314 = !DILocation(line: 1843, column: 22, scope: !576, inlinedAt: !1315)
!1315 = distinct !DILocation(line: 2242, column: 5, scope: !1283)
!1316 = !DILocation(line: 1843, column: 30, scope: !576, inlinedAt: !1315)
!1317 = !DILocation(line: 0, scope: !1283)
!1318 = !DILocation(line: 2244, column: 55, scope: !1283)
!1319 = !DILocation(line: 212, column: 5, scope: !1320, inlinedAt: !1322)
!1320 = distinct !DISubprogram(name: "__constexpr_memmove<char, const char, 0>", scope: !1321, file: !1321, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1321 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!1322 = distinct !DILocation(line: 66, column: 3, scope: !1323, inlinedAt: !1325)
!1323 = distinct !DISubprogram(name: "__copy_trivial_impl<const char, char>", scope: !1324, file: !1324, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1324 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!1325 = distinct !DILocation(line: 104, column: 12, scope: !1326, inlinedAt: !1328)
!1326 = distinct !DISubprogram(name: "operator()<const char, char, 0>", scope: !1327, file: !1327, line: 103, type: !9, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1327 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy.h", directory: "")
!1328 = distinct !DILocation(line: 109, column: 19, scope: !1329, inlinedAt: !1330)
!1329 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial>, const char *, const char *, char *, 0>", scope: !1324, file: !1324, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1330 = distinct !DILocation(line: 133, column: 10, scope: !1331, inlinedAt: !1332)
!1331 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial, const char *, const char *, char *>", scope: !1324, file: !1324, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1332 = distinct !DILocation(line: 111, column: 10, scope: !1333, inlinedAt: !1334)
!1333 = distinct !DISubprogram(name: "__copy<std::__1::_ClassicAlgPolicy, const char *, const char *, char *>", scope: !1327, file: !1327, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1334 = distinct !DILocation(line: 118, column: 10, scope: !1335, inlinedAt: !1336)
!1335 = distinct !DISubprogram(name: "copy<const char *, char *>", scope: !1327, file: !1327, line: 117, type: !9, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1336 = distinct !DILocation(line: 55, column: 10, scope: !1337, inlinedAt: !1339)
!1337 = distinct !DISubprogram(name: "copy_n<const char *, unsigned long, char *, 0>", scope: !1338, file: !1338, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1338 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_n.h", directory: "")
!1339 = distinct !DILocation(line: 246, column: 5, scope: !1340, inlinedAt: !1341)
!1340 = distinct !DISubprogram(name: "copy", scope: !229, file: !229, line: 243, type: !9, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1341 = distinct !DILocation(line: 2244, column: 3, scope: !1283)
!1342 = !DILocation(line: 2246, column: 1, scope: !1283)
!1343 = !DILocation(line: 120, column: 98, scope: !1252, inlinedAt: !1344)
!1344 = distinct !DILocation(line: 353, column: 3, scope: !1254)
!1345 = !DILocation(line: 326, column: 24, scope: !1248, inlinedAt: !1346)
!1346 = distinct !DILocation(line: 184, column: 5, scope: !1250, inlinedAt: !1347)
!1347 = distinct !DILocation(line: 120, column: 80, scope: !1252, inlinedAt: !1344)
!1348 = !DILocation(line: 326, column: 21, scope: !1248, inlinedAt: !1346)
!1349 = !DILocation(line: 326, column: 3, scope: !1248, inlinedAt: !1346)
!1350 = !DILocation(line: 327, column: 58, scope: !1248, inlinedAt: !1346)
!1351 = !DILocation(line: 1773, column: 29, scope: !136, inlinedAt: !1352)
!1352 = distinct !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !1353)
!1353 = distinct !DILocation(line: 176, column: 87, scope: !696, inlinedAt: !1354)
!1354 = distinct !DILocation(line: 311, column: 9, scope: !698, inlinedAt: !1355)
!1355 = distinct !DILocation(line: 327, column: 5, scope: !1248, inlinedAt: !1346)
!1356 = !DILocation(line: 1773, column: 12, scope: !136, inlinedAt: !1352)
!1357 = !DILocation(line: 1104, column: 9, scope: !139, inlinedAt: !1353)
!1358 = !DILocation(line: 1868, column: 29, scope: !144, inlinedAt: !1359)
!1359 = distinct !DILocation(line: 1105, column: 45, scope: !139, inlinedAt: !1353)
!1360 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !1361)
!1361 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !1362)
!1362 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !1363)
!1363 = distinct !DILocation(line: 139, column: 7, scope: !154, inlinedAt: !1364)
!1364 = distinct !DILocation(line: 289, column: 9, scope: !157, inlinedAt: !1365)
!1365 = distinct !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !1353)
!1366 = !DILocation(line: 1105, column: 7, scope: !139, inlinedAt: !1353)
!1367 = !DILocation(line: 354, column: 7, scope: !1254)
!1368 = !DILocation(line: 280, column: 3, scope: !147, inlinedAt: !1369)
!1369 = distinct !DILocation(line: 302, column: 10, scope: !150, inlinedAt: !1370)
!1370 = distinct !DILocation(line: 317, column: 12, scope: !152, inlinedAt: !1371)
!1371 = distinct !DILocation(line: 139, column: 7, scope: !717, inlinedAt: !1372)
!1372 = distinct !DILocation(line: 289, column: 9, scope: !719, inlinedAt: !1373)
!1373 = distinct !DILocation(line: 355, column: 5, scope: !1254)
!1374 = !DILocation(line: 355, column: 5, scope: !1254)
!1375 = !DILocation(line: 356, column: 1, scope: !1254)
!1376 = distinct !DISubprogram(name: "__throw_length_error", scope: !60, file: !60, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1377 = !DILocation(line: 940, column: 78, scope: !1376)
